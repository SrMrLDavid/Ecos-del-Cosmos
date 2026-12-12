class_name Universo
extends RefCounted
## Generador determinista: la misma semilla produce siempre el mismo universo.
## Todo se calcula bajo demanda a partir de enteros (galaxia, sistema, planeta), sin guardar nada.

const TIPOS_GALAXIA := ["espiral", "espiral_barrada", "eliptica", "irregular", "anillo", "lenticular"]
const TIPOS_NEBULOSA := ["emision", "reflexion", "oscura", "planetaria", "remanente_supernova"]

var semilla: int

func _init(s: int = 1) -> void:
	semilla = s

func _rng(a: int, b: int = 0, c: int = 0, d: int = 0) -> RandomNumberGenerator:
	var r := RandomNumberGenerator.new()
	r.seed = hash([semilla, a, b, c, d])
	return r

# ---------------------------------------------------------------- galaxias
func galaxia(i: int) -> Dictionary:
	var r := _rng(1, i)
	var tipo: String = TIPOS_GALAXIA[r.randi() % TIPOS_GALAXIA.size()]
	var estrellas_miles := r.randi_range(80, 400)
	var radio_kal := r.randf_range(15.0, 60.0) # miles de años luz
	if tipo == "eliptica": radio_kal *= 0.8
	var brazos := 0
	if tipo == "espiral" or tipo == "espiral_barrada":
		brazos = r.randi_range(2, 5)
	return {
		"indice": i, "nombre": nombre(r, "G"), "tipo": tipo, "brazos": brazos,
		"estrellas_miles_de_millones": estrellas_miles, "radio_miles_al": radio_kal,
		"agujero_negro_central_msol": pow(10.0, r.randf_range(5.5, 9.5)),
		"semilla_local": r.randi(),
	}

## Posiciones de estrellas para dibujar una galaxia (no son todas, solo una muestra visual).
func muestra_galaxia(g: Dictionary, n: int) -> Array:
	var r := RandomNumberGenerator.new()
	r.seed = g["semilla_local"]
	var out: Array = []
	var tipo: String = g["tipo"]
	var brazos: int = g["brazos"]
	for k in n:
		var p := Vector3.ZERO
		var col := Color(0.85, 0.9, 1.0)
		match tipo:
			"espiral", "espiral_barrada":
				var d := pow(r.randf(), 0.6)
				var arm := r.randi() % brazos
				var ang := d * 7.0 + TAU * float(arm) / float(brazos) + r.randfn(0.0, 0.25 / (0.3 + d))
				if tipo == "espiral_barrada" and d < 0.25:
					ang = 0.0 if r.randf() < 0.5 else PI
					p = Vector3(cos(ang), 0.0, sin(ang)) * (d * 4.0 * r.randf_range(-1.0, 1.0)) + Vector3(r.randfn(0, 0.02), 0, r.randfn(0, 0.02))
				else:
					p = Vector3(cos(ang), 0.0, sin(ang)) * d
				p.y = r.randfn(0.0, 0.025 * (1.1 - d))
				col = Color(0.55, 0.65, 1.0).lerp(Color(1.0, 0.85, 0.6), 1.0 - d)
			"eliptica":
				p = Vector3(r.randfn(0, 0.32), r.randfn(0, 0.2), r.randfn(0, 0.26))
				col = Color(1.0, 0.82, 0.6)
			"lenticular":
				p = Vector3(r.randfn(0, 0.35), r.randfn(0, 0.05), r.randfn(0, 0.35))
				col = Color(1.0, 0.88, 0.7)
			"anillo":
				var a := r.randf() * TAU
				var rr := 0.7 + r.randfn(0.0, 0.06)
				if r.randf() < 0.15: rr = r.randf() * 0.15
				p = Vector3(cos(a) * rr, r.randfn(0, 0.02), sin(a) * rr)
				col = Color(0.6, 0.75, 1.0) if rr > 0.4 else Color(1.0, 0.85, 0.6)
			_:
				var cx := float(r.randi() % 5) * 1.7
				var rg2 := RandomNumberGenerator.new()
				rg2.seed = g["semilla_local"] + int(cx * 100.0)
				var c := Vector3(rg2.randfn(0, 0.4), rg2.randfn(0, 0.1), rg2.randfn(0, 0.4))
				p = c + Vector3(r.randfn(0, 0.16), r.randfn(0, 0.08), r.randfn(0, 0.16))
				col = Color(0.75, 0.85, 1.0)
		out.append({"pos": p, "color": col})
	return out

