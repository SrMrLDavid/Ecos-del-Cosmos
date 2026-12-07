extends Node

# Entrada 014 — Cuaderno: catalogo de minerales y Ecos, fabricacion, tecnologia y Estatica.
# Se maneja solo con teclado (el raton queda liberado mientras esta abierto):
#   K abre/cierra | T abre en Fabricacion | Izq/Der cambia de pagina | Arriba/Abajo elige | Enter actua.

const PAGINAS: Array[String] = ["Minerales", "Ecos", "Fabricación", "Tecnología", "Estática y canto"]
const LINEAS_VISIBLES: int = 13

var id_modulo: String = "cuaderno"
var host = null
var abierto: bool = false
var pagina: int = 0
var seleccion: int = 0

var panel: PanelContainer = null
var etiqueta_pestanas: Label = null
var etiqueta_cuerpo: Label = null
var etiqueta_pie: Label = null


func iniciar(h) -> void:
	host = h
	var capa: CanvasLayer = host.get("capa_ui")
	panel = PanelContainer.new()
	panel.name = "CuadernoCientifico"
	panel.anchor_left = 0.5
	panel.anchor_right = 0.5
	panel.anchor_top = 0.5
	panel.anchor_bottom = 0.5
	panel.offset_left = -400.0
	panel.offset_right = 400.0
	panel.offset_top = -280.0
	panel.offset_bottom = 280.0
	panel.visible = false
	var columna := VBoxContainer.new()
	columna.add_theme_constant_override("separation", 8)
	panel.add_child(columna)

	etiqueta_pestanas = Label.new()
	etiqueta_pestanas.add_theme_font_size_override("font_size", 16)
	columna.add_child(etiqueta_pestanas)

	etiqueta_cuerpo = Label.new()
	etiqueta_cuerpo.custom_minimum_size = Vector2(760.0, 440.0)
	etiqueta_cuerpo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta_cuerpo.add_theme_font_size_override("font_size", 14)
	columna.add_child(etiqueta_cuerpo)

	etiqueta_pie = Label.new()
	etiqueta_pie.add_theme_font_size_override("font_size", 12)
	columna.add_child(etiqueta_pie)
	capa.add_child(panel)


func abrir(en_pagina: int) -> void:
	abierto = true
	pagina = clampi(en_pagina, 0, PAGINAS.size() - 1)
	seleccion = 0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	panel.visible = true
	refrescar()


func cerrar() -> void:
	abierto = false
	panel.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func procesar_tecla(evento) -> bool:
	var codigo: int = evento.keycode
	if not abierto:
		if codigo == KEY_K:
			abrir(0)
			return true
		if codigo == KEY_T:
			abrir(2)
			return true
		return false
	match codigo:
		KEY_K, KEY_T, KEY_ESCAPE:
			cerrar()
		KEY_LEFT:
			pagina = posmod(pagina - 1, PAGINAS.size())
			seleccion = 0
			refrescar()
		KEY_RIGHT:
			pagina = posmod(pagina + 1, PAGINAS.size())
			seleccion = 0
			refrescar()
		KEY_UP:
			seleccion = maxi(0, seleccion - 1)
			refrescar()
		KEY_DOWN:
			seleccion += 1
			refrescar()
		KEY_ENTER, KEY_KP_ENTER, KEY_SPACE:
			accionar()
			refrescar()
	return true


func accionar() -> void:
	var industria: Variant = host.get("m_industria")
	if industria == null or not is_instance_valid(industria):
		return
	if pagina == 2:
		var lista: Array = industria.get("recetas")
		if seleccion >= 0 and seleccion < lista.size():
			industria.call("fabricar", str((lista[seleccion] as Dictionary).get("id", "")))
	elif pagina == 3:
		var tecs: Array = industria.get("tecnologias")
		if seleccion >= 0 and seleccion < tecs.size():
			industria.call("desbloquear", str((tecs[seleccion] as Dictionary).get("id", "")))


