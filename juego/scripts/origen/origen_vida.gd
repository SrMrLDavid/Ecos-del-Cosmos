extends Node2D
## Fase de origen de la vida (2D ligera, dibujada por código). Entorno según el planeta de la partida.
## Objetivo: la protocélula reúne lípidos, aminoácidos y nucleótidos, se divide y siente tres pulsos del Eco.

var sim: SimOrigen
var entorno: Dictionary
var planeta: Dictionary
var camara: Camera2D
var captura := false
var hecho_cap := {}
var t := 0.0
# colores por entorno
const FONDO := {
	"fumarola_hidrotermal": [Color(0.01, 0.03, 0.08), Color(0.03, 0.09, 0.16)],
	"poza_de_marea": [Color(0.08, 0.16, 0.14), Color(0.16, 0.24, 0.18)],
	"poza_termal": [Color(0.12, 0.1, 0.07), Color(0.2, 0.16, 0.1)],
	"oceano_bajo_hielo": [Color(0.01, 0.04, 0.1), Color(0.05, 0.12, 0.2)],
	"gotas_atmosfericas": [Color(0.16, 0.1, 0.05), Color(0.28, 0.17, 0.08)],
}
const COL_MOL := [Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)]
# interfaz
var l_obj: Label
var l_med: Label
var l_lugar: Label
var l_estado: Label
var b_dividir: Button
var panel_fin: PanelContainer
var barra: ProgressBar
var circulo_joy: Panel
var id_joy := -1
var origen_joy := Vector2.ZERO
var mov_tactil := Vector2.ZERO
var snd_amb: AudioStreamPlayer
var snd_pulso: AudioStreamPlayer
var snd_burb: AudioStreamPlayer
var particulas: Array = []   # burbujas / polvo decorativo
var temblor := Vector2.ZERO
var guardado_fin := false

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	Partida.asegurar()
	var m := Partida.mundo()
	planeta = m["planeta"]; entorno = m["entorno"]
	sim = SimOrigen.new(entorno["tipo"], Partida.semilla)
	camara = Camera2D.new(); add_child(camara); camara.make_current()
	camara.position = sim.pos; camara.zoom = Vector2(1.45, 1.45)
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 5
	for i in 90:
		particulas.append({"pos": Vector2(rng.randf() * SimOrigen.ANCHO, rng.randf() * SimOrigen.ALTO), "v": rng.randf_range(6.0, 26.0), "r": rng.randf_range(1.5, 5.0), "f": rng.randf() * TAU})
	_crear_ui()
	snd_amb = AudioStreamPlayer.new(); var a = load("res://audio/ambiente_origen.ogg"); if a: a.loop = true; snd_amb.stream = a
	snd_amb.volume_db = -8.0; add_child(snd_amb); snd_amb.play()
	snd_pulso = AudioStreamPlayer.new(); snd_pulso.stream = load("res://audio/pulso_eco.ogg"); snd_pulso.volume_db = -10.0; add_child(snd_pulso)
	snd_burb = AudioStreamPlayer.new(); snd_burb.stream = load("res://audio/burbuja.ogg"); snd_burb.volume_db = -14.0; add_child(snd_burb)
	_aviso_intro()

