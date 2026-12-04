
extends Node2D

@export var velocidad: float = 300.0

const LIMITE_X := 2200.0
const LIMITE_Y := 1400.0


func _process(delta: float) -> void:
	var direccion := Vector2.ZERO

	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direccion.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direccion.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		direccion.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		direccion.y += 1.0

	if direccion != Vector2.ZERO:
		position += direccion.normalized() * velocidad * delta

	position.x = clampf(position.x, -LIMITE_X, LIMITE_X)
	position.y = clampf(position.y, -LIMITE_Y, LIMITE_Y)


func _draw() -> void:
	var cuerpo := PackedVector2Array([
		Vector2(0, -25),
		Vector2(17, 17),
		Vector2(0, 10),
		Vector2(-17, 17)
	])

	draw_colored_polygon(cuerpo, Color("#d9f3ff"))

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(0, -14),
			Vector2(6, 3),
			Vector2(-6, 3)
		]),
		Color("#35d9ff")
	)

	draw_colored_polygon(
		PackedVector2Array([
			Vector2(-5, 15),
			Vector2(0, 27),
			Vector2(5, 15)
		]),
		Color("#ffb454")
	)
