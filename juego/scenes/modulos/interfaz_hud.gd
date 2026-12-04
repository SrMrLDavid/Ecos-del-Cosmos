extends Node

# Entrada 021 — Interfaz transversal para avisos y paneles HUD.
# Extraido del anfitrion 3D para reducir responsabilidades sin cambiar las llamadas
# historicas de los modulos. El anfitrion conserva wrappers compatibles.

var id_modulo: String = "interfaz_hud"
var host: Node = null


func iniciar(h: Node) -> void:
	host = h


func mostrar_aviso(texto: String, duracion: float = 3.5) -> void:
	if not is_instance_valid(host):
		return
	var etiqueta := host.get("etiqueta_aviso") as Label
	if etiqueta == null:
		return
	etiqueta.text = texto
	var es_riesgo: bool = texto.contains("CRUJIDO") or texto.contains("DERRUMBE") or texto.contains("ceder")
	etiqueta.add_theme_color_override("font_color", Color("#ffd166") if es_riesgo else Color("#f4f8ff"))
	etiqueta.visible = true
	host.set("aviso_restante", duracion)
	print("AVISO: ", texto)


func crear_panel_hud(ancla: String) -> Label:
	if not is_instance_valid(host):
		return null
	var capa := host.get("capa_ui") as CanvasLayer
	if capa == null:
		push_warning("INTERFAZ HUD: la capa UI del anfitrion no esta disponible.")
		return null
	var panel := PanelContainer.new()
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var etiqueta := Label.new()
	etiqueta.add_theme_font_size_override("font_size", 13)
	etiqueta.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(etiqueta)
	match ancla:
		"der_arriba":
			panel.anchor_left = 1.0
			panel.anchor_right = 1.0
			panel.anchor_top = 0.0
			panel.anchor_bottom = 0.0
			panel.offset_left = -14.0
			panel.offset_right = -14.0
			panel.offset_top = 14.0
			panel.offset_bottom = 14.0
			panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
			panel.grow_vertical = Control.GROW_DIRECTION_END
		"der_abajo":
			panel.anchor_left = 1.0
			panel.anchor_right = 1.0
			panel.anchor_top = 1.0
			panel.anchor_bottom = 1.0
			panel.offset_left = -14.0
			panel.offset_right = -14.0
			panel.offset_top = -14.0
			panel.offset_bottom = -14.0
			panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
			panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
		_:
			panel.anchor_left = 0.0
			panel.anchor_right = 0.0
			panel.anchor_top = 1.0
			panel.anchor_bottom = 1.0
			panel.offset_left = 14.0
			panel.offset_right = 14.0
			panel.offset_top = -14.0
			panel.offset_bottom = -14.0
			panel.grow_horizontal = Control.GROW_DIRECTION_END
			panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	capa.add_child(panel)
	return etiqueta


func texto_depuracion() -> String:
	return "interfaz_hud: activa"
