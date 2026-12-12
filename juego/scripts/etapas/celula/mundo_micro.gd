class_name MundoMicro
extends RefCounted
## El mundo de una célula, a escala real:
##  · PARCHE: cubo de agua de 160 µm de lado, PERIÓDICO (si sales por un lado entras por el otro; no hay paredes).
##    Es el "entorno local" donde nada la célula (1 unidad = 1 µm).
##  · MACRO: posición (en milímetros) dentro del hábitat completo (chimenea, charca, grieta…). La célula la cambia
##    sobre todo por las CORRIENTES del agua; nadar solo la corrige. Cuanto más lejos de la fuente de calor,
##    menos nutrientes y menos peligro. El macro corre COMPRESION veces más rápido que el reloj local (time-lapse declarado).
## Eje Y = arriba. Los ejes locales y macro están alineados.

const PARCHE := 160.0
const COMPRESION := 10.0
const K_VIS := 12.0           # solo para dibujar: 1 mm de mapa = 12 unidades de pantalla (el decorado no está a escala)

## Perfil de cada hábitat. fuente/inicio en mm. fondo/techo: límites físicos reales (suelo, superficie) o ±INF.
const HABITATS := {
	"fumarola_hidrotermal": {"fuente": Vector3(0, 0, 0), "inicio": Vector3(6.0, 4.0, 6.0), "r_peligro": 2.5, "r_rico": 10.0,
		"entra": 0.030, "r0": 3.0, "pluma": 0.020, "remolino": 0.004, "marea": 0.0, "fondo": -8.0, "techo": INF, "frio": 0.0},
	"poza_termal": {"fuente": Vector3(0, -4.0, 0), "inicio": Vector3(7.0, 2.0, 5.0), "r_peligro": 2.2, "r_rico": 9.0,
		"entra": 0.026, "r0": 3.0, "pluma": 0.016, "remolino": 0.004, "marea": 0.0, "fondo": -6.0, "techo": 12.0, "frio": 0.0},
	"oceano_bajo_hielo": {"fuente": Vector3(0, 0, 0), "inicio": Vector3(5.0, 3.0, 6.0), "r_peligro": 1.6, "r_rico": 12.0,
		"entra": 0.022, "r0": 3.0, "pluma": 0.012, "remolino": 0.003, "marea": 0.0, "fondo": -8.0, "techo": 14.0, "frio": 1.0},
	"poza_de_marea": {"fuente": Vector3(0, 0, 0), "inicio": Vector3(0, 8.0, 0), "r_peligro": 0.0, "r_rico": 0.0,
		"entra": 0.0, "r0": 3.0, "pluma": 0.0, "remolino": 0.005, "marea": 0.012, "fondo": 0.0, "techo": 20.0, "frio": 0.0},
	"gotas_atmosfericas": {"fuente": Vector3(0, 0, 0), "inicio": Vector3(0, 0, 0), "r_peligro": 0.0, "r_rico": 0.0,
		"entra": 0.0, "r0": 3.0, "pluma": 0.0, "remolino": 0.009, "marea": 0.0, "fondo": -INF, "techo": INF, "frio": 0.0},
}

var tipo: String
var h: Dictionary
var fase := Vector3.ZERO      # fases fijas del campo de remolinos (según la semilla)

func _init(tipo_habitat: String, semilla: int) -> void:
	tipo = tipo_habitat
	h = HABITATS[tipo]
	var r := RandomNumberGenerator.new(); r.seed = semilla * 31 + 5
	fase = Vector3(r.randf() * TAU, r.randf() * TAU, r.randf() * TAU)

func inicio() -> Vector3: return h["inicio"]
func fuente() -> Vector3: return h["fuente"]
func tiene_fuente() -> bool: return h["r_peligro"] > 0.0

## Distancia (mm) a la fuente de calor; INF si el hábitat no tiene.
func distancia_fuente(m: Vector3) -> float:
	return m.distance_to(fuente()) if tiene_fuente() else INF

