extends Node

# Entrada 016-B — Recoleccion de materiales naturales y botin geologico.
# Los nodos nacen de forma determinista a partir de la semilla planetaria.
# La logica usa reglas JSON y el inventario comun del host.

const RUTA_VEGETACION := "res://data/vegetacion.json"
const RUTA_SUELOS := "res://data/suelos.json"

var id_modulo: String = "recoleccion"
var host = null
var definiciones: Dictionary = {}
var datos_suelos: Dictionary = {}
var estados_por_planeta: Dictionary = {}
var nodos_visuales: Dictionary = {}
var semilla_actual: String = ""
var temporizador_rebrote: float = 0.0
var total_recolectado: int = 0

func iniciar(h) -> void:
	host = h
	definiciones = _leer_json(RUTA_VEGETACION)
	datos_suelos = _leer_json(RUTA_SUELOS)
	print("RECOLECCION: definiciones ", (definiciones.get("nodos", []) as Array).size(), " | recursos naturales activos")

func _leer_json(ruta: String) -> Dictionary:
	if not FileAccess.file_exists(ruta):
		push_warning("RECOLECCION: falta " + ruta)
		return {}
	var archivo := FileAccess.open(ruta, FileAccess.READ)
	if archivo == null:
		return {}
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	return contenido if contenido is Dictionary else {}

func on_evento(nombre_evento: String, datos: Dictionary) -> void:
	if nombre_evento == "planeta_generado":
		crear_nodos_planetarios()
	elif nombre_evento == "bloque_minado":
		retirar_nodos_sin_suelo(datos)

func _process(delta: float) -> void:
	temporizador_rebrote += delta
	if temporizador_rebrote < 5.0:
		return
	temporizador_rebrote = 0.0
	if host == null or semilla_actual == "":
		return
	var estado: Dictionary = _estado_planeta()
	var recolectados: Dictionary = estado.get("recolectados", {})
	var ahora: float = Time.get_unix_time_from_system()
	var necesita_regenerar: bool = false
	for id_nodo_var in recolectados.keys():
		var partes: PackedStringArray = str(id_nodo_var).split("_")
		if partes.size() < 3:
			continue
		var definicion_nodo: Dictionary = _definicion_nodo(str(partes[1]))
		var intervalo: float = float(definicion_nodo.get("rebrote_segundos", 0.0))
		if intervalo > 0.0 and ahora - float(recolectados[id_nodo_var]) >= intervalo:
			recolectados.erase(id_nodo_var)
			necesita_regenerar = true
	estado["recolectados"] = recolectados
	estados_por_planeta[semilla_actual] = estado
	if necesita_regenerar:
		crear_nodos_planetarios()

func _estado_planeta() -> Dictionary:
	if not estados_por_planeta.has(semilla_actual):
		estados_por_planeta[semilla_actual] = {"recolectados": {}}
	var estado: Dictionary = estados_por_planeta[semilla_actual]
	if not estado.has("recolectados") or not (estado["recolectados"] is Dictionary):
		estado["recolectados"] = {}
	return estado

