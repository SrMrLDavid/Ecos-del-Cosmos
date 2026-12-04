
extends Control

var planeta_actual: Node2D = null

var fondo: ColorRect
var titulo: Label
var descripcion: Label
var boton_cerrar: Button


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	offset_left = 0
	offset_top = 0
	offset_right = 0
	offset_bottom = 0

	crear_interfaz()
	hide()


func crear_interfaz() -> void:
	fondo = ColorRect.new()
	fondo.color = Color(0.01, 0.02, 0.06, 0.75)
	fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fondo.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(fondo)

	var panel := Panel.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-240, -200)
	panel.size = Vector2(480, 400)
	fondo.add_child(panel)

	var margen := MarginContainer.new()
	margen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margen.add_theme_constant_override("margin_left", 24)
	margen.add_theme_constant_override("margin_right", 24)
	margen.add_theme_constant_override("margin_top", 24)
	margen.add_theme_constant_override("margin_bottom", 24)
	panel.add_child(margen)

	var contenido := VBoxContainer.new()
	contenido.add_theme_constant_override("separation", 18)
	margen.add_child(contenido)

	titulo = Label.new()
	titulo.text = "PLANETA DESCONOCIDO"
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 24)
	contenido.add_child(titulo)

	descripcion = Label.new()
	descripcion.text = "Señal del planeta detectada."
	descripcion.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	descripcion.size_flags_vertical = Control.SIZE_EXPAND_FILL
	contenido.add_child(descripcion)

	var boton_explorar := Button.new()
	boton_explorar.text = "Explorar planeta"
	boton_explorar.custom_minimum_size = Vector2(0, 42)
	boton_explorar.pressed.connect(explorar_planeta)
	contenido.add_child(boton_explorar)

	var boton_mision := Button.new()
	boton_mision.text = "Expedición: Protocolo de Umbral"
	boton_mision.custom_minimum_size = Vector2(0, 40)
	boton_mision.tooltip_text = "Abre una misión ficticia de inspección y control de acceso a un hábitat."
	boton_mision.pressed.connect(abrir_mision_acceso)
	contenido.add_child(boton_mision)

	boton_cerrar = Button.new()
	boton_cerrar.text = "Cerrar"
	boton_cerrar.custom_minimum_size = Vector2(0, 38)
	boton_cerrar.pressed.connect(cerrar_panel)
	contenido.add_child(boton_cerrar)


func mostrar_planeta(planeta: Node2D) -> void:
	if planeta == null:
		return

	planeta_actual = planeta
	titulo.text = str(planeta.get("nombre_planeta"))
	descripcion.text = "Has establecido contacto con este mundo.\n\nAterriza para explorar su superficie o abre una expedición narrativa opcional. El simulacro de acceso no altera el planeta."
	show()


func explorar_planeta() -> void:
	if not is_instance_valid(planeta_actual):
		return

	var principal := planeta_actual.get_parent()

	if principal != null and principal.has_method("entrar_superficie"):
		principal.call("entrar_superficie", planeta_actual)
	else:
		print("ERROR: No se encontró la función de aterrizaje.")


func cerrar_panel() -> void:
	planeta_actual = null
	hide()
	var principal := get_tree().current_scene
	if is_instance_valid(principal) and principal.has_method("cerrar_panel_planeta"):
		principal.call("cerrar_panel_planeta")


func abrir_mision_acceso() -> void:
	if not is_instance_valid(planeta_actual):
		return
	var principal := planeta_actual.get_parent()
	if is_instance_valid(principal) and principal.has_method("abrir_mision_acceso"):
		principal.call("abrir_mision_acceso", planeta_actual)
	else:
		print("EXPEDICIÓN: no se encontró el coordinador de la escena principal.")
