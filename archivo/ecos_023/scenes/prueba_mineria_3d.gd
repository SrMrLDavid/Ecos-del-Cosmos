extends Node3D

# Entrada 021: primera extraccion segura del subsistema de interfaz HUD.
# Incluye las funciones heredadas de las Entradas 010-015: vista fantasma, audio,
# Ecos, industria, cuaderno, supervivencia y construccion modular.
# Base heredada: Entrada 010 (terreno voxel, excavacion persistente, soportes, construccion).
# No reemplaza el terreno continuo de Entrada 006 ni la partida 2D.
# Los sistemas nuevos viven en scenes/modulos/*.gd y se cargan en tiempo de ejecucion:
# si un modulo falla al compilar, el resto del juego sigue funcionando (ver MODULOS_ACTIVOS).

const RUTA_PERFILES := "res://data/perfiles_planetarios.json"
const RUTA_MATERIALES := "res://data/catalogo_materiales.json"
const RUTA_PARTIDA_PERSISTENTE := "user://ecos_del_cosmos_excavacion_entrada021.json"
const RUTAS_PARTIDA_ANTERIORES: Array[String] = [
	"user://ecos_del_cosmos_excavacion_entrada020.json",
	"user://ecos_del_cosmos_excavacion_entrada019.json",
	"user://ecos_del_cosmos_excavacion_entrada018.json",
	"user://ecos_del_cosmos_excavacion_entrada017.json",
	"user://ecos_del_cosmos_excavacion_entrada016.json",
	"user://ecos_del_cosmos_excavacion_entrada015.json",
	"user://ecos_del_cosmos_excavacion_entrada010.json",
	"user://ecos_del_cosmos_excavacion_entrada009.json"
]
const RUTA_PROGRESO := "user://ecos_del_cosmos_progreso_entrada021.json"
const RUTAS_PROGRESO_ANTERIORES: Array[String] = [
	"user://ecos_del_cosmos_progreso_entrada020.json",
	"user://ecos_del_cosmos_progreso_entrada019.json",
	"user://ecos_del_cosmos_progreso_entrada018.json",
	"user://ecos_del_cosmos_progreso_entrada017.json",
	"user://ecos_del_cosmos_progreso_entrada016.json",
	"user://ecos_del_cosmos_progreso_entrada015.json"
]
const VERSION_PARTIDA_PERSISTENTE: int = 1
const VERSION_PROGRESO: int = 1

# Pon en false un modulo para desactivarlo si da problemas (el resto sigue funcionando).
const MODULOS_ACTIVOS: Dictionary = {
	"interfaz_hud": true,
	"audio_notas": true,
	"industria": true,
	"cuaderno": true,
	"ciclo_supervivencia": true,
	"ecos_3d": true,
	"fantasma_construccion": true,
	"recoleccion": true,
	"refugios": true,
	"derrumbes": true
}
const RUTA_MODULOS := "res://scenes/modulos/"

const PIEZAS_CONSTRUCCION: Array[String] = ["cimiento", "columna", "viga", "pared", "techo", "refugio_ramas", "refugio_troncos", "refugio_mamposteria", "refugio_sellado"]
const NOMBRES_PIEZAS: Dictionary = {
	"cimiento": "Cimiento",
	"columna": "Columna",
	"viga": "Viga",
	"pared": "Panel de pared",
	"techo": "Panel de techo",
	"refugio_ramas": "Cobertizo de ramas",
	"refugio_troncos": "Cabaña de troncos",
	"refugio_mamposteria": "Casa de piedra y adobe",
	"refugio_sellado": "Modulo de habitat sellado"
}
const COSTES_PIEZAS: Dictionary = {"cimiento": 2, "columna": 1, "viga": 1, "pared": 2, "techo": 2}

const ANCHO_MUNDO: int = 32
const PROFUNDIDAD_MUNDO: int = 32
const ALTURA_MUNDO: int = 30
const BLOQUE_RECURSO_INICIAL: int = 100
const DISTANCIA_MINADO: float = 7.0
const RADIO_ESCANER: float = 13.0
const REEMBOLSO_BASE: float = 0.5
const MAX_RECURSOS_POR_PERFIL: int = 4

const AIRE: int = 0
const ROCA_FONDO: int = 1
const SUPERFICIE_HIERBA: int = 2
const SUELO_ORGANICO: int = 3
const SEDIMENTO: int = 4
const ROCA_COMUN: int = 5
const ROCA_PROFUNDA: int = 6
const ROCA_GEOTERMICA: int = 7
const MAGMA: int = 8
const SUPERFICIE_ARENA: int = 9
const SUPERFICIE_CENIZA: int = 10
const SUPERFICIE_HIELO: int = 11
const ROCA_GRIS: int = 12
const SUPERFICIE_GRAVA: int = 13

const NOMBRES_CAMARA: Array[String] = [
	"Primera persona", "Tercera persona", "Diagonal", "Superior"
]

var perfiles: Array = []
var catalogo_materiales: Dictionary = {}
var indice_planeta: int = 0
var perfil_actual: Dictionary = {}

var mundo: Node3D
var malla_voxeles: MeshInstance3D
var cuerpo_terreno: StaticBody3D
var colision_terreno: CollisionShape3D
var jugador: CharacterBody3D
var malla_jugador: MeshInstance3D
var camara: Camera3D
var luz_jugador: OmniLight3D
var nodo_soportes: Node3D
var nodo_edificaciones: Node3D

var modo_camara: int = 0
var yaw: float = 0.0
var pitch: float = -0.12
var velocidad_caminar: float = 5.4
var velocidad_correr: float = 8.0
var fuerza_salto: float = 5.2
var gravedad_actual: float = 9.8
var posicion_segura: Vector3 = Vector3.ZERO

# voxeles[y][z][x] almacena el tipo de bloque de cada celda.
var voxeles: Array = []
var alturas_superficie: Array = []
var ruido_altura: FastNoiseLite
var ruido_cuevas: FastNoiseLite
var ruido_magma: FastNoiseLite

var datos_bloque: Dictionary = {}
var materiales_por_tipo: Dictionary = {}
var shader_terreno: Shader
var tipo_por_recurso: Dictionary = {}
var depositos: Array[Dictionary] = []
var deposito_por_celda: Dictionary = {}
var inventario: Dictionary = {}
var bloques_extraidos: int = 0
var bloques_cambiados_desde_ultimo_planeta: int = 0
# Cache en memoria durante esta ejecución: mantiene las excavaciones al volver a un planeta.
var estados_planeta_en_memoria: Dictionary = {}
var soportes_planeta: Array[Vector3i] = []
var edificaciones_planeta: Array[Dictionary] = []
var modo_construccion: bool = false
var pieza_construccion_seleccionada: String = "cimiento"
var rotacion_construccion: int = 0
var contador_edificacion: int = 0
var material_soporte: StandardMaterial3D
var persistencia_disponible: bool = true

# Sistema de modulos (Entradas 011-021)
var modulos: Array = []
var m_interfaz = null
var m_audio = null
var m_industria = null
var m_cuaderno = null
var m_ciclo = null
var m_ecos = null
var m_fantasma = null
var m_recoleccion = null
var m_refugios = null
var m_derrumbes = null
var capa_ui: CanvasLayer
var sol_luz: DirectionalLight3D
var entorno: Environment
var radio_escaner: float = RADIO_ESCANER
var factor_devolucion: float = REEMBOLSO_BASE
var prob_extra_recurso: float = 0.0
var mensaje_fantasma: String = ""
var progreso_disponible: bool = true
var progreso_sucio: bool = false
var temporizador_progreso: float = 0.0
var aviso_restante: float = 0.0
var etiqueta_aviso: Label
var panel_ayuda: PanelContainer
var etiqueta_depuracion: Label
var depuracion_visible: bool = false
var pausa_modulos: bool = false

var etiqueta_titulo: Label
var etiqueta_controles: Label
var etiqueta_estado: Label
var etiqueta_objetivo: Label
var etiqueta_inventario: Label
var etiqueta_estabilidad: Label
var etiqueta_construccion: Label

var definiciones_caras: Array = []


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	preparar_caras()
	cargar_datos()
	cargar_partida_persistente()
	crear_entorno()
	crear_jugador()
	crear_interfaz()
	iniciar_modulos()
	cargar_progreso()
	generar_planeta(indice_planeta)
	actualizar_camara()
	print("ENTRADA 021: INTERFAZ HUD MODULAR Y AUDITORIA INCREMENTAL")
	print("WASD: mover | raton: mirar | clic izq: minar / construir con B | clic der: desmontar en modo B | F1: ayuda completa")
	print("C: canto (1-7) | K: cuaderno | T: fabricar | H: criar | G: recolectar | B + teclas 1-9: construir | Z: dormir | M: silencio | N: Estatica | F3: supervivencia on/off")
	print("DEPURACION: F9 +recursos | F10 +10 RP | F11 aparece un Eco | F12 panel de depuracion")
	print("GUARDADO: ", RUTA_PARTIDA_PERSISTENTE, " y ", RUTA_PROGRESO, " (Entrada 021 aislada; migra una copia de entradas anteriores)")
	aviso("Bienvenido. F1 muestra la ayuda. Pulsa C y canta (1-7) cerca de un Eco para sintonizarlo.", 7.0)


func preparar_caras() -> void:
	# El orden de vertices de cada cara apunta hacia fuera, importante para la colision.
	definiciones_caras = [
		{"normal": Vector3i(0, 1, 0), "vertices": [Vector3(0, 1, 0), Vector3(0, 1, 1), Vector3(1, 1, 1), Vector3(1, 1, 0)], "uv": [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)]},
		{"normal": Vector3i(0, -1, 0), "vertices": [Vector3(0, 0, 0), Vector3(1, 0, 0), Vector3(1, 0, 1), Vector3(0, 0, 1)], "uv": [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)]},
		{"normal": Vector3i(1, 0, 0), "vertices": [Vector3(1, 0, 0), Vector3(1, 1, 0), Vector3(1, 1, 1), Vector3(1, 0, 1)], "uv": [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)]},
		{"normal": Vector3i(-1, 0, 0), "vertices": [Vector3(0, 0, 0), Vector3(0, 0, 1), Vector3(0, 1, 1), Vector3(0, 1, 0)], "uv": [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)]},
		{"normal": Vector3i(0, 0, 1), "vertices": [Vector3(0, 0, 1), Vector3(1, 0, 1), Vector3(1, 1, 1), Vector3(0, 1, 1)], "uv": [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)]},
		{"normal": Vector3i(0, 0, -1), "vertices": [Vector3(0, 0, 0), Vector3(0, 1, 0), Vector3(1, 1, 0), Vector3(1, 0, 0)], "uv": [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)]}
	]


func cargar_datos() -> void:
	var datos_perfiles: Variant = cargar_json(RUTA_PERFILES)
	var datos_catalogo: Variant = cargar_json(RUTA_MATERIALES)
	if datos_perfiles is Dictionary:
		var lista: Variant = datos_perfiles.get("planetas", [])
		if lista is Array:
			perfiles = lista
	if datos_catalogo is Dictionary:
		var lista_materiales: Variant = datos_catalogo.get("materiales", {})
		if lista_materiales is Dictionary:
			catalogo_materiales = lista_materiales
	if perfiles.is_empty():
		perfiles = [{
			"id": "oryos", "nombre": "Oryos", "semilla": 731,
			"gravedad": 9.2, "humedad": 0.28, "temperatura": 0.08,
			"relieve": 1.0, "descripcion": "Litoral abisal", "recursos": []
		}]


func cargar_json(ruta: String) -> Variant:
	if not FileAccess.file_exists(ruta):
		push_warning("No se encontro el archivo: " + ruta)
		return {}
	var archivo := FileAccess.open(ruta, FileAccess.READ)
	if archivo == null:
		push_warning("No se pudo abrir: " + ruta)
		return {}
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	return contenido


func crear_entorno() -> void:
	var ambiente := WorldEnvironment.new()
	var configuracion := Environment.new()
	configuracion.background_mode = Environment.BG_COLOR
	configuracion.background_color = Color("#17212e")
	configuracion.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	configuracion.ambient_light_color = Color("#b7c5d4")
	configuracion.ambient_light_energy = 0.82
	ambiente.environment = configuracion
	entorno = configuracion
	add_child(ambiente)

	var sol := DirectionalLight3D.new()
	sol.name = "LuzSolar"
	sol.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sol.light_energy = 1.05
	sol.shadow_enabled = false
	sol_luz = sol
	add_child(sol)


func crear_jugador() -> void:
	jugador = CharacterBody3D.new()
	jugador.name = "ExploradorMinero"
	jugador.floor_max_angle = deg_to_rad(52.0)
	jugador.floor_snap_length = 0.65
	jugador.floor_constant_speed = true
	jugador.safe_margin = 0.03
	jugador.max_slides = 8
	add_child(jugador)

	var forma_jugador := CollisionShape3D.new()
	var capsula := CapsuleShape3D.new()
	capsula.radius = 0.32
	capsula.height = 1.65
	forma_jugador.shape = capsula
	forma_jugador.position = Vector3(0.0, 0.83, 0.0)
	jugador.add_child(forma_jugador)

	malla_jugador = MeshInstance3D.new()
	var capsula_visual := CapsuleMesh.new()
	capsula_visual.radius = 0.29
	capsula_visual.height = 1.65
	malla_jugador.mesh = capsula_visual
	malla_jugador.position = Vector3(0.0, 0.83, 0.0)
	var mat_personaje := StandardMaterial3D.new()
	mat_personaje.albedo_color = Color("#61d7df")
	mat_personaje.roughness = 1.0
	malla_jugador.material_override = mat_personaje
	jugador.add_child(malla_jugador)

	luz_jugador = OmniLight3D.new()
	luz_jugador.name = "LamparaExplorador"
	luz_jugador.position = Vector3(0.0, 1.25, 0.0)
	luz_jugador.light_color = Color("#c5e8ff")
	luz_jugador.light_energy = 0.82
	luz_jugador.omni_range = 10.0
	luz_jugador.shadow_enabled = false
	jugador.add_child(luz_jugador)

	camara = Camera3D.new()
	camara.name = "CamaraMineria"
	camara.fov = 76.0
	camara.near = 0.08
	camara.far = 85.0
	add_child(camara)


