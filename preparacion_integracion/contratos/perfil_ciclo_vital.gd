class_name EcosPerfilCicloVital
extends RefCounted
## Describe etapas de desarrollo y cuidados sin simular crecimiento ni alterar partidas guardadas.

const MODOS_NACIMIENTO := ["division_directa", "yema", "fragmento", "espora", "huevo", "saco_vital", "gestacion", "otro"]
const CAMPOS := ["id", "estrategia_id", "modo_nacimiento", "etapas"]

static func validar(perfil: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not perfil.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	if str(perfil.id).strip_edges().is_empty() or str(perfil.estrategia_id).strip_edges().is_empty():
		errores.append("'id' y 'estrategia_id' deben ser textos no vacíos.")
	if str(perfil.modo_nacimiento) not in MODOS_NACIMIENTO:
		errores.append("Modo de nacimiento no reconocido: '%s'." % str(perfil.modo_nacimiento))
	var etapas: Variant = perfil.etapas
	if not etapas is Array or etapas.is_empty():
		errores.append("'etapas' debe ser una lista no vacía.")
		return errores
	var ids: Array[String] = []
	var ordenes: Array[int] = []
	for etapa in etapas:
		if not etapa is Dictionary:
			errores.append("Cada etapa del ciclo debe ser un objeto.")
			continue
		var id := str(etapa.get("id", "")).strip_edges()
		var orden: Variant = etapa.get("orden", null)
		if id.is_empty() or id in ids:
			errores.append("Cada etapa necesita un ID único y no vacío.")
		if not orden is int or int(orden) < 0:
			errores.append("Cada etapa necesita un orden entero no negativo.")
		else:
			if int(orden) in ordenes:
				errores.append("El orden de las etapas no puede repetirse.")
			ordenes.append(int(orden))
		ids.append(id)
		var cuidados: Variant = etapa.get("cuidados", [])
		if not cuidados is Array:
			errores.append("'cuidados' debe ser una lista.")
		else:
			for cuidado in cuidados:
				if not cuidado is String or str(cuidado).strip_edges().is_empty():
					errores.append("Cada cuidado debe ser un texto no vacío.")
					break
	ordenes.sort()
	for i in range(ordenes.size()):
		if ordenes[i] != i:
			errores.append("El orden de desarrollo debe ser continuo desde cero.")
			break
	return errores
