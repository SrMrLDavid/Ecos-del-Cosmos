extends Node2D

# Superficie top-down de Ecos del Cosmos.
# El mapa y sus objetos se generan a partir de la semilla del planeta.

const TAMANO_MUNDO := Vector2(2600.0, 1800.0)
const RADIO_INTERACCION := 58.0
const RADIO_ESCANEO := 270.0
const VELOCIDAD_BASE := 205.0
const NOMBRE_RESONADOR := "Resonador Primario"
const NOMBRE_ECO := "Eco Naciente"

var planeta_actual: Node2D = null
var nombre_planeta := "Planeta desconocido"
var semilla_planeta := 731
var color_cielo := Color("#101b35")
var color_suelo := Color("#526b55")
var color_resonador := Color("#8cecff")
var color_eco := Color("#b8a1ff")
var nombre_bioma := "Bioma templado"
var descripcion_bioma := "Condiciones moderadas"
var temperatura_objetivo := 21.0
var peligro_oxigeno := 0.0

var jugador_posicion := Vector2(1300.0, 900.0)
var velocidad_actual := VELOCIDAD_BASE
var energia := 100.0
var oxigeno := 100.0
var temperatura := 21.0
var estatica := 0.0
var cristales := 0
var resonador_posicion := Vector2.ZERO
var resonador_descubierto := false
var eco_observado := false
var cerca_del_resonador := false
var cerca_del_eco := false
var eco_posicion := Vector2.ZERO
var eco_tiempo := 0.0
var eco_direccion := 1.0
var tiempo_juego := 0.0
var tiempo_escaneo := 0.0
var tiempo_autoguardado := 0.0
const INTERVALO_AUTOGUARDADO := 5.0
var pulso_escaneo := 0.0
var cuaderno_abierto := false
var aviso := "Explora el planeta y observa las señales de vida."
var aviso_tiempo := 5.0
var recursos: Array[Dictionary] = []
var decoracion: Array[Dictionary] = []
var rng := RandomNumberGenerator.new()

var camara: Camera2D
var interfaz: CanvasLayer
var titulo_label: Label
var bioma_label: Label
var instrucciones_label: Label
var estado_label: Label
var estadisticas_label: Label
var inventario_label: Label
var cuaderno_fondo: ColorRect
var cuaderno_texto: RichTextLabel


func _ready() -> void:
	crear_interfaz()
	camara = Camera2D.new()
	camara.name = "CamaraSuperficie"
	camara.position = jugador_posicion
	camara.position_smoothing_enabled = true
	camara.position_smoothing_speed = 5.0
	camara.limit_left = 0
	camara.limit_top = 0
	camara.limit_right = int(TAMANO_MUNDO.x)
	camara.limit_bottom = int(TAMANO_MUNDO.y)
	add_child(camara)
	camara.make_current()


func iniciar(planeta: Node2D, ya_descubierto: bool = false, eco_observado_previo: bool = false, estado_guardado: Dictionary = {}) -> void:
	planeta_actual = planeta
	if is_instance_valid(planeta_actual):
		nombre_planeta = str(planeta_actual.get("nombre_planeta"))
		semilla_planeta = int(planeta_actual.get("semilla"))
		var color_planeta: Color = planeta_actual.get("color_planeta")
		color_suelo = color_planeta.darkened(0.25)
		color_cielo = Color("#101b35").lerp(color_planeta.darkened(0.72), 0.48)
		color_resonador = color_planeta.lightened(0.45).lerp(Color("#e8fbff"), 0.35)

	rng.seed = semilla_planeta
	configurar_bioma()
	jugador_posicion = TAMANO_MUNDO * Vector2(0.32, 0.52)
	energia = 100.0
	oxigeno = 100.0
	temperatura = temperatura_objetivo
	estatica = 0.0
	cristales = 0
	resonador_descubierto = ya_descubierto
	eco_observado = eco_observado_previo
	cerca_del_resonador = false
	cerca_del_eco = false
	tiempo_juego = 0.0
	tiempo_escaneo = 0.0
	pulso_escaneo = 0.0
	cuaderno_abierto = false
	tiempo_autoguardado = 0.0
	aviso = "Bioma detectado: " + nombre_bioma + ". Explora con WASD o las flechas."
	aviso_tiempo = 7.0
	generar_mundo()
	restaurar_estado_superficie(estado_guardado)
	actualizar_interfaz()
	queue_redraw()
	print("SUPERFICIE TOP-DOWN GENERADA: ", nombre_planeta, " | bioma: ", nombre_bioma, " | semilla: ", semilla_planeta)


