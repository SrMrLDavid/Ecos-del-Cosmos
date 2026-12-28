class_name EcosPerfilSensorial
extends RefCounted
## Describe las capacidades y límites de un sensor. No crea sensores ni calcula percepción.

const MODALIDADES_VALIDAS := ["luz", "quimica", "mecanica", "termica", "acustica", "resonancia", "electrica", "visual", "contacto", "otra"]
const CAMPOS := ["id", "modalidad", "umbral", "sensibilidad"]

static func validar(perfil: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not perfil.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(perfil.id).strip_edges().is_empty():
		errores.append("'id' no puede estar vacío.")
	if str(perfil.modalidad) not in MODALIDADES_VALIDAS:
		errores.append("Modalidad sensorial no reconocida: '%s'." % str(perfil.modalidad))
	for campo in ["umbral", "sensibilidad"]:
		var valor: Variant = perfil[campo]
		if not (valor is int or valor is float) or is_nan(float(valor)) or is_inf(float(valor)):
			errores.append("'%s' debe ser numérico y finito." % campo)
		elif campo == "umbral" and (float(valor) < 0.0 or float(valor) > 1.0):
			errores.append("'umbral' debe estar entre 0 y 1.")
		elif campo == "sensibilidad" and float(valor) <= 0.0:
			errores.append("'sensibilidad' debe ser mayor que cero.")
	if perfil.has("alcance"):
		var alcance: Variant = perfil.alcance
		if not (alcance is int or alcance is float) or is_nan(float(alcance)) or is_inf(float(alcance)) or float(alcance) < 0.0:
			errores.append("'alcance' debe ser finito y no negativo.")
	if perfil.has("coste") and (not (perfil.coste is int or perfil.coste is float) or is_nan(float(perfil.coste)) or is_inf(float(perfil.coste)) or float(perfil.coste) < 0.0):
		errores.append("'coste' debe ser finito y no negativo.")
	var capacidades: Variant = perfil.get("capacidades_requeridas", [])
	if not capacidades is Array:
		errores.append("'capacidades_requeridas' debe ser una lista.")
	else:
		for capacidad in capacidades:
			if not capacidad is String or str(capacidad).strip_edges().is_empty():
				errores.append("Las capacidades requeridas deben ser textos no vacíos.")
				break
	return errores