func crear_interfaz() -> void:
	var capa := CanvasLayer.new()
	capa.name = "InterfazExcavacion"
	capa_ui = capa
	add_child(capa)

	var panel := PanelContainer.new()
	panel.position = Vector2(14.0, 14.0)
	panel.custom_minimum_size = Vector2(540.0, 272.0)
	capa.add_child(panel)

	var columna := VBoxContainer.new()
	columna.add_theme_constant_override("separation", 5)
	panel.add_child(columna)

	etiqueta_titulo = Label.new()
	etiqueta_titulo.add_theme_font_size_override("font_size", 17)
	etiqueta_titulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(etiqueta_titulo)

	etiqueta_controles = Label.new()
	etiqueta_controles.add_theme_font_size_override("font_size", 12)
	etiqueta_controles.text = "WASD mover | Ratón mirar | Espacio saltar | Shift correr | Clic izq minar | E examinar | F escanear | R soporte\nB construir (1-5 pieza, Q girar, clic der desmontar) | C canto (1-7 notas) | K cuaderno | T fabricar | H criar\nZ dormir | V cámara | P planeta | M silenciar | F1 ayuda | Esc ratón"
	etiqueta_controles.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(etiqueta_controles)

	etiqueta_estado = Label.new()
	etiqueta_estado.add_theme_font_size_override("font_size", 13)
	etiqueta_estado.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_estado.text = "Preparando el terreno voxel..."
	columna.add_child(etiqueta_estado)

	etiqueta_estabilidad = Label.new()
	etiqueta_estabilidad.add_theme_font_size_override("font_size", 13)
	etiqueta_estabilidad.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_estabilidad.text = "ESTABILIDAD: sin evaluar. Excava un tramo horizontal para revisar el techo."
	columna.add_child(etiqueta_estabilidad)

	etiqueta_inventario = Label.new()
	etiqueta_inventario.add_theme_font_size_override("font_size", 12)
	etiqueta_inventario.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(etiqueta_inventario)

	etiqueta_construccion = Label.new()
	etiqueta_construccion.add_theme_font_size_override("font_size", 12)
	etiqueta_construccion.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(etiqueta_construccion)

	etiqueta_objetivo = Label.new()
	etiqueta_objetivo.set_anchors_preset(Control.PRESET_CENTER)
	etiqueta_objetivo.position = Vector2(-210.0, 14.0)
	etiqueta_objetivo.size = Vector2(420.0, 56.0)
	etiqueta_objetivo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta_objetivo.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	etiqueta_objetivo.add_theme_font_size_override("font_size", 14)
	etiqueta_objetivo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	etiqueta_objetivo.text = "+"
	capa.add_child(etiqueta_objetivo)

	etiqueta_aviso = Label.new()
	etiqueta_aviso.anchor_left = 0.5
	etiqueta_aviso.anchor_right = 0.5
	etiqueta_aviso.anchor_top = 1.0
	etiqueta_aviso.anchor_bottom = 1.0
	etiqueta_aviso.offset_left = -420.0
	etiqueta_aviso.offset_right = 420.0
	etiqueta_aviso.offset_top = -150.0
	etiqueta_aviso.offset_bottom = -90.0
	etiqueta_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta_aviso.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	etiqueta_aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_aviso.add_theme_font_size_override("font_size", 16)
	etiqueta_aviso.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	etiqueta_aviso.add_theme_constant_override("outline_size", 5)
	etiqueta_aviso.mouse_filter = Control.MOUSE_FILTER_IGNORE
	etiqueta_aviso.visible = false
	capa.add_child(etiqueta_aviso)

	etiqueta_depuracion = Label.new()
	etiqueta_depuracion.position = Vector2(14.0, 300.0)
	etiqueta_depuracion.add_theme_font_size_override("font_size", 12)
	etiqueta_depuracion.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	etiqueta_depuracion.add_theme_constant_override("outline_size", 4)
	etiqueta_depuracion.mouse_filter = Control.MOUSE_FILTER_IGNORE
	etiqueta_depuracion.visible = false
	capa.add_child(etiqueta_depuracion)

	panel_ayuda = PanelContainer.new()
	panel_ayuda.anchor_left = 0.5
	panel_ayuda.anchor_right = 0.5
	panel_ayuda.anchor_top = 0.5
	panel_ayuda.anchor_bottom = 0.5
	panel_ayuda.offset_left = -400.0
	panel_ayuda.offset_right = 400.0
	panel_ayuda.offset_top = -250.0
	panel_ayuda.offset_bottom = 250.0
	panel_ayuda.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel_ayuda.visible = false
	var texto_ayuda := Label.new()
	texto_ayuda.add_theme_font_size_override("font_size", 14)
	texto_ayuda.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	texto_ayuda.text = texto_de_ayuda()
	panel_ayuda.add_child(texto_ayuda)
	capa.add_child(panel_ayuda)


func generar_planeta(indice: int) -> void:
	if perfiles.is_empty():
		return
	# Guardar el planeta anterior antes de cambiar de zona.
	if not perfil_actual.is_empty() and not voxeles.is_empty():
		emitir_evento("planeta_saliendo", {})
		guardar_estado_planeta_en_memoria()
		guardar_partida_persistente()
		guardar_progreso()

	indice_planeta = posmod(indice, perfiles.size())
	perfil_actual = perfiles[indice_planeta]
	gravedad_actual = float(perfil_actual.get("gravedad", 9.8))
	depositos.clear()
	deposito_por_celda.clear()
	soportes_planeta.clear()
	edificaciones_planeta.clear()
	datos_bloque.clear()
	materiales_por_tipo.clear()
	tipo_por_recurso.clear()

	if is_instance_valid(mundo):
		mundo.free()
	mundo = Node3D.new()
	mundo.name = "MundoVoxel_" + str(perfil_actual.get("nombre", "Planeta"))
	add_child(mundo)

	preparar_ruido()
	preparar_tipos_bloque()
	inicializar_voxeles()
	generar_geologia()
	generar_vetas()

	var clave_semilla: String = str(int(perfil_actual.get("semilla", 731)))
	var indices_revelados: Array = []
	if estados_planeta_en_memoria.has(clave_semilla):
		var estado_guardado: Dictionary = estados_planeta_en_memoria[clave_semilla]
		var voxeles_guardados: Array = estado_guardado.get("voxeles", [])
		if not voxeles_guardados.is_empty():
			voxeles = voxeles_guardados.duplicate(true)
		indices_revelados = estado_guardado.get("revelados", [])
		var soportes_guardados: Array = estado_guardado.get("soportes", [])
		for soporte_guardado_var in soportes_guardados:
			var celda_soporte: Vector3i = celda_desde_clave(str(soporte_guardado_var))
			if dentro_de_limites(celda_soporte) and not soportes_planeta.has(celda_soporte):
				soportes_planeta.append(celda_soporte)
		var edificaciones_guardadas: Variant = estado_guardado.get("edificaciones", [])
		if edificaciones_guardadas is Array:
			for edificacion_var in edificaciones_guardadas:
				if edificacion_var is Dictionary:
					var edificacion_guardada: Dictionary = edificacion_var
					edificaciones_planeta.append(edificacion_guardada.duplicate(true))
		recalcular_vetas_tras_restaurar()

	crear_nodos_terreno()
	reconstruir_malla_y_colision()
	crear_decoracion_superficie()
	reconstruir_soportes_visuales()
	reconstruir_edificaciones_visuales()
	for indice_revelado_var in indices_revelados:
		var indice_revelado: int = int(indice_revelado_var)
		if indice_revelado >= 0 and indice_revelado < depositos.size() and int(depositos[indice_revelado].get("restantes", 0)) > 0:
			crear_marcador_deposito(indice_revelado)

	var x_inicio: int = int(float(ANCHO_MUNDO) / 2.0)
	var z_inicio: int = int(float(PROFUNDIDAD_MUNDO) / 2.0)
	var altura_inicio: int = int(alturas_superficie[x_inicio][z_inicio])
	posicion_segura = Vector3(
		float(x_inicio) - float(ANCHO_MUNDO) / 2.0 + 0.5,
		float(altura_inicio) + 1.12,
		float(z_inicio) - float(PROFUNDIDAD_MUNDO) / 2.0 + 0.5
	)
	jugador.global_position = posicion_segura
	jugador.velocity = Vector3.ZERO
	jugador.reset_physics_interpolation()
	yaw = 0.0
	pitch = -0.12
	actualizar_camara()

	var nombre: String = str(perfil_actual.get("nombre", "Planeta desconocido"))
	var semilla: int = int(perfil_actual.get("semilla", 0))
	var descripcion: String = str(perfil_actual.get("descripcion", "Terreno experimental"))
	etiqueta_titulo.text = nombre + " — " + descripcion + "\nTerreno: bloque editable de " + str(ANCHO_MUNDO) + " × " + str(PROFUNDIDAD_MUNDO) + " celdas | Semilla: " + str(semilla) + " | Gravedad de prueba: " + str(gravedad_actual) + " m/s²"
	etiqueta_estado.text = "Terreno generado. Excava un túnel horizontal; coloca soportes con R bajo un techo sólido."
	etiqueta_estabilidad.text = "ESTABILIDAD: estimación experimental; sin derrumbes automáticos."
	modo_construccion = false
	actualizar_etiqueta_inventario()
	actualizar_etiqueta_construccion()
	print("MUNDO DE EXCAVACION GENERADO: ", nombre, " | semilla: ", semilla, " | bloques editables | construcciones: ", edificaciones_planeta.size(), " | gravedad: ", gravedad_actual)
	emitir_evento("planeta_generado", {"semilla": semilla, "nombre": nombre})




func guardar_estado_planeta_en_memoria() -> void:
	if perfil_actual.is_empty() or voxeles.is_empty():
		return
	var clave_semilla: String = str(int(perfil_actual.get("semilla", 731)))
	var indices_revelados: Array[int] = []
	for i in range(depositos.size()):
		if bool(depositos[i].get("revelado", false)):
			indices_revelados.append(i)
	var soportes_serializados: Array[String] = []
	for celda_soporte in soportes_planeta:
		soportes_serializados.append(clave_celda(celda_soporte))
	estados_planeta_en_memoria[clave_semilla] = {
		"voxeles": voxeles.duplicate(true),
		"revelados": indices_revelados,
		"soportes": soportes_serializados,
		"edificaciones": edificaciones_planeta.duplicate(true)
	}


func cargar_partida_persistente() -> void:
	var ruta_carga: String = RUTA_PARTIDA_PERSISTENTE
	var migrando_entrada_anterior: bool = false
	if not FileAccess.file_exists(ruta_carga):
		var encontrada: bool = false
		for ruta_anterior in RUTAS_PARTIDA_ANTERIORES:
			if FileAccess.file_exists(ruta_anterior):
				ruta_carga = ruta_anterior
				migrando_entrada_anterior = true
				encontrada = true
				break
		if not encontrada:
			persistencia_disponible = true
			print("GUARDADO: no existe una partida previa; se iniciara una nueva.")
			return

	var archivo := FileAccess.open(ruta_carga, FileAccess.READ)
	if archivo == null:
		persistencia_disponible = false
		push_warning("No se pudo leer la partida. Para proteger el archivo existente, el autoguardado queda desactivado.")
		return

	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if not (contenido is Dictionary):
		persistencia_disponible = false
		push_warning("El archivo de partida no contiene un objeto JSON valido. No se sobrescribira automaticamente.")
		return

	var datos: Dictionary = contenido
	if int(datos.get("version", 0)) != VERSION_PARTIDA_PERSISTENTE:
		persistencia_disponible = false
		push_warning("La version del guardado no coincide con Entrada 021. El archivo se conserva sin sobrescribir.")
		return

	var estados: Variant = datos.get("estados_planeta", {})
	if estados is Dictionary:
		estados_planeta_en_memoria = estados
	var inventario_guardado: Variant = datos.get("inventario", {})
	if inventario_guardado is Dictionary:
		inventario = inventario_guardado
	bloques_extraidos = int(datos.get("bloques_extraidos", 0))
	bloques_cambiados_desde_ultimo_planeta = int(datos.get("bloques_cambiados_desde_ultimo_planeta", 0))
	persistencia_disponible = true
	print("GUARDADO CARGADO: planetas con estado: ", estados_planeta_en_memoria.size(), " | bloques extraidos acumulados: ", bloques_extraidos)
	if migrando_entrada_anterior:
		print("MIGRACION: se copiara una partida anterior al archivo independiente de Entrada 021; el guardado de origen no se modifica.")
		guardar_partida_persistente()


func guardar_partida_persistente() -> void:
	if not persistencia_disponible:
		return

	var datos_guardado: Dictionary = {
		"version": VERSION_PARTIDA_PERSISTENTE,
		"entrada": 19,
		"estados_planeta": estados_planeta_en_memoria,
		"inventario": inventario,
		"bloques_extraidos": bloques_extraidos,
		"bloques_cambiados_desde_ultimo_planeta": bloques_cambiados_desde_ultimo_planeta
	}
	var archivo := FileAccess.open(RUTA_PARTIDA_PERSISTENTE, FileAccess.WRITE)
	if archivo == null:
		push_warning("No se pudo escribir el guardado persistente. Revisa los permisos y el espacio disponible.")
		return
	archivo.store_string(JSON.stringify(datos_guardado))
	archivo.close()


func recalcular_vetas_tras_restaurar() -> void:
	deposito_por_celda.clear()
	for i in range(depositos.size()):
		var registro: Dictionary = depositos[i]
		var restantes: int = 0
		var id_material: String = str(registro.get("id_material", ""))
		var tipo: int = int(tipo_por_recurso.get(id_material, -1))
		var celdas: Array = registro.get("celdas", [])
		for celda_var in celdas:
			var celda: Vector3i = celda_var
			deposito_por_celda[clave_celda(celda)] = i
			if obtener_bloque(celda.x, celda.y, celda.z) == tipo:
				restantes += 1
		registro["restantes"] = restantes
		registro["marcador"] = null
		depositos[i] = registro


