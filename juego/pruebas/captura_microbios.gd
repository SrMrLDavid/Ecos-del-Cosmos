extends Node
## Captura de comprobación del microbio sensorial (solo para revisión; no entra en el juego).
func _ready() -> void:
	var e: Node = load("res://escenas/origen.tscn").instantiate(); add_child(e)
	Cargador.fundir_a(0.0, 0.01)
	await get_tree().create_timer(2.0).timeout
	var sc: Node = e
	if not ("sim" in sc):
		for h in e.get_children():
			if "sim" in h: sc = h
	var sim: SimCelula = sc.sim
	var n := sim.microbios.cantidad()
	for i in n:
		var m: Dictionary = sim.microbios.lista[i]
		m["pos"] = MundoMicro.envolver(sim.pos + Vector3(-8 + i * 3.0, 2.0 + (i % 3), -14 - (i % 2) * 4))
		m["vel"] = Vector3.ZERO
		if i == 1: m["estado"] = Microbios.SOBRESALTO; m["t"] = 0.0
	await get_tree().create_timer(0.25).timeout
	get_viewport().get_texture().get_image().save_png("/tmp/claude-0/cap/microbios.png")
	print("microbios=%d" % n)
	get_tree().quit()
