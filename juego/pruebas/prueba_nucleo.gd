extends SceneTree
## ORIGIN001-E003: Núcleo. Prueba Eventos, Registro, Escala y Etapas en sus límites, y su conexión con Partida.
## No toca la partida real del jugador: respalda y restaura user://partida.* y usa archivos de registro propios.
var fallos := 0

class Oyente:
	extends RefCounted
	var recibidos: Array = []
	var cancelar_al_recibir := false
	var evento := ""
	func al_recibir(d: Dictionary) -> void:
		recibidos.append(d)
		if cancelar_al_recibir: Eventos.desuscribir(evento, Callable(self, "al_recibir"))

func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _leer(ruta: String) -> String:
	if not FileAccess.file_exists(ruta): return ""
	var f := FileAccess.open(ruta, FileAccess.READ); var s := f.get_as_text(); f.close(); return s

func _borrar(ruta: String) -> void:
	if FileAccess.file_exists(ruta): DirAccess.open("user://").remove(ruta.get_file())

func _init() -> void:
	_registro(); _eventos(); _escala(); _etapas(); _partida()
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)

# El registro de prueba no debe quedar en el disco ni apuntar a archivos de prueba.
func _restaurar_registro() -> void:
	for r in ["user://prueba_registro.log", "user://prueba_registro_ant.log"]: _borrar(r)
	Registro.ruta = "user://registro.log"; Registro.ruta_anterior = "user://registro_anterior.log"

# ------------------------------------------------------------------ Registro
func _registro() -> void:
	Registro.ruta = "user://prueba_registro.log"; Registro.ruta_anterior = "user://prueba_registro_ant.log"
	_borrar(Registro.ruta); _borrar(Registro.ruta_anterior)
	Registro.vaciar()
	ok(Registro.cantidad() == 0 and Registro.ultimos(5).is_empty(), "Registro: vacío al inicio")
	Registro.anotar("a", "uno"); Registro.anotar("b", "dos"); Registro.anotar("c", "tres")
	var u := Registro.ultimos(2)
	ok(Registro.cantidad() == 3 and u.size() == 2 and u[0][2] == "dos" and u[1][2] == "tres", "Registro: últimas 2 líneas, de antigua a reciente")
	ok(Registro.ultimos(0).is_empty() and Registro.ultimos(-7).is_empty() and Registro.ultimos(999).size() == 3, "Registro: n = 0, negativo o mayor que lo anotado se ajusta")
	Registro.vaciar()
	for i in 450: Registro.anotar("x", "msg %d" % i)
	ok(Registro.cantidad() == Registro.CAPACIDAD and Registro.total_anotado() == 450, "Registro: el anillo no crece (200 de 450)")
	var t := Registro.ultimos()
	ok(t.size() == 200 and t[0][2] == "msg 250" and t[199][2] == "msg 449", "Registro: tras dar la vuelta conserva el orden (250..449)")
	Registro.vaciar()
	Registro.anotar("", "a\nb\r\nc"); Registro.anotar("CATEGORIA_MUY_LARGA_QUE_SE_RECORTA", "x".repeat(1000))
	var l := Registro.ultimos(2)
	ok(l[0][1] == "general" and not (l[0][2] as String).contains("\n"), "Registro: categoría vacía → general; saltos de línea limpiados")
	ok((l[1][1] as String).length() <= Registro.MAX_CATEGORIA and (l[1][2] as String).length() <= Registro.MAX_MENSAJE, "Registro: categoría y mensaje largos se recortan")
	var t0 := Time.get_ticks_msec()
	for i in 100000: Registro.anotar("carga", "linea %d" % i)
	var ms := Time.get_ticks_msec() - t0
	ok(Registro.cantidad() == Registro.CAPACIDAD, "Registro: 100 000 anotaciones sin crecer en memoria (%d ms, software)" % ms)
	# disco y detección de cierre anormal
	Registro.vaciar(); Registro.anotar("juego", "algo"); 
	ok(Registro.sucio and Registro.volcar() and not Registro.sucio and _leer(Registro.ruta).contains("juego: algo"), "Registro: volcar escribe en disco y limpia la marca")
	ok(Registro.volcar(), "Registro: volcar sin cambios no falla")
	var anormal := Registro.iniciar_sesion()     # el archivo anterior NO termina en «cierre limpio»
	ok(anormal and Registro.sesion_anterior_anormal and _leer(Registro.ruta_anterior).contains("juego: algo"), "Registro: detecta cierre sin «cierre limpio» y guarda el rastro anterior")
	ok(Registro.texto().contains("la sesión anterior no terminó"), "Registro: la sesión nueva deja el aviso")
	Registro.cerrar_limpio()
	ok(not Registro.iniciar_sesion() and not Registro.sesion_anterior_anormal, "Registro: tras un cierre limpio la sesión siguiente arranca normal")
	_borrar(Registro.ruta); _borrar(Registro.ruta_anterior)
	ok(not Registro.iniciar_sesion(), "Registro: sin archivo previo no hay aviso")
	_borrar(Registro.ruta); _borrar(Registro.ruta_anterior)

