extends SceneTree
## Pruebas de la simulación de origen de la vida y de las partidas.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _init() -> void:
	# --- partidas: universo fijo, mundo distinto por semilla
	var a := Partida.mundo(1234); var b := Partida.mundo(1234)
	ok(a["planeta"]["nombre"] == b["planeta"]["nombre"] and a["formacion"]["lunas"] == b["formacion"]["lunas"], "misma semilla de partida = mismo mundo")
	var nombres := {}; var tipos := {}; var validos := true
	for s in range(1, 60):
		var m := Partida.mundo(s * 7919)
		if m["mundo"].is_empty(): validos = false; continue
		nombres[m["planeta"]["nombre"]] = true; tipos[m["entorno"]["tipo"]] = true
		var p: Dictionary = m["planeta"]
		if not (p["familia"] in ["rocoso", "oceanico"] and p["atmosfera"] == "nitrogeno_oxigeno"): validos = false
	ok(validos, "todas las partidas dan un mundo inicial válido")
	ok(nombres.size() >= 12, "partidas distintas dan mundos distintos (%d mundos en 59 partidas)" % nombres.size())
	ok(tipos.size() >= 2, "hay variedad de entornos de origen: %s" % [tipos.keys()])
	ok(Partida.mundo(5)["universo"].galaxia(0)["tipo"] == Partida.mundo(99)["universo"].galaxia(0)["tipo"], "el universo (galaxia 0) es el mismo en todas las partidas")
	# --- guardado
	Partida.semilla = 424242; Partida.etapa = "origen"; Partida.pulsos = 2; Partida.guardar()
	Partida.semilla = 0; Partida.etapa = "x"
	ok(Partida.cargar() and Partida.semilla == 424242 and Partida.etapa == "origen" and Partida.pulsos == 2, "guardar y cargar partida")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(Partida.RUTA))
	# --- simulación en cada entorno
	for tipo in ["fumarola_hidrotermal", "poza_de_marea", "poza_termal", "oceano_bajo_hielo", "gotas_atmosfericas"]:
		var sim := SimOrigen.new(tipo, 99)
		var max_m := 0.0; var romp := false
		for i in 60 * 120:
			sim.paso(1.0 / 60.0, Vector2.from_angle(sim.t * 0.3))
			max_m = maxf(max_m, sim.peligro_en(sim.pos))
			if sim.membrana < 0.0 or sim.pos.x < 0 or sim.pos.y < 0 or sim.pos.x > SimOrigen.ANCHO or sim.pos.y > SimOrigen.ALTO: romp = true
		ok(not romp, "%s: 120 s sin salir del mundo ni membrana negativa" % tipo)
		ok(sim.pulsos_sentidos >= 0 and sim.recogidas_total >= 0, "%s: contadores coherentes (pulsos %d, moléculas %d, roturas %d)" % [tipo, sim.pulsos_sentidos, sim.recogidas_total, sim.roturas])
	# peligro
	var f := SimOrigen.new("fumarola_hidrotermal", 1)
	ok(f.peligro_en(f.fuente) > 0.99 and f.peligro_en(f.fuente + Vector2(400, 0)) == 0.0, "fumarola: peligro máximo en la chimenea y nulo lejos")
	var daño := SimOrigen.new("fumarola_hidrotermal", 1); daño.pos = daño.fuente
	for i in 60 * 5: daño.paso(1.0 / 60.0, Vector2.ZERO)
	ok(daño.roturas >= 1, "quedarse en la chimenea rompe la membrana")
	# flujo completo guiado: recoger todo, dividir, sentir 3 pulsos
	var s := SimOrigen.new("poza_termal", 7)
	s.pos = Vector2(1200, 700)
	var guard := 0
	while s.fase == "quimica" and guard < 60 * 600:
		var mejor: Dictionary = {}; var dm := 1e9
		for mo in s.moleculas:
			if s.carga[mo["tipo"]] >= SimOrigen.NECESARIAS: continue
			var d: float = (mo["pos"] - s.pos).length() + 600.0 * s.peligro_en(mo["pos"])
			if d < dm: dm = d; mejor = mo
		s.paso(1.0 / 60.0, (mejor["pos"] - s.pos).normalized())
		guard += 1
	ok(s.fase == "lista", "se completa la química recogiendo moléculas (%.0f s, %d roturas)" % [s.t, s.roturas])
	ok(not SimOrigen.new("poza_termal", 1).dividir(), "no se puede dividir antes de tener la química completa")
	ok(s.dividir() and s.fase == "dividida" and s.hijas.size() == 2 and s.carga == [0, 0, 0], "la célula se divide en dos")
	guard = 0
	while s.fase != "completo" and guard < 60 * 400:
		s.paso(1.0 / 60.0, Vector2.ZERO)
		guard += 1
	ok(s.fase == "completo" and s.pulsos_sentidos >= SimOrigen.PULSOS_META, "la etapa se completa tras sentir %d pulsos (%.0f s)" % [s.pulsos_sentidos, s.t])
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