func configurar_bioma() -> void:
	match posmod(semilla_planeta, 6):
		0:
			nombre_bioma = "Tundra cristalina"
			descripcion_bioma = "Frío intenso y oxígeno reducido"
			temperatura_objetivo = -18.0
			peligro_oxigeno = 0.12
			color_suelo = Color("#8ba6b7")
			color_eco = Color("#a8eaff")
		1:
			nombre_bioma = "Desierto ferruginoso"
			descripcion_bioma = "Calor y desgaste por exposición"
			temperatura_objetivo = 42.0
			peligro_oxigeno = 0.08
			color_suelo = Color("#a96e4c")
			color_eco = Color("#ffc28a")
		2:
			nombre_bioma = "Bosque bioluminiscente"
			descripcion_bioma = "Un ecosistema rico en señales luminosas"
			temperatura_objetivo = 19.0
			peligro_oxigeno = 0.0
			color_suelo = Color("#286d63")
			color_eco = Color("#9bffdc")
		3:
			nombre_bioma = "Llanura templada"
			descripcion_bioma = "Condiciones relativamente estables"
			temperatura_objetivo = 21.0
			peligro_oxigeno = 0.0
			color_suelo = Color("#526b55")
			color_eco = Color("#b8a1ff")
		4:
			nombre_bioma = "Campo volcánico"
			descripcion_bioma = "Calor extremo y actividad estática"
			temperatura_objetivo = 58.0
			peligro_oxigeno = 0.18
			color_suelo = Color("#674b4d")
			color_eco = Color("#ff9e8b")
		_:
			nombre_bioma = "Litoral abisal"
			descripcion_bioma = "Baja luz y atmósfera poco respirable"
			temperatura_objetivo = 5.0
			peligro_oxigeno = 0.24
			color_suelo = Color("#334e78")
			color_eco = Color("#8cecff")


func generar_mundo() -> void:
	decoracion.clear()
	recursos.clear()
	for i in range(100):
		var posicion := Vector2(rng.randf_range(35.0, TAMANO_MUNDO.x - 35.0), rng.randf_range(35.0, TAMANO_MUNDO.y - 35.0))
		decoracion.append({"pos": posicion, "radio": rng.randf_range(3.0, 15.0), "tipo": rng.randi_range(0, 2), "tono": rng.randf_range(0.0, 1.0)})
	for i in range(24):
		var posicion_recurso := Vector2(rng.randf_range(80.0, TAMANO_MUNDO.x - 80.0), rng.randf_range(80.0, TAMANO_MUNDO.y - 80.0))
		recursos.append({"pos": posicion_recurso, "recogido": false, "cantidad": rng.randi_range(1, 3), "fase": rng.randf_range(0.0, TAU)})
	resonador_posicion = Vector2(TAMANO_MUNDO.x * 0.72, TAMANO_MUNDO.y * 0.48)
	eco_posicion = Vector2(TAMANO_MUNDO.x * 0.53, TAMANO_MUNDO.y * 0.57)
	eco_direccion = -1.0 if rng.randf() < 0.5 else 1.0


