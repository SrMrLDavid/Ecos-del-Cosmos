extends SceneTree
## ORIGIN 001 — 010A.5.2: sistema de microcinemáticas.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_microcinematica.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	Microcinematica.limpiar_vistas_sesion()

	var escenario := Node3D.new()
	root.add_child(escenario)
	var camara := Camera3D.new()
	camara.position = Vector3(0.0, 1.0, 8.0)
	camara.fov = 70.0
	escenario.add_child(camara)
	camara.look_at(Vector3.ZERO, Vector3.UP)
	await process_frame

	var transform_original := camara.global_transform
	var fov_original := camara.fov
	var distancia_original := camara.global_position.distance_to(Vector3.ZERO)

	var micro := Microcinematica.new()
	escenario.add_child(micro)
	micro.set_process(false)
	await process_frame

	comprobar(not micro.iniciar(
		"recurso_recogido",
		"Objeto recogido",
		"Esto no debe activar una escena automática.",
		camara,
		Vector3.ZERO
	), "un evento cotidiano no puede iniciar una microcinemática")

	Entrada.preparar()
	var cierres: Array = []
	micro.finalizada.connect(func(id: String, omitida: bool) -> void:
		cierres.append({"id": id, "omitida": omitida})
	)

	comprobar(micro.iniciar(
		"primera_division",
		"Una vida se divide",
		"De una protocélula surgen dos células hijas.",
		camara,
		Vector3.ZERO,
		5.4
	), "la primera división es un evento válido")
	comprobar(micro.activa and Microcinematica.vista_en_sesion("primera_division"),
		"el evento se marca para no repetirse durante la sesión")
	comprobar(not micro.iniciar(
		"primera_simbiosis",
		"Encuentro",
		"Dos organismos interactúan.",
		camara,
		Vector3.ZERO
	), "no se pueden ejecutar dos microcinemáticas a la vez")

	micro._process(0.5)
	var distancia_cercana := camara.global_position.distance_to(Vector3.ZERO)
	comprobar(distancia_cercana < distancia_original and camara.fov < fov_original,
		"la cámara se acerca y reduce el FOV durante el momento")
	micro.omitir()
	comprobar(not micro.activa and not micro.visible,
		"omitir termina el momento inmediatamente")
	comprobar(camara.global_transform.is_equal_approx(transform_original)
		and is_equal_approx(camara.fov, fov_original),
		"omitir restaura exactamente la transformación y el FOV originales")
	comprobar(cierres.size() == 1 and cierres[0]["id"] == "primera_division"
		and bool(cierres[0]["omitida"]),
		"el cierre informa del evento y de que fue omitido")
	comprobar(not micro.iniciar(
		"primera_division",
		"Una vida se divide",
		"El evento no debe repetirse.",
		camara,
		Vector3.ZERO
	), "la primera división no vuelve a mostrarse tras omitirla")

	Microcinematica.limpiar_vistas_sesion()
	paused = true
	comprobar(not micro.iniciar(
		"primera_simbiosis",
		"Una asociación",
		"Dos organismos forman una asociación estable.",
		camara,
		Vector3.ZERO
	), "no inicia un momento si el juego ya está pausado")
	paused = false

	comprobar(micro.iniciar(
		"primera_simbiosis",
		"Una asociación",
		"Dos organismos forman una asociación estable.",
		camara,
		Vector3.ZERO,
		5.4
	), "el gestor admite otro evento raro permitido")
	micro._process(5.5)
	comprobar(not micro.activa and camara.global_transform.is_equal_approx(transform_original)
		and is_equal_approx(camara.fov, fov_original),
		"al completar su duración, el momento devuelve la cámara original")
	comprobar(cierres.size() == 2 and not bool(cierres[1]["omitida"]),
		"la finalización natural se distingue de la omisión")

	# Integración desacoplada: el mismo componente se usa desde escena_celula.gd,
	# pero el test no necesita cargar toda la etapa ni su autoload Cargador.
	Microcinematica.limpiar_vistas_sesion()
	var helper_micro := Microcinematica.new()
	escenario.add_child(helper_micro)
	helper_micro.set_process(false)
	var integracion := MicrocinematicaDivision.new(helper_micro)
	var simulacion := SimCelula.new("poza_termal", 77881)
	simulacion.divisiones = 1
	simulacion.hijas = [Vector3(2, 0, 0), Vector3(-2, 0, 0)]
	var hijas: Array = [Node3D.new(), Node3D.new()]
	for hija in hijas:
		escenario.add_child(hija)
	var camara_integracion := Camera3D.new()
	camara_integracion.position = Vector3(0, 1, 8)
	escenario.add_child(camara_integracion)
	camara_integracion.look_at(Vector3.ZERO, Vector3.UP)
	var boton_pausa := Button.new()
	boton_pausa.visible = true
	var aviso_division := Label.new()
	aviso_division.visible = true
	var control_sube := Button.new()
	var control_baja := Button.new()
	var control_accion := Button.new()
	var joy := Panel.new()
	escenario.add_child(boton_pausa)
	escenario.add_child(aviso_division)
	escenario.add_child(control_sube)
	escenario.add_child(control_baja)
	escenario.add_child(control_accion)
	escenario.add_child(joy)
	Entrada.al_atras = Callable()
	var actualizar_hijas := func() -> void:
		hijas[0].global_position = Vector3(3, 0, 0)
		hijas[1].global_position = Vector3(-3, 0, 0)
	var controles: Array[CanvasItem] = [control_sube, control_baja, control_accion]
	comprobar(integracion.iniciar_primera_division(
		simulacion, false, hijas, camara_integracion, actualizar_hijas,
		boton_pausa, aviso_division, controles, joy, true
	), "el componente activa el primer evento después de una división real")
	comprobar(helper_micro.activa and not boton_pausa.visible,
		"la primera división oculta el control de pausa")
	comprobar(hijas[0].global_position.distance_to(hijas[1].global_position) > 4.0,
		"las dos células hijas ya están separadas antes de congelar la escena")
	var foco_visible: Vector3 = (hijas[0].global_position + hijas[1].global_position) * 0.5
	comprobar(helper_micro.get("_foco").is_equal_approx(foco_visible),
		"la cámara apunta al punto medio de las posiciones visibles")
	comprobar(not aviso_division.visible,
		"el aviso ordinario se oculta mientras aparece la microcinemática")
	comprobar(not control_sube.visible and not control_baja.visible and not control_accion.visible,
		"los controles de movimiento y acción se ocultan durante el momento")
	comprobar(not joy.visible,
		"el joystick táctil se oculta durante el momento")

	var escape := InputEventKey.new()
	escape.physical_keycode = KEY_ESCAPE
	escape.pressed = true
	var espacio := InputEventKey.new()
	espacio.physical_keycode = KEY_SPACE
	espacio.pressed = true
	var mover := InputEventKey.new()
	mover.physical_keycode = KEY_W
	mover.pressed = true
	comprobar(integracion.debe_omitir_entrada(escape)
		and integracion.debe_omitir_entrada(espacio)
		and not integracion.debe_omitir_entrada(mover),
		"Escape/Atrás y Acción omiten antes de que Pausa capture Escape")
	comprobar(Entrada.al_atras.is_valid() and Entrada.atras() and not helper_micro.activa,
		"el botón Atrás del sistema omite el momento")
	comprobar(not Entrada.al_atras.is_valid() and boton_pausa.visible
		and aviso_division.visible and control_sube.visible and control_baja.visible
		and control_accion.visible and joy.visible,
		"al terminar se restauran pausa, aviso, controles, joystick y manejador anterior")

	simulacion.divisiones = 2
	comprobar(not integracion.iniciar_primera_division(
		simulacion, false, hijas, camara_integracion, actualizar_hijas,
		boton_pausa, aviso_division, controles, joy, true
	), "una división posterior no vuelve a disparar el mismo momento")

	Microcinematica.limpiar_vistas_sesion()
	simulacion.divisiones = 1
	var manejador_externo := func() -> bool: return true
	Entrada.al_atras = manejador_externo
	comprobar(integracion.iniciar_primera_division(
		simulacion, false, hijas, camara_integracion, actualizar_hijas,
		boton_pausa, aviso_division, controles, joy, true
	), "el componente puede volver a iniciar al comienzo de otra sesión de test")
	comprobar(Entrada.al_atras != manejador_externo,
		"la microcinemática instala temporalmente su manejador de Atrás")
	integracion.liberar()
	comprobar(Entrada.al_atras == manejador_externo,
		"al liberar el componente se restaura el manejador externo de Atrás")
	helper_micro.omitir()
	Entrada.al_atras = Callable()

	var fuente_escena := FileAccess.get_file_as_string("res://scripts/etapas/celula/escena_celula.gd")
	comprobar(fuente_escena.contains("MicrocinematicaDivision.new")
		and fuente_escena.contains("iniciar_primera_division"),
		"la escena de protocélula está conectada al componente probado")

	helper_micro.queue_free()
	for n in [boton_pausa, aviso_division, control_sube, control_baja, control_accion, joy, camara_integracion]:
		n.queue_free()
	for hija in hijas:
		hija.queue_free()
	await process_frame

	micro.queue_free()
	escenario.queue_free()
	await process_frame
	Microcinematica.limpiar_vistas_sesion()
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
