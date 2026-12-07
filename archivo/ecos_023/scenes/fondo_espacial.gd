extends Node2D

# Fondo estelar determinista. Las estrellas se generan una sola vez para
# evitar reconstruir todos sus valores aleatorios en cada fotograma.
@export var semilla: int = 12345
@export_range(50, 1500, 50) var cantidad_estrellas: int = 350

var tiempo: float = 0.0
var estrellas: Array[Dictionary] = []


func _ready() -> void:
	generar_estrellas()


func generar_estrellas() -> void:
	estrellas.clear()
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla
	for i in range(cantidad_estrellas):
		var tipo := rng.randf()
		var radio: float
		var color_estrella: Color
		var velocidad_parpadeo: float
		var movimiento: float
		if tipo < 0.65:
			radio = rng.randf_range(0.6, 1.0)
			color_estrella = Color("#9aaccb")
			velocidad_parpadeo = rng.randf_range(0.7, 1.5)
			movimiento = 2.0
		elif tipo < 0.92:
			radio = rng.randf_range(1.0, 1.6)
			color_estrella = Color("#c4ddff")
			velocidad_parpadeo = rng.randf_range(0.5, 1.2)
			movimiento = 3.5
		else:
			radio = rng.randf_range(1.5, 2.1)
			color_estrella = Color("#ffd7a1") if rng.randf() < 0.5 else Color.WHITE
			velocidad_parpadeo = rng.randf_range(0.4, 0.9)
			movimiento = 5.0
		estrellas.append({
			"pos": Vector2(rng.randf_range(-2400.0, 2400.0), rng.randf_range(-1500.0, 1500.0)),
			"radio": radio,
			"color": color_estrella,
			"velocidad": velocidad_parpadeo,
			"movimiento": movimiento,
			"fase": rng.randf_range(0.0, TAU)
		})


func _process(delta: float) -> void:
	tiempo += delta
	queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(Vector2(-2500, -1600), Vector2(5000, 3200)), Color("#050816"), true)
	for estrella in estrellas:
		var fase: float = estrella["fase"]
		var onda := sin(tiempo * float(estrella["velocidad"]) + fase)
		var brillo := 0.78 + 0.22 * onda
		var base: Color = estrella["color"]
		var color_estrella := Color(base.r * brillo, base.g * brillo, base.b * brillo, 1.0)
		var movimiento: float = estrella["movimiento"]
		var desplazamiento_x := sin(tiempo * 0.15 + fase) * movimiento
		var desplazamiento_y := cos(tiempo * 0.12 + fase) * movimiento * 0.5
		var posicion: Vector2 = estrella["pos"]
		posicion += Vector2(desplazamiento_x, desplazamiento_y)
		draw_circle(posicion, float(estrella["radio"]), color_estrella)
