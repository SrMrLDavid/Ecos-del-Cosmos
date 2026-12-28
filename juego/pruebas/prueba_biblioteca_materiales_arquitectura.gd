extends SceneTree

var fallos := 0

func ok(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	# El árbol SceneTree debe completar la inicialización antes de añadir
	# una escena y comprobar los nodos creados en _ready().
	call_deferred("_ejecutar")

func _ejecutar() -> void:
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
		var medio := BibliotecaMaterialesArquitectura.crear_material(id, BibliotecaMaterialesArquitectura.CALIDAD_MEDIA)
		ok(medio is StandardMaterial3D and medio.normal_enabled and medio.normal_texture != null, "%s: calidad media usa normal OpenGL" % id)
		var alto := BibliotecaMaterialesArquitectura.crear_material(id, BibliotecaMaterialesArquitectura.CALIDAD_ALTA)
		var alto_orm := alto as ORMMaterial3D
		ok(alto_orm != null and alto_orm.albedo_texture != null and alto_orm.normal_texture != null and alto_orm.orm_texture != null,
			"%s: calidad alta combina albedo, normal y ORM" % id)
	ok(BibliotecaMaterialesArquitectura.crear_material("no_existe", 2) == null, "un id desconocido no devuelve un material falso")
	# Verifica la escena real que abre el botón del laboratorio, no solo la fábrica.
	var escena_lab := load("res://escenas/laboratorio_materiales.tscn") as PackedScene
	ok(escena_lab != null, "la escena del laboratorio PBR se puede cargar")
	if escena_lab:
		var instancia_lab := escena_lab.instantiate()
		root.add_child(instancia_lab)
		var panel_lab := instancia_lab.get_node_or_null("PanelMaterialPBR") as MeshInstance3D
		ok(panel_lab != null, "el laboratorio crea su muestra tridimensional")
		ok(panel_lab != null and panel_lab.material_override is BaseMaterial3D, "la muestra recibe el material PBR de calidad seleccionada")
		instancia_lab.queue_free()
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
