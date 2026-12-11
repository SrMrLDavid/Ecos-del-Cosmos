extends Node
func _ready() -> void:
	var e: Node = load("res://escenas/origen.tscn").instantiate(); add_child(e)
	Cargador.fundir_a(0.0, 0.01)
	await get_tree().create_timer(2.5).timeout
	for h in e.get_children():
		if h is Pausa: h.alternar()
	await get_tree().create_timer(0.6).timeout
	get_viewport().get_texture().get_image().save_png("/tmp/claude-0/pausa.png")
	get_tree().quit()