func preparar_ruido() -> void:
	var semilla: int = int(perfil_actual.get("semilla", 731))
	ruido_altura = FastNoiseLite.new()
	ruido_altura.seed = semilla
	ruido_altura.noise_type = FastNoiseLite.TYPE_SIMPLEX
	ruido_altura.frequency = 0.085
	ruido_altura.fractal_octaves = 3
	ruido_altura.fractal_gain = 0.48

	ruido_cuevas = FastNoiseLite.new()
	ruido_cuevas.seed = semilla + 4609
	ruido_cuevas.noise_type = FastNoiseLite.TYPE_SIMPLEX
	ruido_cuevas.frequency = 0.12
	ruido_cuevas.fractal_octaves = 2
	ruido_cuevas.fractal_gain = 0.5

	ruido_magma = FastNoiseLite.new()
	ruido_magma.seed = semilla + 1297
	ruido_magma.noise_type = FastNoiseLite.TYPE_SIMPLEX
	ruido_magma.frequency = 0.16
	ruido_magma.fractal_octaves = 2


func preparar_tipos_bloque() -> void:
	registrar_tipo_bloque(ROCA_FONDO, "Roca de fondo", Color("#353d48"))
	registrar_tipo_bloque(SUPERFICIE_HIERBA, "Cubierta biológica", Color("#63875b"))
	registrar_tipo_bloque(SUELO_ORGANICO, "Suelo orgánico", Color("#75583e"))
	registrar_tipo_bloque(SEDIMENTO, "Sedimentos", Color("#a28a69"))
	registrar_tipo_bloque(ROCA_COMUN, "Roca común", Color("#858d93"))
	registrar_tipo_bloque(ROCA_PROFUNDA, "Roca profunda", Color("#626c7b"))
	registrar_tipo_bloque(ROCA_GEOTERMICA, "Roca geotérmica", Color("#80564b"))
	registrar_tipo_bloque(MAGMA, "Magma solidificado", Color("#e45c2d"), true)
	registrar_tipo_bloque(SUPERFICIE_ARENA, "Arena superficial", Color("#c4a66b"))
	registrar_tipo_bloque(SUPERFICIE_CENIZA, "Ceniza compactada", Color("#81798a"))
	registrar_tipo_bloque(SUPERFICIE_HIELO, "Hielo superficial", Color("#b7d9e9"))
	registrar_tipo_bloque(ROCA_GRIS, "Roca expuesta", Color("#989da0"))
	registrar_tipo_bloque(SUPERFICIE_GRAVA, "Grava superficial", Color("#8b8580"))

	var recursos: Array = perfil_actual.get("recursos", [])
	for recurso_var in recursos:
		if not (recurso_var is Dictionary):
			continue
		var recurso: Dictionary = recurso_var
		var id_material: String = str(recurso.get("id", "desconocido"))
		if tipo_por_recurso.has(id_material):
			continue
		var tipo: int = BLOQUE_RECURSO_INICIAL + tipo_por_recurso.size()
		tipo_por_recurso[id_material] = tipo
		var nombre_local: String = str(recurso.get("nombre_local", id_material.capitalize()))
		var color_recurso := Color(str(recurso.get("color", "#63dce8")))
		datos_bloque[tipo] = {
			"nombre": nombre_local,
			"color": color_recurso,
			"categoria": "recurso",
			"id_material": id_material
		}
		var material := crear_material(color_recurso, id_material == "resonita" or id_material == "criomita")
		materiales_por_tipo[tipo] = material


func registrar_tipo_bloque(tipo: int, nombre: String, color: Color, emite_luz: bool = false) -> void:
	datos_bloque[tipo] = {
		"nombre": nombre,
		"color": color,
		"categoria": "geologia"
	}
	materiales_por_tipo[tipo] = crear_material(color, emite_luz)


func crear_material(color: Color, emite_luz: bool = false) -> ShaderMaterial:
	# Un unico Shader se comparte entre los materiales para evitar compilar
	# variantes identicas cada vez que cambiamos de planeta.
	if shader_terreno == null:
		shader_terreno = Shader.new()
		shader_terreno.code = """
shader_type spatial;
render_mode cull_disabled;
uniform vec4 base_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec3 emission_color : source_color = vec3(0.0, 0.0, 0.0);
uniform float emission_strength = 0.0;
void fragment() {
	float distancia_borde = min(min(UV.x, 1.0 - UV.x), min(UV.y, 1.0 - UV.y));
	float interior = smoothstep(0.018, 0.050, distancia_borde);
	vec3 albedo_mate = base_color.rgb * mix(0.58, 1.0, interior);
	ALBEDO = albedo_mate;
	METALLIC = 0.0;
	ROUGHNESS = 1.0;
	EMISSION = emission_color * emission_strength;
}
"""
	var material := ShaderMaterial.new()
	material.shader = shader_terreno
	material.set_shader_parameter("base_color", Color(color.r, color.g, color.b, 1.0))
	material.set_shader_parameter("emission_color", Vector3(color.r, color.g, color.b))
	# Solo los materiales especiales reciben una emision discreta para evitar deslumbrar.
	material.set_shader_parameter("emission_strength", 0.22 if emite_luz else 0.0)
	return material


func inicializar_voxeles() -> void:
	voxeles.clear()
	for y in range(ALTURA_MUNDO):
		var capa: Array = []
		for z in range(PROFUNDIDAD_MUNDO):
			var fila: Array = []
			fila.resize(ANCHO_MUNDO)
			fila.fill(AIRE)
			capa.append(fila)
		voxeles.append(capa)

	alturas_superficie.clear()
	for x in range(ANCHO_MUNDO):
		var fila_alturas: Array = []
		fila_alturas.resize(PROFUNDIDAD_MUNDO)
		fila_alturas.fill(0)
		alturas_superficie.append(fila_alturas)


func generar_geologia() -> void:
	var humedad: float = float(perfil_actual.get("humedad", 0.0))
	var temperatura: float = float(perfil_actual.get("temperatura", 0.0))
	var relieve: float = float(perfil_actual.get("relieve", 1.0))
	var superficie_base: int = SUPERFICIE_HIERBA
	if temperatura < -0.35:
		superficie_base = SUPERFICIE_HIELO
	elif temperatura > 0.42:
		superficie_base = SUPERFICIE_CENIZA
	elif humedad < 0.12:
		superficie_base = SUPERFICIE_ARENA

	for x in range(ANCHO_MUNDO):
		for z in range(PROFUNDIDAD_MUNDO):
			var ruido: float = ruido_altura.get_noise_2d(float(x), float(z))
			var altura: int = clampi(17 + int(round(ruido * 5.0 * relieve)), 10, ALTURA_MUNDO - 4)
			alturas_superficie[x][z] = altura
			for y in range(altura + 1):
				var profundidad: int = altura - y
				var tipo: int
				if y == 0:
					tipo = ROCA_FONDO
				elif profundidad == 0:
					tipo = superficie_base
					# En zonas arenosas aparecen parches de grava; comparten la silueta del
					# terreno, pero su regla geologica permite flujo y no admite apuntalamiento.
					if superficie_base == SUPERFICIE_ARENA and ruido_altura.get_noise_2d(float(x) + 31.7, float(z) - 18.4) > 0.28:
						tipo = SUPERFICIE_GRAVA
					if altura >= 22 and superficie_base != SUPERFICIE_HIELO and tipo != SUPERFICIE_GRAVA:
						tipo = ROCA_GRIS
				elif profundidad <= 3:
					tipo = SUELO_ORGANICO
				elif profundidad <= 6:
					tipo = SEDIMENTO
				elif profundidad <= 13:
					tipo = ROCA_COMUN
				elif profundidad <= 19:
					tipo = ROCA_PROFUNDA
				else:
					tipo = ROCA_GEOTERMICA if temperatura > 0.18 else ROCA_PROFUNDA

					# Cavidades pequeñas preexistentes en roca profunda; permanecen ocultas
					# hasta que el jugador las conecte excavando desde una cara visible.
					if y > 2 and profundidad > 6 and y < altura - 4:
						if ruido_cuevas.get_noise_3d(float(x), float(y), float(z)) > 0.66:
							tipo = AIRE

					# Bolsas visuales de magma en la profundidad de los mundos calientes.
					if temperatura > 0.42 and y >= 2 and y <= 3 and ruido_magma.get_noise_2d(float(x), float(z)) > 0.3:
						tipo = MAGMA
				voxeles[y][z][x] = tipo


func generar_vetas() -> void:
	var recursos: Array = perfil_actual.get("recursos", [])
	if recursos.is_empty():
		return
	var rng := RandomNumberGenerator.new()
	rng.seed = int(perfil_actual.get("semilla", 731)) + 9137

	for recurso_var in recursos:
		if not (recurso_var is Dictionary):
			continue
		var recurso: Dictionary = recurso_var
		var id_material: String = str(recurso.get("id", "desconocido"))
		if not tipo_por_recurso.has(id_material):
			continue
		var tipo: int = int(tipo_por_recurso[id_material])
		var cantidad_vetas: int = clampi(1 + int(round(float(recurso.get("abundancia", 0.3)) * 3.0)), 1, 4)
		for indice_veta in range(cantidad_vetas):
			var x: int = rng.randi_range(3, ANCHO_MUNDO - 4)
			var z: int = rng.randi_range(3, PROFUNDIDAD_MUNDO - 4)
			var altura: int = int(alturas_superficie[x][z])
			var profundidad_objetivo: int = maxi(6, int(recurso.get("profundidad", 8)))
			var y: int = clampi(altura - profundidad_objetivo, 4, ALTURA_MUNDO - 3)
			if y >= altura:
				y = maxi(4, altura - 6)
			var celdas: Array[Vector3i] = []
			var offsets: Array[Vector3i] = [
				Vector3i.ZERO,
				Vector3i(1, 0, 0),
				Vector3i(0, 0, 1),
				Vector3i(0, 1, 0)
			]
			var cantidad_bloques: int = rng.randi_range(2, 4)
			for offset_indice in range(cantidad_bloques):
				var offset: Vector3i = offsets[offset_indice]
				var celda := Vector3i(x + offset.x, y + offset.y, z + offset.z)
				if not dentro_de_limites(celda):
					continue
				if obtener_bloque(celda.x, celda.y, celda.z) == AIRE:
					continue
				if obtener_bloque(celda.x, celda.y, celda.z) == ROCA_FONDO or obtener_bloque(celda.x, celda.y, celda.z) == MAGMA:
					continue
				voxeles[celda.y][celda.z][celda.x] = tipo
				celdas.append(celda)
			if celdas.is_empty():
				continue
			var datos_material: Dictionary = catalogo_materiales.get("materiales", {}).get(id_material, {})
			var indice_registro: int = depositos.size()
			var centro_x: float = float(x) - float(ANCHO_MUNDO) / 2.0 + 0.5
			var centro_z: float = float(z) - float(PROFUNDIDAD_MUNDO) / 2.0 + 0.5
			var registro: Dictionary = {
				"indice": indice_registro,
				"nombre_local": str(recurso.get("nombre_local", id_material.capitalize())),
				"id_material": id_material,
				"formula": str(datos_material.get("formula", "Desconocida")),
				"nombre_cientifico": str(datos_material.get("nombre_cientifico", id_material)),
				"color": Color(str(recurso.get("color", "#65dce8"))),
				"celdas": celdas,
				"restantes": celdas.size(),
				"revelado": false,
				"marcador": null,
				"posicion_superficie": Vector3(centro_x, float(altura) + 1.4, centro_z)
			}
			depositos.append(registro)
			for celda_veta in celdas:
				deposito_por_celda[clave_celda(celda_veta)] = indice_registro


func crear_nodos_terreno() -> void:
	malla_voxeles = MeshInstance3D.new()
	malla_voxeles.name = "MallaVoxelesEditables"
	malla_voxeles.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mundo.add_child(malla_voxeles)

	cuerpo_terreno = StaticBody3D.new()
	cuerpo_terreno.name = "ColisionVoxeles"
	cuerpo_terreno.collision_layer = 1
	cuerpo_terreno.collision_mask = 1
	mundo.add_child(cuerpo_terreno)

	colision_terreno = CollisionShape3D.new()
	colision_terreno.name = "FormaColisionVoxeles"
	cuerpo_terreno.add_child(colision_terreno)

	nodo_soportes = Node3D.new()
	nodo_soportes.name = "SoportesDeMina"
	mundo.add_child(nodo_soportes)

	nodo_edificaciones = Node3D.new()
	nodo_edificaciones.name = "ConstruccionModular"
	mundo.add_child(nodo_edificaciones)