func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	l_lugar = _etiqueta(cl, Vector2(18, 10), 20); l_lugar.custom_minimum_size = Vector2(900, 0); l_lugar.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_obj = _etiqueta(cl, Vector2(18, 100), 20)
	l_med = _etiqueta(cl, Vector2(18, 170), 18)
	barra = ProgressBar.new(); barra.position = Vector2(18, 150); barra.custom_minimum_size = Vector2(240, 14); barra.max_value = 100.0; barra.show_percentage = false
	cl.add_child(barra)
	l_estado = Label.new(); l_estado.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	l_estado.offset_left = -520; l_estado.offset_right = 520; l_estado.offset_top = -150; l_estado.offset_bottom = -80
	l_estado.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_estado.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_estado.add_theme_font_size_override("font_size", 24); l_estado.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9)); l_estado.modulate.a = 0.0
	cl.add_child(l_estado)
	b_dividir = Button.new(); b_dividir.text = "Dividir"; b_dividir.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	b_dividir.offset_left = -220; b_dividir.offset_right = -30; b_dividir.offset_top = -180; b_dividir.offset_bottom = -60
	b_dividir.add_theme_font_size_override("font_size", 28); b_dividir.visible = false; b_dividir.focus_mode = Control.FOCUS_NONE
	b_dividir.pressed.connect(_dividir)
	cl.add_child(b_dividir)
	circulo_joy = Panel.new(); circulo_joy.size = Vector2(150, 150); circulo_joy.visible = false; circulo_joy.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := StyleBoxFlat.new(); sb.bg_color = Color(1, 1, 1, 0.10); sb.set_corner_radius_all(75); sb.set_border_width_all(2); sb.border_color = Color(1, 1, 1, 0.4)
	circulo_joy.add_theme_stylebox_override("panel", sb); cl.add_child(circulo_joy)
	# Panel final
	panel_fin = PanelContainer.new(); panel_fin.set_anchors_preset(Control.PRESET_CENTER)
	panel_fin.offset_left = -430; panel_fin.offset_right = 430; panel_fin.offset_top = -190; panel_fin.offset_bottom = 190
	var st := StyleBoxFlat.new(); st.bg_color = Color(0.02, 0.03, 0.07, 0.93); st.set_corner_radius_all(14); st.set_border_width_all(2); st.border_color = Color(0.45, 0.85, 0.9, 0.7)
	st.content_margin_left = 30; st.content_margin_right = 30; st.content_margin_top = 24; st.content_margin_bottom = 24
	panel_fin.add_theme_stylebox_override("panel", st)
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 20); panel_fin.add_child(v)
	var lf := Label.new(); lf.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; lf.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lf.custom_minimum_size = Vector2(780, 0); lf.add_theme_font_size_override("font_size", 24)
	lf.text = "Hay vida.\nDos células donde antes no había ninguna, y algo que vibra a lo lejos y que aún no entienden.\n\nLa evolución empieza aquí (Entrada 005)."
	v.add_child(lf)
	var b1 := Button.new(); b1.text = "Explorar la superficie (demo)"; b1.custom_minimum_size = Vector2(0, 58); b1.add_theme_font_size_override("font_size", 22)
	b1.pressed.connect(func(): get_tree().change_scene_to_file("res://escenas/juego.tscn")); v.add_child(b1)
	var b2 := Button.new(); b2.text = "Volver al menú"; b2.custom_minimum_size = Vector2(0, 58); b2.add_theme_font_size_override("font_size", 22)
	b2.pressed.connect(func(): get_tree().change_scene_to_file("res://escenas/menu.tscn")); v.add_child(b2)
	panel_fin.visible = false; cl.add_child(panel_fin)

func _etiqueta(padre: Node, p: Vector2, tam: int) -> Label:
	var l := Label.new(); l.position = p; l.add_theme_font_size_override("font_size", tam)
	l.add_theme_color_override("font_color", Color(0.88, 0.95, 1.0)); l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	padre.add_child(l); return l

func _aviso(texto: String, seg: float) -> void:
	l_estado.text = texto
	var tw := create_tween(); l_estado.modulate.a = 0.0
	tw.tween_property(l_estado, "modulate:a", 1.0, 0.6); tw.tween_interval(seg); tw.tween_property(l_estado, "modulate:a", 0.0, 0.8)

func _aviso_intro() -> void:
	_aviso("%s.\nRecoge lípidos, aminoácidos y nucleótidos. Evita el peligro. Algo, a lo lejos, late." % entorno["titulo"], 7.0)

# ------------------------------------------------------------------ entrada
func _unhandled_input(ev: InputEvent) -> void:
	var vs := get_viewport().get_visible_rect().size
	if ev is InputEventScreenTouch:
		if ev.pressed:
			if b_dividir.visible and b_dividir.get_global_rect().has_point(ev.position): return
			if id_joy == -1:
				id_joy = ev.index; origen_joy = ev.position; circulo_joy.visible = true; circulo_joy.position = ev.position - Vector2(75, 75)
		elif ev.index == id_joy:
			id_joy = -1; mov_tactil = Vector2.ZERO; circulo_joy.visible = false
	elif ev is InputEventScreenDrag and ev.index == id_joy:
		var d: Vector2 = (ev.position - origen_joy) / 70.0
		mov_tactil = d.limit_length(1.0)
	_unused(vs)

func _unused(_v: Vector2) -> void: pass

func _teclas() -> Vector2:
	var v := Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP): v.y -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN): v.y += 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): v.x += 1
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): v.x -= 1
	return v

func _dividir() -> void:
	if sim.dividir():
		b_dividir.visible = false
		_aviso("La membrana se estrecha… y se parte en dos. Ahora hay dos.", 4.0)

