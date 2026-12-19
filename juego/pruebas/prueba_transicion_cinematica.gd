extends SceneTree
## ORIGIN 001 — 010A.5: transiciones adaptativas y relevo de cámara.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_transicion_cinematica.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	# Presupuesto de muestras según el nivel gráfico efectivo.
	comprobar(Transicion.muestras_por_nivel(-1) == 1
		and Transicion.muestras_por_nivel(0) == 1
		and Transicion.muestras_por_nivel(1) == 3
		and Transicion.muestras_por_nivel(2) == 4
		and Transicion.muestras_por_nivel(3) == 4,
		"la transición usa 1, 3 o 4 muestras y limita el nivel")

	var transicion := Transicion.new()
	root.add_child(transicion)
	await process_frame
	var shader: Shader = transicion.mat.shader
	comprobar(shader != null and shader.code.contains("uniform int muestras"),
		"el shader recibe el número de muestras como parámetro")
	comprobar(shader.code.contains("int total = clamp(muestras, 1, 4)")
		and shader.code.contains("for (int i = 0; i < 4; i++)"),
		"el shader nunca ejecuta más de cuatro muestras")
	comprobar(shader.code.contains("total == 1 ? 1.0"),
		"el perfil bajo conserva el desplazamiento radial con una muestra")

	var calidad_original := Ajustes.calidad
	var cargado_original := Ajustes.cargado
	Ajustes.cargado = true
	for par in [["baja", 1], ["media", 3], ["alta", 4]]:
		Ajustes.calidad = str(par[0])
		transicion.call("_actualizar_calidad")
		comprobar(int(transicion.mat.get_shader_parameter("muestras")) == int(par[1]),
			"el perfil %s aplica %d muestras al shader" % [par[0], par[1]])
	Ajustes.calidad = calidad_original
	Ajustes.cargado = cargado_original
	transicion.call("_actualizar_calidad")
	comprobar(int(transicion.mat.get_shader_parameter("muestras")) == Transicion.muestras_por_nivel(Ajustes.nivel()),
		"la transición aplica el perfil efectivo actual, incluido el modo automático")

	# Transición dentro de una misma escena: la cámara recupera su FOV y la capa se libera.
	var camara := Camera3D.new()
	root.add_child(camara)
	camara.fov = 63.0
	var callback_local := [false]
	await transicion.salto(camara, func(): callback_local[0] = true, true)
	comprobar(callback_local[0], "la transición dentro de escena ejecuta su callback en el pico")
	comprobar(is_equal_approx(camara.fov, 63.0) and not transicion.ocupada and not transicion.rect.visible,
		"la transición dentro de escena restaura FOV y libera su estado")

	# La apertura construye un paquete numérico a partir de la cámara y de la célula visibles.
	var script_cine: Script = load("res://scripts/vista/cinematica_inicio.gd")
	var cine: Node3D = script_cine.new()
	comprobar(is_equal_approx(float(cine.call("_suavizar_toma", 0.0)), 0.0)
		and is_equal_approx(float(cine.call("_suavizar_toma", 0.5)), 0.5)
		and is_equal_approx(float(cine.call("_suavizar_toma", 1.0)), 1.0),
		"la curva de cámara conserva inicio, punto medio y final")
	comprobar(float(cine.call("_suavizar_toma", 0.25)) < 0.25
		and float(cine.call("_suavizar_toma", 0.75)) > 0.75,
		"la cámara acelera y desacelera de forma suave en cada toma")
	var celula_cine := Node3D.new()
	celula_cine.position = Vector3(-0.4, 0.2, 3.0)
	celula_cine.scale = Vector3.ONE * 0.4
	var camara_cine := Camera3D.new()
	camara_cine.position = Vector3(-0.35, 0.3, 4.6)
	camara_cine.fov = 60.0
	root.add_child(celula_cine)
	root.add_child(camara_cine)
	camara_cine.look_at(celula_cine.global_position)
	cine.set("camara", camara_cine)
	cine.set("celula_cin", celula_cine)
	var contexto: Dictionary = cine.call("_contexto_entrada_jugable")
	comprobar(contexto.get("tipo", "") == "protocelula",
		"la apertura identifica la escena destino como protocélula")
	var distancia_esperada := camara_cine.global_position.distance_to(celula_cine.global_position) * 1.5 / 0.4
	comprobar(is_equal_approx(float(contexto.get("dist_cam", 0.0)), distancia_esperada),
		"la distancia se escala para conservar el tamaño aparente de la criatura")
	comprobar(is_equal_approx(float(contexto.get("fov_inicio", 0.0)), 60.0)
		and is_equal_approx(float(contexto.get("fov_final", 0.0)), 70.0),
		"el FOV inicial procede de la apertura y vuelve después al FOV de juego")

	# El servicio cargador entrega el contexto una sola vez, sin serializarlo.
	var script_cargador: Script = load("res://scripts/nucleo/cargador.gd")
	var cargador_prueba: Node = script_cargador.new()
	cargador_prueba.call("preparar_contexto_entrada", contexto)
	var recibido: Dictionary = cargador_prueba.call("consumir_contexto_entrada")
	var segundo_consumo: Dictionary = cargador_prueba.call("consumir_contexto_entrada")
	comprobar(recibido == contexto and segundo_consumo.is_empty(),
		"el contexto de entrada se prepara y consume una sola vez")
	cargador_prueba.call("preparar_contexto_entrada", contexto)
	cargador_prueba.call("preparar_contexto_entrada", {})
	comprobar(cargador_prueba.call("consumir_contexto_entrada").is_empty(),
		"una transición posterior sin contexto elimina el anterior")
	comprobar(not Partida.a_diccionario().has("contexto_entrada"),
		"el contexto visual no se escribe dentro del guardado")

	# La protocélula aplica la pose antes de renderizar y la integra suavemente al encuadre normal.
	var script_escena: Script = load("res://scripts/etapas/celula/escena_celula.gd")
	var escena: Node3D = script_escena.new()
	var sim := SimCelula.new("fumarola_hidrotermal", 731)
	var camara_juego := Camera3D.new()
	root.add_child(camara_juego)
	escena.set("sim", sim)
	escena.set("camara", camara_juego)
	escena.call("_aplicar_contexto_entrada", contexto)

	var yaw := float(contexto["yaw"])
	var pitch := float(contexto["pitch"])
	var distancia := float(contexto["dist_cam"])
	var base := Basis.from_euler(Vector3(pitch, yaw, 0.0))
	var origen_esperado := sim.pos + base.z * distancia
	comprobar(bool(escena.get("_relevo_camara_activo"))
		and is_equal_approx(camara_juego.global_position.distance_to(origen_esperado), 0.0),
		"la cámara jugable arranca en la pose calculada antes del primer cuadro")
	comprobar(is_equal_approx(camara_juego.fov, 60.0),
		"la escena recibe el FOV cinematográfico al entrar")

	escena.call("_actualizar_relevo_camara", 0.55)
	comprobar(float(escena.get("dist_cam")) > distancia
		and camara_juego.fov > 60.0 and camara_juego.fov < 70.0,
		"la cámara interpola distancia y FOV sin un salto")
	escena.call("_actualizar_relevo_camara", 1.0)
	comprobar(not bool(escena.get("_relevo_camara_activo"))
		and is_equal_approx(float(escena.get("dist_cam")), float(contexto["dist_cam_final"]))
		and is_equal_approx(camara_juego.fov, 70.0),
		"el relevo termina en el encuadre estándar de juego")

	# En un cambio de escena el callback se ejecuta al pico y la transición deja de tocar la cámara.
	var transicion_escena := Transicion.new()
	root.add_child(transicion_escena)
	await process_frame
	var camara_salida := Camera3D.new()
	root.add_child(camara_salida)
	var callback_escena := [false]
	await transicion_escena.salto_escena(camara_salida, func(): callback_escena[0] = true, true)
	comprobar(callback_escena[0],
		"la transición entre escenas entrega el control en el pico")
	comprobar(transicion_escena.ocupada and transicion_escena.rect.visible,
		"la transición entre escenas deja el velo al cargador y no inicia una restauración sobre la cámara antigua")

	transicion.queue_free()
	transicion_escena.queue_free()
	cargador_prueba.free()
	camara.queue_free()
	camara_salida.queue_free()
	camara_cine.queue_free()
	camara_juego.queue_free()
	celula_cine.queue_free()
	cine.free()
	escena.free()
	await process_frame
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
