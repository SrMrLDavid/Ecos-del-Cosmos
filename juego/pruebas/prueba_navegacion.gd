extends Node
## ORIGIN001-E006: Navegación y menús. Pila de pantallas, atrás (Esc / mando / Android), selector de ranuras,
## exportar/importar con confirmación, nueva partida en una ranura elegida, pausa y mínimos táctiles.
## Todo con partidas en una carpeta temporal. Solo PC headless: no prueba el botón atrás real de Android,
## ni el portapapeles del sistema, ni toques con un dedo.
var fallos := 0
const TMP := "user://prueba_navegacion/"
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _datos(sem: int, seg := 1830.0, etapa := "protocelula") -> Dictionary:
	return {"version": Partida.VERSION, "semilla": sem, "etapa": etapa, "completadas": [], "pulsos": 2, "mejoras": ["flagelo"], "adn": 5, "macro": [0.0, 0.0, 0.0], "segundos": seg}

func _txt(ruta: String, c: String) -> void:
	var f := FileAccess.open(ruta, FileAccess.WRITE); f.store_string(c); f.close()

func _limpiar() -> void:
	var da := DirAccess.open(TMP)
	if da != null:
		for f in da.get_files(): da.remove(f)
	DirAccess.remove_absolute(TMP)

func _vaciar() -> void:
	for n in 3: Partidas.borrar(n + 1)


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
	_limpiar(); Partidas.carpeta = TMP; Partidas.preparado = false; Partidas.activa = 1; Partidas.preparar()
	_pura()
	_partida_nueva_en()
	await _menu()
	await _pausa()
	await _liberar_audio_de_prueba()
	Partidas.carpeta = carpeta0; Partidas.preparado = false; _limpiar()
	print("Fallos: ", fallos)
	get_tree().quit(1 if fallos > 0 else 0)

