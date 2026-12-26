extends Node
## ORIGIN001-E006A: Adaptación a la pantalla. Ninguna pantalla de menú, pausa ni panel de juego debe salirse de la
## vista, ni con botones táctiles grandes (teléfono de ~400 dpi) ni con vistas pequeñas o de otra proporción.
## Solo PC headless: simula la densidad con TemaHud.dpi_prueba; no sustituye probar en un teléfono real.
var fallos := 0
const TMP := "user://prueba_pantalla/"
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _dentro(c: Control, vista: Vector2) -> bool:
	var r := c.get_global_rect()
	return r.position.x >= -0.5 and r.position.y >= -0.5 and r.end.x <= vista.x + 0.5 and r.end.y <= vista.y + 0.5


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
	var carpeta0 := Partidas.carpeta
	Partidas.carpeta = TMP; Partidas.preparado = false; Partidas.activa = 1; Partidas.preparar()
	for n in 3: Partidas.borrar(n + 1)
	Partidas.escribir(1, {"version": Partida.VERSION, "semilla": 7919, "etapa": "protocelula", "completadas": [], "pulsos": 2, "mejoras": ["flagelo"], "adn": 9, "macro": [0, 0, 0], "segundos": 1830.0})
	Partidas.escribir(2, {"version": Partida.VERSION, "semilla": 42, "etapa": "protocelula", "completadas": [], "pulsos": 0, "mejoras": [], "adn": 0, "macro": [0, 0, 0], "segundos": 90.0})
	var f := FileAccess.open(Partidas.ruta(3), FileAccess.WRITE); f.store_string("{ cortado"); f.close()
	# (dpi, pantalla física, tamaño de la vista)
	var casos := [
		["PC 1280x720", 96.0, Vector2(1280, 720), Vector2(1280, 720)],
		["Moto g54 simulado (~400 dpi, 2400x1080 → vista 1280x720)", 400.0, Vector2(2400, 1080), Vector2(1280, 720)],
		["vista baja 1280x540", 400.0, Vector2(2400, 1012), Vector2(1280, 540)],
		["vista pequeña 854x480", 440.0, Vector2(1920, 1080), Vector2(854, 480)],
		["vista muy baja 800x360", 400.0, Vector2(1600, 720), Vector2(800, 360)],
	]
	for c in casos: await _caso(c[0], c[1], c[2], c[3])
	for n in 3: Partidas.borrar(n + 1)
	DirAccess.remove_absolute(TMP)
	TemaHud.dpi_prueba = 0.0; TemaHud.pantalla_prueba = Vector2.ZERO
	Partidas.carpeta = carpeta0; Partidas.preparado = false
	await _liberar_audio_de_prueba()
	print("Fallos: ", fallos)
	get_tree().quit(1 if fallos > 0 else 0)

func _caso(nombre: String, dpi: float, fisica: Vector2, vista: Vector2) -> void:
	TemaHud.dpi_prueba = dpi; TemaHud.pantalla_prueba = fisica
	var sv := SubViewport.new(); sv.size = Vector2i(vista); sv.render_target_update_mode = SubViewport.UPDATE_ALWAYS; add_child(sv)
	var m: Node = load("res://escenas/menu.tscn").instantiate(); sv.add_child(m)
	for i in 6: await get_tree().process_frame
	var fuera: Array = []
	for id in ["principal", "partidas", "codigo", "laboratorios", "opciones", "creditos"]:
		m._ir(id) if id != "principal" else null
		for i in 3: await get_tree().process_frame
		var panel: Control = m.paneles[id]
		if id == "codigo": m._abrir_importar(1); for i in 3: await get_tree().process_frame; panel = m.paneles["codigo"]
		if not _dentro(panel, vista): fuera.append("%s %s" % [id, panel.get_global_rect()])
		if id != "principal": m.nav.volver_a("principal"); m._mostrar()
	# confirmación (la más grande: borrar con 3 ranuras visibles)
	m._ir("partidas"); await get_tree().process_frame; m._borrar(1); for i in 3: await get_tree().process_frame
	if not _dentro(m.panel_conf, vista): fuera.append("confirmación %s" % m.panel_conf.get_global_rect())
	ok(fuera.is_empty(), "%s: todas las pantallas del menú caben en la vista %s%s" % [nombre, vista, "" if fuera.is_empty() else " — fuera: " + str(fuera)])
	if dpi >= 400.0:
		ok(TemaHud.minimo_toque(sv) >= 48.0, "%s: el mínimo táctil es grande (%.0f), es decir, la prueba sí fuerza el caso difícil" % [nombre, TemaHud.minimo_toque(sv)])
	m._cerrar_modal(); m.free()
	# pausa
	var p := Pausa.new(); sv.add_child(p); for i in 3: await get_tree().process_frame
	p.alternar(); for i in 3: await get_tree().process_frame
	ok(_dentro(p.panel, vista), "%s: la pausa cabe en la vista (panel %s)" % [nombre, p.panel.get_global_rect()])
	p.alternar(); p.free()
	await get_tree().process_frame
	sv.free(); await get_tree().process_frame
