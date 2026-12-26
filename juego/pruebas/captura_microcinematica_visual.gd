extends SceneTree
## Revisión renderizada del acontecimiento real de primera división en la protocélula.
## Simula el estado posterior a una división válida y usa el mismo integrador/UI del juego.

var fallos := 0
var salida := ""

func _initialize() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	DisplayServer.window_set_size(Vector2i(1280, 720))
	root.size = Vector2i(1280, 720)
	# El arranque normal (aviso.gd) retira el velo opaco del autoload Cargador.
	# Estas capturas abren la escena directamente, así que reproducen ese mismo estado.
	var cargador := root.get_node_or_null("Cargador")
	if is_instance_valid(cargador):
		var velo := cargador.get("velo") as ColorRect
		if is_instance_valid(velo):
			velo.color.a = 0.0
		else:
			push_error("No se encontró el velo de Cargador para mostrar la escena.")
			fallos += 1
	else:
		push_error("No se encontró el autoload Cargador en el árbol de pruebas.")
		fallos += 1
	await _esperar(8)
	salida = _ruta_salida()
	var error_dir := DirAccess.make_dir_recursive_absolute(salida)
	if error_dir != OK and error_dir != ERR_ALREADY_EXISTS:
		push_error("No se pudo crear la carpeta de revisión: %s" % error_dir)
		quit(1)
		return

	Partidas.carpeta = "user://captura_microcinematica_visual/"
	Partidas.preparado = false
	Partidas.preparar()
	Partida.semilla = 731
	Partida.etapa = "protocelula"
	Partida.completadas = []
	Partida.pulsos = 0
	Partida.mejoras = []
	Partida.adn = 0
	Partida.macro = Vector3.ZERO

	var packed := load("res://escenas/origen.tscn") as PackedScene
	if packed == null:
		push_error("No se pudo cargar la escena de protocélula.")
		quit(1)
		return
	var escena := packed.instantiate()
	root.add_child(escena)
	await _esperar(100)

	var detector := root.get_node_or_null("DetectorEntrada")
	if is_instance_valid(detector):
		var toque := InputEventScreenTouch.new()
		toque.device = 0
		toque.pressed = true
		detector.call("registrar_evento", toque)
		await _esperar(8)
	else:
		push_error("No se encontró DetectorEntrada.")
		fallos += 1

	var simulacion := escena.get("sim") as SimCelula
	var camara := escena.get("camara") as Camera3D
	var pausa := escena.get("pausa") as Pausa
	var micro := escena.get("microcinematica") as Microcinematica
	var subir := escena.get("b_sube") as CanvasItem
	var bajar := escena.get("b_baja") as CanvasItem
	var accion := escena.get("b_accion") as CanvasItem
	var ayuda := escena.get("tarjeta_ayuda_entrada") as CanvasItem
	if not is_instance_valid(simulacion) or not is_instance_valid(camara) or not is_instance_valid(pausa) or not is_instance_valid(micro):
		push_error("La escena no expone simulación, cámara, pausa y gestor de microcinemática.")
		fallos += 1
		await _limpiar(escena)
		quit(1)
		return

	var controls := [subir, bajar, accion, ayuda]
	var camara_original := camara.global_transform
	var fov_original := camara.fov

	_guardar("micro_00_protocelula_tactil")

	# Preparación determinista equivalente al estado que deja SimCelula.dividir().
	# En la escena real, _accion() oculta el botón después de dividir con éxito.
	simulacion.divisiones = 1
	escena.call("_hijas")
	if is_instance_valid(accion):
		accion.visible = false
	var visibilidad_anterior: Array[bool] = []
	for control in controls:
		visibilidad_anterior.append(is_instance_valid(control) and control.visible)
	var pausa_visible_antes := pausa.boton_pausa.visible
	var hijas: Array = escena.get("hijas_nodos")
	if hijas.size() != 2 or not is_instance_valid(hijas[0]) or not is_instance_valid(hijas[1]):
		push_error("No se pudieron crear las dos células hijas para la revisión.")
		fallos += 1
		await _limpiar(escena)
		quit(1)
		return
	var foco: Vector3 = (hijas[0].global_position + hijas[1].global_position) * 0.5
	var distancia_original := camara.global_position.distance_to(foco)
	Microcinematica.limpiar_vistas_sesion()
	var integracion := escena.get("integracion_microcinematica") as MicrocinematicaDivision
	var aviso := escena.get("l_aviso") as CanvasItem
	var joy := escena.get("circulo_joy") as CanvasItem
	var tactil_estado = escena.get("tactil")
	var controls_tipados: Array[CanvasItem] = [subir, bajar, accion, ayuda]
	var inicio_aceptado := integracion.iniciar_primera_division(
		simulacion,
		bool(escena.get("captura")),
		hijas,
		camara,
		Callable(escena, "_actualizar_visual_hijas"),
		pausa.boton_pausa,
		aviso,
		controls_tipados,
		joy,
		bool(tactil_estado.get("activo")) if tactil_estado != null else false
	)
	print("MICRO_DIAGNOSTICO inicio=", inicio_aceptado,
		" divisiones=", simulacion.divisiones,
		" captura=", bool(escena.get("captura")),
		" pausado=", paused,
		" camara_valida=", is_instance_valid(camara),
		" distancia_foco=", distancia_original,
		" integracion=", is_instance_valid(integracion),
		" micro_activa=", micro.activa,
		" micro_visible=", micro.visible)
	await _esperar(3)

	if not inicio_aceptado or not micro.activa:
		push_error("La primera división no inició el overlay cinematográfico.")
		fallos += 1
	else:
		if pausa.boton_pausa.visible:
			push_error("El botón de pausa no se ocultó durante la microcinemática.")
			fallos += 1
		for control in controls:
			if is_instance_valid(control) and control.visible:
				push_error("Un control de la protocélula permaneció visible durante la microcinemática.")
				fallos += 1

		# Espera por tiempo del motor, no por cantidad fija de cuadros:
		# llvmpipe puede tardar mucho más en presentar cada cuadro que un dispositivo real.
		await create_timer(0.30).timeout
		await RenderingServer.frame_post_draw
		_guardar("micro_01_primera_division_entrada")
		await create_timer(0.85).timeout
		await RenderingServer.frame_post_draw
		_guardar("micro_02_primera_division_acercamiento")

		var distancia_durante := camara.global_position.distance_to(foco)
		if distancia_durante >= distancia_original:
			push_error("La cámara no se acercó durante el momento de descubrimiento.")
			fallos += 1
		if not micro.visible:
			push_error("El panel de descubrimiento no está visible.")
			fallos += 1

		micro.omitir()
		await _esperar(3)
		if micro.activa or micro.visible:
			push_error("Omitir no cerró el momento.")
			fallos += 1
		if not camara.global_transform.is_equal_approx(camara_original) or not is_equal_approx(camara.fov, fov_original):
			push_error("Omitir no restauró exactamente la cámara.")
			fallos += 1
		if pausa.boton_pausa.visible != pausa_visible_antes:
			push_error("El botón de pausa no recuperó su visibilidad anterior.")
			fallos += 1
		for i in controls.size():
			var control: CanvasItem = controls[i]
			if is_instance_valid(control) and control.visible != visibilidad_anterior[i]:
				push_error("Un control no recuperó su visibilidad anterior: índice %d." % i)
				fallos += 1
		_guardar("micro_03_interfaz_restaurada_tras_omitir")

	await _limpiar(escena)
	Microcinematica.limpiar_vistas_sesion()
	print("RESULTADO microcinematica_visual fallos=", fallos)
	quit(1 if fallos > 0 else 0)

