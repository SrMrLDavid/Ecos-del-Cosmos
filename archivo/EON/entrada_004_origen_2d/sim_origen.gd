class_name SimOrigen
extends RefCounted
## Simulación de la fase de origen de la vida (sin dibujo: se puede probar en headless).
## Una protocélula (vesícula de lípidos) recoge moléculas orgánicas, evita el peligro del entorno,
## completa su química, se divide y siente los pulsos del Eco sin entenderlos.

const ANCHO := 2400.0
const ALTO := 1400.0
const NECESARIAS := 8          # de cada tipo de molécula
const PULSOS_META := 3
const VEL_PULSO := 260.0
const PERIODO_PULSO := 14.0

var tipo: String
var rng := RandomNumberGenerator.new()
var t := 0.0
var pos := Vector2(ANCHO * 0.5, ALTO * 0.45)
var vel := Vector2.ZERO
var radio := 20.0
var membrana := 100.0
var carga := [0, 0, 0]        # lípidos, aminoácidos, nucleótidos
var moleculas: Array = []     # {pos, tipo, vel}
var fase := "quimica"         # quimica | lista | dividida | completo
var divisiones := 0
var hijas: Array = []         # posiciones de células hijas tras dividirse
var pulsos_sentidos := 0
var estremecimiento := 0.0
var roturas := 0
var recogidas_total := 0
# pulso
var origen_pulso: Vector2
var tiempo_pulso := 6.0       # el primer pulso llega pronto
var radio_pulso := -1.0
var pulso_ya_sentido := false
var pulso_emitido := false
# peligro
var fuente: Vector2           # chimenea / poza / grieta
var rayos: Array = []         # {pos, t}
var prox_rayo := 4.0
var evento_recoger := false   # el dibujo lo consume (sonido)

func _init(tipo_entorno: String, semilla: int) -> void:
	tipo = tipo_entorno
	rng.seed = semilla
	match tipo:
		"fumarola_hidrotermal": fuente = Vector2(ANCHO * 0.5, ALTO - 60.0)
		"poza_termal": fuente = Vector2(ANCHO * 0.15, ALTO - 120.0)
		"oceano_bajo_hielo": fuente = Vector2(ANCHO * 0.5, ALTO - 40.0)
		_: fuente = Vector2(ANCHO * 0.5, ALTO * 0.5)
	origen_pulso = Vector2(rng.randf_range(0.1, 0.9) * ANCHO, -200.0) if rng.randf() < 0.5 else Vector2(-200.0, rng.randf_range(0.1, 0.9) * ALTO)
	for i in 70: moleculas.append(_nueva_molecula(i % 3))

func _nueva_molecula(k: int) -> Dictionary:
	var p := Vector2(rng.randf_range(80, ANCHO - 80), rng.randf_range(80, ALTO - 80))
	# Cerca de la fuente de energía hay más química (pero también más peligro).
	if tipo in ["fumarola_hidrotermal", "poza_termal", "oceano_bajo_hielo"] and rng.randf() < 0.55:
		var a := rng.randf() * TAU
		p = fuente + Vector2(cos(a), sin(a) * 0.7) * rng.randf_range(170.0, 520.0)
		p = Vector2(clampf(p.x, 60, ANCHO - 60), clampf(p.y, 60, ALTO - 60))
	return {"pos": p, "tipo": k, "vel": Vector2.from_angle(rng.randf() * TAU) * rng.randf_range(4.0, 14.0)}

## Peligro 0..1 en un punto (daño a la membrana). Depende del entorno.
func peligro_en(p: Vector2) -> float:
	match tipo:
		"fumarola_hidrotermal", "poza_termal":
			return clampf(1.0 - p.distance_to(fuente) / 190.0, 0.0, 1.0)
		"oceano_bajo_hielo":
			return clampf(1.0 - p.distance_to(fuente) / 120.0, 0.0, 1.0)
		"poza_de_marea":
			# Luz ultravioleta en la zona superior; su intensidad sube y baja con la marea.
			var uv := 0.5 + 0.5 * sin(t * 0.35)
			return clampf((260.0 - p.y) / 260.0, 0.0, 1.0) * (0.35 + 0.65 * uv)
		"gotas_atmosfericas":
			var m := 0.0
			for r in rayos:
				if r["t"] < 0.9 and r["t"] > 0.25: m = maxf(m, clampf(1.0 - p.distance_to(r["pos"]) / 150.0, 0.0, 1.0))
			return m
	return 0.0