# ------------------------------------------------------------------ lógica pura
func _pura() -> void:
	var p := Pantallas.new("principal")
	ok(p.actual() == "principal" and p.en_raiz() and p.profundidad() == 1, "la pila empieza en la raíz")
	ok(p.atras()["raiz"] == true and p.actual() == "principal", "atrás en la raíz no desapila y avisa que es la raíz")
	ok(p.abrir("opciones") and p.actual() == "opciones" and not p.en_raiz(), "abrir apila")
	ok(not p.abrir("opciones") and p.profundidad() == 2, "abrir la pantalla actual no duplica")
	ok(not p.abrir("") and p.profundidad() == 2, "id vacío se rechaza")
	ok(p.abrir("creditos") and p.profundidad() == 3, "se puede apilar más")
	var r := p.atras()
	ok(r["raiz"] == false and r["cerrada"] == "creditos" and r["ahora"] == "opciones", "atrás desapila y dice qué cerró y dónde queda")
	ok(p.abrir("creditos") and p.volver_a("principal") and p.actual() == "principal" and p.profundidad() == 1, "volver_a descarta lo de encima")
	ok(not p.volver_a("no_existe"), "volver_a una pantalla que no está falla sin cambiar nada")
	for i in 20: p.abrir("p%d" % i)
	ok(p.profundidad() == Pantallas.MAX_PROFUNDIDAD, "la pila tiene tope (%d)" % Pantallas.MAX_PROFUNDIDAD)
	p.reiniciar(); ok(p.en_raiz(), "reiniciar vuelve a la raíz")
	ok(not p.doble_atras(10000) and p.doble_atras(11500), "doble atrás: la 2.ª pulsación dentro de 2 s sale")
	ok(not p.doble_atras(20000) and not p.doble_atras(23000), "doble atrás: fuera de la ventana no sale")
	ok(not p.doble_atras(30000) and p.doble_atras(31000) and not p.doble_atras(31500), "tras salir se reinicia la cuenta")
	# textos de ranuras
	ok(Pantallas.duracion(45) == "45 s" and Pantallas.duracion(125) == "2 min" and Pantallas.duracion(3725) == "1 h 02 min", "duración legible")
	var t := Pantallas.resumen_ranura({"ranura": 2, "estado": "ok", "etapa": "protocelula", "segundos": 1830.0, "semilla": 7919, "guardado": 1797230400})
	ok("Ranura 2" in t and "Protocélula" in t and "30 min" in t and "7919" in t and "guardada" in t, "resumen de ranura guardada: etapa, tiempo, semilla, fecha")
	ok(Pantallas.resumen_ranura({"ranura": 3, "estado": "vacia"}) == "Ranura 3 · Vacía", "resumen de ranura vacía")
	ok("Dañada" in Pantallas.resumen_ranura({"ranura": 1, "estado": "danada"}) and "más nueva" in Pantallas.resumen_ranura({"ranura": 1, "estado": "futura"}) and "copia de seguridad" in Pantallas.resumen_ranura({"ranura": 1, "estado": "copia", "etapa": "protocelula"}), "los estados dañada, futura y copia se distinguen")
	var a := Pantallas.acciones_ranura("ok")
	ok(a["jugar"] and a["nueva"] and a["exportar"] and a["borrar"] and a["importar"], "ranura guardada: todas las acciones")
	a = Pantallas.acciones_ranura("danada"); ok(not a["jugar"] and not a["exportar"] and a["nueva"] and a["borrar"] and a["importar"], "ranura dañada: no se juega ni exporta, sí se reemplaza/borra/importa")
	a = Pantallas.acciones_ranura("futura"); ok(not a["jugar"] and not a["nueva"] and not a["exportar"] and not a["borrar"] and not a["importar"], "ranura de versión futura: ninguna acción (nunca se pisa)")
	a = Pantallas.acciones_ranura("vacia"); ok(not a["jugar"] and a["nueva"] and a["importar"] and not a["borrar"] and not a["exportar"], "ranura vacía: nueva e importar")
	ok(not Pantallas.pisa("vacia") and Pantallas.pisa("ok") and Pantallas.pisa("danada") and Pantallas.pisa("copia"), "solo la ranura vacía no pide confirmación")
	var todos := true
	for e in ["formato", "ilegible", "suma", "sin_suma", "futuro", "ocupada", "ranura", "disco", "raro"]:
		if Pantallas.mensaje_importar(e).length() < 10: todos = false
	ok(todos, "todo error de importar tiene un mensaje claro")
	# entrada: acción atrás y gancho
	Entrada.preparar()
	ok(InputMap.has_action("atras"), "existe la acción «atrás» (datos/controles.json)")
	var teclas := 0; var mando := 0
	for ev in InputMap.action_get_events("atras"):
		if ev is InputEventKey: teclas += 1
		if ev is InputEventJoypadButton: mando += 1
	ok(teclas >= 1 and mando >= 1, "«atrás» tiene tecla y botón de mando")
	Entrada.al_atras = Callable()
	ok(not Entrada.atras(), "sin manejador «atrás» se ignora")
	var cuenta := [0]
	Entrada.al_atras = func() -> bool: cuenta[0] += 1; return true
	ok(Entrada.atras() and cuenta[0] == 1, "con manejador «atrás» lo llama")
	Entrada.al_atras = Callable()
	# toque mínimo
	var b := Button.new(); b.custom_minimum_size = Vector2(100, 10)
	var raiz := Control.new(); raiz.add_child(b); add_child(raiz)
	TemaHud.ajustar_toque(raiz, get_viewport())
	ok(b.custom_minimum_size.y >= 40.0 and b.custom_minimum_size.x == 100.0, "ajustar_toque sube el alto de un botón pequeño sin tocar el ancho")
	var grande := Button.new(); grande.custom_minimum_size = Vector2(100, 200); raiz.add_child(grande)
	TemaHud.ajustar_toque(raiz, get_viewport())
	ok(grande.custom_minimum_size.y == 200.0, "ajustar_toque nunca reduce un botón grande")
	raiz.queue_free()
	ok(TemaHud.minimo_toque(get_viewport()) >= 40.0 and TemaHud.minimo_toque(get_viewport()) <= 96.0, "el mínimo táctil queda acotado entre 40 y 96")

