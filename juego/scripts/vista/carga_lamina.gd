extends Control
## Dioramas de papel y plastilina para la pantalla de carga.
## Los detalles aleatorios se preparan una sola vez en _ready(); _draw() solo representa datos cacheados.
## La animación es sutil para conservar claridad y coste bajo en equipos modestos.

var idx := 0
var t := 0.0
var semilla := randi()

var _papel: Texture2D
var _madera: Texture2D
var _tono_planeta := 0.58
var _islas: Array[PackedVector2Array] = []
var _crateres: Array[Vector3] = []
var _estrellas: Array[Dictionary] = []
var _microbios: Array[Dictionary] = []
var _granos: Array[Vector3] = []
var _blob: PackedVector2Array = PackedVector2Array()

func _ready() -> void:
	if semilla == 0:
		semilla = 18122026
	_papel = TemaArtesanal.textura_papel_claro()
	_madera = TemaArtesanal.textura_madera()
	_preparar_detalles()

func _preparar_detalles() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla

	_tono_planeta = rng.randf_range(0.02, 0.66)

	# Continentes recortados: las coordenadas normalizadas se reutilizan en cada cuadro.
	_islas.clear()
	for isla in 4:
		var forma := PackedVector2Array()
		var puntos := rng.randi_range(7, 11)
		var fase := rng.randf_range(0.0, TAU)
		var rx := rng.randf_range(0.18, 0.48)
		var ry := rng.randf_range(0.12, 0.34)
		for i in puntos:
			var a := TAU * float(i) / float(puntos) + fase
			var radio := rng.randf_range(0.72, 1.12)
			forma.append(Vector2(cos(a) * rx * radio, sin(a) * ry * radio))
		_islas.append(forma)

	_crateres.clear()
	for i in 9:
		_crateres.append(Vector3(rng.randf_range(-0.72, 0.72), rng.randf_range(-0.68, 0.68), rng.randf_range(0.025, 0.075)))

	# Dos brazos de estrellas en espiral, más polvo de fondo.
	_estrellas.clear()
	for brazo in 2:
		for i in 54:
			var u := float(i) / 54.0
			_estrellas.append({
				"radio": u * rng.randf_range(0.88, 1.05),
				"angulo": u * 5.2 + float(brazo) * PI + rng.randf_range(-0.28, 0.28),
				"y": rng.randf_range(-0.10, 0.10),
				"tam": lerpf(3.2, 1.0, u) * rng.randf_range(0.7, 1.25),
				"tono": rng.randf_range(-0.08, 0.12),
				"alfa": rng.randf_range(0.32, 0.78)
			})
	for i in 58:
		_estrellas.append({
			"radio": rng.randf_range(0.02, 1.0),
			"angulo": rng.randf_range(0.0, TAU),
			"y": rng.randf_range(-0.3, 0.3),
			"tam": rng.randf_range(0.7, 1.8),
			"tono": rng.randf_range(-0.12, 0.16),
			"alfa": rng.randf_range(0.18, 0.54)
		})

	_microbios.clear()
	for i in 6:
		var forma := PackedVector2Array()
		var puntos := rng.randi_range(10, 15)
		var fase := rng.randf_range(0.0, TAU)
		for j in puntos:
			var a := TAU * float(j) / float(puntos) + fase
			var radio := rng.randf_range(0.78, 1.12)
			forma.append(Vector2(cos(a) * radio, sin(a) * radio * rng.randf_range(0.68, 0.96)))
		_microbios.append({
			"cx": rng.randf_range(0.52, 0.88),
			"cy": rng.randf_range(0.20, 0.68),
			"radio": rng.randf_range(25.0, 52.0),
			"tono": rng.randf_range(0.38, 0.66),
			"fase": rng.randf_range(0.0, TAU),
			"forma": forma,
			"filamentos": rng.randi_range(2, 4)
		})

	_granos.clear()
	for i in 84:
		_granos.append(Vector3(rng.randf(), rng.randf(), rng.randf_range(0.2, 0.8)))

	_blob.clear()
	for i in 48:
		var a := TAU * float(i) / 48.0
		_blob.append(Vector2(cos(a) * 1.12, sin(a) * 0.92 * (1.0 + 0.045 * sin(a * 3.0 + 0.7))))

