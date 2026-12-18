extends SceneTree
## ORIGIN 001 — E004: clasificador de dispositivos de entrada.
## Ejecutar desde la carpeta del proyecto:
## godot --headless --path juego --script res://pruebas/prueba_detector_entrada.gd

const Detector := preload("res://scripts/nucleo/detector_entrada.gd")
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
	var tecla := InputEventKey.new()
	tecla.pressed = true
	tecla.echo = false
	comprobar(Detector.clasificar_evento(tecla) == Detector.MODO_TECLADO_RATON, "tecla física cambia a teclado/ratón")

	var repeticion := InputEventKey.new()
	repeticion.pressed = true
	repeticion.echo = true
	comprobar(Detector.clasificar_evento(repeticion) == -1, "repetición de tecla no cambia el modo")

	var raton := InputEventMouseButton.new()
	raton.device = InputEvent.DEVICE_ID_MOUSE
	raton.button_index = MOUSE_BUTTON_LEFT
	raton.pressed = true
	comprobar(Detector.clasificar_evento(raton) == Detector.MODO_TECLADO_RATON, "clic físico cambia a teclado/ratón")

	var raton_emulado := InputEventMouseButton.new()
	raton_emulado.device = InputEvent.DEVICE_ID_EMULATION
	raton_emulado.button_index = MOUSE_BUTTON_LEFT
	raton_emulado.pressed = true
	comprobar(Detector.clasificar_evento(raton_emulado) == -1, "ratón emulado por toque se ignora")

	var movimiento_raton := InputEventMouseMotion.new()
	movimiento_raton.device = InputEvent.DEVICE_ID_MOUSE
	movimiento_raton.relative = Vector2(5.0, 0.0)
	comprobar(Detector.clasificar_evento(movimiento_raton) == Detector.MODO_TECLADO_RATON, "movimiento real del ratón cambia el modo")

	var movimiento_minimo := InputEventMouseMotion.new()
	movimiento_minimo.device = InputEvent.DEVICE_ID_MOUSE
	movimiento_minimo.relative = Vector2(0.5, 0.0)
	comprobar(Detector.clasificar_evento(movimiento_minimo) == -1, "micro movimiento del ratón no provoca cambios")

	var mando := InputEventJoypadButton.new()
	mando.device = 0
	mando.button_index = JOY_BUTTON_A
	mando.pressed = true
	comprobar(Detector.clasificar_evento(mando) == Detector.MODO_MANDO, "botón de mando cambia a modo mando")

	var eje := InputEventJoypadMotion.new()
	eje.device = 0
	eje.axis = JOY_AXIS_LEFT_X
	eje.axis_value = 0.8
	comprobar(Detector.clasificar_evento(eje) == Detector.MODO_MANDO, "movimiento intencional del stick cambia a modo mando")

	var deriva := InputEventJoypadMotion.new()
	deriva.device = 0
	deriva.axis = JOY_AXIS_LEFT_X
	deriva.axis_value = 0.2
	comprobar(Detector.clasificar_evento(deriva) == -1, "deriva pequeña del stick no cambia el modo")

	var toque := InputEventScreenTouch.new()
	toque.device = 0
	toque.pressed = true
	comprobar(Detector.clasificar_evento(toque) == Detector.MODO_TACTIL, "toque físico cambia a modo táctil")

	var toque_emulado := InputEventScreenTouch.new()
	toque_emulado.device = InputEvent.DEVICE_ID_EMULATION
	toque_emulado.pressed = true
	comprobar(Detector.clasificar_evento(toque_emulado) == -1, "toque emulado por ratón se ignora")

	var arrastre := InputEventScreenDrag.new()
	arrastre.device = 0
	arrastre.relative = Vector2(8.0, 0.0)
	comprobar(Detector.clasificar_evento(arrastre) == Detector.MODO_TACTIL, "gesto de pantalla cambia a modo táctil")

	# Comprueba que las cuatro acciones del stick derecho existen y forman un vector coherente.
	Entrada.preparar()
	comprobar(InputMap.has_action("mirar_izq") and InputMap.has_action("mirar_der"), "InputMap contiene el eje horizontal de mirada")
	comprobar(InputMap.has_action("mirar_arriba") and InputMap.has_action("mirar_abajo"), "InputMap contiene el eje vertical de mirada")
	Input.action_press("mirar_der")
	var mirada_der := Entrada.mirar()
	Input.action_release("mirar_der")
	comprobar(mirada_der.x > 0.9, "acción mirar_der produce vector a la derecha")
	Input.action_press("mirar_arriba")
	var mirada_arriba := Entrada.mirar()
	Input.action_release("mirar_arriba")
	comprobar(mirada_arriba.y < -0.9, "acción mirar_arriba produce vector hacia arriba")

	print("Pruebas: %d · Fallos: %d" % [pruebas, fallos])
	quit(1 if fallos > 0 else 0)
