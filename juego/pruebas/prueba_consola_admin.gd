extends SceneTree
## Verifica que las herramientas de pruebas estén registradas y no dependan de una escena concreta.
## La clave solo abre la interfaz en esta sesión; no se almacena en los datos de partida.

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion: fallos += 1

func _init() -> void:
	var script := load("res://scripts/nucleo/consola_admin.gd")
	comprobar(script != null, "el script de consola de administrador se puede cargar")
	var constantes: Dictionary = script.get_script_constant_map() if script != null else {}
	comprobar(str(constantes.get("CLAVE_SHA256", "")).length() == 64, "la clave se compara mediante un resumen SHA-256 de longitud válida")
	comprobar(str(ProjectSettings.get_setting("autoload/ConsolaAdmin", "")) == "*res://scripts/nucleo/consola_admin.gd",
		"ConsolaAdmin está registrada como autoload")
	var controles := Datos.catalogo("controles")
	comprobar(controles.has("admin_consola"), "el acceso F10 está declarado en el catálogo común de controles")
	comprobar(Etapas.indice("protocelula") >= 0 and Etapas.escena_de("protocelula") != "",
		"la consola conserva la ruta de la etapa celular jugable")
	comprobar(Etapas.escena_de("criatura") == "",
		"la consola no puede prometer acceso a una etapa futura sin escena jugable")
	var modo_anterior := Partida.modo_pruebas
	Partida.modo_pruebas = true
	comprobar(not Partida.guardar(), "el modo de pruebas bloquea la escritura de ranuras normales")
	Partida.modo_pruebas = modo_anterior
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