func _process(_d: float) -> void:
	# La lámina transparente del fundido no necesita redibujarse; se reactiva al comenzar a aparecer.
	if modulate.a > 0.01:
		queue_redraw()

func _draw() -> void:
	var W := size.x
	var H := size.y
	_fondo_diorama(W, H)
	match idx:
		0:
			_mascota(Vector2(W * 0.68, H * 0.42 + sin(t * 1.25) * 7.0), minf(W, H) * 0.145)
		1:
			_planeta(Vector2(W * 0.69, H * 0.40), minf(W, H) * 0.19)
		2:
			_galaxia(Vector2(W * 0.68, H * 0.40), minf(W, H) * 0.29)
		3:
			_colonia(W, H)

func _fondo_diorama(W: float, H: float) -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.075, 0.12, 0.13, 1.0))
	for i in 9:
		var u := float(i) / 8.0
		var tono := Color(0.08, 0.15, 0.15).lerp(Color(0.19, 0.29, 0.25), u)
		draw_rect(Rect2(0.0, H * float(i) / 9.0, W, H / 9.0 + 1.0), tono)

	# Fibras suaves de papel en el escenario; son una textura pequeña y cacheada.
	if _papel != null:
		draw_texture_rect(_papel, Rect2(Vector2.ZERO, size), false, Color(0.92, 0.86, 0.70, 0.06))
	if _madera != null:
		draw_texture_rect(_madera, Rect2(0.0, 0.0, W, 13.0), false, Color(1.0, 1.0, 1.0, 0.34))
		draw_texture_rect(_madera, Rect2(0.0, H - 11.0, W, 11.0), false, Color(0.8, 0.65, 0.42, 0.44))

	# Gran hoja recortada detrás del objeto principal.
	var marco := PackedVector2Array([
		Vector2(W * 0.43, H * 0.11), Vector2(W * 0.57, H * 0.09),
		Vector2(W * 0.71, H * 0.12), Vector2(W * 0.87, H * 0.10),
		Vector2(W * 0.94, H * 0.22), Vector2(W * 0.92, H * 0.37),
		Vector2(W * 0.95, H * 0.54), Vector2(W * 0.88, H * 0.68),
		Vector2(W * 0.72, H * 0.70), Vector2(W * 0.56, H * 0.67),
		Vector2(W * 0.45, H * 0.58), Vector2(W * 0.41, H * 0.40)
	])
	_lamina(marco, Color(0.77, 0.69, 0.54, 0.18), Color(0.96, 0.86, 0.66, 0.18), Vector2(7.0, 8.0), 1.5)

	# Plataforma inferior con borde irregular, como una maqueta de cartón.
	var base := PackedVector2Array([
		Vector2(0.0, H * 0.83), Vector2(W * 0.10, H * 0.81),
		Vector2(W * 0.22, H * 0.84), Vector2(W * 0.37, H * 0.80),
		Vector2(W * 0.51, H * 0.83), Vector2(W * 0.65, H * 0.80),
		Vector2(W * 0.82, H * 0.84), Vector2(W, H * 0.80),
		Vector2(W, H), Vector2(0.0, H)
	])
	_lamina(base, Color(0.43, 0.34, 0.24, 0.96), Color(0.83, 0.68, 0.47, 0.70), Vector2(0.0, 5.0), 1.2)
	var capa := PackedVector2Array([
		Vector2(0.0, H * 0.88), Vector2(W * 0.14, H * 0.86),
		Vector2(W * 0.27, H * 0.89), Vector2(W * 0.42, H * 0.85),
		Vector2(W * 0.58, H * 0.88), Vector2(W * 0.73, H * 0.85),
		Vector2(W * 0.88, H * 0.89), Vector2(W, H * 0.86),
		Vector2(W, H), Vector2(0.0, H)
	])
	_lamina(capa, Color(0.76, 0.66, 0.50, 0.92), Color(0.96, 0.84, 0.65, 0.48), Vector2.ZERO, 1.0)

	# Motas discretas ya preparadas; no se sortean en cada redibujado.
	for g in _granos:
		var p := Vector2(float(g.x) * W, float(g.y) * H)
		var radio := 0.55 + float(g.z) * 0.8
		draw_circle(p, radio, Color(0.97, 0.88, 0.68, 0.12))