# ------------------------------------------------------------------ nueva partida en ranura elegida
func _partida_nueva_en() -> void:
	_vaciar()
	ok(Partida.nueva(2) and Partidas.activa == 2 and Partidas.leer(2)["estado"] == "ok" and Partidas.leer(1)["estado"] == "vacia", "Partida.nueva(2) crea la partida en la ranura 2 y deja la 1 vacía")
	ok(not Partida.nueva(7) and not Partida.nueva(-3 + 0) == false, "una ranura inválida se rechaza")
	var sem2 := int(Partidas.leer(2)["datos"]["semilla"])
	# ranura de versión futura: no se pisa
	_txt(Partidas.ruta(3), JSON.stringify({"formato": 99, "suma": "x", "datos": {}}))
	ok(Partidas.leer(3)["estado"] == "futura", "ranura 3 preparada como versión futura")
	var antes := FileAccess.get_file_as_string(Partidas.ruta(3))
	ok(not Partida.nueva(3) and FileAccess.get_file_as_string(Partidas.ruta(3)) == antes, "Partida.nueva(3) sobre versión futura se rechaza y no toca el archivo")
	# ranura dañada: se puede reemplazar, queda copia .danada
	_txt(Partidas.ruta(1), "esto no es json {{{")
	ok(Partidas.leer(1)["estado"] == "danada", "ranura 1 preparada como dañada")
	ok(Partida.nueva(1) and Partidas.leer(1)["estado"] == "ok", "nueva en una ranura dañada la reemplaza")
	ok(FileAccess.file_exists(Partidas.ruta(1) + ".danada"), "…y conserva lo ilegible como .danada")
	ok(int(Partidas.leer(2)["datos"]["semilla"]) == sem2, "la ranura 2 no cambió")
	# continuar reanuda en la etapa guardada
	Partida.nueva(2); Partida.etapa = "protocelula"; Partida.guardar()
	ok(Partida.cargar(2) and Partida.etapa == "protocelula" and Etapas.escena_de(Partida.etapa) != "" and ResourceLoader.exists(Etapas.escena_de(Partida.etapa)), "continuar: la etapa guardada tiene escena jugable y existe")
	_vaciar()