func crear_nodos_planetarios() -> void:
	if host == null:
		return
	var perfil: Dictionary = host.get("perfil_actual")
	semilla_actual = str(int(perfil.get("semilla", 731)))
	_borrar_nodos_visuales()
	var definiciones_nodos: Variant = definiciones.get("nodos", [])
	if not (definiciones_nodos is Array) or definiciones_nodos.is_empty():
		return
	var estado: Dictionary = _estado_planeta()
	var recolectados: Dictionary = estado.get("recolectados", {})
	var rng := RandomNumberGenerator.new()
	rng.seed = int(semilla_actual) + 82173
	var altura_array: Variant = host.get("alturas_superficie")
	if not (altura_array is Array) or altura_array.is_empty():
		return
	var ancho: int = altura_array.size()
	var voxeles_host: Array = host.get("voxeles")
	if voxeles_host.is_empty() or not (voxeles_host[0] is Array):
		return
	var profundidad: int = (voxeles_host[0] as Array).size()
	var mundo: Node3D = host.get("mundo")
	if mundo == null:
		return
	var creados: int = 0
	var intentos: int = 0
	var objetivo: int = int(definiciones.get("nodos_por_planeta", 42))
	while creados < objetivo and intentos < objetivo * 9:
		intentos += 1
		var cx: int = rng.randi_range(1, ancho - 2)
		var cz: int = rng.randi_range(1, profundidad - 2)
		var wx: float = float(cx) - float(ancho) / 2.0 + 0.5
		var wz: float = float(cz) - float(profundidad) / 2.0 + 0.5
		if Vector2(wx, wz).length() < 3.2:
			continue
		var altura: float = float(host.call("altura_superficie_en", wx, wz))
		if altura <= 0.5:
			continue
		var tipo_superficie: int = int(host.call("obtener_bloque", cx, int(altura) - 1, cz))
		if tipo_superficie == 0 or tipo_superficie == 8:
			continue
		var tipo_nodo: String = _elegir_tipo_nodo(rng, tipo_superficie, perfil)
		if tipo_nodo == "":
			continue
		var definicion_nodo: Dictionary = _definicion_nodo(tipo_nodo)
		if definicion_nodo.is_empty():
			continue
		var id_nodo: String = "%s_%s_%d_%d" % [semilla_actual, tipo_nodo, cx, cz]
		if nodos_visuales.has(id_nodo):
			continue
		var intervalo: float = float(definicion_nodo.get("rebrote_segundos", 0.0))
		if recolectados.has(id_nodo):
			var momento: float = float(recolectados[id_nodo])
			if intervalo <= 0.0 or Time.get_unix_time_from_system() - momento < intervalo:
				continue
			recolectados.erase(id_nodo)
		var cantidad: int = rng.randi_range(int(definicion_nodo.get("cantidad_min", 1)), int(definicion_nodo.get("cantidad_max", 2)))
		var datos_nodo: Dictionary = {
			"id": id_nodo,
			"tipo": tipo_nodo,
			"nombre": str(definicion_nodo.get("nombre", tipo_nodo.capitalize())),
			"item": str(definicion_nodo.get("item", tipo_nodo)),
			"cantidad": cantidad,
			"herramienta": str(definicion_nodo.get("herramienta", "")),
			"rebrote_segundos": intervalo,
			"x": wx,
			"y": altura,
			"z": wz,
			"celda_x": cx,
			"celda_z": cz
		}
		_crear_visual_natural(mundo, datos_nodo, rng.randf_range(-PI, PI))
		creados += 1
	estado["recolectados"] = recolectados
	estados_por_planeta[semilla_actual] = estado
	print("RECOLECCION: ", creados, " nodos naturales activos en ", str(perfil.get("nombre", "planeta")), " | semilla ", semilla_actual)

func _elegir_tipo_nodo(rng: RandomNumberGenerator, superficie: int, perfil: Dictionary) -> String:
	var humedad: float = float(perfil.get("humedad", 0.0))
	var temperatura: float = float(perfil.get("temperatura", 0.0))
	if superficie in [2, 3] and humedad >= 0.12 and temperatura > -0.58:
		var tirada: float = rng.randf()
		if tirada < 0.27:
			return "rama"
		if tirada < 0.48:
			return "fibra"
		if tirada < 0.66:
			return "hoja"
		if tirada < 0.79:
			return "tronco"
		return "piedra"
	if superficie == 9:
		return "arcilla" if humedad > 0.2 and rng.randf() < 0.24 else "piedra"
	if superficie == 10:
		return "piedra" if rng.randf() < 0.7 else "rama"
	if superficie == 13:
		return "piedra"
	if superficie == 11 or temperatura <= -0.58:
		return "piedra" if rng.randf() < 0.88 else "fibra"
	if humedad > 0.2 and rng.randf() < 0.12:
		return "arcilla"
	return "piedra" if rng.randf() < 0.78 else "rama"

func _definicion_nodo(id: String) -> Dictionary:
	var lista: Variant = definiciones.get("nodos", [])
	if not (lista is Array):
		return {}
	for item in lista:
		if item is Dictionary and str(item.get("id", "")) == id:
			return item
	return {}

