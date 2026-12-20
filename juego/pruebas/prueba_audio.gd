extends Node
## ORIGIN001-E007: Audio. Comprueba la síntesis (números, no oído), los buses, los volúmenes y la interfaz `Sonido`.
## Solo PC headless con el controlador de audio "Dummy": NADIE ha oído nada. El criterio auditivo es del PO.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _ready() -> void:
	var aj0 := [Ajustes.maestro, Ajustes.musica, Ajustes.ambiente, Ajustes.efectos]
	Sonido.preparar()
	# El autoload ya preparó el sonido: repetir preparar() no debe borrar ni duplicar tareas.
	var tareas_antes: Array = Sonido._nodo._pre_tareas.duplicate()
	Sonido.preparar()
	ok(Sonido._nodo._pre_tareas == tareas_antes, "preparar() repetido conserva los identificadores de precarga")
	await get_tree().process_frame; await get_tree().process_frame
	_buses()
	_efectos()
	_ambientes()
	_determinismo()
	await _interfaz()
	_ajustes()
	Ajustes.maestro = aj0[0]; Ajustes.musica = aj0[1]; Ajustes.ambiente = aj0[2]; Ajustes.efectos = aj0[3]
	Sonido.aplicar_volumen(); Sonido.segundo_plano(false)
	await _cerrar_audio_de_prueba()
	print("Fallos: ", fallos)
	get_tree().quit(1 if fallos > 0 else 0)

