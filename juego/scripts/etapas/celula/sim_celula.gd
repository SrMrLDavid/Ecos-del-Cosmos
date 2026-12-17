class_name SimCelula
extends RefCounted
## Simulación de la etapa celular (sin dibujo: se prueba en headless).
## La célula nada en un PARCHE de agua periódico de 160 µm (1 unidad = 1 µm). Su posición en el hábitat completo
## (macro, en mm) cambia sobre todo por las corrientes; ver MundoMicro. No hay paredes: sí hay suelo y superficie reales.

const NECESARIAS := 8
const PULSOS_META := 3
const VEL_PULSO := 30.0
const PERIODO_PULSO := 14.0
const N_MOLECULAS := 210

var tipo: String
var mundo: MundoMicro
var rng := RandomNumberGenerator.new()
var t := 0.0
var macro: Vector3            # mm
var pos: Vector3              # µm, sin envolver (el parche es periódico: se usa la imagen más cercana)
var vel := Vector3.ZERO       # µm/s respecto al agua
var radio := 1.2
var membrana := 100.0
var carga := [0, 0, 0]
var moleculas: Array = []     # {pos (en el parche), tipo, vel, u}
var frac_activas := 1.0
var fase := "quimica"         # quimica | lista | dividida | completo
var divisiones := 0
var hijas: Array = []
var pulsos_sentidos := 0
var estremecimiento := 0.0
var roturas := 0
var recogidas_total := 0
var adn := 0
var mejoras: Array = []
var origen_pulso: Vector3
var tiempo_pulso := 6.0
var radio_pulso := -1.0
var pulso_ya_sentido := false
var pulso_emitido := false
var rayos: Array = []         # {pos (mm), t}
var prox_rayo := 4.0
var evento_recoger := false
var comidas: Array = []       # {pos (relativa), tipo}: lo tragado en este paso (para la animación)
var flujo_actual := Vector3.ZERO
var pulsos_emitidos_total := 0   # identifica cada pulso (los microbios reaccionan una vez por pulso)
var microbios: Microbios

func _init(tipo_entorno: String, semilla: int) -> void:
	tipo = tipo_entorno
	rng.seed = semilla
	mundo = MundoMicro.new(tipo, semilla)
	macro = mundo.inicio()
	pos = Vector3.ONE * MundoMicro.PARCHE * 0.5
	for i in N_MOLECULAS: moleculas.append(_nueva_molecula(i % 3))
	microbios = Microbios.new(Datos.catalogo("microbios"), semilla)

func _nueva_molecula(k: int) -> Dictionary:
	var P := MundoMicro.PARCHE
	return {"pos": Vector3(rng.randf() * P, rng.randf() * P, rng.randf() * P), "tipo": k, "u": rng.randf(),
		"vel": Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized() * rng.randf_range(0.4, 1.4)}

func tiene(m: String) -> bool: return m in mejoras

func peligro() -> float: return mundo.peligro(macro, t, tiene("fotorreceptor"), rayos)
func ancho_deteccion() -> float: return 3.0 * (2.5 if tiene("mecanorreceptor") else 1.0)
func completa() -> bool: return carga[0] >= NECESARIAS and carga[1] >= NECESARIAS and carga[2] >= NECESARIAS

## Posición dibujable (relativa a la célula) de un punto del mapa en mm: solo para el decorado.
func punto_visual(m_mm: Vector3) -> Vector3: return pos + (m_mm - macro) * MundoMicro.K_VIS
func molecula_visual(i: int) -> Vector3: return pos + MundoMicro.delta(moleculas[i]["pos"], pos)
func activa(i: int) -> bool: return moleculas[i]["u"] < frac_activas

