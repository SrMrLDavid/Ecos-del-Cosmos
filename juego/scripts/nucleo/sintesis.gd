class_name Sintesis
extends RefCounted
## Sintetizador de sonido por recetas (lógica PURA: solo números; no toca nodos, ni disco, ni el servidor de audio).
## Una receta es un diccionario de datos (res://datos/sonidos.json) y se «renderiza» a un arreglo de muestras en [-1, 1].
## Así el sonido no depende de ningún nodo ni de _process, se puede generar en un hilo, probar en headless y portar a otro motor.
##
## Dos tipos de receta:
##  · efecto: sonido corto. {"duracion": s, "pico_db": dB, "capas": [ {onda, f, f_fin, vol, retraso, dur, a, tau, vib_hz, vib_prof, fc, fc_fin} ]}
##      onda: seno | triangulo | cuadrada | sierra | ruido.  f→f_fin: barrido exponencial.  a: subida (s).  tau: caída exponencial (s).
##      vib_*: vibrato (profundidad relativa).  fc/fc_fin: filtro pasa-bajos de un polo (Hz).  retraso: segundos antes de empezar.
##  · ambiente: bucle SIN COSTURA. {"duracion": s enteros, "pico_db": dB, "capas": [ {"tipo": drone|ruido|burbujas|latido, …} ]}
##      Las frecuencias de los tonos y de los LFO se redondean a múltiplos de 1/duracion para dar un número entero de ciclos;
##      el ruido se filtra de forma circular y los eventos (burbujas, latidos) se escriben «dando la vuelta» al final del bucle.

const TASA_EFECTOS := 22050
const TASA_AMBIENTE := 11025
const PICO_EFECTO_DB := -6.0
const PICO_AMBIENTE_DB := -9.0

static func db_a_lin(db: float) -> float: return pow(10.0, db / 20.0)

static func _onda(tipo: String, fase: float) -> float:
	match tipo:
		"triangulo": return 1.0 - 4.0 * absf(fase - 0.5)
		"cuadrada": return 0.6 if fase < 0.5 else -0.6
		"sierra": return 2.0 * fase - 1.0
		_: return sin(TAU * fase)

# ------------------------------------------------------------------ efectos
static func efecto(r: Dictionary, tasa: int = TASA_EFECTOS, semilla: int = 1) -> PackedFloat32Array:
	var dur := maxf(float(r.get("duracion", 0.3)), 0.02)
	var n := maxi(int(dur * tasa), 1)
	var out := PackedFloat32Array(); out.resize(n)
	var rng := RandomNumberGenerator.new(); rng.seed = semilla
	for c in r.get("capas", []): _capa_efecto(out, c, tasa, rng)
	_normalizar(out, float(r.get("pico_db", PICO_EFECTO_DB)), r.get("rms_db", null))
	_cerrar_bordes(out, int(0.004 * tasa))
	return out

static func _capa_efecto(out: PackedFloat32Array, c: Dictionary, tasa: int, rng: RandomNumberGenerator) -> void:
	var n := out.size()
	var tipo := str(c.get("onda", "seno"))
	var f0 := float(c.get("f", 440.0)); var f1 := float(c.get("f_fin", f0)); var vol := float(c.get("vol", 0.5))
	var ini := clampi(int(float(c.get("retraso", 0.0)) * tasa), 0, n)
	var ldur := float(c.get("dur", float(n) / tasa - float(c.get("retraso", 0.0))))
	var fin := mini(n, ini + int(ldur * tasa))
	var m := maxi(fin - ini, 1)
	var a := maxf(float(c.get("a", 0.004)), 0.0005); var tau := float(c.get("tau", 0.0))
	var vib_hz := float(c.get("vib_hz", 0.0)); var vib_prof := float(c.get("vib_prof", 0.0))
	var fc0 := float(c.get("fc", 0.0)); var fc1 := float(c.get("fc_fin", fc0))
	var cola := maxi(int(0.006 * tasa), 1)
	var fase := 0.0; var y := 0.0
	var barrido := f0 > 0.0 and f1 > 0.0 and f1 != f0
	for i in range(ini, fin):
		var k := i - ini
		var t := float(k) / tasa; var u := float(k) / m
		var f := f0 * pow(f1 / f0, u) if barrido else f0
		if vib_hz > 0.0: f *= 1.0 + vib_prof * sin(TAU * vib_hz * t)
		var env := minf(t / a, 1.0); env = env * env * (3.0 - 2.0 * env)
		if tau > 0.0: env *= exp(-t / tau)
		if m - k < cola: env *= float(m - k) / cola
		var s: float
		if tipo == "ruido": s = rng.randf() * 2.0 - 1.0
		else:
			fase = fmod(fase + f / tasa, 1.0); s = _onda(tipo, fase)
		if fc0 > 0.0:
			var fc := lerpf(fc0, fc1, u)
			y += (1.0 - exp(-TAU * fc / tasa)) * (s - y); s = y
		out[i] += s * env * vol

