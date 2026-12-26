class_name Localizacion
extends RefCounted
## Punto único para resolver y aplicar el idioma guardado del jugador.

const OPCIONES := [
	{"codigo": "auto", "nombre": "Automático"},
	{"codigo": "es", "nombre": "Español"},
	{"codigo": "en", "nombre": "English"},
	{"codigo": "zh_CN", "nombre": "简体中文"},
]
const SOPORTADOS := ["es", "en", "zh_CN"]

static func resolver(preferencia: String, idioma_sistema: String = "") -> String:
	if preferencia in SOPORTADOS:
		return preferencia
	var idioma := idioma_sistema
	if idioma.is_empty():
		idioma = OS.get_locale_language()
	idioma = idioma.replace("-", "_").to_lower()
	if idioma.begins_with("zh"):
		return "zh_CN"
	if idioma.begins_with("en"):
		return "en"
	if idioma.begins_with("es"):
		return "es"
	return "es"

static func aplicar(preferencia: String) -> String:
	var codigo := resolver(preferencia)
	TranslationServer.set_locale(codigo)
	return codigo
