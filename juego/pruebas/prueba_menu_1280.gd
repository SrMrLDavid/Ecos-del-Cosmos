extends SceneTree
## Regresión visual estructural del menú en 1280×720.
## No sustituye una captura ni la inspección visual del PO.

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _hay_reproductores_activos() -> bool:
	var nodo = Sonido._nodo
	if not is_instance_valid(nodo):
		return false
	for reproductor in nodo.voces:
		if is_instance_valid(reproductor) and reproductor.playing:
			return true
	for reproductor in nodo.amb:
		if is_instance_valid(reproductor) and reproductor.playing:
			return true
	if is_instance_valid(nodo.mus) and nodo.mus.playing:
		return true
	return false

func _liberar_audio_de_prueba() -> void:
	# Pide el cierre por el mismo camino de fundido que usa el juego normal.
	Sonido.ambiente("")
	Sonido.musica("")
	var espera := 0.0
	while _hay_reproductores_activos() and espera < 3.0:
		await create_timer(0.1).timeout
		espera += 0.1
	var nodo = Sonido._nodo
	if is_instance_valid(nodo):
		for reproductor in nodo.voces:
			if is_instance_valid(reproductor):
				reproductor.stop()
				reproductor.stream = null
		for reproductor in nodo.amb:
			if is_instance_valid(reproductor):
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


func _initialize() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	root.size = Vector2i(1280, 720)
	var codigo_menu := FileAccess.get_file_as_string("res://scripts/vista/menu.gd")
	comprobar(not codigo_menu.contains('Sonido.efecto("pulso"'),
		"el menú no dispara automáticamente el pulso sintético")
	comprobar(not codigo_menu.contains('Sonido.efecto("ui_click"'),
		"el menú no reproduce el click electrónico genérico")
	var escena := load("res://escenas/menu.tscn") as PackedScene
	comprobar(escena != null, "la escena de menú se carga")
	if escena == null:
		quit(1)
		return
	var menu := escena.instantiate()
	root.add_child(menu)
	await process_frame
	await process_frame

	var columna := menu.get("columna") as Control
	var pie := menu.get("l_version") as Control
	comprobar(columna != null and pie != null, "menú y pie de versión disponibles")
	var panel_opciones := menu.get("panel_opc") as PanelContainer
	var estilo_opciones := panel_opciones.get_theme_stylebox("panel") as StyleBoxTexture if panel_opciones != null else null
	comprobar(
		estilo_opciones != null and is_equal_approx(estilo_opciones.modulate_color.a, 1.0),
		"el panel de Opciones es completamente opaco"
	)
	if columna != null and pie != null:
		var alto := columna.get_combined_minimum_size().y * columna.scale.y
		var limite_inferior := columna.position.y + alto
		var pie_superior := pie.get_global_rect().position.y
		comprobar(limite_inferior + 4.0 <= pie_superior,
			"la columna del menú no invade el pie a 1280×720 (%.1f / %.1f)" % [limite_inferior, pie_superior])

	var hay_salir := false
	for hijo in columna.get_children():
		if hijo is Button and hijo.text == "Salir":
			hay_salir = true
	comprobar(hay_salir, "el botón Salir existe en la versión de escritorio")

	var logo := menu.get("logo_b") as Label
	var material := logo.material as ShaderMaterial if logo != null else null
	var codigo_shader := material.shader.code if material != null and material.shader != null else ""
	comprobar(codigo_shader.contains("0.66, 0.31, 0.20"), "el logotipo usa la paleta arcilla/terracota")
	comprobar(not codigo_shader.contains("0.3, 0.95, 0.95"), "el logotipo no conserva el degradado turquesa neón")

	menu.call("_et_criatura")
	await process_frame
	var criatura := menu.get("criatura") as Criatura
	comprobar(criatura != null, "la célula decorativa del menú se crea")
	if criatura != null:
		var partes_genoma: Array = criatura.genoma.get("partes", [])
		var crecimiento_flagelo := float(partes_genoma[0].get("crec", 1.0)) if not partes_genoma.is_empty() else -1.0
		var crecimiento_actual: Dictionary = criatura.get("_crec")
		comprobar(absf(crecimiento_flagelo - 0.35) < 0.001,
			"el genoma decorativo conserva un flagelo corto")
		comprobar(absf(float(crecimiento_actual.get("flagelo", -1.0)) - 0.35) < 0.001,
			"la criatura respeta el crecimiento inicial definido para su flagelo")
		var escala_celula := criatura.global_transform.basis.get_scale()
		comprobar(absf(escala_celula.x - 1.15) < 0.02,
			"la célula decorativa usa una escala contenida para no dominar el menú")
		var tiempo_menu := float(menu.get("t"))
		var y_esperada := sin(tiempo_menu * 0.53) * 0.9 - 0.35
		comprobar(absf(criatura.global_position.y - y_esperada) < 0.04,
			"la trayectoria baja la célula para mantener el flagelo dentro del encuadre")
	if criatura != null:
		comprobar(criatura.mat_cuerpo.roughness >= 0.7, "la membrana decorativa tiene acabado mate")
		comprobar(criatura.mat_cuerpo.metallic_specular <= 0.1, "la membrana decorativa evita el brillo metálico")
		comprobar(criatura.mat_cuerpo.rim <= 0.15, "la membrana decorativa evita un contorno luminoso excesivo")
		comprobar(criatura.mat_cuerpo.albedo_color.a >= 0.99, "la membrana del cuerpo evita transparencia cristalina")
		comprobar(criatura.mat_fino.albedo_color.a >= 0.9 and criatura.mat_fino.roughness >= 0.75,
			"los apéndices conservan un acabado orgánico mate")
		comprobar(criatura.mat_cuerpo.albedo_color.r > criatura.mat_cuerpo.albedo_color.b,
			"la membrana decorativa usa una paleta cálida")

	print("Fallos: ", fallos)
	# El menú inicia música ambiental: detener y soltar el stream para que el test no deje playback activo.
	Sonido.musica("")
	var nodo_sonido = Sonido._nodo
	if is_instance_valid(nodo_sonido) and is_instance_valid(nodo_sonido.mus):
		nodo_sonido.mus.stop()
		nodo_sonido.mus.stream = null
	# Liberación inmediata: evita que la escena y su criatura decorativa sobrevivan al cierre del test.
	menu.free()
	menu = null
	escena = null
	columna = null
	pie = null
	logo = null
	material = null
	criatura = null
	await process_frame
	await _liberar_audio_de_prueba()
	quit(1 if fallos > 0 else 0)