# ------------------------------------------------------------------ ambientes (bucles sin costura)
static func ambiente(r: Dictionary, tasa: int = TASA_AMBIENTE, semilla: int = 1) -> PackedFloat32Array:
	var dur := maxi(int(r.get("duracion", 8)), 2)
	var n := dur * tasa
	var out := PackedFloat32Array(); out.resize(n)
	var rng := RandomNumberGenerator.new(); rng.seed = semilla
	for c in r.get("capas", []):
		match str(c.get("tipo", "")):
			"drone": _drone(out, c, tasa, dur)
			"ruido": _ruido_circular(out, c, tasa, dur, rng)
			"burbujas": _burbujas(out, c, tasa, rng)
			"latido": _latido(out, c, tasa)
	_normalizar(out, float(r.get("pico_db", PICO_AMBIENTE_DB)), r.get("rms_db", null))
	return out

## Frecuencia ajustada a un número entero de ciclos en `dur` segundos (mínimo 1 ciclo).
static func _entera(f: float, dur: int) -> float: return maxf(roundf(f * dur), 1.0) / dur

static func _drone(out: PackedFloat32Array, c: Dictionary, tasa: int, dur: int) -> void:
	var n := out.size()
	var f := _entera(float(c.get("f", 60.0)), dur); var nh := maxi(int(c.get("armonicos", 3)), 1)
	var vol := float(c.get("vol", 0.5)); var caida := float(c.get("caida", 1.0))
	var det := float(c.get("det", 0.0))
	var f2 := _entera(f * (1.0 + det), dur) if det > 0.0 else 0.0
	var lfo := _entera(float(c.get("lfo_hz", 0.25)), dur); var prof := clampf(float(c.get("lfo_prof", 0.3)), 0.0, 1.0)
	var ph := float(c.get("lfo_fase", 0.0))
	for i in n:
		var t := float(i) / tasa
		var s := 0.0
		for h in range(1, nh + 1):
			var amp := 1.0 / pow(h, caida)
			s += amp * sin(TAU * f * h * t)
			if f2 > 0.0: s += amp * sin(TAU * f2 * h * t)
		if f2 > 0.0: s *= 0.5
		out[i] += vol * s * (1.0 - prof * 0.5 * (1.0 + sin(TAU * lfo * t + ph)))

static func _ruido_circular(out: PackedFloat32Array, c: Dictionary, tasa: int, dur: int, rng: RandomNumberGenerator) -> void:
	var n := out.size()
	var base := PackedFloat32Array(); base.resize(n)
	for i in n: base[i] = rng.randf() * 2.0 - 1.0
	var a1 := 1.0 - exp(-TAU * float(c.get("fc", 400.0)) / tasa)
	var fa := float(c.get("fc_alto", 0.0)); var a2 := 1.0 - exp(-TAU * fa / tasa) if fa > 0.0 else 0.0
	var y1 := 0.0; var y2 := 0.0
	var lfo := _entera(float(c.get("lfo_hz", 0.125)), dur); var prof := clampf(float(c.get("lfo_prof", 0.0)), 0.0, 1.0)
	var ph := float(c.get("lfo_fase", 0.0)); var vol := float(c.get("vol", 0.5))
	for pasada in 2:        # la 1.ª calienta el filtro con el final del bucle; la 2.ª es la que se guarda (empalme continuo)
		for i in n:
			y1 += a1 * (base[i] - y1); var s := y1
			if a2 > 0.0: y2 += a2 * (s - y2); s -= y2     # pasa-altos: quita lo grave
			if pasada == 1:
				var t := float(i) / tasa
				out[i] += vol * s * (1.0 - prof * 0.5 * (1.0 + sin(TAU * lfo * t + ph)))

