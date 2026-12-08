extends Control
## Pantalla de carga: fondo vivo dibujado por código, mascota (célula amable), barra de progreso real y consejos.
## Sirve para abrir el juego (con "Toca para empezar") y para entrar a una partida (nueva o continuada).

const MIN_ARRANQUE := 2.0
const MIN_PARTIDA := 2.4
const CAMBIO_CONSEJO := 4.2

var destino: String
var tipo: String
var hilo: Thread
var t := 0.0
var progreso := 0.0
var listo := false
var saliendo := false
var rng := RandomNumberGenerator.new()
var burbujas: Array = []
var consejo_actual: Array = []
var t_consejo := 0.0
var l_titulo: Label
var l_cat: Label
var l_texto: Label
var barra: ProgressBar
var l_toca: Label
var l_pct: Label
var panel_consejo: PanelContainer
var musica: AudioStreamPlayer
var captura := false
var lam_a: Control
var lam_b: Control
var orden: Array = [0, 1, 2, 3]
var lam_i := 0
var t_lam := 0.0
const CAMBIO_LAMINA := 5.5
var cap := {}

func _ready() -> void:
	rng.randomize()
	captura = "--captura" in OS.get_cmdline_user_args()
	Ajustes.preparar_buses()
	destino = Cargador.destino; tipo = Cargador.tipo_carga
	Cargador.velo.color.a = 1.0
	for i in 38:
		burbujas.append({"x": rng.randf(), "y": rng.randf(), "r": rng.randf_range(4.0, 22.0), "v": rng.randf_range(0.02, 0.07), "f": rng.randf() * TAU})
	_crear_laminas()
	_crear_ui()
	_nuevo_consejo()
	ResourceLoader.load_threaded_request(destino)
	if tipo == "partida":
		hilo = Thread.new(); hilo.start(func() -> void: Partida.precalentar())
	musica = AudioStreamPlayer.new(); var a = load("res://audio/ambiente_origen.ogg"); if a: a.loop = true; musica.stream = a
	musica.bus = &"Musica"; musica.volume_db = -10.0; add_child(musica); musica.play()
	Cargador.fundir_a(0.0, 0.6)

func _exit_tree() -> void:
	if hilo and hilo.is_started(): hilo.wait_to_finish()

func _crear_ui() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	l_titulo = TemaHud.etiqueta("Cargando", 34, Color(0.92, 0.99, 1.0))
	l_titulo.add_theme_font_override("font", TemaHud.fuente()); l_titulo.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	l_titulo.offset_left = 70; l_titulo.offset_top = -40; l_titulo.offset_right = 600; l_titulo.offset_bottom = 10; add_child(l_titulo)
	l_toca = TemaHud.etiqueta("TOCA LA PANTALLA PARA EMPEZAR", 26, Color.WHITE); l_toca.add_theme_font_override("font", TemaHud.fuente())
	l_toca.set_anchors_preset(Control.PRESET_CENTER_BOTTOM); l_toca.offset_left = -400; l_toca.offset_right = 400; l_toca.offset_top = -190; l_toca.offset_bottom = -140
	l_toca.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_toca.visible = false; add_child(l_toca)
	panel_consejo = TemaHud.panel(0.55); panel_consejo.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	panel_consejo.offset_left = -420; panel_consejo.offset_right = 420; panel_consejo.offset_top = -128; panel_consejo.offset_bottom = -52; add_child(panel_consejo)
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 2); panel_consejo.add_child(v)
	l_cat = TemaHud.etiqueta("", 14, Color(0.5, 0.95, 1.0)); l_cat.add_theme_font_override("font", TemaHud.fuente()); v.add_child(l_cat)
	l_texto = TemaHud.etiqueta("", 19); l_texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l_texto.custom_minimum_size = Vector2(800, 0); v.add_child(l_texto)
	barra = TemaHud.barra(Color(0.45, 0.95, 0.9), 840, 8); barra.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	barra.offset_left = -420; barra.offset_right = 420; barra.offset_top = -36; barra.offset_bottom = -28; add_child(barra)
	l_pct = TemaHud.etiqueta("0 %", 14, TemaHud.TENUE); l_pct.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT); l_pct.offset_left = -120; l_pct.offset_top = -62; l_pct.offset_right = -24; l_pct.offset_bottom = -30
	l_pct.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT; add_child(l_pct)

func _crear_laminas() -> void:
	orden.shuffle()
	var L := load("res://scripts/vista/carga_lamina.gd")
	lam_a = Control.new(); lam_a.set_script(L); lam_b = Control.new(); lam_b.set_script(L)
	for l in [lam_a, lam_b]:
		l.set_anchors_preset(Control.PRESET_FULL_RECT); l.mouse_filter = Control.MOUSE_FILTER_IGNORE; add_child(l)
	lam_a.set("idx", orden[0]); lam_b.modulate.a = 0.0; lam_b.set("idx", orden[1])