func reconstruir_malla_y_colision() -> void:
	# Una superficie por tipo de bloque: solo se emiten las caras que tocan aire.
	var vertices_por_tipo: Dictionary = {}
	var normales_por_tipo: Dictionary = {}
	var uvs_por_tipo: Dictionary = {}
	for tipo_var in datos_bloque.keys():
		vertices_por_tipo[int(tipo_var)] = []
		normales_por_tipo[int(tipo_var)] = []
		uvs_por_tipo[int(tipo_var)] = []

	for y in range(ALTURA_MUNDO):
		for z in range(PROFUNDIDAD_MUNDO):
			for x in range(ANCHO_MUNDO):
				var tipo: int = int(voxeles[y][z][x])
				if tipo == AIRE or not vertices_por_tipo.has(tipo):
					continue
				var origen := Vector3(
					float(x) - float(ANCHO_MUNDO) / 2.0,
					float(y),
					float(z) - float(PROFUNDIDAD_MUNDO) / 2.0
				)
				for cara_var in definiciones_caras:
					var cara: Dictionary = cara_var
					var normal_celda: Vector3i = cara["normal"]
					if obtener_bloque(x + normal_celda.x, y + normal_celda.y, z + normal_celda.z) != AIRE:
						continue
					var esquinas: Array = cara["vertices"]
					var uvs_cara: Array = cara.get("uv", [Vector2(0, 0), Vector2(0, 1), Vector2(1, 1), Vector2(1, 0)])
					var indices_triangulos: Array[int] = [0, 1, 2, 0, 2, 3]
					for indice_esquina in indices_triangulos:
						vertices_por_tipo[tipo].append(origen + esquinas[indice_esquina])
						normales_por_tipo[tipo].append(Vector3(float(normal_celda.x), float(normal_celda.y), float(normal_celda.z)))
						uvs_por_tipo[tipo].append(uvs_cara[indice_esquina])

	var nueva_malla := ArrayMesh.new()
	for tipo_var in vertices_por_tipo.keys():
		var tipo: int = int(tipo_var)
		var lista_vertices: Array = vertices_por_tipo[tipo]
		if lista_vertices.is_empty():
			continue
		var vertices := PackedVector3Array()
		var normales := PackedVector3Array()
		var uvs := PackedVector2Array()
		for vertice_var in lista_vertices:
			var vertice: Vector3 = vertice_var
			vertices.append(vertice)
		for normal_var in normales_por_tipo[tipo]:
			var normal: Vector3 = normal_var
			normales.append(normal)
		for uv_var in uvs_por_tipo[tipo]:
			var uv: Vector2 = uv_var
			uvs.append(uv)
		var arrays: Array = []
		arrays.resize(Mesh.ARRAY_MAX)
		arrays[Mesh.ARRAY_VERTEX] = vertices
		arrays[Mesh.ARRAY_NORMAL] = normales
		arrays[Mesh.ARRAY_TEX_UV] = uvs
		nueva_malla.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		var indice_superficie: int = nueva_malla.get_surface_count() - 1
		nueva_malla.surface_set_material(indice_superficie, materiales_por_tipo[tipo])

	malla_voxeles.mesh = nueva_malla
	colision_terreno.shape = null
	var nueva_forma: ConcavePolygonShape3D = nueva_malla.create_trimesh_shape()
	nueva_forma.backface_collision = true
	nueva_forma.margin = 0.03
	colision_terreno.shape = nueva_forma


func crear_decoracion_superficie() -> void:
	# Entrada 016: la recoleccion crea vegetacion y recursos interactivos por semilla.
	# Evitamos dibujar un segundo conjunto de arboles que no se pueda recolectar.
	if m_recoleccion != null and is_instance_valid(m_recoleccion):
		return
	# Vegetacion muy sencilla, de baja poligonizacion y sin colision. Se usa MultiMesh para ahorrar nodos.
	var temperatura: float = float(perfil_actual.get("temperatura", 0.0))
	var humedad: float = float(perfil_actual.get("humedad", 0.0))
	if humedad < 0.08 or temperatura < -0.45 or temperatura > 0.55:
		return
	var rng := RandomNumberGenerator.new()
	rng.seed = int(perfil_actual.get("semilla", 731)) + 557
	var troncos: Array[Transform3D] = []
	var copas: Array[Transform3D] = []
	for i in range(16):
		var x: int = rng.randi_range(2, ANCHO_MUNDO - 3)
		var z: int = rng.randi_range(2, PROFUNDIDAD_MUNDO - 3)
		if Vector2(float(x - int(float(ANCHO_MUNDO) / 2.0)), float(z - int(float(PROFUNDIDAD_MUNDO) / 2.0))).length() < 5.0:
			continue
		if int(alturas_superficie[x][z]) >= 22:
			continue
		if int(voxeles[int(alturas_superficie[x][z])][z][x]) != SUPERFICIE_HIERBA:
			continue
		var altura_tallo: float = rng.randf_range(1.2, 1.8)
		var px: float = float(x) - float(ANCHO_MUNDO) / 2.0 + 0.5
		var pz: float = float(z) - float(PROFUNDIDAD_MUNDO) / 2.0 + 0.5
		var top: float = float(alturas_superficie[x][z]) + 1.0
		troncos.append(Transform3D(Basis(), Vector3(px, top + altura_tallo * 0.5, pz)))
		copas.append(Transform3D(Basis().scaled(Vector3(1.0, 1.0, 1.0)), Vector3(px, top + altura_tallo + 0.45, pz)))
	crear_multimesh_arboles(troncos, copas)


func crear_multimesh_arboles(troncos: Array[Transform3D], copas: Array[Transform3D]) -> void:
	if troncos.is_empty():
		return
	var mesh_tronco := CylinderMesh.new()
	mesh_tronco.top_radius = 0.13
	mesh_tronco.bottom_radius = 0.18
	mesh_tronco.height = 1.5
	mesh_tronco.radial_segments = 5
	var mat_tronco := StandardMaterial3D.new()
	mat_tronco.albedo_color = Color("#68503b")
	mat_tronco.roughness = 1.0
	mesh_tronco.material = mat_tronco
	var multi_troncos := MultiMesh.new()
	multi_troncos.transform_format = MultiMesh.TRANSFORM_3D
	multi_troncos.mesh = mesh_tronco
	multi_troncos.instance_count = troncos.size()
	for i in range(troncos.size()):
		multi_troncos.set_instance_transform(i, troncos[i])
	var inst_troncos := MultiMeshInstance3D.new()
	inst_troncos.name = "Vegetacion_Troncos"
	inst_troncos.multimesh = multi_troncos
	inst_troncos.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mundo.add_child(inst_troncos)

	var mesh_copa := SphereMesh.new()
	mesh_copa.radius = 0.7
	mesh_copa.height = 1.35
	mesh_copa.radial_segments = 5
	mesh_copa.rings = 3
	var mat_copa := StandardMaterial3D.new()
	mat_copa.albedo_color = Color("#548d6b")
	mat_copa.roughness = 1.0
	mesh_copa.material = mat_copa
	var multi_copas := MultiMesh.new()
	multi_copas.transform_format = MultiMesh.TRANSFORM_3D
	multi_copas.mesh = mesh_copa
	multi_copas.instance_count = copas.size()
	for j in range(copas.size()):
		multi_copas.set_instance_transform(j, copas[j])
	var inst_copas := MultiMeshInstance3D.new()
	inst_copas.name = "Vegetacion_Copas"
	inst_copas.multimesh = multi_copas
	inst_copas.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mundo.add_child(inst_copas)


func dentro_de_limites(celda: Vector3i) -> bool:
	return celda.x >= 0 and celda.x < ANCHO_MUNDO and celda.y >= 0 and celda.y < ALTURA_MUNDO and celda.z >= 0 and celda.z < PROFUNDIDAD_MUNDO


func obtener_bloque(x: int, y: int, z: int) -> int:
	if y < 0:
		return ROCA_FONDO
	if x < 0 or x >= ANCHO_MUNDO or z < 0 or z >= PROFUNDIDAD_MUNDO or y >= ALTURA_MUNDO:
		return AIRE
	return int(voxeles[y][z][x])


func mover_bloque_terreno(origen: Vector3i, destino: Vector3i) -> bool:
	if not dentro_de_limites(origen) or not dentro_de_limites(destino):
		return false
	if obtener_bloque(origen.x, origen.y, origen.z) == AIRE:
		return false
	if obtener_bloque(destino.x, destino.y, destino.z) != AIRE:
		return false
	var tipo: int = obtener_bloque(origen.x, origen.y, origen.z)
	voxeles[destino.y][destino.z][destino.x] = tipo
	voxeles[origen.y][origen.z][origen.x] = AIRE
	bloques_cambiados_desde_ultimo_planeta += 1
	return true

func clave_celda(celda: Vector3i) -> String:
	return str(celda.x) + ":" + str(celda.y) + ":" + str(celda.z)


func nombre_capa(celda: Vector3i) -> String:
	if celda.x < 0 or celda.x >= ANCHO_MUNDO or celda.z < 0 or celda.z >= PROFUNDIDAD_MUNDO:
		return "fuera del terreno"
	var profundidad: int = int(alturas_superficie[celda.x][celda.z]) - celda.y
	if celda.y == 0:
		return "roca de fondo"
	if profundidad <= 0:
		return "superficie"
	if profundidad <= 3:
		return "suelo organico"
	if profundidad <= 6:
		return "sedimentos"
	if profundidad <= 13:
		return "corteza rocosa"
	if profundidad <= 19:
		return "roca profunda"
	if float(perfil_actual.get("temperatura", 0.0)) > 0.18:
		return "zona geotermica"
	return "manto rocoso profundo"


func datos_de_bloque(tipo: int) -> Dictionary:
	return datos_bloque.get(tipo, {"nombre": "Bloque desconocido", "categoria": "desconocido"})


func crear_marcador_deposito(indice: int) -> void:
	if indice < 0 or indice >= depositos.size():
		return
	var deposito: Dictionary = depositos[indice]
	if is_instance_valid(deposito.get("marcador")):
		return
	var contenedor := Node3D.new()
	contenedor.name = "MarcadorVetaDetectada_" + str(indice)
	contenedor.position = deposito.get("posicion_superficie", Vector3.ZERO) + Vector3(0.0, 0.7, 0.0)
	mundo.add_child(contenedor)
	var marcador := MeshInstance3D.new()
	marcador.name = "BalizaLuminosa"
	var esfera := SphereMesh.new()
	esfera.radius = 0.28
	esfera.height = 0.56
	esfera.radial_segments = 8
	esfera.rings = 5
	marcador.mesh = esfera
	var material := StandardMaterial3D.new()
	material.albedo_color = deposito.get("color", Color("#67e8ef"))
	material.emission_enabled = true
	material.emission = material.albedo_color
	material.emission_energy_multiplier = 1.6
	marcador.material_override = material
	contenedor.add_child(marcador)
	var etiqueta := Label3D.new()
	etiqueta.name = "EtiquetaVeta"
	etiqueta.text = "VETA DETECTADA\n" + str(deposito.get("nombre_local", "Mineral")) + "\nExcava debajo"
	etiqueta.font_size = 24
	etiqueta.pixel_size = 0.006
	etiqueta.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	etiqueta.no_depth_test = true
	etiqueta.position = Vector3(0.0, 0.65, 0.0)
	contenedor.add_child(etiqueta)
	deposito["marcador"] = contenedor
	deposito["revelado"] = true
	depositos[indice] = deposito


func _physics_process(delta: float) -> void:
	if not is_instance_valid(jugador):
		return
	var entrada := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		entrada.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		entrada.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		entrada.y += 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		entrada.y -= 1.0
	entrada = entrada.normalized()
	var bloqueado: bool = entrada_bloqueada()
	if bloqueado:
		entrada = Vector2.ZERO

	var adelante := Vector3(-sin(yaw), 0.0, -cos(yaw))
	var derecha := Vector3(cos(yaw), 0.0, -sin(yaw))
	var direccion := derecha * entrada.x + adelante * entrada.y
	if direccion.length() > 0.0:
		direccion = direccion.normalized()
	var velocidad_actual: float = velocidad_correr if Input.is_key_pressed(KEY_SHIFT) else velocidad_caminar
	velocidad_actual *= multiplicador_velocidad()
	jugador.velocity.x = direccion.x * velocidad_actual
	jugador.velocity.z = direccion.z * velocidad_actual
	if not jugador.is_on_floor():
		jugador.velocity.y -= gravedad_actual * delta
	elif Input.is_key_pressed(KEY_SPACE) and not bloqueado:
		jugador.velocity.y = fuerza_salto
	jugador.move_and_slide()

	if jugador.global_position.y < -8.0 or absf(jugador.global_position.x) > float(ANCHO_MUNDO) * 0.7 or absf(jugador.global_position.z) > float(PROFUNDIDAD_MUNDO) * 0.7:
		jugador.global_position = posicion_segura
		jugador.velocity = Vector3.ZERO
		jugador.reset_physics_interpolation()
		etiqueta_estado.text = "Recuperacion de seguridad: regreso a la zona de inicio."
		print("RECUPERACION DE SEGURIDAD: explorador reubicado.")

	jugador.rotation.y = yaw
	actualizar_camara()
	actualizar_objetivo_apuntado()


func actualizar_objetivo_apuntado() -> void:
	if modo_construccion and mensaje_fantasma != "":
		etiqueta_objetivo.text = "+\n" + mensaje_fantasma
		return
	var resultado: Dictionary = obtener_objetivo()
	if resultado.is_empty():
		etiqueta_objetivo.text = "+"
		return
	var colisionador: Object = resultado.get("collider")
	if colisionador is Node and (colisionador as Node).has_meta("edificacion_id"):
		var tipo_pieza_apuntada: String = str((colisionador as Node).get_meta("tipo_pieza", "pieza"))
		etiqueta_objetivo.text = "+\n" + str(NOMBRES_PIEZAS.get(tipo_pieza_apuntada, "Pieza construida"))
		return
	var celda: Vector3i = convertir_posicion_a_celda(resultado["position"], resultado["normal"])
	if not dentro_de_limites(celda):
		etiqueta_objetivo.text = "+"
		return
	var tipo: int = obtener_bloque(celda.x, celda.y, celda.z)
	if tipo == AIRE:
		etiqueta_objetivo.text = "+"
		return
	var datos: Dictionary = datos_de_bloque(tipo)
	var capa: String = nombre_capa(celda)
	etiqueta_objetivo.text = "+\n" + str(datos.get("nombre", "Bloque")) + " | " + capa


func obtener_objetivo() -> Dictionary:
	if not is_instance_valid(camara):
		return {}
	var centro: Vector2 = get_viewport().get_visible_rect().size * 0.5
	var origen: Vector3 = camara.project_ray_origin(centro)
	var direccion: Vector3 = camara.project_ray_normal(centro)
	var consulta := PhysicsRayQueryParameters3D.create(origen, origen + direccion * DISTANCIA_MINADO)
	consulta.exclude = [jugador.get_rid()]
	consulta.collide_with_areas = false
	return get_world_3d().direct_space_state.intersect_ray(consulta)


