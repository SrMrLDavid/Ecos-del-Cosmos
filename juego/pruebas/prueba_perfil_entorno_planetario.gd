extends SceneTree

var fallos := 0

func ok(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	var catalogo := PerfilEntornoPlanetario.cargar_catalogo()
	ok(catalogo.size() == 7, "se leen los siete perfiles HDRI del catálogo")
	var claves := ["morning", "noon", "afternoon", "late_afternoon", "sunset", "dusk_2", "night"]
	for clave in claves:
		ok(catalogo.has(clave), "perfil disponible: %s" % clave)
		if not catalogo.has(clave):
			continue
		var registro: Dictionary = catalogo[clave]
		var ruta := PerfilEntornoPlanetario.RUTA_BASE + str(registro.get("file", ""))
		ok(ResourceLoader.exists(ruta), "archivo importable: %s" % ruta)
		var vector: Array = registro.get("sun", [])
		ok(vector.size() == 3 and float(registro.get("sunIrradiance", -1.0)) >= 0.0,
			"metadatos de luz completos: %s" % clave)
		if vector.size() == 3:
			var direccion := Vector3(float(vector[0]), float(vector[1]), float(vector[2]))
			ok(direccion.length() > 0.8 and direccion.length() < 1.2, "dirección solar normalizada: %s" % clave)

	ok(PerfilEntornoPlanetario.seleccionar_clave(-0.4, true) == "night", "noche bajo el horizonte")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.02, true) == "morning", "amanecer cuando el sol asciende")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.02, false) == "dusk_2", "crepúsculo cuando el sol desciende")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.3, true) == "morning", "transición matinal")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.7, true) == "noon", "máxima altura durante el ascenso")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.7, false) == "afternoon", "tarde durante el descenso")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.3, false) == "late_afternoon", "tarde avanzada")
	ok(PerfilEntornoPlanetario.seleccionar_clave(0.1, false) == "sunset", "puesta de sol")

	var entorno := Environment.new()
	var luz := DirectionalLight3D.new()
	var gestor := PerfilEntornoPlanetario.new(catalogo)
	ok(gestor.aplicar(entorno, luz, "morning", 0.25), "se aplica el HDRI matinal")
	ok(entorno.background_mode == Environment.BG_SKY and entorno.sky != null, "el perfil crea el cielo panorámico")
	var cielo := entorno.sky.sky_material as PanoramaSkyMaterial
	ok(cielo != null and cielo.panorama != null, "el panorama HDR se carga como textura")
	ok(entorno.ambient_light_source == Environment.AMBIENT_SOURCE_SKY, "la iluminación ambiental procede del cielo")
	ok(gestor.aplicar(entorno, luz, "night", -0.2), "se cambia al HDRI nocturno sin recrear el sistema")
	ok(luz.light_energy >= 0.0 and luz.light_color != Color.WHITE, "la luz usa el color e irradiancia del perfil")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
