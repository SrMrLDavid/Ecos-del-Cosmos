extends SceneTree
## Protege el contenido activo que debe viajar en el paquete fuente 010A.
## Las carpetas .gdignore y el audio MP3 sin licencia verificada se conservan en GitHub,
## pero no deben entrar en el ZIP de runtime. Los OGG del catálogo sí son dependencias.

var fallos := 0

func ok(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _recoger_archivos(valor: Variant, salida: Array[String]) -> void:
	if valor is Dictionary:
		for clave in valor:
			var dato: Variant = valor[clave]
			if str(clave) == "archivo" and dato is String:
				salida.append(str(dato))
			else:
				_recoger_archivos(dato, salida)
	elif valor is Array:
		for elemento in valor:
			_recoger_archivos(elemento, salida)

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	ok(ResourceLoader.exists("res://escenas/aviso.tscn"), "existe la escena inicial")
	ok(ResourceLoader.exists("res://scripts/simulacion/sim_supervivencia.gd"), "el núcleo de supervivencia se conserva")
	ok(ResourceLoader.exists("res://recursos_planetarios/blue_marble_nasa.webp"), "Blue Marble NASA está en su ruta activa")

	var hdri := DirAccess.open("res://recursos_planetarios/hdri")
	var cantidad_hdri := 0
	if hdri != null:
		for archivo in hdri.get_files():
			if archivo.to_lower().ends_with(".hdr"):
				cantidad_hdri += 1
				ok(ResourceLoader.exists("res://recursos_planetarios/hdri/" + archivo), "HDRI disponible: " + archivo)
	ok(cantidad_hdri == 7, "se conservan los siete perfiles HDRI (%d)" % cantidad_hdri)

	var pbr := DirAccess.open("res://recursos_materiales/arquitectura")
	var cantidad_pbr := 0
	if pbr != null:
		for archivo in pbr.get_files():
			if archivo.to_lower().ends_with(".webp"):
				cantidad_pbr += 1
				ok(ResourceLoader.exists("res://recursos_materiales/arquitectura/" + archivo), "mapa PBR disponible: " + archivo)
	ok(cantidad_pbr == 15, "se conservan los quince mapas PBR (%d)" % cantidad_pbr)

	var texto_sonidos := FileAccess.get_file_as_string("res://datos/sonidos.json")
	var catalogo: Variant = JSON.parse_string(texto_sonidos)
	ok(catalogo is Dictionary, "el catálogo de sonido se puede leer")
	var archivos_sonido: Array[String] = []
	if catalogo is Dictionary:
		_recoger_archivos(catalogo, archivos_sonido)
		for ruta in archivos_sonido:
			ok(not ruta.to_lower().ends_with(".mp3"), "el catálogo activo no depende de MP3: " + ruta)
			ok(ResourceLoader.exists(ruta), "recurso de audio referenciado disponible: " + ruta)
	ok(not archivos_sonido.is_empty(), "el catálogo conserva referencias de audio")

	print("RESULTADO recursos=%d fallos=%d" % [cantidad_hdri + cantidad_pbr + archivos_sonido.size(), fallos])
	quit(1 if fallos > 0 else 0)
