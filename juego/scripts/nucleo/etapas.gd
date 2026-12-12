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