func nebulosas_de_galaxia(g: Dictionary, n: int) -> Array:
	var r := RandomNumberGenerator.new()
	r.seed = g["semilla_local"] + 77
	var out: Array = []
	for k in n:
		var tipo: String = TIPOS_NEBULOSA[r.randi() % TIPOS_NEBULOSA.size()]
		var col := Color.WHITE
		match tipo:
			"emision": col = Color(1.0, 0.25, 0.4)
			"reflexion": col = Color(0.35, 0.6, 1.0)
			"oscura": col = Color(0.02, 0.02, 0.03)
			"planetaria": col = Color(0.3, 1.0, 0.75)
			_: col = Color(1.0, 0.6, 0.2)
		var a := r.randf() * TAU
		var d := pow(r.randf(), 0.7)
		out.append({"tipo": tipo, "color": col, "pos": Vector3(cos(a) * d, r.randfn(0, 0.03), sin(a) * d), "tam": r.randf_range(0.05, 0.16)})
	return out

# ---------------------------------------------------------------- sistemas
func estrella(g: int, s: int) -> Dictionary:
	var r := _rng(2, g, s)
	var u := r.randf()
	# Función de masas inicial simplificada: abundan las enanas rojas.
	var masa: float
	if u < 0.72: masa = r.randf_range(0.1, 0.5)
	elif u < 0.86: masa = r.randf_range(0.5, 0.8)
	elif u < 0.94: masa = r.randf_range(0.8, 1.2)
	elif u < 0.98: masa = r.randf_range(1.2, 3.0)
	else: masa = r.randf_range(3.0, 40.0)
	var etapa := "secuencia_principal"
	var v := r.randf()
	if v < 0.04: etapa = "gigante_roja"
	elif v < 0.08: etapa = "enana_blanca"
	elif v < 0.095: etapa = "estrella_de_neutrones"
	elif v < 0.10: etapa = "agujero_negro_estelar"
	var luz := Ciencia.luminosidad(masa)
	var temp := Ciencia.temperatura_estelar(masa)
	var radio := Ciencia.radio_estelar(masa)
	var color := Ciencia.color_estelar(temp)
	match etapa:
		"gigante_roja":
			radio *= 40.0; luz *= 200.0; temp = 3800.0; color = Color(1.0, 0.45, 0.25)
		"enana_blanca":
			masa = r.randf_range(0.5, 1.3); radio = 0.009; luz = 0.003; temp = 12000.0; color = Color(0.85, 0.92, 1.0)
		"estrella_de_neutrones":
			masa = r.randf_range(1.4, 2.1); radio = 0.000015; luz = 0.0001; temp = 600000.0; color = Color(0.7, 0.85, 1.0)
		"agujero_negro_estelar":
			masa = r.randf_range(5.0, 30.0); radio = Ciencia.radio_schwarzschild_km(masa) / 695700.0; luz = 0.0; temp = 0.0; color = Color.BLACK
	return {
		"galaxia": g, "indice": s, "masa_msol": masa, "luminosidad_lsol": luz, "temperatura_k": temp,
		"radio_rsol": radio, "clase": Ciencia.clase_espectral(temp) if etapa == "secuencia_principal" else "-",
		"etapa": etapa, "color": color, "vida_ms_gigaanios": Ciencia.vida_secuencia_principal_gigayears(masa),
	}

func sistema(g: int, s: int) -> Dictionary:
	var r := _rng(3, g, s)
	var e := estrella(g, s)
	var planetas: Array = []
	var n := 0
	if e["etapa"] == "agujero_negro_estelar": n = r.randi_range(0, 2)
	elif e["etapa"] == "estrella_de_neutrones": n = r.randi_range(0, 3)
	else: n = r.randi_range(0, 9)
	var a := r.randf_range(0.05, 0.4) * maxf(sqrt(e["luminosidad_lsol"]), 0.2)
	for k in n:
		planetas.append(planeta(g, s, k, e, a))
		a *= r.randf_range(1.4, 2.1)
	return {"estrella": e, "planetas": planetas, "nombre": nombre(r, "S"),
		"cinturon_asteroides": r.randf() < 0.45, "estrella_compañera": r.randf() < 0.4}