func _cerrar(puntos: PackedVector2Array) -> PackedVector2Array:
	var cerrado := puntos.duplicate()
	if not cerrado.is_empty():
		cerrado.append(cerrado[0])
	return cerrado

func _lamina(
	puntos: PackedVector2Array,
	color: Color,
	borde: Color,
	sombra_offset: Vector2 = Vector2(5.0, 6.0),
	grosor: float = 2.0
) -> void:
	if puntos.size() < 3:
		return
	var sombra := PackedVector2Array()
	for p in puntos:
		sombra.append(p + sombra_offset)
	draw_colored_polygon(sombra, Color(0.015, 0.025, 0.025, 0.20))
	draw_colored_polygon(puntos, color)
	draw_polyline(_cerrar(puntos), borde, grosor, true)

func _mascota(c: Vector2, r: float) -> void:
	# Sombra de plastilina sobre la plataforma.
	draw_set_transform(c + Vector2(14.0, r * 0.82), -0.08, Vector2(r * 1.15, r * 0.23))
	draw_circle(Vector2.ZERO, 1.0, Color(0.02, 0.04, 0.035, 0.26))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	var cuerpo := PackedVector2Array()
	for p in _blob:
		var onda := 1.0 + 0.025 * sin(atan2(p.y, p.x) * 4.0 + t * 1.2)
		cuerpo.append(c + p * r * onda)
	_lamina(cuerpo, Color(0.34, 0.67, 0.58), Color(0.89, 0.86, 0.67, 0.92), Vector2(9.0, 11.0), 3.5)

	var interior := PackedVector2Array()
	for p in _blob:
		interior.append(c + Vector2(p.x * 0.83 - 0.10, p.y * 0.78 + 0.10) * r)
	draw_colored_polygon(interior, Color(0.58, 0.83, 0.70, 0.76))
	draw_circle(c + Vector2(-r * 0.20, r * 0.16), r * 0.30, Color(0.70, 0.43, 0.29, 0.90))
	draw_circle(c + Vector2(-r * 0.27, r * 0.08), r * 0.19, Color(0.87, 0.68, 0.45, 0.42))

	# Orgánulos como pequeñas cuentas de vidrio mate.
	var colores := [Color(0.87, 0.72, 0.40), Color(0.68, 0.78, 0.56), Color(0.83, 0.53, 0.45)]
	for i in 3:
		var a := t * (0.35 + 0.08 * i) + i * 2.15
		var punto := c + Vector2(cos(a) * r * 0.52, sin(a) * r * 0.37)
		draw_circle(punto + Vector2(2.0, 3.0), r * 0.10, Color(0.02, 0.04, 0.03, 0.24))
		draw_circle(punto, r * 0.10, colores[i])
		draw_arc(punto + Vector2(-r * 0.018, -r * 0.018), r * 0.075, deg_to_rad(195), deg_to_rad(305), 8, Color(1.0, 0.95, 0.78, 0.85), 2.0, true)

	var ojo := c + Vector2(r * 0.43, -r * 0.19)
	draw_circle(ojo, r * 0.24, Color(0.93, 0.88, 0.75))
	draw_circle(ojo + Vector2(r * 0.045, 0.0), r * 0.115, Color(0.10, 0.13, 0.12))
	draw_circle(ojo + Vector2(r * 0.075, -r * 0.05), r * 0.038, Color.WHITE)

	# Una cola de hilo flexible: el movimiento es suave, no un latido de baja tasa.
	var anterior := c + Vector2(-r * 1.04, r * 0.12)
	for j in range(1, 9):
		var u := float(j) / 8.0
		var punto := c + Vector2(-r * (1.04 + u * 0.88), r * 0.12 + sin(t * 2.3 - u * 4.0) * r * 0.16 * u)
		draw_line(anterior + Vector2(2, 3), punto + Vector2(2, 3), Color(0.02, 0.04, 0.03, 0.22), lerpf(7.0, 1.8, u), true)
		draw_line(anterior, punto, Color(0.55, 0.78, 0.65, 0.86), lerpf(7.0, 1.8, u), true)
		anterior = punto

	# Costuras cortas alrededor del borde para reforzar el aspecto hecho a mano.
	for i in 9:
		var a := TAU * float(i) / 9.0 + 0.2
		var punto := c + Vector2(cos(a) * r * 0.99, sin(a) * r * 0.82)
		draw_circle(punto, 1.7, Color(0.94, 0.86, 0.67, 0.75))

