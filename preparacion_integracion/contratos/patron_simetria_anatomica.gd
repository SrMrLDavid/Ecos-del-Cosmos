class_name EcosPatronSimetriaAnatomica
extends RefCounted
## Describe patrones opcionales de organización corporal. No genera ni duplica geometría.
## "ninguna" es un valor válido: los organismos pueden ser asimétricos o cambiar con el tiempo.

const MODOS := ["ninguna", "radial", "bilateral", "rotacional", "helicoidal", "colonial"]

static func validar(patron: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	if not patron.has("modo"):
		errores.append("Falta el campo 'modo'.")
		return errores
	var modo := str(patron.get("modo", ""))
	if modo not in MODOS:
		errores.append("Modo de simetría no reconocido: '%s'." % modo)
	var orden: Variant = patron.get("orden", 1)
	if not (orden is int) or int(orden) < 1:
		errores.append("'orden' debe ser un entero positivo.")
	elif modo == "bilateral" and int(orden) != 2:
		errores.append("La simetría bilateral requiere orden 2.")
	elif modo in ["radial", "rotacional", "helicoidal"] and int(orden) < 2:
		errores.append("El patrón '%s' requiere orden igual o mayor que 2." % modo)
	var eje: Variant = patron.get("eje", [0.0, 1.0, 0.0])
	if not eje is Array or eje.size() != 3:
		errores.append("'eje' debe ser un vector de tres componentes.")
	else:
		var longitud2 := 0.0
		for componente in eje:
			if not (componente is int or componente is float) or is_nan(float(componente)) or is_inf(float(componente)):
				errores.append("Las componentes del eje deben ser números finitos.")
				break
			longitud2 += float(componente) * float(componente)
		if longitud2 < 0.000001:
			errores.append("El eje no puede ser un vector nulo.")
	if patron.has("permitir_variacion") and not patron.permitir_variacion is bool:
		errores.append("'permitir_variacion' debe ser booleano.")
	return errores

static func requiere_copia_geometrica(patron: Dictionary) -> bool:
	if not validar(patron).is_empty():
		return false
	return str(patron.get("modo", "ninguna")) != "ninguna"
