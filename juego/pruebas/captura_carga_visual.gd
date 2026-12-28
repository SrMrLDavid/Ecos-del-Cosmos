extends SceneTree
## Capturas de revisión visual de 010A.4: pantalla de carga y los cuatro dioramas.
## Se ejecuta con Xvfb y renderizador Compatibility; los PNG son artefactos temporales de CI.

func _ruta_salida() -> String:
	var raiz := OS.get_environment("GITHUB_WORKSPACE")
	if raiz.is_empty():
		raiz = ProjectSettings.globalize_path("res://..")
	return raiz.path_join("artifacts/visual-review")

func _initialize() -> void:
	call_deferred("_ejecutar")

func _guardar(nombre: String) -> bool:
	var directorio := _ruta_salida()
	var error_dir := DirAccess.make_dir_recursive_absolute(directorio)
	if error_dir != OK and error_dir != ERR_ALREADY_EXISTS:
		push_error("No se pudo crear el directorio de capturas: %s" % error_dir)
		return false
	var imagen := root.get_texture().get_image()
	if imagen == null or imagen.is_empty() or imagen.get_width() != 1280 or imagen.get_height() != 720:
		push_error("El viewport no produjo una imagen 1280×720 válida para %s." % nombre)
		return false
	var ruta := directorio.path_join(nombre)
	var error := imagen.save_png(ruta)
	if error != OK:
		push_error("No se pudo guardar %s: %s" % [ruta, error])
		return false
	print("CAPTURA_OK ", ruta, " ", imagen.get_width(), "x", imagen.get_height())
	return true

func _ejecutar() -> void:
	DisplayServer.window_set_size(Vector2i(1280, 720))
	root.size = Vector2i(1280, 720)
	await process_frame
	Partida.semilla = 731
	# En un script de SceneTree el autoload no está disponible como identificador global;
	# se obtiene desde el árbol para no acoplar la prueba al compilador del script.
	var cargador := root.get_node_or_null("Cargador")
	if cargador == null:
		push_error("No se encontró el autoload Cargador.")
		quit(1)
		return
	cargador.set("destino", "res://escenas/menu.tscn")
	cargador.set("tipo_carga", "partida")
	var escena := load("res://escenas/carga.tscn") as PackedScene
	if escena == null:
		push_error("No se pudo cargar res://escenas/carga.tscn")
		quit(1)
		return
	var carga := escena.instantiate()
	root.add_child(carga)
	await create_timer(1.1).timeout
	var correcto := _guardar("carga_progreso_1280x720.png")
	var aviso := carga.get("panel_toca") as PanelContainer
	var texto_aviso := carga.get("l_toca") as Label
	var tarjeta := carga.get("panel_consejo") as Control
	var capa_a := carga.get("lam_a") as Control
	var capa_b := carga.get("lam_b") as Control
	if aviso == null or texto_aviso == null or tarjeta == null or capa_a == null or capa_b == null:
		push_error("Falta la etiqueta de continuación, la tarjeta o las capas del diorama.")
		correcto = false
	else:
		var superficie_aviso := aviso.get_theme_stylebox("panel") as StyleBoxTexture
		var capas_debajo_ui := capa_a.get_index() < aviso.get_index() and capa_b.get_index() < aviso.get_index() and is_equal_approx(aviso.modulate.a, 1.0)
		if superficie_aviso == null or aviso.offset_bottom >= tarjeta.offset_top or aviso.mouse_filter != Control.MOUSE_FILTER_IGNORE or not is_equal_approx(superficie_aviso.modulate_color.a, 1.0) or not capas_debajo_ui:
			push_error("El aviso requiere papel opaco y constante, separación, entrada no bloqueada y dioramas detrás de la UI.")
			correcto = false
		else:
			print("AVISO_CARGA_OK placa opaca, jerarquía visual y entrada no bloqueada")

	for i in 120:
		if bool(carga.get("listo")):
			break
		await create_timer(0.05).timeout
	correcto = _guardar("carga_lista_1280x720.png") and correcto

	var lamina := carga.get("lam_a") as Control
	var lamina_secundaria := carga.get("lam_b") as Control
	if lamina == null or lamina_secundaria == null:
		push_error("No se pudieron recuperar las dos capas del diorama.")
		correcto = false
	else:
		carga.set("t_lam", 0.0)
		lamina_secundaria.modulate.a = 0.0
		lamina.modulate.a = 1.0
		for indice in 4:
			lamina.set("idx", indice)
			lamina.set("semilla", 731 + indice * 7919)
			lamina.call("_preparar_detalles")
			lamina.set("t", 1.2)
			await process_frame
			await process_frame
			correcto = _guardar("diorama_%02d_1280x720.png" % indice) and correcto

	if is_instance_valid(Sonido):
		Sonido.musica("")
		var nodo_sonido = Sonido._nodo
		if is_instance_valid(nodo_sonido) and is_instance_valid(nodo_sonido.mus):
			nodo_sonido.mus.stop()
			nodo_sonido.mus.stream = null
	carga.free()
	quit(0 if correcto else 1)
