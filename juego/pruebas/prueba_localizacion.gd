extends SceneTree
## Prueba de traducciones propias y selección automática.

var fallos := 0
func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var original := TranslationServer.get_locale()
	TranslationServer.set_locale("es")
	comprobar(TranslationServer.translate("MENU_CONTINUE") == "Continuar", "traducción española")
	TranslationServer.set_locale("en")
	comprobar(TranslationServer.translate("MENU_CONTINUE") == "Continue", "traducción inglesa")
	TranslationServer.set_locale("zh_CN")
	comprobar(TranslationServer.translate("MENU_CONTINUE") == "继续", "traducción china simplificada")
	comprobar(Localizacion.resolver("auto", "es_CO") == "es", "resuelve español regional")
	comprobar(Localizacion.resolver("auto", "zh_TW") == "zh_CN", "resuelve locale chino")
	comprobar(Localizacion.resolver("auto", "fr_FR") == "es", "idioma no traducido usa español de respaldo")
	TranslationServer.set_locale(original)
	print("RESULTADO localizacion fallos=", fallos)
	quit(1 if fallos > 0 else 0)