func crear_interfaz() -> void:
	interfaz = CanvasLayer.new()
	interfaz.layer = 5
	add_child(interfaz)
	var panel := PanelContainer.new()
	panel.position = Vector2(16.0, 16.0)
	panel.custom_minimum_size = Vector2(365.0, 0.0)
	interfaz.add_child(panel)
	var columna := VBoxContainer.new()
	columna.add_theme_constant_override("separation", 6)
	panel.add_child(columna)
	titulo_label = Label.new()
	titulo_label.text = "ECOS DEL COSMOS"
	titulo_label.add_theme_font_size_override("font_size", 19)
	columna.add_child(titulo_label)
	bioma_label = Label.new()
	bioma_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(bioma_label)
	estadisticas_label = Label.new()
	estadisticas_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(estadisticas_label)
	inventario_label = Label.new()
	columna.add_child(inventario_label)
	estado_label = Label.new()
	estado_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	estado_label.custom_minimum_size = Vector2(340.0, 44.0)
	columna.add_child(estado_label)
	instrucciones_label = Label.new()
	instrucciones_label.text = "Mover: WASD/flechas · Correr: Shift\nE: interactuar · Q: pulso de escaneo · Esc: salir"
	instrucciones_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(instrucciones_label)
	var botones := HBoxContainer.new()
	columna.add_child(botones)
	var boton_cuaderno := Button.new()
	boton_cuaderno.text = "Cuaderno científico"
	boton_cuaderno.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	boton_cuaderno.pressed.connect(abrir_cuaderno)
	botones.add_child(boton_cuaderno)
	var boton_salir := Button.new()
	boton_salir.text = "Volver al espacio"
	boton_salir.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	boton_salir.pressed.connect(volver_al_espacio)
	botones.add_child(boton_salir)
	crear_cuaderno()


func crear_cuaderno() -> void:
	cuaderno_fondo = ColorRect.new()
	cuaderno_fondo.color = Color(0.01, 0.02, 0.06, 0.9)
	cuaderno_fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	cuaderno_fondo.mouse_filter = Control.MOUSE_FILTER_STOP
	cuaderno_fondo.hide()
	interfaz.add_child(cuaderno_fondo)
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-285.0, -205.0)
	panel.size = Vector2(570.0, 410.0)
	cuaderno_fondo.add_child(panel)
	var margen := MarginContainer.new()
	margen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margen.add_theme_constant_override("margin_left", 20)
	margen.add_theme_constant_override("margin_right", 20)
	margen.add_theme_constant_override("margin_top", 18)
	margen.add_theme_constant_override("margin_bottom", 18)
	panel.add_child(margen)
	var columna := VBoxContainer.new()
	columna.add_theme_constant_override("separation", 8)
	margen.add_child(columna)
	var titulo := Label.new()
	titulo.text = "CUADERNO CIENTÍFICO DE CAMPO"
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 20)
	columna.add_child(titulo)
	cuaderno_texto = RichTextLabel.new()
	cuaderno_texto.bbcode_enabled = false
	cuaderno_texto.scroll_active = true
	cuaderno_texto.size_flags_vertical = Control.SIZE_EXPAND_FILL
	columna.add_child(cuaderno_texto)
	var cerrar := Button.new()
	cerrar.text = "Cerrar cuaderno"
	cerrar.pressed.connect(cerrar_cuaderno)
	columna.add_child(cerrar)


