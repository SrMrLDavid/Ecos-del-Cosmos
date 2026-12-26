class_name Etapas
extends RefCounted
## Escalera de evolución. Cada etapa es una escena jugable con su propia simulación, pero comparten
## Partida (guardado), Escala (tamaños), Genoma (partes) y el HUD. Añadir una etapa = añadir una fila aquí
## y una escena en scripts/etapas/<id>/. Nada más del núcleo cambia.

const LISTA := [
	{"id": "protocelula", "nombre": "Protocélula", "escena": "res://escenas/origen.tscn", "estado": "jugable",
	 "meta": "Reunir la química de la vida, dividirse y sentir los pulsos del Eco."},
	{"id": "procariota", "nombre": "Procariota", "escena": "", "estado": "planeada",
	 "meta": "Población, competidores, nutrición según el tipo y necesidades (sal, pH, temperatura)."},
	{"id": "eucariota", "nombre": "Eucariota", "escena": "", "estado": "planeada",
	 "meta": "Núcleo, orgánulos, fagocitosis y seudópodos."},
	{"id": "colonia", "nombre": "Colonia multicelular", "escena": "", "estado": "planeada",
	 "meta": "Células que cooperan y se especializan."},
	{"id": "animal", "nombre": "Animal pequeño", "escena": "", "estado": "planeada",
	 "meta": "Sistema nervioso simple, depredación y huida."},
	{"id": "criatura", "nombre": "Criatura", "escena": "", "estado": "planeada",
	 "meta": "Pez, artrópodo o molusco; salida a tierra."},
]

static func indice(id: String) -> int:
	for i in LISTA.size():
		if LISTA[i]["id"] == id: return i
	return -1

static func datos(id: String) -> Dictionary:
	var i := indice(id)
	return LISTA[i] if i >= 0 else {}

static func siguiente(id: String) -> String:
	var i := indice(id)
	return LISTA[i + 1]["id"] if i >= 0 and i + 1 < LISTA.size() else ""

static func jugable(id: String) -> bool:
	return datos(id).get("estado", "") == "jugable"

## Escena de una etapa jugable ("" si no existe o aún no es jugable). Todo cambio de etapa pasa por aquí.
static func escena_de(id: String) -> String:
	var d := datos(id)
	return str(d.get("escena", "")) if d.get("estado", "") == "jugable" else ""

## Primera etapa jugable: donde empieza una partida nueva.
static func inicial() -> String:
	for e in LISTA:
		if e["estado"] == "jugable": return e["id"]
	return ""

## Problemas de coherencia de la tabla (vacía = todo bien). Pura: no mira el disco.
static func validar() -> Array:
	var errores: Array = []
	var vistos: Array = []
	for e in LISTA:
		var id := str(e.get("id", ""))
		if id == "": errores.append("etapa sin id")
		elif id in vistos: errores.append("id repetido: " + id)
		vistos.append(id)
		var jug: bool = e.get("estado", "") == "jugable"
		if jug and str(e.get("escena", "")) == "": errores.append("%s es jugable pero no tiene escena" % id)
		if not jug and str(e.get("escena", "")) != "": errores.append("%s no es jugable pero tiene escena" % id)
		if not Escala.existe_nivel(id): errores.append("%s no tiene nivel en escalas.json" % id)
	return errores
