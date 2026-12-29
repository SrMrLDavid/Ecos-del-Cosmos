class_name EcosIntencionConductual
extends RefCounted
## Resultado propuesto por una política de comportamiento. No mueve al organismo ni cambia su estado.

const ACCIONES_VALIDAS := ["ninguna", "mover", "acercarse", "alejarse", "orientarse", "alimentarse", "emitir_senal", "protegerse", "descansar", "reproducirse", "explorar"]
const CAMPOS := ["id", "accion", "prioridad", "confianza"]

static func validar(intencion: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not intencion.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(intencion.id).strip_edges().is_empty():
		errores.append("'id' no puede estar vacío.")
	if str(intencion.accion) not in ACCIONES_VALIDAS:
		errores.append("Acción conductual no reconocida: '%s'." % str(intencion.accion))
	var prioridad: Variant = intencion.prioridad
	if not prioridad is int or int(prioridad) < 0 or int(prioridad) > 100:
		errores.append("'prioridad' debe ser un entero entre 0 y 100.")
	var confianza: Variant = intencion.confianza
	if not (confianza is int or confianza is float) or is_nan(float(confianza)) or is_inf(float(confianza)) or float(confianza) < 0.0 or float(confianza) > 1.0:
		errores.append("'confianza' debe estar entre 0 y 1.")
	if intencion.has("direccion"):
		if not intencion.direccion is Vector3:
			errores.append("'direccion' debe ser Vector3.")
		else:
			var d: Vector3 = intencion.direccion
			if is_nan(d.x) or is_nan(d.y) or is_nan(d.z) or is_inf(d.x) or is_inf(d.y) or is_inf(d.z):
				errores.append("'direccion' debe tener componentes finitos.")
	if intencion.has("estimulo_id") and str(intencion.estimulo_id).strip_edges().is_empty():
		errores.append("'estimulo_id' no puede estar vacío cuando se incluye.")
	return errores

static func normalizar(intencion: Dictionary) -> Dictionary:
	var salida := intencion.duplicate(true)
	if salida.get("direccion") is Vector3:
		var d: Vector3 = salida.direccion
		salida.direccion = d.normalized() if d.length_squared() > 0.000001 else Vector3.ZERO
	return salida