func ventana(lineas: Array, indice_sel: int) -> String:
	# Muestra un tramo de LINEAS_VISIBLES lineas alrededor de la seleccion.
	var total: int = lineas.size()
	var inicio: int = 0
	if total > LINEAS_VISIBLES:
		inicio = clampi(indice_sel - floori(float(LINEAS_VISIBLES) / 2.0), 0, total - LINEAS_VISIBLES)
	var salida: Array[String] = []
	for i in range(inicio, mini(total, inicio + LINEAS_VISIBLES)):
		salida.append(str(lineas[i]))
	var texto: String = "\n".join(salida)
	if total > LINEAS_VISIBLES:
		texto += "\n(" + str(indice_sel + 1) + "/" + str(total) + ")"
	return texto


func marca(indice: int) -> String:
	return "> " if indice == seleccion else "   "


func refrescar() -> void:
	var industria: Variant = host.get("m_industria")
	var rp: int = 0
	if industria != null and is_instance_valid(industria):
		rp = int(industria.get("rp"))
	var pestanas: Array[String] = []
	for i in range(PAGINAS.size()):
		pestanas.append(("[" + PAGINAS[i] + "]") if i == pagina else PAGINAS[i])
	etiqueta_pestanas.text = "CUADERNO — " + "  ".join(pestanas)
	match pagina:
		0:
			etiqueta_cuerpo.text = texto_minerales()
		1:
			etiqueta_cuerpo.text = texto_ecos()
		2:
			etiqueta_cuerpo.text = texto_fabricacion()
		3:
			etiqueta_cuerpo.text = texto_tecnologia()
		4:
			etiqueta_cuerpo.text = texto_estatica()
	etiqueta_pie.text = "RP: " + str(rp) + "  |  Izq/Der: página  |  Arriba/Abajo: elegir  |  Enter: fabricar / investigar  |  K o Esc: cerrar"


func texto_minerales() -> String:
	var catalogo: Dictionary = host.get("catalogo_materiales")
	var industria: Variant = host.get("m_industria")
	var inventario: Dictionary = host.get("inventario")
	var vistos: Dictionary = {}
	if industria != null and is_instance_valid(industria):
		vistos = industria.get("minerales_vistos")
	var lineas: Array = []
	var descubiertos: int = 0
	for id_mat in catalogo.keys():
		var info: Dictionary = catalogo[id_mat]
		var categoria: String = str(info.get("categoria", ""))
		if categoria.begins_with("gas") or categoria.begins_with("vapor"):
			continue
		if vistos.has(str(id_mat)) or int(inventario.get(str(id_mat), 0)) > 0:
			descubiertos += 1
			lineas.append(str(info.get("nombre_cientifico", id_mat)) + " (" + str(info.get("formula", "?")) + ") — " + categoria + " | en inventario: " + str(int(inventario.get(str(id_mat), 0))))
			lineas.append("      " + str(info.get("nota_cientifica", "")))
		else:
			lineas.append("???  (sin descubrir)")
	return "MINERALES DESCUBIERTOS: " + str(descubiertos) + " (Arriba/Abajo para desplazar)\n\n" + ventana(lineas, mini(seleccion, maxi(0, lineas.size() - 1)))


func texto_ecos() -> String:
	var ecos: Variant = host.get("m_ecos")
	if ecos == null or not is_instance_valid(ecos):
		return "El módulo de Ecos no está activo."
	var especies: Dictionary = ecos.get("especies")
	var descubiertas: Dictionary = ecos.get("descubiertas")
	var grupo: Array = ecos.get("grupo")
	var industria: Variant = host.get("m_industria")
	var decodifica: bool = industria != null and is_instance_valid(industria) and bool(industria.call("tiene_tecnologia", "decodificador"))
	var lineas: Array = []
	lineas.append("GRUPO (" + str(grupo.size()) + "):")
	for a in grupo:
		lineas.append("   " + str(a.get("apodo", "Eco")) + " — vínculo " + str(int(float(a.get("vinculo", 0.0)) * 100.0)) + "%")
	lineas.append("")
	lineas.append("CATÁLOGO DE ESPECIES (" + str(descubiertas.size()) + "/" + str(especies.size()) + "):")
	for id_esp in especies.keys():
		var esp: Dictionary = especies[id_esp]
		if descubiertas.has(str(id_esp)):
			var patron: String = ecos.call("patron_como_texto", esp.get("patron", []))
			var linea: String = "   " + str(esp.get("nombre", id_esp)) + " — " + str(esp.get("rasgo", ""))
			if decodifica:
				linea += " [canto " + patron + "]"
			lineas.append(linea)
		else:
			lineas.append("   ???")
	return ventana(lineas, mini(seleccion, maxi(0, lineas.size() - 1)))


