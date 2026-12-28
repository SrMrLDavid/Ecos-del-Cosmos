class_name EcosClipAnatomico
extends RefCounted
## Clip abstracto independiente del rig: canales normalizados y eventos semánticos.
## No asume FPS ni unidades de tiempo del formato Spore; el tiempo aquí es normalizado 0..1.

const CANALES := ["raiz", "cuerpo", "apendice", "rostro", "sensor", "membrana"]
const TIPOS_EVENTO := ["contacto", "ingesta", "daño", "señal", "sonido", "particula", "cambio_estado"]

static func validar(clip: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	if str(clip.get("id", "")).strip_edges().is_empty():
		errores.append("El clip necesita un id.")
	var pistas: Variant = clip.get("pistas", [])
	if not pistas is Array:
		errores.append("'pistas' debe ser una lista.")
		return errores
	for i in pistas.size():
		var pista: Variant = pistas[i]
		if not pista is Dictionary:
			errores.append("La pista %d no es un objeto." % i)
			continue
		var canal := str(pista.get("canal", ""))
		if canal not in CANALES:
			errores.append("Canal no reconocido en pista %d: '%s'." % [i, canal])
		var claves: Variant = pista.get("claves", [])
		if not claves is Array or claves.is_empty():
			errores.append("La pista %d necesita claves." % i)
			continue
		var anterior := -1.0
		for clave in claves:
			if not clave is Dictionary:
				errores.append("Clave no válida en pista %d." % i)
				continue
			var u := float(clave.get("u", -1.0))
			if u < 0.0 or u > 1.0 or u < anterior:
				errores.append("Los tiempos normalizados deben estar ordenados entre 0 y 1.")
				break
			anterior = u
	var eventos: Variant = clip.get("eventos", [])
	if not eventos is Array:
		errores.append("'eventos' debe ser una lista.")
	else:
		for evento in eventos:
			if not evento is Dictionary:
				errores.append("Evento de clip no válido.")
				continue
			var tipo := str(evento.get("tipo", ""))
			var u := float(evento.get("u", -1.0))
			if tipo not in TIPOS_EVENTO:
				errores.append("Tipo de evento no reconocido: '%s'." % tipo)
			if u < 0.0 or u > 1.0:
				errores.append("El tiempo de evento debe estar entre 0 y 1.")
	return errores