# ------------------------------------------------------------------ bucle
func _process(delta: float) -> void:
	t += delta
	var mov := mov_tactil + _teclas()
	if captura: mov = _auto(delta)
	var fase_antes := sim.fase
	sim.paso(delta, mov)
	if sim.evento_recoger:
		sim.evento_recoger = false; snd_burb.pitch_scale = randf_range(0.9, 1.25); snd_burb.play()
	if sim.pulso_emitido:
		sim.pulso_emitido = false; snd_pulso.volume_db = -14.0; snd_pulso.play()
	if sim.estremecimiento > 0.98:
		snd_pulso.volume_db = -3.0; snd_pulso.play()
		_aviso("Algo vibra…", 2.5)
	temblor = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * 9.0 * sim.estremecimiento * sim.estremecimiento
	camara.position = camara.position.lerp(sim.pos, clampf(delta * 5.0, 0.0, 1.0)) + temblor * 0.3
	if sim.fase == "lista" and fase_antes != "lista":
		b_dividir.visible = true
		_aviso("La química está completa. Ya puedes dividirte.", 5.0)
	if sim.fase == "completo" and not guardado_fin:
		guardado_fin = true
		Partida.etapa = "origen_completo"; Partida.pulsos = sim.pulsos_sentidos; Partida.guardar()
		panel_fin.visible = true
	_hud()
	queue_redraw()
	if captura: _capturar()

func _hud() -> void:
	l_lugar.text = "%s\n%s" % [entorno["titulo"], planeta["nombre"]]
	var n := SimOrigen.NECESARIAS
	match sim.fase:
		"quimica": l_obj.text = "1. Reúne la química de la vida"
		"lista": l_obj.text = "2. Divídete (botón / Espacio)"
		"dividida": l_obj.text = "3. Sobrevive y siente los pulsos (%d/%d)" % [sim.pulsos_sentidos, SimOrigen.PULSOS_META]
		_: l_obj.text = "Hay vida."
	l_med.text = "Lípidos %d/%d   Aminoácidos %d/%d   Nucleótidos %d/%d" % [sim.carga[0], n, sim.carga[1], n, sim.carga[2], n]
	barra.value = sim.membrana

func _auto(_d: float) -> Vector2:
	# Solo capturas: la célula recoge moléculas por sí sola.
	var mejor := Vector2.ZERO; var dm := 1e9
	for mo in sim.moleculas:
		if sim.carga[mo["tipo"]] >= SimOrigen.NECESARIAS: continue
		var d: float = (mo["pos"] - sim.pos).length() + 600.0 * sim.peligro_en(mo["pos"])
		if d < dm: dm = d; mejor = mo["pos"]
	if sim.fase == "lista": _dividir()
	return (mejor - sim.pos).normalized() if sim.fase == "quimica" else Vector2.ZERO

func _unhandled_key_input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.pressed and ev.keycode == KEY_SPACE and sim.fase == "lista": _dividir()

func _capturar() -> void:
	for ts in [4.0, 14.0, 26.0, 60.0]:
		if t >= ts and not hecho_cap.has(ts):
			hecho_cap[ts] = true
			get_viewport().get_texture().get_image().save_png("/tmp/claude-0/ori_%d.png" % int(ts))
	if t >= 60.5: get_tree().quit()

# ------------------------------------------------------------------ dibujo
func _draw() -> void:
	var W := SimOrigen.ANCHO; var H := SimOrigen.ALTO
	var cols: Array = FONDO[sim.tipo]
	# fondo: bandas verticales (degradado barato)
	var bandas := 14
	for i in bandas:
		var u := float(i) / float(bandas - 1)
		draw_rect(Rect2(-400, -400 + (H + 800) * float(i) / bandas, W + 800, (H + 800) / bandas + 2), (cols[0] as Color).lerp(cols[1], u))
	# luces de peligro / energía
	_dibujar_entorno()
	# partículas decorativas
	for p in particulas:
		var y := fposmod(p["pos"].y - t * p["v"], H)
		var x: float = p["pos"].x + sin(t * 0.6 + p["f"]) * 14.0
		draw_circle(Vector2(x, y), p["r"], Color(1, 1, 1, 0.12))
	# pulsos del Eco
	if sim.radio_pulso >= 0.0:
		var a := clampf(1.0 - sim.radio_pulso / 3000.0, 0.0, 1.0) * 0.5
		draw_arc(sim.origen_pulso, sim.radio_pulso, 0, TAU, 120, Color(0.6, 0.9, 1.0, a), 6.0, true)
		draw_arc(sim.origen_pulso, maxf(sim.radio_pulso - 40.0, 1.0), 0, TAU, 120, Color(0.6, 0.9, 1.0, a * 0.4), 3.0, true)
	# moléculas
	for mo in sim.moleculas:
		var p: Vector2 = mo["pos"]; var c: Color = COL_MOL[mo["tipo"]]
		match mo["tipo"]:
			0:
				draw_circle(p, 5.0, c); draw_line(p, p + Vector2(0, 14), c, 3.0, true); draw_line(p + Vector2(4, 0), p + Vector2(4, 14), c, 3.0, true)
			1:
				draw_colored_polygon(PackedVector2Array([p + Vector2(0, -8), p + Vector2(7, 5), p + Vector2(-7, 5)]), c)
			_:
				draw_arc(p, 6.0, 0, TAU, 14, c, 3.0, true); draw_circle(p + Vector2(9, 0), 2.5, c)
	# célula(s)
	var k := float(sim.carga[0] + sim.carga[1] + sim.carga[2]) / float(SimOrigen.NECESARIAS * 3)
	_celula(sim.pos, sim.radio * (1.0 + 0.04 * sin(t * 3.0)), k)
	for hpos in sim.hijas:
		var hp: Vector2 = hpos + Vector2(sin(t * 0.8 + hpos.x) * 6.0, cos(t * 0.7) * 5.0)
		_celula(hp, sim.radio * 0.85, 0.5)
	# viñeta de daño
	if sim.membrana < 100.0:
		pass

