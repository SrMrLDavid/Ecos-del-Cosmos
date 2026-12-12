extends Control

## Entrada 022 — Módulo de misiones/expediciones basado en datos.
## El expediente utiliza datos ficticios y comprobaciones guionizadas; no accede a cámara,
## reconocimiento biométrico real, Internet ni bases de datos externas.

const ARCHIVO_MISION := "res://data/misiones/puerta_umbral.json"
const ARCHIVO_RESULTADOS := "user://ecos_del_cosmos_misiones_entrada023.json"

const FONDO := Color("#07101d")
const PANEL := Color("#111d2d")
const PANEL_SECUNDARIO := Color("#17283a")
const TEXTO := Color("#ecf4ff")
const TEXTO_SECUNDARIO := Color("#a5b8ca")
const CIAN := Color("#72e2e8")
const VERDE := Color("#70e0ae")
const AMBAR := Color("#ffd166")
const ROJO := Color("#ff8992")

var anfitrion: Node = null
var planeta_contexto: String = "Sistema desconocido"
var datos_mision: Dictionary = {}
var casos: Array = []
var indice_caso: int = 0
var verificaciones_completadas: Dictionary = {}
var botones_verificacion: Dictionary = {}
var decisiones_registradas: Array = []
var respuestas_correctas: int = 0
var mision_terminada: bool = false
var selector_puesto: OptionButton
var etiqueta_estado_puesto: Label
var puestos_asignados: Dictionary = {}

var etiqueta_titulo: Label
var etiqueta_contexto: Label
var etiqueta_progreso: Label
var etiqueta_caso: Label
var etiqueta_ficha: Label
var etiqueta_reglas: Label
var etiqueta_resultado: Label
var contenedor_verificaciones: VBoxContainer
var contenedor_decisiones: HBoxContainer
var texto_registro: TextEdit
var boton_repetir: Button


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	construir_interfaz()
	cargar_datos_mision()
	mostrar_caso_actual()


func configurar_contexto(nombre_planeta: String, nodo_anfitrion: Node) -> void:
	planeta_contexto = nombre_planeta
	anfitrion = nodo_anfitrion
	if is_instance_valid(etiqueta_contexto):
		etiqueta_contexto.text = "SEÑAL DE ORIGEN: %s · SIMULACRO INDEPENDIENTE" % planeta_contexto


