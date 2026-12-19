extends SceneTree
## Refinamientos de transición y lenguaje de cámara integrados en ORIGIN 001 / 010A.6.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_transicion_visual.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	comprobar(
		Transicion.muestras_por_nivel(-1) == 1
		and Transicion.muestras_por_nivel(0) == 1
		and Transicion.muestras_por_nivel(1) == 3
		and Transicion.muestras_por_nivel(2) == 4
		and Transicion.muestras_por_nivel(3) == 4,
		"los perfiles gráficos limitan la transición a 1, 3 o 4 muestras"
	)

	var transicion := Transicion.new()
	root.add_child(transicion)
	await process_frame
	var shader: Shader = transicion.mat.shader
	comprobar(shader != null and shader.code.contains("uniform int muestras = 3"),
		"el shader recibe el presupuesto de muestras directamente")
	comprobar(shader.code.contains("int total = clamp(muestras, 1, 4)")
		and shader.code.contains("for (int i = 0; i < 4; i++)"),
		"el shader limita el trabajo a cuatro muestras como máximo")

	var calidad_original := Ajustes.calidad
	var cargado_original := Ajustes.cargado
	Ajustes.cargado = true
	for par in [["baja", 1], ["media", 3], ["alta", 4]]:
		Ajustes.calidad = str(par[0])
		transicion.call("_actualizar_calidad")
		comprobar(
			int(transicion.mat.get_shader_parameter("muestras")) == int(par[1]),
			"calidad %s aplica %d muestras en el material" % [par[0], par[1]]
		)
	Ajustes.calidad = calidad_original
	Ajustes.cargado = cargado_original
	transicion.call("_actualizar_calidad")

	var script_cinematica: Script = load("res://scripts/vista/cinematica_inicio.gd")
	var cinematica := Node3D.new()
	cinematica.set_script(script_cinematica)
	comprobar(
		is_equal_approx(float(cinematica.call("_suavizar_toma", 0.0)), 0.0)
		and is_equal_approx(float(cinematica.call("_suavizar_toma", 0.5)), 0.5)
		and is_equal_approx(float(cinematica.call("_suavizar_toma", 1.0)), 1.0),
		"la curva de cámara mantiene inicio, punto medio y final"
	)
	comprobar(
		float(cinematica.call("_suavizar_toma", 0.25)) < 0.25
		and float(cinematica.call("_suavizar_toma", 0.75)) > 0.75,
		"la cámara acelera y desacelera de manera progresiva"
	)

	cinematica.call("_crear_ui")
	var boton: Button = cinematica.get("boton_saltar")
	comprobar(boton != null and boton.text == "Omitir",
		"la apertura conserva una acción explícita para omitir")
	comprobar(
		boton.focus_mode == Control.FOCUS_ALL
		and boton.custom_minimum_size.y >= 48.0,
		"el botón Omitir admite foco y mantiene un tamaño cómodo"
	)
	comprobar(
		boton.get_theme_stylebox("normal") is StyleBoxTexture,
		"el botón Omitir reutiliza la superficie artesanal compartida"
	)

	cinematica.free()
	transicion.queue_free()
	await process_frame
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
