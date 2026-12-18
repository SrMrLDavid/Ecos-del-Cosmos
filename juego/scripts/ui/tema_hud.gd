class_name TemaHud
extends RefCounted
## Estilo único de la interfaz: paneles de vidrio oscuro, bordes suaves luminosos, tipografía clara.

const TEXTO := Color(0.88, 0.95, 1.0)
const ACENTO := Color(0.45, 0.9, 0.95)
const TENUE := Color(0.7, 0.8, 0.9, 0.75)

static func estilo(alfa: float = 0.88, radio: int = 16, borde: Color = Color(0.5, 0.9, 1.0, 0.3), margen: int = 14) -> StyleBox:
	# Paneles de cartón oscuro con fibra: se conserva la firma para no romper llamadas antiguas.
	return TemaArtesanal.panel_carton(alfa, margen)

static func panel(alfa: float = 0.55) -> PanelContainer:
	var p := PanelContainer.new(); p.add_theme_stylebox_override("panel", estilo(alfa)); return p

static func etiqueta(texto: String, tam: int = 18, color: Color = TEXTO) -> Label:
	var l := Label.new(); l.text = texto; l.add_theme_font_size_override("font_size", tam)
	l.add_theme_color_override("font_color", color); l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
	l.add_theme_constant_override("shadow_offset_x", 1); l.add_theme_constant_override("shadow_offset_y", 1)
	return l

static func boton(texto: String, tam: int = 22, redondo: bool = false) -> Button:
	var b := Button.new(); b.text = texto; b.add_theme_font_size_override("font_size", tam); b.focus_mode = Control.FOCUS_NONE
	var n := TemaArtesanal.boton_papel(1.0, Color(0.92, 0.84, 0.69), 12)
	var h := TemaArtesanal.boton_papel(1.0, Color(1.0, 0.96, 0.82), 12)
	var p := TemaArtesanal.boton_papel(1.0, Color(0.76, 0.64, 0.46), 12)
	var d := TemaArtesanal.boton_papel(0.42, Color(0.65, 0.60, 0.52), 12)
	b.add_theme_stylebox_override("normal", n); b.add_theme_stylebox_override("hover", h)
	b.add_theme_stylebox_override("pressed", p); b.add_theme_stylebox_override("disabled", d)
	b.add_theme_color_override("font_color", Color(0.19, 0.14, 0.10)); b.add_theme_color_override("font_hover_color", Color(0.12, 0.09, 0.06))
	b.add_theme_color_override("font_pressed_color", Color(0.12, 0.09, 0.06)); b.add_theme_color_override("font_disabled_color", Color(0.35, 0.31, 0.26, 0.65))
	return b

static func barra(color: Color, ancho: float = 200.0, alto: float = 10.0, maximo: float = 100.0) -> ProgressBar:
	var b := ProgressBar.new(); b.custom_minimum_size = Vector2(ancho, alto); b.max_value = maximo; b.show_percentage = false
	var f := StyleBoxFlat.new(); f.bg_color = color; f.set_corner_radius_all(999)
	var fondo := StyleBoxFlat.new(); fondo.bg_color = Color(1, 1, 1, 0.1); fondo.set_corner_radius_all(999)
	b.add_theme_stylebox_override("fill", f); b.add_theme_stylebox_override("background", fondo)
	return b

static var _fuente: FontFile
static func fuente() -> FontFile:
	if _fuente == null:
		_fuente = load("res://fuentes/DejaVuSans-Bold.ttf") as FontFile
	return _fuente

## Botón de menú: píldora de vidrio con un círculo-icono a la izquierda (estilo burbuja, realista y amable a la vez).
static func boton_menu(texto: String, glifo: String, ancho: float = 400.0, alto: float = 70.0) -> Button:
	var b := Button.new(); b.text = texto; b.custom_minimum_size = Vector2(ancho, alto); b.focus_mode = Control.FOCUS_NONE
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.add_theme_font_override("font", fuente()); b.add_theme_font_size_override("font_size", 24)
	b.add_theme_color_override("font_color", Color(0.93, 0.99, 1.0)); b.add_theme_color_override("font_hover_color", Color.WHITE)
	var n := TemaArtesanal.boton_papel(1.0, Color(0.92, 0.84, 0.69), 12)
	var h := TemaArtesanal.boton_papel(1.0, Color(1.0, 0.96, 0.82), 12)
	var p := TemaArtesanal.boton_papel(1.0, Color(0.76, 0.64, 0.46), 12)
	b.add_theme_stylebox_override("normal", n); b.add_theme_stylebox_override("hover", h); b.add_theme_stylebox_override("pressed", p)
	b.add_theme_color_override("font_color", Color(0.19, 0.14, 0.10)); b.add_theme_color_override("font_hover_color", Color(0.12, 0.09, 0.06)); b.add_theme_color_override("font_pressed_color", Color(0.12, 0.09, 0.06))
	var c := Panel.new(); c.position = Vector2(7, 7); c.size = Vector2(alto - 14.0, alto - 14.0); c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sc := StyleBoxFlat.new(); sc.bg_color = Color(0.36, 0.23, 0.13, 1.0); sc.set_corner_radius_all(10); sc.set_border_width_all(2); sc.border_color = Color(0.78, 0.61, 0.36, 1.0)
	c.add_theme_stylebox_override("panel", sc); b.add_child(c)
	var g := Label.new(); g.text = glifo; g.add_theme_font_override("font", fuente()); g.add_theme_font_size_override("font_size", int(alto * 0.4))
	g.add_theme_color_override("font_color", Color.WHITE); g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; g.vertical_alignment = VERTICAL_ALIGNMENT_CENTER; g.mouse_filter = Control.MOUSE_FILTER_IGNORE; c.add_child(g)
	b.pivot_offset = Vector2(ancho * 0.5, alto * 0.5)
	b.mouse_entered.connect(func(): b.create_tween().tween_property(b, "scale", Vector2(1.04, 1.04), 0.12))
	b.mouse_exited.connect(func(): b.create_tween().tween_property(b, "scale", Vector2.ONE, 0.12))
	return b

