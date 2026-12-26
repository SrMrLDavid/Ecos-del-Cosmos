extends SceneTree
## Capturas renderizadas del menú y opciones para revisión visual.
## Se ejecuta con una ventana X11 virtual y renderizador OpenGL Compatibility.
## Las imágenes son artefactos temporales de CI; no se incorporan al repositorio.

const RUTA_CAPTURAS := "res://capturas"

func _initialize() -> void:
	call_deferred("_ejecutar")

func _guardar_captura(nombre: String) -> bool:
	var directorio := ProjectSettings.globalize_path(RUTA_CAPTURAS)
	var error_dir := DirAccess.make_dir_recursive_absolute(directorio)
	if error_dir != OK and error_dir != ERR_ALREADY_EXISTS:
		push_error("No se pudo crear el directorio de capturas: %s" % error_dir)
		return false
	var imagen := root.get_texture().get_image()
	if imagen == null or imagen.is_empty():
		push_error("El viewport no produjo una imagen para %s." % nombre)
		return false
	var ruta := directorio.path_join(nombre)
	var error := imagen.save_png(ruta)
	if error != OK:
		push_error("No se pudo guardar %s: %s" % [ruta, error])
		return false
	print("CAPTURA_OK ", ruta, " ", imagen.get_width(), "x", imagen.get_height())
	return true

func _ejecutar() -> void:
	root.size = Vector2i(1280, 720)
	var escena := load("res://escenas/menu.tscn") as PackedScene
	if escena == null:
		push_error("No se pudo cargar res://escenas/menu.tscn")
		quit(1)
		return

	var menu := escena.instantiate()
	root.add_child(menu)
	# Deja terminar las etapas progresivas del fondo, la criatura y las animaciones.
	await create_timer(4.2).timeout
	var correcto := _guardar_captura("menu_1280x720.png")

	menu.call("_ir", "opciones")
	await create_timer(0.8).timeout
	correcto = _guardar_captura("opciones_1280x720.png") and correcto

	# Limpieza explícita para no dejar música ni nodos vivos al cerrar el proceso.
	if is_instance_valid(Sonido):
		Sonido.musica("")
		var nodo_sonido = Sonido._nodo
		if is_instance_valid(nodo_sonido) and is_instance_valid(nodo_sonido.mus):
			nodo_sonido.mus.stop()
			nodo_sonido.mus.stream = null
	menu.free()
	quit(0 if correcto else 1)