func _process(delta: float) -> void:
	if cuaderno_abierto:
		return
	tiempo_juego += delta
	if aviso_tiempo > 0.0:
		aviso_tiempo = maxf(0.0, aviso_tiempo - delta)
	if tiempo_escaneo > 0.0:
		tiempo_escaneo = maxf(0.0, tiempo_escaneo - delta)
	if pulso_escaneo > 0.0:
		pulso_escaneo = maxf(0.0, pulso_escaneo - delta)

	var direccion := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direccion.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direccion.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		direccion.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		direccion.y += 1.0
	var corriendo := Input.is_key_pressed(KEY_SHIFT)
	velocidad_actual = VELOCIDAD_BASE * (1.55 if corriendo else 1.0)
	if energia < 15.0:
		velocidad_actual *= 0.78
	if direccion != Vector2.ZERO:
		jugador_posicion += direccion.normalized() * velocidad_actual * delta
		if corriendo:
			energia -= 1.9 * delta
	jugador_posicion.x = clampf(jugador_posicion.x, 24.0, TAMANO_MUNDO.x - 24.0)
	jugador_posicion.y = clampf(jugador_posicion.y, 24.0, TAMANO_MUNDO.y - 24.0)
	if is_instance_valid(camara):
		camara.position = jugador_posicion

	# Las necesidades responden al entorno, sin eliminar al jugador en este prototipo.
	energia = clampf(energia - 0.12 * delta + (0.32 * delta if direccion == Vector2.ZERO else 0.0), 0.0, 100.0)
	oxigeno = clampf(oxigeno - peligro_oxigeno * delta, 0.0, 100.0)
	if oxigeno < 20.0:
		energia = maxf(0.0, energia - 0.45 * delta)
	temperatura = move_toward(temperatura, temperatura_objetivo, 0.9 * delta)
	if absf(temperatura) > 38.0:
		energia = maxf(0.0, energia - 0.22 * delta)
	if jugador_posicion.distance_to(resonador_posicion) < 240.0:
		estatica = clampf(estatica + 2.8 * delta, 0.0, 100.0)
	else:
		estatica = clampf(estatica - 1.3 * delta, 0.0, 100.0)
	if estatica > 85.0:
		energia = maxf(0.0, energia - 0.3 * delta)

	eco_tiempo += delta
	var eco_distancia := jugador_posicion.distance_to(eco_posicion)
	if eco_distancia < 125.0:
		eco_direccion = signf(eco_posicion.x - jugador_posicion.x) if absf(eco_posicion.x - jugador_posicion.x) > 2.0 else eco_direccion
	else:
		eco_posicion.x += eco_direccion * 24.0 * delta
		if eco_posicion.x < TAMANO_MUNDO.x * 0.43 or eco_posicion.x > TAMANO_MUNDO.x * 0.63:
			eco_direccion *= -1.0
		eco_posicion.y += sin(eco_tiempo * 1.6) * 3.0 * delta

	cerca_del_resonador = jugador_posicion.distance_to(resonador_posicion) <= RADIO_INTERACCION + 10.0
	cerca_del_eco = jugador_posicion.distance_to(eco_posicion) <= RADIO_INTERACCION + 12.0
	if is_instance_valid(estado_label) and aviso_tiempo <= 0.0:
		actualizar_estado()
	actualizar_interfaz()
	queue_redraw()
	tiempo_autoguardado += delta
	if tiempo_autoguardado >= INTERVALO_AUTOGUARDADO:
		tiempo_autoguardado = 0.0
		guardar_estado_actual()


func _input(event: InputEvent) -> void:
	if not (event is InputEventKey):
		return
	var tecla := event as InputEventKey
	if not tecla.pressed or tecla.echo:
		return
	if tecla.keycode == KEY_ESCAPE:
		if cuaderno_abierto:
			cerrar_cuaderno()
		else:
			volver_al_espacio()
		get_viewport().set_input_as_handled()
		return
	if cuaderno_abierto:
		return
	if tecla.keycode == KEY_E:
		interactuar()
	elif tecla.keycode == KEY_Q:
		iniciar_escaneo()


func interactuar() -> void:
	var distancia_eco := jugador_posicion.distance_to(eco_posicion)
	var distancia_resonador := jugador_posicion.distance_to(resonador_posicion)
	var indice_recurso := buscar_recurso_cercano()
	var distancia_recurso := INF
	if indice_recurso >= 0:
		var posicion_recurso: Vector2 = recursos[indice_recurso]["pos"]
		distancia_recurso = jugador_posicion.distance_to(posicion_recurso)
	if distancia_eco <= RADIO_INTERACCION + 12.0 and distancia_eco <= distancia_resonador:
		observar_eco()
	elif distancia_resonador <= RADIO_INTERACCION + 10.0:
		analizar_resonador()
	elif indice_recurso >= 0 and distancia_recurso <= RADIO_INTERACCION:
		recoger_recurso(indice_recurso)
	else:
		mostrar_aviso("No hay nada que interactuar cerca. Busca el cristal, el Eco o los fragmentos brillantes.", 3.0)


func buscar_recurso_cercano() -> int:
	var mejor_indice := -1
	var mejor_distancia := INF
	for i in range(recursos.size()):
		if bool(recursos[i]["recogido"]):
			continue
		var posicion_recurso: Vector2 = recursos[i]["pos"]
		var distancia: float = jugador_posicion.distance_to(posicion_recurso)
		if distancia < mejor_distancia:
			mejor_distancia = distancia
			mejor_indice = i
	return mejor_indice