# ------------------------------------------------------------------ Eventos
func _eventos() -> void:
	Eventos.limpiar(); Registro.vaciar()
	var a := Oyente.new(); var b := Oyente.new()
	ok(Eventos.emitir("nadie") == 0, "Eventos: emitir sin receptores devuelve 0")
	ok(Eventos.suscribir("e", Callable(a, "al_recibir")) and Eventos.suscribir("e", Callable(b, "al_recibir")), "Eventos: dos suscripciones")
	ok(Eventos.suscribir("e", Callable(a, "al_recibir")) and Eventos.suscriptores("e") == 2, "Eventos: suscribirse dos veces no duplica")
	ok(Eventos.emitir("e", {"k": 1}) == 2 and a.recibidos[0]["k"] == 1 and b.recibidos.size() == 1, "Eventos: llega a todos con sus datos")
	Eventos.desuscribir("e", Callable(a, "al_recibir"))
	Eventos.emitir("e")
	ok(a.recibidos.size() == 1 and b.recibidos.size() == 2, "Eventos: tras desuscribirse ya no recibe")
	ok(not Eventos.suscribir("", Callable(a, "al_recibir")) and not Eventos.suscribir("e", Callable()), "Eventos: nombre vacío o Callable inválido se rechazan")
	# cancelarse mientras se recibe
	Eventos.limpiar()
	var c := Oyente.new(); c.cancelar_al_recibir = true; c.evento = "x"
	var d := Oyente.new()
	Eventos.suscribir("x", Callable(c, "al_recibir")); Eventos.suscribir("x", Callable(d, "al_recibir"))
	var n1 := Eventos.emitir("x"); var n2 := Eventos.emitir("x")
	ok(n1 == 2 and n2 == 1 and c.recibidos.size() == 1 and d.recibidos.size() == 2, "Eventos: un receptor puede cancelarse mientras recibe, sin romper la emisión")
	# objeto liberado
	Eventos.limpiar()
	var nodo := Node.new()
	nodo.set_script(null)
	var o := Oyente.new()
	Eventos.suscribir("y", Callable(o, "al_recibir"))
	var cb_nodo := Callable(nodo, "queue_free")
	Eventos.suscribir("y", cb_nodo)
	nodo.free()
	ok(Eventos.emitir("y") == 1 and Eventos.suscriptores("y") == 1, "Eventos: la suscripción de un objeto liberado se elimina sola")
	# límite de suscriptores
	Eventos.limpiar()
	var lote: Array = []
	var aceptadas := 0
	for i in Eventos.MAX_SUSCRIPTORES + 5:
		var oy := Oyente.new(); lote.append(oy)
		if Eventos.suscribir("z", Callable(oy, "al_recibir")): aceptadas += 1
	ok(aceptadas == Eventos.MAX_SUSCRIPTORES and Eventos.suscriptores("z") == Eventos.MAX_SUSCRIPTORES, "Eventos: el límite de %d suscriptores por evento se respeta" % Eventos.MAX_SUSCRIPTORES)
	# sin fugas
	Eventos.limpiar()
	var p := Oyente.new()
	for i in 1000:
		Eventos.suscribir("w", Callable(p, "al_recibir")); Eventos.desuscribir("w", Callable(p, "al_recibir"))
	ok(Eventos.suscriptores() == 0, "Eventos: 1000 suscripciones y cancelaciones no dejan restos")
	# registro de eventos
	Registro.vaciar()
	Eventos.emitir("visible", {"a": 1}); Eventos.emitir("silencioso", {}, false)
	ok(Registro.total_anotado() == 1 and Registro.texto().contains("visible"), "Eventos: solo se anota en Registro lo que no es silencioso")
	Eventos.emitir("grande", {"datos": "x".repeat(5000)})
	ok((Registro.ultimos(1)[0][2] as String).length() <= Registro.MAX_MENSAJE, "Eventos: datos enormes no desbordan el registro")
	Eventos.limpiar()

