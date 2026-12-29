class_name EcosResolvedorCompatibilidadAnatomica
extends RefCounted
## Evalúa si un rasgo puede añadirse a un organismo según etapa, requisitos y conectores.
## No modifica el genoma ni concede rasgos; solo devuelve un resultado explicable.

static func evaluar(
	rasgo: Dictionary,
	etapa_actual: int,
	capacidades_disponibles: Array,
	conectores_disponibles: Array,
	reglas_conectores: Dictionary
) -> Dictionary:
	var errores := EcosRasgoAnatomico.validar(rasgo)
	if not errores.is_empty():
		return {"compatible": false, "motivos": Array(errores)}
	var motivos: Array[String] = []
	if etapa_actual < int(rasgo.get("etapa_minima", 0)):
		motivos.append("Requiere etapa mínima %d; etapa actual %d." % [int(rasgo.etapa_minima), etapa_actual])
	for requisito in rasgo.get("requisitos", []):
		if requisito not in capacidades_disponibles:
			motivos.append("Falta la capacidad requerida: %s." % str(requisito))
	var requerido: Dictionary = rasgo.get("conector_requerido", {})
	if not requerido.is_empty():
		var encontrado := false
		for disponible in conectores_disponibles:
			if EcosConectorAnatomico.compatibles(requerido, disponible, reglas_conectores):
				encontrado = true
				break
		if not encontrado:
			motivos.append("No existe un conector disponible compatible con el punto de unión requerido.")
	return {"compatible": motivos.is_empty(), "motivos": motivos, "rasgo_id": str(rasgo.get("id", "")), "etapa_evaluada": etapa_actual}
