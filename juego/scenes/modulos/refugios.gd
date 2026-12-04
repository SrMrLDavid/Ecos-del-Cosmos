extends Node

# Entrada 016-C — Refugios por niveles, con costos, prefabs y colision sencilla.
# Los requisitos, costos y efectos se encuentran en data/refugios.json.

const RUTA_REFUGIOS := "res://data/refugios.json"

var id_modulo: String = "refugios"
var host = null
var datos_refugios: Dictionary = {}

func iniciar(h) -> void:
	host = h
	datos_refugios = _leer_json(RUTA_REFUGIOS)
	print("REFUGIOS: ", (datos_refugios.get("refugios", []) as Array).size(), " niveles disponibles")

func _leer_json(ruta: String) -> Dictionary:
	if not FileAccess.file_exists(ruta):
		push_warning("REFUGIOS: falta " + ruta)
		return {}
	var archivo := FileAccess.open(ruta, FileAccess.READ)
	if archivo == null:
		return {}
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	return contenido if contenido is Dictionary else {}

func es_refugio(id_pieza: String) -> bool:
	return id_pieza.begins_with("refugio_")

func definicion_refugio(id_pieza: String) -> Dictionary:
	var lista: Variant = datos_refugios.get("refugios", [])
	if not (lista is Array):
		return {}
	for item in lista:
		if item is Dictionary and str(item.get("id", "")) == id_pieza:
			return item
	return {}

func costes_refugio(id_pieza: String) -> Dictionary:
	var definicion: Dictionary = definicion_refugio(id_pieza)
	var costes: Variant = definicion.get("costes", {})
	return costes if costes is Dictionary else {}

func validar_refugio(id_pieza: String) -> String:
	var definicion: Dictionary = definicion_refugio(id_pieza)
	if definicion.is_empty():
		return "No existe la definicion de ese refugio."
	var herramienta: String = str(definicion.get("requiere_herramienta", ""))
	if herramienta != "":
		var inventario: Dictionary = host.get("inventario")
		if int(inventario.get(herramienta, 0)) <= 0:
			return "Este refugio necesita la herramienta: " + _nombre_item(herramienta) + "."
	var tecnologia: String = str(definicion.get("requiere_tecnologia", ""))
	if tecnologia != "":
		var industria: Variant = host.get("m_industria")
		if industria == null or not is_instance_valid(industria) or not bool(industria.call("tiene_tecnologia", tecnologia)):
			return "Necesitas investigar la tecnologia: " + tecnologia + "."
	return ""

func _nombre_item(id_item: String) -> String:
	var industria: Variant = host.get("m_industria")
	if industria != null and is_instance_valid(industria) and industria.has_method("nombre_item"):
		return str(industria.call("nombre_item", id_item))
	return id_item.capitalize()

