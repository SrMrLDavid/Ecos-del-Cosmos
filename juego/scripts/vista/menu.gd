extends Control
## Menú: el universo es siempre el mismo; cada partida nueva trae un mundo distinto.

func _ready() -> void:
	var fondo := ColorRect.new(); fondo.color = Color(0.01, 0.015, 0.03); fondo.set_anchors_preset(Control.PRESET_FULL_RECT); add_child(fondo)
	var rng := RandomNumberGenerator.new(); rng.seed = 7
	for i in 140:
		var p := ColorRect.new(); p.color = Color(0.7, 0.85, 1.0, rng.randf_range(0.2, 0.9)); p.size = Vector2(2, 2)
		p.position = Vector2(rng.randf() * 1280.0, rng.randf() * 720.0); add_child(p)
	var v := VBoxContainer.new(); v.set_anchors_preset(Control.PRESET_CENTER); v.offset_left = -240; v.offset_right = 240; v.offset_top = -190; v.offset_bottom = 190
	v.add_theme_constant_override("separation", 18); add_child(v)
	var t := Label.new(); t.text = "ECOS DEL COSMOS"; t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; t.add_theme_font_size_override("font_size", 46)
	t.add_theme_color_override("font_color", Color(0.75, 0.92, 1.0)); v.add_child(t)
	var s := Label.new(); s.text = "Un universo. Un mundo distinto cada vez."; s.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; s.add_theme_font_size_override("font_size", 18)
	s.modulate = Color(1, 1, 1, 0.7); v.add_child(s)
	if Partida.hay_guardada():
		var bc := _boton("Continuar"); bc.pressed.connect(_continuar); v.add_child(bc)
	var bn := _boton("Nueva partida"); bn.pressed.connect(_nueva); v.add_child(bn)

func _boton(txt: String) -> Button:
	var b := Button.new(); b.text = txt; b.custom_minimum_size = Vector2(0, 66); b.add_theme_font_size_override("font_size", 26); return b

func _nueva() -> void:
	Partida.nueva()
	get_tree().change_scene_to_file("res://escenas/inicio.tscn")

func _continuar() -> void:
	if not Partida.cargar(): _nueva(); return
	if Partida.etapa == "origen_completo": get_tree().change_scene_to_file("res://escenas/juego.tscn")
	else: get_tree().change_scene_to_file("res://escenas/origen.tscn")
