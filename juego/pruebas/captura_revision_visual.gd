extends SceneTree
## Capturas renderizadas para revisión interna. No sustituyen la inspección en los equipos del PO.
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

	var escena_menu := load("res://escenas/menu.tscn") as PackedScene
	if escena_menu == null:
		push_error("No se pudo cargar menu.tscn")
		quit(1)
		return
	var menu := escena_menu.instantiate()
	root.add_child(menu)
	await _esperar(100)
	_guardar("01-menu-principal")
	menu.call("_ir", "opciones")
	await _esperar(50)
	_guardar("02-menu-opciones")
	menu.free()
	await _esperar(3)

	# Fijar una semilla conocida para que la captura de la protocélula sea reproducible.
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
	_guardar("03-protocelula")
	var pausa: Pausa = origen.get("pausa") as Pausa
	if pausa != null:
		pausa.alternar()
		await _esperar(8)
		_guardar("04-pausa")
	else:
		push_error("La escena no expone el nodo Pausa para la captura")
		fallos += 1
	get_tree().paused = false
	origen.free()
	await _esperar(3)
	await _liberar_audio()
	print("CAPTURAS: ", 4 - fallos, " previstas; fallos=", fallos)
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