func construir_interfaz() -> void:
	var fondo := ColorRect.new()
	fondo.color = FONDO
	fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fondo.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(fondo)

	var margen := MarginContainer.new()
	margen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margen.add_theme_constant_override("margin_left", 22)
	margen.add_theme_constant_override("margin_right", 22)
	margen.add_theme_constant_override("margin_top", 16)
	margen.add_theme_constant_override("margin_bottom", 16)
	add_child(margen)

	var principal := VBoxContainer.new()
	principal.add_theme_constant_override("separation", 10)
	margen.add_child(principal)

	var cabecera := HBoxContainer.new()
	cabecera.add_theme_constant_override("separation", 14)
	principal.add_child(cabecera)
	var grupo_titulo := VBoxContainer.new()
	grupo_titulo.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cabecera.add_child(grupo_titulo)
	etiqueta_titulo = crear_etiqueta("EXPEDICIÓN 01  /  PROTOCOLO DE UMBRAL", 22, CIAN)
	grupo_titulo.add_child(etiqueta_titulo)
	etiqueta_contexto = crear_etiqueta("SEÑAL DE ORIGEN: Sistema desconocido · SIMULACRO INDEPENDIENTE", 12, TEXTO_SECUNDARIO)
	grupo_titulo.add_child(etiqueta_contexto)
	var salir := crear_boton("Volver a exploración", PANEL_SECUNDARIO)
	salir.pressed.connect(cerrar_mision)
	cabecera.add_child(salir)

	var franja := PanelContainer.new()
	franja.add_theme_stylebox_override("panel", crear_estilo_panel(Color("#13283a")))
	principal.add_child(franja)
	var franja_vbox := VBoxContainer.new()
	franja_vbox.add_theme_constant_override("separation", 4)
	franja.add_child(franja_vbox)
	franja_vbox.add_child(crear_etiqueta("ENCARGO", 12, AMBAR))
	franja_vbox.add_child(crear_etiqueta("Supervisa tres expedientes de acceso. Contrasta los datos disponibles, pregunta cuando falte información y registra una decisión razonada.", 13, TEXTO))

	var cuerpo := HBoxContainer.new()
	cuerpo.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cuerpo.add_theme_constant_override("separation", 12)
	principal.add_child(cuerpo)

	var tarjeta_expediente := crear_tarjeta()
	cuerpo.add_child(tarjeta_expediente)
	var expediente_vbox := VBoxContainer.new()
	expediente_vbox.add_theme_constant_override("separation", 8)
	tarjeta_expediente.add_child(expediente_vbox)
	etiqueta_progreso = crear_etiqueta("EXPEDIENTE 1 / 3", 12, AMBAR)
	expediente_vbox.add_child(etiqueta_progreso)
	etiqueta_caso = crear_etiqueta("CASO", 19, TEXTO)
	expediente_vbox.add_child(etiqueta_caso)
	expediente_vbox.add_child(crear_etiqueta("LECTURAS SIMULADAS", 11, CIAN))
	etiqueta_ficha = crear_etiqueta("Cargando expediente…", 14, TEXTO)
	etiqueta_ficha.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_ficha.size_flags_vertical = Control.SIZE_EXPAND_FILL
	expediente_vbox.add_child(etiqueta_ficha)
	var nota_datos := crear_etiqueta("No se capturan imágenes reales ni datos biométricos. Los estados del escáner son ficticios.", 11, TEXTO_SECUNDARIO)
	nota_datos.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	expediente_vbox.add_child(nota_datos)

	var tarjeta_revision := crear_tarjeta()
	cuerpo.add_child(tarjeta_revision)
	var revision_vbox := VBoxContainer.new()
	revision_vbox.add_theme_constant_override("separation", 7)
	tarjeta_revision.add_child(revision_vbox)
	revision_vbox.add_child(crear_etiqueta("MESA DE REVISIÓN", 15, CIAN))
	etiqueta_reglas = crear_etiqueta("Reglas del simulacro", 12, TEXTO_SECUNDARIO)
	etiqueta_reglas.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	revision_vbox.add_child(etiqueta_reglas)
	var separador := HSeparator.new()
	revision_vbox.add_child(separador)
	revision_vbox.add_child(crear_etiqueta("COMPROBACIONES DISPONIBLES", 11, AMBAR))
	contenedor_verificaciones = VBoxContainer.new()
	contenedor_verificaciones.add_theme_constant_override("separation", 5)
	revision_vbox.add_child(contenedor_verificaciones)
	etiqueta_resultado = crear_etiqueta("Selecciona una comprobación antes de decidir cuando existan discrepancias.", 12, TEXTO_SECUNDARIO)
	etiqueta_resultado.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	revision_vbox.add_child(etiqueta_resultado)
	contenedor_decisiones = HBoxContainer.new()
	contenedor_decisiones.add_theme_constant_override("separation", 6)
	revision_vbox.add_child(contenedor_decisiones)
	var autorizar := crear_boton("Autorizar", Color("#1b5949"))
	autorizar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	autorizar.pressed.connect(func() -> void: registrar_decision("AUTORIZAR"))
	contenedor_decisiones.add_child(autorizar)
	var revision := crear_boton("Revisión / espera", Color("#5c4a28"))
	revision.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	revision.pressed.connect(func() -> void: registrar_decision("REVISION"))
	contenedor_decisiones.add_child(revision)
	var no_autorizar := crear_boton("No autorizar ahora", Color("#5c3039"))
	no_autorizar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	no_autorizar.pressed.connect(func() -> void: registrar_decision("NO_AUTORIZAR"))
	contenedor_decisiones.add_child(no_autorizar)
	var separador_parqueo := HSeparator.new()
	revision_vbox.add_child(separador_parqueo)
	revision_vbox.add_child(crear_etiqueta("ASIGNACIÓN DE PUESTO", 12, AMBAR))
	var ayuda_parqueo := crear_etiqueta("Si autorizas el acceso de un vehículo, selecciona un puesto disponible. Los casos en revisión no reservan espacio.", 11, TEXTO_SECUNDARIO)
	ayuda_parqueo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	revision_vbox.add_child(ayuda_parqueo)
	selector_puesto = OptionButton.new()
	selector_puesto.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	revision_vbox.add_child(selector_puesto)
	etiqueta_estado_puesto = crear_etiqueta("Sin puesto asignado", 11, TEXTO_SECUNDARIO)
	etiqueta_estado_puesto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	revision_vbox.add_child(etiqueta_estado_puesto)
	boton_repetir = crear_boton("Repetir expedición", PANEL_SECUNDARIO)
	boton_repetir.visible = false
	boton_repetir.pressed.connect(reiniciar_mision)
	revision_vbox.add_child(boton_repetir)

	var tarjeta_registro := crear_tarjeta()
	principal.add_child(tarjeta_registro)
	var registro_vbox := VBoxContainer.new()
	registro_vbox.add_theme_constant_override("separation", 5)
	tarjeta_registro.add_child(registro_vbox)
	registro_vbox.add_child(crear_etiqueta("BITÁCORA DE DECISIONES", 12, CIAN))
	texto_registro = TextEdit.new()
	texto_registro.editable = false
	texto_registro.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	texto_registro.custom_minimum_size.y = 96
	texto_registro.size_flags_vertical = Control.SIZE_EXPAND_FILL
	texto_registro.text = "Simulacro iniciado. Cada decisión se anotará en esta bitácora."
	registro_vbox.add_child(texto_registro)


