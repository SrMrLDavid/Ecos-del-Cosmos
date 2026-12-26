extends SceneTree
## ORIGIN001-E005: Persistencia. Ranuras, escritura segura, corte a medio escribir, suma de comprobación,
## migración, exportar/importar. Todo en una carpeta temporal: nunca toca las partidas reales.
## Solo PC headless: no prueba cortes reales de energía ni almacenamiento de un teléfono.
var fallos := 0
const TMP := "user://prueba_persistencia/"
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _txt(ruta: String, contenido: String) -> void:
	var f := FileAccess.open(ruta, FileAccess.WRITE); f.store_string(contenido); f.close()

func _limpiar() -> void:
	var da := DirAccess.open(TMP)
	if da != null:
		for f in da.get_files(): da.remove(f)
	DirAccess.remove_absolute(TMP)

func _datos(sem: int, seg := 10.0) -> Dictionary:
	return {"version": Partida.VERSION, "semilla": sem, "etapa": "protocelula", "completadas": [], "pulsos": 3, "mejoras": ["flagelo"], "adn": 5, "macro": [0.1, 0.2, 0.3], "segundos": seg}

func _init() -> void:
	var carpeta0 := Partidas.carpeta
	_limpiar()
	Partidas.carpeta = TMP; Partidas.preparado = false; Partidas.activa = 1
	Partidas.preparar()
	# ---------------- ranuras básicas
	ok(Partidas.listar().size() == 3 and Partidas.listar().all(func(e): return e["estado"] == "vacia"), "arranque limpio: 3 ranuras vacías")
	ok(Partidas.primera_libre() == 1 and Partidas.mas_reciente() == -1, "sin partidas: primera libre = 1, ninguna reciente")
	ok(Partidas.escribir(2, _datos(222, 33.0)) and Partidas.leer(2)["estado"] == "ok" and int(Partidas.leer(2)["datos"]["semilla"]) == 222, "escribir y leer la ranura 2")
	ok(Partidas.leer(1)["estado"] == "vacia" and Partidas.leer(3)["estado"] == "vacia", "las otras ranuras siguen vacías")
	ok(Partidas.primera_libre() == 1, "la primera libre sigue siendo la 1 aunque la 2 esté ocupada")
	ok(not Partidas.escribir(0, _datos(1)) and not Partidas.escribir(4, _datos(1)) and Partidas.leer(9)["estado"] == "vacia", "ranuras fuera de 1-3 se rechazan sin romper nada")
	var l := Partidas.listar()
	ok(l[1]["estado"] == "ok" and is_equal_approx(l[1]["segundos"], 33.0) and l[1]["semilla"] == 222 and l[1]["guardado"] > 0, "listar() resume etapa, tiempo, semilla y fecha")
	# ---------------- copia de respaldo y rotación
	Partidas.escribir(2, _datos(223))
	ok(FileAccess.file_exists(Partidas.ruta_copia(2)), "al sobrescribir queda la anterior como .bak")
	ok(int(Partidas.interpretar(FileAccess.get_file_as_string(Partidas.ruta_copia(2)))["datos"]["semilla"]) == 222, "la copia contiene la versión anterior (222), la principal la nueva (223)")
	ok(not FileAccess.file_exists(Partidas.ruta_tmp(2)), "no se deja archivo temporal tras guardar")
	# ---------------- corte a medio escribir / corrupción
	var buena := FileAccess.get_file_as_string(Partidas.ruta(2))
	_txt(Partidas.ruta(2), buena.substr(0, buena.length() / 2))                         # corte a la mitad
	var r := Partidas.leer(2)
	ok(r["estado"] == "copia" and int(r["datos"]["semilla"]) == 222, "archivo cortado a la mitad: se recupera la copia (222), estado 'copia'")
	_txt(Partidas.ruta(2), buena.replace("223", "999"))                                 # JSON válido pero alterado
	ok(Partidas.interpretar(FileAccess.get_file_as_string(Partidas.ruta(2)))["error"] == "suma", "alteración silenciosa: JSON válido pero la suma no coincide")
	ok(Partidas.leer(2)["estado"] == "copia", "...y se rechaza, usando la copia")
	_txt(Partidas.ruta(2), ""); ok(Partidas.leer(2)["estado"] == "copia", "archivo vacío (0 bytes): se usa la copia")
	_txt(Partidas.ruta_copia(2), "basura"); ok(Partidas.leer(2)["estado"] == "danada" and Partidas.leer(2)["datos"].is_empty(), "principal y copia malos: 'danada', sin datos inventados")
	ok(not Partidas.usable(2) and Partidas.mas_reciente() == -1, "una ranura dañada no cuenta como continuable")
	# un guardado nuevo sobre una principal dañada no destruye una copia sana
	Partidas.escribir(3, _datos(300)); Partidas.escribir(3, _datos(301))
	_txt(Partidas.ruta(3), "{roto")
	ok(Partidas.escribir(3, _datos(302)) and int(Partidas.leer(3)["datos"]["semilla"]) == 302, "guardar sobre una principal rota funciona")
	ok(int(Partidas.interpretar(FileAccess.get_file_as_string(Partidas.ruta_copia(3)))["datos"]["semilla"]) == 300, "...y la copia sana (300) NO se pisa con basura")
	# .tmp huérfano de un corte anterior
	_txt(Partidas.ruta_tmp(3), "restos de un corte")
	ok(Partidas.escribir(3, _datos(303)) and not FileAccess.file_exists(Partidas.ruta_tmp(3)) and int(Partidas.leer(3)["datos"]["semilla"]) == 303, "un .tmp huérfano no estorba al siguiente guardado")
	# interpretar: casos límite
	ok(Partidas.interpretar("")["error"] == "vacio" and Partidas.interpretar("[1,2]")["error"] == "ilegible" and Partidas.interpretar("{\"datos\":{}}")["error"] == "sin_suma", "interpretar(): vacío, no-objeto y sin suma")
	ok(Partidas.interpretar(JSON.stringify({"formato": 99, "suma": "x", "datos": {}}))["error"] == "futuro", "interpretar(): un formato más nuevo se reconoce como 'futuro'")
	_txt(Partidas.ruta(1), JSON.stringify({"formato": 99, "suma": "x", "datos": {}}))
	ok(Partidas.leer(1)["estado"] == "futura", "una ranura de un formato más nuevo se marca 'futura' (no se borra ni se pisa sin avisar)")
	Partidas.borrar(1)
	# ---------------- flotantes: la suma sobrevive a la ida y vuelta
	var dd := _datos(5, 123.456789012345); dd["macro"] = [1.0 / 3.0, 2.0 / 3.0, 1e-9]
	Partidas.escribir(1, dd)
	ok(Partidas.leer(1)["estado"] == "ok" and is_equal_approx(Partidas.leer(1)["datos"]["macro"][0], 1.0 / 3.0), "decimales largos: la suma de comprobación sobrevive a guardar y leer")
	# ---------------- Partida: ranuras y migración
	Partidas.borrar(1); Partidas.borrar(2); Partidas.borrar(3); Partidas.activa = 1
	var sem0 := Partida.semilla
	Partida.nueva(); var s1 := Partida.semilla
	ok(Partidas.activa == 1 and Partidas.leer(1)["estado"] == "ok", "nueva(): usa la primera ranura libre (1)")
	Partida.nueva(); var s2 := Partida.semilla
	ok(Partidas.activa == 2 and int(Partidas.leer(1)["datos"]["semilla"]) == s1 and int(Partidas.leer(2)["datos"]["semilla"]) == s2, "segunda nueva(): usa la ranura 2 SIN pisar la 1")
	Partida.nueva()
	ok(Partidas.activa == 3, "tercera nueva(): ranura 3")
	ok(Partida.nueva_pisa(), "con las 3 ocupadas, una partida nueva pisaría una: nueva_pisa() = true")
	Partidas.borrar(2)
	ok(not Partida.nueva_pisa(), "con una ranura libre, nueva_pisa() = false")
	Partida.semilla = 0
	ok(Partida.cargar(1) and Partida.semilla == s1 and Partidas.activa == 1, "cargar(1): carga esa ranura y la deja activa")
	Partidas.escribir(1, {"version": 99, "semilla": 5, "etapa": "protocelula"})
	Partida.semilla = 0
	ok(Partida.cargar(1) and Partida.semilla != 5, "ranura de una versión de partida más nueva: se salta y carga otra ranura legible")
	Partidas.borrar(3); Partidas.borrar(1)
	ok(not Partida.cargar() and not Partida.hay_guardada(), "sin ranuras legibles: cargar() = false y hay_guardada() = false")
	# migración v1 → v2 y futuro
	var v1 := Partida.migrar({"version": 1, "semilla": 9, "etapa": "origen_completo", "pulsos": 4})
	ok(int(v1["version"]) == 2 and v1["etapa"] == "protocelula" and v1["completadas"] == ["protocelula"] and v1["pulsos"] == 4, "migrar(): v1 → v2 (etapa y completadas)")
	ok(Partida.migrar({"semilla": 9})["version"] == 2, "migrar(): sin campo versión se trata como v1")
	ok(int(Partida.migrar({"version": 99, "semilla": 9})["version"]) == 99, "migrar(): una versión futura se deja tal cual, sin inventar")
	# partida de una versión vieja guardada en una ranura se carga migrada
	Partidas.escribir(1, {"version": 1, "semilla": 77, "etapa": "origen", "pulsos": 1})
	ok(Partida.cargar(1) and Partida.semilla == 77 and Partida.completadas == [] and Partida.etapa == "protocelula", "una ranura en formato v1 se carga ya migrada")
	# ---------------- migrar la partida única anterior
	Partidas.borrar(1)
	var leg0 := FileAccess.file_exists(Partidas.LEGADA)
	ok(not leg0, "(precondición) no hay partida anterior real en user://: la prueba no toca nada real" if not leg0 else "AVISO: hay una partida anterior real; se omite la prueba de migración")
	if not leg0:
		_txt(Partidas.LEGADA, JSON.stringify({"version": 2, "semilla": 55, "etapa": "protocelula", "completadas": [], "pulsos": 1}))
		Partidas.preparado = false; Partidas.preparar()
		ok(Partidas.leer(1)["estado"] == "ok" and int(Partidas.leer(1)["datos"]["semilla"]) == 55, "partida anterior (user://partida.json) pasa a la ranura 1")
		ok(not FileAccess.file_exists(Partidas.LEGADA) and FileAccess.file_exists(Partidas.LEGADA + ".migrada"), "...y el archivo viejo se RENOMBRA (.migrada), no se borra")
		Partidas.borrar(1); Partidas.preparado = false; Partidas.preparar()
		ok(Partidas.leer(1)["estado"] == "vacia", "borrar la ranura 1 no hace reaparecer la partida vieja")
		DirAccess.remove_absolute(Partidas.LEGADA + ".migrada")
	# ---------------- exportar / importar
	Partidas.escribir(2, _datos(2024, 77.0))
	var cod := Partidas.exportar(2)
	ok(cod.begins_with("ECOS1:") and cod.length() < 700 and not cod.contains("\n") and not cod.contains(" "), "exportar(): una línea de texto copiable y corta (%d caracteres)" % cod.length())
	ok(Partidas.exportar(1) == "", "exportar() de una ranura vacía = texto vacío")
	var i := Partidas.importar(cod, 3)
	ok(i["ok"] and int(Partidas.leer(3)["datos"]["semilla"]) == 2024 and is_equal_approx(Partidas.leer(3)["datos"]["segundos"], 77.0), "importar(): la partida llega idéntica a otra ranura")
	Partidas.escribir(1, _datos(11))   # ranura 1 ocupada
	ok(Partidas.importar("  " + cod + "\n", 1)["error"] == "ocupada" and Partidas.leer(1)["estado"] == "ok", "importar(): sobre una ranura ocupada NO la reemplaza sin confirmación (error 'ocupada')")
	ok(Partidas.importar("  " + cod + "\n", 1, true)["ok"], "importar(): con confirmación (reemplazar=true) funciona y tolera espacios y salto de línea al pegar")
	ok(Partidas.importar(cod, 7)["error"] == "ranura", "importar(): ranura inválida se rechaza")
	ok(not Partidas.importar("hola", 1)["ok"] and Partidas.importar("hola", 1)["error"] == "formato", "importar(): texto cualquiera = error 'formato'")
	ok(not Partidas.importar("ECOS1:@@@", 1)["ok"], "importar(): base64 inválido se rechaza")
	var bomba := PackedByteArray(); bomba.resize(10_000_000)
	ok(not Partidas.importar("ECOS1:" + Marshalls.raw_to_base64(bomba.compress(FileAccess.COMPRESSION_DEFLATE)), 1)["ok"], "importar(): una «bomba» de 10 MB descomprimidos se rechaza sin agotar memoria")
	ok(not Partidas.importar("ECOS1:" + cod.trim_prefix("ECOS1:").substr(0, 20), 1)["ok"], "importar(): código cortado a medias se rechaza")
	var trozo := Marshalls.raw_to_base64(JSON.stringify({"formato": 1, "suma": "falsa", "datos": {"semilla": 1}}).to_utf8_buffer().compress(FileAccess.COMPRESSION_DEFLATE))
	ok(Partidas.importar("ECOS1:" + trozo, 1)["error"] == "suma", "importar(): contenido con suma falsa se rechaza")
	ok(Partidas.leer(1)["estado"] != "danada", "una importación rechazada no deja la ranura destino dañada")
	var fut := _datos(8); fut["version"] = 99
	var env_fut := Partidas.envolver(fut).to_utf8_buffer()
	var cod_fut := "ECOS1:" + Marshalls.raw_to_base64(env_fut.compress(FileAccess.COMPRESSION_DEFLATE))
	ok(Partidas.importar(cod_fut, 1)["error"] == "futuro", "importar(): una partida de una versión más nueva se rechaza con aviso 'futuro'")
	# ---------------- guardar_ahora y recolector
	Partidas.activa = 1; Partida.semilla = 31337; Partida.pulsos = 0
	ok(not Partida.guardar_ahora(), "guardar_ahora() sin escena en juego no guarda (menú, carga)")
	var caja := {"n": 0}
	Partida.recolector = func(): caja["n"] += 1; Partida.pulsos = 42
	ok(Partida.guardar_ahora() and caja["n"] == 1 and int(Partidas.leer(1)["datos"]["pulsos"]) == 42, "guardar_ahora() con escena: recoge el estado vivo (42 pulsos) y guarda")
	Partida.recolector = Callable()
	# ---------------- hallazgos de ChatGPT (PR #8): ocupada no es usable; la migración no pierde datos
	for n in range(1, 4): Partidas.borrar(n)
	var FUT := JSON.stringify({"formato": 99, "suma": "x", "datos": {"semilla": 1}})
	for n in range(1, 4): _txt(Partidas.ruta(n), FUT)
	ok(Partida.nueva_pisa() and not Partida.nueva_posible() and Partidas.ranura_para_nueva() == -1, "3 ranuras de formato futuro: nueva_pisa() = true y nueva_posible() = false")
	var antes := FileAccess.get_file_as_string(Partidas.ruta(1))
	ok(not Partida.nueva() and FileAccess.get_file_as_string(Partidas.ruta(1)) == antes and FileAccess.get_file_as_string(Partidas.ruta(2)) == FUT, "nueva() con 3 futuras: devuelve false y NO toca ningún archivo")
	for n in range(1, 4): _txt(Partidas.ruta(n), "{roto")
	ok(Partida.nueva_pisa() and Partida.nueva_posible(), "3 ranuras dañadas: nueva_pisa() = true (pide confirmación) y se puede reemplazar")
	Partidas.activa = 2
	ok(Partidas.ranura_para_nueva() == 2, "con 3 dañadas elige la activa (2)")
	ok(Partida.nueva() and Partidas.activa == 2 and Partidas.leer(2)["estado"] == "ok", "nueva() sobre una dañada la reemplaza")
	ok(FileAccess.file_exists(Partidas.ruta(2) + ".danada") and FileAccess.get_file_as_string(Partidas.ruta(2) + ".danada") == "{roto", "...y lo ilegible se conserva como .danada, no se destruye")
	ok(Partidas.leer(1)["estado"] == "danada" and Partidas.leer(3)["estado"] == "danada", "las otras dos dañadas no se tocaron")
	# mixto: una futura, una dañada, una buena (la activa)
	for n in range(1, 4): Partidas.borrar(n)
	_txt(Partidas.ruta(1), FUT); _txt(Partidas.ruta(2), "{roto"); Partidas.escribir(3, _datos(33)); Partidas.activa = 3
	ok(Partida.nueva_pisa() and Partidas.ranura_para_nueva() == 2, "mezcla futura+dañada+buena: se elige la dañada (2), no la buena ni la futura")
	ok(Partida.nueva() and Partidas.leer(3)["estado"] == "ok" and int(Partidas.leer(3)["datos"]["semilla"]) == 33 and Partidas.leer(1)["estado"] == "futura", "...la buena (33) y la futura quedan intactas")
	# futura + buenas: nunca se pisa la futura
	for n in range(1, 4): Partidas.borrar(n)
	_txt(Partidas.ruta(1), FUT); Partidas.escribir(2, _datos(22)); Partidas.escribir(3, _datos(23)); Partidas.activa = 1
	ok(Partidas.ranura_para_nueva() in [2, 3], "futura(activa)+2 buenas: la nueva no va a la futura")
	# guardar sobre una ranura futura conserva el original (nunca se destruye)
	Partidas.borrar(1); _txt(Partidas.ruta(1), FUT)
	Partidas.escribir(1, _datos(5))
	ok(FileAccess.get_file_as_string(Partidas.ruta(1) + ".danada") == FUT, "escribir() sobre un archivo ilegible/futuro lo conserva como .danada")
	# migración: no pierde datos si falla el disco
	for n in range(1, 4): Partidas.borrar(n)
	if not FileAccess.file_exists(Partidas.LEGADA):
		var LEG := JSON.stringify({"version": 2, "semilla": 66, "etapa": "protocelula", "completadas": [], "pulsos": 1})
		_txt(Partidas.LEGADA, LEG); _txt(Partidas.LEGADA_COPIA, LEG)
		var buena_c := Partidas.carpeta
		Partidas.carpeta = "/proc/no_se_puede_escribir/"; Partidas.preparado = false; Partidas.preparar()
		ok(FileAccess.file_exists(Partidas.LEGADA) and FileAccess.file_exists(Partidas.LEGADA_COPIA) and not FileAccess.file_exists(Partidas.LEGADA + ".migrada"), "migración con el disco no escribible: los archivos viejos se quedan donde estaban, sin renombrar")
		Partidas.carpeta = buena_c; Partidas.preparado = false; Partidas.preparar()
		ok(Partidas.leer(1)["estado"] == "ok" and int(Partidas.leer(1)["datos"]["semilla"]) == 66 and FileAccess.file_exists(Partidas.LEGADA + ".migrada"), "al volver el disco, el siguiente arranque sí migra y recién entonces renombra")
		DirAccess.remove_absolute(Partidas.LEGADA + ".migrada"); DirAccess.remove_absolute(Partidas.LEGADA_COPIA + ".migrada")
		Partidas.borrar(1)
		# ranura 1 dañada + legado válido: el legado va a la siguiente libre, no se pierde
		_txt(Partidas.ruta(1), "{roto"); _txt(Partidas.LEGADA, LEG)
		Partidas.preparado = false; Partidas.preparar()
		ok(Partidas.leer(2)["estado"] == "ok" and int(Partidas.leer(2)["datos"]["semilla"]) == 66 and Partidas.leer(1)["estado"] == "danada", "ranura 1 dañada + partida anterior válida: se migra a la ranura 2 y la 1 no se toca")
		DirAccess.remove_absolute(Partidas.LEGADA + ".migrada")
		# legado ilegible: no se renombra ni se pierde
		for n in range(1, 4): Partidas.borrar(n)
		_txt(Partidas.LEGADA, "{roto")
		Partidas.preparado = false; Partidas.preparar()
		ok(FileAccess.file_exists(Partidas.LEGADA) and Partidas.leer(1)["estado"] == "vacia", "partida anterior ilegible: no se renombra ni se inventa una ranura")
		DirAccess.remove_absolute(Partidas.LEGADA)
		# 3 ranuras llenas + legado: queda intacto
		for n in range(1, 4): Partidas.escribir(n, _datos(70 + n))
		_txt(Partidas.LEGADA, LEG); Partidas.preparado = false; Partidas.preparar()
		ok(FileAccess.file_exists(Partidas.LEGADA) and int(Partidas.leer(1)["datos"]["semilla"]) == 71, "3 ranuras ocupadas + partida anterior: el archivo viejo queda intacto y no pisa nada")
		DirAccess.remove_absolute(Partidas.LEGADA)
	# limpieza
	for n in range(1, 4): Partidas.borrar(n)
	DirAccess.remove_absolute(TMP + "indice.json"); _limpiar()
	Partidas.carpeta = carpeta0; Partidas.preparado = false; Partida.semilla = sem0; Partida.pulsos = 0
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
