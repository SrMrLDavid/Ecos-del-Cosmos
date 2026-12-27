extends SceneTree
## Renderiza la apertura real completa para inspeccionar sus fases, cámara y continuidad.
## Ejecuta con Xvfb + OpenGL Compatibility. Las capturas son artefactos de CI, no recursos del juego.

const TIEMPOS := [4.0, 7.35, 10.0, 16.0, 19.0, 23.0, 24.0, 24.45, 24.48, 24.5, 25.0, 26.0, 28.0, 31.5, 35.0, 36.7, 39.5]
var fallos := 0
var salida := ""

func _initialize() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	DisplayServer.window_set_size(Vector2i(1280, 720))
	root.size = Vector2i(1280, 720)
	# El arranque normal (aviso.gd) retira el velo opaco del autoload Cargador.
	# Estas capturas abren la escena directamente, así que reproducen ese mismo estado.
	var cargador := root.get_node_or_null("Cargador")
	if is_instance_valid(cargador):
		var velo := cargador.get("velo") as ColorRect
		if is_instance_valid(velo):
			velo.color.a = 0.0
		else:
			push_error("No se encontró el velo de Cargador para mostrar la escena.")
			fallos += 1
	else:
		push_error("No se encontró el autoload Cargador en el árbol de pruebas.")
		fallos += 1
	for _i in 8:
		await process_frame
	await RenderingServer.frame_post_draw
	salida = _ruta_salida()
	var error_dir := DirAccess.make_dir_recursive_absolute(salida)
	if error_dir != OK and error_dir != ERR_ALREADY_EXISTS:
		push_error("No se pudo crear la carpeta de revisión: %s" % error_dir)
		quit(1)
		return
	var temporal := "/tmp/claude-0"
	error_dir = DirAccess.make_dir_recursive_absolute(temporal)
	if error_dir != OK and error_dir != ERR_ALREADY_EXISTS:
		push_error("No se pudo preparar la carpeta temporal de capturas: %s" % error_dir)
		quit(1)
		return

	# Elegimos una semilla real cuyo mundo inicial permita un impacto protoplanetario.
	# Así la evidencia renderizada incluye contacto/fractura, no solo un sobrevuelo.
	var semilla_impacto := -1
	var mundo_impacto: Dictionary = {}
	for candidata in range(731, 771):
		var mundo_candidato: Dictionary = Partida.mundo(candidata)
		var evento_candidato: Dictionary = CatalogoEventosCosmicos.seleccionar(
			mundo_candidato.get("formacion", {}), candidata)
		if str(evento_candidato.get("id", "")) == CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
			semilla_impacto = candidata
			mundo_impacto = mundo_candidato
			break
	if semilla_impacto < 0:
		push_error("No se encontró una semilla de impacto entre 731 y 770.")
		quit(1)
		return
	Partida.semilla = semilla_impacto
	Partida._cache = mundo_impacto
	Partida._cache_sem = semilla_impacto
	print("APERTURA_EVENTO_COSMICO: semilla=", semilla_impacto,
		" evento=", CatalogoEventosCosmicos.seleccionar(mundo_impacto["formacion"], semilla_impacto).get("id"))
	Partida.etapa = "protocelula"
	Partida.completadas = []
	Partida.pulsos = 0
	Partida.mejoras = []
	Partida.adn = 0
	Partida.macro = Vector3.ZERO

	var packed := load("res://escenas/inicio.tscn") as PackedScene
	if packed == null:
		push_error("No se pudo cargar la escena real de apertura.")
		quit(1)
		return
	var apertura := packed.instantiate()
	root.add_child(apertura)
	await process_frame

	# La escena avanza con su propio _process y la semilla/datos reales de Partida.
	# Llamamos a su capturador interno después del render para conservar las fases reales.
	var fotogramas := 0
	var marcas_diagnosticadas: Dictionary = {}
	while is_instance_valid(apertura) and float(apertura.get("t")) < 39.8 and fotogramas < 12000:
		await process_frame
		await RenderingServer.frame_post_draw
		apertura.call("_capturar")
		var hechas: Dictionary = apertura.get("capturas_hechas")
		for marca in TIEMPOS:
			if hechas.has(marca) and not marcas_diagnosticadas.has(marca):
				marcas_diagnosticadas[marca] = true
				var transicion = apertura.get("transicion")
				var rect: CanvasItem = transicion.get("rect") if is_instance_valid(transicion) else null
				var raices: Dictionary = apertura.get("raices")
				var visibles: Array = []
				for clave in raices:
					var raiz: Node = raices[clave]
					if is_instance_valid(raiz) and raiz.visible:
						visibles.append(str(clave))
				print("APERTURA_ESTADO marca=", marca,
					" t_real=", apertura.get("t"),
					" fase=", apertura.get("fase"),
					" transicion_ocupada=", transicion.get("ocupada") if is_instance_valid(transicion) else false,
					" rect_visible=", rect.visible if is_instance_valid(rect) else false,
					" raices_visibles=", visibles,
					" camara=", (apertura.get("camara") as Camera3D).global_position if is_instance_valid(apertura.get("camara")) else Vector3.INF)
		fotogramas += 1

	if is_instance_valid(apertura) and float(apertura.get("t")) < 39.6:
		push_error("La apertura no alcanzó todas las marcas temporales de captura.")
		fallos += 1

	var copiados := 0
	for tiempo in TIEMPOS:
		var nombre := "cap_%s.png" % str(tiempo).replace(".", "_")
		var desde := temporal.path_join(nombre)
		var hacia := salida.path_join("apertura_" + nombre)
		if not FileAccess.file_exists(desde):
			push_error("No se generó la captura de apertura %s." % nombre)
			fallos += 1
			continue
		var imagen := Image.load_from_file(desde)
		if imagen == null or imagen.is_empty() or imagen.get_width() != 1280 or imagen.get_height() != 720:
			push_error("Captura de apertura vacía o de tamaño incorrecto: %s." % nombre)
			fallos += 1
			continue
		var puntos_visibles := 0
		var puntos_centro := 0
		var luminancia_total := 0.0
		var muestras_luminancia := 0
		for y in range(20, imagen.get_height(), 24):
			for x in range(20, imagen.get_width(), 24):
				var luminancia := imagen.get_pixel(x, y).get_luminance()
				luminancia_total += luminancia
				muestras_luminancia += 1
				if luminancia > 0.025:
					puntos_visibles += 1
					if x >= 320 and x <= 960 and y >= 120 and y <= 620:
						puntos_centro += 1
		var luminancia_promedio := luminancia_total / float(maxi(muestras_luminancia, 1))
		var diagnostico := salida.path_join("diagnostico_" + nombre)
		if not _copiar(desde, diagnostico):
			fallos += 1
			continue
		print("APERTURA_PIXELES nombre=", nombre,
			" puntos_visibles=", puntos_visibles,
			" puntos_centro=", puntos_centro,
			" luminancia_promedio=", luminancia_promedio)
		# Un espacio profundo puede tener pocos puntos luminosos, pero no debe ser negro:
		# exigimos detalle en el centro (cuerpo/impacto) y luz media por encima del fondo puro.
		if puntos_centro < 8 or luminancia_promedio <= 0.010:
			push_error("La captura de apertura parece negra: %s." % nombre)
			fallos += 1
			continue
		if _copiar(desde, hacia):
			copiados += 1
		else:
			fallos += 1

	if is_instance_valid(apertura):
		apertura.queue_free()
		await process_frame
		await process_frame
	await _liberar_audio()

	if copiados != TIEMPOS.size():
		push_error("Capturas de apertura copiadas: %d/%d." % [copiados, TIEMPOS.size()])
	else:
		print("APERTURA_VISUAL_OK: %d capturas 1280x720; %d fotogramas renderizados." % [copiados, fotogramas])
	print("RESULTADO apertura fallos=", fallos)
	quit(1 if fallos > 0 else 0)