func factor_velocidad() -> float:
	# Bajo el hielo el frío ralentiza todo salvo cerca de la grieta caliente.
	if tipo == "oceano_bajo_hielo":
		return 0.55 + 0.45 * clampf(1.0 - pos.distance_to(fuente) / 650.0, 0.0, 1.0)
	return 1.0

func completa() -> bool: return carga[0] >= NECESARIAS and carga[1] >= NECESARIAS and carga[2] >= NECESARIAS

func paso(dt: float, mov: Vector2) -> void:
	t += dt
	var m := mov.limit_length(1.0)
	var objetivo := m * 230.0 * factor_velocidad()
	vel = vel.lerp(objetivo, clampf(dt * 4.0, 0.0, 1.0))
	if tipo == "poza_de_marea": vel += Vector2(sin(t * 0.2) * 22.0, 0.0) * dt * 3.0   # la marea empuja
	pos += vel * dt
	pos = Vector2(clampf(pos.x, radio, ANCHO - radio), clampf(pos.y, radio, ALTO - radio))
	estremecimiento = maxf(0.0, estremecimiento - dt * 1.4)
	_moleculas(dt)
	_rayos(dt)
	var pel := peligro_en(pos)
	if pel > 0.0:
		membrana -= 30.0 * pel * dt
	else:
		membrana = minf(100.0, membrana + 6.0 * dt)
	if membrana <= 0.0: _romper()
	_pulso(dt)
	if fase == "quimica" and completa(): fase = "lista"
	if fase == "dividida" and pulsos_sentidos >= PULSOS_META: fase = "completo"

func _moleculas(dt: float) -> void:
	for i in moleculas.size():
		var mo: Dictionary = moleculas[i]
		mo["pos"] += mo["vel"] * dt
		mo["pos"] = Vector2(clampf(mo["pos"].x, 20, ANCHO - 20), clampf(mo["pos"].y, 20, ALTO - 20))
		if rng.randf() < dt * 0.4: mo["vel"] = Vector2.from_angle(rng.randf() * TAU) * rng.randf_range(4.0, 14.0)
		if mo["pos"].distance_to(pos) < radio + 9.0:
			var k: int = mo["tipo"]
			if carga[k] < NECESARIAS and fase in ["quimica", "dividida"]:
				carga[k] += 1; recogidas_total += 1; evento_recoger = true
				moleculas[i] = _nueva_molecula(k)

func _rayos(dt: float) -> void:
	if tipo != "gotas_atmosfericas": return
	prox_rayo -= dt
	if prox_rayo <= 0.0:
		prox_rayo = rng.randf_range(3.0, 7.0)
		rayos.append({"pos": Vector2(rng.randf_range(100, ANCHO - 100), rng.randf_range(100, ALTO - 100)), "t": 0.0})
	for r in rayos: r["t"] += dt
	rayos = rayos.filter(func(r): return r["t"] < 1.2)

func _romper() -> void:
	roturas += 1
	for k in 3: carga[k] = carga[k] / 2
	membrana = 100.0
	pos = Vector2(ANCHO * 0.5, ALTO * 0.4)
	if tipo == "poza_de_marea": pos.y = ALTO * 0.6
	vel = Vector2.ZERO
	if fase == "lista": fase = "quimica"

func _pulso(dt: float) -> void:
	tiempo_pulso -= dt
	if tiempo_pulso <= 0.0 and radio_pulso < 0.0:
		radio_pulso = 0.0; pulso_ya_sentido = false; pulso_emitido = true
		tiempo_pulso = PERIODO_PULSO
	if radio_pulso >= 0.0:
		radio_pulso += VEL_PULSO * dt
		var d := pos.distance_to(origen_pulso)
		if not pulso_ya_sentido and absf(radio_pulso - d) < 28.0:
			pulso_ya_sentido = true; pulsos_sentidos += 1; estremecimiento = 1.0
		if radio_pulso > 3600.0: radio_pulso = -1.0

func dividir() -> bool:
	if fase != "lista": return false
	divisiones += 1
	fase = "dividida"
	hijas = [pos + Vector2(46, 0), pos + Vector2(-46, 10)]
	for k in 3: carga[k] = 0
	return true
