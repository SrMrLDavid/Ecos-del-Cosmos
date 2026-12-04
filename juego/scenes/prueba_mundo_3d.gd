extends Node3D

# Entrada 006: escena experimental separada de la partida 2D funcional.
# Este personaje es un marcador temporal para probar movimiento/camara 3D,
# no el diseño definitivo de la celula protagonista.

const RUTA_PERFILES := "res://data/perfiles_planetarios.json"
const RUTA_MATERIALES := "res://data/catalogo_materiales.json"
const TAMANO_MUNDO: float = 160.0
const RESOLUCION_TERRENO: int = 80
const PASO_TERRENO: float = TAMANO_MUNDO / float(RESOLUCION_TERRENO)

var perfiles: Array = []
var catalogo_materiales: Dictionary = {}
var indice_planeta: int = 0
var perfil_actual: Dictionary = {}

var ruido_altura: FastNoiseLite
var ruido_montana: FastNoiseLite
var ruido_humedad: FastNoiseLite
var mundo: Node3D
var jugador: CharacterBody3D
var malla_jugador: MeshInstance3D
var camara: Camera3D
var modo_camara: int = 0
var yaw: float = 0.0
var pitch: float = -0.12
var velocidad_caminar: float = 7.0
var velocidad_correr: float = 11.5
var fuerza_salto: float = 5.5
var gravedad_actual: float = 9.8
var depositos: Array[Dictionary] = []
var posicion_inicio_segura: Vector3 = Vector3(0.0, 12.0, 0.0)

var etiqueta_titulo: Label
var etiqueta_controles: Label
var etiqueta_estado: Label
var etiqueta_objetivo: Label
var overlay: ColorRect

const NOMBRES_CAMARA: Array[String] = [
	"Primera persona", "Tercera persona", "Diagonal", "Superior"
]


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	cargar_datos()
	crear_entorno()
	crear_jugador()
	crear_interfaz()
	generar_planeta(indice_planeta)
	actualizar_camara()
	print("ENTRADA 006: PRUEBA 3D INICIADA")
	print("Esta escena es experimental; el juego principal sigue siendo la escena 2D.")


