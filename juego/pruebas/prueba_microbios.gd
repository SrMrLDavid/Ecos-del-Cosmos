extends SceneTree
## Microbio sensorial (ORIGIN001-E010p). Ejecutar: --headless --path juego --script res://pruebas/prueba_microbios.gd
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _init() -> void:
	var P: Dictionary = Datos.catalogo("microbios")
	ok(not P.is_empty(), "el catálogo datos/microbios.json existe")
	# cantidad 3..8 en muchas semillas
	var minimo := 99; var maximo := 0
	for sem in range(1, 200):
		var m := Microbios.new(P, sem); minimo = mini(minimo, m.cantidad()); maximo = maxi(maximo, m.cantidad())
	ok(minimo >= 3 and maximo <= 8, "3..8 individuos por parche (visto %d..%d)" % [minimo, maximo])
	ok(minimo < maximo, "la cantidad varía según la semilla")
	# determinismo
	var a := Microbios.new(P, 4242); var b := Microbios.new(P, 4242); var c := Microbios.new(P, 4243)
	var cen := Vector3.ONE * 80.0
	for i in 400:
		a.paso(0.05, cen, Vector3(150, 80, 80), -1.0, 30.0, 0); b.paso(0.05, cen, Vector3(150, 80, 80), -1.0, 30.0, 0); c.paso(0.05, cen, Vector3(150, 80, 80), -1.0, 30.0, 0)
	var igual := a.cantidad() == b.cantidad()
	for i in a.cantidad(): igual = igual and a.lista[i]["pos"].is_equal_approx(b.lista[i]["pos"])
	ok(igual, "misma semilla y mismos pasos = mismas posiciones")
	ok(not (c.cantidad() == a.cantidad() and c.lista[0]["pos"].is_equal_approx(a.lista[0]["pos"])), "otra semilla = otro parche de microbios")
	# sin pulso no reaccionan
	ok(a.reacciones == 0, "sin pulso no hay sobresaltos")
	# nunca salen del parche
	var dentro := true
	for i in 600:
		a.paso(0.05, cen, Vector3(150, 80, 80), -1.0, 30.0, 0)
		for m in a.lista:
			var q: Vector3 = m["pos"]
			if q.x < 0 or q.y < 0 or q.z < 0 or q.x > MundoMicro.PARCHE or q.y > MundoMicro.PARCHE or q.z > MundoMicro.PARCHE: dentro = false
	ok(dentro, "los microbios permanecen en el parche periódico")
	# el frente alcanza a uno y solo a los que toca; reacciona una vez por pulso
	var m2 := Microbios.new(P, 77)
	var origen := Vector3(-40, 80, 80)
	var r := 0.0; var reaccion_t := -1.0; var estados_vistos := {}
	for i in 600:
		r += 30.0 * 0.05
		m2.paso(0.05, cen, origen, r, 30.0, 1)
		for m in m2.lista: estados_vistos[m["estado"]] = true
		if m2.reacciones > 0 and reaccion_t < 0.0: reaccion_t = i * 0.05
	ok(m2.reacciones > 0, "el frente del pulso hace reaccionar a algún microbio (%d)" % m2.reacciones)
	ok(m2.reacciones <= m2.cantidad(), "cada microbio reacciona una sola vez por pulso (%d de %d)" % [m2.reacciones, m2.cantidad()])
	ok(estados_vistos.has(Microbios.SOBRESALTO) and estados_vistos.has(Microbios.ALEJAMIENTO), "pasa por sobresalto y alejamiento")
	# alejamiento: aumenta la distancia al origen de forma neta [X]
	var m3 := Microbios.new(P, 9); var o := Vector3(0, 0, 0)
	var ant: Array = []; for mm in m3.lista: ant.append((cen + MundoMicro.delta(mm["pos"], cen)).distance_to(o))
	for mm in m3.lista: mm["estado"] = Microbios.SOBRESALTO; mm["t"] = 0.0; mm["dir"] = (cen + MundoMicro.delta(mm["pos"], cen) - o).normalized()
	for i in 60: m3.paso(0.05, cen, o, -1.0, 30.0, 5)
	var mas_lejos := 0
	for i in m3.cantidad(): if (cen + MundoMicro.delta(m3.lista[i]["pos"], cen)).distance_to(o) > ant[i]: mas_lejos += 1
	ok(mas_lejos == m3.cantidad(), "tras el susto se alejan del origen del pulso")
	# de extremo a extremo: el que reacciona al frente se aleja del origen (dirección fijada por paso(), no a mano) [X]
	var m4 := Microbios.new(P, 31); var o4 := Vector3(-60, 80, 80); var r4 := 0.0
	var d_ini := {}; var lejos_ok := 0; var cuantos := 0
	for i in 400:
		r4 += 1.5
		m4.paso(0.05, cen, o4, r4, 30.0, 1)
		for k in m4.cantidad():
			var mm: Dictionary = m4.lista[k]
			if mm["estado"] == Microbios.SOBRESALTO and not d_ini.has(k): d_ini[k] = (cen + MundoMicro.delta(mm["pos"], cen)).distance_to(o4)
	# tras el alejamiento (r4 ya pasó); medir la distancia al final del alejamiento frente a la del sobresalto
	ok(d_ini.size() > 0, "hubo reacciones en la prueba de extremo a extremo")
	var m5 := Microbios.new(P, 31); var r5 := 0.0; var ini5 := {}; var fin5 := {}
	for i in 400:
		r5 += 1.5
		m5.paso(0.05, cen, o4, r5, 30.0, 1)
		for k in m5.cantidad():
			var mm: Dictionary = m5.lista[k]
			var dist := (cen + MundoMicro.delta(mm["pos"], cen)).distance_to(o4)
			if mm["estado"] == Microbios.SOBRESALTO and not ini5.has(k): ini5[k] = dist
			if mm["estado"] == Microbios.ALEJAMIENTO and mm["t"] > 1.5: fin5[k] = dist
	var n_ok := 0; var n_tot := 0
	for k in fin5: if ini5.has(k): n_tot += 1; if fin5[k] > ini5[k]: n_ok += 1
	ok(n_tot > 0 and n_ok == n_tot, "al reaccionar al frente real, el alejamiento aumenta la distancia al origen (%d/%d)" % [n_ok, n_tot])
	# vuelven a la deriva
	var vuelve := true
	for mm in m3.lista: if mm["estado"] != Microbios.DERIVA: vuelve = false
	ok(vuelve, "tras ~2,4 s vuelven a la deriva")
	# integrado en SimCelula y coste de actualización
	var s := SimCelula.new("poza_de_marea", 1234)
	ok(s.microbios != null and s.microbios.cantidad() >= 3, "SimCelula crea los microbios con la semilla de la partida")
	var t0 := Time.get_ticks_usec()
	for i in 2000: s.microbios.paso(0.016, s.pos, s.origen_pulso, s.radio_pulso, 30.0, 0)
	var us := float(Time.get_ticks_usec() - t0) / 2000.0
	print("INFO coste por paso de los microbios en esta máquina (software, sin medir en Moto g54): %.1f µs" % us)
	ok(us < 500.0, "el paso de microbios es ligero en el PC de pruebas (< 500 µs)")
	# no hay estado de microbios en el guardado
	var guardado := FileAccess.get_file_as_string("res://scripts/nucleo/partida.gd")
	ok(not guardado.contains("microbio"), "el guardado no incluye estado de microbios")
	print("RESULTADO fallos=%d" % fallos); quit(1 if fallos > 0 else 0)
