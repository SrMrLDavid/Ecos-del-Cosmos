extends SceneTree
## Ejecuta pruebas heredadas que extienden Node en un SceneTree headless.
## Uso desde CI:
## godot --headless --path juego --script res://pruebas/ci_node_test_runner.gd -- res://pruebas/prueba_audio.gd

func _initialize() -> void:
	call_deferred("_cargar_prueba")

func _cargar_prueba() -> void:
	var args := OS.get_cmdline_user_args()
	if args.is_empty():
		push_error("Falta la ruta de la prueba Node en los argumentos de usuario.")
		quit(2)
		return

	var ruta: String = str(args[0])
	var recurso := load(ruta) as Script
	if recurso == null or not recurso.can_instantiate():
		push_error("No se pudo cargar la prueba: " + ruta)
		quit(2)
		return

	var instancia: Variant = recurso.new()
	if not instancia is Node:
		push_error("La prueba no hereda de Node: " + ruta)
		quit(2)
		return

	root.add_child(instancia)
