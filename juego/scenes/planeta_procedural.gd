extends Node2D

@export var semilla: int = 731
@export var radio: float = 90.0

var nombre_planeta: String = ""
var color_planeta: Color = Color("#326b91")
var color_atmosfera: Color = Color("#61d9ff")
var crateres: Array[Vector3] = []

var nave: Node2D = null
var cerca_del_planeta: bool = false
var e_estaba_presionada: bool = false
var mensaje: String = ""


func _ready() -> void:
	generar_planeta()
	print("PLANETA INICIADO: ", nombre_planeta)
	queue_redraw()


func _process(_delta: float) -> void:
	if not is_instance_valid(nave):
		return

	var distancia_nave: float = global_position.distance_to(
		nave.global_position
	)

	var nueva_cercania: bool = distancia_nave < radio + 100.0

	if nueva_cercania != cerca_del_planeta:
		cerca_del_planeta = nueva_cercania
		mensaje = ""
		queue_redraw()

		if cerca_del_planeta:
			print("PLANETA CERCANO: ", nombre_planeta)

	if cerca_del_planeta and Input.is_key_pressed(KEY_E):
		if not e_estaba_presionada:
			mensaje = "Senal del planeta detectada"
			print("INTERACCION: ", nombre_planeta)

			var principal := get_parent()
			if principal != null:
				principal.call("abrir_panel_planeta", self)

			queue_redraw()

	e_estaba_presionada = Input.is_key_pressed(KEY_E)


func generar_planeta() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla

	var nombres_inicio: Array[String] = [
		"Ael", "Vor", "Nex", "Iri", "Zar",
		"Eko", "Thal", "Lum", "Ory", "Vel"
	]

	var nombres_final: Array[String] = [
		"ara", "ion", "eth", "aris", "uma",
		"eon", "ora", "ius", "yra", "os"
	]

	nombre_planeta = (
		nombres_inicio[rng.randi_range(0, nombres_inicio.size() - 1)]
		+ nombres_final[rng.randi_range(0, nombres_final.size() - 1)]
	)

	var paleta: Array[Array] = [
		[Color("#326b91"), Color("#61d9ff")],
		[Color("#65458c"), Color("#c6a1ff")],
		[Color("#397c68"), Color("#8affcf")],
		[Color("#a66b45"), Color("#ffd19b")],
		[Color("#52658c"), Color("#a8bdff")]
	]

	var seleccion: int = rng.randi_range(0, paleta.size() - 1)
	color_planeta = paleta[seleccion][0]
	color_atmosfera = paleta[seleccion][1]

	crateres.clear()

	for i in range(12):
		var angulo: float = rng.randf_range(0.0, TAU)
		var distancia: float = rng.randf_range(0.15, 0.78) * radio
		var posicion: Vector2 = Vector2.from_angle(angulo) * distancia
		var tamano: float = rng.randf_range(3.0, 10.0)

		crateres.append(Vector3(posicion.x, posicion.y, tamano))


func _draw() -> void:
	draw_circle(
		Vector2.ZERO,
		radio + 12.0,
		Color(
			color_atmosfera.r,
			color_atmosfera.g,
			color_atmosfera.b,
			0.18
		)
	)

	draw_circle(Vector2.ZERO, radio, color_planeta)

	draw_arc(
		Vector2.ZERO,
		radio - 3.0,
		-PI * 0.85,
		PI * 0.35,
		48,
		color_atmosfera,
		3.0,
		true
	)

	for crater in crateres:
		var posicion: Vector2 = Vector2(crater.x, crater.y)
		var tamano: float = crater.z

		draw_circle(
			posicion,
			tamano,
			color_planeta.darkened(0.25)
		)

		draw_arc(
			posicion,
			tamano,
			PI,
			TAU,
			16,
			color_atmosfera.darkened(0.15),
			1.5,
			true
		)

	var fuente: Font = ThemeDB.fallback_font

	draw_string(
		fuente,
		Vector2(-110, radio + 35.0),
		nombre_planeta,
		HORIZONTAL_ALIGNMENT_CENTER,
		220.0,
		22,
		Color("#e5f3ff")
	)

	if cerca_del_planeta:
		var texto: String = "Pulsa E para interactuar"

		if mensaje != "":
			texto = mensaje

		draw_string(
			fuente,
			Vector2(-160, -radio - 25.0),
			texto,
			HORIZONTAL_ALIGNMENT_CENTER,
			320.0,
			18,
			Color.WHITE
		)
