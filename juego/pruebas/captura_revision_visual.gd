extends SceneTree
## Capturas renderizadas para revisión interna. No sustituyen las pruebas físicas del PO.
## Ejecutar con un display (Xvfb) y renderer gl_compatibility, no con --headless.

var fallos := 0
var salida := ""

func _initialize() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var raiz := OS.get_environment("GITHUB_WORKSPACE")
	if raiz.is_empty():
		raiz = ProjectSettings.globalize_path("res://..")
	salida = raiz.path_join("artifacts/visual-review")
	var mkdir_err := DirAccess.make_dir_recursive_absolute(salida)
	if mkdir_err != OK and mkdir_err != ERR_ALREADY_EXISTS:
		push_error("No se pudo crear la carpeta de capturas: %s" % mkdir_err)
		quit(1)
		return

	DisplayServer.window_set_size(Vector2i(1280, 720))
	root.size = Vector2i(1280, 720)
	await _esperar(8)

	# Menú y su criatura decorativa: dejar terminar todas las etapas asíncronas del fondo.
	var escena_menu := load("res://escenas/menu.tscn") as PackedScene
	if escena_menu == null:
		push_error("No se pudo cargar menu.tscn")
		quit(1)
		return
	var menu := escena_menu.instantiate()
	root.add_child(menu)
	await _esperar(220)
	var criatura_menu: Node3D = menu.get("criatura") as Node3D
	if not is_instance_valid(criatura_menu):
		push_error("La criatura decorativa del menú no terminó de aparecer antes de la captura")
		fallos += 1
	else:
		print("MENU_DECORATIVO_OK: criatura presente")
	_guardar("01-menu-principal")

	menu.call("_ir", "opciones")
	await _esperar(50)
	_guardar("02-menu-opciones-superior")
	var panel_opciones: Control = menu.get("panel_opc")
	var desplazamiento := panel_opciones.find_child("OpcionesDesplazables", true, false) as ScrollContainer
	if desplazamiento == null:
		push_error("No se encontró el ScrollContainer de Opciones")
		fallos += 1
	else:
		var barra := desplazamiento.get_v_scroll_bar()
		desplazamiento.scroll_vertical = int(barra.max_value)
		await _esperar(30)
		_guardar("03-menu-opciones-sonido")
	menu.free()
	await _esperar(3)

	# Protocélula con semilla reproducible.
	Partidas.carpeta = "user://captura_revision_visual/"
	Partidas.preparado = false
	Partidas.preparar()
	Partida.semilla = 731
	Partida.etapa = "protocelula"
	Partida.completadas = []
	Partida.pulsos = 0
	Partida.mejoras = []
	Partida.adn = 0
	Partida.macro = Vector3.ZERO
	var escena_origen := load("res://escenas/origen.tscn") as PackedScene
	if escena_origen == null:
		push_error("No se pudo cargar origen.tscn")
		await _liberar_audio()
		quit(1)
		return
	var origen := escena_origen.instantiate()
	root.add_child(origen)
	await _esperar(100)

	var aviso := origen.get("l_aviso") as Label
	if aviso == null:
		push_error("No se encontró el aviso de la protocélula")
		fallos += 1
	else:
		var rect_aviso := aviso.get_global_rect()
		if rect_aviso.position.x < 0.0 or rect_aviso.end.x > 1280.0:
			push_error("El aviso excede el ancho de la vista: %s" % rect_aviso)
			fallos += 1
	var subir: CanvasItem = origen.get("b_sube")
	var bajar: CanvasItem = origen.get("b_baja")
	if (subir != null and subir.visible) or (bajar != null and bajar.visible):
		push_error("Las flechas táctiles no deben aparecer en modo teclado/ratón")
		fallos += 1
	_guardar("04-protocelula-teclado")

	# La consola global debe aparecer sobre una etapa compatible y adaptarse al mismo viewport.
	var admin := root.get_node_or_null("ConsolaAdmin")
	if admin == null:
		push_error("No se encontró el autoload ConsolaAdmin")
		fallos += 1
	else:
		var boton_admin := admin.get("boton") as Button
		if boton_admin == null or not boton_admin.visible:
			push_error("El botón Admin no apareció en la etapa protocelular")
			fallos += 1
		admin.call("_alternar_panel")
		await _esperar(5)
		_guardar("05-admin-acceso")
		admin.call("_validar_clave", "10127921")
		var panel_admin := admin.get("panel") as Control
		if panel_admin == null or not bool(admin.get("desbloqueada")):
			push_error("La clave de prueba no desbloqueó la consola")
			fallos += 1
		else:
			panel_admin.visible = true
			await _esperar(5)
			_guardar("06-admin-consola")
			panel_admin.visible = false

	# Cambio deliberado de dispositivo para comprobar la presentación táctil.
	var detector := root.get_node_or_null("DetectorEntrada")
	if is_instance_valid(detector):
		var toque := InputEventScreenTouch.new()
		toque.device = 0
		toque.pressed = true
		detector.call("registrar_evento", toque)
		await _esperar(12)
		if subir == null or bajar == null or not subir.visible or not bajar.visible:
			push_error("Las flechas táctiles no aparecieron al pasar a modo táctil")
			fallos += 1
		_guardar("07-protocelula-tactil")
	else:
		push_error("No se encontró DetectorEntrada para la captura táctil")
		fallos += 1

	var pausa: Pausa = origen.get("pausa") as Pausa
	if pausa != null:
		pausa.alternar()
		await _esperar(8)
		_guardar("08-pausa")
	else:
		push_error("La escena no expone el nodo Pausa para la captura")
		fallos += 1
	paused = false
	origen.free()
	await _esperar(3)
	await _liberar_audio()
	print("CAPTURAS: 8 previstas; fallos=", fallos)
	quit(1 if fallos > 0 else 0)

func _esperar(fotogramas: int) -> void:
	for _i in fotogramas:
		await process_frame
	await RenderingServer.frame_post_draw

func _guardar(nombre: String) -> void:
	var imagen := root.get_texture().get_image()
	if imagen == null or imagen.is_empty() or imagen.get_width() != 1280 or imagen.get_height() != 720:
		push_error("Captura vacía o con tamaño incorrecto: %s" % nombre)
		fallos += 1
		return
	var claros := 0
	for y in range(20, imagen.get_height(), 48):
		for x in range(20, imagen.get_width(), 48):
			if imagen.get_pixel(x, y).get_luminance() > 0.025:
				claros += 1
	if claros < 20:
		push_error("La captura parece vacía o negra: %s" % nombre)
		fallos += 1
		return
	var ruta := salida.path_join(nombre + ".png")
	var error := imagen.save_png(ruta)
	if error != OK:
		push_error("No se pudo guardar %s (error %s)" % [ruta, error])
		fallos += 1
	else:
		print("CAPTURA_OK: ", ruta, " · ", imagen.get_width(), "x", imagen.get_height())

func _liberar_audio() -> void:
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
		await create_timer(0.45).timeout
		if nodo.is_inside_tree():
			nodo.queue_free()
			await process_frame
			await process_frame
		else:
			nodo.free()
	Sonido._nodo = null
	Sonido._cache_efectos.clear()
	Sonido._cache_amb.clear()
	Sonido._ultimo_ms.clear()
