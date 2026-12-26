class_name Pausa
extends CanvasLayer
## Menú de pausa reutilizable para cualquier escena de juego.
## Uso: add_child(Pausa.new()). Botón ⏸ arriba al centro, Esc o "atrás" de Android.
## Congela el árbol (get_tree().paused); este nodo sigue activo (PROCESS_MODE_ALWAYS).

signal reanudado
var panel: PanelContainer
var boton_pausa: Button
var l_calidad: Label
var l_entrada: Label
var detector_entrada: Node
var l_fps: Label

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	layer = 50
	Entrada.al_atras = _atras      # botón atrás de Android: abre o cierra la pausa
	boton_pausa = TemaHud.boton("⏸", 24, true)
	boton_pausa.set_anchors_preset(Control.PRESET_CENTER_TOP)
	boton_pausa.offset_left = -32; boton_pausa.offset_right = 32; boton_pausa.offset_top = 12; boton_pausa.offset_bottom = 76
	boton_pausa.pressed.connect(alternar); add_child(boton_pausa)
	panel = TemaHud.panel(0.98); TemaHud.centrar(panel, 620)
	var desplazamiento := ScrollContainer.new()
	desplazamiento.name = "PausaDesplazable"
	desplazamiento.custom_minimum_size = Vector2(0, 340)
	desplazamiento.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desplazamiento.size_flags_vertical = Control.SIZE_EXPAND_FILL
	desplazamiento.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(desplazamiento)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	desplazamiento.add_child(v)
	v.add_child(TemaHud.insignia("ESTADO DE LA SESIÓN", "agua"))
	var t := TemaHud.etiqueta("En pausa", 32, TemaHud.ACENTO)
	t.add_theme_font_override("font", TemaHud.fuente())
	v.add_child(t)
	v.add_child(TemaHud.etiqueta(Version.texto(), 12, TemaHud.TENUE))
	l_entrada = TemaHud.etiqueta("", 12, TemaHud.TENUE)
	v.add_child(l_entrada)
	detector_entrada = get_node_or_null("/root/DetectorEntrada")
	if is_instance_valid(detector_entrada):
		detector_entrada.connect("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada"))
	_actualizar_modo_entrada()
	var br := TemaHud.boton("Reanudar", 24)
	br.pressed.connect(alternar)
	v.add_child(br)
	l_calidad = TemaHud.etiqueta("", 16, TemaHud.TINTA)
	v.add_child(TemaHud.tarjeta_de_contenido(l_calidad, "papel", 12))
	v.add_child(TemaHud.separador(0.28))
	var bq := TemaHud.boton("Cambiar calidad gráfica", 18)
	bq.pressed.connect(func():
		var orden := ["auto", "baja", "media", "alta"]
		Ajustes.calidad = orden[(orden.find(Ajustes.calidad) + 1) % orden.size()]
		Ajustes.guardar(); _refrescar())
	v.add_child(bq)

	# La pausa ofrece los mismos cuatro buses que la pantalla Opciones.
	var sonido := VBoxContainer.new()
	sonido.add_theme_constant_override("separation", 6)
	sonido.add_child(TemaHud.insignia("SONIDO", "papel"))
	sonido.add_child(_deslizador("General", Ajustes.maestro, func(x: float): Ajustes.maestro = x; Ajustes.aplicar_volumen()))
	sonido.add_child(_deslizador("Música", Ajustes.musica, func(x: float): Ajustes.musica = x; Ajustes.aplicar_volumen()))
	sonido.add_child(_deslizador("Ambiente", Ajustes.ambiente, func(x: float): Ajustes.ambiente = x; Ajustes.aplicar_volumen()))
	sonido.add_child(_deslizador("Efectos", Ajustes.efectos, func(x: float): Ajustes.efectos = x; Ajustes.aplicar_volumen()))
	v.add_child(TemaHud.tarjeta_de_contenido(sonido, "papel", 12, 0.98))

	var bm := TemaHud.boton("Guardar y volver al menú", 20)
	bm.pressed.connect(_guardar_y_volver_menu)
	v.add_child(bm)
	var bf := CheckButton.new(); bf.text = "Mostrar rendimiento (FPS y memoria)"; bf.button_pressed = Ajustes.mostrar_fps
	bf.add_theme_font_size_override("font_size", 18)
	TemaHud.aplicar_casilla(bf)
	bf.toggled.connect(func(on: bool): Ajustes.mostrar_fps = on; Ajustes.guardar()); v.add_child(bf)
	panel.visible = false; add_child(panel); _refrescar()
	TemaHud.ajustar_toque(self, get_viewport())
	TemaHud.encajar_siempre(panel, get_viewport())
	l_fps = TemaHud.etiqueta("", 14, Color(0.7, 1.0, 0.7)); l_fps.position = Vector2(16, 110); l_fps.mouse_filter = Control.MOUSE_FILTER_IGNORE; add_child(l_fps)