static func _burbujas(out: PackedFloat32Array, c: Dictionary, tasa: int, rng: RandomNumberGenerator) -> void:
	var n := out.size(); var dur := float(n) / tasa
	var cuantas := int(roundf(float(c.get("densidad", 1.0)) * dur))
	var fmin := float(c.get("f_min", 300.0)); var fmax := float(c.get("f_max", 900.0))
	var dmin := float(c.get("dur_min", 0.03)); var dmax := float(c.get("dur_max", 0.12))
	var bar := float(c.get("barrido", 1.6)); var vol := float(c.get("vol", 0.4))
	for _j in cuantas:
		var t0 := rng.randi_range(0, n - 1); var f := rng.randf_range(fmin, fmax)
		var l := maxi(int(rng.randf_range(dmin, dmax) * tasa), 8); var amp := vol * rng.randf_range(0.5, 1.0)
		var fase := 0.0
		for k in l:
			var u := float(k) / l
			fase += f * (1.0 + (bar - 1.0) * u) / tasa
			var env := (1.0 - exp(-float(k) / (0.002 * tasa))) * exp(-float(k) / (l * 0.28))
			out[(t0 + k) % n] += amp * env * sin(TAU * fase)

static func _latido(out: PackedFloat32Array, c: Dictionary, tasa: int) -> void:
	var n := out.size()
	var veces := maxi(int(c.get("veces", 2)), 1); var f := float(c.get("f", 55.0)); var vol := float(c.get("vol", 0.6))
	var l := int(float(c.get("dur", 0.6)) * tasa)
	for j in veces:
		var t0 := int(float(j) * n / veces); var fase := 0.0
		for k in l:
			var t := float(k) / tasa
			fase += f * (1.0 - 0.4 * minf(t / 0.3, 1.0)) / tasa
			out[(t0 + k) % n] += vol * (1.0 - exp(-t / 0.01)) * exp(-t / 0.14) * sin(TAU * fase)

# ------------------------------------------------------------------ utilidades y medidas
## Sin `rms_db`: el pico queda en `techo_db`. Con `rms_db`: la sonoridad (RMS) queda en ese valor y el pico nunca pasa de `techo_db`.
## La sonoridad percibida depende del RMS, no del pico: igualar solo el pico deja unos sonidos mucho más fuertes que otros.
static func _normalizar(m: PackedFloat32Array, techo_db: float, rms_db: Variant = null) -> void:
	var p := pico(m)
	if p <= 1e-9: return
	var g := db_a_lin(techo_db) / p
	if rms_db != null: g = minf(g, db_a_lin(float(rms_db)) / maxf(rms_lin(m), 1e-9))
	for i in m.size(): m[i] *= g

static func rms_lin(m: PackedFloat32Array) -> float:
	var t := 0.0
	for v in m: t += v * v
	return sqrt(t / maxf(m.size(), 1))

static func _cerrar_bordes(m: PackedFloat32Array, k: int) -> void:
	var n := m.size(); k = mini(k, n >> 1)
	for i in k:
		var g := float(i) / k
		m[i] *= g; m[n - 1 - i] *= g

static func a_pcm16(m: PackedFloat32Array) -> PackedByteArray:
	var b := PackedByteArray(); b.resize(m.size() * 2)
	for i in m.size(): b.encode_s16(i * 2, int(clampf(m[i], -1.0, 1.0) * 32767.0))
	return b

static func pico(m: PackedFloat32Array) -> float:
	var p := 0.0
	for v in m: p = maxf(p, absf(v))
	return p

static func pico_db(m: PackedFloat32Array) -> float: return 20.0 * log(maxf(pico(m), 1e-9)) / log(10.0)

static func rms_db(m: PackedFloat32Array) -> float:
	if m.is_empty(): return -120.0
	var s := 0.0
	for v in m: s += v * v
	return 10.0 * log(maxf(s / m.size(), 1e-12)) / log(10.0)

static func media(m: PackedFloat32Array) -> float:
	if m.is_empty(): return 0.0
	var s := 0.0
	for v in m: s += v
	return s / m.size()

static func es_finito(m: PackedFloat32Array) -> bool:
	for v in m:
		if is_nan(v) or is_inf(v): return false
	return true

## Amplitud de la componente de frecuencia `f` (algoritmo de Goertzel). Sirve para comparar «firmas» de timbre.
static func banda(m: PackedFloat32Array, tasa: int, f: float) -> float:
	var w := TAU * f / tasa; var c := 2.0 * cos(w); var s1 := 0.0; var s2 := 0.0
	for v in m:
		var s := v + c * s1 - s2; s2 = s1; s1 = s
	return sqrt(maxf(s1 * s1 + s2 * s2 - c * s1 * s2, 0.0)) * 2.0 / maxf(m.size(), 1)

## Cociente entre el salto del empalme (último → primer muestra) y el salto típico del propio sonido. ≈1 = empalme invisible.
static func costura(m: PackedFloat32Array) -> float:
	var n := m.size()
	if n < 3: return 0.0
	var tot := 0.0
	for i in range(1, n): tot += absf(m[i] - m[i - 1])
	return absf(m[0] - m[n - 1]) / maxf(tot / (n - 1), 1e-9)
