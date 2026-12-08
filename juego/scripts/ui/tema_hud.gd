class_name TemaHud
extends RefCounted
## Estilo único de la interfaz: paneles de vidrio oscuro, bordes suaves luminosos, tipografía clara.

const TEXTO := Color(0.88, 0.95, 1.0)
const ACENTO := Color(0.45, 0.9, 0.95)
const TENUE := Color(0.7, 0.8, 0.9, 0.75)

static func estilo(alfa: float = 0.55, radio: int = 16, borde: Color = Color(0.5, 0.9, 1.0, 0.3), margen: int = 14) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = Color(0.03, 0.06, 0.11, alfa); s.set_corner_radius_all(radio)
	s.set_border_width_all(1); s.border_color = borde
	s.shadow_color = Color(0, 0, 0, 0.35); s.shadow_size = 8
	s.content_margin_left = margen; s.content_margin_right = margen; s.content_margin_top = margen - 4; s.content_margin_bottom = margen - 4
	return s

static func panel(alfa: float = 0.55) -> PanelContainer:
	var p := PanelContainer.new(); p.add_theme_stylebox_override("panel", estilo(alfa)); return p

static func etiqueta(texto: String, tam: int = 18, color: Color = TEXTO) -> Label:
	var l := Label.new(); l.text = texto; l.add_theme_font_size_override("font_size", tam)
	l.add_theme_color_override("font_color", color); l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
	l.add_theme_constant_override("shadow_offset_x", 1); l.add_theme_constant_override("shadow_offset_y", 1)
	return l

static func boton(texto: String, tam: int = 22, redondo: bool = false) -> Button:
	var b := Button.new(); b.text = texto; b.add_theme_font_size_override("font_size", tam); b.focus_mode = Control.FOCUS_NONE
	var r := 999 if redondo else 14
	var n := estilo(0.6, r, Color(0.5, 0.9, 1.0, 0.55), 12)
	var h := estilo(0.8, r, Color(0.7, 1.0, 1.0, 0.9), 12)
	var p := estilo(0.95, r, Color(0.9, 1.0, 1.0, 1.0), 12)
	var d := estilo(0.35, r, Color(0.5, 0.6, 0.7, 0.25), 12)
	b.add_theme_stylebox_override("normal", n); b.add_theme_stylebox_override("hover", h)
	b.add_theme_stylebox_override("pressed", p); b.add_theme_stylebox_override("disabled", d)
	b.add_theme_color_override("font_color", TEXTO); b.add_theme_color_override("font_disabled_color", Color(0.6, 0.7, 0.8, 0.5))
	return b

static func barra(color: Color, ancho: float = 200.0, alto: float = 10.0, maximo: float = 100.0) -> ProgressBar:
	var b := ProgressBar.new(); b.custom_minimum_size = Vector2(ancho, alto); b.max_value = maximo; b.show_percentage = false
	var f := StyleBoxFlat.new(); f.bg_color = color; f.set_corner_radius_all(999)
	var fondo := StyleBoxFlat.new(); fondo.bg_color = Color(1, 1, 1, 0.1); fondo.set_corner_radius_all(999)
	b.add_theme_stylebox_override("fill", f); b.add_theme_stylebox_override("background", fondo)
	return b
