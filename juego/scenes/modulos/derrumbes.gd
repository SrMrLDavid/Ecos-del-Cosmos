extends Node

# Entrada 017 — Estabilizacion de excavacion: solo los suelos realmente sueltos fluyen.
# Es una simulacion de bloques, no una simulacion de particulas reales: la carga por cuadro
# tiene un limite para conservar el rendimiento en equipos modestos.

const RUTA_SUELOS := "res://data/suelos.json"
const BLOQUE_AIRE: int = 0
const BLOQUE_MAGMA: int = 8
const MAX_MOVIMIENTOS_POR_PASO: int = 5
const MAX_MOVIMIENTOS_POR_EXCAVACION: int = 18
const MAX_DERRUMBES_POR_PASO: int = 2

var id_modulo: String = "derrumbes"
var host = null
var datos_suelos: Dictionary = {}
var pendientes: Array[Dictionary] = []
var zona_centro: Vector3i = Vector3i(-1, -1, -1)
var tiempo_flujo_restante: float = 0.0
var temporizador_flujo: float = 0.0
var total_bloques_movidos: int = 0
var total_derrumbes: int = 0
var movimientos_en_excavacion: int = 0
var aviso_flujo_emitido: bool = false
var ultimo_aviso: float = 0.0
var ultimo_dano_granular: float = -10.0

func iniciar(h) -> void:
	host = h
	datos_suelos = _leer_json(RUTA_SUELOS)
	print("DERRUMBES: Entrada 021 | solo suelos sueltos fluyen; roca coherente requiere una luz larga sin soporte; maximo ", MAX_MOVIMIENTOS_POR_PASO, " movimientos granulares por paso")

func _leer_json(ruta: String) -> Dictionary:
	if not FileAccess.file_exists(ruta):
		push_warning("DERRUMBES: falta " + ruta)
		return {}
	var archivo := FileAccess.open(ruta, FileAccess.READ)
	if archivo == null:
		return {}
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	return contenido if contenido is Dictionary else {}

func on_evento(nombre_evento: String, datos: Dictionary) -> void:
	match nombre_evento:
		"planeta_generado":
			pendientes.clear()
			zona_centro = Vector3i(-1, -1, -1)
			tiempo_flujo_restante = 0.0
			movimientos_en_excavacion = 0
			aviso_flujo_emitido = false
		"bloque_minado":
			var celda_var: Variant = datos.get("celda", Vector3i(-1, -1, -1))
			if celda_var is Vector3i:
				zona_centro = celda_var
				tiempo_flujo_restante = 3.0
				temporizador_flujo = 0.0
				movimientos_en_excavacion = 0
				aviso_flujo_emitido = false
				procesar_zona_minada(zona_centro)
		"soporte_colocado":
			var soporte_var: Variant = datos.get("celda", Vector3i(-1, -1, -1))
			if soporte_var is Vector3i:
				cancelar_derrumbes_con_soporte(soporte_var)

func _process(delta: float) -> void:
	if host == null:
		return
	if tiempo_flujo_restante > 0.0:
		tiempo_flujo_restante -= delta
		temporizador_flujo -= delta
		if temporizador_flujo <= 0.0:
			temporizador_flujo = 0.22
			procesar_flujo_granular()
	procesar_derrumbes_pendientes()

func _limites() -> Vector3i:
	var voxeles: Array = host.get("voxeles")
	if voxeles.is_empty() or not (voxeles[0] is Array) or (voxeles[0] as Array).is_empty():
		return Vector3i.ZERO
	var alto: int = voxeles.size()
	var profundidad: int = (voxeles[0] as Array).size()
	var ancho: int = ((voxeles[0] as Array)[0] as Array).size()
	return Vector3i(ancho, alto, profundidad)

func _dentro(celda: Vector3i) -> bool:
	var lim: Vector3i = _limites()
	return celda.x >= 0 and celda.x < lim.x and celda.y >= 0 and celda.y < lim.y and celda.z >= 0 and celda.z < lim.z

