extends Node2D

@onready var nave: Node2D = get_node_or_null("NaveJugador(SubNode)")

var panel_planeta: Control = null
var camara_espacial: Camera2D = null
var fondo_espacial: Node2D = null
var superficie: Node2D = null
var nodos_espaciales: Array[Node2D] = []

# Progreso científico y exploración persistentes entre sesiones.
var descubrimientos: Dictionary = {}
var ecos_observados: Dictionary = {}
var superficies_guardadas: Dictionary = {}
var fragmentos_resonantes_totales: int = 0
var mision_acceso: Control = null
var planeta_mision_acceso: Node2D = null
const RUTA_GUARDADO := "user://ecos_del_cosmos_save.json"
const RUTA_ESCENA_MISION := "res://scenes/misiones/terminal_expediciones.tscn"


func _ready() -> void:
	cargar_progreso()
	print("PRINCIPAL INICIADO")

	if nave == null:
		print("ERROR: No se encuentra la nave.")
		return

	camara_espacial = nave.get_node_or_null("CamaraExploracion") as Camera2D
	fondo_espacial = get_node_or_null("FondoEspacial(SubNode)") as Node2D

	panel_planeta = buscar_panel(self)

	if panel_planeta != null:
		panel_planeta.hide()
		print("PANEL PLANETA ENCONTRADO: ", panel_planeta.get_path())
	else:
		print("ERROR: No se encontró PanelPlaneta.")

	if fondo_espacial != null:
		nodos_espaciales.append(fondo_espacial)

	nodos_espaciales.append(nave)

	var total_planetas: int = 0

	for hijo in get_children():
		if hijo.name.begins_with("Planeta") and hijo is Node2D:
			hijo.set("nave", nave)
			nodos_espaciales.append(hijo as Node2D)
			total_planetas += 1
			print("REFERENCIA DE NAVE ENVIADA A: ", hijo.name)

	print("TOTAL DE PLANETAS CONECTADOS: ", total_planetas)


func buscar_panel(nodo: Node) -> Control:
	var nombre: String = str(nodo.name).to_lower()

	if nombre.begins_with("panelplaneta") and nodo is Control:
		if nodo.has_method("mostrar_planeta"):
			return nodo as Control

	for hijo in nodo.get_children():
		var encontrado: Control = buscar_panel(hijo)
		if encontrado != null:
			return encontrado

	return null


func abrir_panel_planeta(planeta: Node2D) -> void:
	if not is_instance_valid(panel_planeta):
		print("ERROR: El panel no está disponible.")
		return

	if panel_planeta.has_method("mostrar_planeta"):
		panel_planeta.call("mostrar_planeta", planeta)
		if is_instance_valid(nave):
			nave.set_process(false)
		print("PANEL ABIERTO: ", planeta.get("nombre_planeta"))


func cerrar_panel_planeta() -> void:
	if is_instance_valid(superficie):
		return
	for nodo in nodos_espaciales:
		if is_instance_valid(nodo):
			nodo.set_process(true)
	if is_instance_valid(nave):
		nave.set_process(true)


func abrir_mision_acceso(planeta: Node2D) -> void:
	if not is_instance_valid(planeta) or is_instance_valid(mision_acceso):
		return
	var capa := get_node_or_null("Interfaz") as CanvasLayer
	if capa == null:
		push_warning("EXPEDICIÓN: no se encuentra la capa de interfaz.")
		return
	var escena_mision := load(RUTA_ESCENA_MISION) as PackedScene
	if escena_mision == null:
		push_warning("EXPEDICIÓN: no se pudo cargar la escena de misión.")
		return
	var instancia := escena_mision.instantiate() as Control
	if instancia == null:
		push_warning("EXPEDICIÓN: la escena no tiene una raíz Control válida.")
		return
	planeta_mision_acceso = planeta
	if is_instance_valid(panel_planeta):
		panel_planeta.hide()
	for nodo in nodos_espaciales:
		if is_instance_valid(nodo):
			nodo.set_process(false)
	mision_acceso = instancia
	capa.add_child(instancia)
	if instancia.has_method("configurar_contexto"):
		instancia.call("configurar_contexto", str(planeta.get("nombre_planeta")), self)
	print("EXPEDICIÓN ABIERTA: Protocolo de Umbral | contexto: ", planeta.get("nombre_planeta"))


