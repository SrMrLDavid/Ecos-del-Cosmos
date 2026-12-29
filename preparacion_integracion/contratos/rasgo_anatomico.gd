class_name EcosRasgoAnatomico
extends RefCounted
## Contrato de preparación: describe un rasgo biológico sin imponer una malla ni un rig.
## No está conectado al Genoma de runtime. Los datos son compatibles con serialización JSON.

const CAMPOS_REQUERIDOS := ["id", "familia", "funcion", "etapa_minima"]
const FAMILIAS_VALIDAS := ["membrana", "locomocion", "sensorial", "alimentacion", "defensa", "soporte", "reproduccion"]
const UNIONES_VALIDAS := ["integrada", "tejido", "articulacion", "adhesion", "colonia", "ninguna"]

## Devuelve errores legibles. Una lista vacía significa que el contrato estructural es válido.
static func validar(definicion: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS_REQUERIDOS:
		if not definicion.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores

	var id := str(definicion.get("id", "")).strip_edges()
	if id.is_empty():
		errores.append("'id' no puede estar vacío.")

	var familia := str(definicion.get("familia", ""))
	if familia not in FAMILIAS_VALIDAS:
		errores.append("Familia no reconocida: '%s'." % familia)

	var funcion := str(definicion.get("funcion", "")).strip_edges()
	if funcion.is_empty():
		errores.append("'funcion' debe describir una función biológica.")

	var etapa := int(definicion.get("etapa_minima", -1))
	if etapa < 0:
		errores.append("'etapa_minima' debe ser un entero igual o mayor que cero.")

	var union := str(definicion.get("union", "ninguna"))
	if union not in UNIONES_VALIDAS:
		errores.append("Tipo de unión no reconocido: '%s'." % union)

	var capacidades: Variant = definicion.get("capacidades", [])
	if not capacidades is Array:
		errores.append("'capacidades' debe ser una lista.")
	else:
		for capacidad in capacidades:
			if not capacidad is String or str(capacidad).strip_edges().is_empty():
				errores.append("Cada capacidad debe ser texto no vacío.")
				break

	var parametros: Variant = definicion.get("parametros", {})
	if not parametros is Dictionary:
		errores.append("'parametros' debe ser un objeto/diccionario.")

	return errores

## Normaliza solo valores opcionales; no inventa capacidades ni modifica el genoma original.
static func normalizar(definicion: Dictionary) -> Dictionary:
	var salida := definicion.duplicate(true)
	salida["union"] = str(salida.get("union", "ninguna"))
	salida["capacidades"] = salida.get("capacidades", []).duplicate(true)
	salida["parametros"] = salida.get("parametros", {}).duplicate(true)
	salida["representacion"] = salida.get("representacion", {
		"geometria": "procedural",
		"rig": "ninguno",
		"material": "biologico_base"
	}).duplicate(true)
	return salida