func recoger_recurso(indice: int) -> void:
	if indice < 0 or indice >= recursos.size():
		return
	if bool(recursos[indice]["recogido"]):
		return
	recursos[indice]["recogido"] = true
	var cantidad := int(recursos[indice]["cantidad"])
	cristales += cantidad
	energia = minf(100.0, energia + 4.0)
	mostrar_aviso("Fragmentos resonantes recogidos: +" + str(cantidad) + ". Energía +4.", 3.5)
	var principal := get_parent()
	if is_instance_valid(principal) and principal.has_method("registrar_recurso_recogido"):
		principal.call("registrar_recurso_recogido", planeta_actual, indice, cantidad, obtener_estado_actual())
	print("RECURSOS RECOGIDOS: +", cantidad, " en ", nombre_planeta)
	actualizar_interfaz()
	queue_redraw()


func obtener_estado_actual() -> Dictionary:
	var indices_recogidos: Array = []
	for i in range(recursos.size()):
		if bool(recursos[i].get("recogido", false)):
			indices_recogidos.append(i)
	return {
		"planeta": nombre_planeta,
		"semilla": semilla_planeta,
		"bioma": nombre_bioma,
		"jugador_x": jugador_posicion.x,
		"jugador_y": jugador_posicion.y,
		"energia": energia,
		"oxigeno": oxigeno,
		"temperatura": temperatura,
		"estatica": estatica,
		"cristales": cristales,
		"recursos_recogidos": indices_recogidos
	}


func restaurar_estado_superficie(estado: Dictionary) -> void:
	if estado.is_empty():
		return
	jugador_posicion = Vector2(
		float(estado.get("jugador_x", jugador_posicion.x)),
		float(estado.get("jugador_y", jugador_posicion.y))
	)
	jugador_posicion.x = clampf(jugador_posicion.x, 24.0, TAMANO_MUNDO.x - 24.0)
	jugador_posicion.y = clampf(jugador_posicion.y, 24.0, TAMANO_MUNDO.y - 24.0)
	energia = clampf(float(estado.get("energia", energia)), 0.0, 100.0)
	oxigeno = clampf(float(estado.get("oxigeno", oxigeno)), 0.0, 100.0)
	temperatura = float(estado.get("temperatura", temperatura))
	estatica = clampf(float(estado.get("estatica", estatica)), 0.0, 100.0)
	cristales = maxi(0, int(estado.get("cristales", cristales)))
	var lista_indices: Variant = estado.get("recursos_recogidos", [])
	if lista_indices is Array:
		for indice_variante in lista_indices:
			var indice := int(indice_variante)
			if indice >= 0 and indice < recursos.size():
				recursos[indice]["recogido"] = true
	if is_instance_valid(camara):
		camara.position = jugador_posicion
	print("ESTADO DE SUPERFICIE RESTAURADO: ", nombre_planeta, " | fragmentos del planeta: ", cristales)


func guardar_estado_actual() -> void:
	var principal := get_parent()
	if is_instance_valid(principal) and principal.has_method("guardar_estado_superficie"):
		principal.call("guardar_estado_superficie", planeta_actual, obtener_estado_actual())


func iniciar_escaneo() -> void:
	if tiempo_escaneo > 0.0:
		mostrar_aviso("El escáner se está recargando.", 1.5)
		return
	tiempo_escaneo = 5.0
	pulso_escaneo = 1.0
	estatica = clampf(estatica + 5.0, 0.0, 100.0)
	var hallazgos := 0
	if jugador_posicion.distance_to(resonador_posicion) <= RADIO_ESCANEO:
		hallazgos += 1
	if jugador_posicion.distance_to(eco_posicion) <= RADIO_ESCANEO:
		hallazgos += 1
	for recurso in recursos:
		if not bool(recurso["recogido"]):
			var posicion_recurso: Vector2 = recurso["pos"]
			if jugador_posicion.distance_to(posicion_recurso) <= RADIO_ESCANEO:
				hallazgos += 1
	mostrar_aviso("Pulso de escaneo completado. Señales detectadas: " + str(hallazgos) + ".", 3.0)