func cerrar_mision_acceso(reporte: Dictionary = {}) -> void:
	print("EXPEDICIÓN CERRADA: ", str(reporte.get("mision", "Protocolo de Umbral")), " | aciertos: ", str(reporte.get("respuestas_correctas", 0)), "/", str(reporte.get("total_casos", 0)))
	if is_instance_valid(mision_acceso):
		mision_acceso.queue_free()
	mision_acceso = null
	if is_instance_valid(planeta_mision_acceso) and is_instance_valid(panel_planeta):
		panel_planeta.call("mostrar_planeta", planeta_mision_acceso)
		for nodo in nodos_espaciales:
			if is_instance_valid(nodo):
				nodo.set_process(false)
		if is_instance_valid(nave):
			nave.set_process(false)
	else:
		for nodo in nodos_espaciales:
			if is_instance_valid(nodo):
				nodo.set_process(true)
		if is_instance_valid(nave):
			nave.set_process(true)
	planeta_mision_acceso = null


func entrar_superficie(planeta: Node2D) -> void:
	if not is_instance_valid(planeta):
		print("ERROR: El planeta seleccionado ya no existe.")
		return

	if is_instance_valid(superficie):
		return

	# Cargar el script antes de ocultar el espacio, para evitar dejar
	# la escena invisible si hubiera un problema con la ruta.
	var script_superficie: Script = load("res://scenes/superficie_planeta.gd") as Script
	if script_superficie == null:
		print("ERROR: No se pudo cargar superficie_planeta.gd.")
		return

	if panel_planeta != null:
		panel_planeta.hide()

	# Ocultar y pausar la escena espacial mientras exploramos la superficie.
	# Así los planetas no reaccionan a la tecla E durante la exploración.
	for nodo in nodos_espaciales:
		if is_instance_valid(nodo):
			nodo.hide()
			nodo.set_process(false)

	if is_instance_valid(camara_espacial):
		camara_espacial.enabled = false

	superficie = script_superficie.new() as Node2D
	superficie.name = "SuperficieExploracion"
	add_child(superficie)

	var ya_descubierto: bool = tiene_descubrimiento(planeta)
	var eco_ya_observado: bool = tiene_encuentro_eco(planeta)
	var estado_guardado: Dictionary = obtener_estado_superficie(planeta)
	superficie.call("iniciar", planeta, ya_descubierto, eco_ya_observado, estado_guardado)

	print("ATERRIZAJE EN: ", planeta.get("nombre_planeta"))


func salir_superficie() -> void:
	if is_instance_valid(superficie):
		if superficie.has_method("guardar_estado_actual"):
			superficie.call("guardar_estado_actual")
		superficie.queue_free()
		superficie = null

	# Restaurar los nodos y el procesamiento del espacio.
	for nodo in nodos_espaciales:
		if is_instance_valid(nodo):
			nodo.show()
			nodo.set_process(true)

	if is_instance_valid(camara_espacial):
		camara_espacial.enabled = true
		camara_espacial.make_current()

	print("REGRESO AL ESPACIO")


func clave_planeta(planeta: Node2D) -> String:
	# La semilla no cambia entre sesiones; el ID de instancia sí.
	return str(int(planeta.get("semilla")))


func cargar_progreso() -> void:
	if not FileAccess.file_exists(RUTA_GUARDADO):
		print("No existe una partida guardada. Se inicia una nueva exploración.")
		return
	var archivo := FileAccess.open(RUTA_GUARDADO, FileAccess.READ)
	if archivo == null:
		push_warning("No se pudo abrir el archivo de guardado.")
		return
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if not (contenido is Dictionary):
		push_warning("El archivo de guardado no contiene datos válidos; se usará una partida nueva.")
		return
	var datos: Dictionary = contenido
	var guardado_descubrimientos: Variant = datos.get("descubrimientos", {})
	var guardado_ecos: Variant = datos.get("ecos_observados", {})
	var guardado_superficies: Variant = datos.get("superficies", {})
	var guardado_fragmentos: Variant = datos.get("fragmentos_resonantes_totales", 0)
	if guardado_descubrimientos is Dictionary:
		descubrimientos = guardado_descubrimientos
	if guardado_ecos is Dictionary:
		ecos_observados = guardado_ecos
	if guardado_superficies is Dictionary:
		superficies_guardadas = guardado_superficies
	fragmentos_resonantes_totales = maxi(0, int(guardado_fragmentos))
	print("PARTIDA CARGADA: ", descubrimientos.size(), " resonadores, ", ecos_observados.size(), " observaciones de Ecos, ", superficies_guardadas.size(), " superficies y ", fragmentos_resonantes_totales, " fragmentos recogidos.")


func guardar_progreso(mostrar_mensaje: bool = true) -> void:
	var datos := {
		"version": 2,
		"descubrimientos": descubrimientos,
		"ecos_observados": ecos_observados,
		"superficies": superficies_guardadas,
		"fragmentos_resonantes_totales": fragmentos_resonantes_totales
	}
	var archivo := FileAccess.open(RUTA_GUARDADO, FileAccess.WRITE)
	if archivo == null:
		push_warning("No se pudo guardar el progreso en user://ecos_del_cosmos_save.json.")
		return
	archivo.store_string(JSON.stringify(datos, "  "))
	archivo.close()
	if mostrar_mensaje:
		print("PROGRESO GUARDADO.")