# ------------------------------------------------------------------ menú
func _menu() -> void:
	_vaciar()
	var m: Node = load("res://escenas/menu.tscn").instantiate(); add_child(m)
	for i in 5: await get_tree().process_frame
	ok(m.pantalla_actual() == "principal" and m.columna.visible and m.tarjeta.visible, "el menú abre en la pantalla principal")
	ok(not m.btn_continuar.visible, "sin partidas no hay botón Continuar")
	ok(Entrada.al_atras.is_valid(), "el menú registra el manejador de «atrás»")
	Partidas.escribir(1, _datos(7919)); m._refrescar_principal()
	ok(m.btn_continuar.visible, "con una partida aparece Continuar")
	# navegación
	m._ir("partidas"); await get_tree().process_frame
	ok(m.pantalla_actual() == "partidas" and m.paneles["partidas"].visible and not m.columna.visible and not m.paneles["opciones"].visible, "Partidas se abre y oculta la principal")
	await get_tree().process_frame
	var columna_partidas: VBoxContainer = m.paneles["partidas"].get_child(0)
	var tiene_desplazamiento := false
	for hijo in columna_partidas.get_children():
		if hijo is ScrollContainer:
			tiene_desplazamiento = true
	ok(tiene_desplazamiento, "la lista de ranuras usa desplazamiento vertical independiente")
	ok(m.lista_partidas.get_child_count() == 3, "el selector muestra las 3 ranuras")
	var primera_tarjeta: Control = m.lista_partidas.get_child(0)
	ok(primera_tarjeta is PanelContainer and primera_tarjeta.get_theme_stylebox("panel") is StyleBoxTexture,
		"cada ranura se presenta en una tarjeta artesanal de cartón")
	var contenido_tarjeta: VBoxContainer = primera_tarjeta.get_child(0)
	ok(contenido_tarjeta.get_child_count() == 4 and contenido_tarjeta.get_child(0) is HBoxContainer
		and contenido_tarjeta.get_child(2) is HBoxContainer and contenido_tarjeta.get_child(3) is HBoxContainer,
		"la tarjeta separa estado, resumen, acciones principales y gestión")
	var acciones_principales := _botones(contenido_tarjeta.get_child(2))
	var acciones_gestion := _botones(contenido_tarjeta.get_child(3))
	ok(acciones_principales.size() == 2 and acciones_gestion.size() == 3,
		"las acciones se distribuyen en dos filas sin perder ninguna opción")
	var botones := 0; var chicos := 0; var minimo := TemaHud.minimo_toque(get_viewport())
	for tarj in m.lista_partidas.get_children():
		for b in _botones(tarj):
			botones += 1
			if b.custom_minimum_size.y < minimo - 0.01: chicos += 1
	ok(botones == 15 and chicos == 0, "15 botones de ranura, todos con alto táctil mínimo (%.0f)" % minimo)
	ok(Entrada.atras() and m.pantalla_actual() == "principal" and m.columna.visible, "«atrás» (por el gancho) vuelve a la principal")
	m._ir("opciones")
	var sliders_opciones := _deslizadores(m.paneles["opciones"])
	ok(sliders_opciones.size() == 4, "Opciones muestra los cuatro buses de audio")
	m._ir("creditos")
	ok(m.nav.profundidad() == 3 and m.paneles["creditos"].visible and not m.paneles["opciones"].visible, "principal → opciones → créditos apila")
	m._atras(); ok(m.pantalla_actual() == "opciones" and m.paneles["opciones"].visible, "atrás desde créditos vuelve a opciones")
	m._atras(); ok(m.pantalla_actual() == "principal", "atrás desde opciones vuelve a la principal")
	ok(m._atras() and m.pantalla_actual() == "principal" and not m.l_aviso_salida.visible, "atrás en la raíz (PC) no hace nada ni sale")
	m._ir("laboratorios"); ok(m.paneles["laboratorios"].visible, "Laboratorios se abre"); m._atras()
	# borrar con confirmación
	m._ir("partidas")
	m._borrar(1)
	ok(m.panel_conf.visible and m.b_si.visible, "borrar pide confirmación")
	ok(m._atras() and not m.panel_conf.visible and m.pantalla_actual() == "partidas" and Partidas.leer(1)["estado"] == "ok", "«atrás» cierra la confirmación primero y no borra")
	m._borrar(1); m._aceptar_conf()
	ok(Partidas.leer(1)["estado"] == "vacia" and not m.panel_conf.visible, "aceptar borra la ranura")
	# exportar / importar
	Partidas.escribir(1, _datos(1234))
	m._abrir_exportar(1)
	ok(m.pantalla_actual() == "codigo" and m.te_codigo.text.begins_with("ECOS1:") and not m.te_codigo.editable and m.fila_exportar.visible and not m.fila_importar.visible, "exportar muestra un código ECOS1 de solo lectura")
	var codigo: String = m.te_codigo.text
	m._atras()
	m._abrir_importar(2)
	ok(m.pantalla_actual() == "codigo" and m.te_codigo.editable and m.fila_importar.visible, "importar abre el cuadro editable")
	m.te_codigo.text = "esto no es un código"; m._importar_codigo()
	ok(m.l_codigo_msg.text == Pantallas.mensaje_importar("formato") and Partidas.leer(2)["estado"] == "vacia" and m.pantalla_actual() == "codigo", "un código inválido muestra el error y no escribe nada")
	m.te_codigo.text = codigo.substr(0, codigo.length() / 2); m._importar_codigo()
	ok(Partidas.leer(2)["estado"] == "vacia" and m.l_codigo_msg.text == Pantallas.mensaje_importar("ilegible"), "un código truncado no importa nada y dice que está incompleto")
	m.te_codigo.text = codigo; m._importar_codigo()
	ok(Partidas.leer(2)["estado"] == "ok" and int(Partidas.leer(2)["datos"]["semilla"]) == 1234 and m.pantalla_actual() == "partidas", "un código válido se importa en la ranura vacía y vuelve a Partidas")
	# importar sobre ocupada
	Partidas.escribir(3, _datos(9999))
	m._abrir_importar(3); m.te_codigo.text = codigo; m._importar_codigo()
	ok(m.panel_conf.visible and int(Partidas.leer(3)["datos"]["semilla"]) == 9999, "importar sobre una ranura ocupada pide confirmación y no cambia nada todavía")
	m._cerrar_modal()
	ok(int(Partidas.leer(3)["datos"]["semilla"]) == 9999, "cancelar deja la ranura como estaba")
	m._importar_codigo(); m._aceptar_conf()
	ok(int(Partidas.leer(3)["datos"]["semilla"]) == 1234 and m.pantalla_actual() == "partidas", "confirmar reemplaza la ranura con el código")
	# nueva aquí sobre ocupada
	m._nueva_en(1)
	ok(m.panel_conf.visible and int(Partidas.leer(1)["datos"]["semilla"]) == 1234, "«Nueva aquí» sobre una ranura ocupada pide confirmación sin tocarla")
	m._cerrar_modal()
	# nueva partida con las 3 ocupadas
	m._atras(); m._nueva()
	ok(m.panel_conf.visible and "ranura" in m.l_conf.text, "Nueva partida con las 3 ranuras ocupadas pide confirmación e indica cuál se reemplaza")
	m._cerrar_modal()
	# ranura futura y aviso en la principal
	DirAccess.remove_absolute(Partidas.ruta_copia(3))     # si quedara la copia .bak, la ranura se leería «de la copia», que es otro caso
	_txt(Partidas.ruta(3), JSON.stringify({"formato": 99, "suma": "x", "datos": {}})); m._refrescar_principal()
	ok(m.l_aviso_ranuras.visible and "más nueva" in m.l_aviso_ranuras.text, "la principal avisa de una ranura de versión más nueva")
	m._ir("partidas"); await get_tree().process_frame; await get_tree().process_frame
	var bloqueadas := 0
	for b in _botones(m.lista_partidas.get_child(2)):
		if b.disabled: bloqueadas += 1
	ok(bloqueadas == 5, "la ranura de versión futura tiene las 5 acciones desactivadas")
	m._atras()

	# Continuar nunca debe crear una partida nueva ni reemplazar archivos si ninguna ranura puede leerse.
	_vaciar()
	var futuros_antes: Array[String] = []
	for n in range(1, Partidas.RANURAS + 1):
		_txt(Partidas.ruta(n), JSON.stringify({"formato": 99, "suma": "x", "datos": {}}))
		futuros_antes.append(FileAccess.get_file_as_string(Partidas.ruta(n)))
	var semilla_antes := Partida.semilla
	m._continuar()
	ok(m.panel_conf.visible and not m.b_si.visible and Partida.semilla == semilla_antes,
		"Continuar informa del fallo de lectura sin iniciar otra partida")
	var futuros_intactos := true
	for n in range(1, Partidas.RANURAS + 1):
		futuros_intactos = futuros_intactos and FileAccess.get_file_as_string(Partidas.ruta(n)) == futuros_antes[n - 1]
	ok(futuros_intactos, "Continuar no modifica ninguna ranura de una versión futura")
	m._cerrar_modal()

	m.free(); await get_tree().process_frame
	ok(not Entrada.al_atras.is_valid(), "al liberar el menú se quita el manejador de «atrás»")
	_vaciar()

func _deslizadores(n: Node) -> Array:
	var out: Array = []
	if n is HSlider: out.append(n)
	for h in n.get_children(): out += _deslizadores(h)
	return out

func _botones(n: Node) -> Array:
	var out: Array = []
	if n is Button: out.append(n)
	for h in n.get_children(): out += _botones(h)
	return out

# ------------------------------------------------------------------ pausa
func _pausa() -> void:
	var p := Pausa.new(); add_child(p)
	await get_tree().process_frame
	ok(Entrada.al_atras.is_valid(), "la pausa registra «atrás»")
	ok(_deslizadores(p).size() == 4, "la pausa ofrece los mismos cuatro buses que Opciones")
	ok(Entrada.atras() and get_tree().paused and p.panel.visible, "«atrás» en juego abre la pausa")
	ok(Entrada.atras() and not get_tree().paused and not p.panel.visible, "«atrás» otra vez la cierra")
	p.free(); await get_tree().process_frame
	ok(not Entrada.al_atras.is_valid(), "al salir la pausa quita su manejador")
	ok(not get_tree().paused, "el árbol no queda pausado")