func _celula(p: Vector2, r: float, llenado: float) -> void:
	var tembl := Vector2(randf_range(-1, 1), randf_range(-1, 1)) * 3.0 * sim.estremecimiento
	p += tembl
	draw_circle(p, r * 1.5, Color(0.5, 0.9, 0.9, 0.07))
	draw_circle(p, r, Color(0.45, 0.85, 0.9, 0.22))
	draw_arc(p, r, 0, TAU, 40, Color(0.7, 1.0, 0.95, 0.35 + 0.5 * sim.membrana / 100.0), 3.0, true)
	for i in 3:
		var a := t * (0.5 + 0.3 * i) + i * 2.1
		draw_circle(p + Vector2(cos(a), sin(a)) * r * 0.4 * (0.4 + llenado), 2.0 + 3.0 * llenado, COL_MOL[i])

func _dibujar_entorno() -> void:
	var W := SimOrigen.ANCHO; var H := SimOrigen.ALTO
	match sim.tipo:
		"fumarola_hidrotermal", "poza_termal", "oceano_bajo_hielo":
			var rr := 190.0 if sim.tipo != "oceano_bajo_hielo" else 120.0
			for i in 6:
				var u := float(i) / 5.0
				draw_circle(sim.fuente, rr * (1.5 - u * 1.1), Color(1.0, 0.45 + 0.3 * u, 0.1, 0.05 + 0.1 * u))
			draw_colored_polygon(PackedVector2Array([sim.fuente + Vector2(-70, 60), sim.fuente + Vector2(-18, -30), sim.fuente + Vector2(18, -30), sim.fuente + Vector2(70, 60)]), Color(0.08, 0.06, 0.07))
			for i in 18:   # columna de burbujas calientes
				var y := fposmod(-t * (50.0 + i * 3.0) + i * 90.0, 700.0)
				draw_circle(sim.fuente + Vector2(sin(t + i) * (14.0 + y * 0.05), -30.0 - y), 3.0 + (i % 3), Color(1.0, 0.7, 0.35, 0.35 * (1.0 - y / 700.0)))
			if sim.tipo == "oceano_bajo_hielo":
				draw_rect(Rect2(-400, -400, W + 800, 440), Color(0.8, 0.92, 1.0, 0.55))
				draw_rect(Rect2(-400, 40, W + 800, 26), Color(0.7, 0.88, 1.0, 0.25))
		"poza_de_marea":
			var uv := 0.5 + 0.5 * sin(t * 0.35)
			draw_rect(Rect2(-400, -400, W + 800, 400 + 260), Color(1.0, 0.95, 0.5, 0.06 + 0.2 * uv))
			draw_rect(Rect2(-400, -400, W + 800, 400 + 120), Color(1.0, 0.95, 0.5, 0.05 + 0.15 * uv))
		"gotas_atmosfericas":
			for r in sim.rayos:
				var rt: float = r["t"]
				var a := 0.0
				if rt > 0.25 and rt < 0.9: a = 0.7 * (1.0 - (rt - 0.25) / 0.65)
				draw_circle(r["pos"], 150.0, Color(1, 1, 0.8, 0.04 + 0.12 * (1.0 if rt < 0.25 else 0.0)))
				if a > 0.0:
					draw_circle(r["pos"], 150.0, Color(1, 0.95, 0.7, a * 0.35))
					draw_line(r["pos"] + Vector2(0, -900), r["pos"], Color(1, 1, 0.9, a), 5.0, true)