func propiedades_suelo(tipo_bloque: int) -> Dictionary:
	var mapa_bloques: Dictionary = datos_suelos.get("bloques", {})
	var relacion: Variant = mapa_bloques.get(str(tipo_bloque), {})
	var id_suelo: String = "roca_comun"
	if relacion is Dictionary:
		id_suelo = str(relacion.get("suelo", id_suelo))
	var tipos: Dictionary = datos_suelos.get("tipos", {})
	var propiedades: Variant = tipos.get(id_suelo, tipos.get("roca_comun", {}))
	var salida: Dictionary = propiedades.duplicate(true) if propiedades is Dictionary else {}
	var perfil: Dictionary = host.get("perfil_actual")
	# Adaptaciones ambientales: sedimento humedo puede comportarse como lodo; la arena,
	# ceniza suelta y nieve no aceptan soportes convencionales.
	if tipo_bloque == 4 and float(perfil.get("humedad", 0.0)) >= 0.35 and float(perfil.get("temperatura", 0.0)) > -0.2:
		salida["suelto"] = true
		salida["acepta_soportes"] = false
		salida["flujo"] = maxf(float(salida.get("flujo", 0.7)), 0.7)
		salida["nombre"] = "lodo"
	if tipo_bloque == 11 and float(perfil.get("temperatura", 0.0)) <= -0.5:
		salida["suelto"] = true
		salida["acepta_soportes"] = false
		salida["flujo"] = maxf(float(salida.get("flujo", 0.55)), 0.55)
	# Las vetas compactas se tratan como roca coherente salvo que un JSON de material futuro
	# les asigne una regla especifica.
	if tipo_bloque >= 100:
		var datos_bloque: Dictionary = host.call("datos_de_bloque", tipo_bloque)
		if str(datos_bloque.get("categoria", "")) == "recurso":
			salida["suelto"] = false
			salida["acepta_soportes"] = true
			salida["limite_luz"] = int(salida.get("limite_luz", 3))
	return salida

func motivo_rechazo_soporte(celda: Vector3i) -> String:
	if not _dentro(celda):
		return "El soporte queda fuera de la zona excavable."
	var bajo: int = int(host.call("obtener_bloque", celda.x, celda.y - 1, celda.z))
	var sobre: int = int(host.call("obtener_bloque", celda.x, celda.y + 1, celda.z))
	if bajo in [BLOQUE_AIRE, BLOQUE_MAGMA] or sobre in [BLOQUE_AIRE, BLOQUE_MAGMA]:
		return "El marco necesita suelo firme debajo y techo sólido encima."
	var prop_bajo: Dictionary = propiedades_suelo(bajo)
	var prop_sobre: Dictionary = propiedades_suelo(sobre)
	if bool(prop_bajo.get("suelto", false)) or not bool(prop_bajo.get("acepta_soportes", true)):
		return "Suelo movedizo (" + str(prop_bajo.get("nombre", "material suelto")) + "): un soporte convencional no puede estabilizarlo."
	if bool(prop_sobre.get("suelto", false)) or not bool(prop_sobre.get("acepta_soportes", true)):
		return "El techo es material suelto (" + str(prop_sobre.get("nombre", "material suelto")) + "); los marcos no impiden que fluya."
	var alturas: Array = host.get("alturas_superficie")
	if not alturas.is_empty() and int(alturas[celda.x][celda.z]) - celda.y < 4:
		return "Este soporte solo puede colocarse en un túnel profundo, al menos cuatro bloques bajo la superficie."
	return "El soporte no encuentra dos superficies cohesivas de apoyo."


func celda_acepta_soportes(celda: Vector3i) -> bool:
	if not _dentro(celda):
		return false
	var bajo: int = int(host.call("obtener_bloque", celda.x, celda.y - 1, celda.z))
	var sobre: int = int(host.call("obtener_bloque", celda.x, celda.y + 1, celda.z))
	if bajo in [BLOQUE_AIRE, BLOQUE_MAGMA] or sobre in [BLOQUE_AIRE, BLOQUE_MAGMA]:
		return false
	var prop_bajo: Dictionary = propiedades_suelo(bajo)
	var prop_sobre: Dictionary = propiedades_suelo(sobre)
	return bool(prop_bajo.get("acepta_soportes", true)) and bool(prop_sobre.get("acepta_soportes", true)) and not bool(prop_bajo.get("suelto", false)) and not bool(prop_sobre.get("suelto", false))

func suelo_acepta_edificacion(celda: Vector3i) -> bool:
	if not _dentro(celda):
		return false
	var tipo: int = int(host.call("obtener_bloque", celda.x, celda.y, celda.z))
	if tipo in [BLOQUE_AIRE, BLOQUE_MAGMA]:
		return false
	var propiedades: Dictionary = propiedades_suelo(tipo)
	return bool(propiedades.get("acepta_soportes", true)) and not bool(propiedades.get("suelto", false))