func _guardar_y_volver_menu() -> void:
	Ajustes.guardar()
	Partida.guardar_ahora() or Partida.guardar()
	get_tree().paused = false

	# El autoload existe en el juego real; en pruebas SceneTree aisladas puede no estar registrado.
	var cargador := get_node_or_null("/root/Cargador")
	if cargador != null and cargador.has_method("ir_a"):
		cargador.call("ir_a", "res://escenas/menu.tscn", false)
	else:
		push_warning("Pausa: no se encontró /root/Cargador para regresar al menú.")

func _deslizador(nombre: String, valor: float, cambio: Callable) -> Control:
	var f := HBoxContainer.new(); f.add_theme_constant_override("separation", 14)
	var l := TemaHud.etiqueta(nombre, 18); l.custom_minimum_size = Vector2(110, 0); f.add_child(l)
	var s := HSlider.new(); s.min_value = 0.0; s.max_value = 1.0; s.step = 0.05; s.value = valor
	s.custom_minimum_size = Vector2(400, 30); s.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	TemaHud.aplicar_deslizador(s)
	s.value_changed.connect(cambio); f.add_child(s); return f

func _refrescar() -> void:
	var n := ["Baja", "Media", "Alta"]
	l_calidad.text = "Calidad: %s (en uso: %s). El cambio completo se aplica al reentrar a la escena." % [Ajustes.calidad, n[Ajustes.nivel()]]

func _process(_d: float) -> void:
	l_fps.visible = Ajustes.mostrar_fps
	if l_fps.visible:
		l_fps.text = "%d FPS · %.1f ms · memoria %.0f MB · objetos %d · llamadas de dibujo %d" % [Engine.get_frames_per_second(),
			1000.0 / maxf(Engine.get_frames_per_second(), 1.0), OS.get_static_memory_usage() / 1048576.0,
			int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT)), int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))]

func _atras() -> bool:
	alternar(); return true

func alternar() -> void:
	var p := not get_tree().paused
	get_tree().paused = p; panel.visible = p; boton_pausa.visible = not p
	Eventos.emitir(Eventos.PAUSA_CAMBIADA, {"pausada": p})
	Registro.volcar()
	if p: _refrescar()
	else: reanudado.emit()

func _unhandled_input(ev: InputEvent) -> void:
	if Entrada.es(ev, "pausa"):
		alternar(); get_viewport().set_input_as_handled()

func _exit_tree() -> void:
	if is_instance_valid(detector_entrada) and detector_entrada.is_connected("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada")):
		detector_entrada.disconnect("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada"))
	if Entrada.al_atras == _atras: Entrada.al_atras = Callable()
	if get_tree(): get_tree().paused = false

func _al_cambiar_modo_entrada(_modo: int, _dispositivo_id: int, _nombre: String) -> void:
	_actualizar_modo_entrada()

func _actualizar_modo_entrada() -> void:
	if not is_instance_valid(l_entrada):
		return
	l_entrada.text = "Entrada activa: %s · Atrás: %s" % [
		str(detector_entrada.call("modo_texto")) if is_instance_valid(detector_entrada) else "No detectada",
		str(detector_entrada.call("etiqueta_accion", "atras")) if is_instance_valid(detector_entrada) else "Atrás"
	]
