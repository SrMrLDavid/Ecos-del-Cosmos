extends SceneTree

var fallos := 0

func ok(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	var ids := BibliotecaMaterialesArquitectura.listar_ids()
	ok(ids.size() == 5, "la biblioteca contiene cinco conjuntos de materiales Poly Haven")
	for id_var in ids:
		var id := str(id_var)
		var base := BibliotecaMaterialesArquitectura.RUTA + id
		ok(ResourceLoader.exists(base + "_diff_1k.webp"), "%s: diffuse disponible" % id)
		ok(ResourceLoader.exists(base + "_nor_gl_1k.webp"), "%s: normal OpenGL disponible" % id)
		ok(ResourceLoader.exists(base + "_arm_1k.webp"), "%s: mapa ARM disponible" % id)
		var bajo := BibliotecaMaterialesArquitectura.crear_material(id, BibliotecaMaterialesArquitectura.CALIDAD_BAJA)
		ok(bajo is StandardMaterial3D and bajo.albedo_texture != null, "%s: calidad baja usa solo albedo" % id)
		if bajo:
			bajo.free()
		var medio := BibliotecaMaterialesArquitectura.crear_material(id, BibliotecaMaterialesArquitectura.CALIDAD_MEDIA)
		ok(medio is StandardMaterial3D and medio.normal_enabled and medio.normal_texture != null, "%s: calidad media usa normal OpenGL" % id)
		if medio:
			medio.free()
		var alto := BibliotecaMaterialesArquitectura.crear_material(id, BibliotecaMaterialesArquitectura.CALIDAD_ALTA)
		var alto_orm := alto as ORMMaterial3D
		ok(alto_orm != null and alto_orm.albedo_texture != null and alto_orm.normal_texture != null and alto_orm.orm_texture != null,
			"%s: calidad alta combina albedo, normal y ORM" % id)
		if alto:
			alto.free()
	ok(BibliotecaMaterialesArquitectura.crear_material("no_existe", 2) == null, "un id desconocido no devuelve un material falso")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