func _ciclar_laminas(delta: float) -> void:
	t_lam += delta
	lam_a.set("t", t); lam_b.set("t", t)
	if t_lam > CAMBIO_LAMINA:
		t_lam = 0.0; lam_i = (lam_i + 1) % orden.size()
		var tmp := lam_a; lam_a = lam_b; lam_b = tmp
		lam_b.set("idx", orden[(lam_i + 1) % orden.size()])
		move_child(lam_a, 0); move_child(lam_b, 1)
		create_tween().tween_property(lam_a, "modulate:a", 1.0, 1.2)
		create_tween().tween_property(lam_b, "modulate:a", 0.0, 1.2)

func _nuevo_consejo() -> void:
	var c := Consejos.aleatorio(rng)
	if c == consejo_actual: c = Consejos.aleatorio(rng)
	consejo_actual = c; t_consejo = 0.0
	l_cat.text = String(c[0]).to_upper(); l_texto.text = c[1]
	panel_consejo.modulate.a = 0.0
	create_tween().tween_property(panel_consejo, "modulate:a", 1.0, 0.6)

func _process(delta: float) -> void:
	t += delta; t_consejo += delta
	_ciclar_laminas(delta)
	if t_consejo > CAMBIO_CONSEJO and not listo: _nuevo_consejo()
	var estado := ResourceLoader.load_threaded_get_status(destino)
	var prog: Array = []
	ResourceLoader.load_threaded_get_status(destino, prog)
	var real := float(prog[0]) if prog.size() > 0 else 0.0
	if estado == ResourceLoader.THREAD_LOAD_FAILED or estado == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		l_titulo.text = "No se pudo cargar"; return
	if estado == ResourceLoader.THREAD_LOAD_LOADED and (hilo == null or not hilo.is_alive()): real = 1.0
	var minimo := MIN_ARRANQUE if tipo == "arranque" else MIN_PARTIDA
	var objetivo := minf(real, clampf(t / minimo, 0.0, 1.0))
	progreso = lerpf(progreso, objetivo, clampf(delta * 4.0, 0.0, 1.0))
	barra.value = progreso * 100.0; l_pct.text = "%d %%" % int(progreso * 100.0)
	l_titulo.text = "Cargando" + ".".repeat(1 + int(t * 2.5) % 3)
	if real >= 1.0 and t >= minimo and not listo:
		listo = true; progreso = 1.0; barra.value = 100.0; l_pct.text = "100 %"
		l_titulo.text = "Listo"
		if tipo == "partida": l_toca.visible = true
		else: _entrar()
	if listo and l_toca.visible: l_toca.modulate.a = 0.55 + 0.45 * sin(t * 4.0)
	queue_redraw()
	if captura:
		if t >= 1.4 and not cap.has(1): cap[1] = true; get_viewport().get_texture().get_image().save_png("/tmp/claude-0/carga_1.png")
		if t >= 3.0 and not cap.has(2): cap[2] = true; get_viewport().get_texture().get_image().save_png("/tmp/claude-0/carga_2.png"); get_tree().quit()

func _unhandled_input(ev: InputEvent) -> void:
	if listo and tipo == "partida" and not saliendo:
		if (ev is InputEventScreenTouch and ev.pressed) or (ev is InputEventMouseButton and ev.pressed) or (ev is InputEventKey and ev.pressed): _entrar()

func _entrar() -> void:
	if saliendo: return
	saliendo = true
	var sc := ResourceLoader.load_threaded_get(destino) as PackedScene
	var tw := create_tween(); tw.tween_property(musica, "volume_db", -40.0, 0.7)
	Cargador.entrar(sc)

# ------------------------------------------------------------------ dibujo
func _draw() -> void:
	var W := size.x; var H := size.y
	var bandas := 16
	for i in bandas:
		var u := float(i) / float(bandas - 1)
		draw_rect(Rect2(0, H * float(i) / bandas, W, H / bandas + 2), Color(0.02, 0.09, 0.15).lerp(Color(0.04, 0.3, 0.38), pow(1.0 - u, 1.6)))
	# rayos de luz desde arriba
	for i in 3:
		var x0 := W * (0.1 + 0.2 * i) + sin(t * 0.3 + i) * 40.0
		draw_colored_polygon(PackedVector2Array([Vector2(x0, 0), Vector2(x0 + 90, 0), Vector2(x0 + 340, H), Vector2(x0 + 120, H)]), Color(0.7, 0.95, 1.0, 0.035))
	for b in burbujas:
		var y := fposmod(b["y"] - t * b["v"], 1.0) * (H + 60.0) - 30.0
		var x: float = b["x"] * W + sin(t * 0.8 + b["f"]) * 16.0
		var r: float = b["r"]
		draw_circle(Vector2(x, y), r, Color(0.7, 0.95, 1.0, 0.07))
		draw_arc(Vector2(x, y), r, 0, TAU, 24, Color(0.85, 1.0, 1.0, 0.35), 1.5, true)
		draw_circle(Vector2(x - r * 0.35, y - r * 0.35), r * 0.18, Color(1, 1, 1, 0.55))