func convertir_posicion_a_celda(posicion: Vector3, normal: Vector3) -> Vector3i:
	# Retrocede ligeramente desde la cara alcanzada para obtener el bloque del lado interior.
	var interior: Vector3 = posicion - normal * 0.025
	return Vector3i(
		floori(interior.x + float(ANCHO_MUNDO) / 2.0),
		floori(interior.y),
		floori(interior.z + float(PROFUNDIDAD_MUNDO) / 2.0)
	)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if procesar_tecla_modulos(event):
			return
	if cuaderno_abierto():
		return
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			elif modo_construccion:
				colocar_pieza_apuntada()
			else:
				minar_bloque_apuntado()
			return
		if event.button_index == MOUSE_BUTTON_RIGHT and modo_construccion:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				desmontar_pieza_apuntada()
			return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		yaw -= event.relative.x * 0.0025
		pitch = clampf(pitch - event.relative.y * 0.0025, -1.25, 1.25)
		return

	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_ESCAPE:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
			KEY_B:
				modo_construccion = not modo_construccion
				if modo_construccion and m_ecos != null and is_instance_valid(m_ecos):
					m_ecos.call("salir_canto")
				actualizar_etiqueta_construccion()
				etiqueta_estado.text = "Modo construccion activado." if modo_construccion else "Modo construccion desactivado; clic izquierdo vuelve a minar."
			KEY_Q:
				if modo_construccion:
					rotacion_construccion = (rotacion_construccion + 1) % 2
					actualizar_etiqueta_construccion()
			KEY_1:
				seleccionar_pieza_construccion(0)
			KEY_2:
				seleccionar_pieza_construccion(1)
			KEY_3:
				seleccionar_pieza_construccion(2)
			KEY_4:
				seleccionar_pieza_construccion(3)
			KEY_5:
				seleccionar_pieza_construccion(4)
			KEY_6:
				seleccionar_pieza_construccion(5)
			KEY_7:
				seleccionar_pieza_construccion(6)
			KEY_8:
				seleccionar_pieza_construccion(7)
			KEY_9:
				seleccionar_pieza_construccion(8)
			KEY_V:
				modo_camara = (modo_camara + 1) % NOMBRES_CAMARA.size()
				actualizar_camara()
				etiqueta_estado.text = "Camara: " + NOMBRES_CAMARA[modo_camara]
			KEY_P:
				generar_planeta(indice_planeta + 1)
			KEY_F:
				escanear_vetas()
			KEY_E:
				examinar_bloque_apuntado()
			KEY_R:
				colocar_soporte_apuntado()
			KEY_F1:
				alternar_ayuda()
			KEY_M:
				llamar_modulo(m_audio, "alternar_silencio", [])
			KEY_N:
				llamar_modulo(m_audio, "ciclar_modo_estatica", [])
			KEY_F9:
				depurar_dar_recursos()
			KEY_F10:
				llamar_modulo(m_industria, "agregar_rp", [10, "depuracion"])
			KEY_F11:
				llamar_modulo(m_ecos, "aparecer_eco_cerca", [])
			KEY_F12:
				depuracion_visible = not depuracion_visible
				etiqueta_depuracion.visible = depuracion_visible


func seleccionar_pieza_construccion(indice: int) -> void:
	if not modo_construccion:
		return
	if indice < 0 or indice >= PIEZAS_CONSTRUCCION.size():
		return
	pieza_construccion_seleccionada = PIEZAS_CONSTRUCCION[indice]
	actualizar_etiqueta_construccion()
	etiqueta_estado.text = "Pieza seleccionada: " + str(NOMBRES_PIEZAS[pieza_construccion_seleccionada])


func actualizar_etiqueta_construccion() -> void:
	if etiqueta_construccion == null:
		return
	if not modo_construccion:
		etiqueta_construccion.text = "CONSTRUCCION: desactivada | B activar | G recolectar recursos"
		return
	var costes: Dictionary = costes_pieza(pieza_construccion_seleccionada)
	var nombre: String = str(NOMBRES_PIEZAS.get(pieza_construccion_seleccionada, pieza_construccion_seleccionada))
	etiqueta_construccion.text = "CONSTRUCCION ACTIVA | 1-5 estructura | 6 cobertizo | 7 cabaña | 8 piedra/adobe | 9 sellado | Q girar\nSeleccion: " + nombre + " | " + texto_costes_con_inventario(costes) + " | Izq colocar / Der desmontar"

func recurso_base_construccion() -> String:
	# Abstraccion provisional: utiliza un recurso estructural presente en este planeta.
	# Prioriza minerales y materiales comunes; el refinado real se implementara mas adelante.
	var recursos_planeta: Array = perfil_actual.get("recursos", [])
	var prioridad: Array[String] = ["hematita", "magnetita", "obsidiana", "calcopirita", "yeso", "cuarzo", "criomita", "azufre", "resonita"]
	for id_preferido in prioridad:
		for recurso_var in recursos_planeta:
			if recurso_var is Dictionary and str(recurso_var.get("id", "")) == id_preferido:
				return id_preferido
	if not recursos_planeta.is_empty() and recursos_planeta[0] is Dictionary:
		return str(recursos_planeta[0].get("id", "hematita"))
	return "hematita"


func costes_pieza(id_pieza: String) -> Dictionary:
	if id_pieza.begins_with("refugio_") and m_refugios != null and is_instance_valid(m_refugios):
		var costes_refugio: Variant = m_refugios.call("costes_refugio", id_pieza)
		if costes_refugio is Dictionary:
			return (costes_refugio as Dictionary).duplicate(true)
	var recurso: String = recurso_base_construccion()
	return {recurso: int(COSTES_PIEZAS.get(id_pieza, 1))}

func texto_costes_con_inventario(costes: Dictionary) -> String:
	if costes.is_empty():
		return "coste no definido"
	var partes: Array[String] = []
	for id_item_var in costes.keys():
		var id_item: String = str(id_item_var)
		var nombre_item: String = id_item.capitalize()
		if m_industria != null and is_instance_valid(m_industria) and m_industria.has_method("nombre_item"):
			nombre_item = str(m_industria.call("nombre_item", id_item))
		partes.append(nombre_item + " x" + str(int(costes[id_item])) + " (" + str(int(inventario.get(id_item, 0))) + ")")
	return ", ".join(partes)

func faltan_costes(costes: Dictionary) -> String:
	for id_item_var in costes.keys():
		var id_item: String = str(id_item_var)
		if int(inventario.get(id_item, 0)) < int(costes[id_item_var]):
			return "Faltan materiales: " + texto_costes_con_inventario({id_item: int(costes[id_item_var])}) + "."
	return ""

func pagar_costes(costes: Dictionary) -> void:
	for id_item_var in costes.keys():
		var id_item: String = str(id_item_var)
		inventario[id_item] = int(inventario.get(id_item, 0)) - int(costes[id_item_var])

func es_pieza_refugio(id_pieza: String) -> bool:
	return id_pieza.begins_with("refugio_")

func definir_pieza(id_pieza: String, rotacion: int) -> Dictionary:
	var tamano := Vector3.ONE
	var color := Color("#b0a18b")
	match id_pieza:
		"cimiento":
			tamano = Vector3(0.96, 0.18, 0.96)
			color = Color("#8e958f")
		"columna":
			tamano = Vector3(0.16, 1.0, 0.16)
			color = Color("#98714e")
		"viga":
			tamano = Vector3(1.08, 0.14, 0.14) if rotacion == 0 else Vector3(0.14, 0.14, 1.08)
			color = Color("#a57a50")
		"pared":
			tamano = Vector3(0.12, 1.0, 0.96) if rotacion == 0 else Vector3(0.96, 1.0, 0.12)
			color = Color("#c0b9a5")
		"techo":
			tamano = Vector3(0.98, 0.12, 0.98)
			color = Color("#687d87")
		"refugio_ramas":
			tamano = Vector3(2.2, 1.5, 2.2)
			color = Color("#647f55")
		"refugio_troncos":
			tamano = Vector3(2.5, 1.9, 2.5)
			color = Color("#75553d")
		"refugio_mamposteria":
			tamano = Vector3(2.7, 2.1, 2.7)
			color = Color("#9a9588")
		"refugio_sellado":
			tamano = Vector3(2.5, 2.2, 2.5)
			color = Color("#6b8795")
	return {"tamano": tamano, "color": color}


func centro_celda_x(x: float) -> float:
	return floorf(x + float(ANCHO_MUNDO) / 2.0) - float(ANCHO_MUNDO) / 2.0 + 0.5


func centro_celda_z(z: float) -> float:
	return floorf(z + float(PROFUNDIDAD_MUNDO) / 2.0) - float(PROFUNDIDAD_MUNDO) / 2.0 + 0.5


func calcular_posicion_pieza(hit: Vector3, normal: Vector3, id_pieza: String, rotacion: int, colisionador: Object) -> Dictionary:
	var base_x := centro_celda_x(hit.x)
	var base_z := centro_celda_z(hit.z)
	var posicion := Vector3(base_x, hit.y, base_z)
	var rotacion_final: int = rotacion
	match id_pieza:
		"cimiento":
			if normal.y < 0.65:
				return {"valida": false, "mensaje": "Los cimientos solo se colocan sobre una superficie horizontal solida."}
			posicion.y = hit.y + 0.09
		"columna":
			if normal.y < 0.65:
				return {"valida": false, "mensaje": "Apunta a la cara superior de un cimiento para levantar una columna."}
			posicion.y = hit.y + 0.5
		"viga":
			if normal.y < 0.65:
				return {"valida": false, "mensaje": "Apunta a la parte superior de una columna para colocar una viga."}
			posicion.x += 0.5 if rotacion == 0 else 0.0
			posicion.z += 0.5 if rotacion == 1 else 0.0
			posicion.y = hit.y + 0.07
		"pared":
			if absf(normal.y) > 0.65:
				return {"valida": false, "mensaje": "Para colocar una pared, apunta al lateral de una columna."}
			if absf(normal.x) > 0.5:
				# La cara fina queda pegada al lateral; la pared se extiende hasta la siguiente columna.
				posicion.x = hit.x + normal.x * 0.065
				posicion.z = centro_celda_z(hit.z) + 0.5
				rotacion_final = 0
			else:
				posicion.z = hit.z + normal.z * 0.065
				posicion.x = centro_celda_x(hit.x) + 0.5
				rotacion_final = 1
			if colisionador is Node3D and (colisionador as Node3D).has_meta("edificacion_id"):
				posicion.y = (colisionador as Node3D).global_position.y
			else:
				posicion.y = floorf(hit.y) + 0.5
		"techo":
			if normal.y < 0.65:
				return {"valida": false, "mensaje": "Los paneles de techo se colocan encima de vigas."}
			posicion.y = hit.y + 0.06
		"refugio_ramas", "refugio_troncos", "refugio_mamposteria", "refugio_sellado":
			if normal.y < 0.65:
				return {"valida": false, "mensaje": "Los refugios necesitan una superficie firme y aproximadamente horizontal."}
			posicion.y = hit.y
	return {"valida": true, "posicion": posicion, "rotacion": rotacion_final}


func evaluar_colocacion(id_pieza: String, resultado: Dictionary) -> Dictionary:
	# Evaluacion pura: la usan tanto la vista fantasma como la colocacion real.
	if resultado.is_empty():
		return {"valida": false, "mensaje": "No hay una superficie al alcance para construir."}
	var hit: Vector3 = resultado["position"]
	var normal: Vector3 = resultado["normal"]
	var colisionador: Object = resultado.get("collider")
	var calculo: Dictionary = calcular_posicion_pieza(hit, normal, id_pieza, rotacion_construccion, colisionador)
	if not bool(calculo.get("valida", false)):
		return {"valida": false, "mensaje": str(calculo.get("mensaje", "Posicion de construccion no valida."))}
	var posicion: Vector3 = calculo["posicion"]
	var rotacion_final: int = int(calculo.get("rotacion", rotacion_construccion))
	var salida: Dictionary = {"valida": false, "posicion": posicion, "rotacion": rotacion_final, "mensaje": ""}
	var motivo: String = motivo_soporte_invalido(id_pieza, posicion, hit, normal, colisionador)
	if motivo != "":
		salida["mensaje"] = motivo
		return salida
	if hay_pieza_superpuesta(id_pieza, posicion):
		salida["mensaje"] = "Ya hay una pieza de construccion ocupando esa posicion."
		return salida
	if Vector2(jugador.global_position.x - posicion.x, jugador.global_position.z - posicion.z).length() < 0.72 and absf(jugador.global_position.y - posicion.y) < 1.4:
		salida["mensaje"] = "Alejate de la posicion de la pieza antes de construir."
		return salida
	if es_pieza_refugio(id_pieza) and m_refugios != null and is_instance_valid(m_refugios):
		var error_refugio: String = str(m_refugios.call("validar_refugio", id_pieza))
		if error_refugio != "":
			salida["mensaje"] = error_refugio
			return salida
	var costes: Dictionary = costes_pieza(id_pieza)
	var faltante: String = faltan_costes(costes)
	if faltante != "":
		salida["mensaje"] = faltante
		return salida
	salida["costes"] = costes
	salida["valida"] = true
	salida["mensaje"] = "Colocar " + str(NOMBRES_PIEZAS.get(id_pieza, id_pieza)) + " (" + texto_costes_con_inventario(costes) + ")"
	return salida

func colocar_pieza_apuntada() -> void:
	var resultado: Dictionary = obtener_objetivo()
	var id_pieza: String = pieza_construccion_seleccionada
	var evaluacion: Dictionary = evaluar_colocacion(id_pieza, resultado)
	if not bool(evaluacion.get("valida", false)):
		etiqueta_estado.text = str(evaluacion.get("mensaje", "Posicion no valida."))
		return
	var posicion: Vector3 = evaluacion["posicion"]
	var rotacion_final: int = int(evaluacion.get("rotacion", rotacion_construccion))
	var costes: Dictionary = evaluacion.get("costes", costes_pieza(id_pieza))
	pagar_costes(costes)
	contador_edificacion += 1
	var registro: Dictionary = {
		"id": "edif_%d_%d" % [Time.get_ticks_usec(), contador_edificacion],
		"tipo": id_pieza,
		"x": posicion.x,
		"y": posicion.y,
		"z": posicion.z,
		"rotacion": rotacion_final,
		"costes": costes.duplicate(true)
	}
	# Campos heredados para poder desmontar edificaciones guardadas en las entradas 010-015.
	if costes.size() == 1:
		var id_recurso: String = str(costes.keys()[0])
		registro["material_costo"] = id_recurso
		registro["coste"] = int(costes[id_recurso])
	edificaciones_planeta.append(registro)
	crear_visual_edificacion(registro)
	var coste_texto: String = texto_costes_con_inventario(costes)
	etiqueta_estado.text = str(NOMBRES_PIEZAS[id_pieza]) + " colocada. Coste: " + coste_texto + "."
	print("CONSTRUCCION COLOCADA: ", str(NOMBRES_PIEZAS[id_pieza]), " | posicion: ", str(posicion), " | costes: ", str(costes))
	actualizar_etiqueta_inventario()
	actualizar_etiqueta_construccion()
	guardar_estado_planeta_en_memoria()
	guardar_partida_persistente()
	emitir_evento("pieza_colocada", {"tipo": id_pieza})