func cargar_datos_mision() -> void:
	if not FileAccess.file_exists(ARCHIVO_MISION):
		push_error("No se encontró el archivo de misión: " + ARCHIVO_MISION)
		return
	var archivo := FileAccess.open(ARCHIVO_MISION, FileAccess.READ)
	if archivo == null:
		push_error("No se pudo abrir la definición de la misión.")
		return
	var parseado: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if not (parseado is Dictionary):
		push_error("La definición de la misión no contiene un objeto JSON válido.")
		return
	datos_mision = parseado as Dictionary
	var lista: Variant = datos_mision.get("casos", [])
	if lista is Array:
		for caso_var in lista:
			if caso_var is Dictionary:
				casos.append((caso_var as Dictionary).duplicate(true))
	if casos.is_empty():
		push_error("La misión no tiene expedientes para revisar.")


func mostrar_caso_actual() -> void:
	if casos.is_empty() or indice_caso >= casos.size():
		finalizar_mision()
		return
	mision_terminada = false
	verificaciones_completadas.clear()
	botones_verificacion.clear()
	var caso: Dictionary = casos[indice_caso] as Dictionary
	etiqueta_titulo.text = str(datos_mision.get("titulo", "EXPEDICIÓN"))
	etiqueta_progreso.text = "EXPEDIENTE %d / %d  ·  %s" % [indice_caso + 1, casos.size(), str(caso.get("id", "SIN ID"))]
	etiqueta_caso.text = str(caso.get("titulo", "Caso sin título"))
	etiqueta_ficha.text = "IDENTIDAD DECLARADA: %s\nROL DECLARADO: %s\nDESTINO: %s\n\nPLACA CAPTURADA: %s\nLECTURA DE ROSTRO: %s\nLECTURA DE PLACA: %s\n\nMOTIVO DECLARADO: %s\nAUTORIZACIÓN / REGISTRO: %s" % [
		str(caso.get("nombre_declarado", "No indicado")),
		str(caso.get("rol_declarado", "No indicado")),
		str(caso.get("destino", "No indicado")),
		str(caso.get("placa_capturada", "No indicada")),
		str(caso.get("resultado_rostro", "No disponible")),
		str(caso.get("resultado_placa", "No disponible")),
		str(caso.get("motivo", "No declarado")),
		str(caso.get("estado_autorizacion", "No consultado"))
	]
	var reglas: Variant = datos_mision.get("reglas", [])
	var reglas_texto := "Antes de decidir:\n"
	if reglas is Array:
		for regla_var in reglas:
			reglas_texto += "• " + str(regla_var) + "\n"
	etiqueta_reglas.text = reglas_texto
	etiqueta_resultado.text = "Revisa los datos. Si hay discrepancias, usa las comprobaciones disponibles antes de tomar una decisión."
	etiqueta_resultado.add_theme_color_override("font_color", TEXTO_SECUNDARIO)
	contenedor_decisiones.visible = true
	boton_repetir.visible = false
	actualizar_selector_puestos()
	if etiqueta_estado_puesto:
		etiqueta_estado_puesto.text = "Placa actual: %s. El puesto solo se reserva si autorizas el acceso." % str(caso.get("placa_capturada", "No indicada"))
	for hijo in contenedor_verificaciones.get_children():
		hijo.queue_free()
	var verificaciones: Variant = caso.get("verificaciones", [])
	if verificaciones is Array and not verificaciones.is_empty():
		for verificacion_var in verificaciones:
			if not (verificacion_var is Dictionary):
				continue
			var verificacion: Dictionary = verificacion_var as Dictionary
			var id: String = str(verificacion.get("id", ""))
			var boton := crear_boton(str(verificacion.get("boton", "Comprobar")), PANEL_SECUNDARIO)
			boton.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			boton.pressed.connect(registrar_verificacion.bind(id))
			contenedor_verificaciones.add_child(boton)
			botones_verificacion[id] = boton
	else:
		contenedor_verificaciones.add_child(crear_etiqueta("No se requieren comprobaciones adicionales en este caso.", 12, VERDE))