func _crear_visual_natural(padre: Node3D, datos: Dictionary, giro: float) -> void:
	var tipo: String = str(datos.get("tipo", "piedra"))
	var raiz := StaticBody3D.new()
	raiz.name = "Natural_" + str(datos.get("id", tipo))
	raiz.position = Vector3(float(datos.get("x", 0.0)), float(datos.get("y", 0.0)), float(datos.get("z", 0.0)))
	raiz.rotation.y = giro
	raiz.collision_layer = 1
	raiz.collision_mask = 1
	for clave in ["id", "tipo", "nombre", "item", "cantidad", "herramienta", "rebrote_segundos", "celda_x", "celda_z", "y"]:
		if datos.has(clave):
			raiz.set_meta("natural_" + clave, datos[clave])
	raiz.set_meta("recurso_natural", true)
	var color: Color = Color("#8b7254")
	var tamano := Vector3(0.55, 0.45, 0.4)
	var mesh: Mesh
	var forma: Shape3D = null
	match tipo:
		"rama":
			var caja := BoxMesh.new()
			caja.size = Vector3(0.78, 0.12, 0.14)
			mesh = caja
			var caja_col := BoxShape3D.new()
			caja_col.size = Vector3(0.82, 0.2, 0.22)
			forma = caja_col
			color = Color("#876344")
			tamano = Vector3(0.78, 0.12, 0.14)
		"tronco":
			var cilindro := CylinderMesh.new()
			cilindro.top_radius = 0.19
			cilindro.bottom_radius = 0.23
			cilindro.height = 0.72
			cilindro.radial_segments = 6
			mesh = cilindro
			var col_cilindro := CylinderShape3D.new()
			col_cilindro.radius = 0.23
			col_cilindro.height = 0.72
			forma = col_cilindro
			color = Color("#75553d")
			tamano = Vector3(0.46, 0.72, 0.46)
		"fibra":
			var cono := CylinderMesh.new()
			cono.top_radius = 0.02
			cono.bottom_radius = 0.20
			cono.height = 0.42
			cono.radial_segments = 5
			mesh = cono
			var col_fibra := SphereShape3D.new()
			col_fibra.radius = 0.24
			forma = col_fibra
			color = Color("#b8bd70")
		"hoja":
			var hoja_mesh := SphereMesh.new()
			hoja_mesh.radius = 0.32
			hoja_mesh.height = 0.18
			hoja_mesh.radial_segments = 6
			hoja_mesh.rings = 3
			mesh = hoja_mesh
			var hoja_col := SphereShape3D.new()
			hoja_col.radius = 0.28
			forma = hoja_col
			color = Color("#699b68")
		"arcilla":
			var arcilla_mesh := SphereMesh.new()
			arcilla_mesh.radius = 0.30
			arcilla_mesh.height = 0.24
			arcilla_mesh.radial_segments = 5
			arcilla_mesh.rings = 3
			mesh = arcilla_mesh
			var arcilla_col := SphereShape3D.new()
			arcilla_col.radius = 0.28
			forma = arcilla_col
			color = Color("#b17658")
		_:
			var roca_mesh := SphereMesh.new()
			roca_mesh.radius = 0.29
			roca_mesh.height = 0.4
			roca_mesh.radial_segments = 5
			roca_mesh.rings = 3
			mesh = roca_mesh
			var roca_col := SphereShape3D.new()
			roca_col.radius = 0.27
			forma = roca_col
			color = Color("#8b9398")
	var visual := MeshInstance3D.new()
	visual.name = "Visual"
	visual.mesh = mesh
	visual.position.y = maxf(0.18, tamano.y * 0.5)
	visual.scale = Vector3(1.0, 1.0, 1.0)
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.94
	material.metallic = 0.0
	visual.material_override = material
	visual.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	raiz.add_child(visual)
	if forma != null:
		var colision := CollisionShape3D.new()
		colision.shape = forma
		colision.position.y = visual.position.y
		if tipo == "rama":
			colision.rotation.y = 0.25
		raiz.add_child(colision)
	padre.add_child(raiz)
	nodos_visuales[str(datos.get("id", ""))] = raiz

func _borrar_nodos_visuales() -> void:
	for valor in nodos_visuales.values():
		if is_instance_valid(valor):
			(valor as Node).queue_free()
	nodos_visuales.clear()

func procesar_tecla(evento: InputEvent) -> bool:
	if not (evento is InputEventKey) or not evento.pressed or evento.echo:
		return false
	if evento.keycode != KEY_G:
		return false
	if host == null:
		return true
	if bool(host.get("modo_construccion")):
		host.call("aviso", "Desactiva la construccion con B para recolectar materiales naturales (G).", 3.0)
		return true
	var resultado: Dictionary = host.call("obtener_objetivo")
	if resultado.is_empty():
		host.call("aviso", "Apunta a una rama, piedra, fibra, hoja, tronco o deposito de arcilla y pulsa G.", 3.0)
		return true
	var objetivo: Variant = resultado.get("collider")
	if not (objetivo is Node) or not (objetivo as Node).has_meta("recurso_natural"):
		host.call("aviso", "Ese objetivo no es un recurso natural recolectable.", 2.5)
		return true
	var nodo: Node = objetivo as Node
	var item: String = str(nodo.get_meta("natural_item", ""))
	var herramienta: String = str(nodo.get_meta("natural_herramienta", ""))
	var inventario: Dictionary = host.get("inventario")
	if herramienta != "" and int(inventario.get(herramienta, 0)) <= 0:
		host.call("aviso", "Necesitas " + str(_nombre_item(herramienta)) + " para obtener ese material.", 3.5)
		return true
	var cantidad: int = maxi(1, int(nodo.get_meta("natural_cantidad", 1)))
	var nombre: String = str(nodo.get_meta("natural_nombre", item.capitalize()))
	inventario[item] = int(inventario.get(item, 0)) + cantidad
	var id_nodo: String = str(nodo.get_meta("natural_id", ""))
	var estado: Dictionary = _estado_planeta()
	var recolectados: Dictionary = estado.get("recolectados", {})
	recolectados[id_nodo] = Time.get_unix_time_from_system()
	estado["recolectados"] = recolectados
	estados_por_planeta[semilla_actual] = estado
	var celda_x: int = int(nodo.get_meta("natural_celda_x", -1))
	var celda_z: int = int(nodo.get_meta("natural_celda_z", -1))
	nodos_visuales.erase(id_nodo)
	nodo.queue_free()
	total_recolectado += cantidad
	host.call("actualizar_etiqueta_inventario")
	host.call("guardar_partida_persistente")
	host.call("marcar_progreso_sucio")
	host.call("emitir_evento", "material_natural_recolectado", {"id_material": item, "cantidad": cantidad, "nombre": nombre})
	host.call("aviso", "Recolectaste " + nombre + " x" + str(cantidad) + ".", 3.0)
	print("MATERIAL NATURAL RECOLECTADO: ", item, " x", cantidad, " | planeta ", semilla_actual, " | celda ", celda_x, ",", celda_z)
	return true

