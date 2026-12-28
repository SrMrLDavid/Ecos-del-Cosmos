class_name EcosEstimuloSensorial
extends RefCounted
## Observación sensorial normalizada. Intensidad/confianza son 0..1; distancia declara unidad; tiempo_s es reloj de etapa.
## No detecta estímulos ni altera la simulación.
## Las fuentes físicas siguen siendo responsabilidad de cada mundo/etapa.

const MODALIDADES_VALIDAS := ["luz", "quimica", "mecanica", "termica", "acustica", "resonancia", "electrica", "visual", "contacto", "otra"]
const UNIDADES_DISTANCIA_VALIDAS := ["m", "mm", "µm", "unidad_de_juego", "sin_distancia"]
const CAMPOS := ["id", "modalidad", "intensidad", "distancia", "unidad_distancia", "direccion", "confianza", "tiempo_s", "fuente"]

static func validar(dato: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not dato.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(dato.id).strip_edges().is_empty():
		errores.append("'id' no puede estar vacío.")
	if str(dato.modalidad) not in MODALIDADES_VALIDAS:
		errores.append("Modalidad sensorial no reconocida: '%s'." % str(dato.modalidad))
	for campo in ["intensidad", "distancia", "confianza", "tiempo_s"]:
		var valor: Variant = dato[campo]
		if not (valor is int or valor is float):
			errores.append("'%s' debe ser numérico." % campo)
			continue
		if is_nan(float(valor)) or is_inf(float(valor)):
			errores.append("'%s' debe ser finito." % campo)
		elif campo == "distancia" or campo == "tiempo_s":
			if float(valor) < 0.0:
				errores.append("'%s' no puede ser negativo." % campo)
		elif float(valor) < 0.0 or float(valor) > 1.0:
			errores.append("'%s' debe estar entre 0 y 1." % campo)
	if str(dato.unidad_distancia) not in UNIDADES_DISTANCIA_VALIDAS:
		errores.append("Unidad de distancia no reconocida: '%s'." % str(dato.unidad_distancia))
	if not dato.direccion is Vector3:
		errores.append("'direccion' debe ser Vector3.")
	else:
		var d: Vector3 = dato.direccion
		if is_nan(d.x) or is_nan(d.y) or is_nan(d.z) or is_inf(d.x) or is_inf(d.y) or is_inf(d.z):
			errores.append("'direccion' debe tener componentes finitos.")
	if str(dato.fuente).strip_edges().is_empty():
		errores.append("'fuente' debe identificar el sistema que produjo la observación.")
	return errores

static func normalizar(dato: Dictionary) -> Dictionary:
	var salida := dato.duplicate(true)
	if salida.get("direccion") is Vector3:
		var d: Vector3 = salida.direccion
		salida.direccion = d.normalized() if d.length_squared() > 0.000001 else Vector3.ZERO
	return salida