func registrar_verificacion(id: String) -> void:
	if mision_terminada or verificaciones_completadas.has(id) or indice_caso >= casos.size():
		return
	var caso: Dictionary = casos[indice_caso] as Dictionary
	var verificaciones: Variant = caso.get("verificaciones", [])
	if not (verificaciones is Array):
		return
	for verificacion_var in verificaciones:
		if verificacion_var is Dictionary and str((verificacion_var as Dictionary).get("id", "")) == id:
			var verificacion: Dictionary = verificacion_var as Dictionary
			verificaciones_completadas[id] = true
			if botones_verificacion.has(id) and is_instance_valid(botones_verificacion[id]):
				(botones_verificacion[id] as Button).disabled = true
			etiqueta_resultado.text = str(verificacion.get("resultado", "Comprobación completada."))
			_append_log("Comprobación [" + id + "] en " + str(caso.get("id", "caso")) + ": " + str(verificacion.get("resultado", "Completada.")))
			return


func decision_esperada(caso: Dictionary) -> String:
	var requisitos: Variant = caso.get("verificaciones_requeridas", [])
	var completo := true
	if requisitos is Array:
		for requisito_var in requisitos:
			if not verificaciones_completadas.has(str(requisito_var)):
				completo = false
				break
	if completo:
		return str(caso.get("decision_si_verificado", "REVISION"))
	return str(caso.get("decision_si_pendiente", "REVISION"))


func actualizar_selector_puestos() -> void:
	if not is_instance_valid(selector_puesto):
		return
	selector_puesto.clear()
	selector_puesto.add_item("Seleccionar puesto disponible…", -1)
	for i in range(1, 7):
		var id_puesto := "U-%02d" % i
		if not puestos_asignados.has(id_puesto):
			selector_puesto.add_item("%s · Libre" % id_puesto, i)
		else:
			selector_puesto.add_item("%s · Ocupado" % id_puesto, i)
			selector_puesto.set_item_disabled(selector_puesto.item_count - 1, true)
	selector_puesto.select(0)


