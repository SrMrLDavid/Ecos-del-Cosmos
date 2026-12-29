class_name EcosEvaluadorClipAnatomico
extends RefCounted
## Evaluador determinista de pistas normalizadas. No crea nodos, rigs ni animaciones Godot.
## Permite probar datos y reutilizar canales con cuerpos gelatinosos, articulados o formas futuras.

static func evaluar_pista(pista: Dictionary, tiempo: float) -> Variant:
	var claves: Variant = pista.get("claves", [])
	if not claves is Array or claves.is_empty():
		return null
	var u := clampf(tiempo, 0.0, 1.0)
	var primera: Dictionary = claves[0]
	if u <= float(primera.get("u", 0.0)):
		return primera.get("valor")
	var ultima: Dictionary = claves[claves.size() - 1]
	if u >= float(ultima.get("u", 1.0)):
		return ultima.get("valor")

	for i in range(claves.size() - 1):
		var a: Dictionary = claves[i]
		var b: Dictionary = claves[i + 1]
		var ua := float(a.get("u", 0.0))
		var ub := float(b.get("u", 1.0))
		if u >= ua and u <= ub:
			var duracion := ub - ua
			var t := 0.0 if duracion <= 0.000001 else (u - ua) / duracion
			return _interpolar(a.get("valor"), b.get("valor"), t)
	return ultima.get("valor")

static func _interpolar(a: Variant, b: Variant, t: float) -> Variant:
	if (a is int or a is float) and (b is int or b is float):
		return lerpf(float(a), float(b), t)
	if a is Array and b is Array and a.size() == b.size():
		var salida: Array = []
		for i in a.size():
			var va: Variant = a[i]
			var vb: Variant = b[i]
			if (va is int or va is float) and (vb is int or vb is float):
				salida.append(lerpf(float(va), float(vb), t))
			else:
				return a.duplicate(true)
		return salida
	# Valores discretos (p. ej. estados) no se mezclan: cambian al llegar a la clave siguiente.
	return a if t < 1.0 else b

## Devuelve eventos que cruzan el intervalo. Si el tiempo retrocede, interpreta un ciclo que volvió a cero.
static func eventos_entre(clip: Dictionary, anterior: float, actual: float) -> Array:
	var eventos: Variant = clip.get("eventos", [])
	if not eventos is Array:
		return []
	var desde := clampf(anterior, 0.0, 1.0)
	var hasta := clampf(actual, 0.0, 1.0)
	if is_equal_approx(desde, hasta):
		return []
	var vuelta := hasta < desde
	var salida: Array = []
	for item in eventos:
		if not item is Dictionary:
			continue
		var u := float(item.get("u", -1.0))
		var cruzado := (u > desde and u <= hasta) if not vuelta else (u > desde or u <= hasta)
		if cruzado:
			salida.append(item.duplicate(true))
	return salida