func _planeta(c: Vector2, r: float) -> void:
	var base := Color.from_hsv(_tono_planeta, 0.42, 0.78)
	draw_circle(c + Vector2(12.0, 19.0), r * 1.08, Color(0.02, 0.03, 0.025, 0.32))
	draw_arc(c, r * 1.82, PI, TAU, 52, Color(0.77, 0.62, 0.42, 0.70), 7.0, true)
	draw_circle(c + Vector2(-r * 0.10, r * 0.07), r * 1.03, base.darkened(0.34))
	draw_circle(c - Vector2(r * 0.12, r * 0.12), r * 0.96, base)
	draw_circle(c - Vector2(r * 0.29, r * 0.31), r * 0.50, Color(1.0, 0.93, 0.77, 0.14))

	# Continentes recortados con sombra y borde mate.
	var tonos := [
		Color(0.66, 0.58, 0.38), Color(0.78, 0.67, 0.45),
		Color(0.48, 0.57, 0.43), Color(0.80, 0.76, 0.58)
	]
	for i in _islas.size():
		var forma := PackedVector2Array()
		var centro := Vector2(cos(float(i) * 2.0 + 0.8) * 0.33, sin(float(i) * 2.1 + 1.5) * 0.30)
		for punto in _islas[i]:
			forma.append(c + (punto + centro) * r)
		_lamina(forma, tonos[i % tonos.size()], tonos[i % tonos.size()].lightened(0.30), Vector2(2.0, 3.0), 1.6)

	# Cráteres y marcas de superficie, generados una vez por semilla.
	for cr in _crateres:
		var p := c + Vector2(cr.x, cr.y) * r
		var radio_crater := float(cr.z) * r
		draw_circle(p + Vector2(1.5, 2.0), radio_crater, Color(0.08, 0.09, 0.08, 0.18))
		draw_arc(p, radio_crater, 0.0, TAU, 12, Color(0.14, 0.16, 0.13, 0.28), 1.6, true)
		draw_arc(p - Vector2(1.0, 1.2), radio_crater * 0.66, PI, TAU, 10, Color(1.0, 0.91, 0.72, 0.32), 1.0, true)

	draw_arc(c, r * 1.82, 0.0, PI, 52, Color(0.91, 0.78, 0.56, 0.92), 7.0, true)
	var luna := c + Vector2(cos(t * 0.22) * r * 2.25, sin(t * 0.22) * r * 0.55)
	draw_circle(luna + Vector2(3.0, 4.0), r * 0.12, Color(0.02, 0.03, 0.025, 0.25))
	draw_circle(luna, r * 0.12, Color(0.79, 0.76, 0.66))
	draw_arc(luna, r * 0.12, deg_to_rad(205), deg_to_rad(285), 8, Color.WHITE, 1.7, true)

