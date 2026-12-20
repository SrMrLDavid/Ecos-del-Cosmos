class_name TemaHud
extends RefCounted
## Fábrica visual compartida por menú, opciones, pausa, carga y HUD.
## La interfaz usa placas de cartón, papel cálido e insignias de madera.
## Se conservan las firmas públicas para no romper escenas existentes.

const TEXTO := Color(0.94, 0.88, 0.77)
const TINTA := TemaArtesanal.TINTA
const ACENTO := TemaArtesanal.ACENTO_AGUA
const TENUE := Color(0.77, 0.72, 0.63, 0.92)
const ALERTA := Color(0.88, 0.67, 0.37)
const VIDA := TemaArtesanal.ACENTO_VIDA

static func estilo(
	alfa: float = 0.96,
	_radio: int = 16,
	_borde: Color = Color(0.5, 0.9, 1.0, 0.3),
	margen: int = 18
) -> StyleBox:
	return TemaArtesanal.panel_carton(alfa, margen)

static func panel(alfa: float = 1.0) -> PanelContainer:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", estilo(alfa))
	return p

static func etiqueta(texto: String, tam: int = 18, color: Color = TEXTO) -> Label:
	var l := Label.new()
	l.text = texto
	l.add_theme_font_size_override("font_size", tam)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_shadow_color", Color(0.05, 0.035, 0.02, 0.72))
	l.add_theme_constant_override("shadow_offset_x", 1)
	l.add_theme_constant_override("shadow_offset_y", 1)
	return l

static func boton(texto: String, tam: int = 22, redondo: bool = false) -> Button:
	var b := Button.new()
	b.text = texto
	b.add_theme_font_size_override("font_size", tam)
	b.focus_mode = Control.FOCUS_ALL

	var normal: StyleBox
	var hover: StyleBox
	var pressed: StyleBox
	var disabled: StyleBox
	if redondo:
		normal = _boton_redondo(Color(0.35, 0.24, 0.15, 0.98), Color(0.72, 0.54, 0.31))
		hover = _boton_redondo(Color(0.45, 0.31, 0.19, 1.0), Color(0.88, 0.70, 0.43))
		pressed = _boton_redondo(Color(0.24, 0.16, 0.10, 1.0), Color(0.88, 0.70, 0.43))
		disabled = _boton_redondo(Color(0.24, 0.20, 0.16, 0.65), Color(0.55, 0.47, 0.37, 0.45))
	else:
		normal = TemaArtesanal.boton_papel(1.0, Color(0.94, 0.88, 0.75), 16)
		hover = TemaArtesanal.boton_papel(1.0, Color(1.0, 0.96, 0.84), 16)
		pressed = TemaArtesanal.boton_papel(1.0, Color(0.77, 0.67, 0.51), 16)
		disabled = TemaArtesanal.boton_papel(0.48, Color(0.67, 0.61, 0.51), 16)

	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("pressed", pressed)
	b.add_theme_stylebox_override("disabled", disabled)
	b.add_theme_stylebox_override("focus", TemaArtesanal.estilo_foco())
	b.add_theme_color_override("font_color", TINTA)
	b.add_theme_color_override("font_hover_color", TINTA.darkened(0.08))
	b.add_theme_color_override("font_pressed_color", TINTA.darkened(0.10))
	b.add_theme_color_override("font_disabled_color", Color(0.30, 0.25, 0.19, 0.62))
	_conectar_respuesta(b)
	return b

static func _boton_redondo(fondo: Color, borde: Color) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = fondo
	s.set_corner_radius_all(999)
	s.set_border_width_all(2)
	s.border_color = borde
	s.shadow_color = Color(0.03, 0.02, 0.01, 0.45)
	s.shadow_size = 6
	s.content_margin_left = 10
	s.content_margin_right = 10
	s.content_margin_top = 8
	s.content_margin_bottom = 8
	return s

static func _conectar_respuesta(b: Button) -> void:
	b.mouse_entered.connect(func(): _animar(b, 1.015, 0.14))
	b.mouse_exited.connect(func(): _animar(b, 1.0, 0.16))
	b.focus_entered.connect(func(): _animar(b, 1.015, 0.14))
	b.focus_exited.connect(func(): _animar(b, 1.0, 0.16))
	b.button_down.connect(func(): _animar(b, 0.985, 0.07))
	b.button_up.connect(func(): _animar(b, 1.0, 0.10))

