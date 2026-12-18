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

	# Integración: la escena celular solo solicita este momento en su primera división.
	Microcinematica.limpiar_vistas_sesion()
	var escena_script: Script = load("res://scripts/etapas/celula/escena_celula.gd")
	var anfitrion := Node3D.new()
	# Añadir primero al árbol evita que global_position se lea desde un Node3D fuera de escena.
	# El script se asigna después de entrar, por lo que esta prueba no ejecuta su _ready() completo.
	root.add_child(anfitrion)
	anfitrion.set_script(escena_script)
	var simulacion := SimCelula.new("poza_termal", 77881)
	simulacion.divisiones = 1
	simulacion.hijas = [Vector3(2, 0, 0), Vector3(-2, 0, 0)]
	var falsas_hijas: Array = [Node3D.new(), Node3D.new()]
	for hija in falsas_hijas:
		anfitrion.add_child(hija)
	var camara_anfitrion := Camera3D.new()
	camara_anfitrion.position = Vector3(0, 1, 8)
	escenario.add_child(camara_anfitrion)
	camara_anfitrion.look_at(Vector3.ZERO, Vector3.UP)
	var micro_anfitrion := Microcinematica.new()
	escenario.add_child(micro_anfitrion)
	micro_anfitrion.set_process(false)
	var pausa_falsa := Pausa.new()
	pausa_falsa.boton_pausa = Button.new()
	anfitrion.set("sim", simulacion)
	var aviso_division := Label.new()
	aviso_division.visible = true
	anfitrion.set("l_aviso", aviso_division)
	anfitrion.set("hijas_nodos", falsas_hijas)
	anfitrion.set("camara", camara_anfitrion)
	anfitrion.set("microcinematica", micro_anfitrion)
	anfitrion.set("pausa", pausa_falsa)
	anfitrion.set("captura", false)
	anfitrion.set("b_sube", Button.new())
	anfitrion.set("b_baja", Button.new())
	anfitrion.set("b_accion", Button.new())
	anfitrion.set("circulo_joy", Panel.new())
	Entrada.al_atras = Callable()
	micro_anfitrion.finalizada.connect(anfitrion._al_finalizar_microcinematica)
	anfitrion.call("_iniciar_microcinematica_primera_division")
	var posicion_a: Vector3 = falsas_hijas[0].global_position
	var posicion_b: Vector3 = falsas_hijas[1].global_position
	var foco_visible := (posicion_a + posicion_b) * 0.5
	comprobar(posicion_a.distance_to(posicion_b) > 4.0,
		"las dos células hijas tienen posiciones distintas antes de congelar la simulación")
	comprobar(micro_anfitrion.get("_foco").is_equal_approx(foco_visible),
		"la cámara enfoca el punto medio de las dos células realmente visibles")
	comprobar(micro_anfitrion.activa and not pausa_falsa.boton_pausa.visible,
		"la primera división real de la escena celular inicia el momento y oculta pausa")
	comprobar(not aviso_division.visible,
		"el aviso ordinario no se superpone con la microcinemática")
	comprobar(not (anfitrion.get("b_sube") as Button).visible
		and not (anfitrion.get("b_baja") as Button).visible
		and not (anfitrion.get("b_accion") as Button).visible,
		"la escena oculta controles de movimiento y acción durante el momento")
	var escape := InputEventKey.new()
	escape.physical_keycode = KEY_ESCAPE
	escape.pressed = true
	var espacio := InputEventKey.new()
	espacio.physical_keycode = KEY_SPACE
	espacio.pressed = true
	var mover := InputEventKey.new()
	mover.physical_keycode = KEY_W
	mover.pressed = true
	comprobar(bool(anfitrion.call("_entrada_omite_micro", escape))
		and bool(anfitrion.call("_entrada_omite_micro", espacio))
		and not bool(anfitrion.call("_entrada_omite_micro", mover)),
		"Escape/Atrás y Acción omiten antes de que Pausa capture Escape")
	comprobar(Entrada.al_atras.is_valid() and Entrada.atras() and not micro_anfitrion.activa,
		"el botón Atrás del sistema omite el momento sin abrir una pausa oculta")
	comprobar(not Entrada.al_atras.is_valid() and pausa_falsa.boton_pausa.visible
		and aviso_division.visible,
		"al terminar se restaura el manejador, el botón de pausa y el aviso previo")
	simulacion.divisiones = 2
	pausa_falsa.boton_pausa.visible = true
	anfitrion.call("_iniciar_microcinematica_primera_division")
	comprobar(not micro_anfitrion.activa and pausa_falsa.boton_pausa.visible,
		"una división posterior no vuelve a disparar la microcinemática")

	# Salir de la escena mientras el momento está activo debe restaurar el manejador externo de Atrás.
	Microcinematica.limpiar_vistas_sesion()
	simulacion.divisiones = 1
	var manejador_externo := func() -> bool: return true
	Entrada.al_atras = manejador_externo
	anfitrion.call("_iniciar_microcinematica_primera_division")
	comprobar(micro_anfitrion.activa and Entrada.al_atras != manejador_externo,
		"la microcinemática instala temporalmente su manejador de Atrás")
	anfitrion.call("_exit_tree")
	comprobar(Entrada.al_atras == manejador_externo,
		"al abandonar la escena se restaura el manejador externo de Atrás")
	micro_anfitrion.omitir()
	Entrada.al_atras = Callable()
	anfitrion.free()
	pausa_falsa.boton_pausa.free()
	micro_anfitrion.queue_free()
	camara_anfitrion.queue_free()

	micro.queue_free()
	escenario.queue_free()
	await process_frame
	Microcinematica.limpiar_vistas_sesion()
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