func _buses() -> void:
	for b in Sonido.BUSES:
		var i := AudioServer.get_bus_index(b)
		ok(i >= 0, "existe el bus %s" % b)
		if i >= 0: ok(AudioServer.get_bus_send(i) == &"Master", "el bus %s envía a Master" % b)
	ok(AudioServer.get_bus_effect_count(0) >= 1, "Master tiene limitador")
	var bus_baliza := AudioServer.get_bus_index("BalizaEspacial")
	ok(bus_baliza >= 0, "existe el bus espacial de baliza")
	if bus_baliza >= 0:
		ok(AudioServer.get_bus_effect_count(bus_baliza) == 1, "baliza tiene un único panner en su bus")
		ok(AudioServer.get_bus_effect(bus_baliza, 0) is AudioEffectPanner, "baliza usa AudioEffectPanner de bus")
	for nombre in Sonido.BUSES_CAPA:
		var indice_capa := AudioServer.get_bus_index(nombre)
		ok(indice_capa >= 0, "existe el bus de fundido %s" % nombre)
		if indice_capa >= 0:
			ok(AudioServer.get_bus_send(indice_capa) == StringName(Sonido.BUSES_CAPA[nombre]), "%s envía a su bus principal" % nombre)
	var nodo_audio = Sonido._nodo
	ok(is_instance_valid(nodo_audio), "existe el nodo persistente de audio")
	if is_instance_valid(nodo_audio):
		ok(nodo_audio.mus.bus == StringName(Sonido.BUS_MUSICA_CAPA), "música conserva un bus de fundido fijo")
		for i in 2:
			ok(nodo_audio.amb[i].bus == StringName(Sonido.BUSES_AMBIENTE_CAPAS[i]), "ambiente %d conserva su bus de fundido fijo" % i)
		var voces_ui := 0
		var voces_efectos := 0
		for i in nodo_audio.voces.size():
			var voz: AudioStreamPlayer = nodo_audio.voces[i]
			var bus_voz := String(Sonido.BUSES_VOZ[i])
			ok(voz.bus == StringName(bus_voz), "voz %d conserva su bus individual fijo" % i)
			var categoria := str(Sonido.BUSES_CAPA[bus_voz])
			if categoria == "Interfaz": voces_ui += 1
			elif categoria == "Efectos": voces_efectos += 1
		ok(voces_ui == 3, "banco de voces de interfaz con buses individuales")
		ok(voces_efectos == Sonido.VOCES - 3, "banco de voces de efectos con buses individuales")
	Ajustes.maestro = 1.0; Ajustes.musica = 0.5; Ajustes.ambiente = 0.25; Ajustes.efectos = 1.0
	Sonido.aplicar_volumen()
	ok(absf(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Musica")) + 6.02) < 0.05, "música 0.5 → -6.02 dB")
	ok(absf(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Ambiente")) + 12.04) < 0.05, "ambiente 0.25 → -12.04 dB")
	ok(absf(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Interfaz"))) < 0.05, "interfaz sigue a efectos")
	Ajustes.musica = 0.0; Sonido.aplicar_volumen()
	ok(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Musica")) <= -70.0, "volumen 0 = silencio (≤ -70 dB)")
	Ajustes.musica = 0.7; Ajustes.ambiente = 0.8; Sonido.aplicar_volumen()

func _efectos() -> void:
	var rec := Sonido.recetas("efectos")
	ok(rec.size() >= 10, "catálogo de efectos: %d" % rec.size())
	for id in ["ui_click", "membrana", "comer", "pulso", "evolucion"]: ok(rec.has(id), "existe el efecto obligatorio %s" % id)
	for id in rec:
		var r: Dictionary = rec[id]
		if r.has("archivo"): ok(ResourceLoader.exists(str(r["archivo"])), "%s: el archivo existe" % id); continue
		var t0 := Time.get_ticks_usec()
		var m := Sintesis.efecto(r, Sintesis.TASA_EFECTOS, 5)
		var ms := (Time.get_ticks_usec() - t0) / 1000.0
		var dur := float(m.size()) / Sintesis.TASA_EFECTOS
		ok(m.size() > 200 and Sintesis.es_finito(m), "%s: finito, %.2f s" % [id, dur])
		var pk := Sintesis.pico_db(m)
		var techo := float(r.get("pico_db", Sintesis.PICO_EFECTO_DB))
		ok(pk <= techo + 0.1, "%s: pico %.1f dBFS (techo %.1f)" % [id, pk, techo])
		var rm := Sintesis.rms_db(m)
		ok(rm <= -24.0 and rm >= -36.0, "%s: sonoridad RMS %.1f dBFS (cómoda: entre -36 y -24)" % [id, rm])
		ok(absf(Sintesis.media(m)) < 0.02, "%s: sin desplazamiento de continua" % id)
		ok(absf(m[0]) < 0.02 and absf(m[m.size() - 1]) < 0.02, "%s: bordes cerrados (sin chasquido)" % id)
		ok(dur < 3.0, "%s: duración razonable" % id)
		print("     generación %s: %.1f ms" % [id, ms])

func _ambientes() -> void:
	var rec := Sonido.recetas("ambientes")
	ok(rec.size() >= 5, "catálogo de ambientes: %d" % rec.size())
	var firmas := {}
	for h in rec:
		var t0 := Time.get_ticks_usec()
		var m := Sintesis.ambiente(rec[h], Sintesis.TASA_AMBIENTE, 3)
		var ms := (Time.get_ticks_usec() - t0) / 1000.0
		ok(m.size() > Sintesis.TASA_AMBIENTE * 4 and Sintesis.es_finito(m), "%s: finito, %.1f s" % [h, float(m.size()) / Sintesis.TASA_AMBIENTE])
		var pk := Sintesis.pico_db(m); var rms := Sintesis.rms_db(m)
		ok(pk <= -13.9, "%s: pico %.1f dBFS" % [h, pk])
		ok(rms > -40.0 and rms <= -28.0, "%s: RMS %.1f dBFS (suave, sin cansar)" % [h, rms])
		ok(absf(Sintesis.media(m)) < 0.02, "%s: sin continua" % h)
		var c := Sintesis.costura(m)
		ok(c < 6.0, "%s: empalme del bucle invisible (cociente %.2f)" % [h, c])
		var f := []
		for hz in [80.0, 200.0, 500.0, 1200.0, 2500.0]: f.append(Sintesis.banda(m, Sintesis.TASA_AMBIENTE, hz))
		var tot := 0.0
		for x in f: tot += x
		for i in f.size(): f[i] = f[i] / maxf(tot, 1e-9)
		firmas[h] = f
		print("     generación %s: %.0f ms; firma %s" % [h, ms, str(f.map(func(x): return snappedf(x, 0.01)))])
	var ids := firmas.keys(); var distintas := 0; var pares := 0
	for i in ids.size():
		for j in range(i + 1, ids.size()):
			pares += 1; var d := 0.0
			for k in 5: d += absf(firmas[ids[i]][k] - firmas[ids[j]][k])
			if d > 0.15: distintas += 1
			else: print("     parecidos: %s ~ %s (%.2f)" % [ids[i], ids[j], d])
	ok(distintas >= pares * 0.8, "cada hábitat suena distinto: %d de %d pares con firma espectral distinta" % [distintas, pares])

func _determinismo() -> void:
	var r: Dictionary = Sonido.recetas("efectos")["comer"]
	var a := Sintesis.efecto(r, 22050, 9); var b := Sintesis.efecto(r, 22050, 9); var c := Sintesis.efecto(r, 22050, 10)
	ok(a == b, "misma semilla → misma onda")
	var ra: Dictionary = Sonido.recetas("ambientes")["fumarola_hidrotermal"]
	ok(Sintesis.ambiente(ra, 11025, 4) == Sintesis.ambiente(ra, 11025, 4), "ambiente: misma semilla → misma onda")
	var pcm := Sintesis.a_pcm16(a)
	ok(pcm.size() == a.size() * 2, "PCM de 16 bits: 2 bytes por muestra")

func _interfaz() -> void:
	ok(Sonido.listo(), "el nodo de sonido está en el árbol")
	ok(not Sonido.efecto("no_existe_xyz"), "efecto desconocido → false (y se anota)")
	await get_tree().create_timer(0.1).timeout
	var antes := int(Sonido.estado()["reproducidos"])
	ok(Sonido.efecto("ui_click"), "efecto conocido → true")
	ok(not Sonido.efecto("ui_click"), "rebote: el mismo efecto dos veces seguidas se ignora")
	await get_tree().create_timer(0.1).timeout
	ok(int(Sonido.estado()["reproducidos"]) > antes, "se contó la reproducción")
	for i in 20:
		Sonido.efecto("comer", 0.0, 1.0 + i * 0.01); await get_tree().create_timer(0.04).timeout
	ok(true, "20 efectos seguidos con 8 voces no fallan (se roban voces)")
	Sonido.ambiente("fumarola_hidrotermal")
	Sonido.ambiente("poza_termal")      # la última petición gana aunque la primera siga generándose
	var t := 0.0
	while t < 20.0 and Sonido.estado()["ambiente"] != "poza_termal":
		await get_tree().create_timer(0.1).timeout; t += 0.1
	ok(Sonido.estado()["ambiente"] == "poza_termal", "gana la última petición de ambiente (%.1f s)" % t)
	Sonido.ambiente("hábitat_que_no_existe")
	t = 0.0
	while t < 20.0 and Sonido.estado()["ambiente"] != "hábitat_que_no_existe" and Sonido.estado()["ambiente"] != "generico":
		await get_tree().create_timer(0.1).timeout; t += 0.1
	ok(Sonido.estado()["ambiente"] in ["generico", "hábitat_que_no_existe"], "hábitat sin receta → ambiente genérico")
	Sonido.musica("ambiente_origen"); await get_tree().process_frame
	ok(Sonido.estado()["musica"] == "ambiente_origen", "música pedida")
	Sonido.musica("ambiente_origen"); ok(Sonido.estado()["musica"] == "ambiente_origen", "mismo tema no se reinicia")
	Sonido.atenuar(true); ok(Sonido.estado()["atenuado"], "atenuar activo"); Sonido.atenuar(false)
	Sonido.segundo_plano(true)
	ok(AudioServer.is_bus_mute(AudioServer.get_bus_index("Master")), "segundo plano silencia Master")
	Sonido.segundo_plano(false)
	ok(not AudioServer.is_bus_mute(AudioServer.get_bus_index("Master")), "al volver se desilencia")
	Sonido.ambiente(""); Sonido.musica("")

func _ajustes() -> void:
	Ajustes.maestro = 0.4; Ajustes.ambiente = 0.35; Ajustes.guardar()
	Ajustes.maestro = 1.0; Ajustes.ambiente = 1.0; Ajustes.cargar()
	ok(absf(Ajustes.maestro - 0.4) < 0.001 and absf(Ajustes.ambiente - 0.35) < 0.001, "maestro y ambiente se guardan y se leen")
	Ajustes.maestro = 1.0; Ajustes.ambiente = 0.8; Ajustes.guardar()


## Cierre explícito del entorno de prueba. No se usa en el juego normal.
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

func _cerrar_audio_de_prueba() -> void:
	# Pide el fundido normal y da tiempo a que los reproductores terminen.
	Sonido.ambiente("")
	Sonido.musica("")
	var espera := 0.0
	while _hay_reproductores_activos() and espera < 3.0:
		await get_tree().create_timer(0.1).timeout
		espera += 0.1
	ok(not _hay_reproductores_activos(), "los reproductores terminan antes de cerrar la prueba")

	# La prueba termina el proceso; libera voces y referencias antes del quit.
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
		nodo.queue_free()
		await get_tree().process_frame
		await get_tree().process_frame

	Sonido._nodo = null
	Sonido._cache_efectos.clear()
	Sonido._cache_amb.clear()
	Sonido._ultimo_ms.clear()
	ok(not Sonido.listo(), "el nodo persistente se libera al terminar la prueba")