# ------------------------------------------------------------------ Escala
func _escala() -> void:
	Registro.vaciar()
	ok(is_equal_approx(Escala.u_m("protocelula"), 1.0e-6), "Escala: protocélula = 1 µm por unidad")
	ok(is_equal_approx(Escala.a_unidades(Escala.a_metros(37.5, "protocelula"), "protocelula"), 37.5), "Escala: ida y vuelta metros ↔ unidades")
	ok(Registro.total_anotado() == 0, "Escala: una etapa real no deja avisos")
	ok(Escala.u_m("no_existe") == 1.0 and Registro.texto().contains("etapa desconocida"), "Escala: etapa desconocida → 1 m/unidad y rastro en Registro (no cierra el juego)")
	ok(not is_nan(Escala.a_unidades(5.0, "no_existe")) and not is_inf(Escala.a_unidades(5.0, "no_existe")), "Escala: convertir con etapa desconocida no da NaN ni infinito")
	ok(Escala.texto_longitud(NAN) == "—" and Escala.texto_longitud(INF) == "infinito" and Escala.texto_longitud(-INF) == "infinito", "Escala: NaN e infinito se muestran sin romper")
	ok(Escala.texto_longitud(0.0) == "0 nm" and Escala.texto_longitud(-2.0e-6) == "-2 µm", "Escala: cero y negativos")
	ok(Escala.texto_longitud(1.0e30).ends_with("años luz") and Escala.texto_longitud(2.0e-6) == "2 µm" and Escala.texto_longitud(3.5e-3) == "3,5 mm", "Escala: extremos y formato con coma")
	ok(Escala.texto_duracion(NAN) == "—" and Escala.texto_duracion(-5.0) == "0 s" and Escala.texto_duracion(INF) == "nunca" and Escala.texto_duracion(30.0) == "30 s", "Escala: duraciones límite")
	ok(Escala.segundos_de_viaje(1.0, 0.0) == INF and Escala.segundos_de_viaje(1.0, -3.0) == INF, "Escala: velocidad nula o negativa = nunca llega")
	ok(absf(Escala.segundos_de_viaje(1.0, 30.0e-6) / 3600.0 - 9.259) < 0.01, "Escala: 1 m a 30 µm/s ≈ 9,3 h (regla de oro documentada)")

# ------------------------------------------------------------------ Etapas
func _etapas() -> void:
	ok(Etapas.validar().is_empty(), "Etapas: la tabla es coherente %s" % [Etapas.validar()])
	ok(Etapas.indice("no_existe") == -1 and Etapas.datos("no_existe").is_empty() and Etapas.siguiente("no_existe") == "", "Etapas: id desconocido no rompe")
	var id := Etapas.inicial(); var cadena: Array = []
	while id != "" and cadena.size() < 20: cadena.append(id); id = Etapas.siguiente(id)
	ok(cadena.size() == Etapas.LISTA.size() and cadena[0] == "protocelula" and Etapas.siguiente(cadena[-1]) == "", "Etapas: la cadena recorre las %d etapas y termina" % Etapas.LISTA.size())
	ok(Etapas.escena_de("procariota") == "" and Etapas.escena_de("no_existe") == "", "Etapas: una etapa no jugable no tiene escena")
	var todas := true
	for e in Etapas.LISTA:
		if Etapas.jugable(e["id"]) and not ResourceLoader.exists(Etapas.escena_de(e["id"])): todas = false
	ok(todas and ResourceLoader.exists(Etapas.escena_de(Etapas.inicial())), "Etapas: toda etapa jugable apunta a una escena que existe")

# ------------------------------------------------------------------ Partida (conexión con Eventos y Registro)
func _partida() -> void:
	var carpeta0 := Partidas.carpeta; var activa0 := Partidas.activa
	Partidas.carpeta = "user://prueba_nucleo_partidas/"; Partidas.preparado = false; Partidas.activa = 1
	Partidas.preparar()
	var sem0 := Partida.semilla; var et0 := Partida.etapa; var pul0 := Partida.pulsos
	Eventos.limpiar(); Registro.vaciar()
	var oy := Oyente.new()
	Eventos.suscribir(Eventos.PARTIDA_GUARDADA, Callable(oy, "al_recibir")); Eventos.suscribir(Eventos.PARTIDA_CARGADA, Callable(oy, "al_recibir"))
	Partida.semilla = 4242; Partida.etapa = "protocelula"; Partida.pulsos = 2
	ok(Partida.guardar() and oy.recibidos.size() == 1 and oy.recibidos[0]["pulsos"] == 2, "Partida: guardar avisa por el bus y devuelve true")
	Partida.guardar()                                         # la segunda deja la primera como copia (.bak)
	var f := FileAccess.open(Partidas.ruta(1), FileAccess.WRITE); f.store_string("{esto no es json"); f.close()
	Partida.semilla = 1
	ok(Partida.cargar() and Partida.semilla == 4242, "Partida: con el archivo dañado recupera de la copia")
	ok(Registro.texto().contains("dañado"), "Partida: el archivo dañado deja rastro en Registro")
	ok(oy.recibidos[-1]["origen"] == "copia", "Partida: el aviso de carga dice que vino de la copia")
	# etapa desconocida en un guardado
	Partidas.escribir(1, {"version": 2, "semilla": 7, "etapa": "marciana"})
	ok(Partida.cargar() and Partida.etapa == Etapas.inicial(), "Partida: una etapa desconocida cae en la inicial, con rastro")
	for n in range(1, 4): Partidas.borrar(n)
	DirAccess.remove_absolute(Partidas.carpeta + "indice.json"); DirAccess.remove_absolute(Partidas.carpeta)
	Partidas.carpeta = carpeta0; Partidas.preparado = false; Partidas.activa = activa0
	Partida.semilla = sem0; Partida.etapa = et0; Partida.pulsos = pul0
	Eventos.limpiar()
	_restaurar_registro()
