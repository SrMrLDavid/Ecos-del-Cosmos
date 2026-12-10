extends SceneTree
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1
func _init() -> void:
	var u := Universo.new(20261206)
	var fams := {}
	var tipos := 0
	for g in 3:
		for s in 40:
			var sis := u.sistema(g, s)
			for p in sis["planetas"]:
				if not fams.has(p["familia"]): fams[p["familia"]] = p
	ok(fams.size() >= 5, "el universo da %d familias de planeta distintas" % fams.size())
	for f in fams:
		var p: Dictionary = fams[f]
		var a := PlanetaProc.generar(p, 123, 16)
		var b := PlanetaProc.generar(p, 123, 16)
		var arr: Array = a["arrays"]
		var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]; var nn: PackedVector3Array = arr[Mesh.ARRAY_NORMAL]
		var malo := 0
		for i in nn.size():
			if absf(nn[i].length() - 1.0) > 0.01 or is_nan(v[i].x): malo += 1
		ok(v.size() == 6 * 17 * 17 and malo == 0, "%s: malla válida (%d vértices, %d normales malas)" % [f, v.size(), malo])
		ok(v == (b["arrays"] as Array)[Mesh.ARRAY_VERTEX], "%s: misma semilla, mismo planeta" % f)
		var c := PlanetaProc.generar(p, 124, 16)
		ok(v != (c["arrays"] as Array)[Mesh.ARRAY_VERTEX] or f.begins_with("gigante"), "%s: otra semilla, otro relieve" % f)
	var po := {"familia": "oceanico", "atmosfera": "nitrogeno_oxigeno", "temperatura_k": 288.0}
	var cob := []
	for s in 6: cob.append(float(PlanetaProc.generar(po, s, 20)["info"]["cobertura_agua"]))
	print("cobertura de agua (oceánico): ", cob)
	ok(cob.min() > 0.3 and cob.max() < 0.97, "los mundos oceánicos tienen entre 30%% y 97%% de agua")
	print("Fallos: ", fallos)
	quit()
