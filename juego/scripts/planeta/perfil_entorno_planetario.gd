class_name PerfilEntornoPlanetario
extends RefCounted
## Perfiles HDRI de superficie. Solo mantiene activo un panorama por instancia.
## Si falla la carga, el mundo debe conservar su cielo procedural de respaldo.

const RUTA_BASE := "res://recursos_planetarios/hdri/"
const RUTA_CATALOGO := "res://recursos_planetarios/hdri/index.json"
const IRRADIANCIA_MAXIMA := 18.876
const TAMANO_RADIANZA_MOVIL := Sky.RADIANCE_SIZE_64

var catalogo: Dictionary = {}
var clave_actual := ""
var cielo_actual: Sky
var _color_cielo := Color(0.24, 0.29, 0.38)
var _color_sol := Color.WHITE
var _irradiancia := 0.0

func _init(datos_catalogo: Dictionary = {}) -> void:
	catalogo = datos_catalogo if not datos_catalogo.is_empty() else cargar_catalogo()

static func cargar_catalogo(ruta: String = RUTA_CATALOGO) -> Dictionary:
	if not FileAccess.file_exists(ruta):
		push_warning("PerfilEntornoPlanetario: no existe el catálogo HDRI: %s" % ruta)
		return {}
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(ruta))
	if not parsed is Dictionary:
		push_warning("PerfilEntornoPlanetario: catálogo HDRI inválido.")
		return {}
	return parsed

## Selección estable por elevación local y sentido de movimiento del sol.
## La dirección astronómica real sigue procediendo del sistema orbital del planeta.
static func seleccionar_clave(elevacion: float, sol_subiendo: bool) -> String:
	if elevacion < -0.12:
		return "night"
	if elevacion < 0.08:
		return "morning" if sol_subiendo else "dusk_2"
	if sol_subiendo:
		return "morning" if elevacion < 0.45 else "noon"
	if elevacion > 0.55:
		return "afternoon"
	if elevacion > 0.18:
		return "late_afternoon"
	return "sunset"

func aplicar(entorno: Environment, luz: DirectionalLight3D, clave: String, elevacion: float, energia_base: float = 1.6) -> bool:
	if entorno == null or luz == null or not catalogo.has(clave):
		return false
	var registro: Dictionary = catalogo[clave]
	var archivo := str(registro.get("file", ""))
	var ruta := RUTA_BASE + archivo
	if archivo.is_empty() or not ResourceLoader.exists(ruta):
		push_warning("PerfilEntornoPlanetario: panorama no disponible: %s" % ruta)
		return false

	if clave != clave_actual or cielo_actual == null or entorno.sky != cielo_actual:
		# CACHE_MODE_IGNORE evita que el cargador mantenga todas las horas del día
		# residentes después de cambiar de perfil. Solo el panorama actual queda
		# referenciado por Environment/Sky.
		var panorama := ResourceLoader.load(ruta, "", ResourceLoader.CACHE_MODE_IGNORE) as Texture2D
		if panorama == null:
			push_warning("PerfilEntornoPlanetario: no se pudo importar %s" % ruta)
			return false
		var material := PanoramaSkyMaterial.new()
		material.panorama = panorama
		material.filter = true
		material.energy_multiplier = 0.7
		var cielo := Sky.new()
		cielo.sky_material = material
		cielo.radiance_size = TAMANO_RADIANZA_MOVIL
		cielo.process_mode = Sky.PROCESS_MODE_INCREMENTAL
		cielo_actual = cielo
		clave_actual = clave
		entorno.sky = cielo
	entorno.background_mode = Environment.BG_SKY
	entorno.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	entorno.ambient_light_energy = 0.5

	var sol: Array = registro.get("sunColour", [1.0, 1.0, 1.0])
	var cielo_color: Array = registro.get("skyColour", [0.24, 0.29, 0.38])
	if sol.size() >= 3:
		_color_sol = Color(float(sol[0]), float(sol[1]), float(sol[2]))
	if cielo_color.size() >= 3:
		_color_cielo = Color(float(cielo_color[0]), float(cielo_color[1]), float(cielo_color[2]))
	_irradiancia = maxf(0.0, float(registro.get("sunIrradiance", 0.0)))
	entorno.fog_light_color = _color_cielo
	luz.light_color = _color_sol
	var intensidad := clampf(_irradiancia / IRRADIANCIA_MAXIMA, 0.0, 1.0)
	luz.light_energy = energia_base * intensidad * smoothstep(-0.05, 0.2, elevacion)
	entorno.ambient_light_energy = 0.38 + 0.18 * intensidad
	return true

func color_cielo_actual() -> Color:
	return _color_cielo

func color_sol_actual() -> Color:
	return _color_sol

func irradiancia_actual() -> float:
	return _irradiancia
