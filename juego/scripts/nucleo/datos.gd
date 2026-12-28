class_name Datos
extends RefCounted
## Catálogos del juego en JSON (res://datos/). Única puerta de entrada a los datos de diseño.
## Regla: los números y textos de diseño (hábitats, partes, escalas…) viven en JSON, no en el código;
## así se afinan sin tocar scripts y pueden portarse a otro motor (Roblox) sin reescribirlos.

const CARPETA := "res://datos/"

## Esquema mínimo: por catálogo, la clave raíz y los campos obligatorios de cada entrada con su tipo.
## "num" = número, "str" = texto, "v3" = lista de 3 números, "num?" = número o null.
const ESQUEMAS := {
	"habitats": {"raiz": "habitats", "campos": {
		"fuente": "v3", "inicio": "v3", "r_peligro": "num", "r_rico": "num", "entra": "num", "r0": "num",
		"pluma": "num", "remolino": "num", "marea": "num", "fondo": "num?", "techo": "num?", "frio": "num"}},
	"partes": {"raiz": "partes", "campos": {"nombre": "str", "coste": "num", "texto": "str"}},
	"escalas": {"raiz": "niveles", "campos": {"nombre": "str", "tam_m": "num", "u_m": "num"}},
	"locomocion": {"raiz": "locomocion", "campos": {"real_um_s": "num", "juego": "num"}},
	"controles": {"raiz": "acciones", "campos": {"teclas": "list"}},
	"calidad": {"raiz": "perfiles", "campos": {"nombre": "str", "nivel": "num", "particulas": "num", "paso_modelado": "num",
		"paso_modelado_int": "num", "hz_animacion": "num", "msaa": "num", "escala_3d_min": "num", "glow": "bool"}},
	"perfiles_hdri": {"raiz": "perfiles", "campos": {"file": "str", "sun": "v3", "elevation": "num", "sunColour": "v3", "sunIrradiance": "num", "skyColour": "v3"}},
	"perfiles_planetarios_genesis": {"raiz": "planetas", "campos": {"nombre": "str", "semilla": "num", "gravedad": "num", "humedad": "num", "temperatura": "num", "nivel_oceano": "num", "relieve": "num", "recursos": "list", "gases": "list", "abundancia_elemental_relativa": "dict"}},
}

static var _cache: Dictionary = {}
static var errores: Array = []

## Devuelve el contenido de la clave raíz del catálogo (o {} si falla; el motivo queda en `errores`).
static func catalogo(nombre: String) -> Dictionary:
	if _cache.has(nombre): return _cache[nombre]
	var ruta := CARPETA + nombre + ".json"
	var res: Dictionary = {}
	if not FileAccess.file_exists(ruta):
		_error("Falta el catálogo %s" % ruta)
	else:
		var f := FileAccess.open(ruta, FileAccess.READ)
		var d: Variant = JSON.parse_string(f.get_as_text()) if f else null
		if typeof(d) != TYPE_DICTIONARY:
			_error("El catálogo %s no es un JSON válido" % ruta)
		else:
			var raiz: String = ESQUEMAS[nombre]["raiz"] if ESQUEMAS.has(nombre) else nombre
			if d.has(raiz) and typeof(d[raiz]) == TYPE_DICTIONARY: res = d[raiz]
			else: _error("El catálogo %s no tiene la clave '%s'" % [ruta, raiz])
	_cache[nombre] = res
	return res

## Otra sección del mismo archivo (p. ej. "vigilante" en calidad.json); {} si falta.
static func seccion(nombre: String, clave: String) -> Dictionary:
	var ruta := CARPETA + nombre + ".json"
	if not FileAccess.file_exists(ruta): _error("Falta el catálogo %s" % ruta); return {}
	var f := FileAccess.open(ruta, FileAccess.READ)
	var d: Variant = JSON.parse_string(f.get_as_text()) if f else null
	if typeof(d) == TYPE_DICTIONARY and d.has(clave) and typeof(d[clave]) == TYPE_DICTIONARY: return d[clave]
	_error("%s no tiene la sección '%s'" % [ruta, clave]); return {}

static func existe(nombre: String, id: String) -> bool: return catalogo(nombre).has(id)

static func obtener(nombre: String, id: String) -> Dictionary:
	var c := catalogo(nombre)
	if not c.has(id):
		_error("No existe '%s' en el catálogo %s" % [id, nombre]); return {}
	return c[id]

static func v3(a: Variant) -> Vector3:
	return Vector3(a[0], a[1], a[2]) if typeof(a) == TYPE_ARRAY and a.size() == 3 else Vector3.ZERO

## null del JSON → ±infinito (para límites físicos que no existen).
static func num_o_inf(v: Variant, signo: float) -> float:
	return signo * INF if v == null else float(v)

static func _error(msg: String) -> void:
	errores.append(msg); push_warning("[Datos] " + msg)

