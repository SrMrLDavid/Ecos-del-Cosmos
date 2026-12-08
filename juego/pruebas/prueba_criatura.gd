extends SceneTree
## Pruebas del modelado procedural: la malla existe, es cerrada y suave, crece con las partes y es determinista.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _borde_abierto(m: ArrayMesh) -> int:
	var arr := m.surface_get_arrays(0); var idx: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
	var cuenta := {}
	for i in range(0, idx.size(), 3):
		for j in 3:
			var a := idx[i + j]; var b := idx[i + (j + 1) % 3]
			var k := mini(a, b) * 1000000 + maxi(a, b)
			cuenta[k] = cuenta.get(k, 0) + 1
	var malos := 0
	for k in cuenta: if cuenta[k] != 2: malos += 1
	return malos
func _init() -> void:
	var g := Genoma.inicial(4242)
	var t0 := Time.get_ticks_msec()
	var m0 := Genoma.malla(g)
	var ms := Time.get_ticks_msec() - t0
	var v0: PackedVector3Array = m0.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	ok(v0.size() > 300, "la célula base genera una malla (%d vértices, %d ms)" % [v0.size(), ms])
	ok(_borde_abierto(m0) == 0, "la malla base es cerrada (sin huecos)")
	var m0b := Genoma.malla(g)
	ok((m0b.surface_get_arrays(0)[Mesh.ARRAY_VERTEX] as PackedVector3Array).size() == v0.size(), "el modelado es determinista")
	var aabb0 := m0.get_aabb()
	var gf := Genoma.con_parte(g, "flagelo")
	var mf := Genoma.malla(gf)
	ok(mf.get_aabb().size.z > aabb0.size.z + 1.5, "el flagelo alarga el cuerpo (%.1f → %.1f)" % [aabb0.size.z, mf.get_aabb().size.z])
	ok(_borde_abierto(mf) == 0, "la malla con flagelo sigue cerrada")
	var gt := g
	for t in Genoma.PARTES.keys(): gt = Genoma.con_parte(gt, t)
	var mt := Genoma.malla(gt)
	ok(mt.get_aabb().size.x > aabb0.size.x and (mt.surface_get_arrays(0)[Mesh.ARRAY_VERTEX] as PackedVector3Array).size() > v0.size(), "con las 5 partes la malla crece (%d vértices)" % (mt.surface_get_arrays(0)[Mesh.ARRAY_VERTEX] as PackedVector3Array).size())
	var bb := mt.get_aabb()
	ok(bb.position.x > -2.7 and bb.end.x < 2.7 and bb.end.z < 4.9 and bb.position.z > -2.3, "el modelo cabe en la región de cálculo (%s)" % [bb])
	var arr := mt.surface_get_arrays(0); var nr: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]; var bien := true
	for n in nr: if absf(n.length() - 1.0) > 0.01: bien = false
	ok(bien, "todas las normales están normalizadas")
	var g0 := Genoma.con_parte(g, "espinas")
	ok(g["partes"].size() == 0 and g0["partes"].size() == 1, "añadir una parte no modifica el genoma original")
	ok(Genoma.con_parte(g0, "espinas")["partes"].size() == 1, "una parte no se duplica")
	var colores := {}
	for s in 30: colores[snappedf(Genoma.inicial(s)["hue"], 0.01)] = true
	ok(colores.size() > 15, "cada partida da una célula de aspecto distinto (%d tonos en 30 semillas)" % colores.size())
	var crec := Genoma.malla(gf, 0.4)
	ok(crec.get_aabb().size.z < mf.get_aabb().size.z and crec.get_aabb().size.z > aabb0.size.z, "el crecimiento intermedio queda entre ambos tamaños")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