func crear_visual_refugio(registro: Dictionary) -> void:
	var padre: Node3D = host.get("nodo_edificaciones")
	if padre == null:
		return
	var id_pieza: String = str(registro.get("tipo", "refugio_ramas"))
	var definicion: Dictionary = definicion_refugio(id_pieza)
	if definicion.is_empty():
		return
	var raiz := StaticBody3D.new()
	raiz.name = "Edificacion_" + str(registro.get("id", id_pieza))
	raiz.collision_layer = 1
	raiz.collision_mask = 1
	raiz.position = Vector3(float(registro.get("x", 0.0)), float(registro.get("y", 0.0)), float(registro.get("z", 0.0)))
	raiz.rotation.y = PI * 0.5 if int(registro.get("rotacion", 0)) == 1 else 0.0
	raiz.set_meta("edificacion_id", str(registro.get("id", "")))
	raiz.set_meta("tipo_pieza", id_pieza)
	padre.add_child(raiz)
	var nivel: int = int(definicion.get("nivel", 1))
	var madera := Color("#8c6948")
	var hoja := Color("#647f55")
	var piedra := Color("#9a9588")
	var metal := Color("#6b8795")
	match nivel:
		1:
			# Cobertizo simple: cuatro postes, cubierta inclinada y faldones laterales.
			_box(raiz, "Poste_A", Vector3(0.12, 1.05, 0.12), Vector3(-0.95, 0.52, -0.85), madera)
			_box(raiz, "Poste_B", Vector3(0.12, 1.05, 0.12), Vector3(0.95, 0.52, -0.85), madera)
			_box(raiz, "Poste_C", Vector3(0.12, 1.05, 0.12), Vector3(-0.95, 0.52, 0.85), madera)
			_box(raiz, "Poste_D", Vector3(0.12, 1.05, 0.12), Vector3(0.95, 0.52, 0.85), madera)
			_box(raiz, "Cubierta_Izq", Vector3(1.28, 0.12, 2.05), Vector3(-0.33, 1.12, 0.0), hoja, Vector3(0.0, 0.0, -0.42))
			_box(raiz, "Cubierta_Der", Vector3(1.28, 0.12, 2.05), Vector3(0.33, 1.12, 0.0), hoja, Vector3(0.0, 0.0, 0.42))
			_box(raiz, "Faldon_Trasero", Vector3(0.12, 0.7, 1.65), Vector3(-0.89, 0.38, 0.0), hoja)
		2:
			# Cabaña de troncos, con entrada abierta por delante.
			_box(raiz, "Muro_Izq", Vector3(0.2, 1.55, 2.15), Vector3(-1.02, 0.78, 0.0), madera)
			_box(raiz, "Muro_Der", Vector3(0.2, 1.55, 2.15), Vector3(1.02, 0.78, 0.0), madera)
			_box(raiz, "Muro_Trasero", Vector3(2.12, 1.55, 0.2), Vector3(0.0, 0.78, -1.02), madera)
			_box(raiz, "Entrada_Izq", Vector3(0.58, 1.4, 0.16), Vector3(-0.73, 0.7, 1.02), madera)
			_box(raiz, "Entrada_Der", Vector3(0.58, 1.4, 0.16), Vector3(0.73, 0.7, 1.02), madera)
			_box(raiz, "Dintel", Vector3(0.9, 0.18, 0.16), Vector3(0.0, 1.42, 1.02), madera)
			_box(raiz, "Techo", Vector3(2.45, 0.18, 2.45), Vector3(0.0, 1.64, 0.0), Color("#70513c"))
		3:
			# Casa de piedra/adobe: paredes mas gruesas y techo sencillo.
			_box(raiz, "Muro_Izq", Vector3(0.3, 1.7, 2.2), Vector3(-1.03, 0.85, 0.0), piedra)
			_box(raiz, "Muro_Der", Vector3(0.3, 1.7, 2.2), Vector3(1.03, 0.85, 0.0), piedra)
			_box(raiz, "Muro_Trasero", Vector3(2.2, 1.7, 0.3), Vector3(0.0, 0.85, -1.03), piedra)
			_box(raiz, "Entrada_Izq", Vector3(0.65, 1.5, 0.22), Vector3(-0.69, 0.75, 1.03), piedra)
			_box(raiz, "Entrada_Der", Vector3(0.65, 1.5, 0.22), Vector3(0.69, 0.75, 1.03), piedra)
			_box(raiz, "Dintel", Vector3(0.8, 0.22, 0.22), Vector3(0.0, 1.52, 1.03), piedra)
			_box(raiz, "Techo", Vector3(2.55, 0.22, 2.55), Vector3(0.0, 1.82, 0.0), Color("#645b52"))
		4:
			# Habitat industrial modular: marco metalico, paneles y ventanal.
			_box(raiz, "Marco_A", Vector3(0.16, 2.0, 0.16), Vector3(-1.05, 1.0, -1.05), metal)
			_box(raiz, "Marco_B", Vector3(0.16, 2.0, 0.16), Vector3(1.05, 1.0, -1.05), metal)
			_box(raiz, "Marco_C", Vector3(0.16, 2.0, 0.16), Vector3(-1.05, 1.0, 1.05), metal)
			_box(raiz, "Marco_D", Vector3(0.16, 2.0, 0.16), Vector3(1.05, 1.0, 1.05), metal)
			_box(raiz, "Panel_Izq", Vector3(0.12, 1.82, 2.08), Vector3(-1.02, 0.92, 0.0), metal)
			_box(raiz, "Panel_Der", Vector3(0.12, 1.82, 2.08), Vector3(1.02, 0.92, 0.0), metal)
			_box(raiz, "Panel_Trasero", Vector3(2.0, 1.82, 0.12), Vector3(0.0, 0.92, -1.02), metal)
			_box(raiz, "Puerta_A", Vector3(0.55, 1.8, 0.12), Vector3(-0.72, 0.9, 1.02), metal)
			_box(raiz, "Puerta_B", Vector3(0.55, 1.8, 0.12), Vector3(0.72, 0.9, 1.02), metal)
			_box(raiz, "Techo", Vector3(2.35, 0.16, 2.35), Vector3(0.0, 2.0, 0.0), Color("#587786"))
			_box(raiz, "Ventana", Vector3(0.02, 0.8, 0.65), Vector3(0.0, 1.15, -0.945), Color("#7ed9e8"), Vector3.ZERO, true)

