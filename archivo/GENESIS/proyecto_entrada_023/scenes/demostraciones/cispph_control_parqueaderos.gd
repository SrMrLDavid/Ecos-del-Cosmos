extends Control

## C.I.S.P.P.H. — escena de demostracion aislada.
## Es un prototipo visual/funcional para explorar el flujo de registro manual.
## No aplica reglas reales de autorizacion, tarifas ni minutos de gracia.
## No se conecta a base de datos ni conserva datos al cerrar la escena.

const ESCENA_PRINCIPAL_2D := "res://scenes/principal.tscn"
const TOTAL_PUESTOS := 12
const TIPOS_REGISTRO := ["Sin clasificar", "Residente (demo)", "Visitante (demo)", "Personal (demo)"]
const COLOR_FONDO := Color("#0b1020")
const COLOR_PANEL := Color("#151d31")
const COLOR_PANEL_CLARO := Color("#1d2942")
const COLOR_TEXTO := Color("#eef4ff")
const COLOR_SECUNDARIO := Color("#a8b7d4")
const COLOR_VERDE := Color("#69e4b4")
const COLOR_AMBAR := Color("#ffd166")
const COLOR_ROJO := Color("#ff7885")
const COLOR_AZUL := Color("#82b7ff")

var puestos: Dictionary = {}
var registros: Array[Dictionary] = []
var siguiente_id: int = 1

var entrada_placa: LineEdit
var selector_tipo: OptionButton
var selector_puesto: OptionButton
var lista_registros: ItemList
var cuadricula_puestos: GridContainer
var etiqueta_aviso: Label
var etiqueta_disponibles: Label
var etiqueta_ocupados: Label
var etiqueta_registros: Label
var etiqueta_estado_general: Label


func _ready() -> void:
	for i in range(1, TOTAL_PUESTOS + 1):
		puestos["A%02d" % i] = ""
	construir_interfaz()
	actualizar_interfaz()
	mostrar_aviso("Modo demostración: los registros solo viven mientras esta escena está abierta.", COLOR_AMBAR)


