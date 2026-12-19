extends Control
## Pantalla de carga: fondo vivo dibujado por código, mascota (célula amable), barra de progreso real y consejos.
## Sirve para abrir el juego (con "Toca para empezar") y para entrar a una partida (nueva o continuada).

# Pequeña permanencia para que el fundido no parpadee; el resto del avance procede de ResourceLoader y precalentamiento.
const MIN_ARRANQUE := 0.65
const MIN_PARTIDA := 0.35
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
var l_semilla: Label
var panel_consejo: PanelContainer
var btn_fallo: Button
var fallo := false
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
	Sonido.musica("ambiente_origen", -10.0)
	Cargador.fundir_a(0.0, 0.6)

func _exit_tree() -> void:
	if hilo and hilo.is_started(): hilo.wait_to_finish()

func _crear_ui() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	l_titulo = TemaHud.etiqueta("Cargando", 34, Color(0.96, 0.87, 0.69))
	l_titulo.add_theme_font_override("font", TemaHud.fuente())
	l_titulo.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	l_titulo.offset_left = 54; l_titulo.offset_top = -48; l_titulo.offset_right = 610; l_titulo.offset_bottom = 4
	add_child(l_titulo)
	TemaHud.encajar_siempre(l_titulo, get_viewport(), 12.0)

	l_semilla = TemaHud.etiqueta("", 12, Color(0.91, 0.79, 0.61))
	l_semilla.add_theme_font_override("font", TemaHud.fuente())
	l_semilla.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	l_semilla.offset_left = 56; l_semilla.offset_top = -82
	l_semilla.offset_right = 520; l_semilla.offset_bottom = -54
	l_semilla.visible = tipo == "partida" and Partida.semilla > 0
	if l_semilla.visible:
		l_semilla.text = "PLANETA VIRGEN  ·  SEMILLA %d" % Partida.semilla
	add_child(l_semilla)
	TemaHud.encajar_siempre(l_semilla, get_viewport(), 12.0)

	l_toca = TemaHud.etiqueta("PULSA O TOCA PARA CONTINUAR", 22, Color(0.20, 0.15, 0.10))
	l_toca.add_theme_font_override("font", TemaHud.fuente())
	l_toca.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l_toca.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	l_toca.offset_left = -320; l_toca.offset_right = 320; l_toca.offset_top = -188; l_toca.offset_bottom = -142
	l_toca.visible = false
	add_child(l_toca)
	TemaHud.encajar_siempre(l_toca, get_viewport(), 12.0)

	var consejo := VBoxContainer.new()
	consejo.add_theme_constant_override("separation", 5)
	l_cat = TemaHud.etiqueta("", 13, TemaArtesanal.TINTA)
	l_cat.add_theme_font_override("font", TemaHud.fuente())
	consejo.add_child(TemaHud.insignia("BITÁCORA DE EXPLORACIÓN", "vida"))
	consejo.add_child(l_cat)
	l_texto = TemaHud.etiqueta("", 17, TemaArtesanal.TINTA)
	l_texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_texto.custom_minimum_size = Vector2(760, 0)
	consejo.add_child(l_texto)
	btn_fallo = TemaHud.boton("Volver al menú", 18)
	btn_fallo.visible = false
	btn_fallo.pressed.connect(_resolver_fallo)
	consejo.add_child(btn_fallo)

	panel_consejo = TemaHud.tarjeta_de_contenido(consejo, "papel", 16, 0.98)
	panel_consejo.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	panel_consejo.offset_left = -420; panel_consejo.offset_right = 420
	panel_consejo.offset_top = -142; panel_consejo.offset_bottom = -56
	add_child(panel_consejo)
	TemaHud.encajar_siempre(panel_consejo, get_viewport(), 10.0)

	barra = TemaHud.barra(Color(0.70, 0.51, 0.30), 840, 10)
	var fondo_barra := StyleBoxFlat.new()
	fondo_barra.bg_color = Color(0.17, 0.12, 0.08, 0.96)
	fondo_barra.border_color = Color(0.78, 0.62, 0.40, 0.72)
	fondo_barra.set_border_width_all(1)
	fondo_barra.set_corner_radius_all(5)
	var relleno_barra := StyleBoxFlat.new()
	relleno_barra.bg_color = TemaArtesanal.ACENTO_AGUA
	relleno_barra.set_corner_radius_all(5)
	barra.add_theme_stylebox_override("background", fondo_barra)
	barra.add_theme_stylebox_override("fill", relleno_barra)
	barra.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	barra.offset_left = -420; barra.offset_right = 420
	barra.offset_top = -34; barra.offset_bottom = -24
	add_child(barra)
	_ajustar_barra_progreso()
	get_viewport().size_changed.connect(_ajustar_barra_progreso)

	l_pct = TemaHud.etiqueta("0 %", 13, Color(0.96, 0.87, 0.69))
	l_pct.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	l_pct.offset_left = -120; l_pct.offset_top = -62; l_pct.offset_right = -24; l_pct.offset_bottom = -30
	l_pct.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	add_child(l_pct)
	TemaHud.encajar_siempre(l_pct, get_viewport(), 10.0)