static func _pildora(fondo: Color, borde: Color) -> StyleBoxFlat:
	var s := StyleBoxFlat.new(); s.bg_color = fondo; s.set_corner_radius_all(999); s.set_border_width_all(2); s.border_color = borde
	s.shadow_color = Color(0, 0.1, 0.15, 0.45); s.shadow_size = 10; s.content_margin_left = 84; s.content_margin_right = 20
	return s

## Solo para pruebas: simulan la densidad y el tamaño de pantalla de un teléfono (0 = usar los reales).
static var dpi_prueba := 0.0
static var pantalla_prueba := Vector2.ZERO

## Alto mínimo de un objetivo táctil (48 dp) en unidades de la vista; acotado para que un DPI absurdo no deforme la interfaz.
static func minimo_toque(vp: Viewport) -> float:
	var dpi := dpi_prueba if dpi_prueba > 0.0 else float(DisplayServer.screen_get_dpi())
	var px := pantalla_prueba if pantalla_prueba != Vector2.ZERO else Vector2(DisplayServer.window_get_size())
	var vista := vp.get_visible_rect().size if vp else Vector2(1280, 720)
	return clampf(Entrada.toque_minimo(dpi if dpi > 0.0 else 160.0, px, vista), 40.0, 96.0)

## Sube el alto de botones, casillas y deslizadores bajo `raiz` hasta el mínimo táctil. Solo agranda, nunca reduce.
static func ajustar_toque(raiz: Node, vp: Viewport) -> void:
	var m := minimo_toque(vp)
	_ajustar(raiz, m)

## Panel centrado que crece desde su centro con el contenido (no desde el borde superior), de `ancho` unidades.
static func centrar(c: Control, ancho: float) -> void:
	c.set_anchors_preset(Control.PRESET_CENTER)
	c.offset_left = -ancho * 0.5; c.offset_right = ancho * 0.5; c.offset_top = -10; c.offset_bottom = 10
	c.grow_vertical = Control.GROW_DIRECTION_BOTH; c.grow_horizontal = Control.GROW_DIRECTION_BOTH

## Reduce `c` (escala uniforme, mínimo 0.5) lo justo para que quepa entera en la vista, con `margen` de aire.
## Con `desde_arriba` (columna pegada arriba a la izquierda) cuenta el espacio que queda desde su posición; si no, `c`
## debe estar centrada. Solo reduce, nunca agranda. Devuelve la escala aplicada.
static func encajar(c: Control, vp: Viewport, margen: float = 12.0, desde_arriba: bool = false) -> float:
	var vista := vp.get_visible_rect().size
	var m := c.get_combined_minimum_size()
	var tam := Vector2(maxf(m.x, c.offset_right - c.offset_left if not desde_arriba else 0.0), maxf(m.y, c.offset_bottom - c.offset_top if not desde_arriba else 0.0))
	var libre := vista - Vector2(margen, margen) * 2.0
	if desde_arriba: libre = vista - c.position - Vector2(margen, margen)
	var s := clampf(minf(libre.x / maxf(tam.x, 1.0), libre.y / maxf(tam.y, 1.0)), 0.5, 1.0)
	c.pivot_offset_ratio = Vector2.ZERO if desde_arriba else Vector2(0.5, 0.5)
	c.scale = Vector2(s, s)
	return s

## Mantiene `c` encajado mientras viva: al cambiar su contenido, al mostrarse y al cambiar el tamaño de la ventana.
static func encajar_siempre(c: Control, vp: Viewport, margen: float = 12.0, desde_arriba: bool = false) -> void:
	var f := func(): _encajar_vivo(c, vp, margen, desde_arriba)
	c.minimum_size_changed.connect(f)
	c.visibility_changed.connect(f)
	vp.size_changed.connect(f)
	c.tree_exiting.connect(func(): if vp.size_changed.is_connected(f): vp.size_changed.disconnect(f))
	f.call()

static func _encajar_vivo(c: Control, vp: Viewport, margen: float, desde_arriba: bool) -> void:
	if is_instance_valid(c) and c.is_inside_tree(): encajar(c, vp, margen, desde_arriba)

static func _ajustar(n: Node, m: float) -> void:
	if n is BaseButton or n is HSlider:
		var c := n as Control
		if c.custom_minimum_size.y < m: c.custom_minimum_size.y = m
	for h in n.get_children(): _ajustar(h, m)

## Textura de brillo radial en RGBA8 (GradientTexture2D usa float y algunos móviles no lo soportan).
static func brillo(color: Color, alfa: float, tam: int = 64) -> ImageTexture:
	var img := Image.create(tam, tam, false, Image.FORMAT_RGBA8)
	var c := (tam - 1) * 0.5
	for y in tam:
		for x in tam:
			var d := clampf(Vector2(x - c, y - c).length() / c, 0.0, 1.0)
			img.set_pixel(x, y, Color(color.r, color.g, color.b, alfa * pow(1.0 - d, 1.5)))
	return ImageTexture.create_from_image(img)
