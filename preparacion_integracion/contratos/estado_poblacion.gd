class_name EcosEstadoPoblacion
extends RefCounted
## Instantánea agregada de una población. No contiene ni actualiza agentes individuales.

const CAMPOS := ["id", "perfil_id", "cantidad", "capacidad_habitat", "conteo_etapas", "presion_recursos", "tendencia"]

static func validar(estado: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not estado.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(estado.id).strip_edges().is_empty() or str(estado.perfil_id).strip_edges().is_empty():
		errores.append("'id' y 'perfil_id' deben ser textos no vacíos.")
	for campo in ["cantidad", "capacidad_habitat"]:
		var valor: Variant = estado[campo]
		if not valor is int or int(valor) < (0 if campo == "cantidad" else 1):
			errores.append("'%s' debe ser un entero válido." % campo)
	if estado.cantidad is int and estado.capacidad_habitat is int and int(estado.cantidad) > int(estado.capacidad_habitat):
		errores.append("La cantidad supera la capacidad declarada del hábitat.")
	var conteos: Variant = estado.conteo_etapas
	if not conteos is Dictionary:
		errores.append("'conteo_etapas' debe ser un objeto.")
	else:
		var suma := 0
		for etapa in conteos:
			var n: Variant = conteos[etapa]
			if not n is int or int(n) < 0:
				errores.append("Cada conteo por etapa debe ser un entero no negativo.")
			else:
				suma += int(n)
		if estado.get("conteo_etapas_completo", false) and estado.cantidad is int and suma != int(estado.cantidad):
			errores.append("La suma de etapas debe coincidir con la cantidad cuando el desglose se marca completo.")
	for campo in ["presion_recursos", "tendencia"]:
		var valor: Variant = estado[campo]
		if not (valor is int or valor is float) or is_nan(float(valor)) or is_inf(float(valor)):
			errores.append("'%s' debe ser numérico y finito." % campo)
		elif campo == "presion_recursos" and (float(valor) < 0.0 or float(valor) > 1.0):
			errores.append("'presion_recursos' debe estar entre 0 y 1.")
		elif campo == "tendencia" and (float(valor) < -1.0 or float(valor) > 1.0):
			errores.append("'tendencia' debe estar entre -1 y 1.")
	return errores
