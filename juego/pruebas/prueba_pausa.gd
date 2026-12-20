extends Node
## Menú de pausa: congela y reanuda el árbol, y el nodo sigue activo mientras está en pausa.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _hay_reproductores_activos() -> bool:
	var nodo = Sonido._nodo
	if not is_instance_valid(nodo):
		return false
	for reproductor in nodo.voces:
		if is_instance_valid(reproductor) and reproductor.playing:
			return true
	for reproductor in nodo.amb:
		if is_instance_valid(reproductor) and reproductor.playing:
			return true
	if is_instance_valid(nodo.mus) and nodo.mus.playing:
		return true
	return false

func _liberar_audio_de_prueba() -> void:
	# Pide el cierre por el mismo camino de fundido que usa el juego normal.
	Sonido.ambiente("")
	Sonido.musica("")
	var espera := 0.0
	while _hay_reproductores_activos() and espera < 3.0:
		await get_tree().create_timer(0.1).timeout
		espera += 0.1
	# Deja que el hilo de mezcla libere el playback Vorbis tras el fundido.
	await get_tree().create_timer(0.45).timeout
	var nodo = Sonido._nodo
	if is_instance_valid(nodo):
		for reproductor in nodo.voces:
			if is_instance_valid(reproductor):
				reproductor.stop()
				reproductor.stream = null
		for reproductor in nodo.amb:
			if is_instance_valid(reproductor):
				reproductor.stop()
				reproductor.stream = null
		if is_instance_valid(nodo.mus):
			nodo.mus.stop()
			nodo.mus.stream = null
		if nodo.is_inside_tree():
			nodo.queue_free()
			await get_tree().process_frame
			await get_tree().process_frame
		else:
			nodo.free()
	Sonido._nodo = null
	Sonido._cache_efectos.clear()
	Sonido._cache_amb.clear()
	Sonido._ultimo_ms.clear()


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
	escena.queue_free()
	await get_tree().process_frame
	await get_tree().process_frame
	await _liberar_audio_de_prueba()
	print("Fallos: ", fallos)
	get_tree().quit(1 if fallos > 0 else 0)