func motivo_soporte_invalido(id_pieza: String, posicion: Vector3, hit: Vector3, normal: Vector3, colisionador: Object) -> String:
	# Devuelve "" si el apoyo es valido, o el motivo en texto.
	if es_pieza_refugio(id_pieza):
		if colisionador != cuerpo_terreno or normal.y < 0.65:
			return "Coloca el refugio directamente sobre terreno firme y horizontal."
		var celda_base: Vector3i = convertir_posicion_a_celda(hit, normal)
		if not dentro_de_limites(celda_base):
			return "La base del refugio queda fuera del terreno editable."
		if m_derrumbes != null and is_instance_valid(m_derrumbes) and not bool(m_derrumbes.call("suelo_acepta_edificacion", celda_base)):
			return "Ese suelo es movedizo o poco cohesivo. Busca roca o terreno firme para apoyar el refugio."
		return ""
	match id_pieza:
		"cimiento":
			if colisionador != cuerpo_terreno:
				return "Coloca el cimiento directamente sobre el terreno; no sobre otra pieza."
			var celda_suelo: Vector3i = convertir_posicion_a_celda(hit, normal)
			if not dentro_de_limites(celda_suelo) or obtener_bloque(celda_suelo.x, celda_suelo.y, celda_suelo.z) in [AIRE, MAGMA]:
				return "El cimiento necesita suelo firme debajo."
		"columna":
			if not existe_pieza_superficie("cimiento", posicion.x, posicion.z, hit.y):
				return "La columna debe apoyarse en la parte superior de un cimiento (tecla 1)."
		"viga":
			var extremo_a := Vector3(centro_celda_x(hit.x), hit.y, centro_celda_z(hit.z))
			var extremo_b: Vector3 = extremo_a + (Vector3.RIGHT if rotacion_construccion == 0 else Vector3.BACK)
			if not existe_columna_en_tope(extremo_a, hit.y) and not existe_columna_en_tope(extremo_b, hit.y):
				return "La viga necesita apoyarse en la parte superior de al menos una columna."
		"pared":
			if not existe_columna_cerca(posicion, 1.35):
				return "El panel de pared necesita una columna cercana como apoyo."
		"techo":
			if not existe_viga_cerca(posicion, hit.y):
				return "El panel de techo necesita una viga debajo (tecla 3)."
	return ""


func hay_pieza_superpuesta(id_pieza: String, posicion: Vector3) -> bool:
	for registro in edificaciones_planeta:
		var otra_posicion := Vector3(float(registro.get("x", 0.0)), float(registro.get("y", 0.0)), float(registro.get("z", 0.0)))
		var otro_tipo: String = str(registro.get("tipo", ""))
		# El techo debe tocar la viga que lo sostiene; ese contacto no es un solapamiento invalido.
		if id_pieza == "techo" and otro_tipo == "viga":
			continue
		if otra_posicion.distance_to(posicion) < 0.22:
			return true
	return false


func existe_pieza_superficie(tipo: String, x: float, z: float, altura_superficie: float) -> bool:
	for registro in edificaciones_planeta:
		if str(registro.get("tipo", "")) != tipo:
			continue
		var px: float = float(registro.get("x", 0.0))
		var py: float = float(registro.get("y", 0.0))
		var pz: float = float(registro.get("z", 0.0))
		var definicion: Dictionary = definir_pieza(tipo, int(registro.get("rotacion", 0)))
		var tamano_pieza: Vector3 = definicion["tamano"]
		var mitad_y: float = tamano_pieza.y * 0.5
		if Vector2(px - x, pz - z).length() <= 0.52 and absf((py + mitad_y) - altura_superficie) <= 0.10:
			return true
	return false


func existe_columna_en_tope(posicion_xz: Vector3, altura_tope: float) -> bool:
	for registro in edificaciones_planeta:
		if str(registro.get("tipo", "")) != "columna":
			continue
		var px: float = float(registro.get("x", 0.0))
		var py: float = float(registro.get("y", 0.0))
		var pz: float = float(registro.get("z", 0.0))
		if Vector2(px - posicion_xz.x, pz - posicion_xz.z).length() <= 0.28 and absf(py + 0.5 - altura_tope) <= 0.12:
			return true
	return false


func existe_columna_cerca(posicion: Vector3, distancia: float) -> bool:
	for registro in edificaciones_planeta:
		if str(registro.get("tipo", "")) != "columna":
			continue
		var otra := Vector3(float(registro.get("x", 0.0)), float(registro.get("y", 0.0)), float(registro.get("z", 0.0)))
		if Vector2(otra.x - posicion.x, otra.z - posicion.z).length() <= distancia and absf(otra.y - posicion.y) <= 0.65:
			return true
	return false


func existe_viga_cerca(posicion: Vector3, altura_base: float) -> bool:
	for registro in edificaciones_planeta:
		if str(registro.get("tipo", "")) != "viga":
			continue
		var px: float = float(registro.get("x", 0.0))
		var py: float = float(registro.get("y", 0.0))
		var pz: float = float(registro.get("z", 0.0))
		if Vector2(px - posicion.x, pz - posicion.z).length() <= 0.78 and absf(py + 0.07 - altura_base) <= 0.16:
			return true
	return false


func crear_visual_edificacion(registro: Dictionary) -> void:
	if not is_instance_valid(nodo_edificaciones):
		return
	var tipo: String = str(registro.get("tipo", "cimiento"))
	if es_pieza_refugio(tipo) and m_refugios != null and is_instance_valid(m_refugios):
		m_refugios.call("crear_visual_refugio", registro)
		return
	var rotacion: int = int(registro.get("rotacion", 0))
	var definicion: Dictionary = definir_pieza(tipo, rotacion)
	var posicion := Vector3(float(registro.get("x", 0.0)), float(registro.get("y", 0.0)), float(registro.get("z", 0.0)))
	var raiz := StaticBody3D.new()
	raiz.name = "Edificacion_" + str(registro.get("id", "pieza"))
	raiz.collision_layer = 1
	raiz.collision_mask = 1
	raiz.position = posicion
	raiz.set_meta("edificacion_id", str(registro.get("id", "")))
	raiz.set_meta("tipo_pieza", tipo)
	nodo_edificaciones.add_child(raiz)

	var malla := MeshInstance3D.new()
	malla.name = "Malla_" + tipo
	var caja := BoxMesh.new()
	caja.size = definicion["tamano"]
	malla.mesh = caja
	var material := StandardMaterial3D.new()
	material.albedo_color = definicion["color"]
	material.roughness = 0.88
	material.metallic = 0.0
	material.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
	malla.material_override = material
	malla.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	raiz.add_child(malla)

	var colision := CollisionShape3D.new()
	var caja_colision := BoxShape3D.new()
	caja_colision.size = definicion["tamano"]
	colision.shape = caja_colision
	raiz.add_child(colision)


func reconstruir_edificaciones_visuales() -> void:
	if not is_instance_valid(nodo_edificaciones):
		return
	for hijo in nodo_edificaciones.get_children():
		hijo.free()
	for registro in edificaciones_planeta:
		crear_visual_edificacion(registro)


func desmontar_pieza_apuntada() -> void:
	var resultado: Dictionary = obtener_objetivo()
	if resultado.is_empty():
		etiqueta_estado.text = "Apunta a una pieza construida para desmontarla."
		return
	var colisionador: Object = resultado.get("collider")
	if not (colisionador is Node) or not (colisionador as Node).has_meta("edificacion_id"):
		etiqueta_estado.text = "El objetivo no es una pieza construida; clic derecho solo desmonta construcciones."
		return
	var id_edificacion: String = str((colisionador as Node).get_meta("edificacion_id", ""))
	for i in range(edificaciones_planeta.size() - 1, -1, -1):
		var registro: Dictionary = edificaciones_planeta[i]
		if str(registro.get("id", "")) != id_edificacion:
			continue
		var costes: Variant = registro.get("costes", {})
		var reembolsos: Array[String] = []
		if costes is Dictionary and not (costes as Dictionary).is_empty():
			for id_item_var in (costes as Dictionary).keys():
				var id_item: String = str(id_item_var)
				var cantidad_original: int = int((costes as Dictionary)[id_item_var])
				var devolucion: int = floori(float(cantidad_original) * factor_devolucion + 0.0001)
				if devolucion > 0:
					inventario[id_item] = int(inventario.get(id_item, 0)) + devolucion
					reembolsos.append(id_item + " x" + str(devolucion))
		else:
			var recurso: String = str(registro.get("material_costo", recurso_base_construccion()))
			var coste_antiguo: int = int(registro.get("coste", 1))
			var devolucion_antigua: int = floori(float(coste_antiguo) * factor_devolucion + 0.0001)
			if devolucion_antigua > 0:
				inventario[recurso] = int(inventario.get(recurso, 0)) + devolucion_antigua
				reembolsos.append(recurso + " x" + str(devolucion_antigua))
		edificaciones_planeta.remove_at(i)
		colisionador.queue_free()
		var tipo_pieza: String = str(registro.get("tipo", ""))
		var texto_devolucion: String = ", ".join(reembolsos) if not reembolsos.is_empty() else "ningun material (fraccion de reembolso inferior a 1)"
		etiqueta_estado.text = str(NOMBRES_PIEZAS.get(tipo_pieza, "Pieza")) + " desmontada. Reembolso: " + texto_devolucion + "."
		print("CONSTRUCCION DESMONTADA: ", id_edificacion, " | reembolso: ", texto_devolucion)
		emitir_evento("pieza_desmontada", {"tipo": tipo_pieza})
		actualizar_etiqueta_inventario()
		actualizar_etiqueta_construccion()
		guardar_estado_planeta_en_memoria()
		guardar_partida_persistente()
		return
	etiqueta_estado.text = "No se encontro el registro de esa pieza; no se elimino nada."

func minar_bloque_apuntado() -> void:
	var resultado: Dictionary = obtener_objetivo()
	if resultado.is_empty():
		etiqueta_estado.text = "No estas apuntando a un bloque alcanzable."
		return
	var colisionador: Object = resultado.get("collider")
	if colisionador is Node and (colisionador as Node).has_meta("edificacion_id"):
		etiqueta_estado.text = "Estas apuntando a una construccion. Pulsa B y usa clic derecho para desmontarla."
		return
	var celda: Vector3i = convertir_posicion_a_celda(resultado["position"], resultado["normal"])
	if not dentro_de_limites(celda):
		etiqueta_estado.text = "El bloque esta fuera de la zona editable."
		return
	var tipo: int = obtener_bloque(celda.x, celda.y, celda.z)
	if tipo == AIRE:
		etiqueta_estado.text = "No hay un bloque solido en ese punto."
		return
	if tipo == ROCA_FONDO:
		etiqueta_estado.text = "La roca de fondo no puede romperse con el equipo actual."
		return
	if tipo == MAGMA:
		etiqueta_estado.text = "Material geotermico extremo: requiere proteccion y herramienta especializada."
		return

	var datos: Dictionary = datos_de_bloque(tipo)
	var clave: String = clave_celda(celda)
	voxeles[celda.y][celda.z][celda.x] = AIRE
	depurar_soportes_invalidos()
	bloques_extraidos += 1
	bloques_cambiados_desde_ultimo_planeta += 1
	if datos.get("categoria", "") == "recurso":
		var id_material: String = str(datos.get("id_material", "desconocido"))
		inventario[id_material] = int(inventario.get(id_material, 0)) + 1
		var indice_deposito: int = int(deposito_por_celda.get(clave, -1))
		if indice_deposito >= 0 and indice_deposito < depositos.size():
			var registro: Dictionary = depositos[indice_deposito]
			registro["restantes"] = maxi(0, int(registro.get("restantes", 1)) - 1)
			if prob_extra_recurso > 0.0 and randf() < prob_extra_recurso:
				inventario[id_material] = int(inventario.get(id_material, 0)) + 1
				print("EXTRA DE RECURSO: ", id_material, " +1 (bonus activo)")
			if int(registro["restantes"]) == 0 and is_instance_valid(registro.get("marcador")):
				registro["marcador"].queue_free()
			depositos[indice_deposito] = registro
		var info_cientifica: Dictionary = catalogo_materiales.get("materiales", {}).get(id_material, {})
		print("RECURSO EXTRAIDO: ", str(datos.get("nombre", id_material)), " | ", str(info_cientifica.get("nombre_cientifico", id_material)), " | formula: ", str(info_cientifica.get("formula", "desconocida")))
		etiqueta_estado.text = "Extraido: " + str(datos.get("nombre", id_material)) + ". Inventario actualizado; autoguardado activo."
		emitir_evento("recurso_extraido", {"id_material": id_material})
	else:
		etiqueta_estado.text = "Bloque extraido: " + str(datos.get("nombre", "bloque")) + " | capa: " + nombre_capa(celda)
		llamar_modulo(m_recoleccion, "procesar_bloque_minado", [celda, tipo, datos])
	print("BLOQUE EXTRAIDO: ", str(datos.get("nombre", "bloque")), " | celda: ", str(celda), " | bloques retirados: ", bloques_extraidos)
	reconstruir_malla_y_colision()
	actualizar_estado_estabilidad(celda)
	actualizar_etiqueta_inventario()
	guardar_estado_planeta_en_memoria()
	guardar_partida_persistente()
	emitir_evento("bloque_minado", {"celda": celda, "tipo_bloque": tipo})


