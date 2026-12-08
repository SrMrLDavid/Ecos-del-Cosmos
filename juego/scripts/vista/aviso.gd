extends Control
## Arranque del juego: logo del estudio y avisos. No pide tocar la pantalla (se puede saltar tocando).
## Después pasa a la pantalla de carga y al menú.

const ESTUDIO := "ESTUDIO SIN NOMBRE"          # cambiar cuando el grupo tenga nombre
const SUBTITULO := "presenta"
const AVISOS := [
	["Ecos del Cosmos es una obra de ciencia ficción en desarrollo.", "Los organismos, planetas y sucesos son ficticios, aunque se apoyan en ciencia real."],
	["Aviso", "Contiene destellos de luz y sonidos que pueden resultar intensos. Baja el volumen si lo necesitas.\\nEl juego guarda tu progreso automáticamente."],
]
var t := 0.0
var fase := 0           # 0 logo, 1 avisos
var salio := false
var l1: Label
var l2: Label
var snd: AudioStreamPlayer

func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	Ajustes.preparar_buses()
	Ajustes.registro("arranque: aviso")
	l1 = TemaHud.etiqueta("", 38, Color(0.92, 0.99, 1.0)); l1.add_theme_font_override("font", TemaHud.fuente())
	l2 = TemaHud.etiqueta("", 20, Color(0.75, 0.9, 0.95))
	for l in [l1, l2]:
		l.set_anchors_preset(Control.PRESET_FULL_RECT); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l.offset_left = 80; l.offset_right = -80; add_child(l)
	l1.offset_top = -60; l1.offset_bottom = 0; l2.offset_top = 30; l2.offset_bottom = 120
	l1.modulate.a = 0.0; l2.modulate.a = 0.0
	snd = AudioStreamPlayer.new(); snd.stream = load("res://audio/pulso_eco.ogg"); snd.bus = &"Efectos"; snd.volume_db = -12.0; add_child(snd)
	Cargador.velo.color.a = 0.0
	_secuencia()

func _mostrar(a: String, b: String, dur: float) -> void:
	l1.text = a; l2.text = b
	var tw := create_tween(); tw.tween_property(l1, "modulate:a", 1.0, 0.7); tw.parallel().tween_property(l2, "modulate:a", 1.0, 0.9)
	tw.tween_interval(dur)
	tw.tween_property(l1, "modulate:a", 0.0, 0.6); tw.parallel().tween_property(l2, "modulate:a", 0.0, 0.6)
	await tw.finished

func _secuencia() -> void:
	fase = 0; snd.play()
	await _mostrar(ESTUDIO, SUBTITULO, 1.4)
	fase = 1
	for av in AVISOS:
		if salio: return
		await _mostrar(av[0], str(av[1]).replace("\\n", "\n"), 2.0)
	_salir()

func _salir() -> void:
	if salio: return
	salio = true
	Cargador.ir_a("res://escenas/menu.tscn", true, "arranque")

func _process(delta: float) -> void:
	t += delta
	queue_redraw()

func _unhandled_input(ev: InputEvent) -> void:
	if t > 1.0 and ((ev is InputEventScreenTouch and ev.pressed) or (ev is InputEventMouseButton and ev.pressed)): _salir()

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.01, 0.02, 0.04))
	if fase == 0:
		var c := Vector2(size.x * 0.5, size.y * 0.5 - 130.0)
		for i in 3:
			var u := fposmod(t * 0.5 + i / 3.0, 1.0)
			draw_arc(c, 14.0 + u * 70.0, 0, TAU, 40, Color(0.5, 0.95, 1.0, 0.6 * (1.0 - u)), 3.0, true)
		draw_circle(c, 9.0, Color(0.7, 1.0, 1.0))