static func _animar(c: Control, escala: float, duracion: float) -> void:
	if not is_instance_valid(c):
		return
	# Evita que eventos de ratón y foco creen tweens que compitan por la escala.
	if c.has_meta("_tema_hud_tween"):
		var anterior = c.get_meta("_tema_hud_tween")
		if anterior is Tween and anterior.is_running():
			anterior.kill()
	var tw := c.create_tween()
	c.set_meta("_tema_hud_tween", tw)
	tw.set_trans(Tween.TRANS_QUAD)
	tw.set_ease(Tween.EASE_OUT)
	tw.tween_property(c, "scale", Vector2.ONE * escala, duracion)

static func barra(color: Color, ancho: float = 200.0, alto: float = 10.0, maximo: float = 100.0) -> ProgressBar:
	var b := ProgressBar.new()
	b.custom_minimum_size = Vector2(ancho, alto)
	b.max_value = maximo
	b.show_percentage = false
	var f := StyleBoxFlat.new()
	f.bg_color = color
	f.set_corner_radius_all(999)
	var fondo := StyleBoxFlat.new()
	fondo.bg_color = Color(0.09, 0.07, 0.05, 0.75)
	fondo.set_corner_radius_all(999)
	b.add_theme_stylebox_override("fill", f)
	b.add_theme_stylebox_override("background", fondo)
	return b

static var _fuente: FontFile
static func fuente() -> FontFile:
	if _fuente == null:
		_fuente = load("res://fuentes/DejaVuSans-Bold.ttf") as FontFile
	return _fuente

static var _pomo: ImageTexture
static var _pomo_activo: ImageTexture

static func _textura_pomo(color_centro: Color) -> ImageTexture:
	const TAM := 24
	var img := Image.create(TAM, TAM, false, Image.FORMAT_RGBA8)
	var centro := Vector2((TAM - 1) * 0.5, (TAM - 1) * 0.5)
	for y in TAM:
		for x in TAM:
			var d := Vector2(x, y).distance_to(centro)
			var color := Color(0, 0, 0, 0)
			if d <= 10.5:
				color = Color(0.18, 0.12, 0.07, 1.0)
				if d <= 8.4:
					color = color_centro
				if d <= 5.3:
					color = color_centro.lightened(0.16)
			img.set_pixel(x, y, color)
	return ImageTexture.create_from_image(img)

static func aplicar_deslizador(s: HSlider) -> void:
	var pista := StyleBoxFlat.new()
	pista.bg_color = Color(0.13, 0.095, 0.065, 0.92)
	pista.set_corner_radius_all(999)
	pista.content_margin_top = 4
	pista.content_margin_bottom = 4

	var area := StyleBoxFlat.new()
	area.bg_color = Color(0.62, 0.45, 0.26, 0.9)
	area.set_corner_radius_all(999)
	area.content_margin_top = 4
	area.content_margin_bottom = 4

	var area_activa := StyleBoxFlat.new()
	area_activa.bg_color = ACENTO
	area_activa.set_corner_radius_all(999)
	area_activa.content_margin_top = 4
	area_activa.content_margin_bottom = 4

	if _pomo == null:
		_pomo = _textura_pomo(Color(0.82, 0.65, 0.39))
	if _pomo_activo == null:
		_pomo_activo = _textura_pomo(Color(0.61, 0.82, 0.70))

	s.add_theme_stylebox_override("slider", pista)
	s.add_theme_stylebox_override("grabber_area", area)
	s.add_theme_stylebox_override("grabber_area_highlight", area_activa)
	s.add_theme_icon_override("grabber", _pomo)
	s.add_theme_icon_override("grabber_highlight", _pomo_activo)
	s.focus_mode = Control.FOCUS_ALL