func colocar_soporte_apuntado() -> void:
	var resultado: Dictionary = obtener_objetivo()
	if resultado.is_empty():
		etiqueta_estado.text = "Apunta a la cara de un bloque que forme el techo o una pared del túnel."
		return
	var celda_soporte: Vector3i = convertir_posicion_a_celda(
		resultado["position"] + resultado["normal"] * 0.20,
		resultado["normal"]
	)
	if not dentro_de_limites(celda_soporte):
		etiqueta_estado.text = "No se puede colocar un soporte fuera del terreno editable."
		return
	if soportes_planeta.has(celda_soporte):
		etiqueta_estado.text = "Ya hay un soporte en esa posición."
		return
	if not soporte_es_valido(celda_soporte):
		var motivo: String = ""
		if m_derrumbes != null and is_instance_valid(m_derrumbes):
			motivo = str(m_derrumbes.call("motivo_rechazo_soporte", celda_soporte))
		if motivo == "":
			motivo = "Coloca el soporte en un hueco subterráneo con suelo cohesivo debajo y techo sólido encima."
		etiqueta_estado.text = motivo
		aviso(motivo, 3.5)
		return
	var posicion_mundo := posicion_celda(celda_soporte)
	var distancia_horizontal := Vector2(
		jugador.global_position.x - posicion_mundo.x,
		jugador.global_position.z - posicion_mundo.z
	).length()
	if distancia_horizontal < 0.72 and absf(jugador.global_position.y - posicion_mundo.y) < 1.8:
		etiqueta_estado.text = "Aléjate un poco del hueco para no colocar el soporte encima del explorador."
		return

	soportes_planeta.append(celda_soporte)
	crear_soporte_visual(celda_soporte)
	etiqueta_estado.text = "Soporte experimental colocado. Reduce el riesgo estimado alrededor, pero aún no tiene colisión física."
	print("SOPORTE COLOCADO: celda ", str(celda_soporte), " | total en este planeta: ", soportes_planeta.size())
	actualizar_estado_estabilidad(celda_soporte)
	emitir_evento("soporte_colocado", {"celda": celda_soporte})
	guardar_estado_planeta_en_memoria()
	guardar_partida_persistente()


func soporte_es_valido(celda: Vector3i) -> bool:
	if not dentro_de_limites(celda) or celda.y <= 1 or celda.y >= ALTURA_MUNDO - 2:
		return false
	if obtener_bloque(celda.x, celda.y, celda.z) != AIRE:
		return false
	if obtener_bloque(celda.x, celda.y - 1, celda.z) in [AIRE, MAGMA]:
		return false
	if obtener_bloque(celda.x, celda.y + 1, celda.z) in [AIRE, MAGMA]:
		return false
	if m_derrumbes != null and is_instance_valid(m_derrumbes) and not bool(m_derrumbes.call("celda_acepta_soportes", celda)):
		return false
	if int(alturas_superficie[celda.x][celda.z]) - celda.y < 4:
		return false
	return true


func posicion_celda(celda: Vector3i) -> Vector3:
	return Vector3(
		float(celda.x) - float(ANCHO_MUNDO) / 2.0 + 0.5,
		float(celda.y),
		float(celda.z) - float(PROFUNDIDAD_MUNDO) / 2.0 + 0.5
	)


func reconstruir_soportes_visuales() -> void:
	if not is_instance_valid(nodo_soportes):
		return
	for i in range(soportes_planeta.size() - 1, -1, -1):
		if not soporte_es_valido(soportes_planeta[i]):
			soportes_planeta.remove_at(i)
	for hijo in nodo_soportes.get_children():
		hijo.free()
	for celda_soporte in soportes_planeta:
		crear_soporte_visual(celda_soporte)


func crear_soporte_visual(celda: Vector3i) -> void:
	if not is_instance_valid(nodo_soportes):
		return
	var raiz := Node3D.new()
	raiz.name = "Soporte_%d_%d_%d" % [celda.x, celda.y, celda.z]
	nodo_soportes.add_child(raiz)
	var centro := posicion_celda(celda)
	if material_soporte == null:
		material_soporte = StandardMaterial3D.new()
		material_soporte.albedo_color = Color("#8a6142")
		material_soporte.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
		material_soporte.roughness = 1.0
		material_soporte.metallic = 0.0
	# Dos postes y una viga forman un marco de madera muy ligero en polígonos.
	crear_pieza_soporte(raiz, centro + Vector3(-0.36, 0.48, 0.0), Vector3(0.12, 0.96, 0.12))
	crear_pieza_soporte(raiz, centro + Vector3(0.36, 0.48, 0.0), Vector3(0.12, 0.96, 0.12))
	crear_pieza_soporte(raiz, centro + Vector3(0.0, 0.91, 0.0), Vector3(0.88, 0.14, 0.14))


func crear_pieza_soporte(padre: Node3D, posicion: Vector3, tamano: Vector3) -> void:
	var pieza := MeshInstance3D.new()
	var caja := BoxMesh.new()
	caja.size = tamano
	pieza.mesh = caja
	pieza.position = posicion
	pieza.material_override = material_soporte
	pieza.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	padre.add_child(pieza)


func depurar_soportes_invalidos() -> void:
	var hubo_cambios := false
	for i in range(soportes_planeta.size() - 1, -1, -1):
		if not soporte_es_valido(soportes_planeta[i]):
			soportes_planeta.remove_at(i)
			hubo_cambios = true
	if hubo_cambios:
		reconstruir_soportes_visuales()


func celda_desde_clave(texto: String) -> Vector3i:
	var partes: PackedStringArray = texto.split(":")
	if partes.size() != 3:
		return Vector3i(-1, -1, -1)
	return Vector3i(int(partes[0]), int(partes[1]), int(partes[2]))


func es_cavidad_bajo_techo(x: int, y: int, z: int) -> bool:
	if x < 0 or x >= ANCHO_MUNDO or z < 0 or z >= PROFUNDIDAD_MUNDO:
		return false
	if y < 1 or y >= ALTURA_MUNDO - 1:
		return false
	if obtener_bloque(x, y, z) != AIRE or obtener_bloque(x, y + 1, z) == AIRE:
		return false
	if int(alturas_superficie[x][z]) - y < 4:
		return false
	return true


func contar_tramo_bajo_techo(x: int, y: int, z: int, dx: int, dz: int) -> int:
	if not es_cavidad_bajo_techo(x, y, z):
		return 0
	var total := 1
	for direccion in [-1, 1]:
		for distancia in range(1, 6):
			var nx: int = x + dx * distancia * direccion
			var nz: int = z + dz * distancia * direccion
			if not es_cavidad_bajo_techo(nx, y, nz):
				break
			total += 1
	return total


func hay_soporte_cerca(celda: Vector3i) -> bool:
	for soporte in soportes_planeta:
		if abs(soporte.x - celda.x) <= 2 and abs(soporte.z - celda.z) <= 2 and abs(soporte.y - celda.y) <= 1:
			return true
	return false


func actualizar_estado_estabilidad(referencia: Vector3i, imprimir_log: bool = true) -> void:
	if etiqueta_estabilidad == null or alturas_superficie.is_empty():
		return
	var celdas_riesgo := 0
	var tramo_maximo := 0
	var contador_soportes := 0
	var inicio_y: int = maxi(1, referencia.y - 5)
	var fin_y: int = mini(ALTURA_MUNDO - 1, referencia.y + 6)
	for y in range(inicio_y, fin_y):
		for z in range(maxi(0, referencia.z - 5), mini(PROFUNDIDAD_MUNDO, referencia.z + 6)):
			for x in range(maxi(0, referencia.x - 5), mini(ANCHO_MUNDO, referencia.x + 6)):
				if not es_cavidad_bajo_techo(x, y, z):
					continue
				var tramo_x: int = contar_tramo_bajo_techo(x, y, z, 1, 0)
				var tramo_z: int = contar_tramo_bajo_techo(x, y, z, 0, 1)
				var tramo: int = maxi(tramo_x, tramo_z)
				tramo_maximo = maxi(tramo_maximo, tramo)
				var celda := Vector3i(x, y, z)
				if tramo >= 4 and not hay_soporte_cerca(celda):
					celdas_riesgo += 1
	for soporte in soportes_planeta:
		if abs(soporte.x - referencia.x) <= 5 and abs(soporte.z - referencia.z) <= 5 and abs(soporte.y - referencia.y) <= 5:
			contador_soportes += 1
	if celdas_riesgo == 0:
		etiqueta_estabilidad.text = "ESTABILIDAD (estimación): sin tramos largos sin apoyo detectados cerca. Soportes próximos: " + str(contador_soportes)
	elif celdas_riesgo <= 5:
		etiqueta_estabilidad.text = "PRECAUCIÓN: " + str(celdas_riesgo) + " celdas de techo en tramo largo sin soporte. Considera apuntar bajo el techo y pulsar R."
	else:
		etiqueta_estabilidad.text = "RIESGO ELEVADO: " + str(celdas_riesgo) + " celdas de techo en tramo largo sin soporte. Coloca marcos con R."
	if imprimir_log:
		print("ESTABILIDAD ESTIMADA: ", celdas_riesgo, " celdas de techo en tramo largo sin soporte | tramo máximo: ", tramo_maximo, " | soportes próximos: ", contador_soportes)


func examinar_bloque_apuntado() -> void:
	if m_ecos != null and is_instance_valid(m_ecos):
		if bool(m_ecos.call("examinar_eco_apuntado")):
			return
	var resultado: Dictionary = obtener_objetivo()
	if resultado.is_empty():
		etiqueta_estado.text = "No hay ningun bloque al alcance para examinar."
		return
	var celda: Vector3i = convertir_posicion_a_celda(resultado["position"], resultado["normal"])
	if not dentro_de_limites(celda):
		return
	var tipo: int = obtener_bloque(celda.x, celda.y, celda.z)
	if tipo == AIRE:
		etiqueta_estado.text = "Cavidad excavada: no hay material solido en esa celda."
		return
	var datos: Dictionary = datos_de_bloque(tipo)
	var categoria: String = str(datos.get("categoria", ""))
	if categoria == "recurso":
		var id_material: String = str(datos.get("id_material", "desconocido"))
		var info_cientifica: Dictionary = catalogo_materiales.get("materiales", {}).get(id_material, {})
		etiqueta_estado.text = str(datos.get("nombre", id_material)) + " | " + str(info_cientifica.get("nombre_cientifico", id_material)) + " | formula: " + str(info_cientifica.get("formula", "desconocida"))
		print("VETA EXAMINADA: ", etiqueta_estado.text)
		emitir_evento("mineral_examinado", {"id_material": id_material})
	else:
		etiqueta_estado.text = str(datos.get("nombre", "Bloque desconocido")) + " | capa: " + nombre_capa(celda) + " | profundidad estimada: " + str(maxi(0, int(alturas_superficie[celda.x][celda.z]) - celda.y)) + " bloques"
		print("GEOLOGIA EXAMINADA: ", etiqueta_estado.text)


func escanear_vetas() -> void:
	var posicion_jugador_xz := Vector2(jugador.global_position.x, jugador.global_position.z)
	var revelados: int = 0
	var nombres: Array[String] = []
	for i in range(depositos.size()):
		var deposito: Dictionary = depositos[i]
		if bool(deposito.get("revelado", false)) or int(deposito.get("restantes", 0)) <= 0:
			continue
		var marca: Vector3 = deposito.get("posicion_superficie", Vector3.ZERO)
		if posicion_jugador_xz.distance_to(Vector2(marca.x, marca.z)) <= radio_escaner:
			crear_marcador_deposito(i)
			emitir_evento("veta_revelada", {"id_material": str(deposito.get("id_material", ""))})
			revelados += 1
			nombres.append(str(deposito.get("nombre_local", "Veta desconocida")))
	if revelados == 0:
		etiqueta_estado.text = "El detector no encontro vetas nuevas cerca. Explora otra zona o excava."
	else:
		etiqueta_estado.text = "Detector: " + str(revelados) + " vetas aproximadas reveladas: " + ", ".join(nombres.slice(0, mini(nombres.size(), 3)))
		if nombres.size() > 3:
			etiqueta_estado.text += " y otras " + str(nombres.size() - 3)
		etiqueta_estado.text += ". Los marcadores indican posiciones aproximadas."
	print("ESCANEO GEOLOGICO: ", revelados, " nuevas vetas aproximadas reveladas (radio ", snappedf(radio_escaner, 0.1), ").")
	if m_ecos != null and is_instance_valid(m_ecos):
		var ecos_detectados: int = int(m_ecos.call("escanear_ecos", radio_escaner))
		if ecos_detectados > 0:
			etiqueta_estado.text += " | Latidos de Ecos detectados: " + str(ecos_detectados)
	if revelados > 0:
		guardar_estado_planeta_en_memoria()
		guardar_partida_persistente()


func actualizar_etiqueta_inventario() -> void:
	var fragmentos: Array[String] = []
	for id_material in inventario.keys():
		var nombre_material: String = str(id_material)
		if m_industria != null and is_instance_valid(m_industria) and m_industria.has_method("nombre_item"):
			nombre_material = str(m_industria.call("nombre_item", str(id_material)))
		fragmentos.append(nombre_material + ": " + str(inventario[id_material]))
	if fragmentos.is_empty():
		etiqueta_inventario.text = "Inventario de prueba: sin recursos extraidos | Bloques retirados: " + str(bloques_extraidos)
	else:
		etiqueta_inventario.text = "Inventario de prueba: " + ", ".join(fragmentos) + " | Bloques retirados: " + str(bloques_extraidos)
	actualizar_etiqueta_construccion()


func actualizar_camara() -> void:
	if not is_instance_valid(camara) or not is_instance_valid(jugador):
		return
	var objetivo: Vector3 = jugador.global_position + Vector3(0.0, 1.42, 0.0)
	malla_jugador.visible = modo_camara != 0
	match modo_camara:
		0:
			camara.global_position = objetivo
			camara.rotation = Vector3(pitch, yaw, 0.0)
		1:
			var offset_tercera := Basis(Vector3.UP, yaw) * Vector3(0.0, 2.2, 4.8)
			camara.global_position = objetivo + offset_tercera
			camara.look_at(objetivo, Vector3.UP)
		2:
			var offset_diagonal := Basis(Vector3.UP, yaw) * Vector3(9.0, 8.0, 9.0)
			camara.global_position = objetivo + offset_diagonal
			camara.look_at(objetivo, Vector3.UP)
		3:
			camara.global_position = objetivo + Vector3(0.0, 22.0, 0.05)
			camara.look_at(objetivo, Vector3(0.0, 0.0, -1.0))