func procesar_zona_minada(celda: Vector3i) -> void:
	# Primero se detecta si el bloque extraido ha dejado techo coherente con luz excesiva.
	var lim: Vector3i = _limites()
	var min_x: int = maxi(0, celda.x - 4)
	var max_x: int = mini(lim.x - 1, celda.x + 4)
	var min_z: int = maxi(0, celda.z - 4)
	var max_z: int = mini(lim.z - 1, celda.z + 4)
	var min_y: int = maxi(1, celda.y - 1)
	var max_y: int = mini(lim.y - 2, celda.y + 5)
	for y in range(min_y, max_y + 1):
		for z in range(min_z, max_z + 1):
			for x in range(min_x, max_x + 1):
				if not bool(host.call("es_cavidad_bajo_techo", x, y, z)):
					continue
				var celda_aire := Vector3i(x, y, z)
				var tipo_techo: int = int(host.call("obtener_bloque", x, y + 1, z))
				var propiedades: Dictionary = propiedades_suelo(tipo_techo)
				if bool(propiedades.get("suelto", false)):
					continue
				var tramo_x: int = int(host.call("contar_tramo_bajo_techo", x, y, z, 1, 0))
				var tramo_z: int = int(host.call("contar_tramo_bajo_techo", x, y, z, 0, 1))
				var tramo: int = maxi(tramo_x, tramo_z)
				var limite_luz: int = int(propiedades.get("limite_luz", 3))
				if tramo > limite_luz and not bool(host.call("hay_soporte_cerca", celda_aire)):
					programar_derrumbre(Vector3i(x, y + 1, z), tramo)

func programar_derrumbre(celda_techo: Vector3i, tramo: int) -> void:
	if not _dentro(celda_techo):
		return
	for existente in pendientes:
		if existente.get("celda", Vector3i(-99, -99, -99)) == celda_techo:
			return
	var tiempo_actual: float = float(Time.get_ticks_msec()) / 1000.0
	pendientes.append({"celda": celda_techo, "vence": tiempo_actual + 1.45, "tramo": tramo})
	var ahora: float = tiempo_actual
	if ahora - ultimo_aviso > 0.65:
		ultimo_aviso = ahora
		host.call("aviso", "CRUJIDO: el techo de la excavacion parece ceder por una luz larga sin apoyo. Retrocede o coloca un soporte (R).", 3.1)
	var audio: Variant = host.get("m_audio")
	if audio != null and is_instance_valid(audio):
		audio.call("crujido")
	print("DERRUMBE PREVISTO: techo ", str(celda_techo), " | luz horizontal ", tramo, " | aviso previo 1.45 s")

func procesar_derrumbes_pendientes() -> void:
	if pendientes.is_empty():
		return
	var ahora: float = float(Time.get_ticks_msec()) / 1000.0
	var realizados: int = 0
	for i in range(pendientes.size() - 1, -1, -1):
		if realizados >= MAX_DERRUMBES_POR_PASO:
			break
		var evento: Dictionary = pendientes[i]
		if ahora < float(evento.get("vence", ahora + 1.0)):
			continue
		pendientes.remove_at(i)
		var celda_var: Variant = evento.get("celda", Vector3i(-1, -1, -1))
		if not (celda_var is Vector3i):
			continue
		var techo: Vector3i = celda_var
		if not _dentro(techo):
			continue
		if bool(host.call("hay_soporte_cerca", Vector3i(techo.x, techo.y - 1, techo.z))):
			continue
		var tipo: int = int(host.call("obtener_bloque", techo.x, techo.y, techo.z))
		if tipo in [BLOQUE_AIRE, BLOQUE_MAGMA]:
			continue
		if bool(propiedades_suelo(tipo).get("suelto", false)):
			continue
		if not bool(host.call("es_cavidad_bajo_techo", techo.x, techo.y - 1, techo.z)):
			continue
		if _hacer_caer_bloque(techo, tipo):
			realizados += 1
			total_derrumbes += 1
	if realizados > 0:
		_reconstruir_guardar(Vector3i(zona_centro.x, zona_centro.y, zona_centro.z))
		var audio: Variant = host.get("m_audio")
		if audio != null and is_instance_valid(audio):
			audio.call("retumbar", 0.75, 0.42)
		host.call("aviso", "DERRUMBE LOCAL: cedio una parte del techo sin apoyo. Los tuneles cortos deben permanecer estables; revisa el tramo y coloca soportes.", 3.5)
		print("DERRUMBE EJECUTADO: ", realizados, " bloques | total acumulado ", total_derrumbes)

