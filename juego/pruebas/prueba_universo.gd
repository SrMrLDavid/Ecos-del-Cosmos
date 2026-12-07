extends SceneTree

var fallos := 0

func _check(ok: bool, msg: String) -> void:
	if ok: print("OK   ", msg)
	else:
		print("FALLA ", msg); fallos += 1

func _init() -> void:
	var u1 := Universo.new(42)
	var u2 := Universo.new(42)
	var u3 := Universo.new(43)
	_check(u1.galaxia(5) == u2.galaxia(5), "misma semilla, misma galaxia")
	_check(u1.sistema(2, 10) == u2.sistema(2, 10), "misma semilla, mismo sistema")
	_check(u1.galaxia(5) != u3.galaxia(5), "semilla distinta, galaxia distinta")
	# Ciencia: valores conocidos
	_check(absf(Ciencia.luminosidad(1.0) - 1.0) < 0.01, "luminosidad del Sol = 1")
	_check(absf(Ciencia.temperatura_equilibrio(1.0, 1.0, 0.3) - 254.0) < 4.0, "temperatura de equilibrio de la Tierra ~254 K")
	_check(absf(Ciencia.periodo_orbital_anios(1.0, 1.0) - 1.0) < 0.001, "periodo orbital de la Tierra = 1 año")
	_check(absf(Ciencia.gravedad_g(1.0, 1.0) - 1.0) < 0.001, "gravedad terrestre = 1 g")
	_check(absf(Ciencia.radio_schwarzschild_km(1.0) - 2.953) < 0.01, "radio de Schwarzschild del Sol")
	_check(Ciencia.clase_espectral(5772.0) == "G", "el Sol es clase G")
	var zh := Ciencia.zona_habitable(1.0)
	_check(zh.x > 0.85 and zh.x < 1.05 and zh.y > 1.2 and zh.y < 1.5, "zona habitable solar ~0.95-1.37 UA")
	# Muestra de universo: validez de datos
	var formas := {}
	var familias := {}
	var etapas := {}
	var validos := true
	var n_hab := 0
	for g in 6:
		var gal := u1.galaxia(g)
		validos = validos and gal["estrellas_miles_de_millones"] > 0
		for s in 300:
			var sis := u1.sistema(g, s)
			etapas[sis["estrella"]["etapa"]] = etapas.get(sis["estrella"]["etapa"], 0) + 1
			var prev := 0.0
			for p in sis["planetas"]:
				formas[p["forma"]] = formas.get(p["forma"], 0) + 1
				familias[p["familia"]] = familias.get(p["familia"], 0) + 1
				validos = validos and p["masa_tierras"] > 0.0 and p["radio_tierras"] > 0.0 and p["distancia_ua"] > prev and p["temperatura_k"] > 0.0 and is_finite(p["gravedad_g"])
				prev = p["distancia_ua"]
				if p["en_zona_habitable"] and p["familia"] in ["rocoso", "oceanico"]: n_hab += 1
	_check(validos, "todos los planetas generados tienen valores físicos válidos y órbitas ordenadas")
	print("Formas: ", formas)
	print("Familias: ", familias)
	print("Etapas estelares: ", etapas)
	_check(formas.has("esfera") and formas["esfera"] > 10 * formas.get("cubico_cristalino", 0), "las esferas dominan y los cubos son raros")
	_check(formas.has("irregular"), "aparecen cuerpos pequeños irregulares")
	_check(n_hab > 0, "hay mundos rocosos u oceánicos en zona habitable (%d)" % n_hab)
	var muestra := u1.muestra_galaxia(u1.galaxia(1), 500)
	_check(muestra.size() == 500, "muestra de galaxia con 500 estrellas")
	for tipo in Universo.TIPOS_GALAXIA:
		var gx := {"tipo": tipo, "brazos": 3, "semilla_local": 7}
		_check(u1.muestra_galaxia(gx, 50).size() == 50, "muestra para galaxia tipo " + tipo)
	var m := u1.buscar_mundo_inicial(0)
	_check(not m.is_empty(), "se encuentra un mundo inicial habitable: " + str(m.get("sistema", -1)))
	if not m.is_empty():
		var p: Dictionary = m["datos_sistema"]["planetas"][m["planeta"]]
		print("Mundo inicial: ", p["nombre"], " familia=", p["familia"], " forma=", p["forma"], " g=", snappedf(p["gravedad_g"], 0.01), " T=", snappedf(p["temperatura_k"], 1.0), " atm=", p["atmosfera"])
	# Formación del mundo por colisiones
	var f1 := u1.formacion_mundo(0, 12, 3)
	_check(f1 == u2.formacion_mundo(0, 12, 3), "la formación del mundo es determinista")
	var ok_f := true
	var cuerpos := {}
	var lunas_tot := {}
	for s in 400:
		var f := u1.formacion_mundo(0, s, 1)
		cuerpos[f["cuerpos"]] = cuerpos.get(f["cuerpos"], 0) + 1
		lunas_tot[f["lunas"]] = lunas_tot.get(f["lunas"], 0) + 1
		ok_f = ok_f and f["cuerpos"] >= 2 and f["cuerpos"] <= 5 and f["lunas"] >= 0 and f["lunas"] <= 8 and f["datos_lunas"].size() == f["lunas"] and f["masas"].size() == f["cuerpos"]
	_check(ok_f, "formación válida: 2-5 cuerpos, 0-8 lunas, datos coherentes")
	print("Cuerpos por mundo: ", cuerpos, " Lunas: ", lunas_tot)
	_check(cuerpos.has(2) and cuerpos.has(5), "ocurren choques de 2 y de 5 cuerpos")
	_check(lunas_tot.size() >= 4, "hay variedad en el número de lunas")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