func _exit_tree() -> void:
	if not perfil_actual.is_empty() and not voxeles.is_empty():
		guardar_estado_planeta_en_memoria()
		guardar_partida_persistente()
		guardar_progreso()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


# ---------------------------------------------------------------------------
# Sistema de modulos (Entradas 011-021)
# ---------------------------------------------------------------------------

func iniciar_modulos() -> void:
	modulos.clear()
	# El orden importa poco: los modulos se hablan a traves de este script (host).
	m_interfaz = cargar_modulo("interfaz_hud")
	m_audio = cargar_modulo("audio_notas")
	m_industria = cargar_modulo("industria")
	m_cuaderno = cargar_modulo("cuaderno")
	m_ciclo = cargar_modulo("ciclo_supervivencia")
	m_ecos = cargar_modulo("ecos_3d")
	m_fantasma = cargar_modulo("fantasma_construccion")
	m_recoleccion = cargar_modulo("recoleccion")
	m_refugios = cargar_modulo("refugios")
	m_derrumbes = cargar_modulo("derrumbes")


func cargar_modulo(nombre_modulo: String) -> Variant:
	if not bool(MODULOS_ACTIVOS.get(nombre_modulo, false)):
		print("MODULO DESACTIVADO: ", nombre_modulo)
		return null
	var ruta: String = RUTA_MODULOS + nombre_modulo + ".gd"
	if not ResourceLoader.exists(ruta):
		push_warning("Modulo no encontrado: " + ruta)
		return null
	var recurso: Variant = load(ruta)
	if recurso == null or not (recurso is GDScript):
		push_warning("El modulo no se pudo compilar: " + ruta + " (revisa el primer error rojo de la consola)")
		return null
	var guion: GDScript = recurso
	if not guion.can_instantiate():
		push_warning("El modulo tiene errores y no se puede instanciar: " + ruta)
		return null
	var instancia: Variant = guion.new()
	if instancia == null:
		return null
	add_child(instancia)
	modulos.append(instancia)
	if instancia.has_method("iniciar"):
		instancia.call("iniciar", self)
	print("MODULO CARGADO: ", nombre_modulo)
	return instancia


func llamar_modulo(modulo: Variant, metodo: String, argumentos: Array) -> Variant:
	if modulo == null or not is_instance_valid(modulo):
		return null
	if not modulo.has_method(metodo):
		return null
	return modulo.callv(metodo, argumentos)


func emitir_evento(nombre_evento: String, datos: Dictionary) -> void:
	for modulo in modulos:
		if is_instance_valid(modulo) and modulo.has_method("on_evento"):
			modulo.call("on_evento", nombre_evento, datos)
	if nombre_evento in ["tecnologia_desbloqueada", "eco_domesticado", "eco_perdido", "planeta_generado", "progreso_restaurado"]:
		recalcular_bonos()
	if nombre_evento in ["tecnologia_desbloqueada", "eco_domesticado", "eco_descubierto", "estatica_disuelta", "fabricado", "recurso_extraido", "veta_revelada", "mineral_examinado", "pieza_colocada", "pieza_desmontada", "eco_nacido", "material_natural_recolectado", "bloque_colapsado"]:
		marcar_progreso_sucio()


func procesar_tecla_modulos(evento: InputEvent) -> bool:
	# El cuaderno tiene prioridad (cuando esta abierto consume todo); luego los Ecos (canto).
	for modulo in [m_cuaderno, m_ciclo, m_ecos, m_recoleccion]:
		if modulo != null and is_instance_valid(modulo) and modulo.has_method("procesar_tecla"):
			if bool(modulo.call("procesar_tecla", evento)):
				return true
	return false


func entrada_bloqueada() -> bool:
	return cuaderno_abierto()


func cuaderno_abierto() -> bool:
	if m_cuaderno == null or not is_instance_valid(m_cuaderno):
		return false
	return bool(m_cuaderno.get("abierto"))


func multiplicador_velocidad() -> float:
	if m_ciclo == null or not is_instance_valid(m_ciclo):
		return 1.0
	return float(m_ciclo.call("mult_velocidad"))


func bonus(nombre_bonus: String) -> float:
	var total: float = 0.0
	if m_industria != null and is_instance_valid(m_industria):
		total += float(m_industria.call("efecto", nombre_bonus))
	if m_ecos != null and is_instance_valid(m_ecos):
		total += float(m_ecos.call("bonus", nombre_bonus))
	return total


func recalcular_bonos() -> void:
	radio_escaner = RADIO_ESCANER * (1.0 + bonus("radio_escaner"))
	factor_devolucion = clampf(REEMBOLSO_BASE + bonus("devolucion"), 0.0, 1.0)
	prob_extra_recurso = clampf(bonus("extra_recurso"), 0.0, 0.9)
	if m_ciclo != null and is_instance_valid(m_ciclo):
		m_ciclo.call("recalcular")


func aviso(texto: String, duracion: float = 3.5) -> void:
	# Wrapper de compatibilidad: los modulos siguen llamando host.aviso(...).
	if m_interfaz != null and is_instance_valid(m_interfaz) and m_interfaz.has_method("mostrar_aviso"):
		m_interfaz.call("mostrar_aviso", texto, duracion)
		return
	# Degradacion segura si el modulo de interfaz no pudo cargarse.
	print("AVISO SIN HUD: ", texto)
	push_warning("Interfaz HUD no disponible; el aviso solo se escribio en consola.")


func nuevo_panel_hud(ancla: String) -> Label:
	# Wrapper de compatibilidad: industria y Ecos conservan su API actual.
	if m_interfaz != null and is_instance_valid(m_interfaz) and m_interfaz.has_method("crear_panel_hud"):
		var resultado: Variant = m_interfaz.call("crear_panel_hud", ancla)
		if resultado is Label:
			return resultado as Label
	push_warning("Interfaz HUD no disponible; se omitio visualmente el panel secundario: " + ancla)
	return Label.new()


func altura_superficie_en(x: float, z: float) -> float:
	# Altura de la cara superior del terreno en la columna (x, z); 0 si esta fuera.
	if voxeles.is_empty():
		return 0.0
	var cx: int = floori(x + float(ANCHO_MUNDO) / 2.0)
	var cz: int = floori(z + float(PROFUNDIDAD_MUNDO) / 2.0)
	if cx < 0 or cx >= ANCHO_MUNDO or cz < 0 or cz >= PROFUNDIDAD_MUNDO:
		return 0.0
	for y in range(ALTURA_MUNDO - 1, -1, -1):
		if int(voxeles[y][cz][cx]) != AIRE:
			return float(y) + 1.0
	return 0.0


func marcar_progreso_sucio() -> void:
	progreso_sucio = true


func _process(delta: float) -> void:
	if aviso_restante > 0.0:
		aviso_restante -= delta
		if aviso_restante <= 0.0 and etiqueta_aviso != null:
			etiqueta_aviso.visible = false
	temporizador_progreso += delta
	if temporizador_progreso >= 10.0:
		temporizador_progreso = 0.0
		if progreso_sucio:
			guardar_progreso()
	if depuracion_visible and etiqueta_depuracion != null:
		etiqueta_depuracion.text = texto_depuracion()


func texto_depuracion() -> String:
	var texto: String = "FPS: " + str(Engine.get_frames_per_second()) + " | planeta: " + str(perfil_actual.get("nombre", "?")) + " | pos: " + str(snapped(jugador.global_position, Vector3(0.1, 0.1, 0.1)))
	texto += "\nbonos -> escaner x" + str(snappedf(radio_escaner / RADIO_ESCANER, 0.01)) + " | devolucion " + str(snappedf(factor_devolucion, 0.01)) + " | extra recurso " + str(snappedf(prob_extra_recurso, 0.01))
	texto += "\nmodulos: " + str(modulos.size()) + "/" + str(MODULOS_ACTIVOS.size())
	for modulo in modulos:
		if is_instance_valid(modulo) and modulo.has_method("texto_depuracion"):
			texto += "\n" + str(modulo.call("texto_depuracion"))
	return texto


func depurar_dar_recursos() -> void:
	var recursos_planeta: Array = perfil_actual.get("recursos", [])
	for recurso_var in recursos_planeta:
		if recurso_var is Dictionary:
			var id_material: String = str((recurso_var as Dictionary).get("id", ""))
			if id_material != "":
				inventario[id_material] = int(inventario.get(id_material, 0)) + 20
	for id_extra in ["hematita", "azufre", "cuarzo"]:
		inventario[id_extra] = int(inventario.get(id_extra, 0)) + 10
	actualizar_etiqueta_inventario()
	guardar_estado_planeta_en_memoria()
	guardar_partida_persistente()
	aviso("DEPURACION: +20 de cada recurso del planeta (+10 hematita/azufre/cuarzo).")


func alternar_ayuda() -> void:
	if panel_ayuda != null:
		panel_ayuda.visible = not panel_ayuda.visible


func texto_de_ayuda() -> String:
	return "AYUDA — Ecos del Cosmos (Entrada 021)\n\n" 		+ "MOVIMIENTO: WASD, raton, Espacio saltar, Shift correr, V camara, Esc liberar raton, P siguiente planeta.\n" 		+ "MINERIA: clic izquierdo extrae un bloque; E examina; F escanea vetas y Ecos. Los materiales basicos tambien salen del terreno.\n" 		+ "SUELO Y SEGURIDAD: R coloca soporte solo en huecos con suelo cohesivo. Arena, grava, ceniza, nieve y lodo pueden fluir; sus soportes no sirven.\n" 		+ "CONSTRUCCION (B): 1 cimiento, 2 columna, 3 viga, 4 pared, 5 techo, 6 cobertizo, 7 cabana, 8 casa de piedra/adobe, 9 habitat sellado. Q gira; clic izq coloca; clic der desmonta.\n" 		+ "RECOLECCION: apunta a un recurso natural y pulsa G. Ramas y fibra sirven para el primer cobertizo. Fabrica un hacha de piedra con T para obtener troncos.\n" 		+ "REFUGIOS: nivel 1 ramas/fibra; nivel 2 troncos y hacha; nivel 3 piedra, arcilla y mamposteria; nivel 4 hierro, vidrio, cobre y habitat sellado. Solo nivel 4 sella oxigeno.\n" 		+ "DERRUMBES: tras abrir tuneles, escucha crujidos y atiende los avisos. La roca puede ceder si la luz sin apoyo es demasiado larga; solo los suelos marcados como sueltos fluyen y no se sostienen con marcos.\n" 		+ "ECOS (C): activa el canto; teclas 1-7 = notas. Acercate a un Eco, escucha su patron y repitelo para vincularlo. H cria con dos Ecos vinculados.\n" 		+ "INDUSTRIA: K abre cuaderno (Izq/Der paginas, Arriba/Abajo elegir, Enter accion); T abre fabricacion. Los RP se ganan descubriendo minerales, Ecos, materiales y piezas.\n" 		+ "SUPERVIVENCIA: oxigeno, energia y salud. Los refugios mejoran descanso y proteccion segun nivel. Z duerme de noche; F3 activa/desactiva supervivencia durante pruebas.\n" 		+ "AUDIO: M silencia todo; N alterna Estatica apagada/reducida/normal. Cada planeta tiene un timbre ambiental propio. F1 cierra esta ayuda.\n" 		+ "DEPURACION: F9 +recursos; F10 +10 RP; F11 aparece un Eco; F12 panel de depuracion."

func guardar_progreso() -> void:
	if not progreso_disponible:
		return
	var datos_modulos: Dictionary = {}
	for modulo in modulos:
		if is_instance_valid(modulo) and modulo.has_method("serializar"):
			datos_modulos[str(modulo.get("id_modulo"))] = modulo.call("serializar")
	var datos: Dictionary = {
		"version": VERSION_PROGRESO,
		"entrada": 19,
		"indice_planeta": indice_planeta,
		"modulos": datos_modulos
	}
	var archivo := FileAccess.open(RUTA_PROGRESO, FileAccess.WRITE)
	if archivo == null:
		push_warning("No se pudo escribir el progreso de modulos.")
		return
	archivo.store_string(JSON.stringify(datos))
	archivo.close()
	progreso_sucio = false


func cargar_progreso() -> void:
	var ruta_carga: String = RUTA_PROGRESO
	var migrando: bool = false
	if not FileAccess.file_exists(ruta_carga):
		for ruta_anterior in RUTAS_PROGRESO_ANTERIORES:
			if FileAccess.file_exists(ruta_anterior):
				ruta_carga = ruta_anterior
				migrando = true
				print("MIGRACION DE PROGRESO: se leera ", ruta_anterior, " y se guardara una copia independiente de Entrada 021.")
				break
	if not FileAccess.file_exists(ruta_carga):
		print("PROGRESO: no existe archivo previo; se inicia desde cero.")
		return
	var archivo := FileAccess.open(ruta_carga, FileAccess.READ)
	if archivo == null:
		progreso_disponible = false
		push_warning("No se pudo leer el progreso; el autoguardado queda desactivado para proteger el archivo existente.")
		return
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if not (contenido is Dictionary):
		progreso_disponible = false
		push_warning("El archivo de progreso no es un objeto JSON valido; no se sobrescribira.")
		return
	var datos: Dictionary = contenido
	if int(datos.get("version", 0)) != VERSION_PROGRESO:
		progreso_disponible = false
		push_warning("Version de progreso distinta; el archivo se conserva sin sobrescribir.")
		return
	indice_planeta = int(datos.get("indice_planeta", 0))
	var datos_modulos: Variant = datos.get("modulos", {})
	if datos_modulos is Dictionary:
		for modulo in modulos:
			if is_instance_valid(modulo) and modulo.has_method("restaurar"):
				var clave_modulo: String = str(modulo.get("id_modulo"))
				var datos_de_modulo: Variant = (datos_modulos as Dictionary).get(clave_modulo, {})
				if datos_de_modulo is Dictionary:
					modulo.call("restaurar", datos_de_modulo)
	print("PROGRESO CARGADO: planeta ", indice_planeta, " | modulos restaurados")
	emitir_evento("progreso_restaurado", {})
	if migrando:
		guardar_progreso()

