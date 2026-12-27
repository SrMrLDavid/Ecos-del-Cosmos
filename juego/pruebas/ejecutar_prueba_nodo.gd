extends SceneTree
## Ejecuta una prueba que hereda de Node dentro de un SceneTree real.
## Uso: godot --headless --path juego --script res://pruebas/ejecutar_prueba_nodo.gd -- res://pruebas/prueba_audio.gd

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var argumentos := OS.get_cmdline_user_args()
	if argumentos.is_empty():
		push_error("Falta la ruta de la prueba Node después de --")
		quit(2)
		return
	var ruta := str(argumentos[0])
	var script: Script = load(ruta)
	if script == null:
		push_error("No se pudo cargar la prueba: " + ruta)
		quit(2)
		return
	var instancia: Variant = script.new()
	if not instancia is Node:
		push_error("La prueba no hereda de Node: " + ruta)
		quit(2)
		return
	root.add_child(instancia)