func observar_eco() -> void:
	if eco_observado:
		mostrar_aviso("Eco Naciente: observación ya registrada. Su luz cambia ante la resonancia.", 3.0)
		return
	eco_observado = true
	guardar_estado_actual()
	mostrar_aviso("Nueva especie registrada: Eco Naciente. Parece responder a vibraciones.", 4.0)
	var principal := get_parent()
	if is_instance_valid(principal) and principal.has_method("registrar_encuentro_eco"):
		principal.call("registrar_encuentro_eco", planeta_actual)
	print("ECO OBSERVADO: ", NOMBRE_ECO, " en ", nombre_planeta)
	actualizar_cuaderno()


func analizar_resonador() -> void:
	if resonador_descubierto:
		mostrar_aviso("Resonador Primario: análisis ya completado. Emite una frecuencia estable.", 3.0)
		return
	resonador_descubierto = true
	guardar_estado_actual()
	mostrar_aviso("Descubrimiento científico: Resonador Primario. La señal altera la luz del Eco.", 4.0)
	var principal := get_parent()
	if is_instance_valid(principal) and principal.has_method("registrar_descubrimiento"):
		principal.call("registrar_descubrimiento", planeta_actual)
	print("RESONADOR ANALIZADO: ", nombre_planeta)
	actualizar_cuaderno()


func mostrar_aviso(texto: String, duracion: float = 3.0) -> void:
	aviso = texto
	aviso_tiempo = duracion
	actualizar_estado()


func actualizar_interfaz() -> void:
	if not is_instance_valid(titulo_label):
		return
	titulo_label.text = nombre_planeta
	bioma_label.text = "BIOMA: " + nombre_bioma + "\n" + descripcion_bioma
	estadisticas_label.text = "Energía: %3d%%   Oxígeno: %3d%%\nTemperatura: %s °C   Estática: %3d%%" % [int(energia), int(oxigeno), str(int(temperatura)), int(estatica)]
	var fragmentos_totales := cristales
	var principal := get_parent()
	if is_instance_valid(principal):
		fragmentos_totales = int(principal.get("fragmentos_resonantes_totales"))
	inventario_label.text = "Fragmentos del planeta: " + str(cristales) + " | Total guardado: " + str(fragmentos_totales) + "\nEscáner: " + ("listo" if tiempo_escaneo <= 0.0 else str(snappedf(tiempo_escaneo, 0.1)) + " s")


func actualizar_estado() -> void:
	if not is_instance_valid(estado_label):
		return
	if aviso_tiempo > 0.0:
		estado_label.text = aviso
	elif cerca_del_eco and not eco_observado:
		estado_label.text = "FORMA DE VIDA: pulsa E para observar al Eco Naciente."
	elif cerca_del_resonador and not resonador_descubierto:
		estado_label.text = "ANOMALÍA: pulsa E para analizar el Resonador Primario."
	elif recurso_cercano_al_jugador():
		estado_label.text = "RECURSO: pulsa E para recoger fragmentos resonantes."
	elif energia < 20.0 or oxigeno < 20.0 or absf(temperatura) > 40.0 or estatica > 80.0:
		estado_label.text = "ADVERTENCIA: condiciones hostiles. Descansa, aléjate de la anomalía y busca recursos."
	else:
		estado_label.text = "Explora, recoge fragmentos y registra la vida local. Los descubrimientos se guardan automáticamente."


func recurso_cercano_al_jugador() -> bool:
	var indice := buscar_recurso_cercano()
	if indice < 0:
		return false
	var posicion_recurso: Vector2 = recursos[indice]["pos"]
	return jugador_posicion.distance_to(posicion_recurso) <= RADIO_INTERACCION


func abrir_cuaderno() -> void:
	actualizar_cuaderno()
	cuaderno_abierto = true
	cuaderno_fondo.show()


func cerrar_cuaderno() -> void:
	cuaderno_abierto = false
	cuaderno_fondo.hide()