static func aplicar_campo_texto(campo: TextEdit) -> void:
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.11, 0.08, 0.055, 0.96)
	normal.set_corner_radius_all(8)
	normal.set_border_width_all(1)
	normal.border_color = Color(0.60, 0.45, 0.29, 0.9)
	normal.content_margin_left = 10
	normal.content_margin_right = 10
	normal.content_margin_top = 8
	normal.content_margin_bottom = 8
	var enfocado := normal.duplicate() as StyleBoxFlat
	enfocado.border_color = ACENTO.lightened(0.1)
	enfocado.set_border_width_all(2)
	campo.add_theme_stylebox_override("normal", normal)
	campo.add_theme_stylebox_override("focus", enfocado)
	campo.add_theme_color_override("font_color", TEXTO)
	campo.add_theme_color_override("caret_color", ACENTO)
	campo.add_theme_color_override("selection_color", Color(ACENTO.r, ACENTO.g, ACENTO.b, 0.35))

static func aplicar_casilla(casilla: CheckButton) -> void:
	casilla.focus_mode = Control.FOCUS_ALL
	casilla.add_theme_color_override("font_color", TEXTO)
	casilla.add_theme_color_override("font_hover_color", Color(1.0, 0.94, 0.82))
	casilla.add_theme_color_override("font_pressed_color", ACENTO)
	casilla.add_theme_stylebox_override("focus", TemaArtesanal.estilo_foco())

## Botón principal de navegación: etiqueta de papel sobre fondo oscuro e insignia de madera.
static func boton_menu(
	texto: String,
	glifo: String,
	ancho: float = 400.0,
	alto: float = 70.0
) -> Button:
	var b := Button.new()
	b.text = texto
	b.custom_minimum_size = Vector2(ancho, alto)
	b.focus_mode = Control.FOCUS_ALL
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.add_theme_font_override("font", fuente())
	b.add_theme_font_size_override("font_size", 24)
	b.add_theme_color_override("font_color", TINTA)
	b.add_theme_color_override("font_hover_color", TINTA.darkened(0.08))
	b.add_theme_color_override("font_pressed_color", TINTA.darkened(0.10))
	b.add_theme_color_override("font_disabled_color", Color(0.30, 0.25, 0.19, 0.62))

	var normal := TemaArtesanal.boton_papel(1.0, Color(0.95, 0.89, 0.77), 16)
	var hover := TemaArtesanal.boton_papel(1.0, Color(1.0, 0.97, 0.86), 16)
	var down := TemaArtesanal.boton_papel(1.0, Color(0.78, 0.68, 0.53), 16)
	var off := TemaArtesanal.boton_papel(0.48, Color(0.68, 0.62, 0.51), 16)
	# Más espacio para que el texto no invada la insignia.
	normal.content_margin_left = 82
	hover.content_margin_left = 82
	down.content_margin_left = 82
	off.content_margin_left = 82
	b.add_theme_stylebox_override("normal", normal)
	b.add_theme_stylebox_override("hover", hover)
	b.add_theme_stylebox_override("pressed", down)
	b.add_theme_stylebox_override("disabled", off)
	b.add_theme_stylebox_override("focus", TemaArtesanal.estilo_foco())

	# Capa inferior desplazada: su borde visible aporta espesor y sombra de contacto.
	# Se mantiene como hijo con z negativo para no alterar el layout ni interceptar el ratón.
	var sombra := Panel.new()
	sombra.name = "SombraMaterial"
	sombra.position = Vector2(3, 5)
	sombra.size = Vector2(ancho, alto)
	sombra.z_index = -1
	sombra.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sombra.add_theme_stylebox_override(
		"panel",
		TemaArtesanal.boton_papel(1.0, Color(0.22, 0.14, 0.08, 0.94), 16)
	)
	b.add_child(sombra)

	var sello := Panel.new()
	sello.position = Vector2(7, 7)
	sello.size = Vector2(alto - 14.0, alto - 14.0)
	sello.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sello.add_theme_stylebox_override(
		"panel",
		TemaArtesanal.boton_madera(1.0, Color(1.0, 0.97, 0.86), 8)
	)
	b.add_child(sello)

	var icono := Label.new()
	icono.text = glifo
	icono.add_theme_font_override("font", fuente())
	icono.add_theme_font_size_override("font_size", int(alto * 0.38))
	icono.add_theme_color_override("font_color", Color(0.98, 0.91, 0.76))
	icono.set_anchors_preset(Control.PRESET_FULL_RECT)
	icono.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	icono.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	icono.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sello.add_child(icono)

	b.pivot_offset = Vector2(ancho * 0.5, alto * 0.5)
	_conectar_respuesta(b)
	return b

