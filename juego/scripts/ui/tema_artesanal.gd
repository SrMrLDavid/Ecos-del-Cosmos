class_name TemaArtesanal
extends RefCounted
## Materiales procedurales reutilizables para la interfaz de Ecos del Cosmos.
## Genera texturas RGBA8 pequeñas, deterministas y cacheadas: papel, carton y madera.
## No carga recursos externos ni ejecuta trabajo por cuadro.

const TINTA := Color(0.17, 0.12, 0.08)
const PAPEL_BASE := Color(0.88, 0.80, 0.66)
const PAPEL_CLARO := Color(0.95, 0.89, 0.76)
const CARTON_BASE := Color(0.19, 0.14, 0.10)
const MADERA_BASE := Color(0.39, 0.25, 0.14)
const ACENTO_AGUA := Color(0.42, 0.70, 0.64)
const ACENTO_VIDA := Color(0.78, 0.43, 0.34)
const LATON := Color(0.70, 0.52, 0.29)

static var _papel: ImageTexture
static var _papel_claro: ImageTexture
static var _carton: ImageTexture
static var _madera: ImageTexture

## Construye una superficie con variación suave y fibras discretas.
## grano_horizontal se reserva para madera; borde controla el oscurecimiento de los extremos.
static func _crear_textura(
	base: Color,
	semilla: int,
	variacion: float,
	borde: float,
	grano_horizontal: bool = false,
	irregularidad_borde: float = 0.0
) -> ImageTexture:
	const TAM := 96
	var img := Image.create(TAM, TAM, false, Image.FORMAT_RGBA8)
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla

	var fibras := PackedByteArray()
	fibras.resize(TAM * TAM)
	fibras.fill(0)

	var cantidad_fibras := 76 if not grano_horizontal else 34
	for i in range(cantidad_fibras):
		var x := rng.randi_range(2, TAM - 3)
		var y := rng.randi_range(2, TAM - 3)
		var largo := rng.randi_range(2, 7)
		var centro := int(largo / 2)
		var vertical := rng.randf() < 0.72
		for j in range(largo):
			var fx := clampi(x + (0 if vertical else j - centro), 1, TAM - 2)
			var fy := clampi(y + (j - centro if vertical else 0), 1, TAM - 2)
			fibras[fy * TAM + fx] = 1

	for y in TAM:
		for x in TAM:
			var ruido := rng.randf_range(-variacion, variacion)
			var veta := 0.0
			if grano_horizontal:
				veta = sin(float(y) * 0.34 + sin(float(x) * 0.055) * 2.1) * variacion * 0.34
			var distancia_borde := minf(
				minf(float(x), float(y)),
				minf(float(TAM - 1 - x), float(TAM - 1 - y))
			)
			var sombra_borde := 1.0 - borde * (1.0 - clampf(distancia_borde / 13.0, 0.0, 1.0))
			var fibra := -variacion * 0.5 if fibras[y * TAM + x] == 1 else 0.0
			var brillo := clampf(1.0 + ruido + veta + fibra, 0.70, 1.24) * sombra_borde
			# Borde cortado a mano: la transparencia irregular se conserva en los márgenes del nueve-parches.
			var fase := float(semilla % 997) * 0.013
			var borde_izq := 2.0 + irregularidad_borde * (sin(float(y) * 0.19 + fase) * 0.55 + sin(float(y) * 0.43 + fase * 1.7) * 0.25)
			var borde_der := 2.0 + irregularidad_borde * (sin(float(y) * 0.17 + fase * 1.3) * 0.48 + sin(float(y) * 0.39 + fase) * 0.27)
			var borde_sup := 2.0 + irregularidad_borde * (sin(float(x) * 0.18 + fase * 0.8) * 0.52 + sin(float(x) * 0.41 + fase * 1.4) * 0.23)
			var borde_inf := 2.0 + irregularidad_borde * (sin(float(x) * 0.16 + fase * 1.5) * 0.50 + sin(float(x) * 0.37 + fase * 0.6) * 0.24)
			var alfa := 1.0
			if irregularidad_borde > 0.0 and (float(x) < borde_izq or float(TAM - 1 - x) < borde_der or float(y) < borde_sup or float(TAM - 1 - y) < borde_inf):
				alfa = 0.0
			img.set_pixel(
				x,
				y,
				Color(
					clampf(base.r * brillo, 0.0, 1.0),
					clampf(base.g * brillo, 0.0, 1.0),
					clampf(base.b * brillo, 0.0, 1.0),
					alfa
				)
			)

	return ImageTexture.create_from_image(img)

static func textura_papel() -> ImageTexture:
	if _papel == null:
		_papel = _crear_textura(PAPEL_BASE, 18122026, 0.055, 0.055, false, 1.4)
	return _papel

static func textura_papel_claro() -> ImageTexture:
	if _papel_claro == null:
		_papel_claro = _crear_textura(PAPEL_CLARO, 18122027, 0.035, 0.025, false, 1.0)
	return _papel_claro

static func textura_carton() -> ImageTexture:
	if _carton == null:
		_carton = _crear_textura(CARTON_BASE, 18122028, 0.075, 0.16, false, 2.4)
	return _carton

static func textura_madera() -> ImageTexture:
	if _madera == null:
		_madera = _crear_textura(MADERA_BASE, 18122029, 0.11, 0.12, true, 1.3)
	return _madera

static func _superficie(
	textura: Texture2D,
	tono: Color,
	margen_textura: float,
	margen_contenido: int
) -> StyleBoxTexture:
	var estilo := StyleBoxTexture.new()
	estilo.texture = textura
	estilo.draw_center = true
	estilo.texture_margin_left = margen_textura
	estilo.texture_margin_right = margen_textura
	estilo.texture_margin_top = margen_textura
	estilo.texture_margin_bottom = margen_textura
	estilo.modulate_color = tono
	estilo.content_margin_left = margen_contenido
	estilo.content_margin_right = margen_contenido
	estilo.content_margin_top = margen_contenido - 3
	estilo.content_margin_bottom = margen_contenido - 3
	return estilo

static func panel_carton(alfa: float = 0.96, margen: int = 18) -> StyleBoxTexture:
	return _superficie(textura_carton(), Color(1.0, 0.98, 0.92, clampf(alfa, 0.0, 1.0)), 16.0, margen)

static func panel_papel(alfa: float = 1.0, margen: int = 16) -> StyleBoxTexture:
	return _superficie(textura_papel_claro(), Color(1.0, 1.0, 1.0, clampf(alfa, 0.0, 1.0)), 14.0, margen)

static func boton_papel(
	alfa: float = 1.0,
	tono: Color = Color.WHITE,
	margen: int = 16
) -> StyleBoxTexture:
	return _superficie(textura_papel(), Color(tono.r, tono.g, tono.b, clampf(alfa, 0.0, 1.0)), 15.0, margen)

static func boton_madera(
	alfa: float = 1.0,
	tono: Color = Color.WHITE,
	margen: int = 8
) -> StyleBoxTexture:
	return _superficie(textura_madera(), Color(tono.r, tono.g, tono.b, clampf(alfa, 0.0, 1.0)), 12.0, margen)

static func estilo_foco() -> StyleBoxFlat:
	var estilo := StyleBoxFlat.new()
	estilo.bg_color = Color(ACENTO_AGUA.r, ACENTO_AGUA.g, ACENTO_AGUA.b, 0.10)
	estilo.set_corner_radius_all(12)
	estilo.set_border_width_all(3)
	estilo.border_color = ACENTO_AGUA.lightened(0.18)
	return estilo
