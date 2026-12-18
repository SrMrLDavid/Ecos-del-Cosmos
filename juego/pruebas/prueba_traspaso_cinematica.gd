extends SceneTree
## ORIGIN 001 — 010A.5: contrato de continuidad entre cinemática y protocélula.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_traspaso_cinematica.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var semilla_anterior := Partida.semilla
	Partida.semilla = 7312026
	Partida.limpiar_traspaso_inicio()

	var celula := Node3D.new()
	celula.position = Vector3(-0.4, 0.2, 3.0)
	celula.scale = Vector3.ONE * 0.4
	root.add_child(celula)

	var camara := Camera3D.new()
	camara.fov = 60.0
	camara.position = Vector3(-0.35, 0.30, 4.60)
	root.add_child(camara)
	camara.look_at(celula.global_position + Vector3(0.0, 0.45, 0.0))
	await process_frame

	var objetivo := celula.global_position + Vector3(0.0, 0.45, 0.0)
	var distancia_esperada := camara.global_position.distance_to(objetivo)
	var base_esperada := camara.global_transform.basis.orthonormalized()
	comprobar(Partida.registrar_traspaso_inicio(camara, celula),
		"la cinemática puede registrar el encuadre final")
	var datos := Partida.consumir_traspaso_inicio()
	comprobar(not datos.is_empty(),
		"la escena siguiente recibe un traspaso no vacío")
	comprobar(int(datos.get("semilla", -1)) == Partida.semilla,
		"el traspaso queda asociado a la semilla actual")
	comprobar(is_equal_approx(float(datos.get("camara_distancia", 0.0)), distancia_esperada),
		"la distancia de cámara se conserva")
	comprobar(is_equal_approx(float(datos.get("camara_fov", 0.0)), 60.0),
		"el campo de visión original se conserva antes del efecto de salida")
	comprobar(is_equal_approx(float(datos.get("escala_celula", 0.0)), 0.4),
		"la escala final de la célula se conserva")
	var base_recibida: Basis = datos.get("camara_base", Basis.IDENTITY)
	comprobar(base_recibida.is_equal_approx(base_esperada),
		"la orientación de cámara se conserva")
	comprobar(Partida.consumir_traspaso_inicio().is_empty(),
		"el traspaso solo se puede consumir una vez")
	comprobar(not Partida.a_diccionario().has("traspaso_inicio"),
		"el estado transitorio no se escribe dentro del guardado")

	Partida.registrar_traspaso_inicio(camara, celula)
	Partida.semilla += 1
	comprobar(Partida.consumir_traspaso_inicio().is_empty(),
		"un traspaso de otra semilla se descarta")
	Partida.limpiar_traspaso_inicio()

	var guion: Script = load("res://scripts/vista/cinematica_inicio.gd")
	var controlador := Node3D.new()
	controlador.set_script(guion)
	var tecla := InputEventKey.new()
	tecla.physical_keycode = KEY_SPACE
	tecla.pressed = true
	var boton := InputEventJoypadButton.new()
	boton.button_index = JOY_BUTTON_A
	boton.pressed = true
	var atras := InputEventKey.new()
	atras.physical_keycode = KEY_ESCAPE
	atras.pressed = true
	comprobar(bool(controlador.call("_entrada_omite", tecla)),
		"la acción de omitir se reconoce desde teclado")
	comprobar(bool(controlador.call("_entrada_omite", boton)),
		"la acción de omitir se reconoce desde botón A del mando")
	comprobar(not bool(controlador.call("_entrada_omite", atras)),
		"la acción atrás/pausa no se confunde con omitir")
	var fuente_cinematica := FileAccess.get_file_as_string("res://scripts/vista/cinematica_inicio.gd")
	comprobar(not fuente_cinematica.contains("panel_confirma")
		and not fuente_cinematica.contains("panel_resumen")
		and not fuente_cinematica.contains("_montaje_rapido"),
		"omitir ya no abre confirmación, resumen ni montaje obligatorio")

	controlador.free()

	# Integración real: la escena de protocélula consume el estado y anima el retorno a cámara de juego.
	Partida.semilla = 7312026
	comprobar(Partida.registrar_traspaso_inicio(camara, celula),
		"se puede registrar de nuevo el encuadre para la escena jugable")
	# Para probar la transferencia de cámara no necesitamos generar/buscar un planeta.
	var simulacion := SimCelula.new("poza_termal", Partida.semilla)
	var escena_juego := Node3D.new()
	escena_juego.set_script(load("res://scripts/etapas/celula/escena_celula.gd"))
	escena_juego.set("sim", simulacion)
	var camara_juego := Camera3D.new()
	escena_juego.add_child(camara_juego)
	escena_juego.set("camara", camara_juego)
	escena_juego.call("_aplicar_traspaso_cinematica")
	var distancia_inicio := float(escena_juego.get("dist_cam"))
	var escala_inicio := float(escena_juego.get("escala_celula_actual"))
	comprobar(bool(escena_juego.get("entrada_cinematica_activa")),
		"la escena jugable activa el tramo de continuidad")
	comprobar(is_equal_approx(distancia_inicio, distancia_esperada)
		and is_equal_approx(camara_juego.fov, 60.0),
		"la cámara jugable recupera distancia y FOV del encuadre final")
	comprobar(is_equal_approx(escala_inicio * 1.5, 0.4),
		"la protocélula comienza con la escala visible de la cinemática")
	escena_juego.call("_actualizar_entrada_cinematica", 1.2)
	comprobar(float(escena_juego.get("dist_cam")) >  distancia_inicio
		and float(escena_juego.get("dist_cam")) < 7.0,
		"la cámara se aleja suavemente durante la transición de control")
	escena_juego.call("_actualizar_entrada_cinematica", 1.2)
	comprobar(not bool(escena_juego.get("entrada_cinematica_activa"))
		and is_equal_approx(float(escena_juego.get("dist_cam")), 7.0)
		and is_equal_approx(camara_juego.fov, 70.0)
		and is_equal_approx(float(escena_juego.get("escala_celula_actual")), 1.0),
		"al final del relevo se recuperan los parámetros normales de juego")
	comprobar(Partida.consumir_traspaso_inicio().is_empty(),
		"la escena jugable consumió el traspaso y no deja estado duplicado")
	escena_juego.free()
	Partida.semilla = semilla_anterior

	celula.queue_free()
	camara.queue_free()
	await process_frame
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