func planeta(g: int, s: int, k: int, e: Dictionary, a_ua: float) -> Dictionary:
	var r := _rng(4, g, s, k)
	var luz: float = maxf(e["luminosidad_lsol"], 0.0001)
	var frontera_hielo := 2.7 * sqrt(luz)
	var familia := ""
	if a_ua > frontera_hielo and r.randf() < 0.65:
		familia = "gigante_gaseoso" if r.randf() < 0.55 else "gigante_helado"
	else:
		var u := r.randf()
		if u < 0.12: familia = "cuerpo_menor"
		elif u < 0.5: familia = "rocoso"
		elif u < 0.75: familia = "oceanico"
		elif u < 0.9: familia = "helado"
		else: familia = "carbonoso"
	var masa := 0.0
	var radio := 0.0
	match familia:
		"gigante_gaseoso":
			masa = pow(10.0, r.randf_range(1.3, 3.0)); radio = Ciencia.radio_de_masa_gaseoso(masa)
		"gigante_helado":
			masa = pow(10.0, r.randf_range(0.9, 1.4)); radio = 3.5 * pow(masa / 15.0, 0.3)
		"cuerpo_menor":
			masa = pow(10.0, r.randf_range(-8.0, -5.0)); radio = Ciencia.radio_de_masa_rocoso(masa)
		_:
			masa = pow(10.0, r.randf_range(-3.0, 1.0)); radio = Ciencia.radio_de_masa_rocoso(masa)
	var albedo := r.randf_range(0.1, 0.55)
	var temp := Ciencia.temperatura_equilibrio(luz, a_ua, albedo)
	var zh := Ciencia.zona_habitable(luz)
	var periodo_rot := r.randf_range(6.0, 60.0)
	if familia.begins_with("gigante"): periodo_rot = r.randf_range(8.0, 20.0)
	var forma := forma_de(r, radio, periodo_rot, masa, familia)
	var lunas := r.randi_range(0, 4)
	if familia.begins_with("gigante"): lunas = r.randi_range(2, 14)
	elif radio < 0.3: lunas = r.randi_range(0, 1)
	return {
		"indice": k, "nombre": nombre(r, "P"), "familia": familia, "forma": forma,
		"masa_tierras": masa, "radio_tierras": radio, "gravedad_g": Ciencia.gravedad_g(masa, radio),
		"escape_kms": Ciencia.velocidad_escape_kms(masa, radio), "distancia_ua": a_ua,
		"periodo_orbital_anios": Ciencia.periodo_orbital_anios(a_ua, maxf(e["masa_msol"], 0.05)),
		"temperatura_k": temp, "en_zona_habitable": a_ua >= zh.x and a_ua <= zh.y,
		"albedo": albedo, "rotacion_horas": periodo_rot, "lunas": lunas,
		"anillos": familia.begins_with("gigante") and r.randf() < 0.4,
		"atmosfera": atmosfera_de(r, masa, temp, familia),
	}

## Forma del planeta. Reglas reales: lo pequeño es irregular, lo que gira rápido se achata.
## Las formas cúbica y toroidal son ficticias (materiales cristalinos o megaestructuras) y muy raras.
func forma_de(r: RandomNumberGenerator, radio: float, rot_h: float, _masa: float, familia: String) -> String:
	if radio < Ciencia.RADIO_MINIMO_REDONDO:
		return "irregular"
	var u := r.randf()
	if u < 0.004 and not familia.begins_with("gigante"): return "cubico_cristalino"
	if u < 0.006 and not familia.begins_with("gigante"): return "toroidal_ficticio"
	if u < 0.012: return "cuerpo_binario_de_contacto"
	if rot_h < 10.0 or familia.begins_with("gigante"): return "esferoide_oblato"
	if u < 0.04 and radio < 0.3: return "elipsoide"
	return "esfera"

func atmosfera_de(r: RandomNumberGenerator, masa: float, temp: float, familia: String) -> String:
	if familia.begins_with("gigante"): return "hidrogeno_helio"
	if masa < 0.05: return "ninguna"
	var u := r.randf()
	if temp > 700.0: return "ninguna" if u < 0.6 else "co2_densa"
	if u < 0.3: return "ninguna"
	if u < 0.5: return "co2"
	if temp > 230.0 and temp < 330.0 and u < 0.8: return "nitrogeno_oxigeno"
	if u < 0.7: return "nitrogeno"
	if u < 0.85: return "metano_nitrogeno"
	return "vapor_amoniaco"

# ---------------------------------------------------------------- nombres
func nombre(r: RandomNumberGenerator, pref: String) -> String:
	var silabas := ["ka","ro","vel","mi","ra","tor","an","el","zu","li","sa","dro","ne","ith","or","ae","qui","bel","om","yra"]
	var n := r.randi_range(2, 3)
	var s := ""
	for i in n: s += silabas[r.randi() % silabas.size()]
	return pref + "-" + s.capitalize() + "-" + str(r.randi_range(1, 99))

