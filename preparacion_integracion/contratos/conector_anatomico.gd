class_name EcosConectorAnatomico
extends RefCounted
## Punto abstracto de unión entre rasgos. No presupone huesos, rig ni forma corporal.
## Una célula puede usar anclajes de membrana; una criatura multicelular podrá usar
## interfaces de tejido/articulación. El conector describe compatibilidad, no construye mallas.

const TIPOS := ["integrado", "anclaje_membrana", "anclaje_tecido", "articulacion", "adhesion", "colonia", "sensorial", "abertura"]
const CARGAS := ["ninguna", "baja", "media", "alta", "estructural"]

static func validar(definicion: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in ["id", "tipo", "interfaces"]:
		if not definicion.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(definicion.id).strip_edges().is_empty():
		errores.append("El identificador del conector no puede estar vacío.")
	if str(definicion.tipo) not in TIPOS:
		errores.append("Tipo de conector desconocido: '%s'." % str(definicion.tipo))
	if not definicion.interfaces is Array or definicion.interfaces.is_empty():
		errores.append("'interfaces' debe ser una lista no vacía.")
	else:
		for interfaz in definicion.interfaces:
			if not interfaz is String or str(interfaz).strip_edges().is_empty():
				errores.append("Cada interfaz debe ser texto no vacío.")
				break
	var carga := str(definicion.get("carga_maxima", "ninguna"))
	if carga not in CARGAS:
		errores.append("Carga máxima desconocida: '%s'." % carga)
	var multiplicidad := int(definicion.get("multiplicidad", 1))
	if multiplicidad < 1:
		errores.append("'multiplicidad' debe ser al menos 1.")
	return errores

static func compatibles(a: Dictionary, b: Dictionary, reglas: Dictionary) -> bool:
	if not validar(a).is_empty() or not validar(b).is_empty():
		return false
	var pares: Array = reglas.get("pares_permitidos", [])
	var par_ab := str(a.tipo) + "|" + str(b.tipo)
	var par_ba := str(b.tipo) + "|" + str(a.tipo)
	if par_ab not in pares and par_ba not in pares:
		return false
	for interfaz in a.interfaces:
		if interfaz in b.interfaces:
			return true
	return false