func _ancho_barra_progreso(ancho_viewport: float) -> float:
	return clampf(ancho_viewport - 48.0, 160.0, 840.0)

func _ajustar_barra_progreso() -> void:
	if barra == null:
		return
	var ancho := _ancho_barra_progreso(get_viewport_rect().size.x)
	barra.custom_minimum_size = Vector2(ancho, 10.0)
	barra.offset_left = -ancho * 0.5
	barra.offset_right = ancho * 0.5

func _orden_determinista(semilla_base: int) -> Array:
	var rng_orden := RandomNumberGenerator.new()
	rng_orden.seed = semilla_base
	var salida: Array = [0, 1, 2, 3]
	for i in range(salida.size() - 1, 0, -1):
		var j := rng_orden.randi_range(0, i)
		var temporal: int = salida[i]
		salida[i] = salida[j]
		salida[j] = temporal
	return salida

func _semilla_lamina(semilla_base: int, indice: int) -> int:
	return semilla_base + indice * 7919

func _crear_laminas() -> void:
	var semilla_base := Partida.semilla if tipo == "partida" and Partida.semilla > 0 else Partida.UNIVERSO
	orden = _orden_determinista(semilla_base)
	var L := load("res://scripts/vista/carga_lamina.gd")
	lam_a = Control.new()
	lam_a.set_script(L)
	lam_a.set("idx", orden[0])
	lam_a.set("semilla", _semilla_lamina(semilla_base, orden[0]))
	lam_b = Control.new()
	lam_b.set_script(L)
	lam_b.set("idx", orden[1])
	lam_b.set("semilla", _semilla_lamina(semilla_base, orden[1]))
	lam_b.modulate.a = 0.0

	for l in [lam_a, lam_b]:
		l.set_anchors_preset(Control.PRESET_FULL_RECT)
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(l)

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

## Normaliza el porcentaje real sin declarar finalizado el precalentamiento antes de tiempo.
func _progreso_visible(real: float, estado: int, hilo_activo: bool) -> float:
	if estado != ResourceLoader.THREAD_LOAD_LOADED:
		return clampf(real, 0.0, 1.0)
	return minf(clampf(real, 0.0, 1.0), 0.94) if hilo_activo else 1.0

func _process(delta: float) -> void:
	t += delta; t_consejo += delta
	_ciclar_laminas(delta)
	if t_consejo > CAMBIO_CONSEJO and not listo: _nuevo_consejo()
	var estado := ResourceLoader.load_threaded_get_status(destino)
	var prog: Array = []
	ResourceLoader.load_threaded_get_status(destino, prog)
	var real := float(prog[0]) if prog.size() > 0 else 0.0
	if estado == ResourceLoader.THREAD_LOAD_FAILED or estado == ResourceLoader.THREAD_LOAD_INVALID_RESOURCE:
		_mostrar_fallo_carga()
		return
	# El último tramo se reserva para el precalentamiento de la partida.
	real = _progreso_visible(real, estado, hilo != null and hilo.is_alive())
	var minimo := MIN_ARRANQUE if tipo == "arranque" else MIN_PARTIDA
	var objetivo := minf(real, clampf(t / minimo, 0.0, 1.0))
	progreso = lerpf(progreso, objetivo, clampf(delta * 4.0, 0.0, 1.0))
	barra.value = progreso * 100.0
	l_pct.text = "%d %%" % int(progreso * 100.0)
	if estado == ResourceLoader.THREAD_LOAD_LOADED and hilo != null and hilo.is_alive():
		l_titulo.text = "Preparando partida" + ".".repeat(1 + int(t * 2.0) % 3)
	else:
		l_titulo.text = "Cargando" + ".".repeat(1 + int(t * 2.5) % 3)
	if real >= 1.0 and t >= minimo and not listo:
		listo = true; progreso = 1.0; barra.value = 100.0; l_pct.text = "100 %"
		l_titulo.text = "Listo"
		if tipo == "partida": l_toca.visible = true
		else: _entrar()
	if listo and l_toca.visible: l_toca.modulate.a = 0.55 + 0.45 * sin(t * 4.0)
	queue_redraw()
	if captura:
		if t >= 1.4 and not cap.has(1):
			cap[1] = true
			_guardar_captura("carga_1.png")
		if t >= 3.0 and not cap.has(2):
			cap[2] = true
			_guardar_captura("carga_2.png")
			get_tree().quit()

