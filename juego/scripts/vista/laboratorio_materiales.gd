extends Node3D
## Vista previa de un único conjunto PBR a la vez para limitar la memoria en equipos modestos.

var indice := 0
var calidad := -1
var panel_texto: Label
var panel_estado: Label
var muestra: MeshInstance3D
var luz: DirectionalLight3D
var tiempo := 0.0
var ids: Array = []

func _ready() -> void:
	ids = BibliotecaMaterialesArquitectura.listar_ids()
	calidad = Ajustes.nivel()
	crear_escena()
	crear_interfaz()
	mostrar_material()

func crear_escena() -> void:
	var entorno := Environment.new()
	entorno.background_mode = Environment.BG_COLOR
	entorno.background_color = Color(0.035, 0.045, 0.06)
	entorno.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	entorno.ambient_light_color = Color(0.62, 0.59, 0.52)
	entorno.ambient_light_energy = 0.55
	var we := WorldEnvironment.new()
	we.environment = entorno
	add_child(we)

	luz = DirectionalLight3D.new()
	luz.rotation_degrees = Vector3(-35.0, -28.0, 0.0)
	luz.light_energy = 1.65
	luz.light_color = Color(1.0, 0.91, 0.78)
	add_child(luz)

	var relleno := DirectionalLight3D.new()
	relleno.rotation_degrees = Vector3(20.0, 145.0, 0.0)
	relleno.light_energy = 0.45
	relleno.light_color = Color(0.66, 0.78, 1.0)
	add_child(relleno)

	var suelo := MeshInstance3D.new()
	var plano := PlaneMesh.new()
	plano.size = Vector2(9.0, 9.0)
	suelo.mesh = plano
	suelo.position = Vector3(0.0, -1.48, 0.0)
	var mat_suelo := StandardMaterial3D.new()
	mat_suelo.albedo_color = Color(0.12, 0.13, 0.14)
	mat_suelo.roughness = 1.0
	suelo.material_override = mat_suelo
	add_child(suelo)

	muestra = MeshInstance3D.new()
	muestra.name = "PanelMaterialPBR"
	var caja := BoxMesh.new()
	caja.size = Vector3(3.8, 2.55, 0.22)
	var superficie := SurfaceTool.new()
	superficie.create_from(caja, 0)
	superficie.generate_tangents()
	muestra.mesh = superficie.commit()
	muestra.position = Vector3(0.0, 0.0, 0.0)
	add_child(muestra)

	var camara := Camera3D.new()
	camara.position = Vector3(0.5, 1.05, 6.3)
	camara.fov = 42.0
	camara.look_at_from_position(Vector3(0.5, 1.05, 6.3), Vector3.ZERO, Vector3.UP)
	add_child(camara)
	camara.current = true

func crear_interfaz() -> void:
	var capa := CanvasLayer.new()
	add_child(capa)
	var raiz := Control.new()
	raiz.set_anchors_preset(Control.PRESET_FULL_RECT)
	raiz.mouse_filter = Control.MOUSE_FILTER_IGNORE
	capa.add_child(raiz)

	var panel := TemaHud.panel(0.72)
	panel.position = Vector2(22, 22)
	panel.custom_minimum_size = Vector2(460, 0)
	raiz.add_child(panel)
	panel_texto = TemaHud.etiqueta("", 17)
	panel_texto.custom_minimum_size = Vector2(420, 0)
	panel_texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	panel.add_child(panel_texto)

	panel_estado = TemaHud.etiqueta("", 17, TemaHud.ACENTO)
	panel_estado.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	panel_estado.offset_top = -126
	panel_estado.offset_bottom = -88
	panel_estado.offset_left = -250
	panel_estado.offset_right = 250
	panel_estado.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	raiz.add_child(panel_estado)

	var fila := HBoxContainer.new()
	fila.add_theme_constant_override("separation", 12)
	fila.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	fila.offset_left = -710
	fila.offset_right = -22
	fila.offset_top = -84
	fila.offset_bottom = -22
	raiz.add_child(fila)
	var anterior := TemaHud.boton("Anterior", 18)
	anterior.custom_minimum_size = Vector2(145, 58)
	anterior.pressed.connect(func(): cambiar_material(-1))
	fila.add_child(anterior)
	var siguiente := TemaHud.boton("Siguiente", 18)
	siguiente.custom_minimum_size = Vector2(145, 58)
	siguiente.pressed.connect(func(): cambiar_material(1))
	fila.add_child(siguiente)
	var nivel := TemaHud.boton("Calidad", 18)
	nivel.custom_minimum_size = Vector2(145, 58)
	nivel.pressed.connect(cambiar_calidad)
	fila.add_child(nivel)
	var volver := TemaHud.boton("Volver", 18)
	volver.custom_minimum_size = Vector2(125, 58)
	volver.pressed.connect(func(): get_tree().change_scene_to_file("res://escenas/planeta_lab.tscn"))
	fila.add_child(volver)

func cambiar_material(paso: int) -> void:
	if ids.is_empty():
		return
	indice = posmod(indice + paso, ids.size())
	mostrar_material()

func cambiar_calidad() -> void:
	calidad = (calidad + 1) % 3
	mostrar_material()

func mostrar_material() -> void:
	if ids.is_empty() or muestra == null:
		return
	var id := str(ids[indice])
	# Materiales y texturas son RefCounted: al retirar la referencia,
	# Godot los libera cuando dejan de estar en uso.
	muestra.material_override = null
	var nuevo := BibliotecaMaterialesArquitectura.crear_material(id, calidad)
	if nuevo == null:
		panel_estado.text = "No se pudo cargar el material. Se conserva la vista sin textura."
		return
	muestra.material_override = nuevo
	var d := BibliotecaMaterialesArquitectura.definicion(id)
	var etiquetas_calidad: Array[String] = ["Baja · albedo", "Media · albedo + normal", "Alta · PBR completo"]
	var calidad_txt: String = etiquetas_calidad[calidad]
	panel_texto.text = "%s\n%s\n\nFuente: Poly Haven · CC0\nMapas: Diffuse, OpenGL Normal y ARM\nUso previsto: %s\n\nEl tinte cálido y la normal atenuada son una adaptación visual para acercar el material a la estética artesanal del juego." % [
		str(d.get("nombre", id)), id, str(d.get("uso", "Arquitectura y construcción"))
	]
	panel_estado.text = "Calidad %s · Una sola familia de mapas cargada a la vez" % calidad_txt

func _process(delta: float) -> void:
	tiempo += delta
	if muestra:
		muestra.rotation.y = sin(tiempo * 0.18) * 0.09
		muestra.rotation.x = sin(tiempo * 0.12) * 0.025