func _ruta_salida() -> String:
	var raiz := OS.get_environment("GITHUB_WORKSPACE")
	if raiz.is_empty():
		raiz = ProjectSettings.globalize_path("res://..")
	return raiz.path_join("artifacts/visual-review")

func _copiar(desde: String, hacia: String) -> bool:
	var entrada := FileAccess.open(desde, FileAccess.READ)
	if entrada == null:
		push_error("No se pudo abrir la captura temporal: %s" % desde)
		return false
	var salida_archivo := FileAccess.open(hacia, FileAccess.WRITE)
	if salida_archivo == null:
		entrada.close()
		push_error("No se pudo escribir la captura de revisión: %s" % hacia)
		return false
	salida_archivo.store_buffer(entrada.get_buffer(entrada.get_length()))
	entrada.close()
	salida_archivo.close()
	return true

func _liberar_audio() -> void:
	Sonido.ambiente("")
	Sonido.musica("")
	var nodo = Sonido._nodo
	if is_instance_valid(nodo):
		for reproductor in nodo.voces:
			reproductor.stop()
			reproductor.stream = null
		for reproductor in nodo.amb:
			reproductor.stop()
			reproductor.stream = null
		if is_instance_valid(nodo.mus):
			nodo.mus.stop()
			nodo.mus.stream = null
		nodo.queue_free()
		await process_frame
		await process_frame
	Sonido._nodo = null
	Sonido._cache_efectos.clear()
	Sonido._cache_amb.clear()
	Sonido._ultimo_ms.clear()