## Velocidad del agua en mm/s (reloj real). Entrada hacia la fuente + pluma ascendente + remolinos + marea.
func flujo(m: Vector3, t: float) -> Vector3:
	var v := Vector3.ZERO
	var e: float = h["remolino"]
	v += Vector3(sin(m.y * 0.45 + t * 0.050 + fase.x) + 0.5 * sin(m.z * 0.31 + t * 0.037),
		sin(m.z * 0.40 + t * 0.043 + fase.y) + 0.5 * sin(m.x * 0.29 + t * 0.031),
		sin(m.x * 0.42 + t * 0.047 + fase.z) + 0.5 * sin(m.y * 0.33 + t * 0.029)) * e
	if tiene_fuente():
		var a := fuente() - m
		var d := a.length()
		var r0: float = h["r0"]
		v += a.normalized() * float(h["entra"]) * pow(r0 / (d + r0), 1.5)
		var dh := Vector2(a.x, a.z).length()
		v += Vector3.UP * float(h["pluma"]) * exp(-dh / 2.0) * clampf(1.0 - maxf(m.y - fuente().y, 0.0) / 14.0, 0.0, 1.0)
	v.x += float(h["marea"]) * sin(t * 0.20)
	return v

## Luz solar 0..1 (solo importa en charcas de superficie).
func luz(m: Vector3) -> float:
	if tipo == "poza_de_marea": return clampf((m.y - 4.0) / 12.0, 0.0, 1.0)
	return 0.0

func uv(t: float) -> float: return 0.5 + 0.5 * sin(t * 0.35)

## Calor 0..1 (1 = dentro de la zona de peligro de la fuente).
func calor(m: Vector3) -> float:
	if not tiene_fuente(): return 0.0
	return clampf(1.0 - distancia_fuente(m) / (float(h["r_peligro"]) * 3.0), 0.0, 1.0)

## Riqueza química relativa (más cerca de la fuente = más nutrientes). 0.3..1.6
func riqueza(m: Vector3) -> float:
	if tiene_fuente(): return 0.3 + 1.3 * exp(-distancia_fuente(m) / (float(h["r_rico"]) * 0.45))
	if tipo == "poza_de_marea": return 0.6 + 0.8 * (1.0 - clampf((m.y - float(h["fondo"])) / 20.0, 0.0, 1.0))
	return 1.0

## Peligro 0..1 en una posición macro. fotorreceptor reduce el daño UV; rayos = [{pos(mm), t}].
func peligro(m: Vector3, t: float, fotorreceptor: bool = false, rayos: Array = []) -> float:
	if tiene_fuente():
		return clampf(1.0 - distancia_fuente(m) / float(h["r_peligro"]), 0.0, 1.0)
	if tipo == "poza_de_marea":
		var p := clampf((m.y - 12.0) / 8.0, 0.0, 1.0) * (0.35 + 0.65 * uv(t))
		return p * (0.55 if fotorreceptor else 1.0)
	var mx := 0.0
	for r in rayos:
		if r["t"] > 0.25 and r["t"] < 0.9:
			mx = maxf(mx, clampf(1.0 - m.distance_to(r["pos"]) / 2.2, 0.0, 1.0))
	return mx

## Factor de velocidad de nado por frío (océano bajo hielo: lejos de la grieta el agua está casi congelada).
func factor_nado(m: Vector3) -> float:
	if float(h["frio"]) > 0.0: return 0.55 + 0.45 * clampf(1.0 - distancia_fuente(m) / 16.0, 0.0, 1.0)
	return 1.0

## Limita la posición macro a los límites físicos (suelo y superficie del agua).
func limitar(m: Vector3) -> Vector3:
	m.y = clampf(m.y, float(h["fondo"]) + 0.3, float(h["techo"]) - 0.3)
	return m

## Mínima diferencia en un espacio periódico (imagen más cercana).
static func delta(a: Vector3, b: Vector3) -> Vector3:
	var d := a - b
	return Vector3(d.x - PARCHE * roundf(d.x / PARCHE), d.y - PARCHE * roundf(d.y / PARCHE), d.z - PARCHE * roundf(d.z / PARCHE))

static func envolver(p: Vector3) -> Vector3:
	return Vector3(fposmod(p.x, PARCHE), fposmod(p.y, PARCHE), fposmod(p.z, PARCHE))
