class_name EcosSelectorIntencionConductual
extends RefCounted
## Arbitraje determinista entre intenciones ya calculadas.
## No genera objetivos, no aprende y no reemplaza la lógica de SimCelula.

static func seleccionar(candidatas: Array) -> Dictionary:
	var elegida: Dictionary = {}
	var prioridad_elegida := -1
	var confianza_elegida := -1.0
	for candidata in candidatas:
		if not candidata is Dictionary:
			continue
		if not EcosIntencionConductual.validar(candidata).is_empty():
			continue
		var prioridad := int(candidata.prioridad)
		var confianza := float(candidata.confianza)
		if prioridad > prioridad_elegida or (prioridad == prioridad_elegida and confianza > confianza_elegida):
			prioridad_elegida = prioridad
			confianza_elegida = confianza
			elegida = candidata.duplicate(true)
	return elegida