func _hacer_caer_bloque(origen: Vector3i, tipo: int) -> bool:
	var destino_y: int = origen.y - 1
	while destino_y > 1 and int(host.call("obtener_bloque", origen.x, destino_y - 1, origen.z)) == BLOQUE_AIRE:
		destino_y -= 1
	var destino := Vector3i(origen.x, destino_y, origen.z)
	if not _dentro(destino) or int(host.call("obtener_bloque", destino.x, destino.y, destino.z)) != BLOQUE_AIRE:
		return false
	if not bool(host.call("mover_bloque_terreno", origen, destino)):
		return false
	var jugador: CharacterBody3D = host.get("jugador")
	if jugador != null:
		var objetivo: Vector3 = host.call("posicion_celda", destino)
		var dxz: float = Vector2(jugador.global_position.x - objetivo.x, jugador.global_position.z - objetivo.z).length()
		if dxz < 0.8 and jugador.global_position.y >= float(destino.y) - 0.2 and jugador.global_position.y <= float(origen.y) + 1.8:
			var supervivencia: Variant = host.get("m_ciclo")
			if supervivencia != null and is_instance_valid(supervivencia) and supervivencia.has_method("herir"):
				supervivencia.call("herir", 35.0, "derrumbe")
			else:
				host.call("aviso", "Te golpeó un bloque en caída. El sistema de daño se activará con supervivencia.", 3.0)
	return true

func procesar_flujo_granular() -> void:
	if tiempo_flujo_restante <= 0.0 or not _dentro(zona_centro):
		return
	if movimientos_en_excavacion >= MAX_MOVIMIENTOS_POR_EXCAVACION:
		tiempo_flujo_restante = 0.0
		return
	var lim: Vector3i = _limites()
	var movimientos: int = 0
	var limite_paso: int = mini(MAX_MOVIMIENTOS_POR_PASO, MAX_MOVIMIENTOS_POR_EXCAVACION - movimientos_en_excavacion)
	var min_x: int = maxi(1, zona_centro.x - 2)
	var max_x: int = mini(lim.x - 2, zona_centro.x + 2)
	var min_z: int = maxi(1, zona_centro.z - 2)
	var max_z: int = mini(lim.z - 2, zona_centro.z + 2)
	var min_y: int = maxi(1, zona_centro.y - 1)
	var max_y: int = mini(lim.y - 2, zona_centro.y + 5)
	# Escanear desde arriba para que los bloques que caen no salten por encima de otros.
	for y in range(max_y, min_y - 1, -1):
		for z in range(min_z, max_z + 1):
			for x in range(min_x, max_x + 1):
				if movimientos >= limite_paso:
					break
				var tipo: int = int(host.call("obtener_bloque", x, y, z))
				if tipo in [BLOQUE_AIRE, BLOQUE_MAGMA]:
					continue
				var propiedades: Dictionary = propiedades_suelo(tipo)
				# Corrige el comportamiento observado en Entrada 016: el suelo organico
				# y el sedimento cohesivo no deben caer automaticamente solo por tener
				# un valor de flujo pequeño. Solo suelos marcados sueltos pueden rellenar
				# la cavidad; la cohesion se gestiona con avisos/derrumbes controlados.
				if not bool(propiedades.get("suelto", false)):
					continue
				var origen := Vector3i(x, y, z)
				var destino := Vector3i(x, y - 1, z)
				if int(host.call("obtener_bloque", x, y - 1, z)) == BLOQUE_AIRE:
					if bool(host.call("mover_bloque_terreno", origen, destino)):
						movimientos += 1
						_comprobar_impacto_granular(destino)
					continue
				# Flujo lateral limitado: arena/lodo busca una celda contigua mas baja.
				for dir in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
					var nx: int = x + dir.x
					var nz: int = z + dir.y
					if nx <= 0 or nx >= lim.x - 1 or nz <= 0 or nz >= lim.z - 1:
						continue
					if int(host.call("obtener_bloque", nx, y, nz)) != BLOQUE_AIRE or int(host.call("obtener_bloque", nx, y - 1, nz)) != BLOQUE_AIRE:
						continue
					var destino_lateral := Vector3i(nx, y, nz)
					if bool(host.call("mover_bloque_terreno", origen, destino_lateral)):
						movimientos += 1
						_comprobar_impacto_granular(destino_lateral)
						break
		if movimientos >= limite_paso:
			break
	if movimientos > 0:
		movimientos_en_excavacion += movimientos
		total_bloques_movidos += movimientos
		_reconstruir_guardar(zona_centro)
		if not aviso_flujo_emitido:
			aviso_flujo_emitido = true
			host.call("aviso", "El suelo suelto se desplaza y puede rellenar la excavacion; no es duplicacion de recursos.", 4.0)
		print("FLUJO GRANULAR: ", movimientos, " bloques movidos en este paso | total de esta excavacion: ", movimientos_en_excavacion, "/", MAX_MOVIMIENTOS_POR_EXCAVACION)
		if not pendientes.is_empty():
			cancelar_derrumbes_con_soporte(zona_centro)
	if movimientos_en_excavacion >= MAX_MOVIMIENTOS_POR_EXCAVACION:
		tiempo_flujo_restante = 0.0