func construir_interfaz() -> void:
	var fondo := ColorRect.new()
	fondo.color = COLOR_FONDO
	fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fondo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(fondo)

	var margen := MarginContainer.new()
	margen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margen.add_theme_constant_override("margin_left", 22)
	margen.add_theme_constant_override("margin_right", 22)
	margen.add_theme_constant_override("margin_top", 18)
	margen.add_theme_constant_override("margin_bottom", 16)
	add_child(margen)

	var columna := VBoxContainer.new()
	columna.add_theme_constant_override("separation", 12)
	margen.add_child(columna)

	var cabecera := HBoxContainer.new()
	cabecera.add_theme_constant_override("separation", 14)
	columna.add_child(cabecera)
	var titulos := VBoxContainer.new()
	titulos.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cabecera.add_child(titulos)
	titulos.add_child(etiqueta("C.I.S.P.P.H.  /  CONTROL DE PARQUEADEROS", 24, COLOR_TEXTO))
	titulos.add_child(etiqueta("Demostración aislada · registro manual de entradas y salidas", 13, COLOR_SECUNDARIO))
	var volver := boton("Volver al juego 2D", COLOR_PANEL_CLARO)
	volver.pressed.connect(volver_al_juego)
	cabecera.add_child(volver)
	var reiniciar := boton("Reiniciar demo", Color("#5c3444"))
	reiniciar.pressed.connect(reiniciar_demostracion)
	cabecera.add_child(reiniciar)

	var resumen := HBoxContainer.new()
	resumen.add_theme_constant_override("separation", 10)
	columna.add_child(resumen)
	var tarjeta_disponibles := crear_tarjeta_resumen("PUESTOS DISPONIBLES", COLOR_VERDE)
	etiqueta_disponibles = tarjeta_disponibles.get_node("CajaResumen/Valor") as Label
	resumen.add_child(tarjeta_disponibles)
	var tarjeta_ocupados := crear_tarjeta_resumen("PUESTOS OCUPADOS", COLOR_AMBAR)
	etiqueta_ocupados = tarjeta_ocupados.get_node("CajaResumen/Valor") as Label
	resumen.add_child(tarjeta_ocupados)
	var tarjeta_registros := crear_tarjeta_resumen("REGISTROS EN SESIÓN", COLOR_AZUL)
	etiqueta_registros = tarjeta_registros.get_node("CajaResumen/Valor") as Label
	resumen.add_child(tarjeta_registros)

	var contenido := HBoxContainer.new()
	contenido.size_flags_vertical = Control.SIZE_EXPAND_FILL
	contenido.add_theme_constant_override("separation", 12)
	columna.add_child(contenido)

	var panel_formulario := crear_panel()
	panel_formulario.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel_formulario.size_flags_stretch_ratio = 0.95
	contenido.add_child(panel_formulario)
	var formulario := VBoxContainer.new()
	formulario.add_theme_constant_override("separation", 9)
	panel_formulario.add_child(formulario)
	formulario.add_child(etiqueta("REGISTRAR ENTRADA", 16, COLOR_TEXTO))
	formulario.add_child(etiqueta("Los datos son ilustrativos. El flujo todavía no valida autorizaciones oficiales.", 11, COLOR_SECUNDARIO))
	formulario.add_child(etiqueta("Placa del vehículo", 12, COLOR_SECUNDARIO))
	entrada_placa = LineEdit.new()
	entrada_placa.placeholder_text = "Ej. ABC123 (dato ficticio)"
	entrada_placa.max_length = 12
	entrada_placa.text_submitted.connect(func(_texto: String) -> void: registrar_entrada())
	formulario.add_child(entrada_placa)
	formulario.add_child(etiqueta("Tipo de registro (provisional)", 12, COLOR_SECUNDARIO))
	selector_tipo = OptionButton.new()
	for tipo in TIPOS_REGISTRO:
		selector_tipo.add_item(tipo)
	formulario.add_child(selector_tipo)
	formulario.add_child(etiqueta("Puesto elegido manualmente", 12, COLOR_SECUNDARIO))
	selector_puesto = OptionButton.new()
	formulario.add_child(selector_puesto)
	var registrar := boton("Registrar entrada", Color("#245e55"))
	registrar.pressed.connect(registrar_entrada)
	formulario.add_child(registrar)
	var salida := boton("Registrar salida del seleccionado", Color("#5c4a2b"))
	salida.pressed.connect(registrar_salida_seleccionada)
	formulario.add_child(salida)
	var nota := etiqueta("No se calculan tarifas ni tiempos de gracia. Las reglas reales deben validarse con el cliente y el docente.", 11, COLOR_AMBAR)
	nota.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	formulario.add_child(nota)
	formulario.add_spacer(false)

	var panel_parqueadero := crear_panel()
	panel_parqueadero.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel_parqueadero.size_flags_stretch_ratio = 1.05
	contenido.add_child(panel_parqueadero)
	var zona_puestos := VBoxContainer.new()
	zona_puestos.add_theme_constant_override("separation", 8)
	panel_parqueadero.add_child(zona_puestos)
	zona_puestos.add_child(etiqueta("VISTA DE PUESTOS", 16, COLOR_TEXTO))
	zona_puestos.add_child(etiqueta("Selecciona un puesto libre; no se asigna automáticamente.", 11, COLOR_SECUNDARIO))
	cuadricula_puestos = GridContainer.new()
	cuadricula_puestos.columns = 4
	cuadricula_puestos.size_flags_vertical = Control.SIZE_EXPAND_FILL
	cuadricula_puestos.add_theme_constant_override("h_separation", 8)
	cuadricula_puestos.add_theme_constant_override("v_separation", 8)
	zona_puestos.add_child(cuadricula_puestos)
	etiqueta_estado_general = etiqueta("Todos los puestos están libres.", 12, COLOR_VERDE)
	zona_puestos.add_child(etiqueta_estado_general)

	var panel_historial := crear_panel()
	panel_historial.custom_minimum_size.y = 175
	columna.add_child(panel_historial)
	var historial_contenido := VBoxContainer.new()
	historial_contenido.add_theme_constant_override("separation", 6)
	panel_historial.add_child(historial_contenido)
	historial_contenido.add_child(etiqueta("HISTORIAL DE LA SESIÓN", 15, COLOR_TEXTO))
	lista_registros = ItemList.new()
	lista_registros.size_flags_vertical = Control.SIZE_EXPAND_FILL
	lista_registros.custom_minimum_size.y = 105
	lista_registros.select_mode = ItemList.SELECT_SINGLE
	historial_contenido.add_child(lista_registros)

	etiqueta_aviso = etiqueta("", 12, COLOR_AMBAR)
	etiqueta_aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	columna.add_child(etiqueta_aviso)
	var pie := etiqueta("PROTOTIPO ACADÉMICO · No conectado a cámaras, reconocimiento de placas, base de datos ni sistemas reales de acceso.", 10, COLOR_SECUNDARIO)
	pie.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	columna.add_child(pie)


