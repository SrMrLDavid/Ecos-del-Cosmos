extends SceneTree
## Física de la célula: arranque gradual, deslizamiento al soltar, detención lenta y comida registrada.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _init() -> void:
	for mejora in [[], ["flagelo"]]:
		var s := SimCelula.new("fumarola_hidrotermal", 99)
		s.mejoras = mejora.duplicate()
		for i in 120: s.paso(1.0 / 60.0, Vector3.ZERO)
		var v0 := s.vel.length()
		for i in 120: s.paso(1.0 / 60.0, Vector3(0, 0, -1))
		var vmax := s.vel.length()
		ok(vmax > v0 + 2.0, "%s: acelera al empujar (%.1f → %.1f)" % [mejora, v0, vmax])
		for i in 18: s.paso(1.0 / 60.0, Vector3.ZERO)   # 0.3 s después de soltar
		var v03 := s.vel.length()
		ok(v03 > vmax * 0.5, "%s: sigue deslizando 0.3 s después de soltar (%.0f%% de la velocidad)" % [mejora, 100.0 * v03 / vmax])
		for i in 60 * 6: s.paso(1.0 / 60.0, Vector3.ZERO)
		ok(s.vel.length() < vmax * 0.1 + 1.2, "%s: se detiene poco a poco (a los 6 s queda %.0f%%)" % [mejora, 100.0 * s.vel.length() / vmax])
	# comer registra un evento para la animación
	var c := SimCelula.new("fumarola_hidrotermal", 5)
	c.moleculas[0]["pos"] = MundoMicro.envolver(c.pos); c.moleculas[0]["u"] = 0.0
	c.paso(1.0 / 60.0, Vector3.ZERO)
	ok(c.comidas.size() >= 1, "al comer se registra la partícula tragada")
	print("Fallos: ", fallos)
	quit()
