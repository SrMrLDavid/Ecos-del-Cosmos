extends SceneTree
## Pruebas de partidas y de la simulación 3D del origen de la vida.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _bot(s: SimCelula) -> Vector3:
	# huye de la fuente de calor si se acerca; si no, va a la molécula útil más cercana
	if s.mundo.tiene_fuente() and s.mundo.distancia_fuente(s.macro) < float(s.mundo.h["r_peligro"]) * 2.6:
		return (s.macro - s.mundo.fuente()).normalized()
	if s.tipo == "poza_de_marea" and s.macro.y > 9.0: return Vector3.DOWN
	var mejor := Vector3.ZERO; var dm := 1e9
	for i in s.moleculas.size():
		if not s.activa(i): continue
		var mo: Dictionary = s.moleculas[i]
		if s.fase == "quimica" and s.carga[mo["tipo"]] >= SimCelula.NECESARIAS: continue
		var d: float = MundoMicro.delta(mo["pos"], s.pos).length()
		if d < dm: dm = d; mejor = MundoMicro.delta(mo["pos"], s.pos)
	return mejor.normalized()
func _init() -> void:
	var a := Partida.mundo(1234); var b := Partida.mundo(1234)
	ok(a["planeta"]["nombre"] == b["planeta"]["nombre"] and a["formacion"]["lunas"] == b["formacion"]["lunas"], "misma semilla de partida = mismo mundo")
	var nombres := {}; var tipos := {}; var validos := true
	for s in range(1, 60):
		var m := Partida.mundo(s * 7919)
		if m["mundo"].is_empty(): validos = false; continue
		nombres[m["planeta"]["nombre"]] = true; tipos[m["entorno"]["tipo"]] = true
		if not (m["planeta"]["familia"] in ["rocoso", "oceanico"] and m["planeta"]["atmosfera"] == "nitrogeno_oxigeno"): validos = false
	ok(validos, "todas las partidas dan un mundo inicial válido")
	ok(nombres.size() >= 12, "partidas distintas dan mundos distintos (%d mundos en 59 partidas)" % nombres.size())
	ok(tipos.size() >= 2, "hay variedad de entornos de origen: %s" % [tipos.keys()])
	# guardado versionado
	Partida.semilla = 424242; Partida.etapa = "protocelula"; Partida.pulsos = 2; Partida.mejoras = ["flagelo"]; Partida.macro = Vector3(1, 2, 3); Partida.guardar()
	Partida.semilla = 0; Partida.etapa = "x"; Partida.mejoras = []; Partida.macro = Vector3.ZERO
	ok(Partida.cargar() and Partida.semilla == 424242 and Partida.etapa == "protocelula" and Partida.pulsos == 2 and Partida.mejoras == ["flagelo"] and Partida.macro == Vector3(1, 2, 3), "guardar y cargar partida v2 (etapa, mejoras, posición macro)")
	var v1 := Partida.migrar({"semilla": 5, "etapa": "origen_completo", "pulsos": 3})
	ok(v1["version"] == 2 and v1["etapa"] == "protocelula" and v1["completadas"] == ["protocelula"], "migra partidas antiguas (v1 → v2)")
	var da := DirAccess.open("user://"); da.remove("partida.json"); da.remove("partida.bak")
	# escalas
	ok(Escala.texto_longitud(2.0e-6) == "2 µm" and Escala.texto_longitud(3.5e-3) == "3,5 mm", "Escala: textos de longitud")
	var h_cruce := Escala.segundos_de_viaje(1.0, 30.0e-6) / 3600.0
	ok(h_cruce > 8.0 and h_cruce < 10.0, "una célula a 30 µm/s tardaría %.1f h en cruzar 1 m" % h_cruce)
	for tipo in ["fumarola_hidrotermal", "poza_de_marea", "poza_termal", "oceano_bajo_hielo", "gotas_atmosfericas"]:
		var sim := SimCelula.new(tipo, 99); var fuera := false; var mm0 := sim.macro; var rec := 0.0
		for i in 60 * 120:
			sim.paso(1.0 / 60.0, _bot(sim) if i % 2 == 0 else Vector3(sin(sim.t * 0.3), cos(sim.t * 0.17), cos(sim.t * 0.3)))
			if sim.membrana < 0.0 or not is_finite(sim.pos.x) or not is_finite(sim.macro.x): fuera = true
			rec = maxf(rec, sim.macro.distance_to(mm0))
		ok(not fuera, "%s: 120 s sin paredes ni valores inválidos (pulsos %d, moléculas %d, roturas %d, recorrió %.1f mm del mapa)" % [tipo, sim.pulsos_sentidos, sim.recogidas_total, sim.roturas, rec])
	# el parche es periódico: dar la vuelta devuelve a la misma imagen
	var p := Vector3(10, 20, 30)
	ok(MundoMicro.delta(p + Vector3(MundoMicro.PARCHE * 3, 0, 0), p).length() < 0.001, "parche periódico: una vuelta completa vuelve al mismo punto")
	ok(MundoMicro.delta(Vector3(1, 0, 0), Vector3(MundoMicro.PARCHE - 1, 0, 0)).x > 1.9 and MundoMicro.delta(Vector3(1, 0, 0), Vector3(MundoMicro.PARCHE - 1, 0, 0)).x < 2.1, "las moléculas del borde se ven al otro lado (imagen más cercana)")
	# escala del mapa: nadar solo NO te lleva a la fuente en tiempo razonable; la corriente sí te acerca
	var q := SimCelula.new("fumarola_hidrotermal", 1)
	var d0 := q.mundo.distancia_fuente(q.mundo.inicio())
	var hacia := 0.0
	for k in 40:
		var pt := q.mundo.fuente() + Vector3(cos(k * 0.7), 0.3, sin(k * 0.7)).normalized() * 6.0
		hacia += q.mundo.flujo(pt, k * 5.0).dot((q.mundo.fuente() - pt).normalized())
	ok(hacia > 0.0, "la corriente media arrastra hacia la chimenea (entrada del agua a la pluma)")
	var nad := SimCelula.new("fumarola_hidrotermal", 1); nad.mejoras.append("flagelo")
	for i in 60 * 60: nad.paso(1.0 / 60.0, (nad.macro - nad.mundo.fuente()).normalized())
	ok(nad.roturas == 0 and nad.mundo.distancia_fuente(nad.macro) > d0, "con flagelo se puede nadar contra la corriente y alejarse (%.1f mm)" % nad.mundo.distancia_fuente(nad.macro))
	var f := SimCelula.new("fumarola_hidrotermal", 1)
	f.macro = f.mundo.fuente()
	ok(f.peligro() > 0.99 and f.mundo.peligro(f.mundo.fuente() + Vector3(0, 6, 0), 0.0) == 0.0, "fumarola: peligro máximo en la chimenea y nulo a 6 mm")
	var ri := f.mundo.riqueza(f.mundo.fuente() + Vector3(0, 1, 0)); var rl := f.mundo.riqueza(f.mundo.fuente() + Vector3(20, 0, 0))
	ok(ri > rl * 2.0, "más nutrientes cerca de la fuente (%.2f vs %.2f)" % [ri, rl])
	var dn := SimCelula.new("fumarola_hidrotermal", 1); dn.macro = dn.mundo.fuente() + Vector3(0, 1.0, 0)
	for i in 60 * 12: dn.paso(1.0 / 60.0, Vector3.ZERO)
	ok(dn.roturas >= 1, "quedarse sobre la chimenea rompe la membrana")
	var s := SimCelula.new("poza_termal", 7)
	var guard := 0
	while s.fase == "quimica" and guard < 60 * 900:
		s.paso(1.0 / 60.0, _bot(s)); guard += 1
	ok(s.fase == "lista", "se completa la química nadando hacia las moléculas (%.0f s, %d roturas)" % [s.t, s.roturas])
	ok(not SimCelula.new("poza_termal", 1).dividir(), "no se puede dividir antes de tener la química")
	ok(not s.puede_evolucionar("flagelo"), "no se puede evolucionar antes de dividirse")
	ok(s.dividir() and s.fase == "dividida" and s.hijas.size() == 2, "la célula se divide")
	guard = 0
	while s.fase != "completo" and guard < 60 * 500:
		s.paso(1.0 / 60.0, _bot(s)); guard += 1
	ok(s.fase == "completo" and s.pulsos_sentidos >= SimCelula.PULSOS_META, "se completa la etapa tras %d pulsos (%.0f s)" % [s.pulsos_sentidos, s.t])
	var adn0 := s.adn
	ok(adn0 > 8 and s.evolucionar("flagelo") and s.adn == adn0 - 8 and s.tiene("flagelo"), "evolucionar gasta ADN (%d → %d)" % [adn0, s.adn])
	ok(not s.evolucionar("flagelo"), "una parte no se compra dos veces")
	var v0 := SimCelula.new("poza_termal", 3); var v1b := SimCelula.new("poza_termal", 3); v1b.mejoras.append("flagelo")
	for i in 120: v0.paso(1.0 / 60.0, Vector3(1, 0, 0)); v1b.paso(1.0 / 60.0, Vector3(1, 0, 0))
	ok(v1b.pos.x - 80.0 > (v0.pos.x - 80.0) * 1.2, "el flagelo hace nadar más rápido")
	var dm := SimCelula.new("fumarola_hidrotermal", 1); var dm2 := SimCelula.new("fumarola_hidrotermal", 1); dm2.mejoras.append("mecanorreceptor")
	ok(dm2.ancho_deteccion() > dm.ancho_deteccion() * 2.0, "el mecanorreceptor amplía la detección del pulso")
	var uv := SimCelula.new("poza_de_marea", 1); var uv2 := SimCelula.new("poza_de_marea", 1); uv2.mejoras.append("fotorreceptor")
	uv.macro = Vector3(0, 19, 0); uv2.macro = Vector3(0, 19, 0)
	ok(uv2.peligro() < uv.peligro() and uv.peligro() > 0.0, "el fotorreceptor reduce el daño de la luz ultravioleta en la superficie")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