func crear_tarjeta_resumen(titulo: String, color_valor: Color) -> PanelContainer:
	var panel := crear_panel()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var caja := VBoxContainer.new()
	caja.name = "CajaResumen"
	caja.add_theme_constant_override("separation", 3)
	panel.add_child(caja)
	caja.add_child(etiqueta(titulo, 10, COLOR_SECUNDARIO))
	var valor := etiqueta("0", 22, color_valor)
	valor.name = "Valor"
	caja.add_child(valor)
	return panel


func crear_panel() -> PanelContainer:
	var panel := PanelContainer.new()
	var estilo := StyleBoxFlat.new()
	estilo.bg_color = COLOR_PANEL
	estilo.set_corner_radius_all(10)
	estilo.set_content_margin_all(12)
	estilo.border_width_left = 1
	estilo.border_width_right = 1
	estilo.border_width_top = 1
	estilo.border_width_bottom = 1
	estilo.border_color = Color("#2b3b58")
	panel.add_theme_stylebox_override("panel", estilo)
	return panel


func etiqueta(texto: String, tamano: int, color: Color) -> Label:
	var control := Label.new()
	control.text = texto
	control.add_theme_font_size_override("font_size", tamano)
	control.add_theme_color_override("font_color", color)
	return control


func boton(texto: String, color_fondo: Color) -> Button:
	var control := Button.new()
	control.text = texto
	control.custom_minimum_size = Vector2(0, 34)
	control.add_theme_color_override("font_color", COLOR_TEXTO)
	var estilo := StyleBoxFlat.new()
	estilo.bg_color = color_fondo
	estilo.set_corner_radius_all(7)
	estilo.set_content_margin_all(8)
	control.add_theme_stylebox_override("normal", estilo)
	var estilo_hover := estilo.duplicate() as StyleBoxFlat
	estilo_hover.bg_color = color_fondo.lightened(0.13)
	control.add_theme_stylebox_override("hover", estilo_hover)
	return control


func registrar_entrada() -> void:
	var placa := entrada_placa.text.strip_edges().to_upper().replace(" ", "")
	if placa.is_empty():
		mostrar_aviso("Escribe una placa de prueba antes de registrar.", COLOR_AMBAR)
		return
	for registro in registros:
		if str(registro.get("placa", "")) == placa and str(registro.get("estado", "")) == "Dentro":
			mostrar_aviso("Esa placa ya tiene una entrada activa en esta sesión.", COLOR_AMBAR)
			return
	if selector_puesto.item_count <= 1 or selector_puesto.selected <= 0:
		mostrar_aviso("Selecciona un puesto disponible.", COLOR_AMBAR)
		return
	var puesto := selector_puesto.get_item_text(selector_puesto.selected)
	if not puestos.has(puesto) or str(puestos[puesto]) != "":
		mostrar_aviso("El puesto elegido ya no está disponible. Selecciona otro.", COLOR_AMBAR)
		actualizar_interfaz()
		return
	var registro := {
		"id": siguiente_id,
		"placa": placa,
		"tipo": selector_tipo.get_item_text(selector_tipo.selected),
		"puesto": puesto,
		"entrada": Time.get_time_string_from_system(),
		"salida": "—",
		"estado": "Dentro"
	}
	siguiente_id += 1
	registros.append(registro)
	puestos[puesto] = placa
	entrada_placa.clear()
	mostrar_aviso("Entrada de demostración registrada: %s → %s." % [placa, puesto], COLOR_VERDE)
	actualizar_interfaz()


func registrar_salida_seleccionada() -> void:
	var seleccionados := lista_registros.get_selected_items()
	if seleccionados.is_empty():
		mostrar_aviso("Selecciona un registro del historial para registrar la salida.", COLOR_AMBAR)
		return
	var id_seleccionado := int(lista_registros.get_item_metadata(seleccionados[0]))
	for registro in registros:
		if int(registro.get("id", -1)) == id_seleccionado:
			if str(registro.get("estado", "")) != "Dentro":
				mostrar_aviso("Ese registro ya tiene salida.", COLOR_AMBAR)
				return
			registro["salida"] = Time.get_time_string_from_system()
			registro["estado"] = "Salió"
			var puesto := str(registro.get("puesto", ""))
			if puestos.has(puesto) and str(puestos[puesto]) == str(registro.get("placa", "")):
				puestos[puesto] = ""
			mostrar_aviso("Salida de demostración registrada para %s." % str(registro.get("placa", "")), COLOR_VERDE)
			actualizar_interfaz()
			return
	mostrar_aviso("No se pudo localizar el registro seleccionado.", COLOR_ROJO)