func _ruta_salida() -> String:
	var raiz := OS.get_environment("GITHUB_WORKSPACE")
	if raiz.is_empty():
		raiz = ProjectSettings.globalize_path("res://..")
	return raiz.path_join("artifacts/visual-review")

func _esperar(fotogramas: int) -> void:
	for _i in fotogramas:
		await process_frame
	await RenderingServer.frame_post_draw

func _guardar(nombre: String) -> void:
	var imagen := root.get_texture().get_image()
	if imagen == null or imagen.is_empty() or imagen.get_width() != 1280 or imagen.get_height() != 720:
		push_error("Captura vacía o de tamaño incorrecto: %s" % nombre)
		fallos += 1
		return
	var puntos_visibles := 0
	for y in range(20, imagen.get_height(), 48):
		for x in range(20, imagen.get_width(), 48):
			if imagen.get_pixel(x, y).get_luminance() > 0.025:
				puntos_visibles += 1
	if puntos_visibles < 20:
		push_error("La captura de microcinemática parece negra: %s." % nombre)
		fallos += 1
		return
	var ruta := salida.path_join(nombre + ".png")
	var error := imagen.save_png(ruta)
	if error != OK:
		push_error("No se pudo guardar %s (error %s)" % [ruta, error])
		fallos += 1
	else:
		print("CAPTURA_MICROCINEMATICA_OK: ", ruta)

func _limpiar(escena: Node) -> void:
	if is_instance_valid(escena):
		escena.queue_free()
		await process_frame
		await process_frame
	Sonido.ambiente("")
	Sonido.musica("")
	var nodo = Sonido._nodo
	if is_instance_valid(nodo):
		for reproductor in nodo.voces:
			reproductor.stop()
			reproductor.stream = null
		for reproductor in nodo.amb:
			reproductor.stop()
			reproductor.stream = null
		if is_instance_valid(nodo.mus):
			nodo.mus.stop()
			nodo.mus.stream = null
		nodo.queue_free()
		await process_frame
		await process_frame
	Sonido._nodo = null
	Sonido._cache_efectos.clear()
	Sonido._cache_amb.clear()
	Sonido._ultimo_ms.clear()