## mov: dirección deseada (módulo ≤ 1), en ejes del mundo.
func paso(dt: float, mov: Vector3) -> void:
	t += dt
	# Mecanismo de movimiento (la célula primitiva casi no controla su rumbo): ver Escala.locomocion().
	var empuje := 5.0 * (0.45 + 0.55 * pow(sin(t * 2.0) * 0.5 + 0.5, 1.5))
	if tiene("cilios"): empuje = 8.5
	if tiene("flagelo"): empuje = 12.5 * (0.82 + 0.18 * sin(t * 9.0))
	var objetivo := mov.limit_length(1.0) * empuje * mundo.factor_nado(macro)
	var agarre := 2.6
	if tiene("cilios"): agarre = 4.0
	if tiene("flagelo"): agarre = 3.2
	if mov.length() > 0.05: vel = vel.lerp(objetivo, clampf(dt * agarre, 0.0, 1.0))
	else: vel *= exp(-dt * 1.25)        # el agua frena: sin aletas, se detiene poco a poco
	pos += vel * dt
	# Desplazamiento por el hábitat: corriente del agua + nado (µm/s → mm/s), con la compresión del mapa.
	flujo_actual = mundo.flujo(macro, t)
	macro = mundo.limitar(macro + (flujo_actual + vel * 0.001) * dt * MundoMicro.COMPRESION)
	frac_activas = clampf(mundo.riqueza(macro) / 1.6, 0.2, 1.0)
	estremecimiento = maxf(0.0, estremecimiento - dt * 1.4)
	_moleculas(dt)
	_rayos(dt)
	var pel := peligro()
	if pel > 0.0: membrana -= 30.0 * pel * dt * (0.7 if tiene("espinas") else 1.0)
	else: membrana = minf(100.0, membrana + 6.0 * dt)
	if membrana <= 0.0: _romper()
	_pulso(dt)
	microbios.paso(dt, pos, origen_pulso, radio_pulso, VEL_PULSO, pulsos_emitidos_total)
	if fase == "quimica" and completa(): fase = "lista"
	if fase == "dividida" and pulsos_sentidos >= PULSOS_META: fase = "completo"

func _moleculas(dt: float) -> void:
	var alcance := radio + 0.9 + (0.8 if tiene("boca") else 0.0)
	for i in moleculas.size():
		var mo: Dictionary = moleculas[i]
		mo["pos"] = MundoMicro.envolver((mo["pos"] as Vector3) + (mo["vel"] as Vector3) * dt)
		if rng.randf() < dt * 0.4: mo["vel"] = Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized() * rng.randf_range(0.4, 1.4)
		if mo["u"] >= frac_activas: continue
		var rel := MundoMicro.delta(mo["pos"], pos)
		if rel.length() < alcance:
			var k: int = mo["tipo"]
			carga[k] = mini(carga[k] + 1, NECESARIAS) if fase in ["quimica", "dividida"] else carga[k]
			recogidas_total += 1; adn += 1; evento_recoger = true
			comidas.append({"pos": pos + rel, "tipo": k})
			moleculas[i] = _nueva_molecula(k)

func _rayos(dt: float) -> void:
	if tipo != "gotas_atmosfericas": return
	prox_rayo -= dt
	if prox_rayo <= 0.0:
		prox_rayo = rng.randf_range(3.0, 7.0)
		rayos.append({"pos": macro + Vector3(rng.randf_range(-6, 6), rng.randf_range(-6, 6), rng.randf_range(-6, 6)), "t": 0.0})
	for r in rayos: r["t"] += dt
	rayos = rayos.filter(func(r): return r["t"] < 1.2)

func _romper() -> void:
	roturas += 1
	for k in 3: carga[k] = int(carga[k] * 0.5)
	membrana = 100.0
	macro = mundo.inicio(); vel = Vector3.ZERO
	if fase == "lista": fase = "quimica"

func _pulso(dt: float) -> void:
	tiempo_pulso -= dt
	if tiempo_pulso <= 0.0 and radio_pulso < 0.0:
		radio_pulso = 0.0; pulso_ya_sentido = false; pulso_emitido = true; tiempo_pulso = PERIODO_PULSO; pulsos_emitidos_total += 1
		origen_pulso = pos + Vector3(rng.randfn(), rng.randfn() * 0.5, rng.randfn()).normalized() * rng.randf_range(140.0, 220.0)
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

## Dirección (mundo) y distancia (mm) a la fuente de calor: lo que sentiría un termorreceptor.
func direccion_fuente() -> Vector3:
	return (mundo.fuente() - macro).normalized() if mundo.tiene_fuente() else Vector3.ZERO

## Texto de escala para el HUD.
func texto_escala() -> String:
	var s := "Parche %s" % Escala.texto_longitud(MundoMicro.PARCHE * 1.0e-6)
	if mundo.tiene_fuente(): s += " · a %s de la fuente" % Escala.texto_longitud(mundo.distancia_fuente(macro) * 1.0e-3)
	s += " · corriente %.0f µm/s" % (flujo_actual.length() * 1000.0)
	return s