func actualizar_cuaderno() -> void:
	if not is_instance_valid(cuaderno_texto):
		return
	var principal := get_parent()
	var registros: Array = []
	if is_instance_valid(principal) and principal.has_method("obtener_registro_cientifico"):
		registros = principal.call("obtener_registro_cientifico")
	var texto := "PLANETA ACTUAL\n" + nombre_planeta + "\nBioma: " + nombre_bioma + "\nSemilla: " + str(semilla_planeta) + "\n\n"
	texto += "ESTADO DE LA EXPLORACIÓN\n"
	texto += "Resonador Primario: " + ("analizado" if resonador_descubierto else "pendiente") + "\n"
	texto += "Eco Naciente: " + ("observado" if eco_observado else "pendiente") + "\n"
	texto += "Fragmentos recogidos en esta visita: " + str(cristales) + "\n\n"
	texto += "REGISTROS GUARDADOS\n"
	if registros.is_empty():
		texto += "Aún no hay descubrimientos guardados."
	else:
		for entrada_variante in registros:
			if entrada_variante is Dictionary:
				var entrada: Dictionary = entrada_variante
				texto += "• " + str(entrada.get("planeta", "Planeta desconocido")) + " (semilla " + str(entrada.get("semilla", 0)) + ")\n"
				texto += "  Resonador: " + ("sí" if bool(entrada.get("resonador", false)) else "no") + " | Eco: " + ("sí" if bool(entrada.get("eco", false)) else "no") + "\n"
	texto += "\nConsejo: usa Q para detectar señales y E para interactuar."
	cuaderno_texto.text = texto


func _draw() -> void:
	draw_rect(Rect2(Vector2(-100.0, -100.0), TAMANO_MUNDO + Vector2(200.0, 200.0)), color_cielo, true)
	draw_rect(Rect2(Vector2.ZERO, TAMANO_MUNDO), color_suelo, true)
	# Manchas de hábitat y detalles procedimentales deterministas.
	for i in range(18):
		var x := fposmod(float(i * 419 + semilla_planeta * 3), TAMANO_MUNDO.x)
		var y := fposmod(float(i * 283 + semilla_planeta * 7), TAMANO_MUNDO.y)
		var radio := 80.0 + float((i * 37) % 120)
		var color_manchas := color_suelo.lightened(0.08) if i % 2 == 0 else color_suelo.darkened(0.12)
		draw_circle(Vector2(x, y), radio, Color(color_manchas.r, color_manchas.g, color_manchas.b, 0.35))
	for x in range(0, int(TAMANO_MUNDO.x) + 1, 160):
		draw_line(Vector2(x, 0), Vector2(x, TAMANO_MUNDO.y), Color(0.8, 0.9, 1.0, 0.035), 1.0)
	for y in range(0, int(TAMANO_MUNDO.y) + 1, 160):
		draw_line(Vector2(0, y), Vector2(TAMANO_MUNDO.x, y), Color(0.8, 0.9, 1.0, 0.035), 1.0)
	for detalle in decoracion:
		var posicion: Vector2 = detalle["pos"]
		var radio: float = detalle["radio"]
		var tipo: int = detalle["tipo"]
		if tipo == 0:
			draw_circle(posicion, radio, color_suelo.darkened(0.24))
		elif tipo == 1:
			draw_circle(posicion, radio * 0.55, color_eco.darkened(0.42))
			draw_arc(posicion, radio, 0.0, TAU, 12, Color(color_eco.r, color_eco.g, color_eco.b, 0.32), 1.0, true)
		else:
			draw_line(posicion + Vector2(-radio, 0), posicion + Vector2(radio, 0), color_suelo.lightened(0.22), 2.0)
			draw_line(posicion + Vector2(0, -radio), posicion + Vector2(0, radio), color_suelo.lightened(0.22), 2.0)
	for recurso in recursos:
		if bool(recurso["recogido"]):
			continue
		var pos: Vector2 = recurso["pos"]
		var brillo := 0.65 + 0.35 * sin(tiempo_juego * 2.5 + float(recurso["fase"]))
		draw_circle(pos, 10.0, Color(0.35, 0.85, 1.0, 0.14 * brillo))
		draw_colored_polygon(PackedVector2Array([pos + Vector2(0, -7), pos + Vector2(6, 0), pos + Vector2(0, 7), pos + Vector2(-6, 0)]), Color(0.45, 0.9, 1.0, 0.65 + 0.3 * brillo))
	dibujar_resonador()
	dibujar_eco()
	dibujar_jugador()
	draw_rect(Rect2(Vector2.ZERO, TAMANO_MUNDO), Color(0.65, 0.85, 1.0, 0.5), false, 5.0)
	if pulso_escaneo > 0.0:
		var progreso := 1.0 - pulso_escaneo
		draw_arc(jugador_posicion, lerpf(18.0, RADIO_ESCANEO, progreso), 0.0, TAU, 56, Color(0.4, 0.9, 1.0, pulso_escaneo), 3.0, true)