func reservar_puesto_para_caso(caso: Dictionary) -> bool:
	if not is_instance_valid(selector_puesto) or selector_puesto.selected <= 0:
		etiqueta_estado_puesto.text = "Selecciona un puesto libre antes de autorizar la entrada."
		etiqueta_estado_puesto.add_theme_color_override("font_color", AMBAR)
		return false
	var indice := selector_puesto.get_selected_id()
	var id_puesto := "U-%02d" % indice
	if puestos_asignados.has(id_puesto):
		etiqueta_estado_puesto.text = "Ese puesto acaba de ocuparse. Selecciona otro puesto libre."
		actualizar_selector_puestos()
		return false
	var placa := str(caso.get("placa_capturada", "SIN-PLACA"))
	puestos_asignados[id_puesto] = placa
	etiqueta_estado_puesto.text = "PUESTO ASIGNADO: %s → %s" % [id_puesto, placa]
	etiqueta_estado_puesto.add_theme_color_override("font_color", VERDE)
	_append_log("PARQUEADERO — %s asignado a la placa %s." % [id_puesto, placa])
	actualizar_selector_puestos()
	return true


func registrar_decision(decision: String) -> void:
	if mision_terminada or indice_caso >= casos.size():
		return
	var caso: Dictionary = casos[indice_caso] as Dictionary
	if decision == "AUTORIZAR" and not reservar_puesto_para_caso(caso):
		return
	var esperada := decision_esperada(caso)
	var correcta: bool = decision == esperada
	if correcta:
		respuestas_correctas += 1
	var registro := {
		"id_caso": str(caso.get("id", "SIN ID")),
		"titulo": str(caso.get("titulo", "Caso")),
		"decision": decision,
		"decision_esperada": esperada,
		"correcta": correcta,
		"verificaciones": verificaciones_completadas.keys().duplicate()
	}
	decisiones_registradas.append(registro)
	var feedback := str(caso.get("explicacion_correcta", "Caso revisado."))
	if correcta:
		etiqueta_resultado.text = "DECISIÓN COHERENTE. " + feedback
		etiqueta_resultado.add_theme_color_override("font_color", VERDE)
	else:
		etiqueta_resultado.text = "DECISIÓN A REVISAR. Resultado esperado en este simulacro: " + traducir_decision(esperada) + ". " + feedback
		etiqueta_resultado.add_theme_color_override("font_color", AMBAR)
	_append_log(str(caso.get("id", "CASO")) + " — " + traducir_decision(decision) + (" [coherente]" if correcta else " [revisar criterio]") + ". " + feedback)
	indice_caso += 1
	if indice_caso >= casos.size():
		finalizar_mision()
	else:
		mostrar_caso_actual()


func finalizar_mision() -> void:
	mision_terminada = true
	contenedor_decisiones.visible = false
	contenedor_verificaciones.visible = false
	boton_repetir.visible = true
	etiqueta_progreso.text = "EXPEDICIÓN COMPLETADA"
	etiqueta_caso.text = "Informe del simulacro"
	etiqueta_ficha.text = "Has revisado %d expedientes.\nDecisiones coherentes con el protocolo: %d / %d.\n\nNo se evalúa rapidez. La prioridad es justificar la decisión, verificar las discrepancias y registrar el resultado." % [decisiones_registradas.size(), respuestas_correctas, casos.size()]
	etiqueta_resultado.text = "Informe guardado en user://ecos_del_cosmos_misiones_entrada023.json. Puedes repetir la misión o volver a la exploración."
	etiqueta_resultado.add_theme_color_override("font_color", CIAN)
	guardar_resultado_mision()
	_append_log("RESUMEN — puntuación de protocolo: %d/%d." % [respuestas_correctas, casos.size()])


func reiniciar_mision() -> void:
	indice_caso = 0
	respuestas_correctas = 0
	mision_terminada = false
	decisiones_registradas.clear()
	puestos_asignados.clear()
	verificaciones_completadas.clear()
	texto_registro.text = "Simulacro reiniciado. Cada decisión se anotará en esta bitácora."
	contenedor_verificaciones.visible = true
	contenedor_decisiones.visible = true
	mostrar_caso_actual()