func obtener_estado_superficie(planeta: Node2D) -> Dictionary:
	if not is_instance_valid(planeta):
		return {}
	var clave: String = clave_planeta(planeta)
	var estado: Variant = superficies_guardadas.get(clave, {})
	if estado is Dictionary:
		return estado.duplicate(true)
	return {}


func guardar_estado_superficie(planeta: Node2D, estado: Dictionary) -> void:
	if not is_instance_valid(planeta):
		return
	var clave: String = clave_planeta(planeta)
	superficies_guardadas[clave] = estado.duplicate(true)
	guardar_progreso(false)


func registrar_recurso_recogido(planeta: Node2D, indice_recurso: int, cantidad: int, estado_actual: Dictionary) -> void:
	if not is_instance_valid(planeta):
		return
	var clave: String = clave_planeta(planeta)
	var estado_previo: Variant = superficies_guardadas.get(clave, {})
	var indices_previos: Array = []
	if estado_previo is Dictionary:
		var lista_previa: Variant = estado_previo.get("recursos_recogidos", [])
		if lista_previa is Array:
			indices_previos = lista_previa
	var ya_registrado := false
	for indice_guardado in indices_previos:
		if int(indice_guardado) == indice_recurso:
			ya_registrado = true
			break
	if not ya_registrado:
		fragmentos_resonantes_totales += maxi(0, cantidad)
	superficies_guardadas[clave] = estado_actual.duplicate(true)
	guardar_progreso(false)
	print("INVENTARIO PERSISTENTE: ", fragmentos_resonantes_totales, " fragmentos resonantes en total.")


func tiene_descubrimiento(planeta: Node2D) -> bool:
	if not is_instance_valid(planeta):
		return false

	return descubrimientos.has(clave_planeta(planeta))


func registrar_descubrimiento(planeta: Node2D) -> void:
	if not is_instance_valid(planeta):
		return

	var clave: String = clave_planeta(planeta)
	if descubrimientos.has(clave):
		return

	descubrimientos[clave] = {
		"planeta": str(planeta.get("nombre_planeta")),
		"semilla": int(planeta.get("semilla")),
		"objeto": "Resonador Primario"
	}
	guardar_progreso()

	print("DESCUBRIMIENTO REGISTRADO: Resonador Primario en ", planeta.get("nombre_planeta"))
	print("TOTAL DE DESCUBRIMIENTOS EN ESTA SESION: ", descubrimientos.size())

func tiene_encuentro_eco(planeta: Node2D) -> bool:
	if not is_instance_valid(planeta):
		return false
	return ecos_observados.has(clave_planeta(planeta))


func registrar_encuentro_eco(planeta: Node2D) -> void:
	if not is_instance_valid(planeta):
		return

	var clave: String = clave_planeta(planeta)
	if ecos_observados.has(clave):
		return

	ecos_observados[clave] = {
		"planeta": str(planeta.get("nombre_planeta")),
		"semilla": int(planeta.get("semilla")),
		"especie": "Eco Naciente"
	}
	guardar_progreso()

	print("NUEVA FORMA DE VIDA REGISTRADA: Eco Naciente en ", planeta.get("nombre_planeta"))
	print("TOTAL DE ESPECIES OBSERVADAS EN ESTA SESION: ", ecos_observados.size())




func obtener_registro_cientifico() -> Array[Dictionary]:
	var claves: Array[String] = []

	for clave_variante in descubrimientos.keys():
		var clave: String = str(clave_variante)
		if not claves.has(clave):
			claves.append(clave)

	for clave_variante in ecos_observados.keys():
		var clave: String = str(clave_variante)
		if not claves.has(clave):
			claves.append(clave)

	var registros: Array[Dictionary] = []

	for clave in claves:
		var entrada: Dictionary = {
			"planeta": "Planeta desconocido",
			"semilla": 0,
			"resonador": false,
			"eco": false
		}

		if descubrimientos.has(clave):
			var dato_resonador: Dictionary = descubrimientos[clave]
			entrada["planeta"] = str(dato_resonador.get("planeta", "Planeta desconocido"))
			entrada["semilla"] = int(dato_resonador.get("semilla", 0))
			entrada["resonador"] = true

		if ecos_observados.has(clave):
			var dato_eco: Dictionary = ecos_observados[clave]
			entrada["planeta"] = str(dato_eco.get("planeta", entrada["planeta"]))
			entrada["semilla"] = int(dato_eco.get("semilla", entrada["semilla"]))
			entrada["eco"] = true

		registros.append(entrada)

	return registros