## Formación del mundo por colisiones de protoplanetas (hipótesis del gran impacto, generalizada).
## El cuerpo mayor recibe n-1 impactores; los escombros de cada choque pueden formar lunas.
## Más choques y más masa implican más escombros y más lunas probables (de 0 a 8).
func formacion_mundo(g: int, s: int, k: int) -> Dictionary:
	var r := _rng(5, g, s, k)
	var u := r.randf()
	var n := 2
	if u > 0.45: n = 3
	if u > 0.75: n = 4
	if u > 0.90: n = 5
	var masas: Array = [1.0]
	var escombros := 0.0
	for i in n - 1:
		var m := r.randf_range(0.08, 0.7)
		masas.append(m)
		var oblicuidad := r.randf_range(0.2, 1.0) # los impactos rasantes dejan más escombros
		escombros += 0.06 * minf(m, 1.0) * oblicuidad
	var lunas := clampi(int(round(r.randfn(escombros * 45.0, 1.0))), 0, 8)
	var lista: Array = []
	for i in lunas:
		lista.append({"radio_rel": r.randf_range(0.06, 0.28) if i > 0 else r.randf_range(0.18, 0.32), "orbita_rel": 2.0 + float(i) * r.randf_range(0.7, 1.1), "sentido": 1.0 if r.randf() < 0.9 else -1.0})
	return {"cuerpos": n, "masas": masas, "escombros": escombros, "lunas": lunas, "datos_lunas": lista}

## Primer sistema habitable para empezar una partida. `desde` desplaza la búsqueda: cada partida usa uno distinto.
func buscar_mundo_inicial(g: int, intentos: int = 4000, desde: int = 0) -> Dictionary:
	for s in range(desde, desde + intentos):
		var sis := sistema(g, s)
		if sis["estrella"]["etapa"] != "secuencia_principal": continue
		if sis["estrella"]["masa_msol"] < 0.6 or sis["estrella"]["masa_msol"] > 1.3: continue
		for p in sis["planetas"]:
			if p["en_zona_habitable"] and p["familia"] in ["rocoso", "oceanico"] and p["forma"] != "irregular" and p["gravedad_g"] > 0.4 and p["gravedad_g"] < 2.0 and p["atmosfera"] == "nitrogeno_oxigeno" and p["temperatura_k"] > 230.0 and p["temperatura_k"] < 320.0:
				return {"galaxia": g, "sistema": s, "planeta": p["indice"], "datos_sistema": sis}
	return {}

## Dónde pudo empezar la vida en este mundo. Basado en hipótesis reales de abiogénesis:
## chimeneas hidrotermales (fondos marinos), pozas de marea o termales (charcos con ciclos), océano bajo hielo.
## "gotas_atmosfericas" es una variante ficticia para mundos sin agua líquida estable.
func entorno_origen(p: Dictionary, lunas: int) -> Dictionary:
	var fam: String = p["familia"]
	var tipo := "gotas_atmosfericas"
	if fam == "oceanico": tipo = "fumarola_hidrotermal"
	elif fam == "helado": tipo = "oceano_bajo_hielo"
	elif fam == "rocoso":
		tipo = "poza_de_marea" if lunas > 0 else "poza_termal"
	var textos := {
		"fumarola_hidrotermal": ["Una chimenea hidrotermal en el fondo del océano", "El agua caliente cargada de minerales sale del suelo y crea gradientes de energía y química: una de las hipótesis más sólidas para el origen de la vida."],
		"poza_de_marea": ["Una poza de marea en la costa", "Las lunas de este mundo suben y bajan el agua; los charcos se secan y se llenan una y otra vez y concentran las moléculas orgánicas."],
		"poza_termal": ["Una poza termal junto a un volcán", "Sin lunas que muevan las mareas, el calor de la tierra mantiene charcos tibios donde las moléculas se concentran."],
		"oceano_bajo_hielo": ["Un océano oculto bajo el hielo", "La superficie está helada, pero abajo hay agua líquida y una grieta caliente donde puede surgir la química de la vida."],
		"gotas_atmosfericas": ["Gotas suspendidas en una atmósfera tormentosa", "Variante ficticia: sin agua estable, las moléculas se reúnen dentro de gotas de aerosol golpeadas por rayos."],
	}
	return {"tipo": tipo, "titulo": textos[tipo][0], "razon": textos[tipo][1]}
