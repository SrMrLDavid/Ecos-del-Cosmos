class_name EcosRegistroLinaje
extends RefCounted
## Registro versionable de parentesco y procedencia genética.
## No calcula herencia, dominancia, recombinación ni mutaciones: conserva sus resultados trazables.

const CAMPOS := ["version", "organismo_id", "progenitores", "generacion", "estrategia_id", "rasgos_heredados", "variaciones"]

static func validar(registro: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not registro.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if not registro.version is int or int(registro.version) < 1:
		errores.append("'version' debe ser un entero positivo.")
	var organismo := str(registro.organismo_id).strip_edges()
	if organismo.is_empty():
		errores.append("'organismo_id' no puede estar vacío.")
	if str(registro.estrategia_id).strip_edges().is_empty():
		errores.append("'estrategia_id' no puede estar vacío.")
	if not registro.generacion is int or int(registro.generacion) < 0:
		errores.append("'generacion' debe ser un entero no negativo.")
	var progenitores: Variant = registro.progenitores
	if not progenitores is Array:
		errores.append("'progenitores' debe ser una lista.")
	else:
		var vistos: Array[String] = []
		for progenitor in progenitores:
			var id := str(progenitor).strip_edges()
			if id.is_empty() or id == organismo or id in vistos:
				errores.append("Los progenitores deben tener IDs únicos, no vacíos y distintos del descendiente.")
			vistos.append(id)
		if registro.generacion is int:
			if int(registro.generacion) == 0 and not progenitores.is_empty():
				errores.append("Un organismo fundador de generación 0 no debe declarar progenitores.")
			elif int(registro.generacion) > 0 and progenitores.is_empty():
				errores.append("Un descendiente debe declarar al menos un progenitor.")
	var heredados: Variant = registro.rasgos_heredados
	if not heredados is Array:
		errores.append("'rasgos_heredados' debe ser una lista.")
	else:
		for rasgo in heredados:
			if not rasgo is String or str(rasgo).strip_edges().is_empty():
				errores.append("Cada rasgo heredado debe ser un ID de texto no vacío.")
				break
	var variaciones: Variant = registro.variaciones
	if not variaciones is Array:
		errores.append("'variaciones' debe ser una lista.")
	else:
		for variacion in variaciones:
			if not variacion is String or str(variacion).strip_edges().is_empty():
				errores.append("Cada variación debe ser un identificador de texto no vacío.")
				break
	return errores