func _box(padre: Node3D, nombre: String, tamano: Vector3, posicion: Vector3, color: Color, giro: Vector3 = Vector3.ZERO, solo_visual: bool = false) -> void:
	var caja := BoxMesh.new()
	caja.size = tamano
	var visual := MeshInstance3D.new()
	visual.name = nombre
	visual.mesh = caja
	visual.position = posicion
	visual.rotation = giro
	visual.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.92
	if color.a < 1.0:
		material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	visual.material_override = material
	padre.add_child(visual)
	if solo_visual:
		return
	var colision := CollisionShape3D.new()
	var forma := BoxShape3D.new()
	forma.size = tamano
	colision.shape = forma
	colision.position = posicion
	colision.rotation = giro
	padre.add_child(colision)

func evaluar_refugio_jugador() -> Dictionary:
	if host == null:
		return {}
	var jugador: Node3D = host.get("jugador")
	if jugador == null:
		return {}
	var mejor: Dictionary = {}
	var mejor_nivel: int = 0
	var piezas: Array = host.get("edificaciones_planeta")
	for pieza_var in piezas:
		if not (pieza_var is Dictionary):
			continue
		var pieza: Dictionary = pieza_var
		var tipo: String = str(pieza.get("tipo", ""))
		if not es_refugio(tipo):
			continue
		var nivel: int = int(definicion_refugio(tipo).get("nivel", 0))
		if nivel <= mejor_nivel:
			continue
		var dx: float = absf(float(pieza.get("x", 0.0)) - jugador.global_position.x)
		var dz: float = absf(float(pieza.get("z", 0.0)) - jugador.global_position.z)
		var dy: float = jugador.global_position.y - float(pieza.get("y", 0.0))
		if dx <= 1.25 and dz <= 1.25 and dy >= -0.2 and dy <= 2.65:
			mejor = definicion_refugio(tipo).duplicate(true)
			mejor_nivel = nivel
	# Compatibilidad: un refugio tradicional (dos paredes y un techo) sigue aportando
	# proteccion basica, aunque no selle oxigeno.
	if mejor.is_empty():
		var paredes: int = 0
		var techos: int = 0
		for pieza_var in piezas:
			if not (pieza_var is Dictionary):
				continue
			var pieza: Dictionary = pieza_var
			var tipo_tradicional: String = str(pieza.get("tipo", ""))
			var dx_trad: float = Vector2(float(pieza.get("x", 0.0)) - jugador.global_position.x, float(pieza.get("z", 0.0)) - jugador.global_position.z).length()
			if dx_trad > 5.0:
				continue
			if tipo_tradicional == "pared":
				paredes += 1
			elif tipo_tradicional == "techo" and float(pieza.get("y", 0.0)) > jugador.global_position.y + 0.5:
				techos += 1
		if paredes >= 2 and techos >= 1:
			mejor = {"nivel": 1, "nombre": "Refugio construido", "regeneracion": 0.35, "proteccion_termica": 0.18, "sella_oxigeno": false}
	return mejor

func serializar() -> Dictionary:
	return {"version": 1}

func restaurar(_datos: Dictionary) -> void:
	pass

func texto_depuracion() -> String:
	return "refugios: piezas " + str(_cantidad_refugios())

func _cantidad_refugios() -> int:
	var total: int = 0
	if host == null:
		return total
	var piezas: Array = host.get("edificaciones_planeta")
	for pieza in piezas:
		if pieza is Dictionary and es_refugio(str(pieza.get("tipo", ""))):
			total += 1
	return total
