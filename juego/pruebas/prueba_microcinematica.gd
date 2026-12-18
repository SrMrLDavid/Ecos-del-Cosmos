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
	get_tree().paused = true
	comprobar(not micro.iniciar(
		"primera_simbiosis",
		"Una asociación",
		"Dos organismos forman una asociación estable.",
		camara,
		Vector3.ZERO
	), "no inicia un momento si el juego ya está pausado")
	get_tree().paused = false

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

	micro.queue_free()
	escenario.queue_free()
	await process_frame
	Microcinematica.limpiar_vistas_sesion()
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
