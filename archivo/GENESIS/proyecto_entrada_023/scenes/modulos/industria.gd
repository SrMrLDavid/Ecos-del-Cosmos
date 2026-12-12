extends Node

# Entrada 014 — Industria, investigacion y tecnologia.
#
# * Puntos de investigacion (RP) que se ganan al descubrir: minerales, Ecos, construir piezas...
# * Recetas de fabricacion (data/recetas.json): convierten minerales en lingotes, vidrio, cobre...
# * Arbol tecnologico (data/tecnologia.json): cuesta RP + materiales fabricados y da bonos
#   (radio de escaner, devolucion al desmontar, oxigeno, luz, cria, etc.).
#
# Las reglas son datos puros en JSON: portables a Unity/Unreal sin reescribir la logica.

const RUTA_RECETAS := "res://data/recetas.json"
const RUTA_TECNOLOGIA := "res://data/tecnologia.json"

var id_modulo: String = "industria"
var host = null

var recetas: Array = []
var tecnologias: Array = []
var nombres_items: Dictionary = {}

var rp: int = 0
var tecnologias_desbloqueadas: Dictionary = {}
var minerales_vistos: Dictionary = {}
var piezas_vistas: Dictionary = {}
var fabricados: Dictionary = {}
var extracciones_totales: int = 0
var discos_estatica: int = 0
var etiqueta_hud: Label = null


func iniciar(h) -> void:
	host = h
	cargar_recetas()
	cargar_tecnologias()
	etiqueta_hud = host.call("nuevo_panel_hud", "der_abajo")
	actualizar_hud()
	print("INDUSTRIA: ", recetas.size(), " recetas | ", tecnologias.size(), " tecnologias")


func leer_json(ruta: String) -> Dictionary:
	if not FileAccess.file_exists(ruta):
		push_warning("INDUSTRIA: falta " + ruta)
		return {}
	var archivo := FileAccess.open(ruta, FileAccess.READ)
	if archivo == null:
		return {}
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if contenido is Dictionary:
		return contenido
	push_warning("INDUSTRIA: JSON invalido en " + ruta)
	return {}


func cargar_recetas() -> void:
	var datos: Dictionary = leer_json(RUTA_RECETAS)
	var lista: Variant = datos.get("recetas", [])
	if lista is Array:
		recetas = lista
	var nombres: Variant = datos.get("nombres_items", {})
	if nombres is Dictionary:
		nombres_items = nombres


func cargar_tecnologias() -> void:
	var datos: Dictionary = leer_json(RUTA_TECNOLOGIA)
	var lista: Variant = datos.get("tecnologias", [])
	if lista is Array:
		tecnologias = lista


# --- consulta -------------------------------------------------------------

func nombre_item(id_item: String) -> String:
	if nombres_items.has(id_item):
		return str(nombres_items[id_item])
	var catalogo: Dictionary = host.get("catalogo_materiales")
	if catalogo.has(id_item):
		var info: Dictionary = catalogo[id_item]
		return str(info.get("nombre_cientifico", id_item))
	return id_item.capitalize()


func tiene_tecnologia(id_tecnologia: String) -> bool:
	return bool(tecnologias_desbloqueadas.get(id_tecnologia, false))


func efecto(nombre_efecto: String) -> float:
	var total: float = 0.0
	for tec in tecnologias:
		var id_tec: String = str((tec as Dictionary).get("id", ""))
		if not tiene_tecnologia(id_tec):
			continue
		var efectos: Dictionary = (tec as Dictionary).get("efectos", {})
		if efectos.has(nombre_efecto):
			total += float(efectos[nombre_efecto])
	return total


func cantidad(id_item: String) -> int:
	var inventario: Dictionary = host.get("inventario")
	return int(inventario.get(id_item, 0))


func texto_costes(entradas: Dictionary) -> String:
	var partes: Array[String] = []
	for id_item in entradas.keys():
		partes.append(nombre_item(str(id_item)) + " x" + str(int(entradas[id_item])) + " (" + str(cantidad(str(id_item))) + ")")
	return ", ".join(partes)


# --- investigacion --------------------------------------------------------

