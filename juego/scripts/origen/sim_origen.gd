class_name SimOrigen
extends RefCounted
## Simulación 3D de la fase de origen de la vida (sin dibujo: se prueba en headless).
## La protocélula nada en un volumen, reúne moléculas orgánicas, evita el peligro del entorno, se divide,
## siente los pulsos del Eco sin entenderlos y gasta ADN para evolucionar partes nuevas.

const ANCHO := 240.0
const ALTO := 140.0
const PROF := 240.0
const NECESARIAS := 8
const PULSOS_META := 3
const VEL_PULSO := 30.0
const PERIODO_PULSO := 14.0
const N_MOLECULAS := 90

var tipo: String
var rng := RandomNumberGenerator.new()
var t := 0.0
var inicio: Vector3
var pos: Vector3
var vel := Vector3.ZERO
var radio := 1.2
var membrana := 100.0
var carga := [0, 0, 0]
var moleculas: Array = []     # {pos, tipo, vel}
var fase := "quimica"         # quimica | lista | dividida | completo
var divisiones := 0
var hijas: Array = []
var pulsos_sentidos := 0
var estremecimiento := 0.0
var roturas := 0
var recogidas_total := 0
var adn := 0
var mejoras: Array = []       # nombres de partes evolucionadas
var origen_pulso: Vector3
var tiempo_pulso := 6.0
var radio_pulso := -1.0
var pulso_ya_sentido := false
var pulso_emitido := false
var fuente: Vector3
var rayos: Array = []
var prox_rayo := 4.0
var evento_recoger := false
var comidas: Array = []     # {pos, tipo}: lo que se acaba de tragar (para la animación)

func _init(tipo_entorno: String, semilla: int) -> void:
	tipo = tipo_entorno
	rng.seed = semilla
	match tipo:
		"fumarola_hidrotermal": fuente = Vector3(ANCHO * 0.5, 4.0, PROF * 0.5 - 20.0)
		"poza_termal": fuente = Vector3(ANCHO * 0.15, 4.0, PROF * 0.5)
		"oceano_bajo_hielo": fuente = Vector3(ANCHO * 0.5, 4.0, PROF * 0.5 - 20.0)
		_: fuente = Vector3(ANCHO * 0.5, ALTO * 0.5, PROF * 0.5)
	inicio = Vector3(ANCHO * 0.5, ALTO * 0.5, PROF * 0.5 + 40.0)
	pos = inicio
	if rng.randf() < 0.5: origen_pulso = Vector3(-40.0, rng.randf_range(0.2, 0.8) * ALTO, rng.randf_range(0.2, 0.9) * PROF)
	else: origen_pulso = Vector3(rng.randf_range(0.2, 0.9) * ANCHO, rng.randf_range(0.2, 0.8) * ALTO, -40.0)
	for i in N_MOLECULAS: moleculas.append(_nueva_molecula(i % 3))

func _nueva_molecula(k: int) -> Dictionary:
	var p := Vector3(rng.randf_range(8, ANCHO - 8), rng.randf_range(6, ALTO - 6), rng.randf_range(8, PROF - 8))
	if tipo in ["fumarola_hidrotermal", "poza_termal", "oceano_bajo_hielo"] and rng.randf() < 0.55:
		var d := Vector3(rng.randfn(), absf(rng.randfn()) * 0.8, rng.randfn()).normalized()
		p = fuente + d * rng.randf_range(17.0, 52.0)
		p = Vector3(clampf(p.x, 8, ANCHO - 8), clampf(p.y, 6, ALTO - 6), clampf(p.z, 8, PROF - 8))
	return {"pos": p, "tipo": k, "vel": Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized() * rng.randf_range(0.4, 1.4)}

func tiene(m: String) -> bool: return m in mejoras

## Peligro 0..1 en un punto (ya con las mejoras aplicadas).
func peligro_en(p: Vector3) -> float:
	match tipo:
		"fumarola_hidrotermal", "poza_termal":
			return clampf(1.0 - p.distance_to(fuente) / 19.0, 0.0, 1.0)
		"oceano_bajo_hielo":
			return clampf(1.0 - p.distance_to(fuente) / 12.0, 0.0, 1.0)
		"poza_de_marea":
			var uv := 0.5 + 0.5 * sin(t * 0.35)
			var base := clampf((26.0 - (ALTO - p.y)) / 26.0, 0.0, 1.0) * (0.35 + 0.65 * uv)
			return base * (0.55 if tiene("fotorreceptor") else 1.0)
		"gotas_atmosfericas":
			var m := 0.0
			for r in rayos:
				if r["t"] < 0.9 and r["t"] > 0.25: m = maxf(m, clampf(1.0 - p.distance_to(r["pos"]) / 15.0, 0.0, 1.0))
			return m
	return 0.0

func factor_velocidad() -> float:
	var f := 1.0
	if tipo == "oceano_bajo_hielo": f = 0.55 + 0.45 * clampf(1.0 - pos.distance_to(fuente) / 65.0, 0.0, 1.0)
	return f

func ancho_deteccion() -> float: return 3.0 * (2.5 if tiene("mecanorreceptor") else 1.0)
func completa() -> bool: return carga[0] >= NECESARIAS and carga[1] >= NECESARIAS and carga[2] >= NECESARIAS