func procesar_bloque_minado(celda: Vector3i, tipo_bloque: int, _datos_bloque: Dictionary) -> void:
	var bloques: Dictionary = datos_suelos.get("bloques", {})
	var regla: Variant = bloques.get(str(tipo_bloque), {})
	if not (regla is Dictionary):
		return
	var inventario: Dictionary = host.get("inventario")
	var gotas: Variant = regla.get("drops", {})
	if gotas is Dictionary:
		for item_var in gotas.keys():
			var item: String = str(item_var)
			var cantidad: int = int(gotas[item_var])
			inventario[item] = int(inventario.get(item, 0)) + cantidad
			host.call("emitir_evento", "material_natural_recolectado", {"id_material": item, "cantidad": cantidad, "nombre": _nombre_item(item), "origen": "geologia"})
	var condicionales: Variant = regla.get("drops_condicionales", [])
	if condicionales is Array:
		var perfil: Dictionary = host.get("perfil_actual")
		var humedad: float = float(perfil.get("humedad", 0.0))
		var rng := RandomNumberGenerator.new()
		rng.randomize()
		for cond_var in condicionales:
			if not (cond_var is Dictionary):
				continue
			var cond: Dictionary = cond_var
			if humedad >= float(cond.get("humedad_min", 0.0)) and rng.randf() <= float(cond.get("probabilidad", 0.0)):
				var id_item: String = str(cond.get("id", ""))
				if id_item != "":
					inventario[id_item] = int(inventario.get(id_item, 0)) + int(cond.get("cantidad", 1))
					host.call("emitir_evento", "material_natural_recolectado", {"id_material": id_item, "cantidad": int(cond.get("cantidad", 1)), "nombre": _nombre_item(id_item)})
	var registrados: Array = []
	if gotas is Dictionary:
		for id_dado in gotas.keys():
			registrados.append(str(id_dado) + " x" + str(int(gotas[id_dado])))
	if not registrados.is_empty():
		host.call("aviso", "Material geologico: " + ", ".join(registrados) + ".", 2.3)

func _nombre_item(id_item: String) -> String:
	if host != null:
		var industria: Variant = host.get("m_industria")
		if industria != null and is_instance_valid(industria) and industria.has_method("nombre_item"):
			return str(industria.call("nombre_item", id_item))
	return id_item.capitalize()

func retirar_nodos_sin_suelo(datos: Dictionary) -> void:
	var celda_var: Variant = datos.get("celda", Vector3i(-1, -1, -1))
	if not (celda_var is Vector3i):
		return
	var celda: Vector3i = celda_var
	for id_nodo in nodos_visuales.keys().duplicate():
		var nodo: Variant = nodos_visuales[id_nodo]
		if not is_instance_valid(nodo):
			nodos_visuales.erase(id_nodo)
			continue
		if int(nodo.get_meta("natural_celda_x", -100)) == celda.x and int(nodo.get_meta("natural_celda_z", -100)) == celda.z and int(nodo.get_meta("natural_y", -100)) >= celda.y:
			nodo.queue_free()
			nodos_visuales.erase(id_nodo)

func serializar() -> Dictionary:
	return {"estados_por_planeta": estados_por_planeta, "total_recolectado": total_recolectado}

func restaurar(datos: Dictionary) -> void:
	var estados: Variant = datos.get("estados_por_planeta", {})
	if estados is Dictionary:
		estados_por_planeta = estados
	total_recolectado = int(datos.get("total_recolectado", 0))

func texto_depuracion() -> String:
	return "recoleccion: nodos activos " + str(nodos_visuales.size()) + " | materiales recogidos " + str(total_recolectado)
