class_name EcosPerfilMaterialOrganico
extends RefCounted
## Parámetros semánticos de un material biológico. No crea texturas ni duplica las bibliotecas actuales.

const TIPOS := ["membrana", "tejido", "mineral", "pigmento", "secrecion"]
var tipo: String = "tejido"
var rugosidad: float = 0.7
var translucidez: float = 0.0
var variacion_color: float = 0.08
var relieve: float = 0.15
var emision: float = 0.0
var usar_doble_cara: bool = false

func validar() -> PackedStringArray:
	var errores := PackedStringArray()
	if tipo not in TIPOS:
		errores.append("Tipo de material no reconocido: '%s'." % tipo)
	for par in [
		["rugosidad", rugosidad],
		["translucidez", translucidez],
		["variacion_color", variacion_color],
		["relieve", relieve],
		["emision", emision]
	]:
		var valor := float(par[1])
		if valor < 0.0 or valor > 1.0:
			errores.append("'%s' debe estar entre 0 y 1." % str(par[0]))
	return errores

func como_diccionario() -> Dictionary:
	return {
		"tipo": tipo,
		"rugosidad": clampf(rugosidad, 0.0, 1.0),
		"translucidez": clampf(translucidez, 0.0, 1.0),
		"variacion_color": clampf(variacion_color, 0.0, 1.0),
		"relieve": clampf(relieve, 0.0, 1.0),
		"emision": clampf(emision, 0.0, 1.0),
		"usar_doble_cara": usar_doble_cara
	}