## Revisa todos los catálogos con esquema. Devuelve la lista de problemas (vacía si todo está bien).
static func validar_todo() -> Array:
	var problemas: Array = []
	for nombre in ESQUEMAS:
		_cache.erase(nombre)
		var c := catalogo(nombre)
		if c.is_empty(): problemas.append("%s: vacío o ilegible" % nombre); continue
		for id in c:
			for campo in ESQUEMAS[nombre]["campos"]:
				var tipo: String = ESQUEMAS[nombre]["campos"][campo]
				if not c[id].has(campo): problemas.append("%s/%s: falta '%s'" % [nombre, id, campo]); continue
				if not _tipo_ok(c[id][campo], tipo): problemas.append("%s/%s: '%s' debería ser %s" % [nombre, id, campo, tipo])
		if nombre == "perfiles_planetarios_genesis":
			problemas.append_array(_validar_perfiles_planetarios_genesis(c))
	return problemas

static func _validar_perfiles_planetarios_genesis(perfiles: Dictionary) -> Array:
	var problemas: Array = []
	if perfiles.size() != 5:
		problemas.append("perfiles_planetarios_genesis: se esperaban 5 escenarios históricos")
	var semillas: Dictionary = {}
	for id in perfiles:
		var p: Dictionary = perfiles[id]
		var semilla := int(p.get("semilla", 0))
		if semilla <= 0 or semillas.has(semilla):
			problemas.append("perfiles_planetarios_genesis/%s: semilla vacía o duplicada" % id)
		semillas[semilla] = true
		if absf(float(p.get("humedad", 9.0))) > 1.0 or absf(float(p.get("temperatura", 9.0))) > 1.0:
			problemas.append("perfiles_planetarios_genesis/%s: humedad/temperatura salen del rango normalizado [-1,1]" % id)
		var recursos: Variant = p.get("recursos", [])
		if not recursos is Array or recursos.size() != 4:
			problemas.append("perfiles_planetarios_genesis/%s: se esperaban 4 recursos" % id)
		else:
			for recurso_var in recursos:
				if not recurso_var is Dictionary:
					problemas.append("perfiles_planetarios_genesis/%s: recurso no es objeto" % id)
					continue
				var recurso: Dictionary = recurso_var
				for campo in ["id", "nombre_local", "abundancia", "profundidad", "color"]:
					if not recurso.has(campo):
						problemas.append("perfiles_planetarios_genesis/%s: recurso sin %s" % [id, campo])
				if recurso.has("abundancia") and (float(recurso["abundancia"]) < 0.0 or float(recurso["abundancia"]) > 1.0):
					problemas.append("perfiles_planetarios_genesis/%s: abundancia de recurso fuera de [0,1]" % id)
		var gases: Variant = p.get("gases", [])
		var suma_gases := 0.0
		if not gases is Array or gases.is_empty():
			problemas.append("perfiles_planetarios_genesis/%s: falta composición gaseosa" % id)
		else:
			for gas_var in gases:
				if not gas_var is Dictionary:
					problemas.append("perfiles_planetarios_genesis/%s: gas no es objeto" % id)
					continue
				var gas: Dictionary = gas_var
				if not gas.has("id") or not gas.has("formula") or not gas.has("proporcion_relativa"):
					problemas.append("perfiles_planetarios_genesis/%s: gas incompleto" % id)
				else:
					var proporcion := float(gas["proporcion_relativa"])
					if proporcion < 0.0 or proporcion > 100.0:
						problemas.append("perfiles_planetarios_genesis/%s: proporción gaseosa fuera de [0,100]" % id)
					suma_gases += proporcion
		if absf(suma_gases - 100.0) > 0.01:
			problemas.append("perfiles_planetarios_genesis/%s: proporciones de gases no suman 100%%" % id)
		var elementos: Variant = p.get("abundancia_elemental_relativa", {})
		if not elementos is Dictionary or elementos.is_empty():
			problemas.append("perfiles_planetarios_genesis/%s: abundancia elemental vacía" % id)
		else:
			for elemento in elementos:
				var abundancia := float(elementos[elemento])
				if abundancia < 0.0 or abundancia > 1.0:
					problemas.append("perfiles_planetarios_genesis/%s: %s fuera de [0,1]" % [id, elemento])
	return problemas

static func _tipo_ok(v: Variant, tipo: String) -> bool:
	match tipo:
		"num": return typeof(v) == TYPE_FLOAT or typeof(v) == TYPE_INT
		"num?": return v == null or typeof(v) == TYPE_FLOAT or typeof(v) == TYPE_INT
		"str": return typeof(v) == TYPE_STRING
		"v3": return typeof(v) == TYPE_ARRAY and v.size() == 3
		"list": return typeof(v) == TYPE_ARRAY
		"bool": return typeof(v) == TYPE_BOOL
		"dict": return typeof(v) == TYPE_DICTIONARY
	return false