func agregar_rp(cantidad_rp: int, motivo: String) -> void:
	rp += cantidad_rp
	print("RP +", cantidad_rp, " (", motivo, ") | total: ", rp)
	if host != null and motivo != "depuracion":
		host.call("aviso", "+" + str(cantidad_rp) + " RP — " + motivo, 2.5)
	elif host != null:
		host.call("aviso", "DEPURACION: +" + str(cantidad_rp) + " RP", 2.0)
	actualizar_hud()
	host.call("marcar_progreso_sucio")


func on_evento(nombre_evento: String, datos: Dictionary) -> void:
	match nombre_evento:
		"veta_revelada":
			var id_veta: String = str(datos.get("id_material", ""))
			if id_veta != "" and not minerales_vistos.has(id_veta):
				minerales_vistos[id_veta] = true
				agregar_rp(1, "veta detectada: " + nombre_item(id_veta))
		"mineral_examinado":
			var id_ex: String = str(datos.get("id_material", ""))
			if id_ex != "" and not minerales_vistos.has(id_ex):
				minerales_vistos[id_ex] = true
				agregar_rp(1, "mineral examinado: " + nombre_item(id_ex))
		"recurso_extraido":
			var id_mat: String = str(datos.get("id_material", ""))
			extracciones_totales += 1
			if id_mat != "" and not minerales_vistos.has(id_mat):
				minerales_vistos[id_mat] = true
				agregar_rp(2, "primer " + nombre_item(id_mat) + " extraido")
			elif extracciones_totales % 10 == 0:
				agregar_rp(1, "experiencia de extraccion")
		"material_natural_recolectado":
			var id_natural: String = str(datos.get("id_material", ""))
			if id_natural != "" and not minerales_vistos.has(id_natural):
				minerales_vistos[id_natural] = true
				agregar_rp(1, "primer material natural: " + nombre_item(id_natural))
		"pieza_colocada":
			var tipo: String = str(datos.get("tipo", ""))
			if tipo != "" and not piezas_vistas.has(tipo):
				piezas_vistas[tipo] = true
				agregar_rp(1, "primera pieza construida: " + tipo)
		"eco_descubierto":
			agregar_rp(3, "nuevo Eco catalogado")
		"eco_domesticado":
			agregar_rp(4, "Eco vinculado")
		"estatica_disuelta":
			discos_estatica += 1
			if discos_estatica <= 3:
				agregar_rp(2, "Estatica disuelta")
	actualizar_hud()


# --- fabricacion ----------------------------------------------------------

func receta_disponible(receta: Dictionary) -> bool:
	var req: String = str(receta.get("requiere_tecnologia", ""))
	return req == "" or tiene_tecnologia(req)


func puede_fabricar(receta: Dictionary) -> bool:
	if not receta_disponible(receta):
		return false
	var entradas: Dictionary = receta.get("entradas", {})
	for id_item in entradas.keys():
		if cantidad(str(id_item)) < int(entradas[id_item]):
			return false
	return true


func fabricar(id_receta: String) -> bool:
	for receta_var in recetas:
		var receta: Dictionary = receta_var
		if str(receta.get("id", "")) != id_receta:
			continue
		if not receta_disponible(receta):
			host.call("aviso", "Necesitas la tecnologia: " + str(receta.get("requiere_tecnologia", "")), 3.0)
			return false
		if not puede_fabricar(receta):
			host.call("aviso", "Materiales insuficientes: " + texto_costes(receta.get("entradas", {})), 3.5)
			return false
		var inventario: Dictionary = host.get("inventario")
		var entradas: Dictionary = receta.get("entradas", {})
		for id_item in entradas.keys():
			inventario[str(id_item)] = int(inventario.get(str(id_item), 0)) - int(entradas[id_item])
		var salidas: Dictionary = receta.get("salidas", {})
		for id_salida in salidas.keys():
			inventario[str(id_salida)] = int(inventario.get(str(id_salida), 0)) + int(salidas[id_salida])
			fabricados[str(id_salida)] = int(fabricados.get(str(id_salida), 0)) + int(salidas[id_salida])
		host.call("actualizar_etiqueta_inventario")
		host.call("guardar_partida_persistente")
		host.call("aviso", "Fabricado: " + str(receta.get("nombre", id_receta)), 2.5)
		host.call("emitir_evento", "fabricado", {"id": id_receta})
		return true
	return false


# --- tecnologia -----------------------------------------------------------

