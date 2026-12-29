class_name EcosPerfilLocomocion
extends RefCounted
## Contrato neutral para describir locomoción sin reemplazar Escala ni SimCelula.
## Conserva por separado la referencia física y la concesión de jugabilidad ya declarada.
## Este archivo permanece en preparación_integracion/; no está conectado al runtime.

const CAMPOS := ["id", "velocidad_real_um_s", "velocidad_juego"]
const TIPOS_VALIDOS := ["deriva", "ameboide", "cilios", "flagelo", "ondulatoria", "articulada", "rodante", "aerea", "acuática", "espacial"]

static func validar(definicion: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not definicion.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	var id := str(definicion.get("id", "")).strip_edges()
	if id not in TIPOS_VALIDOS:
		errores.append("Tipo de locomoción no reconocido: '%s'." % id)
	for campo in ["velocidad_real_um_s", "velocidad_juego"]:
		var valor: Variant = definicion.get(campo)
		if not (valor is int or valor is float):
			errores.append("'%s' debe ser numérico." % campo)
		elif is_nan(float(valor)) or is_inf(float(valor)) or float(valor) < 0.0:
			errores.append("'%s' debe ser finito y no negativo." % campo)
	return errores

## Convierte una entrada del catálogo locomocion.json sin alterar sus valores originales.
static func desde_catalogo(id: String, catalogo: Dictionary) -> Dictionary:
	if not catalogo.has(id):
		return {}
	var origen: Dictionary = catalogo[id]
	return {
		"id": id,
		"velocidad_real_um_s": float(origen.get("real_um_s", -1.0)),
		"velocidad_juego": float(origen.get("juego", -1.0)),
		"unidad_velocidad_real": "µm/s",
		"unidad_velocidad_juego": "unidad_de_juego/s",
		"fuente": "res://datos/locomocion.json",
		"nota": "La velocidad de juego puede diferir de la física real por decisión explícita de diseño."
	}