func texto_fabricacion() -> String:
	var industria: Variant = host.get("m_industria")
	if industria == null or not is_instance_valid(industria):
		return "El módulo de industria no está activo."
	var recetas: Array = industria.get("recetas")
	if seleccion >= recetas.size():
		seleccion = maxi(0, recetas.size() - 1)
	var lineas: Array = []
	for i in range(recetas.size()):
		var receta: Dictionary = recetas[i]
		var estado: String = ""
		if not bool(industria.call("receta_disponible", receta)):
			estado = "[BLOQUEADA: requiere " + str(receta.get("requiere_tecnologia", "")) + "]"
		elif bool(industria.call("puede_fabricar", receta)):
			estado = "[LISTA]"
		else:
			estado = "[faltan materiales]"
		lineas.append(marca(i) + str(receta.get("nombre", "?")) + " " + estado)
		lineas.append("        necesita: " + str(industria.call("texto_costes", receta.get("entradas", {}))))
	return "FABRICACIÓN (Enter fabrica la receta elegida)\n\n" + ventana(lineas, seleccion * 2)


func texto_tecnologia() -> String:
	var industria: Variant = host.get("m_industria")
	if industria == null or not is_instance_valid(industria):
		return "El módulo de industria no está activo."
	var tecs: Array = industria.get("tecnologias")
	if seleccion >= tecs.size():
		seleccion = maxi(0, tecs.size() - 1)
	var lineas: Array = []
	for i in range(tecs.size()):
		var tec: Dictionary = tecs[i]
		var id_tec: String = str(tec.get("id", ""))
		var estado: String = ""
		if bool(industria.call("tiene_tecnologia", id_tec)):
			estado = "[DESBLOQUEADA]"
		elif not bool(industria.call("prerrequisitos_cumplidos", tec)):
			estado = "[bloqueada: requiere " + ", ".join(PackedStringArray(tec.get("requiere", []))) + "]"
		elif bool(industria.call("puede_desbloquear", tec)):
			estado = "[LISTA PARA INVESTIGAR]"
		else:
			estado = "[faltan recursos]"
		lineas.append(marca(i) + str(tec.get("nombre", id_tec)) + " " + estado)
		lineas.append("        " + str(tec.get("descripcion", "")))
		lineas.append("        coste: " + str(int(tec.get("coste_rp", 0))) + " RP" + ((", " + str(industria.call("texto_costes", tec.get("coste_items", {})))) if not (tec.get("coste_items", {}) as Dictionary).is_empty() else ""))
	return "TECNOLOGÍA (Enter investiga la elegida)\n\n" + ventana(lineas, seleccion * 3)


func texto_estatica() -> String:
	var ecos: Variant = host.get("m_ecos")
	if ecos == null or not is_instance_valid(ecos):
		return "El módulo de Ecos no está activo."
	var patron: Array = ecos.get("patron_maestro")
	var zonas: Dictionary = ecos.get("zonas_disueltas")
	var clave: String = str(ecos.get("clave_planeta"))
	var n_zonas: int = (zonas.get(clave, []) as Array).size()
	var texto: String = "ESTÁTICA Y CANTO\n\n"
	texto += "La Estática es una distorsión (ruido en pantalla, sonido degradado) que cubre parte de cada mundo.\n"
	texto += "Se disuelve cantando, con el modo canto (C) activado, la secuencia de sintonía del planeta.\n\n"
	texto += "Secuencia de sintonía de este planeta: " + str(ecos.call("patron_como_texto", patron)) + "\n"
	texto += "Zonas disueltas aquí: " + str(n_zonas) + "\n"
	texto += "Estática en tu posición: " + str(int(float(ecos.get("estatica_jugador")) * 100.0)) + "%\n\n"
	texto += "CANTO: teclas 1-7 son las notas. Cerca de un Eco, este responde con su patrón; repítelo para sintonizarlo.\n"
	texto += "Con alta Estática hacen falta más resonancias para vincular a un Eco. El Prisma ayuda a resistirla."
	return texto
