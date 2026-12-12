class_name Genoma
extends RefCounted
## Genoma de la criatura: cuerpo base + partes. Todo el modelado sale de aquí (campo de distancia).
## Partes: flagelo, cilios, espinas, fotorreceptor, mecanorreceptor. Más adelante: más partes y mutaciones.

const PARTES := {
	"flagelo": {"nombre": "Flagelo", "coste": 8, "texto": "Una cola que ondula: nadas más rápido."},
	"cilios": {"nombre": "Cilios", "coste": 8, "texto": "Pelillos finos: giras con más precisión."},
	"espinas": {"nombre": "Espinas", "coste": 12, "texto": "Defensa: la membrana sufre menos daño."},
	"boca": {"nombre": "Citostoma (boca)", "coste": 10, "texto": "Una boca primitiva que envuelve y traga partículas. Recoges de más lejos."},
	"fotorreceptor": {"nombre": "Fotorreceptor", "coste": 10, "texto": "Una mancha sensible a la luz: sufres menos con la luz dañina."},
	"mecanorreceptor": {"nombre": "Mecanorreceptor", "coste": 12, "texto": "Siente mejor las vibraciones y señala de dónde viene el pulso."},
}

static func inicial(semilla: int) -> Dictionary:
	var r := RandomNumberGenerator.new(); r.seed = semilla * 31 + 7
	return {"hue": r.randf_range(0.42, 0.62), "rx": r.randf_range(0.82, 1.0), "ry": r.randf_range(0.7, 0.9), "rz": r.randf_range(1.0, 1.25), "partes": []}

static func tiene(g: Dictionary, tipo: String) -> bool:
	for p in g["partes"]:
		if p["tipo"] == tipo: return true
	return false

static func con_parte(g: Dictionary, tipo: String) -> Dictionary:
	var n: Dictionary = g.duplicate(true)
	if not tiene(n, tipo): n["partes"].append({"tipo": tipo, "crec": 1.0})
	return n

static func color(g: Dictionary) -> Color:
	return Color.from_hsv(g["hue"], 0.55, 0.95)

## Prepara el modelo para evaluar el campo rápido. `crec_ultima` anima el crecimiento de la última parte (0..1).
static func preparar(g: Dictionary, crec_ultima: float = 1.0) -> Dictionary:
	var c := PackedVector3Array(); var r := PackedFloat32Array()
	var rz: float = g["rz"]; var rx: float = g["rx"]; var ry: float = g["ry"]
	var bump := 0.0
	var n: int = g["partes"].size()
	for i in n:
		var p: Dictionary = g["partes"][i]
		var k: float = p["crec"] if i < n - 1 else minf(p["crec"], crec_ultima)
		k = k * k * (3.0 - 2.0 * k)   # entrada suave
		match p["tipo"]:
			"flagelo":
				for j in 9:
					var u := float(j) / 8.0
					c.append(Vector3(sin(float(j) * 0.7) * 0.1, 0.0, rz * 0.8 + float(j) * 0.3 * k)); r.append(lerpf(0.34, 0.12, u) * maxf(k, 0.05))
			"espinas":
				var dirs := [Vector3(1, 0.3, -0.3), Vector3(-1, 0.3, -0.3), Vector3(0.4, 1, 0), Vector3(-0.4, -1, 0.2), Vector3(0.8, -0.5, -0.7), Vector3(-0.8, -0.5, -0.7)]
				for d in dirs:
					var dn: Vector3 = d.normalized()
					for j in 4:
						var u := float(j) / 3.0
						c.append(Vector3(dn.x * rx, dn.y * ry, dn.z * rz) * (0.95 + 0.7 * u * k)); r.append(lerpf(0.21, 0.1, u) * maxf(k, 0.05))
			"fotorreceptor":
				c.append(Vector3(0, ry * 0.6, -rz * 0.7)); r.append(0.3 * maxf(k, 0.05))
			"mecanorreceptor":
				for s in [-1.0, 1.0]:
					c.append(Vector3(s * rx * 0.95, 0.1, -0.1)); r.append(0.22 * maxf(k, 0.05))
					c.append(Vector3(s * (rx + 0.28 * k), 0.12, -0.12)); r.append(0.17 * maxf(k, 0.05))
			"cilios":
				bump = 0.022 * k
	return {"rx": rx, "ry": ry, "rz": rz, "c": c, "r": r, "bump": bump}

static func sdf(p: Vector3, m: Dictionary) -> float:
	var q := Vector3(p.x / m["rx"], p.y / m["ry"], p.z / m["rz"])
	var d: float = (q.length() - 1.0) * minf(minf(m["rx"], m["ry"]), m["rz"])
	var bump: float = m["bump"]
	if bump > 0.0: d -= bump * maxf(0.0, sin(p.x * 17.0) * sin(p.y * 17.0) * sin(p.z * 17.0)) * 2.0
	var c: PackedVector3Array = m["c"]; var r: PackedFloat32Array = m["r"]
	for i in c.size():
		var di := p.distance_to(c[i]) - r[i]
		if di < d + 0.4: d = SdfMalla.suavizar_min(d, di, 0.22)
	return d

static func malla(g: Dictionary, crec_ultima: float = 1.0, paso: float = 0.15) -> ArrayMesh:
	var m := preparar(g, crec_ultima)
	return SdfMalla.construir(func(p: Vector3) -> float: return sdf(p, m), Vector3(-2.7, -2.5, -2.3), Vector3(2.7, 2.5, 4.9), paso)

## Solo los arreglos (para generar en un hilo; la malla se crea después en el hilo principal).
static func arrays(g: Dictionary, crec_ultima: float = 1.0, paso: float = 0.15) -> Array:
	var m := preparar(g, crec_ultima)
	return SdfMalla.construir_arrays(func(p: Vector3) -> float: return sdf(p, m), Vector3(-2.7, -2.5, -2.3), Vector3(2.7, 2.5, 4.9), paso)

## Cómo se alimenta la criatura (se muestra en la interfaz). La célula primitiva no tiene boca: absorbe y envuelve partículas con la membrana.
static func dieta(g: Dictionary) -> String:
	var luz := tiene(g, "fotorreceptor")
	if tiene(g, "boca"): return "Heterótrofo fagótrofo (traga partículas)" + (" · aprovecha luz" if luz else "")
	if luz: return "Mixótrofo (moléculas + luz)"
	return "Heterótrofo absorbente (moléculas del medio)"
