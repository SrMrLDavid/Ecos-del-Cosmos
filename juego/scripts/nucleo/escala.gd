class_name Escala
extends RefCounted
## Escalas reales del juego. Una sola fuente de verdad para tamaños, velocidades y tiempos.
## Regla de oro: el jugador nunca recorre distancias "de otra escala" nadando. Una célula de 2 µm que nada
## a 30 µm/s tardaría ~9 h en cruzar 1 m de agua; por eso el mundo celular es un PARCHE de agua (periódico, sin paredes)
## que viaja por un mapa macroscópico llevado por corrientes. Cuando el cuerpo crece, el parche crece con él.

const AL := 9.4607e15          # año luz en m
const UA := 1.495978707e11     # unidad astronómica en m

## Niveles de la escalera de vida. tam_m = tamaño real típico del cuerpo del jugador.
## u_m = metros reales por unidad de juego mientras se juega ese nivel.
const NIVELES := {
	"protocelula": {"nombre": "Protocélula", "tam_m": 2.0e-6, "u_m": 1.0e-6},
	"procariota":  {"nombre": "Procariota", "tam_m": 2.0e-6, "u_m": 1.0e-6},
	"eucariota":   {"nombre": "Eucariota", "tam_m": 2.0e-5, "u_m": 1.0e-5},
	"colonia":     {"nombre": "Colonia multicelular", "tam_m": 1.0e-3, "u_m": 2.0e-4},
	"animal":      {"nombre": "Animal pequeño", "tam_m": 5.0e-3, "u_m": 1.0e-3},
	"criatura":    {"nombre": "Criatura", "tam_m": 0.15, "u_m": 0.05},
}

## Mecanismos de locomoción: velocidad REAL aproximada (µm/s) y velocidad de juego (u/s, con 1 u = 1 µm).
## La velocidad de juego es mayor que la real para el ameboide (real ~0,5 µm/s) y menor que la real del flagelo
## (real ~30 µm/s): es una concesión de jugabilidad, declarada aquí y en la documentación.
const LOCOMOCION := {
	"deriva":   {"real_um_s": 0.0, "juego": 3.0},
	"ameboide": {"real_um_s": 0.5, "juego": 5.0},
	"cilios":   {"real_um_s": 60.0, "juego": 8.5},
	"flagelo":  {"real_um_s": 30.0, "juego": 12.5},
}

static func u_m(etapa: String) -> float: return NIVELES[etapa]["u_m"]

static func a_metros(unidades: float, etapa: String) -> float: return unidades * u_m(etapa)

static func a_unidades(metros: float, etapa: String) -> float: return metros / u_m(etapa)

## Segundos reales que tarda un cuerpo en recorrer una distancia a una velocidad dada.
static func segundos_de_viaje(distancia_m: float, vel_m_s: float) -> float:
	return INF if vel_m_s <= 0.0 else distancia_m / vel_m_s

## Texto legible de una longitud ("2 µm", "3,5 mm", "1,2 UA", "4,2 años luz").
static func texto_longitud(m: float) -> String:
	var a := absf(m)
	var s: String
	if a >= AL * 0.1: s = "%.1f años luz" % (m / AL)
	elif a >= UA * 0.01: s = "%.2f UA" % (m / UA)
	elif a >= 1000.0: s = "%.0f km" % (m / 1000.0)
	elif a >= 1.0: s = "%.1f m" % m
	elif a >= 1.0e-2: s = "%.0f cm" % (m * 100.0)
	elif a >= 1.0e-3: s = "%.1f mm" % (m * 1000.0)
	elif a >= 1.0e-6: s = "%.0f µm" % (m * 1.0e6)
	else: s = "%.0f nm" % (m * 1.0e9)
	return s.replace(".", ",")

static func texto_duracion(seg: float) -> String:
	if seg == INF: return "nunca"
	if seg < 90.0: return "%.0f s" % seg
	if seg < 5400.0: return "%.0f min" % (seg / 60.0)
	if seg < 172800.0: return "%.1f h" % (seg / 3600.0)
	return "%.0f días" % (seg / 86400.0)
