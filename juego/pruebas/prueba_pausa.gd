extends Node
## Menú de pausa: congela y reanuda el árbol, y el nodo sigue activo mientras está en pausa.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _ready() -> void:
	var escena: Node = load("res://escenas/origen.tscn").instantiate()
	add_child(escena)
	await get_tree().process_frame
	var p: Pausa = null
	for h in escena.get_children():
		if h is Pausa: p = h
	ok(p != null, "origen incluye el menú de pausa")
	if p:
		ok(not get_tree().paused and not p.panel.visible, "empieza sin pausa")
		p.alternar(); await get_tree().process_frame
		ok(get_tree().paused and p.panel.visible and not p.boton_pausa.visible, "alternar pausa el árbol y muestra el panel")
		ok(p.process_mode == Node.PROCESS_MODE_ALWAYS and escena.can_process() == false, "la escena se congela y la pausa sigue activa")
		p.alternar(); await get_tree().process_frame
		ok(not get_tree().paused and not p.panel.visible and p.boton_pausa.visible, "reanudar descongela")
	print("Fallos: ", fallos)
	get_tree().root.set_meta("ci_test_exit_code", 1 if fallos > 0 else 0)
	await get_tree().process_frame
	await get_tree().create_timer(0.25).timeout
	queue_free()