func dibujar_resonador() -> void:
	var pulso := (sin(tiempo_juego * 2.0) + 1.0) * 0.5
	draw_circle(resonador_posicion, 42.0 + pulso * 7.0, Color(color_resonador.r, color_resonador.g, color_resonador.b, 0.12 + pulso * 0.08))
	draw_arc(resonador_posicion, 29.0 + pulso * 2.0, 0.0, TAU, 32, color_resonador, 2.0, true)
	var p := resonador_posicion
	draw_colored_polygon(PackedVector2Array([p + Vector2(0, -30), p + Vector2(17, -5), p + Vector2(11, 25), p + Vector2(-12, 25), p + Vector2(-18, -7)]), color_resonador)
	draw_line(p + Vector2(0, -25), p + Vector2(-2, 20), Color.WHITE, 2.0)
	if resonador_descubierto:
		draw_arc(p, 38.0, 0.0, TAU, 32, Color(0.65, 1.0, 0.8, 0.75), 2.0, true)


func dibujar_eco() -> void:
	var p := eco_posicion
	var pulso := (sin(eco_tiempo * 3.0) + 1.0) * 0.5
	draw_circle(p, 24.0 + pulso * 7.0, Color(color_eco.r, color_eco.g, color_eco.b, 0.13 + pulso * 0.1))
	draw_arc(p, 21.0 + pulso * 2.0, 0.0, TAU, 28, color_eco.lightened(0.25), 1.5, true)
	draw_line(p + Vector2(-8, 5), p + Vector2(-15, 14 + sin(eco_tiempo * 3.0) * 2.0), color_eco, 2.0)
	draw_line(p + Vector2(8, 5), p + Vector2(15, 14 + sin(eco_tiempo * 3.0 + 1.0) * 2.0), color_eco, 2.0)
	draw_colored_polygon(PackedVector2Array([p + Vector2(-14, -3), p + Vector2(-10, -13), p + Vector2(0, -17), p + Vector2(11, -11), p + Vector2(15, 0), p + Vector2(7, 11), p + Vector2(-5, 12), p + Vector2(-14, 4)]), color_eco.lightened(0.08 if resonador_descubierto else 0.0))
	draw_circle(p + Vector2(-5, -3), 2.0, Color("#17243e"))
	draw_circle(p + Vector2(5, -3), 2.0, Color("#17243e"))
	if eco_observado:
		draw_arc(p, 30.0, 0.0, TAU, 28, Color(color_eco.r, color_eco.g, color_eco.b, 0.55), 1.5, true)


func dibujar_jugador() -> void:
	var p := jugador_posicion
	draw_circle(p + Vector2(0, 4), 15.0, Color(0.0, 0.0, 0.0, 0.25))
	draw_circle(p, 11.0, Color("#e6f3ff"))
	draw_circle(p + Vector2(0, -2), 5.0, Color("#243b59"))
	draw_arc(p, 15.0, 0.0, TAU, 24, Color("#35d9ff"), 2.0, true)


func volver_al_espacio() -> void:
	var principal := get_parent()
	if is_instance_valid(principal) and principal.has_method("salir_superficie"):
		principal.call("salir_superficie")
