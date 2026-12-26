class_name Microbios
extends RefCounted
## Microbio sensorial (ORIGIN 001, ampliación pequeña autorizada el 2026-12-16). Puro: sin nodos, sin archivos.
##
## Qué es: entre 3 y 8 organismos diminutos del parche que REACCIONAN AL PULSO. No son rivales: no comen, no se
## reproducen, no atacan, no persiguen. Su estado NO se guarda (se recalcula desde la semilla).
## Autómata de 3 estados, determinista dada la semilla y la secuencia de pasos:
##   DERIVA → (el frente del pulso pasa por su posición) → SOBRESALTO (~0,4 s) → ALEJAMIENTO (~2 s, contra el origen) → DERIVA
## Ciencia: la mecanosensibilidad de los microorganismos está respaldada [R]. Que localicen el origen de la onda y se alejen
## deliberadamente de él NO está demostrado: es una SIMPLIFICACIÓN JUGABLE [X] (ver datos/microbios.json).

enum { DERIVA, SOBRESALTO, ALEJAMIENTO }

var p: Dictionary                      # parámetros (datos/microbios.json)
var rng := RandomNumberGenerator.new()
var lista: Array = []                  # cada uno: {pos (parche), vel, ancho, estado, t, rumbo_t, dir, ultimo_pulso}
var reacciones := 0                    # total de sobresaltos (para pruebas y registro)

func _init(parametros: Dictionary, semilla: int) -> void:
	p = parametros
	rng.seed = semilla * 977 + 31
	var n: int = rng.randi_range(int(p["n_min"]), int(p["n_max"]))
	for i in n:
		lista.append({
			"pos": Vector3(rng.randf(), rng.randf(), rng.randf()) * MundoMicro.PARCHE,
			"vel": Vector3.ZERO,
			# Fenotipos visuales individuales: variación heredable por semilla, sin coste de nodos extra.
			"escala": Vector3(rng.randf_range(0.72, 1.28), rng.randf_range(0.72, 1.28), rng.randf_range(0.72, 1.28)),
			"pigmento": Color.from_hsv(rng.randf_range(0.36, 0.53), rng.randf_range(0.22, 0.62), rng.randf_range(0.72, 1.0)),
			"ancho": rng.randf_range(float(p["ancho_min"]), float(p["ancho_max"])),   # sensibilidad individual
			"estado": DERIVA, "t": 0.0, "rumbo_t": 0.0,
			"dir": _direccion(), "ultimo_pulso": 0})

func _direccion() -> Vector3:
	return Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized()

func cantidad() -> int: return lista.size()

## Paso de simulación. `pos_celula`: referencia del parche periódico (cada microbio se interpreta en la imagen más cercana a la célula).
## `radio_pulso < 0` = no hay pulso activo; `pulso_id` identifica cada pulso (se reacciona una vez por pulso).
## Garantías (E010 v2): (1) la deriva y los cambios de rumbo avanzan con PASO FIJO (`paso_fijo`), así que el movimiento propio
## no depende de la tasa de cuadros; (2) el cruce del frente se detecta por INTERVALO BARRIDO (radio anterior → nuevo), así que un
## cuadro largo no se salta la banda de detección. Lo que sí depende de la partida es la posición de la célula y el origen del pulso.
## La deriva es agitación local en el agua que se mueve con la corriente (igual que las moléculas): la corriente desplaza el mapa
## `macro`, no el parche local, por eso no se suma aquí.
var _acum := 0.0
var _radio_prev := -1.0
var _pulso_prev := -1

func paso(dt: float, pos_celula: Vector3, origen_pulso: Vector3, radio_pulso: float, pulso_id: int) -> void:
	_detectar(pos_celula, origen_pulso, radio_pulso, pulso_id)
	var h: float = float(p["paso_fijo"])
	_acum = minf(_acum + dt, h * 8.0)          # tope: tras una pausa larga no se simula una ráfaga enorme
	while _acum >= h:
		_acum -= h
		_avanzar(h)

func _detectar(pos_celula: Vector3, origen_pulso: Vector3, radio_pulso: float, pulso_id: int) -> void:
	if radio_pulso < 0.0:
		_radio_prev = -1.0; return
	var r0 := radio_pulso if (pulso_id != _pulso_prev or _radio_prev < 0.0) else _radio_prev
	_pulso_prev = pulso_id; _radio_prev = radio_pulso
	var lo := minf(r0, radio_pulso); var hi := maxf(r0, radio_pulso)
	for m in lista:
		if m["estado"] != DERIVA or m["ultimo_pulso"] == pulso_id: continue
		var absoluta: Vector3 = pos_celula + MundoMicro.delta(m["pos"], pos_celula)
		var d := absoluta.distance_to(origen_pulso)
		if d >= lo - float(m["ancho"]) and d <= hi + float(m["ancho"]):
			m["ultimo_pulso"] = pulso_id; m["estado"] = SOBRESALTO; m["t"] = 0.0; reacciones += 1
			var lejos := absoluta - origen_pulso
			m["dir"] = lejos.normalized() if lejos.length() > 0.001 else _direccion()   # [X] simplificación jugable

func _avanzar(dt: float) -> void:
	for m in lista:
		m["t"] += dt
		match m["estado"]:
			DERIVA:
				m["rumbo_t"] -= dt
				if m["rumbo_t"] <= 0.0:
					m["rumbo_t"] = rng.randf_range(float(p["t_cambio_rumbo_min"]), float(p["t_cambio_rumbo_max"]))
					m["dir"] = _direccion()
				var v: float = lerpf(float(p["vel_deriva_min"]), float(p["vel_deriva_max"]), 0.5 + 0.5 * sin(m["t"] * 0.7))
				m["vel"] = (m["vel"] as Vector3).lerp((m["dir"] as Vector3) * v, clampf(dt * 1.5, 0.0, 1.0))
			SOBRESALTO:
				m["vel"] = (m["vel"] as Vector3) * exp(-dt * 6.0)
				if m["t"] >= float(p["t_sobresalto"]): m["estado"] = ALEJAMIENTO; m["t"] = 0.0
			ALEJAMIENTO:
				var k: float = 1.0 - m["t"] / float(p["t_alejamiento"])
				m["vel"] = (m["dir"] as Vector3) * float(p["vel_alejamiento"]) * maxf(k, 0.0)
				if m["t"] >= float(p["t_alejamiento"]): m["estado"] = DERIVA; m["t"] = 0.0; m["rumbo_t"] = 0.0
		m["pos"] = MundoMicro.envolver((m["pos"] as Vector3) + (m["vel"] as Vector3) * dt)

## Posición dibujable (relativa a la célula) y nivel de excitación 0-1 (para brillo y contracción).
func posicion_visual(i: int, pos_celula: Vector3) -> Vector3:
	return pos_celula + MundoMicro.delta(lista[i]["pos"], pos_celula)

func excitacion(i: int) -> float:
	var m: Dictionary = lista[i]
	if m["estado"] == SOBRESALTO: return 1.0
	if m["estado"] == ALEJAMIENTO: return maxf(0.0, 1.0 - m["t"] / float(p["t_alejamiento"])) * 0.6
	return 0.0

## Escala individual determinista; la contracción por sobresalto se aplica encima en el renderizador.
func escala_visual(i: int) -> Vector3:
	return lista[i]["escala"] as Vector3

## Pigmento individual determinista, modulado por excitación en el renderizador.
func pigmento_visual(i: int) -> Color:
	return lista[i]["pigmento"] as Color
