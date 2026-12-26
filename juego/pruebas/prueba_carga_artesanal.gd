extends SceneTree
## ORIGIN 001 — 010A.4: láminas de carga y progreso real.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_carga_artesanal.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var script_lamina: Script = load("res://scripts/vista/carga_lamina.gd")
	var lamina := Control.new()
	lamina.set_script(script_lamina)
	lamina.set("semilla", 24122026)
	lamina.size = Vector2(1280, 720)
	root.add_child(lamina)
	await process_frame

	comprobar(lamina.get("_papel") != null and lamina.get("_madera") != null,
		"las láminas reutilizan texturas artesanales cacheadas")
	comprobar(lamina.get("_islas").size() == 4,
		"el planeta prepara cuatro masas continentales")
	comprobar(lamina.get("_crateres").size() == 9,
		"el planeta prepara cráteres deterministas")
	comprobar(lamina.get("_estrellas").size() >= 150,
		"la galaxia prepara su campo de estrellas una sola vez")
	comprobar(lamina.get("_microbios").size() == 6,
		"la lámina biológica prepara seis formas")
	comprobar(lamina.get("_granos").size() == 84,
		"el grano del diorama está cacheado")

	var estrellas_antes: Array = lamina.get("_estrellas").duplicate(true)
	var islas_antes: Array = lamina.get("_islas").duplicate(true)
	for indice in range(4):
		lamina.set("idx", indice)
		lamina.set("t", float(indice) * 0.7)
		lamina.queue_redraw()
		await process_frame
	comprobar(lamina.get("_estrellas") == estrellas_antes and lamina.get("_islas") == islas_antes,
		"cambiar y redibujar las cuatro láminas no vuelve a sortear la geometría")

	var segunda := Control.new()
	segunda.set_script(script_lamina)
	segunda.set("semilla", 24122026)
	segunda.size = Vector2(1280, 720)
	root.add_child(segunda)
	await process_frame
	var primera_estrella: Dictionary = lamina.get("_estrellas")[0]
	var segunda_estrella: Dictionary = segunda.get("_estrellas")[0]
	var primera_isla: PackedVector2Array = lamina.get("_islas")[0]
	var segunda_isla: PackedVector2Array = segunda.get("_islas")[0]
	comprobar(primera_estrella == segunda_estrella and primera_isla == segunda_isla,
		"la misma semilla reconstruye el mismo diseño de lámina")

	var otra_semilla := Control.new()
	otra_semilla.set_script(script_lamina)
	otra_semilla.set("semilla", 24122027)
	otra_semilla.size = Vector2(1280, 720)
	root.add_child(otra_semilla)
	await process_frame
	comprobar(lamina.get("_islas") != otra_semilla.get("_islas"),
		"una semilla distinta produce una geometría planetaria distinta")

	var script_carga: Script = load("res://scripts/vista/carga.gd")
	var carga_semillas := Control.new()
	carga_semillas.set_script(script_carga)
	var orden_a: Array = carga_semillas.call("_orden_determinista", 731)
	var orden_b: Array = carga_semillas.call("_orden_determinista", 731)
	comprobar(orden_a == orden_b and orden_a.size() == 4,
		"el orden de láminas es determinista para la misma semilla")
	comprobar(carga_semillas.call("_semilla_lamina", 731, 0) != carga_semillas.call("_semilla_lamina", 732, 0),
		"semillas de partida distintas generan variantes visuales distintas")
	comprobar(carga_semillas.call("_semilla_lamina", 731, 0) == 731
		and carga_semillas.call("_semilla_lamina", 731, 3) == 731 + 3 * 7919,
		"cada lámina deriva su semilla visual de la semilla de partida")

	var capa_saliente := Control.new()
	capa_saliente.set_script(script_lamina)
	capa_saliente.set("idx", 0)
	capa_saliente.set("semilla", 731)
	var capa_entrante := Control.new()
	capa_entrante.set_script(script_lamina)
	capa_entrante.set("idx", 1)
	capa_entrante.set("semilla", 731 + 7919)
	carga_semillas.set("semilla_visual", 731)
	carga_semillas.set("lam_a", capa_entrante)
	carga_semillas.set("lam_b", capa_saliente)
	carga_semillas.call("_preparar_lamina_entrante", 2)
	comprobar(int(capa_entrante.get("idx")) == 2
		and int(capa_entrante.get("semilla")) == 731 + 2 * 7919,
		"la capa transparente recibe el siguiente diorama y su semilla")
	comprobar(int(capa_saliente.get("idx")) == 0,
		"la capa que está saliendo conserva su imagen durante el fundido")

	comprobar(is_equal_approx(float(carga_semillas.call("_ancho_barra_progreso", 1280.0)), 840.0)
		and is_equal_approx(float(carga_semillas.call("_ancho_barra_progreso", 800.0)), 752.0)
		and is_equal_approx(float(carga_semillas.call("_ancho_barra_progreso", 360.0)), 312.0),
		"la barra se ajusta al ancho disponible y conserva márgenes laterales")

	var progreso_carga: float = carga_semillas.call(
		"_progreso_visible", 0.63, ResourceLoader.THREAD_LOAD_IN_PROGRESS, false
	)
	var progreso_preparacion: float = carga_semillas.call(
		"_progreso_visible", 1.0, ResourceLoader.THREAD_LOAD_LOADED, true
	)
	var progreso_listo: float = carga_semillas.call(
		"_progreso_visible", 1.0, ResourceLoader.THREAD_LOAD_LOADED, false
	)
	comprobar(is_equal_approx(progreso_carga, 0.63),
		"el progreso sigue el valor de ResourceLoader mientras carga")
	comprobar(is_equal_approx(progreso_preparacion, 0.94),
		"el progreso reserva el tramo final para precalentar la partida")
	comprobar(is_equal_approx(progreso_listo, 1.0),
		"el progreso llega al 100 % solo cuando terminan ambas tareas")

	var carga_script: Script = load("res://scripts/vista/carga.gd")
	var carga_error := Control.new()
	carga_error.set_script(carga_script)
	var titulo := Label.new()
	var categoria := Label.new()
	var texto := Label.new()
	var porcentaje := Label.new()
	var panel := PanelContainer.new()
	var panel_prompt := PanelContainer.new()
	var boton_error := Button.new()
	carga_error.set("panel_toca", panel_prompt)
	carga_error.set("l_titulo", titulo)
	carga_error.set("l_cat", categoria)
	carga_error.set("l_texto", texto)
	carga_error.set("l_pct", porcentaje)
	carga_error.set("panel_consejo", panel)
	carga_error.set("btn_fallo", boton_error)
	carga_error.set("tipo", "partida")
	carga_error.call("_mostrar_fallo_carga")
	comprobar(bool(carga_error.get("fallo")) and bool(carga_error.get("listo")),
		"un error de recurso detiene el progreso y evita que el juego espere indefinidamente")
	comprobar(boton_error.visible and boton_error.text == "Volver al menú",
		"un error al cargar una partida ofrece una salida segura")
	comprobar(texto.text.contains("no se ha reemplazado") and porcentaje.text == "—",
		"el error informa que la partida guardada se conserva")
	var texto_error := texto.text
	carga_error.call("_mostrar_fallo_carga")
	comprobar(texto.text == texto_error,
		"el mensaje de error no es sobrescrito por actualizaciones posteriores")

	var toque := InputEventScreenTouch.new()
	toque.pressed = true
	var raton := InputEventMouseButton.new()
	raton.pressed = true
	var tecla := InputEventKey.new()
	tecla.pressed = true
	var mando := InputEventJoypadButton.new()
	mando.pressed = true
	var evento_falso := InputEventJoypadButton.new()
	evento_falso.pressed = false
	comprobar(bool(carga_error.call("_es_entrada_para_continuar", toque))
		and bool(carga_error.call("_es_entrada_para_continuar", raton))
		and bool(carga_error.call("_es_entrada_para_continuar", tecla)),
		"la pantalla de carga permite continuar con toque, ratón y teclado")
	comprobar(bool(carga_error.call("_es_entrada_para_continuar", mando))
		and not bool(carga_error.call("_es_entrada_para_continuar", evento_falso)),
		"la pantalla de carga permite continuar con mando solo al pulsar un botón")

	var estado_cargado := ResourceLoader.THREAD_LOAD_LOADED
	var carga_parcial := float(carga_error.call("_progreso_visible", 0.62, estado_cargado, true))
	var carga_completa_con_hilo := float(carga_error.call("_progreso_visible", 1.0, estado_cargado, true))
	var carga_lista := float(carga_error.call("_progreso_visible", 0.62, estado_cargado, false))
	var carga_recurso := float(carga_error.call("_progreso_visible", 0.47, ResourceLoader.THREAD_LOAD_IN_PROGRESS, false))
	comprobar(is_equal_approx(carga_parcial, 0.62) and is_equal_approx(carga_recurso, 0.47),
		"el progreso refleja el avance real mientras el recurso está cargando")
	comprobar(is_equal_approx(carga_completa_con_hilo, 0.94),
		"el porcentaje no llega a 100 mientras el hilo de precalentamiento sigue activo")
	comprobar(is_equal_approx(carga_lista, 1.0),
		"el progreso llega a 100 solo cuando el recurso y el precalentamiento terminan")

	# Los controles asignados como propiedades no son hijos de carga_error: se liberan por separado.
	titulo.free()
	categoria.free()
	texto.free()
	porcentaje.free()
	panel.free()
	boton_error.free()
	capa_saliente.free()
	capa_entrante.free()
	carga_semillas.free()
	panel_prompt.free()
	carga_error.free()
	otra_semilla.queue_free()
	segunda.queue_free()
	lamina.queue_free()
	await process_frame
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
