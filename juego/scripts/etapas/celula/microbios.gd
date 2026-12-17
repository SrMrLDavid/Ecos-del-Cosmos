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
			"ancho": rng.randf_range(float(p["ancho_min"]), float(p["ancho_max"])),   # sensibilidad individual
			"estado": DERIVA, "t": 0.0, "rumbo_t": 0.0,
			"dir": _direccion(), "ultimo_pulso": 0})

func _direccion() -> Vector3:
	return Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized()

func cantidad() -> int: return lista.size()

## `pos_celula`: referencia del parche periódico (las posiciones se interpretan en la imagen más cercana a la célula).
## `pulso_id`: contador de pulsos emitidos; `radio_pulso < 0` = no hay pulso activo.
func paso(dt: float, pos_celula: Vector3, origen_pulso: Vector3, radio_pulso: float, velocidad_pulso: float, pulso_id: int) -> void:
	for m in lista:
		var rel := MundoMicro.delta(m["pos"], pos_celula)
		var absoluta: Vector3 = pos_celula + rel
		m["t"] += dt
		match m["estado"]:
			DERIVA:
				m["rumbo_t"] -= dt
				if m["rumbo_t"] <= 0.0:
					m["rumbo_t"] = rng.randf_range(float(p["t_cambio_rumbo_min"]), float(p["t_cambio_rumbo_max"]))
					m["dir"] = _direccion()
				var v: float = lerpf(float(p["vel_deriva_min"]), float(p["vel_deriva_max"]), 0.5 + 0.5 * sin(m["t"] * 0.7))
				m["vel"] = (m["vel"] as Vector3).lerp((m["dir"] as Vector3) * v, clampf(dt * 1.5, 0.0, 1.0))
				if radio_pulso >= 0.0 and m["ultimo_pulso"] != pulso_id:
					if absf(radio_pulso - absoluta.distance_to(origen_pulso)) < float(m["ancho"]):
						m["ultimo_pulso"] = pulso_id; m["estado"] = SOBRESALTO; m["t"] = 0.0; reacciones += 1
						var lejos := absoluta - origen_pulso
						m["dir"] = lejos.normalized() if lejos.length() > 0.001 else _direccion()   # [X] simplificación jugable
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