func actualizar_interfaz() -> void:
	if selector_puesto != null:
		selector_puesto.clear()
		selector_puesto.add_item("Seleccionar puesto libre…")
		selector_puesto.select(0)
		for nombre_puesto in puestos.keys():
			if str(puestos[nombre_puesto]) == "":
				selector_puesto.add_item(str(nombre_puesto))
	if etiqueta_disponibles != null:
		var ocupados := 0
		for placa in puestos.values():
			if str(placa) != "":
				ocupados += 1
		etiqueta_disponibles.text = str(TOTAL_PUESTOS - ocupados)
		etiqueta_ocupados.text = str(ocupados)
		etiqueta_registros.text = str(registros.size())
	if cuadricula_puestos != null:
		for hijo in cuadricula_puestos.get_children():
			hijo.queue_free()
		for nombre_puesto in puestos.keys():
			var placa := str(puestos[nombre_puesto])
			var libre := placa.is_empty()
			var texto := str(nombre_puesto) + "\n" + ("LIBRE" if libre else placa)
			var control := boton(texto, Color("#1c5949") if libre else Color("#633847"))
			control.custom_minimum_size = Vector2(105, 56)
			control.pressed.connect(seleccionar_puesto.bind(str(nombre_puesto)))
			cuadricula_puestos.add_child(control)
		if etiqueta_estado_general != null:
			var ocupados_actuales := 0
			for placa_actual in puestos.values():
				if str(placa_actual) != "":
					ocupados_actuales += 1
			etiqueta_estado_general.text = "%d de %d puestos ocupados." % [ocupados_actuales, TOTAL_PUESTOS]
			etiqueta_estado_general.add_theme_color_override("font_color", COLOR_AMBAR if ocupados_actuales > 0 else COLOR_VERDE)
	if lista_registros != null:
		var seleccionado_anterior := -1
		var seleccionados_anteriores := lista_registros.get_selected_items()
		if not seleccionados_anteriores.is_empty():
			seleccionado_anterior = int(lista_registros.get_item_metadata(seleccionados_anteriores[0]))
		lista_registros.clear()
		var indice_a_restaurar := -1
		for i in range(registros.size()):
			var registro: Dictionary = registros[i]
			var linea := "%s  ·  %s  ·  %s  ·  %s  ·  Ent. %s" % [registro["placa"], registro["tipo"], registro["puesto"], registro["estado"], registro["entrada"]]
			if str(registro["estado"]) == "Salió":
				linea += "  ·  Sal. " + str(registro["salida"])
			lista_registros.add_item(linea)
			lista_registros.set_item_metadata(i, int(registro["id"]))
			if int(registro["id"]) == seleccionado_anterior:
				indice_a_restaurar = i
		if indice_a_restaurar >= 0:
			lista_registros.select(indice_a_restaurar)


func seleccionar_puesto(nombre_puesto: String) -> void:
	if not puestos.has(nombre_puesto):
		return
	if str(puestos[nombre_puesto]) != "":
		mostrar_aviso("Puesto %s ocupado por %s." % [nombre_puesto, str(puestos[nombre_puesto])], COLOR_AMBAR)
		return
	for i in range(selector_puesto.item_count):
		if selector_puesto.get_item_text(i) == nombre_puesto:
			selector_puesto.select(i)
			mostrar_aviso("Puesto %s seleccionado para la siguiente entrada." % nombre_puesto, COLOR_AZUL)
			return


func mostrar_aviso(texto: String, color: Color) -> void:
	if etiqueta_aviso == null:
		return
	etiqueta_aviso.text = texto
	etiqueta_aviso.add_theme_color_override("font_color", color)


func reiniciar_demostracion() -> void:
	registros.clear()
	siguiente_id = 1
	for puesto in puestos.keys():
		puestos[puesto] = ""
	entrada_placa.clear()
	selector_tipo.select(0)
	mostrar_aviso("Demostración reiniciada. No se borró ningún dato externo porque no hay almacenamiento conectado.", COLOR_AMBAR)
	actualizar_interfaz()


func volver_al_juego() -> void:
	get_tree().change_scene_to_file(ESCENA_PRINCIPAL_2D)
