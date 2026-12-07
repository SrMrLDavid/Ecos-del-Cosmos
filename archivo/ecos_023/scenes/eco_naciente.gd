extends Node2D

var color_eco: Color = Color("#b8a1ff")
var jugador_posicion: Vector2 = Vector2.ZERO
var limite_izquierdo: float = 0.0
var limite_derecho: float = 800.0
var altura_base: float = 0.0
var tiempo: float = 0.0
var tiempo_cambio: float = 0.8
var direccion: float = 1.0
var temporizador_resonancia: float = 0.0
var temporizador_observacion: float = 0.0
var rng := RandomNumberGenerator.new()


func configurar(posicion_inicial: Vector2, x_minimo: float, x_maximo: float, color_inicial: Color, semilla: int) -> void:
	position = posicion_inicial
	altura_base = posicion_inicial.y
	limite_izquierdo = x_minimo
	limite_derecho = x_maximo
	color_eco = color_inicial
	rng.seed = semilla
	direccion = -1.0 if rng.randf() < 0.5 else 1.0
	tiempo_cambio = rng.randf_range(0.5, 1.8)
	queue_redraw()


func actualizar_contexto(posicion_jugador: Vector2) -> void:
	jugador_posicion = posicion_jugador


func reaccionar_a_resonancia() -> void:
	temporizador_resonancia = 4.5
	queue_redraw()


func reaccionar_a_observacion() -> void:
	temporizador_observacion = 1.4
	queue_redraw()


func _process(delta: float) -> void:
	tiempo += delta
	tiempo_cambio -= delta
	temporizador_resonancia = maxf(temporizador_resonancia - delta, 0.0)
	temporizador_observacion = maxf(temporizador_observacion - delta, 0.0)

	var distancia_jugador: float = position.distance_to(jugador_posicion)
	var velocidad_movimiento: float = 18.0

	if distancia_jugador < 105.0:
		# El organismo se aparta lentamente, sin teletransportarse ni desaparecer.
		if absf(position.x - jugador_posicion.x) > 1.0:
			direccion = signf(position.x - jugador_posicion.x)
		velocidad_movimiento = 28.0
	elif tiempo_cambio <= 0.0:
		direccion = -1.0 if rng.randf() < 0.5 else 1.0
		tiempo_cambio = rng.randf_range(0.8, 2.2)

	position.x += direccion * velocidad_movimiento * delta
	if position.x <= limite_izquierdo:
		position.x = limite_izquierdo
		direccion = 1.0
	elif position.x >= limite_derecho:
		position.x = limite_derecho
		direccion = -1.0

	position.y = altura_base + sin(tiempo * 2.4) * 3.5
	queue_redraw()


func _draw() -> void:
	var pulso: float = (sin(tiempo * 3.0) + 1.0) * 0.5
	var reaccionando: bool = temporizador_resonancia > 0.0 or temporizador_observacion > 0.0
	var radio_halo: float = 21.0 + pulso * 4.0
	var alfa_halo: float = 0.12 + pulso * 0.08

	if reaccionando:
		radio_halo += 8.0 + pulso * 4.0
		alfa_halo = 0.28 + pulso * 0.14

	draw_circle(Vector2.ZERO, radio_halo, Color(color_eco.r, color_eco.g, color_eco.b, alfa_halo))
	draw_arc(Vector2.ZERO, 22.0 + pulso * 2.0, 0.0, TAU, 28, color_eco.lightened(0.22), 1.5, true)

	# Apéndices suaves: organismo original construido con formas 2D ligeras.
	draw_line(Vector2(-9.0, 5.0), Vector2(-17.0, 13.0 + sin(tiempo * 3.2) * 2.0), color_eco, 2.0)
	draw_line(Vector2(9.0, 5.0), Vector2(17.0, 13.0 + sin(tiempo * 3.2 + 1.0) * 2.0), color_eco, 2.0)
	draw_line(Vector2(-5.0, -11.0), Vector2(-8.0, -19.0 + sin(tiempo * 2.0) * 2.0), color_eco.lightened(0.2), 2.0)
	draw_line(Vector2(5.0, -11.0), Vector2(8.0, -19.0 + sin(tiempo * 2.0 + 1.2) * 2.0), color_eco.lightened(0.2), 2.0)

	var cuerpo := PackedVector2Array([
		Vector2(-15.0, -2.0),
		Vector2(-13.0, -10.0),
		Vector2(-6.0, -16.0),
		Vector2(2.0, -18.0),
		Vector2(10.0, -13.0),
		Vector2(15.0, -5.0),
		Vector2(15.0, 3.0),
		Vector2(9.0, 10.0),
		Vector2(0.0, 13.0),
		Vector2(-9.0, 9.0),
		Vector2(-15.0, 3.0)
	])
	draw_colored_polygon(cuerpo, color_eco.lightened(0.08 if reaccionando else 0.0))
	draw_arc(Vector2.ZERO + Vector2(0.0, -1.0), 15.0, PI * 1.05, PI * 1.95, 18, Color("#f0fbff"), 1.4, true)

	# Ojos pequeños para que el jugador pueda leer la orientación de la criatura.
	draw_circle(Vector2(-5.0, -3.0), 2.4, Color("#17243e"))
	draw_circle(Vector2(5.0, -3.0), 2.4, Color("#17243e"))
	draw_circle(Vector2(-5.6, -3.8), 0.8, Color.WHITE)
	draw_circle(Vector2(4.4, -3.8), 0.8, Color.WHITE)

	if reaccionando:
		draw_arc(Vector2.ZERO, 31.0 + pulso * 5.0, 0.0, TAU, 32, Color(color_eco.r, color_eco.g, color_eco.b, 0.85), 2.0, true)