func _galaxia(c: Vector2, r: float) -> void:
	# Nube de papel oscura detrás de la espiral.
	draw_circle(c + Vector2(8.0, 11.0), r * 1.08, Color(0.02, 0.025, 0.03, 0.25))
	draw_circle(c, r * 1.04, Color(0.16, 0.20, 0.22, 0.86))
	draw_circle(c, r * 0.94, Color(0.20, 0.23, 0.24, 0.92))
	for i in _estrellas.size():
		var estrella: Dictionary = _estrellas[i]
		var ang := float(estrella["angulo"]) + t * 0.055
		var radio := float(estrella["radio"]) * r
		var punto := c + Vector2(cos(ang) * radio, sin(ang) * radio * 0.46 + float(estrella["y"]) * r)
		var u := clampf(radio / r, 0.0, 1.0)
		var color := Color.from_hsv(clampf(0.58 + float(estrella["tono"]), 0.0, 1.0), 0.36, 0.96, float(estrella["alfa"]) * (1.0 - u * 0.35))
		var tam := float(estrella["tam"]) * (1.0 - u * 0.15)
		draw_circle(punto + Vector2(1.0, 1.5), tam * 1.5, Color(0.02, 0.03, 0.04, 0.28))
		draw_circle(punto, tam, color)
		if i % 9 == 0:
			draw_line(punto - Vector2(tam * 2.0, 0), punto + Vector2(tam * 2.0, 0), Color(1, 0.88, 0.67, 0.25), 1.0, true)
	draw_circle(c, r * 0.14, Color(0.89, 0.75, 0.49, 0.93))
	draw_circle(c, r * 0.28, Color(0.82, 0.67, 0.47, 0.20))
	draw_arc(c, r * 0.73, 0.08, PI * 0.93, 42, Color(0.83, 0.70, 0.51, 0.5), 3.0, true)

func _colonia(W: float, H: float) -> void:
	for i in _microbios.size():
		var m: Dictionary = _microbios[i]
		var r := float(m["radio"])
		var c := Vector2(float(m["cx"]) * W, float(m["cy"]) * H)
		c += Vector2(sin(t * 0.34 + float(m["fase"])) * 8.0, cos(t * 0.29 + float(m["fase"]) * 1.5) * 5.0)
		var tono := float(m["tono"])
		var base := Color.from_hsv(tono, 0.40, 0.88)
		draw_circle(c + Vector2(5.0, 7.0), r * 1.05, Color(0.02, 0.03, 0.025, 0.23))

		var forma: PackedVector2Array = m["forma"]
		var cuerpo := PackedVector2Array()
		for punto in forma:
			var ond := 1.0 + 0.035 * sin(atan2(punto.y, punto.x) * 4.0 + t * 0.7 + float(m["fase"]))
			cuerpo.append(c + punto * r * ond)
		_lamina(cuerpo, base, base.lightened(0.30), Vector2(3.0, 4.0), 2.2)
		draw_circle(c + Vector2(-r * 0.14, r * 0.10), r * 0.28, base.lightened(0.18))
		draw_circle(c + Vector2(-r * 0.23, r * 0.01), r * 0.09, Color(0.94, 0.84, 0.64, 0.7))

		var prev := c + Vector2(-r * 0.82, r * 0.10)
		for j in int(m["filamentos"]):
			var u := float(j + 1) / float(int(m["filamentos"]) + 1)
			var destino := c + Vector2(-r * (1.0 + u * 0.75), r * (u - 0.5) + sin(t * 1.2 + float(j) + float(m["fase"])) * r * 0.15)
			draw_line(prev + Vector2(1.5, 2.0), destino + Vector2(1.5, 2.0), Color(0.02, 0.03, 0.025, 0.20), 3.5 - u, true)
			draw_line(prev, destino, base.lightened(0.25), 3.5 - u, true)
			prev = destino

	# Pequeñas partículas de papel, no una lluvia de sprites individuales.
	for i in 10:
		var u := float(i) / 10.0
		var x := W * (0.47 + u * 0.43)
		var y := H * (0.22 + 0.48 * absf(sin(t * 0.18 + i * 1.7)))
		draw_circle(Vector2(x, y), 1.5 + float(i % 3), Color(0.96, 0.87, 0.66, 0.28))