func _guardar_captura(nombre: String) -> void:
	var carpeta := ProjectSettings.globalize_path("user://capturas")
	var ruta := ProjectSettings.globalize_path("user://capturas/" + nombre)
	var error := DirAccess.make_dir_recursive_absolute(carpeta)
	if error != OK and error != ERR_ALREADY_EXISTS:
		Registro.anotar("aviso", "captura de carga: no se pudo crear user://capturas")
		return
	var imagen := get_viewport().get_texture().get_image()
	var guardado := imagen.save_png(ruta)
	if guardado != OK:
		Registro.anotar("aviso", "captura de carga: no se pudo guardar %s (código %d)" % [nombre, guardado])

func _es_entrada_para_continuar(ev: InputEvent) -> bool:
	return (
		(ev is InputEventScreenTouch and ev.pressed)
		or (ev is InputEventMouseButton and ev.pressed)
		or (ev is InputEventKey and ev.pressed)
		or (ev is InputEventJoypadButton and ev.pressed)
	)

func _unhandled_input(ev: InputEvent) -> void:
	if fallo or saliendo:
		return
	if listo and tipo == "partida" and _es_entrada_para_continuar(ev):
		_entrar()

func _mostrar_fallo_carga() -> void:
	if fallo:
		return
	fallo = true
	listo = true
	l_titulo.text = "No se pudo cargar"
	l_cat.text = "CARGA INTERRUMPIDA"
	if tipo == "partida":
		l_texto.text = "No se pudo preparar esta escena. Tu partida guardada no se ha reemplazado. Puedes volver al menú e intentarlo de nuevo."
	else:
		l_texto.text = "No se pudo abrir la pantalla inicial. Cierra el juego y vuelve a intentarlo."
	l_pct.text = "—"
	btn_fallo.text = "Volver al menú" if tipo == "partida" else "Cerrar juego"
	btn_fallo.visible = true
	panel_consejo.modulate.a = 1.0

func _resolver_fallo() -> void:
	if saliendo or not fallo:
		return
	saliendo = true
	if tipo == "partida":
		Cargador.ir_a("res://escenas/menu.tscn", false)
	else:
		get_tree().quit()

func _entrar() -> void:
	if saliendo: return
	saliendo = true
	var sc := ResourceLoader.load_threaded_get(destino) as PackedScene
	# la música sigue sonando: la escena siguiente la recoge sin reiniciarla
	Cargador.entrar(sc)

# ------------------------------------------------------------------ dibujo
func _draw() -> void:
	var W := size.x; var H := size.y
	draw_rect(Rect2(Vector2.ZERO, Vector2(W, H)), Color(0.055, 0.085, 0.09, 1.0))
	for i in 12:
		var u := float(i) / 11.0
		var tono := Color(0.055, 0.10, 0.105).lerp(Color(0.13, 0.22, 0.19), pow(u, 1.2))
		draw_rect(Rect2(0.0, H * float(i) / 12.0, W, H / 12.0 + 1.0), tono)
	# Textura repetida y tenue para que el fondo también parezca papel teñido.
	draw_texture_rect(TemaArtesanal.textura_papel(), Rect2(Vector2.ZERO, Vector2(W, H)), true, Color(0.84, 0.78, 0.63, 0.12))
	# Luz suave de escenario; evita bloom y shaders de pantalla completa.
	for i in 3:
		var x0 := W * (0.16 + 0.25 * i) + sin(t * 0.22 + i) * 24.0
		var rayo := PackedVector2Array([
			Vector2(x0, 0), Vector2(x0 + 54.0, 0),
			Vector2(x0 + 260.0, H * 0.83), Vector2(x0 + 160.0, H * 0.83)
		])
		draw_colored_polygon(rayo, Color(0.82, 0.82, 0.66, 0.035))
	# Una base de madera encuadra el diorama.
	draw_texture_rect(TemaArtesanal.textura_madera(), Rect2(0.0, H - 9.0, W, 9.0), true, Color(0.90, 0.78, 0.58, 0.72))
	for b in burbujas:
		var y := fposmod(b["y"] - t * b["v"], 1.0) * (H + 60.0) - 30.0
		var x: float = b["x"] * W + sin(t * 0.8 + b["f"]) * 16.0
		var r: float = b["r"]
		draw_circle(Vector2(x, y), r, Color(0.7, 0.95, 1.0, 0.07))
		draw_arc(Vector2(x, y), r, 0, TAU, 24, Color(0.85, 1.0, 1.0, 0.35), 1.5, true)
		draw_circle(Vector2(x - r * 0.35, y - r * 0.35), r * 0.18, Color(1, 1, 1, 0.55))