## mov: dirección deseada en el mundo (módulo ≤ 1).
func paso(dt: float, mov: Vector3) -> void:
	t += dt
	# Mecanismo de movimiento (la célula primitiva casi no controla su rumbo):
	#  sin órganos: arrastre ameboide a pulsos + deriva browniana; cilios: remado suave; flagelo: hélice/látigo con empuje en ondas.
	var empuje := 5.0 * (0.45 + 0.55 * pow(sin(t * 2.0) * 0.5 + 0.5, 1.5))
	if tiene("cilios"): empuje = 8.5
	if tiene("flagelo"): empuje = 12.5 * (0.82 + 0.18 * sin(t * 9.0))
	var objetivo := mov.limit_length(1.0) * empuje * factor_velocidad()
	# Arranque gradual y frenado por arrastre del agua: al soltar, sigue deslizando y se detiene poco a poco (no hay aletas que frenen).
	var agarre := 2.6
	if tiene("cilios"): agarre = 4.0
	if tiene("flagelo"): agarre = 3.2
	if mov.length() > 0.05: vel = vel.lerp(objetivo, clampf(dt * agarre, 0.0, 1.0))
	else: vel *= exp(-dt * 1.25)
	# corriente suave y lenta (sin temblor): la célula quieta solo se deja llevar muy despacio
	vel += Vector3(sin(t * 0.31 + 1.0), sin(t * 0.23 + 2.0), sin(t * 0.27 + 3.0)) * 0.9 * dt
	if tipo == "poza_de_marea": vel += Vector3(sin(t * 0.2) * 2.2, 0.0, 0.0) * dt * 3.0
	pos += vel * dt
	pos = Vector3(clampf(pos.x, radio, ANCHO - radio), clampf(pos.y, 3.0 + radio, ALTO - radio), clampf(pos.z, radio, PROF - radio))
	estremecimiento = maxf(0.0, estremecimiento - dt * 1.4)
	_moleculas(dt)
	_rayos(dt)
	var pel := peligro_en(pos)
	if pel > 0.0:
		membrana -= 30.0 * pel * dt * (0.7 if tiene("espinas") else 1.0)
	else:
		membrana = minf(100.0, membrana + 6.0 * dt)
	if membrana <= 0.0: _romper()
	_pulso(dt)
	if fase == "quimica" and completa(): fase = "lista"
	if fase == "dividida" and pulsos_sentidos >= PULSOS_META: fase = "completo"

func _moleculas(dt: float) -> void:
	for i in moleculas.size():
		var mo: Dictionary = moleculas[i]
		var np: Vector3 = mo["pos"] + (mo["vel"] as Vector3) * dt
		mo["pos"] = Vector3(clampf(np.x, 4, ANCHO - 4), clampf(np.y, 5, ALTO - 4), clampf(np.z, 4, PROF - 4))
		if rng.randf() < dt * 0.4: mo["vel"] = Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized() * rng.randf_range(0.4, 1.4)
		if (mo["pos"] as Vector3).distance_to(pos) < radio + 0.9 + (0.8 if tiene("boca") else 0.0):
			var k: int = mo["tipo"]
			carga[k] = mini(carga[k] + 1, NECESARIAS) if fase in ["quimica", "dividida"] else carga[k]
			recogidas_total += 1; adn += 1; evento_recoger = true
			comidas.append({"pos": mo["pos"], "tipo": k})
			moleculas[i] = _nueva_molecula(k)

func _rayos(dt: float) -> void:
	if tipo != "gotas_atmosfericas": return
	prox_rayo -= dt
	if prox_rayo <= 0.0:
		prox_rayo = rng.randf_range(3.0, 7.0)
		rayos.append({"pos": Vector3(rng.randf_range(10, ANCHO - 10), rng.randf_range(10, ALTO - 10), rng.randf_range(10, PROF - 10)), "t": 0.0})
	for r in rayos: r["t"] += dt
	rayos = rayos.filter(func(r): return r["t"] < 1.2)

func _romper() -> void:
	roturas += 1
	for k in 3: carga[k] = int(carga[k] * 0.5)
	membrana = 100.0
	pos = inicio; vel = Vector3.ZERO
	if fase == "lista": fase = "quimica"

func _pulso(dt: float) -> void:
	tiempo_pulso -= dt
	if tiempo_pulso <= 0.0 and radio_pulso < 0.0:
		radio_pulso = 0.0; pulso_ya_sentido = false; pulso_emitido = true; tiempo_pulso = PERIODO_PULSO
	if radio_pulso >= 0.0:
		radio_pulso += VEL_PULSO * dt
		var d := pos.distance_to(origen_pulso)
		if not pulso_ya_sentido and absf(radio_pulso - d) < ancho_deteccion():
			pulso_ya_sentido = true; pulsos_sentidos += 1; estremecimiento = 1.0
		if radio_pulso > 450.0: radio_pulso = -1.0

func dividir() -> bool:
	if fase != "lista": return false
	divisiones += 1; fase = "dividida"
	hijas = [pos + Vector3(4, 0, 0), pos + Vector3(-4, 0.5, 2)]
	for k in 3: carga[k] = 0
	return true

func coste_mejora(m: String) -> int: return int(Genoma.PARTES[m]["coste"])
func puede_evolucionar(m: String) -> bool:
	return fase in ["dividida", "completo"] and not tiene(m) and adn >= coste_mejora(m)
func evolucionar(m: String) -> bool:
	if not puede_evolucionar(m): return false
	adn -= coste_mejora(m); mejoras.append(m); return true

## Dirección hacia la que apunta el último pulso (para la brújula del mecanorreceptor).
func direccion_pulso() -> Vector3:
	return (origen_pulso - pos).normalized()
