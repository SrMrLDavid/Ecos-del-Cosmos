extends SceneTree
## Pruebas del mundo jugable: terreno determinista, el jugador se mantiene sobre el suelo, gravedad y salto.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _init() -> void:
	var t1 := Terreno.new(5, 90.0, 7.0, false); var t2 := Terreno.new(5, 90.0, 7.0, false)
	var d := Vector3(0.3, 0.9, 0.4)
	ok(t1.altura(d) == t2.altura(d), "terreno determinista")
	var mn := 1e9; var mx := -1e9
	var rng := RandomNumberGenerator.new(); rng.seed = 1
	for i in 2000:
		var h := t1.altura(Vector3(rng.randfn(), rng.randfn(), rng.randfn()))
		mn = minf(mn, h); mx = maxf(mx, h)
	ok(mn >= -8.0 and mx <= 8.0, "altura acotada por el relieve (%.1f..%.1f)" % [mn, mx])
	var j := Jugador.new(t1, 0.5, d)
	ok(absf(j.pos.length() - t1.radio_suelo(d)) < 0.01, "el jugador nace sobre el suelo")
	var peor := 0.0
	for i in 3000:
		j.girar(0.01); j.paso(1.0 / 60.0, Vector2(0.3, 1.0), 7.0)
		peor = maxf(peor, j.pos.length() - t1.radio_suelo(j.pos.normalized()))
		ok_silencioso(j.pos.length() >= t1.radio_suelo(j.pos.normalized()) - 0.001)
	ok(peor < 0.05, "caminar 50 s no hunde ni levanta al jugador (desviación %.3f)" % peor)
	var recorrido := j.pos.distance_to(Vector3(0.3, 0.9, 0.4).normalized() * 90.0)
	ok(recorrido > 5.0, "el jugador realmente se desplazó (%.0f u)" % recorrido)
	j.saltar()
	var alto := 0.0; var base := j.pos.length()
	var t_aire := 0.0
	for i in 600:
		j.paso(1.0 / 60.0, Vector2.ZERO, 7.0)
		alto = maxf(alto, j.pos.length() - t1.radio_suelo(j.pos.normalized()))
		if not j.en_suelo: t_aire += 1.0 / 60.0
	ok(alto > 1.0 and j.en_suelo, "el salto sube (%.1f u, %.1f s en el aire) y vuelve al suelo" % [alto, t_aire])
	var jl := Jugador.new(t1, 0.5, d); var jp := Jugador.new(t1, 2.0, d)
	jl.saltar(); jp.saltar()
	var al := 0.0; var ap := 0.0
	for i in 600:
		jl.paso(1.0 / 60.0, Vector2.ZERO, 7.0); jp.paso(1.0 / 60.0, Vector2.ZERO, 7.0)
		al = maxf(al, jl.pos.length() - t1.radio_suelo(jl.pos.normalized())); ap = maxf(ap, jp.pos.length() - t1.radio_suelo(jp.pos.normalized()))
	ok(al > ap * 1.5, "con menos gravedad se salta más alto (%.1f vs %.1f)" % [al, ap])
	var tm := Terreno.new(5, 90.0, 7.0, true)
	ok(tm.radio_suelo(Vector3.UP) >= 90.0 + tm.nivel_mar - 0.001, "con mar el suelo nunca baja del nivel del agua")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
var _sil_fallos := 0
func ok_silencioso(c: bool) -> void:
	if not c: _sil_fallos += 1; fallos += 1
