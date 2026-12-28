class_name EcosEstrategiaReproductiva
extends RefCounted
## Describe una estrategia reproductiva sin ejecutar cruces ni crear descendientes.
## La simulación de cada etapa conserva la autoridad sobre sus reglas biológicas.

const MECANISMOS_VALIDOS := ["fision_binaria", "gemacion", "fragmentacion", "esporas", "partenogenesis", "hermafrodita_cruzada", "sexual"]
const NACIMIENTOS_VALIDOS := ["division_directa", "yema", "fragmento", "espora", "huevo", "saco_vital", "gestacion", "otro"]
const VARIACION_VALIDA := ["clonacion_determinista", "mutacion_opcional", "recombinacion", "herencia_combinada"]
const ESTADOS_VALIDOS := ["runtime_observado", "propuesto_no_runtime"]
const CAMPOS := ["id", "mecanismo", "participantes_min", "participantes_max", "modo_nacimiento", "variacion_genetica", "estado"]

static func validar(definicion: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not definicion.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(definicion.id).strip_edges().is_empty():
		errores.append("'id' no puede estar vacío.")
	if str(definicion.mecanismo) not in MECANISMOS_VALIDOS:
		errores.append("Mecanismo reproductivo no reconocido: '%s'." % str(definicion.mecanismo))
	if str(definicion.modo_nacimiento) not in NACIMIENTOS_VALIDOS:
		errores.append("Modo de nacimiento no reconocido: '%s'." % str(definicion.modo_nacimiento))
	if str(definicion.variacion_genetica) not in VARIACION_VALIDA:
		errores.append("Modelo de variación genética no reconocido: '%s'." % str(definicion.variacion_genetica))
	if str(definicion.estado) not in ESTADOS_VALIDOS:
		errores.append("Estado de implementación no reconocido: '%s'." % str(definicion.estado))
	var minimo: Variant = definicion.participantes_min
	var maximo: Variant = definicion.participantes_max
	if not minimo is int or not maximo is int or int(minimo) < 1 or int(maximo) < int(minimo) or int(maximo) > 2:
		errores.append("El número de participantes debe ser un intervalo entero válido entre 1 y 2.")
	elif str(definicion.mecanismo) in ["fision_binaria", "gemacion", "fragmentacion", "esporas", "partenogenesis"] and (int(minimo) != 1 or int(maximo) != 1):
		errores.append("Este mecanismo asexual debe declarar un solo organismo progenitor.")
	elif str(definicion.mecanismo) in ["sexual", "hermafrodita_cruzada"] and int(minimo) < 2:
		errores.append("La reproducción sexual o hermafrodita cruzada requiere al menos dos participantes.")
	if str(definicion.mecanismo) == "fision_binaria" and str(definicion.modo_nacimiento) != "division_directa":
		errores.append("La fisión binaria debe usar 'division_directa'.")
	return errores