func cargar_datos() -> void:
	var datos_perfiles: Variant = cargar_json(RUTA_PERFILES)
	var datos_materiales: Variant = cargar_json(RUTA_MATERIALES)
	if datos_perfiles is Dictionary:
		var lista: Variant = datos_perfiles.get("planetas", [])
		if lista is Array:
			perfiles = lista
	if datos_materiales is Dictionary:
		var lista_materiales: Variant = datos_materiales.get("materiales", {})
		if lista_materiales is Dictionary:
			catalogo_materiales = lista_materiales
	if perfiles.is_empty():
		perfiles = [{
			"id": "oryos", "nombre": "Oryos", "semilla": 731,
			"gravedad": 9.8, "humedad": 0.1, "temperatura": 0.0,
			"nivel_oceano": -2.0, "relieve": 1.0, "descripcion": "Litoral abisal",
			"recursos": []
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
	var datos_ambiente := Environment.new()
	datos_ambiente.background_mode = Environment.BG_COLOR
	datos_ambiente.background_color = Color("#98b7d0")
	datos_ambiente.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	datos_ambiente.ambient_light_color = Color("#d4e2ed")
	datos_ambiente.ambient_light_energy = 0.8
	ambiente.environment = datos_ambiente
	add_child(ambiente)

	var sol := DirectionalLight3D.new()
	sol.name = "LuzSolar"
	sol.rotation_degrees = Vector3(-52.0, -28.0, 0.0)
	sol.light_energy = 1.15
	sol.shadow_enabled = false
	add_child(sol)


func crear_jugador() -> void:
	jugador = CharacterBody3D.new()
	jugador.name = "ExploradorTemporal"
	# Valores conservadores para que el personaje no quede enganchado
	# en las caras de la malla ni pierda contacto con pendientes suaves.
	jugador.floor_max_angle = deg_to_rad(58.0)
	jugador.floor_snap_length = 0.8
	jugador.floor_constant_speed = true
	jugador.safe_margin = 0.03
	jugador.max_slides = 8
	add_child(jugador)

	var colision := CollisionShape3D.new()
	var capsula := CapsuleShape3D.new()
	capsula.radius = 0.42
	capsula.height = 1.75
	colision.shape = capsula
	colision.position = Vector3(0.0, 0.88, 0.0)
	jugador.add_child(colision)

	malla_jugador = MeshInstance3D.new()
	var malla_capsula := CapsuleMesh.new()
	malla_capsula.radius = 0.38
	malla_capsula.height = 1.75
	malla_jugador.mesh = malla_capsula
	malla_jugador.position = Vector3(0.0, 0.88, 0.0)
	var material_jugador := StandardMaterial3D.new()
	material_jugador.albedo_color = Color("#62dce6")
	material_jugador.roughness = 0.72
	malla_jugador.material_override = material_jugador
	jugador.add_child(malla_jugador)

	camara = Camera3D.new()
	camara.name = "CamaraExploracion3D"
	camara.fov = 76.0
	camara.near = 0.08
	camara.far = 180.0
	add_child(camara)


func crear_interfaz() -> void:
	var capa := CanvasLayer.new()
	capa.name = "InterfazPrueba3D"
	add_child(capa)

	overlay = ColorRect.new()
	overlay.color = Color(0.015, 0.025, 0.045, 0.78)
	overlay.position = Vector2(14.0, 14.0)
	overlay.size = Vector2(620.0, 245.0)
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	capa.add_child(overlay)

	etiqueta_titulo = Label.new()
	etiqueta_titulo.position = Vector2(28.0, 23.0)
	etiqueta_titulo.add_theme_font_size_override("font_size", 17)
	etiqueta_titulo.size = Vector2(580.0, 72.0)
	etiqueta_titulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_titulo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	capa.add_child(etiqueta_titulo)

	etiqueta_controles = Label.new()
	etiqueta_controles.position = Vector2(28.0, 100.0)
	etiqueta_controles.add_theme_font_size_override("font_size", 13)
	etiqueta_controles.size = Vector2(580.0, 58.0)
	etiqueta_controles.mouse_filter = Control.MOUSE_FILTER_IGNORE
	etiqueta_controles.text = "WASD: mover | Mouse: mirar | Espacio: saltar | Shift: correr\nV: cambiar camara | P: cambiar planeta | F: escanear vetas\nE: examinar veta revelada | Esc: liberar/capturar raton"
	capa.add_child(etiqueta_controles)

	etiqueta_estado = Label.new()
	etiqueta_estado.position = Vector2(28.0, 173.0)
	etiqueta_estado.add_theme_font_size_override("font_size", 14)
	etiqueta_estado.size = Vector2(580.0, 52.0)
	etiqueta_estado.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_estado.mouse_filter = Control.MOUSE_FILTER_IGNORE
	etiqueta_estado.text = "Preparando terreno..."
	capa.add_child(etiqueta_estado)

	etiqueta_objetivo = Label.new()
	etiqueta_objetivo.set_anchors_preset(Control.PRESET_CENTER)
	etiqueta_objetivo.position = Vector2(-200.0, 26.0)
	etiqueta_objetivo.size = Vector2(400.0, 36.0)
	etiqueta_objetivo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta_objetivo.add_theme_font_size_override("font_size", 17)
	etiqueta_objetivo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	etiqueta_objetivo.text = "+"
	capa.add_child(etiqueta_objetivo)


func generar_planeta(indice: int) -> void:
	if perfiles.is_empty():
		return
	indice_planeta = posmod(indice, perfiles.size())
	perfil_actual = perfiles[indice_planeta]
	gravedad_actual = float(perfil_actual.get("gravedad", 9.8))
	depositos.clear()

	if is_instance_valid(mundo):
		# Se elimina el mundo anterior inmediatamente para que sus colisiones
		# no se solapen con las del planeta nuevo durante el cambio con P.
		mundo.free()
	mundo = Node3D.new()
	mundo.name = "MundoGenerado_" + str(perfil_actual.get("nombre", "Planeta"))
	add_child(mundo)

	preparar_ruido()
	crear_terreno()
	crear_oceano()
	crear_rio()
	crear_vegetacion_y_rocas()
	crear_depositos_ocultos()

	var rng_inicio := RandomNumberGenerator.new()
	rng_inicio.seed = int(perfil_actual.get("semilla", 731)) + 204
	var inicio_x: float = 0.0
	var inicio_z: float = 0.0
	var nivel_agua: float = float(perfil_actual.get("nivel_oceano", -2.1))
	var encontro_sitio_seguro: bool = false
	var mejor_pendiente: float = INF
	# Buscar una zona relativamente plana y sobre el nivel del agua.
	# La superficie visible es una malla triangulada; empezar más arriba
	# evita que el personaje aparezca intersectando una cara del terreno.
	for intento in range(180):
		var candidato_x: float = rng_inicio.randf_range(-32.0, 32.0)
		var candidato_z: float = rng_inicio.randf_range(-32.0, 32.0)
		var altura_candidata: float = altura_terreno(candidato_x, candidato_z)
		var pendiente_x: float = absf(altura_terreno(candidato_x + PASO_TERRENO, candidato_z) - altura_terreno(candidato_x - PASO_TERRENO, candidato_z))
		var pendiente_z: float = absf(altura_terreno(candidato_x, candidato_z + PASO_TERRENO) - altura_terreno(candidato_x, candidato_z - PASO_TERRENO))
		var pendiente: float = pendiente_x + pendiente_z
		if altura_candidata > nivel_agua + 1.5 and pendiente < mejor_pendiente:
			mejor_pendiente = pendiente
			inicio_x = candidato_x
			inicio_z = candidato_z
			encontro_sitio_seguro = true
			if pendiente < 1.4:
				break
	if not encontro_sitio_seguro:
		inicio_x = 0.0
		inicio_z = 0.0
	# El punto seguro sirve también para recuperar al jugador si cae fuera del mundo.
	posicion_inicio_segura = Vector3(inicio_x, altura_terreno(inicio_x, inicio_z) + 8.0, inicio_z)
	jugador.global_position = posicion_inicio_segura
	jugador.velocity = Vector3.ZERO
	jugador.reset_physics_interpolation()
	yaw = 0.0
	pitch = -0.12
	actualizar_camara()

	var nombre: String = str(perfil_actual.get("nombre", "Planeta desconocido"))
	var semilla: int = int(perfil_actual.get("semilla", 0))
	var descripcion: String = str(perfil_actual.get("descripcion", "Terreno experimental"))
	etiqueta_titulo.text = nombre + " — " + descripcion + "\nSemilla: " + str(semilla) + " | Gravedad de prueba: " + str(gravedad_actual) + " m/s²\nAtmósfera de prueba (proporciones ficticias de diseño): " + formatear_atmosfera()
	etiqueta_estado.text = "Mundo generado. Pulsa F para buscar depositos ocultos."
	print("MUNDO 3D GENERADO: ", nombre, " | semilla: ", semilla, " | gravedad de prueba: ", gravedad_actual)


func formatear_atmosfera() -> String:
	var gases: Array = perfil_actual.get("gases", [])
	var partes := PackedStringArray()
	for i in range(mini(gases.size(), 3)):
		var gas_variante: Variant = gases[i]
		if gas_variante is Dictionary:
			var gas: Dictionary = gas_variante
			partes.append(str(gas.get("formula", "?")) + " " + str(gas.get("proporcion_relativa", 0)) + "%")
	var resultado: String = ", ".join(partes)
	if gases.size() > 3:
		resultado += " + " + str(gases.size() - 3) + " gases"
	return resultado


func preparar_ruido() -> void:
	var semilla: int = int(perfil_actual.get("semilla", 731))
	var relieve: float = float(perfil_actual.get("relieve", 1.0))
	ruido_altura = FastNoiseLite.new()
	ruido_altura.seed = semilla
	ruido_altura.frequency = 0.028
	ruido_altura.fractal_octaves = 4
	ruido_altura.fractal_gain = 0.52

	ruido_montana = FastNoiseLite.new()
	ruido_montana.seed = semilla + 1193
	ruido_montana.frequency = 0.012
	ruido_montana.fractal_octaves = 3
	ruido_montana.fractal_gain = 0.55

	ruido_humedad = FastNoiseLite.new()
	ruido_humedad.seed = semilla + 7727
	ruido_humedad.frequency = 0.021
	ruido_humedad.fractal_octaves = 3
	ruido_humedad.fractal_gain = 0.5

	# Ajuste de relieve por perfil para que las siluetas cambien entre planetas.
	perfil_actual["relieve"] = relieve


func altura_terreno(x: float, z: float) -> float:
	var base: float = ruido_altura.get_noise_2d(x, z) * 5.0
	var montana: float = maxf(ruido_montana.get_noise_2d(x + 451.0, z - 173.0), 0.0)
	var relieve: float = float(perfil_actual.get("relieve", 1.0))
	return base + pow(montana, 1.55) * 24.0 * relieve - 1.0


func humedad_local(x: float, z: float) -> float:
	return ruido_humedad.get_noise_2d(x - 328.0, z + 971.0) + float(perfil_actual.get("humedad", 0.0))


func color_terreno(x: float, z: float, altura: float) -> Color:
	var frio: float = float(perfil_actual.get("temperatura", 0.0))
	var humedad: float = humedad_local(x, z)
	if altura < float(perfil_actual.get("nivel_oceano", -2.1)) - 0.2:
		return Color("#435f74")
	if altura > 17.0 and frio < -0.25:
		return Color("#d5e6eb")
	if altura > 13.0:
		if frio > 0.45:
			return Color("#625b5e")
		return Color("#777d83")
	if frio < -0.52 and altura > 7.0:
		return Color("#9db7c6")
	if frio > 0.45 and altura > 6.0:
		return Color("#76665b")
	if humedad > 0.5:
		return Color("#285e4b")
	if humedad > 0.14:
		return Color("#4e8d58")
	if humedad < -0.5:
		return Color("#c5a26a")
	if humedad < -0.15:
		return Color("#8e825e")
	return Color("#77905c")


func crear_terreno() -> void:
	var herramienta := SurfaceTool.new()
	herramienta.begin(Mesh.PRIMITIVE_TRIANGLES)
	var inicio: float = -TAMANO_MUNDO * 0.5

	for z_index in range(RESOLUCION_TERRENO):
		for x_index in range(RESOLUCION_TERRENO):
			var x0: float = inicio + float(x_index) * PASO_TERRENO
			var x1: float = x0 + PASO_TERRENO
			var z0: float = inicio + float(z_index) * PASO_TERRENO
			var z1: float = z0 + PASO_TERRENO
			var p00 := Vector3(x0, altura_terreno(x0, z0), z0)
			var p10 := Vector3(x1, altura_terreno(x1, z0), z0)
			var p01 := Vector3(x0, altura_terreno(x0, z1), z1)
			var p11 := Vector3(x1, altura_terreno(x1, z1), z1)

			agregar_vertice(herramienta, p00)
			agregar_vertice(herramienta, p01)
			agregar_vertice(herramienta, p10)
			agregar_vertice(herramienta, p10)
			agregar_vertice(herramienta, p01)
			agregar_vertice(herramienta, p11)

	herramienta.generate_normals()
	var malla: ArrayMesh = herramienta.commit()
	var material := StandardMaterial3D.new()
	material.vertex_color_use_as_albedo = true
	material.roughness = 1.0
	# El terreno es una superficie abierta. Dibujar ambas caras evita que
	# parezca transparente cuando la cámara cambia de ángulo.
	material.cull_mode = BaseMaterial3D.CULL_DISABLED

	var terreno := MeshInstance3D.new()
	terreno.name = "TerrenoProcedural"
	terreno.mesh = malla
	terreno.material_override = material
	mundo.add_child(terreno)

	var cuerpo := StaticBody3D.new()
	cuerpo.name = "ColisionTerreno"
	var forma := CollisionShape3D.new()
	var forma_terreno: ConcavePolygonShape3D = malla.create_trimesh_shape()
	# La geometría es una lámina de triángulos, no un volumen cerrado.
	# Activar la colisión por ambas caras ayuda a evitar caídas a través
	# del terreno si el motor encuentra una cara desde su reverso.
	forma_terreno.backface_collision = true
	forma.shape = forma_terreno
	forma.disabled = false
	forma_terreno.margin = 0.03
	cuerpo.add_child(forma)
	mundo.add_child(cuerpo)


func agregar_vertice(herramienta: SurfaceTool, punto: Vector3) -> void:
	herramienta.set_color(color_terreno(punto.x, punto.z, punto.y))
	herramienta.add_vertex(punto)


func crear_oceano() -> void:
	var plano := PlaneMesh.new()
	plano.size = Vector2(TAMANO_MUNDO, TAMANO_MUNDO)
	var agua := MeshInstance3D.new()
	agua.name = "SuperficieDeAgua"
	agua.mesh = plano
	agua.position.y = float(perfil_actual.get("nivel_oceano", -2.1))
	var material_agua := StandardMaterial3D.new()
	material_agua.albedo_color = Color(0.055, 0.27, 0.43, 0.88)
	material_agua.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material_agua.roughness = 0.42
	material_agua.metallic = 0.03
	material_agua.cull_mode = BaseMaterial3D.CULL_DISABLED
	agua.material_override = material_agua
	mundo.add_child(agua)


func crear_rio() -> void:
	# Rio superficial simplificado. Sigue una zona baja aproximada del relieve.
	var puntos: Array[Vector3] = []
	var z_anterior: float = 4.0
	for paso in range(65):
		var x: float = -TAMANO_MUNDO * 0.44 + float(paso) * (TAMANO_MUNDO * 0.88 / 64.0)
		var mejor_z: float = z_anterior
		var mejor_altura: float = INF
		for candidato in range(-4, 5):
			var z: float = clampf(z_anterior + float(candidato) * 2.2, -55.0, 55.0)
			var h: float = altura_terreno(x, z)
			if h < mejor_altura:
				mejor_altura = h
				mejor_z = z
		z_anterior = lerpf(z_anterior, mejor_z, 0.65)
		var nivel: float = maxf(altura_terreno(x, z_anterior) + 0.10, float(perfil_actual.get("nivel_oceano", -2.1)) + 0.08)
		puntos.append(Vector3(x, nivel, z_anterior))

	var herramienta := SurfaceTool.new()
	herramienta.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in range(puntos.size() - 1):
		var a: Vector3 = puntos[i]
		var b: Vector3 = puntos[i + 1]
		var direccion := Vector2(b.x - a.x, b.z - a.z).normalized()
		var lado := Vector3(-direccion.y, 0.0, direccion.x) * 1.6
		var a_izq: Vector3 = a + lado
		var a_der: Vector3 = a - lado
		var b_izq: Vector3 = b + lado
		var b_der: Vector3 = b - lado
		herramienta.set_color(Color("#399bc2"))
		herramienta.add_vertex(a_izq)
		herramienta.add_vertex(b_izq)
		herramienta.add_vertex(a_der)
		herramienta.add_vertex(a_der)
		herramienta.add_vertex(b_izq)
		herramienta.add_vertex(b_der)
	herramienta.generate_normals()
	var rio := MeshInstance3D.new()
	rio.name = "RioProcedural"
	rio.mesh = herramienta.commit()
	var material_rio := StandardMaterial3D.new()
	material_rio.albedo_color = Color("#399bc2")
	material_rio.roughness = 0.25
	material_rio.cull_mode = BaseMaterial3D.CULL_DISABLED
	rio.material_override = material_rio
	mundo.add_child(rio)


func crear_vegetacion_y_rocas() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = int(perfil_actual.get("semilla", 731)) + 5521
	var posiciones_troncos: Array[Transform3D] = []
	var posiciones_copas: Array[Transform3D] = []
	var posiciones_rocas: Array[Transform3D] = []

	for i in range(260):
		var x: float = rng.randf_range(-TAMANO_MUNDO * 0.46, TAMANO_MUNDO * 0.46)
		var z: float = rng.randf_range(-TAMANO_MUNDO * 0.46, TAMANO_MUNDO * 0.46)
		var h: float = altura_terreno(x, z)
		var humedad: float = humedad_local(x, z)
		if h > float(perfil_actual.get("nivel_oceano", -2.1)) + 1.0 and h < 11.0 and humedad > -0.05:
			var escala: float = rng.randf_range(0.75, 1.35)
			posiciones_troncos.append(Transform3D(Basis().scaled(Vector3(escala, escala, escala)), Vector3(x, h + 1.25 * escala, z)))
			posiciones_copas.append(Transform3D(Basis().scaled(Vector3(1.2 * escala, 1.3 * escala, 1.2 * escala)), Vector3(x, h + 3.0 * escala, z)))
		elif h > 6.0 or humedad < -0.4:
			var escala_roca: Vector3 = Vector3(rng.randf_range(0.65, 1.6), rng.randf_range(0.55, 1.3), rng.randf_range(0.65, 1.55))
			var giro: float = rng.randf_range(0.0, TAU)
			posiciones_rocas.append(Transform3D(Basis(Vector3.UP, giro).scaled(escala_roca), Vector3(x, h + 0.35 * escala_roca.y, z)))

	crear_multimesh_cilindro("Troncos", posiciones_troncos, 0.28, 2.6, Color("#584334"))
	var color_copas: Color = Color("#367d53")
	if float(perfil_actual.get("temperatura", 0.0)) < -0.5:
		color_copas = Color("#a5c7d6")
	elif float(perfil_actual.get("temperatura", 0.0)) > 0.45:
		color_copas = Color("#9a5840")
	elif float(perfil_actual.get("humedad", 0.0)) > 0.4:
		color_copas = Color("#285844")
	crear_multimesh_esfera("Copas", posiciones_copas, 1.5, color_copas)
	crear_multimesh_rocas(posiciones_rocas)


func crear_multimesh_cilindro(nombre: String, transformaciones: Array[Transform3D], radio: float, altura: float, color: Color) -> void:
	if transformaciones.is_empty():
		return
	var malla := CylinderMesh.new()
	malla.top_radius = radio * 0.75
	malla.bottom_radius = radio
	malla.height = altura
	malla.radial_segments = 5
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 1.0
	malla.material = material
	var multi := MultiMesh.new()
	multi.transform_format = MultiMesh.TRANSFORM_3D
	multi.mesh = malla
	multi.instance_count = transformaciones.size()
	for i in range(transformaciones.size()):
		multi.set_instance_transform(i, transformaciones[i])
	var instancia := MultiMeshInstance3D.new()
	instancia.name = nombre
	instancia.multimesh = multi
	mundo.add_child(instancia)


func crear_multimesh_esfera(nombre: String, transformaciones: Array[Transform3D], radio: float, color: Color) -> void:
	if transformaciones.is_empty():
		return
	var malla := SphereMesh.new()
	malla.radius = radio
	malla.height = radio * 2.0
	malla.radial_segments = 6
	malla.rings = 4
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 1.0
	malla.material = material
	var multi := MultiMesh.new()
	multi.transform_format = MultiMesh.TRANSFORM_3D
	multi.mesh = malla
	multi.instance_count = transformaciones.size()
	for i in range(transformaciones.size()):
		multi.set_instance_transform(i, transformaciones[i])
	var instancia := MultiMeshInstance3D.new()
	instancia.name = nombre
	instancia.multimesh = multi
	mundo.add_child(instancia)


func crear_multimesh_rocas(transformaciones: Array[Transform3D]) -> void:
	if transformaciones.is_empty():
		return
	var malla := BoxMesh.new()
	malla.size = Vector3(1.4, 0.85, 1.2)
	var material := StandardMaterial3D.new()
	material.albedo_color = Color("#777c7a")
	material.roughness = 1.0
	malla.material = material
	var multi := MultiMesh.new()
	multi.transform_format = MultiMesh.TRANSFORM_3D
	multi.mesh = malla
	multi.instance_count = transformaciones.size()
	for i in range(transformaciones.size()):
		multi.set_instance_transform(i, transformaciones[i])
	var instancia := MultiMeshInstance3D.new()
	instancia.name = "Rocas"
	instancia.multimesh = multi
	mundo.add_child(instancia)


func crear_depositos_ocultos() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = int(perfil_actual.get("semilla", 731)) + 9137
	var recursos: Array = perfil_actual.get("recursos", [])
	if recursos.is_empty():
		return

	for i in range(14):
		var x: float = rng.randf_range(-65.0, 65.0)
		var z: float = rng.randf_range(-65.0, 65.0)
		if Vector2(x, z).length() < 12.0:
			x = clampf(x + 22.0, -65.0, 65.0)
		var h: float = altura_terreno(x, z)
		var recurso: Dictionary = recursos[rng.randi_range(0, recursos.size() - 1)]
		var profundidad: float = float(recurso.get("profundidad", 6))
		depositos.append({
			"x": x,
			"z": z,
			"y": h - profundidad,
			"altura_superficie": h,
			"id_material": str(recurso.get("id", "desconocido")),
			"nombre_local": str(recurso.get("nombre_local", "Veta desconocida")),
			"abundancia": float(recurso.get("abundancia", 0.3)),
			"color": Color(str(recurso.get("color", "#62eaff"))),
			"revelado": false,
			"recogido": false
		})


func revelar_deposito(indice: int) -> void:
	var deposito: Dictionary = depositos[indice]
	var material_id: String = str(deposito.get("id_material", ""))
	var datos_material: Dictionary = catalogo_materiales.get(material_id, {})
	var color: Color = deposito.get("color", Color("#62eaff"))
	var marcador := MeshInstance3D.new()
	marcador.name = "VetaRevelada_" + str(indice)
	var esfera := SphereMesh.new()
	esfera.radius = 0.52
	esfera.height = 1.04
	esfera.radial_segments = 8
	esfera.rings = 4
	marcador.mesh = esfera
	var material_marcador := StandardMaterial3D.new()
	material_marcador.albedo_color = color
	material_marcador.emission_enabled = true
	material_marcador.emission = color
	material_marcador.emission_energy_multiplier = 1.6
	marcador.material_override = material_marcador
	marcador.position = Vector3(float(deposito["x"]), float(deposito["altura_superficie"]) + 0.85, float(deposito["z"]))
	mundo.add_child(marcador)
	deposito["revelado"] = true
	deposito["marcador"] = marcador
	depositos[indice] = deposito
	print("DEPOSITO REVELADO: ", str(deposito["nombre_local"]), " | material: ", str(datos_material.get("nombre_cientifico", material_id)), " | formula: ", str(datos_material.get("formula", "desconocida")))


func escanear_recursos() -> void:
	var revelados: int = 0
	var nombres: Array[String] = []
	var pos_jugador: Vector2 = Vector2(jugador.global_position.x, jugador.global_position.z)
	for i in range(depositos.size()):
		var deposito: Dictionary = depositos[i]
		var pos_deposito := Vector2(float(deposito["x"]), float(deposito["z"]))
		if pos_jugador.distance_to(pos_deposito) <= 38.0 and not bool(deposito.get("revelado", false)):
			revelar_deposito(i)
			revelados += 1
			nombres.append(str(deposito["nombre_local"]))
	if revelados == 0:
		etiqueta_estado.text = "El escaner no encontro vetas nuevas en el radio cercano."
	else:
		etiqueta_estado.text = "Escaner: " + str(revelados) + " vetas nuevas: " + unir_nombres(nombres, 3)
		if nombres.size() > 3:
			etiqueta_estado.text += " y otras " + str(nombres.size() - 3)
		etiqueta_estado.text += ". Acercate a un marcador y pulsa E."
	print("ESCANEO COMPLETADO: ", revelados, " depositos nuevos revelados.")


func unir_nombres(nombres: Array[String], limite: int) -> String:
	var partes := PackedStringArray()
	for i in range(mini(nombres.size(), limite)):
		partes.append(nombres[i])
	return ", ".join(partes)


func examinar_veta_cercana() -> void:
	var pos_jugador: Vector2 = Vector2(jugador.global_position.x, jugador.global_position.z)
	var mejor_indice: int = -1
	var mejor_distancia: float = INF
	for i in range(depositos.size()):
		var deposito: Dictionary = depositos[i]
		if not bool(deposito.get("revelado", false)):
			continue
		var pos_deposito := Vector2(float(deposito["x"]), float(deposito["z"]))
		var distancia: float = pos_jugador.distance_to(pos_deposito)
		if distancia < mejor_distancia:
			mejor_distancia = distancia
			mejor_indice = i
	if mejor_indice < 0 or mejor_distancia > 4.5:
		etiqueta_estado.text = "No hay ninguna veta revelada suficientemente cerca. Escanea con F."
		return
	var deposito: Dictionary = depositos[mejor_indice]
	var material_id: String = str(deposito.get("id_material", ""))
	var datos: Dictionary = catalogo_materiales.get(material_id, {})
	etiqueta_estado.text = str(deposito.get("nombre_local", "Veta")) + " | " + str(datos.get("nombre_cientifico", material_id)) + " | " + str(datos.get("formula", "formula desconocida"))
	print("VETA EXAMINADA: ", etiqueta_estado.text)


func _physics_process(delta: float) -> void:
	if not is_instance_valid(jugador):
		return

	var movimiento := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		movimiento.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		movimiento.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		movimiento.y += 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		movimiento.y -= 1.0
	movimiento = movimiento.normalized()

	var direccion_adelante := Vector3(-sin(yaw), 0.0, -cos(yaw))
	var direccion_derecha := Vector3(cos(yaw), 0.0, -sin(yaw))
	var direccion := direccion_derecha * movimiento.x + direccion_adelante * movimiento.y
	if direccion.length() > 0.0:
		direccion = direccion.normalized()

	var velocidad_actual: float = velocidad_correr if Input.is_key_pressed(KEY_SHIFT) else velocidad_caminar
	jugador.velocity.x = direccion.x * velocidad_actual
	jugador.velocity.z = direccion.z * velocidad_actual
	if not jugador.is_on_floor():
		jugador.velocity.y -= gravedad_actual * delta
	elif Input.is_key_pressed(KEY_SPACE):
		jugador.velocity.y = fuerza_salto
	jugador.move_and_slide()
	var posicion_segura: Vector3 = jugador.global_position
	posicion_segura.x = clampf(posicion_segura.x, -78.0, 78.0)
	posicion_segura.z = clampf(posicion_segura.z, -78.0, 78.0)
	jugador.global_position = posicion_segura
	# Recuperación de seguridad: un fallo de colisión no puede dejar al
	# explorador cayendo indefinidamente bajo el mundo.
	if jugador.global_position.y < -25.0:
		jugador.global_position = posicion_inicio_segura
		jugador.velocity = Vector3.ZERO
		jugador.reset_physics_interpolation()
		etiqueta_estado.text = "El explorador fue reubicado en la zona segura del planeta."
		print("RECUPERACION DE SEGURIDAD: jugador reubicado en el punto de inicio.")
	jugador.rotation.y = yaw
	actualizar_camara()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return

	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		yaw -= event.relative.x * 0.0025
		pitch = clampf(pitch - event.relative.y * 0.0025, -1.25, 1.25)
		return

	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_ESCAPE:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED else Input.MOUSE_MODE_CAPTURED
			KEY_V:
				modo_camara = (modo_camara + 1) % NOMBRES_CAMARA.size()
				actualizar_camara()
				etiqueta_estado.text = "Camara: " + NOMBRES_CAMARA[modo_camara]
			KEY_P:
				generar_planeta(indice_planeta + 1)
			KEY_F:
				escanear_recursos()
			KEY_E:
				examinar_veta_cercana()


func actualizar_camara() -> void:
	if not is_instance_valid(camara) or not is_instance_valid(jugador):
		return
	var objetivo: Vector3 = jugador.global_position + Vector3(0.0, 1.45, 0.0)
	malla_jugador.visible = modo_camara != 0
	match modo_camara:
		0:
			camara.global_position = objetivo
			camara.rotation = Vector3(pitch, yaw, 0.0)
		1:
			var offset_tercera := Basis(Vector3.UP, yaw) * Vector3(0.0, 2.6, 5.8)
			camara.global_position = objetivo + offset_tercera
			camara.look_at(objetivo, Vector3.UP)
		2:
			var offset_diagonal := Basis(Vector3.UP, yaw) * Vector3(13.0, 12.0, 13.0)
			camara.global_position = objetivo + offset_diagonal
			camara.look_at(objetivo, Vector3.UP)
		3:
			camara.global_position = objetivo + Vector3(0.0, 30.0, 0.05)
			camara.look_at(objetivo, Vector3(0.0, 0.0, -1.0))

	if is_instance_valid(etiqueta_estado):
		if modo_camara >= 0 and modo_camara < NOMBRES_CAMARA.size():
			etiqueta_controles.text = "WASD: mover | Mouse: mirar | Espacio: saltar | Shift: correr\nV: camara (" + NOMBRES_CAMARA[modo_camara] + ") | P: cambiar planeta | F: escanear\nE: examinar veta revelada | Esc: liberar/capturar raton"



func _exit_tree() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