func tecnologia_por_id(id_tecnologia: String) -> Dictionary:
	for tec in tecnologias:
		if str((tec as Dictionary).get("id", "")) == id_tecnologia:
			return tec
	return {}


func prerrequisitos_cumplidos(tec: Dictionary) -> bool:
	var requiere: Array = tec.get("requiere", [])
	for id_req in requiere:
		if not tiene_tecnologia(str(id_req)):
			return false
	return true


func puede_desbloquear(tec: Dictionary) -> bool:
	if tiene_tecnologia(str(tec.get("id", ""))):
		return false
	if not prerrequisitos_cumplidos(tec):
		return false
	if rp < int(tec.get("coste_rp", 0)):
		return false
	var items: Dictionary = tec.get("coste_items", {})
	for id_item in items.keys():
		if cantidad(str(id_item)) < int(items[id_item]):
			return false
	return true


func desbloquear(id_tecnologia: String) -> bool:
	var tec: Dictionary = tecnologia_por_id(id_tecnologia)
	if tec.is_empty():
		return false
	if tiene_tecnologia(id_tecnologia):
		host.call("aviso", "Ya tienes esa tecnologia.", 2.0)
		return false
	if not prerrequisitos_cumplidos(tec):
		host.call("aviso", "Faltan tecnologias previas.", 2.5)
		return false
	if rp < int(tec.get("coste_rp", 0)):
		host.call("aviso", "Faltan puntos de investigacion: " + str(int(tec.get("coste_rp", 0))) + " RP (tienes " + str(rp) + ").", 3.0)
		return false
	var items: Dictionary = tec.get("coste_items", {})
	for id_item in items.keys():
		if cantidad(str(id_item)) < int(items[id_item]):
			host.call("aviso", "Faltan materiales: " + texto_costes(items), 3.5)
			return false
	rp -= int(tec.get("coste_rp", 0))
	var inventario: Dictionary = host.get("inventario")
	for id_item in items.keys():
		inventario[str(id_item)] = int(inventario.get(str(id_item), 0)) - int(items[id_item])
	tecnologias_desbloqueadas[id_tecnologia] = true
	host.call("actualizar_etiqueta_inventario")
	host.call("guardar_partida_persistente")
	host.call("aviso", "TECNOLOGIA: " + str(tec.get("nombre", id_tecnologia)) + " — " + str(tec.get("descripcion", "")), 5.0)
	host.call("emitir_evento", "tecnologia_desbloqueada", {"id": id_tecnologia})
	actualizar_hud()
	return true


# --- HUD y persistencia ---------------------------------------------------

func actualizar_hud() -> void:
	if etiqueta_hud == null:
		return
	etiqueta_hud.text = "RP: " + str(rp) + " | Tecnologías: " + str(tecnologias_desbloqueadas.size()) + "/" + str(tecnologias.size()) + " | K cuaderno · T fabricar"


func serializar() -> Dictionary:
	return {
		"rp": rp,
		"tecnologias": tecnologias_desbloqueadas.keys(),
		"minerales_vistos": minerales_vistos.keys(),
		"piezas_vistas": piezas_vistas.keys(),
		"fabricados": fabricados,
		"extracciones": extracciones_totales,
		"discos_estatica": discos_estatica
	}


func restaurar(datos: Dictionary) -> void:
	rp = int(datos.get("rp", 0))
	tecnologias_desbloqueadas.clear()
	for id_tec in datos.get("tecnologias", []):
		tecnologias_desbloqueadas[str(id_tec)] = true
	minerales_vistos.clear()
	for id_min in datos.get("minerales_vistos", []):
		minerales_vistos[str(id_min)] = true
	piezas_vistas.clear()
	for id_pieza in datos.get("piezas_vistas", []):
		piezas_vistas[str(id_pieza)] = true
	var fab: Variant = datos.get("fabricados", {})
	if fab is Dictionary:
		fabricados = fab
	extracciones_totales = int(datos.get("extracciones", 0))
	discos_estatica = int(datos.get("discos_estatica", 0))
	actualizar_hud()


func texto_depuracion() -> String:
	return "industria: RP " + str(rp) + " | techs " + str(tecnologias_desbloqueadas.size()) + " | minerales vistos " + str(minerales_vistos.size())
