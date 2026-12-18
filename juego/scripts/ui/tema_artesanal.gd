class_name TemaArtesanal
extends RefCounted
## Recursos procedurales ligeros para la identidad Cosmic Handcrafted.
## Genera texturas pequeñas de papel y cartón; no depende de imágenes externas ni de shaders.

static var _papel: ImageTexture
static var _carton: ImageTexture
static var _plastilina: ImageTexture

static func _crear_textura(base: Color, semilla: int, relieve: float, borde: float) -> ImageTexture:
	const TAM := 96
	var img := Image.create(TAM, TAM, false, Image.FORMAT_RGBA8)
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla
	var mascara := PackedByteArray()
	mascara.resize(TAM * TAM)
	mascara.fill(0)
	# Fibras cortas, generadas una sola vez. La máscara evita búsquedas costosas por píxel.
	for i in 42:
		var x := rng.randi_range(2, TAM - 3)
		var y := rng.randi_range(2, TAM - 3)
		var largo := rng.randi_range(2, 6)
		var centro := int(largo / 2)
		var vertical := rng.randf() < 0.35
		for j in largo:
			var fx := clampi(x + (0 if vertical else j - centro), 1, TAM - 2)
			var fy := clampi(y + (j - centro if vertical else 0), 1, TAM - 2)
			mascara[fy * TAM + fx] = 1
	for y in TAM:
		for x in TAM:
			var n := rng.randf_range(-relieve, relieve)
			var d := minf(minf(float(x), float(y)), minf(float(TAM - 1 - x), float(TAM - 1 - y)))
			var marco := 1.0 - borde * (1.0 - clampf(d / 12.0, 0.0, 1.0))
			var fibra := -relieve * 0.65 if mascara[y * TAM + x] == 1 else 0.0
			var v := clampf(1.0 + n + fibra, 0.72, 1.18) * marco
			img.set_pixel(x, y, Color(clampf(base.r * v, 0.0, 1.0), clampf(base.g * v, 0.0, 1.0), clampf(base.b * v, 0.0, 1.0), 1.0))
	return ImageTexture.create_from_image(img)

static func textura_papel() -> ImageTexture:
	if _papel == null:
		_papel = _crear_textura(Color(0.82, 0.72, 0.55), 17012026, 0.075, 0.12)
	return _papel

static func textura_carton() -> ImageTexture:
	if _carton == null:
		_carton = _crear_textura(Color(0.22, 0.16, 0.11), 17012027, 0.10, 0.22)
	return _carton

static func textura_plastilina() -> ImageTexture:
	if _plastilina == null:
		const TAM := 96
		var img := Image.create(TAM, TAM, false, Image.FORMAT_RGBA8)
		var rng := RandomNumberGenerator.new()
		rng.seed = 17012028
		var huellas: Array[Vector3] = []
		for i in 9:
			huellas.append(Vector3(rng.randf_range(8.0, 88.0), rng.randf_range(8.0, 88.0), rng.randf_range(3.0, 8.0)))
		for y in TAM:
			for x in TAM:
				var v := rng.randf_range(-0.035, 0.035)
				for h in huellas:
					var d := Vector2(float(x), float(y)).distance_to(Vector2(h.x, h.y)) / h.z
					v -= 0.025 * exp(-d * d * 2.2)
				var tono := clampf(0.94 + v, 0.82, 1.0)
				img.set_pixel(x, y, Color(tono, tono, tono, 1.0))
		_plastilina = ImageTexture.create_from_image(img)
	return _plastilina

static func panel_carton(alfa: float = 0.88, margen: int = 14) -> StyleBoxTexture:
	var s := StyleBoxTexture.new()
	s.texture = textura_carton()
	s.texture_margin_left = 14.0
	s.texture_margin_right = 14.0
	s.texture_margin_top = 14.0
	s.texture_margin_bottom = 14.0
	s.modulate_color = Color(1.0, 0.96, 0.88, clampf(alfa, 0.0, 1.0))
	s.content_margin_left = margen
	s.content_margin_right = margen
	s.content_margin_top = margen - 4
	s.content_margin_bottom = margen - 4
	return s

static func boton_papel(alfa: float = 1.0, tono: Color = Color.WHITE, margen: int = 14) -> StyleBoxTexture:
	var s := StyleBoxTexture.new()
	s.texture = textura_papel()
	s.texture_margin_left = 16.0
	s.texture_margin_right = 16.0
	s.texture_margin_top = 16.0
	s.texture_margin_bottom = 16.0
	s.modulate_color = Color(tono.r, tono.g, tono.b, clampf(alfa, 0.0, 1.0))
	s.content_margin_left = margen
	s.content_margin_right = margen
	s.content_margin_top = margen - 3
	s.content_margin_bottom = margen - 3
	return s