func _comprobar_impacto_granular(celda_destino: Vector3i) -> void:
	# Danio limitado para que un monton de bloques movedizos no aplique golpes
	# sin limite cada cuadro. Es una aproximacion espacial del contacto con el jugador.
	var jugador: CharacterBody3D = host.get("jugador")
	if jugador == null:
		return
	var centro: Vector3 = host.call("posicion_celda", celda_destino)
	var distancia: float = Vector2(jugador.global_position.x - centro.x, jugador.global_position.z - centro.z).length()
	if distancia >= 0.72:
		return
	if jugador.global_position.y < float(celda_destino.y) - 0.2 or jugador.global_position.y > float(celda_destino.y) + 1.8:
		return
	var ahora: float = float(Time.get_ticks_msec()) / 1000.0
	if ahora - ultimo_dano_granular < 0.7:
		return
	ultimo_dano_granular = ahora
	var supervivencia: Variant = host.get("m_ciclo")
	if supervivencia != null and is_instance_valid(supervivencia) and supervivencia.has_method("herir"):
		supervivencia.call("herir", 12.0, "suelo movedizo")
		host.call("aviso", "El material movedizo te golpea. Retrocede a terreno firme.", 2.5)


func cancelar_derrumbes_con_soporte(celda: Vector3i) -> void:
	for i in range(pendientes.size() - 1, -1, -1):
		var evento: Dictionary = pendientes[i]
		var objetivo_var: Variant = evento.get("celda", Vector3i(-1, -1, -1))
		if not (objetivo_var is Vector3i):
			continue
		var objetivo: Vector3i = objetivo_var
		if abs(objetivo.x - celda.x) <= 2 and abs(objetivo.z - celda.z) <= 2 and abs(objetivo.y - celda.y) <= 2:
			if bool(host.call("hay_soporte_cerca", Vector3i(objetivo.x, objetivo.y - 1, objetivo.z))):
				pendientes.remove_at(i)

func _reconstruir_guardar(referencia: Vector3i) -> void:
	host.call("reconstruir_malla_y_colision")
	host.call("depurar_soportes_invalidos")
	# El movimiento granular puede reconstruir varias veces la zona; evita llenar
	# la consola con calculos de estabilidad redundantes en cada reconstruccion.
	host.call("actualizar_estado_estabilidad", referencia, false)
	host.call("actualizar_etiqueta_inventario")
	host.call("guardar_estado_planeta_en_memoria")
	host.call("guardar_partida_persistente")
	host.call("marcar_progreso_sucio")

func serializar() -> Dictionary:
	return {"total_bloques_movidos": total_bloques_movidos, "total_derrumbes": total_derrumbes}

func restaurar(datos: Dictionary) -> void:
	total_bloques_movidos = int(datos.get("total_bloques_movidos", 0))
	total_derrumbes = int(datos.get("total_derrumbes", 0))

func texto_depuracion() -> String:
	return "derrumbes: movimientos " + str(total_bloques_movidos) + " | derrumbes " + str(total_derrumbes) + " | pendientes " + str(pendientes.size())
