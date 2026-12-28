class_name EcosPerfilLODPoblacional
extends RefCounted
## Declara umbrales y frecuencias para resumir poblaciones lejanas.
## Los valores deben calibrarse con pruebas; no son garantías de rendimiento.

const UNIDADES_DISTANCIA := ["m", "mm", "µm", "unidad_de_mundo", "unidad_de_juego"]
const CAMPOS := ["id", "unidad_distancia", "distancia_detalle", "distancia_grupo", "distancia_agregada", "intervalo_grupo_s", "intervalo_agregado_s", "intervalo_dormante_s", "max_individuos_detallados"]

static func validar(perfil: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not perfil.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(perfil.id).strip_edges().is_empty():
		errores.append("'id' no puede estar vacío.")
	if str(perfil.unidad_distancia) not in UNIDADES_DISTANCIA:
		errores.append("Unidad de distancia no reconocida.")
	var distancias: Array = []
	for campo in ["distancia_detalle", "distancia_grupo", "distancia_agregada"]:
		var valor: Variant = perfil[campo]
		if not (valor is int or valor is float) or is_nan(float(valor)) or is_inf(float(valor)) or float(valor) < 0.0:
			errores.append("'%s' debe ser finito y no negativo." % campo)
		else:
			distancias.append(float(valor))
	if distancias.size() == 3 and not (distancias[0] < distancias[1] and distancias[1] < distancias[2]):
		errores.append("Los umbrales deben crecer: detalle < grupo < agregado.")
	for campo in ["intervalo_grupo_s", "intervalo_agregado_s", "intervalo_dormante_s"]:
		var valor: Variant = perfil[campo]
		if not (valor is int or valor is float) or is_nan(float(valor)) or is_inf(float(valor)) or float(valor) <= 0.0:
			errores.append("'%s' debe ser finito y mayor que cero." % campo)
	if perfil.intervalo_grupo_s is int or perfil.intervalo_grupo_s is float:
		if perfil.intervalo_agregado_s is int or perfil.intervalo_agregado_s is float:
			if float(perfil.intervalo_agregado_s) < float(perfil.intervalo_grupo_s):
				errores.append("La actualización agregada no debe ser más frecuente que la de grupo.")
	if perfil.intervalo_dormante_s is int or perfil.intervalo_dormante_s is float:
		if perfil.intervalo_agregado_s is int or perfil.intervalo_agregado_s is float:
			if float(perfil.intervalo_dormante_s) < float(perfil.intervalo_agregado_s):
				errores.append("La actualización dormante no debe ser más frecuente que la agregada.")
	if not perfil.max_individuos_detallados is int or int(perfil.max_individuos_detallados) < 1:
		errores.append("'max_individuos_detallados' debe ser un entero positivo.")
	return errores
