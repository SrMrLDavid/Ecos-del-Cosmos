class_name PerfilesPlanetariosGenesis
extends RefCounted
## Conserva íntegros los cinco escenarios históricos.
## Esta capa prepara una vista gráfica; no convierte humedad a una medición real
## ni temperatura normalizada a Kelvin.

const CATALOGO := "perfiles_planetarios_genesis"
const ADAPTACION_VISUAL := {
	"oryos": {"familia": "oceanico", "atmosfera": "nitrogeno_oxigeno", "agua": true},
	"iriion": {"familia": "helado", "atmosfera": "nitrogeno", "agua": false},
	"velos": {"familia": "rocoso", "atmosfera": "co2_densa", "agua": false},
	"zarion": {"familia": "rocoso", "atmosfera": "co2", "agua": false},
	"oryeth": {"familia": "rocoso", "atmosfera": "nitrogeno_oxigeno", "agua": true}
}

static func listar_ids() -> Array:
	var ids: Array = Datos.catalogo(CATALOGO).keys()
	ids.sort()
	return ids

static func obtener(id: String) -> Dictionary:
	return Datos.obtener(CATALOGO, id).duplicate(true)

## Devuelve un diccionario exclusivo de presentación para PlanetaProc.
## Los datos originales quedan anidados, sin reinterpretarse ni modificarse.
static func para_vista(id: String) -> Dictionary:
	var original := obtener(id)
	if original.is_empty() or not ADAPTACION_VISUAL.has(id):
		return {}
	var adaptacion: Dictionary = ADAPTACION_VISUAL[id]
	return {
		"nombre": str(original.get("nombre", id)) + " · GENESIS",
		"familia": str(adaptacion["familia"]),
		"atmosfera": str(adaptacion["atmosfera"]),
		"temperatura_visual": float(original.get("temperatura", 0.0)),
		"humedad_visual": float(original.get("humedad", 0.0)),
		"factor_relieve_visual": float(original.get("relieve", 1.0)),
		"agua_visual": bool(adaptacion["agua"]),
		"genesis_id": id,
		"semilla_genesis": int(original.get("semilla", 1)),
		"perfil_genesis": original
	}

static func resumen_laboratorio(id: String) -> String:
	var p := obtener(id)
	if p.is_empty():
		return "Escenario GENESIS no disponible."
	var recursos: Array[String] = []
	for r_var in p.get("recursos", []):
		var r: Dictionary = r_var
		recursos.append("%s (%.0f%%)" % [str(r.get("nombre_local", r.get("id", ""))), float(r.get("abundancia", 0.0)) * 100.0])
	var gases: Array[String] = []
	for g_var in p.get("gases", []):
		var g: Dictionary = g_var
		gases.append("%s %.0f%%" % [str(g.get("formula", g.get("id", ""))), float(g.get("proporcion_relativa", 0.0))])
	return "%s\nEscenario ilustrativo GENESIS · semilla %d\nGravedad (dato histórico, unidad no especificada): %.2f\nTemperatura normalizada del prototipo: %.2f\nHumedad normalizada del prototipo: %.2f\nNivel de océano (escala del prototipo): %.2f · Relieve: %.2f\nAtmósfera (proporción histórica): %s\nRecursos: %s" % [
		str(p.get("nombre", id)), int(p.get("semilla", 0)), float(p.get("gravedad", 0.0)),
		float(p.get("temperatura", 0.0)), float(p.get("humedad", 0.0)),
		float(p.get("nivel_oceano", 0.0)), float(p.get("relieve", 1.0)),
		", ".join(gases), "; ".join(recursos)
	]

static func resumen_elementos(id: String) -> String:
	var p := obtener(id)
	if p.is_empty():
		return ""
	var claves: Array = p.get("abundancia_elemental_relativa", {}).keys()
	claves.sort()
	var partes: Array[String] = []
	for elemento in claves:
		partes.append("%s: %.2f" % [str(elemento), float(p["abundancia_elemental_relativa"][elemento])])
	return "Abundancia elemental relativa histórica (no fracción de masa validada): " + ", ".join(partes)
