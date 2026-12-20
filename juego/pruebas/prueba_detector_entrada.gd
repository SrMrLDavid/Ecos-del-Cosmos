extends SceneTree
## ORIGIN 001 — 010A.6: detector, cámara de mando y prompts dinámicos.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_detector_entrada.gd

const DetectorScript := preload("res://scripts/nucleo/detector_entrada.gd")
var fallos := 0
var pruebas := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	pruebas += 1
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _initialize() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var detector: Node = DetectorScript.new()
	root.add_child(detector)
	await process_frame

	# Clasificación de entradas deliberadas.
	var tecla := InputEventKey.new()
	tecla.pressed = true
	comprobar(DetectorScript.clasificar_evento(tecla) == DetectorScript.MODO_TECLADO_RATON,
		"una tecla física selecciona teclado/ratón")

	var repeticion := InputEventKey.new()
	repeticion.pressed = true
	repeticion.echo = true
	comprobar(DetectorScript.clasificar_evento(repeticion) == -1,
		"la repetición de tecla no cambia el modo")

	var raton := InputEventMouseButton.new()
	raton.device = InputEvent.DEVICE_ID_MOUSE
	raton.button_index = MOUSE_BUTTON_LEFT
	raton.pressed = true
	comprobar(DetectorScript.clasificar_evento(raton) == DetectorScript.MODO_TECLADO_RATON,
		"un clic físico selecciona teclado/ratón")

	var raton_emulado := InputEventMouseButton.new()
	raton_emulado.device = InputEvent.DEVICE_ID_EMULATION
	raton_emulado.button_index = MOUSE_BUTTON_LEFT
	raton_emulado.pressed = true
	comprobar(DetectorScript.clasificar_evento(raton_emulado) == -1,
		"el ratón emulado por toque se ignora")

	var movimiento := InputEventMouseMotion.new()
	movimiento.device = InputEvent.DEVICE_ID_MOUSE
	movimiento.relative = Vector2(5.0, 0.0)
	comprobar(DetectorScript.clasificar_evento(movimiento) == DetectorScript.MODO_TECLADO_RATON,
	"un movimiento real del ratón cambia el modo")
	movimiento.relative = Vector2(0.5, 0.0)
	comprobar(DetectorScript.clasificar_evento(movimiento) == -1,
		"un movimiento mínimo del ratón no cambia el modo")

	var boton_mando := InputEventJoypadButton.new()
	boton_mando.device = 0
	boton_mando.button_index = JOY_BUTTON_A
	boton_mando.pressed = true
	comprobar(DetectorScript.clasificar_evento(boton_mando) == DetectorScript.MODO_MANDO,
		"un botón de mando selecciona el modo mando")

	var eje_mando := InputEventJoypadMotion.new()
	eje_mando.device = 0
	eje_mando.axis = JOY_AXIS_LEFT_X
	eje_mando.axis_value = 0.8
	comprobar(DetectorScript.clasificar_evento(eje_mando) == DetectorScript.MODO_MANDO,
		"un movimiento intencional del stick selecciona modo mando")
	eje_mando.axis_value = 0.2
	comprobar(DetectorScript.clasificar_evento(eje_mando) == -1,
		"la deriva pequeña del stick no cambia el modo")

	var toque := InputEventScreenTouch.new()
	toque.device = 0
	toque.pressed = true
	comprobar(DetectorScript.clasificar_evento(toque) == DetectorScript.MODO_TACTIL,
	"un toque real selecciona modo táctil")

	var toque_emulado := InputEventScreenTouch.new()
	toque_emulado.device = InputEvent.DEVICE_ID_EMULATION
	toque_emulado.pressed = true
	comprobar(DetectorScript.clasificar_evento(toque_emulado) == -1,
		"el toque emulado por ratón se ignora")

	var arrastre := InputEventScreenDrag.new()
	arrastre.device = 0
	arrastre.relative = Vector2(8.0, 0.0)
	comprobar(DetectorScript.clasificar_evento(arrastre) == DetectorScript.MODO_TACTIL,
	"un arrastre real selecciona modo táctil")
	arrastre.device = InputEvent.DEVICE_ID_EMULATION
	comprobar(DetectorScript.clasificar_evento(arrastre) == -1,
	"el arrastre emulado se ignora")

	# El estado real cambia con la última entrada deliberada y vuelve a teclado al desconectar el mando.
	detector.call("registrar_evento", toque)
	comprobar(int(detector.get("modo_actual")) == DetectorScript.MODO_TACTIL and bool(detector.call("usa_controles_tactiles")),
		"un toque real activa el modo táctil")
	detector.call("registrar_evento", boton_mando)
	comprobar(int(detector.get("modo_actual")) == DetectorScript.MODO_MANDO,
		"usar un mando después del tacto cambia al modo mando")
	detector.call("_al_cambiar_mando", 0, false)
	comprobar(int(detector.get("modo_actual")) == DetectorScript.MODO_TECLADO_RATON,
		"desconectar el mando activo restaura el modo inicial del dispositivo")


	# Familias de mando: comprobamos Xbox además de PlayStation, Nintendo y genérico.
	comprobar(DetectorScript.detectar_familia_mando("Xbox Wireless Controller") == "xbox",
		"se reconoce la familia Xbox")
	comprobar(DetectorScript.detectar_familia_mando("DualSense Wireless Controller") == "playstation",
		"se reconoce la familia PlayStation")
	comprobar(DetectorScript.detectar_familia_mando("Nintendo Switch Pro Controller") == "nintendo",
		"se reconoce la familia Nintendo")
	comprobar(DetectorScript.detectar_familia_mando("Controlador USB") == "generico",
	"un mando desconocido conserva prompts genéricos")

	detector.set("familia_mando_actual", "xbox")
	comprobar(detector.call("_etiqueta_boton", 0) == "A" and detector.call("_etiqueta_boton", 1) == "B",
		"los prompts Xbox usan A/B")
	detector.set("familia_mando_actual", "playstation")
	comprobar(detector.call("_etiqueta_boton", 0) == "✕",
		"los prompts PlayStation usan ✕")
	detector.set("familia_mando_actual", "nintendo")
	comprobar(detector.call("_etiqueta_boton", 0) == "B",
		"los prompts Nintendo respetan la posición B inferior")
	detector.set("familia_mando_actual", "generico")
	comprobar(detector.call("_etiqueta_boton", 0) == "Botón inferior",
	"los mandos no identificados muestran posición, no una marca inventada")


	# InputMap y vector del stick derecho.
	Entrada.preparar()
	comprobar(InputMap.has_action("mirar_izq") and InputMap.has_action("mirar_der"),
		"InputMap incluye mirada horizontal")
	comprobar(InputMap.has_action("mirar_arriba") and InputMap.has_action("mirar_abajo"),
		"InputMap incluye mirada vertical")
	Input.action_press("mirar_der")
	var mirar_der := Entrada.mirar()
	Input.action_release("mirar_der")
	comprobar(mirar_der.x > 0.9, "mirar_der genera vector positivo horizontal")
	Input.action_press("mirar_arriba")
	var mirar_arriba := Entrada.mirar()
	Input.action_release("mirar_arriba")
	comprobar(mirar_arriba.y < -0.9, "mirar_arriba genera vector negativo vertical")

	# En una prueba SceneTree el autoload se obtiene por ruta, no como identificador global.
	var detector_global: Node = root.get_node("DetectorEntrada")
	var menu_test: Node3D = load("res://scripts/vista/menu.gd").new()
	var etiqueta_menu := Label.new()
	menu_test.set("detector_entrada", detector_global)
	menu_test.set("l_modo_entrada", etiqueta_menu)
	detector_global.connect("modo_cambiado", Callable(menu_test, "_al_cambiar_modo_entrada"))
	detector_global.call("registrar_evento", tecla)
	menu_test.call("_actualizar_modo_entrada")
	comprobar(etiqueta_menu.text.contains("Teclado y ratón"),
		"el menú indica el modo de entrada actual")
	detector_global.call("registrar_evento", toque)
	comprobar(bool(detector_global.call("usa_controles_tactiles")),
		"el autoload expone controles táctiles al cambiar de dispositivo")
	comprobar(etiqueta_menu.text.contains("Pantalla táctil"),
		"el menú actualiza el indicador al cambiar a táctil")
	detector_global.disconnect("modo_cambiado", Callable(menu_test, "_al_cambiar_modo_entrada"))
	menu_test.free()

	var pausa_test: CanvasLayer = Pausa.new()
	var etiqueta_pausa := Label.new()
	pausa_test.set("detector_entrada", detector_global)
	pausa_test.set("l_entrada", etiqueta_pausa)
	detector_global.connect("modo_cambiado", Callable(pausa_test, "_al_cambiar_modo_entrada"))
	pausa_test.call("_actualizar_modo_entrada")
	comprobar(etiqueta_pausa.text.contains("Pantalla táctil"),
		"la pausa indica el modo de entrada actual")
	detector_global.call("registrar_evento", boton_mando)
	comprobar(etiqueta_pausa.text.contains("Mando"),
		"la pausa actualiza el modo al usar un mando")
	comprobar(etiqueta_pausa.text.contains("Atrás:"),
		"la pausa incluye el prompt lógico de Atrás")
	detector_global.disconnect("modo_cambiado", Callable(pausa_test, "_al_cambiar_modo_entrada"))
	pausa_test.free()
	etiqueta_pausa.free()
	# Las etiquetas se asignaron como propiedades, no como hijos de los nodos simulados.
	etiqueta_menu.free()
	detector.queue_free()
	await process_frame
	print("RESULTADO pruebas=", pruebas, " fallos=", fallos)
	quit(1 if fallos > 0 else 0)
