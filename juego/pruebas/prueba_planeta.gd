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
	# Integración opcional del mapa terrestre: el modo procedural anterior
	# debe seguir funcionando, y solo el preset explícito carga la textura.
	const RUTA_BLUE_MARBLE := "res://recursos_planetarios/blue_marble_nasa.webp"
	ok(ResourceLoader.exists(RUTA_BLUE_MARBLE), "el mapa Blue Marble de NASA está disponible como recurso activo")
	var textura_blue_marble := load(RUTA_BLUE_MARBLE) as Texture2D
	ok(textura_blue_marble != null, "Godot importa el mapa Blue Marble como Texture2D")
	if textura_blue_marble:
		var p_texturado := {
			"familia": "oceanico", "atmosfera": "ninguna",
			"temperatura_k": 288.0, "textura_superficie": RUTA_BLUE_MARBLE
		}
		var nodo_texturado := PlanetaProc.new()
		nodo_texturado.datos = p_texturado
		root.add_child(nodo_texturado)
		var generado_texturado := PlanetaProc.generar(p_texturado, 20041204, 16)
		nodo_texturado.call("_montar", generado_texturado)
		var material_texturado := nodo_texturado.cuerpo.material_override as StandardMaterial3D
		ok(material_texturado.albedo_texture != null and not material_texturado.vertex_color_use_as_albedo,
			"el preset de mapa activa la textura sin romper el material procedural por defecto")
		var arrays_texturados: Array = nodo_texturado.cuerpo.mesh.surface_get_arrays(0)
		var uv_texturados: PackedVector2Array = arrays_texturados[Mesh.ARRAY_TEX_UV]
		ok(uv_texturados.size() == (arrays_texturados[Mesh.ARRAY_VERTEX] as PackedVector3Array).size(),
			"la proyección equirectangular genera UV para cada vértice")
		var uv_invalidos := 0
		for uv in uv_texturados:
			if is_nan(uv.x) or is_nan(uv.y) or uv.x < 0.0 or uv.x > 1.0 or uv.y < 0.0 or uv.y > 1.0:
				uv_invalidos += 1
		ok(uv_invalidos == 0, "las coordenadas UV son finitas y permanecen dentro del mapa")
		nodo_texturado.free()
	print("Fallos: ", fallos)
	quit()
