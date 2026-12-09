extends SceneTree
## Pruebas de partidas y de la simulación 3D del origen de la vida.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _bot(s: SimOrigen) -> Vector3:
	var mejor := Vector3.ZERO; var dm := 1e9
	for mo in s.moleculas:
		if s.fase == "quimica" and s.carga[mo["tipo"]] >= SimOrigen.NECESARIAS: continue
		var d: float = ((mo["pos"] as Vector3) - s.pos).length() + 40.0 * s.peligro_en(mo["pos"])
		if d < dm: dm = d; mejor = mo["pos"]
	return (mejor - s.pos).normalized()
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
	Partida.semilla = 424242; Partida.etapa = "origen"; Partida.pulsos = 2; Partida.guardar()
	Partida.semilla = 0; Partida.etapa = "x"
	ok(Partida.cargar() and Partida.semilla == 424242 and Partida.etapa == "origen" and Partida.pulsos == 2, "guardar y cargar partida")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(Partida.RUTA))
	for tipo in ["fumarola_hidrotermal", "poza_de_marea", "poza_termal", "oceano_bajo_hielo", "gotas_atmosfericas"]:
		var sim := SimOrigen.new(tipo, 99); var fuera := false
		for i in 60 * 120:
			sim.paso(1.0 / 60.0, Vector3(sin(sim.t * 0.3), cos(sim.t * 0.17), cos(sim.t * 0.3)))
			if sim.membrana < 0.0 or sim.pos.x < 0 or sim.pos.y < 0 or sim.pos.z < 0 or sim.pos.x > SimOrigen.ANCHO or sim.pos.y > SimOrigen.ALTO or sim.pos.z > SimOrigen.PROF: fuera = true
		ok(not fuera, "%s: 120 s nadando en 3D sin salir del volumen (pulsos %d, moléculas %d, roturas %d)" % [tipo, sim.pulsos_sentidos, sim.recogidas_total, sim.roturas])
	var f := SimOrigen.new("fumarola_hidrotermal", 1)
	ok(f.peligro_en(f.fuente) > 0.99 and f.peligro_en(f.fuente + Vector3(0, 30, 0)) == 0.0, "fumarola: peligro máximo en la chimenea y nulo a 30 u")
	var dn := SimOrigen.new("fumarola_hidrotermal", 1); dn.pos = dn.fuente + Vector3(0, 6, 0)
	for i in 60 * 12: dn.paso(1.0 / 60.0, Vector3.ZERO)
	ok(dn.roturas >= 1, "quedarse sobre la chimenea rompe la membrana")
	var s := SimOrigen.new("poza_termal", 7)
	var guard := 0
	while s.fase == "quimica" and guard < 60 * 600:
		s.paso(1.0 / 60.0, _bot(s)); guard += 1
	ok(s.fase == "lista", "se completa la química nadando hacia las moléculas (%.0f s, %d roturas)" % [s.t, s.roturas])
	ok(not SimOrigen.new("poza_termal", 1).dividir(), "no se puede dividir antes de tener la química")
	ok(not s.puede_evolucionar("flagelo"), "no se puede evolucionar antes de dividirse")
	ok(s.dividir() and s.fase == "dividida" and s.hijas.size() == 2, "la célula se divide")
	guard = 0
	while s.fase != "completo" and guard < 60 * 400:
		s.paso(1.0 / 60.0, _bot(s)); guard += 1
	ok(s.fase == "completo" and s.pulsos_sentidos >= SimOrigen.PULSOS_META, "se completa la etapa tras %d pulsos (%.0f s)" % [s.pulsos_sentidos, s.t])
	var adn0 := s.adn
	ok(adn0 > 8 and s.evolucionar("flagelo") and s.adn == adn0 - 8 and s.tiene("flagelo"), "evolucionar gasta ADN (%d → %d)" % [adn0, s.adn])
	ok(not s.evolucionar("flagelo"), "una parte no se compra dos veces")
	var v0 := SimOrigen.new("poza_termal", 3); var v1 := SimOrigen.new("poza_termal", 3); v1.mejoras.append("flagelo")
	for i in 120: v0.paso(1.0 / 60.0, Vector3(1, 0, 0)); v1.paso(1.0 / 60.0, Vector3(1, 0, 0))
	ok(v1.pos.x - v1.inicio.x > (v0.pos.x - v0.inicio.x) * 1.2, "el flagelo hace nadar más rápido")
	var dm := SimOrigen.new("fumarola_hidrotermal", 1); var dm2 := SimOrigen.new("fumarola_hidrotermal", 1); dm2.mejoras.append("mecanorreceptor")
	ok(dm2.ancho_deteccion() > dm.ancho_deteccion() * 2.0, "el mecanorreceptor amplía la detección del pulso")
	var uv := SimOrigen.new("poza_de_marea", 1); var uv2 := SimOrigen.new("poza_de_marea", 1); uv2.mejoras.append("fotorreceptor")
	var pt := Vector3(100, SimOrigen.ALTO - 3.0, 100)
	ok(uv2.peligro_en(pt) < uv.peligro_en(pt) and uv.peligro_en(pt) > 0.0, "el fotorreceptor reduce el daño de la luz ultravioleta")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