## Pruebas: 0 = usar DPI/tamaño reales; valores > 0 simulan un teléfono.
static var dpi_prueba := 0.0
static var pantalla_prueba := Vector2.ZERO

## Objetivo táctil mínimo calculado a partir de 48 dp y acotado para evitar escalas absurdas.
static func minimo_toque(vp: Viewport) -> float:
	var dpi := dpi_prueba if dpi_prueba > 0.0 else float(DisplayServer.screen_get_dpi())
	var px := pantalla_prueba if pantalla_prueba != Vector2.ZERO else Vector2(DisplayServer.window_get_size())
	var vista := vp.get_visible_rect().size if vp else Vector2(1280, 720)
	return clampf(Entrada.toque_minimo(dpi if dpi > 0.0 else 160.0, px, vista), 40.0, 96.0)

## Sube el alto de botones, casillas y deslizadores; nunca los reduce.
static func ajustar_toque(raiz: Node, vp: Viewport) -> void:
	_ajustar(raiz, minimo_toque(vp))

static func _ajustar(n: Node, m: float) -> void:
	if n is BaseButton or n is HSlider:
		var c := n as Control
		if c.custom_minimum_size.y < m:
			c.custom_minimum_size.y = m
	for h in n.get_children():
		_ajustar(h, m)

static func centrar(c: Control, ancho: float) -> void:
	c.set_anchors_preset(Control.PRESET_CENTER)
	c.offset_left = -ancho * 0.5
	c.offset_right = ancho * 0.5
	c.offset_top = -10
	c.offset_bottom = 10
	c.grow_vertical = Control.GROW_DIRECTION_BOTH
	c.grow_horizontal = Control.GROW_DIRECTION_BOTH

## Reduce una pantalla centrada o una columna anclada a la esquina superior sin reducirla por debajo de 0.5.
static func encajar(c: Control, vp: Viewport, margen: float = 12.0, desde_arriba: bool = false) -> float:
	var vista := vp.get_visible_rect().size
	var minimo := c.get_combined_minimum_size()
	var tam := Vector2(
		maxf(minimo.x, c.offset_right - c.offset_left if not desde_arriba else minimo.x),
		maxf(minimo.y, c.offset_bottom - c.offset_top if not desde_arriba else minimo.y)
	)
	var libre := vista - Vector2(margen, margen) * 2.0
	if desde_arriba:
		libre = vista - c.position - Vector2(margen, margen)
	var escala := clampf(minf(libre.x / maxf(tam.x, 1.0), libre.y / maxf(tam.y, 1.0)), 0.5, 1.0)
	c.pivot_offset_ratio = Vector2.ZERO if desde_arriba else Vector2(0.5, 0.5)
	c.scale = Vector2.ONE * escala
	return escala

## Recalcula al cambiar contenido, visibilidad o tamaño del viewport.
static func encajar_siempre(c: Control, vp: Viewport, margen: float = 12.0, desde_arriba: bool = false) -> void:
	var f := func(): _encajar_vivo(c, vp, margen, desde_arriba)
	c.minimum_size_changed.connect(f)
	c.visibility_changed.connect(f)
	vp.size_changed.connect(f)
	c.tree_exiting.connect(func():
		if vp.size_changed.is_connected(f):
			vp.size_changed.disconnect(f)
	)
	f.call()

static func _encajar_vivo(c: Control, vp: Viewport, margen: float, desde_arriba: bool) -> void:
	if is_instance_valid(c) and c.is_inside_tree():
		encajar(c, vp, margen, desde_arriba)

## Brillo radial RGBA8 para escenas que aún lo usan; evita texturas de punto flotante.
static func brillo(color: Color, alfa: float, tam: int = 64) -> ImageTexture:
	var img := Image.create(tam, tam, false, Image.FORMAT_RGBA8)
	var centro := (tam - 1) * 0.5
	for y in tam:
		for x in tam:
			var d := clampf(Vector2(x - centro, y - centro).length() / centro, 0.0, 1.0)
			img.set_pixel(x, y, Color(color.r, color.g, color.b, alfa * pow(1.0 - d, 1.5)))
	return ImageTexture.create_from_image(img)