func guardar_resultado_mision() -> void:
	var previo: Dictionary = {}
	if FileAccess.file_exists(ARCHIVO_RESULTADOS):
		var lectura := FileAccess.open(ARCHIVO_RESULTADOS, FileAccess.READ)
		if lectura != null:
			var cargado: Variant = JSON.parse_string(lectura.get_as_text())
			lectura.close()
			if cargado is Dictionary:
				previo = cargado as Dictionary
	var partidas: int = int(previo.get("partidas_completadas", 0)) + 1
	var mejor: int = maxi(int(previo.get("mejor_puntaje", 0)), respuestas_correctas)
	var datos := {
		"version": 2,
		"partidas_completadas": partidas,
		"mejor_puntaje": mejor,
		"ultimo_puntaje": respuestas_correctas,
		"total_expedientes": casos.size(),
		"ultimo_planeta_contexto": planeta_contexto,
		"fecha_ultima_partida": Time.get_datetime_string_from_system(),
		"ultimas_decisiones": decisiones_registradas.duplicate(true)
	}
	var escritura := FileAccess.open(ARCHIVO_RESULTADOS, FileAccess.WRITE)
	if escritura == null:
		push_warning("No se pudo guardar el informe de misión.")
		return
	escritura.store_string(JSON.stringify(datos, "  "))
	escritura.close()


func crear_etiqueta(texto: String, tamano: int, color: Color) -> Label:
	var etiqueta := Label.new()
	etiqueta.text = texto
	etiqueta.add_theme_font_size_override("font_size", tamano)
	etiqueta.add_theme_color_override("font_color", color)
	return etiqueta


func crear_boton(texto: String, color: Color) -> Button:
	var boton := Button.new()
	boton.text = texto
	boton.custom_minimum_size.y = 34
	boton.add_theme_color_override("font_color", TEXTO)
	boton.add_theme_stylebox_override("normal", crear_estilo_panel(color))
	boton.add_theme_stylebox_override("hover", crear_estilo_panel(color.lightened(0.12)))
	boton.add_theme_stylebox_override("pressed", crear_estilo_panel(color.darkened(0.12)))
	return boton


func crear_tarjeta() -> PanelContainer:
	var tarjeta := PanelContainer.new()
	tarjeta.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tarjeta.size_flags_vertical = Control.SIZE_EXPAND_FILL
	tarjeta.add_theme_stylebox_override("panel", crear_estilo_panel(PANEL))
	return tarjeta


func crear_estilo_panel(color: Color) -> StyleBoxFlat:
	var estilo := StyleBoxFlat.new()
	estilo.bg_color = color
	estilo.border_color = Color("#31485d")
	estilo.set_border_width_all(1)
	estilo.set_corner_radius_all(7)
	estilo.content_margin_left = 12.0
	estilo.content_margin_right = 12.0
	estilo.content_margin_top = 8.0
	estilo.content_margin_bottom = 8.0
	return estilo


func traducir_decision(decision: String) -> String:
	match decision:
		"AUTORIZAR":
			return "AUTORIZAR"
		"REVISION":
			return "MANTENER EN REVISIÓN / ESPERA"
		"NO_AUTORIZAR":
			return "NO AUTORIZAR POR AHORA"
		_:
			return decision


func _append_log(linea: String) -> void:
	if not is_instance_valid(texto_registro):
		return
	if texto_registro.text.is_empty():
		texto_registro.text = linea
	else:
		texto_registro.text += "\n" + linea
	texto_registro.scroll_vertical = texto_registro.get_line_count()


func crear_reporte() -> Dictionary:
	return {
		"mision": str(datos_mision.get("id", "expedicion")),
		"completada": mision_terminada,
		"respuestas_correctas": respuestas_correctas,
		"total_casos": casos.size(),
		"decisiones": decisiones_registradas.duplicate(true)
	}


func cerrar_mision() -> void:
	var reporte := crear_reporte()
	if is_instance_valid(anfitrion) and anfitrion.has_method("cerrar_mision_acceso"):
		anfitrion.call("cerrar_mision_acceso", reporte)
	else:
		queue_free()
