class_name SdfMalla
extends RefCounted
## Convierte un campo de distancia (SDF) en una malla suave con "surface nets".
## Sin tablas largas, sin motor externo: se puede ejecutar en un hilo y probar en headless.

static func suavizar_min(a: float, b: float, k: float) -> float:
	var h := maxf(k - absf(a - b), 0.0) / k
	return minf(a, b) - h * h * k * 0.25

## f: Callable(Vector3)->float (negativo dentro). Región [minimo, maximo] con paso `paso`.
## Devuelve los arreglos de la malla (seguro en hilos); `construir` los convierte en ArrayMesh en el hilo principal.
static func construir_arrays(f: Callable, minimo: Vector3, maximo: Vector3, paso: float) -> Array:
	var nx := int(ceil((maximo.x - minimo.x) / paso)); var ny := int(ceil((maximo.y - minimo.y) / paso)); var nz := int(ceil((maximo.z - minimo.z) / paso))
	var dx := nx + 1; var dy := ny + 1; var dz := nz + 1
	var vals := PackedFloat32Array(); vals.resize(dx * dy * dz)
	var i := 0
	for z in dz:
		for y in dy:
			for x in dx:
				vals[i] = f.call(minimo + Vector3(x, y, z) * paso)
				i += 1
	var celda := PackedInt32Array(); celda.resize(nx * ny * nz); celda.fill(-1)
	var verts := PackedVector3Array(); var norms := PackedVector3Array(); var idx := PackedInt32Array()
	var esq := [Vector3i(0,0,0), Vector3i(1,0,0), Vector3i(0,1,0), Vector3i(1,1,0), Vector3i(0,0,1), Vector3i(1,0,1), Vector3i(0,1,1), Vector3i(1,1,1)]
	var aristas := [[0,1],[2,3],[4,5],[6,7],[0,2],[1,3],[4,6],[5,7],[0,4],[1,5],[2,6],[3,7]]
	for z in nz:
		for y in ny:
			for x in nx:
				var v: Array = []
				var dentro := 0
				for c in 8:
					var o: Vector3i = esq[c]
					var val := vals[(x + o.x) + dx * ((y + o.y) + dy * (z + o.z))]
					v.append(val)
					if val < 0.0: dentro += 1
				if dentro == 0 or dentro == 8: continue
				var suma := Vector3.ZERO; var n := 0
				for a in aristas:
					var v0: float = v[a[0]]; var v1: float = v[a[1]]
					if (v0 < 0.0) != (v1 < 0.0):
						var tt := v0 / (v0 - v1)
						var p0 := Vector3(esq[a[0]]); var p1 := Vector3(esq[a[1]])
						suma += p0.lerp(p1, tt); n += 1
				var pos := (Vector3(x, y, z) + suma / float(n)) * paso + minimo
				var gx: float = ((v[1] - v[0]) + (v[3] - v[2]) + (v[5] - v[4]) + (v[7] - v[6]))
				var gy: float = ((v[2] - v[0]) + (v[3] - v[1]) + (v[6] - v[4]) + (v[7] - v[5]))
				var gz: float = ((v[4] - v[0]) + (v[5] - v[1]) + (v[6] - v[2]) + (v[7] - v[3]))
				var g := Vector3(gx, gy, gz)
				celda[x + nx * (y + ny * z)] = verts.size()
				verts.append(pos); norms.append(g.normalized() if g.length() > 1e-6 else Vector3.UP)
	# Una cara por cada arista del campo que cruza la superficie.
	for z in range(1, dz - 1):
		for y in range(1, dy - 1):
			for x in range(1, dx - 1):
				var v0 := vals[x + dx * (y + dy * z)]
				for eje in 3:
					var ox := 1 if eje == 0 else 0; var oy := 1 if eje == 1 else 0; var oz := 1 if eje == 2 else 0
					var v1 := vals[(x + ox) + dx * ((y + oy) + dy * (z + oz))]
					if (v0 < 0.0) == (v1 < 0.0): continue
					var c: Array
					match eje:
						0: c = [[x, y - 1, z - 1], [x, y, z - 1], [x, y, z], [x, y - 1, z]]
						1: c = [[x - 1, y, z - 1], [x - 1, y, z], [x, y, z], [x, y, z - 1]]
						_: c = [[x - 1, y - 1, z], [x, y - 1, z], [x, y, z], [x - 1, y, z]]
					var q: Array = []
					var ok := true
					for cc in c:
						if cc[0] < 0 or cc[1] < 0 or cc[2] < 0 or cc[0] >= nx or cc[1] >= ny or cc[2] >= nz: ok = false; break
						var id := celda[cc[0] + nx * (cc[1] + ny * cc[2])]
						if id < 0: ok = false; break
						q.append(id)
					if not ok: continue
					# Orientación: en Godot la cara frontal es la de sentido horario (la normal geométrica apunta hacia dentro).
					var n_t := (verts[q[1]] - verts[q[0]]).cross(verts[q[2]] - verts[q[0]])
					var dir_eje := Vector3(ox, oy, oz)
					var hacia_fuera := dir_eje if v0 < 0.0 else -dir_eje
					if n_t.dot(hacia_fuera) > 0.0: q.reverse()
					idx.append_array(PackedInt32Array([q[0], q[1], q[2], q[0], q[2], q[3]]))
	var arr := []; arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts; arr[Mesh.ARRAY_NORMAL] = norms; arr[Mesh.ARRAY_INDEX] = idx
	if verts.size() == 0 or idx.size() == 0: return []
	return arr

static func a_malla(arr: Array) -> ArrayMesh:
	var m := ArrayMesh.new()
	if arr.size() > 0: m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	return m

static func construir(f: Callable, minimo: Vector3, maximo: Vector3, paso: float) -> ArrayMesh:
	return a_malla(construir_arrays(f, minimo, maximo, paso))
