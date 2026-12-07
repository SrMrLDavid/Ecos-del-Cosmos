class_name Ciencia
extends RefCounted
## Fórmulas reales (aproximadas) usadas por el generador. Unidades solares y terrestres.
## Masa estelar en masas solares (Msol), luminosidad en Lsol, distancia en UA, radio en radios terrestres.

const T_SOL := 5772.0
const R_SOL_EN_TIERRAS := 109.1

static func luminosidad(masa: float) -> float:
	# Relación masa-luminosidad de la secuencia principal.
	if masa < 0.43:
		return 0.23 * pow(masa, 2.3)
	if masa < 2.0:
		return pow(masa, 4.0)
	if masa < 55.0:
		return 1.4 * pow(masa, 3.5)
	return 32000.0 * masa

static func radio_estelar(masa: float) -> float:
	# En radios solares.
	if masa < 1.0:
		return pow(masa, 0.8)
	return pow(masa, 0.57)

static func temperatura_estelar(masa: float) -> float:
	var l := luminosidad(masa)
	var r := radio_estelar(masa)
	return T_SOL * pow(l / (r * r), 0.25)

static func clase_espectral(temp: float) -> String:
	if temp >= 30000.0: return "O"
	if temp >= 10000.0: return "B"
	if temp >= 7500.0: return "A"
	if temp >= 6000.0: return "F"
	if temp >= 5200.0: return "G"
	if temp >= 3700.0: return "K"
	return "M"

static func color_estelar(temp: float) -> Color:
	# Aproximación del color de cuerpo negro.
	var t := clampf(temp, 2500.0, 40000.0)
	if t < 3700.0: return Color(1.0, 0.55, 0.35)
	if t < 5200.0: return Color(1.0, 0.75, 0.45)
	if t < 6000.0: return Color(1.0, 0.92, 0.7)
	if t < 7500.0: return Color(1.0, 0.98, 0.9)
	if t < 10000.0: return Color(0.85, 0.9, 1.0)
	if t < 30000.0: return Color(0.7, 0.8, 1.0)
	return Color(0.6, 0.7, 1.0)

static func vida_secuencia_principal_gigayears(masa: float) -> float:
	return 10.0 * pow(masa, -2.5)

static func zona_habitable(luz: float) -> Vector2:
	# Límites interior y exterior en UA.
	return Vector2(sqrt(luz / 1.1), sqrt(luz / 0.53))

static func periodo_orbital_anios(a_ua: float, masa_estrella: float) -> float:
	return sqrt(pow(a_ua, 3.0) / masa_estrella)

static func temperatura_equilibrio(luz: float, a_ua: float, albedo: float) -> float:
	# En kelvin. Sin efecto invernadero.
	return 278.6 * pow(luz, 0.25) / sqrt(a_ua) * pow(1.0 - albedo, 0.25)

static func gravedad_g(masa_tierras: float, radio_tierras: float) -> float:
	return masa_tierras / (radio_tierras * radio_tierras)

static func velocidad_escape_kms(masa_tierras: float, radio_tierras: float) -> float:
	return 11.19 * sqrt(masa_tierras / radio_tierras)

static func radio_de_masa_rocoso(masa_tierras: float) -> float:
	return pow(masa_tierras, 0.28)

static func radio_de_masa_gaseoso(masa_tierras: float) -> float:
	# Los gigantes dejan de crecer en radio al aumentar la masa.
	return clampf(3.0 + 6.0 * (1.0 - exp(-masa_tierras / 150.0)), 3.0, 12.5)

static func radio_schwarzschild_km(masa_solares: float) -> float:
	return 2.953 * masa_solares

## Cuerpos con radio menor a unos 200 a 300 km no alcanzan el equilibrio hidrostático
## y quedan irregulares; aquí se usa 0.04 radios terrestres (unos 255 km).
const RADIO_MINIMO_REDONDO := 0.04