## Helpers de composición UI: no cambian la lógica de navegación ni de partida.

static func tarjeta_de_contenido(
	contenido: Control,
	superficie: String = "carton",
	margen: int = 16,
	alfa: float = 1.0
) -> PanelContainer:
	var tarjeta := PanelContainer.new()
	var estilo: StyleBox
	match superficie:
		"papel":
			estilo = TemaArtesanal.panel_papel(alfa, margen)
		"madera":
			estilo = TemaArtesanal.boton_madera(alfa, Color.WHITE, margen)
		_:
			estilo = TemaArtesanal.panel_carton(alfa, margen)
	tarjeta.add_theme_stylebox_override("panel", estilo)
	tarjeta.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tarjeta.add_child(contenido)
	return tarjeta

static func insignia(texto: String, variante: String = "agua") -> PanelContainer:
	var sello := PanelContainer.new()
	var estilo: StyleBox
	var color_texto := TEXTO
	match variante:
		"vida":
			estilo = TemaArtesanal.boton_madera(1.0, Color.WHITE, 8)
			color_texto = Color(0.98, 0.92, 0.80)
		"papel":
			estilo = TemaArtesanal.panel_papel(1.0, 8)
			color_texto = TINTA
		"alerta":
			var oscuro := StyleBoxFlat.new()
			oscuro.bg_color = Color(0.36, 0.14, 0.09, 0.96)
			oscuro.set_corner_radius_all(7)
			oscuro.set_border_width_all(1)
			oscuro.border_color = ALERTA.darkened(0.25)
			oscuro.content_margin_left = 10
			oscuro.content_margin_right = 10
			oscuro.content_margin_top = 4
			oscuro.content_margin_bottom = 4
			estilo = oscuro
			color_texto = Color(1.0, 0.88, 0.72)
		_:
			estilo = TemaArtesanal.panel_carton(0.98, 8)
			color_texto = ACENTO
	sello.add_theme_stylebox_override("panel", estilo)
	var etiqueta_sello := TemaHud.etiqueta(texto, 12, color_texto)
	etiqueta_sello.add_theme_font_override("font", TemaHud.fuente())
	sello.add_child(etiqueta_sello)
	sello.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sello.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	return sello

static func pestana(
	texto: String,
	grupo: ButtonGroup,
	seleccionada: bool = false,
	ancho: float = 120.0,
	alto: float = 44.0
) -> Button:
	var b := Button.new()
	b.text = texto
	b.toggle_mode = true
	b.button_group = grupo
	b.button_pressed = seleccionada
	b.focus_mode = Control.FOCUS_ALL
	b.custom_minimum_size = Vector2(ancho, alto)
	b.add_theme_font_size_override("font_size", 16)
	b.add_theme_stylebox_override(
		"normal",
		TemaArtesanal.boton_papel(1.0, Color(0.96, 0.90, 0.78), 12)
	)
	b.add_theme_stylebox_override(
		"hover",
		TemaArtesanal.boton_papel(1.0, Color.WHITE, 12)
	)
	b.add_theme_stylebox_override(
		"pressed",
		TemaArtesanal.boton_madera(1.0, Color.WHITE, 8)
	)
	b.add_theme_stylebox_override(
		"disabled",
		TemaArtesanal.boton_papel(0.5, Color(0.68, 0.62, 0.51), 12)
	)
	b.add_theme_stylebox_override("focus", TemaArtesanal.estilo_foco())
	b.add_theme_color_override("font_color", TINTA)
	b.add_theme_color_override("font_hover_color", TINTA.darkened(0.08))
	b.add_theme_color_override("font_pressed_color", Color(1.0, 0.94, 0.82))
	b.add_theme_color_override("font_disabled_color", Color(0.30, 0.25, 0.19, 0.62))
	b.tooltip_text = texto
	_conectar_respuesta(b)
	return b

static func separador(alfa: float = 0.34, alto: float = 1.0) -> ColorRect:
	var linea := ColorRect.new()
	linea.color = Color(ACENTO.r, ACENTO.g, ACENTO.b, clampf(alfa, 0.0, 1.0))
	linea.custom_minimum_size = Vector2(0.0, maxf(alto, 1.0))
	linea.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	linea.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return linea
