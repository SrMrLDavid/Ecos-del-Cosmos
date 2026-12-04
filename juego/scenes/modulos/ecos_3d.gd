extends Node

# Entradas 013 — Ecos 3D, canto por notas, Estatica y crianza.
#
# * Ecos salvajes por planeta (deterministas por semilla; los vinculados no reaparecen).
# * Modo canto (tecla C): las teclas 1-7 son notas. Cerca de un Eco, este responde cantando
#   su patron (los numeros aparecen sobre el). Repetir el patron lo sintoniza.
# * Vinculo -> el Eco te sigue, aporta su capa musical y un bono pasivo (data/ecos.json).
# * Estatica: campo de disonancia por planeta (ruido en pantalla + audio degradado).
#   Se disuelve cantando la "secuencia de sintonia" del planeta.
# * Crianza (tecla H): dos Ecos vinculados -> huevo -> cria con genes mezclados y mutaciones.
#
# Datos portables: especies, patrones, habitats y efectos viven en data/ecos.json.

const RUTA_ECOS := "res://data/ecos.json"
const MAX_SALVAJES: int = 7
const MAX_GRUPO: int = 6
const DIST_CANTO: float = 11.0
const TIEMPO_BUFFER: float = 5.0
const LIMITE_MUNDO: float = 14.5
const DURACION_HUEVO: float = 45.0
const ENFRIAMIENTO_CRIA: float = 90.0

var id_modulo: String = "ecos"
var host = null

var especies: Dictionary = {}
var lista_especies: Array = []
var salvajes: Array = []
var grupo: Array = []
var huevos: Array = []
var descubiertas: Dictionary = {}
var domesticados_por_planeta: Dictionary = {}
var zonas_disueltas: Dictionary = {}

var modo_canto: bool = false
var buffer_notas: Array = []
var tiempo_ultima_nota: float = 0.0
var enfriamiento_cria: float = 0.0
var tiempo: float = 0.0

var nodo_raiz: Node3D = null
var etiqueta_hud: Label = null
var ruido_estatica: FastNoiseLite = null
var semilla_actual: int = 0
var clave_planeta: String = ""
var estatica_base: float = 0.3
var estatica_jugador: float = 0.0
var patron_maestro: Array = []
var temporizador_estatica: float = 0.0
var rect_estatica: ColorRect = null
var material_estatica: ShaderMaterial = null
var pendiente_grupo_restaurado: bool = true

const SHADER_ESTATICA := """
shader_type canvas_item;
uniform float intensidad = 0.0;
float azar(vec2 p) {
	return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}
void fragment() {
	vec2 celda = floor(UV * vec2(320.0, 180.0));
	float n = azar(celda + floor(TIME * 12.0));
	float barrido = 0.5 + 0.5 * sin(UV.y * 500.0 + TIME * 9.0);
	float a = intensidad * (0.08 + 0.26 * n) * (0.55 + 0.45 * barrido);
	COLOR = vec4(vec3(n), a);
}
"""


func iniciar(h) -> void:
	host = h
	cargar_especies()
	nodo_raiz = Node3D.new()
	nodo_raiz.name = "EcosDelMundo"
	host.add_child(nodo_raiz)
	etiqueta_hud = host.call("nuevo_panel_hud", "der_arriba")
	crear_overlay_estatica()
	actualizar_hud()
	print("ECOS: ", lista_especies.size(), " especies cargadas")


func cargar_especies() -> void:
	if not FileAccess.file_exists(RUTA_ECOS):
		push_warning("ECOS: falta " + RUTA_ECOS)
		return
	var archivo := FileAccess.open(RUTA_ECOS, FileAccess.READ)
	if archivo == null:
		return
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if not (contenido is Dictionary):
		push_warning("ECOS: JSON invalido")
		return
	var lista: Variant = (contenido as Dictionary).get("especies", [])
	if lista is Array:
		for esp_var in lista:
			if esp_var is Dictionary:
				var esp: Dictionary = esp_var
				var id_esp: String = str(esp.get("id", ""))
				if id_esp != "":
					especies[id_esp] = esp
					lista_especies.append(esp)


func crear_overlay_estatica() -> void:
	var capa: CanvasLayer = host.get("capa_ui")
	if capa == null:
		return
	rect_estatica = ColorRect.new()
	rect_estatica.name = "SuperposicionEstatica"
	rect_estatica.color = Color(1, 1, 1, 1)
	rect_estatica.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect_estatica.set_anchors_preset(Control.PRESET_FULL_RECT)
	var shader := Shader.new()
	shader.code = SHADER_ESTATICA
	material_estatica = ShaderMaterial.new()
	material_estatica.shader = shader
	material_estatica.set_shader_parameter("intensidad", 0.0)
	rect_estatica.material = material_estatica
	rect_estatica.visible = false
	capa.add_child(rect_estatica)
	capa.move_child(rect_estatica, 0)


# ---------------------------------------------------------------------------
# Eventos del juego
# ---------------------------------------------------------------------------

func on_evento(nombre_evento: String, datos: Dictionary) -> void:
	match nombre_evento:
		"planeta_saliendo":
			limpiar_salvajes()
		"planeta_generado":
			preparar_planeta(int(datos.get("semilla", 0)))
		"tecnologia_desbloqueada":
			refrescar_etiquetas()


func preparar_planeta(semilla: int) -> void:
	semilla_actual = semilla
	clave_planeta = str(semilla)
	estatica_base = 0.15 + float(posmod(semilla, 40)) / 100.0
	ruido_estatica = FastNoiseLite.new()
	ruido_estatica.seed = semilla + 2718
	ruido_estatica.noise_type = FastNoiseLite.TYPE_SIMPLEX
	ruido_estatica.frequency = 0.05
	ruido_estatica.fractal_octaves = 2
	patron_maestro = generar_patron_maestro(semilla)
	buffer_notas.clear()
	limpiar_salvajes()
	generar_salvajes()
	crear_nodos_grupo()
	actualizar_capas_audio()
	print("ECOS: planeta ", semilla, " | Estatica base ", snappedf(estatica_base, 0.01), " | secuencia de sintonia ", patron_como_texto(patron_maestro), " | salvajes ", salvajes.size(), " | grupo ", grupo.size())


func generar_patron_maestro(semilla: int) -> Array:
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla + 777
	var patron: Array = []
	var anterior: int = -1
	while patron.size() < 4:
		var nota: int = rng.randi_range(0, 6)
		if nota == anterior:
			continue
		patron.append(nota)
		anterior = nota
	return patron


func patron_como_texto(patron: Array) -> String:
	var partes: Array[String] = []
	for n in patron:
		partes.append(str(int(n) + 1))
	return "-".join(partes)


# ---------------------------------------------------------------------------
# Generacion y creacion de nodos
# ---------------------------------------------------------------------------

func limpiar_salvajes() -> void:
	for e in salvajes:
		var nodo: Variant = e.get("nodo")
		if nodo != null and is_instance_valid(nodo):
			(nodo as Node).queue_free()
	salvajes.clear()


func indice_en_lista(lista: Array, valor: int) -> bool:
	for v in lista:
		if int(v) == valor:
			return true
	return false


func generar_salvajes() -> void:
	if lista_especies.is_empty():
		return
	var perfil: Dictionary = host.get("perfil_actual")
	var temperatura: float = float(perfil.get("temperatura", 0.0))
	var humedad: float = float(perfil.get("humedad", 0.0))
	var candidatas: Array = []
	for esp_var in lista_especies:
		var esp: Dictionary = esp_var
		var h: Dictionary = esp.get("habitat", {})
		if temperatura >= float(h.get("temp_min", -2.0)) and temperatura <= float(h.get("temp_max", 2.0)) and humedad >= float(h.get("hum_min", -2.0)) and humedad <= float(h.get("hum_max", 2.0)):
			candidatas.append(esp)
	if candidatas.is_empty():
		candidatas = lista_especies.duplicate()
	var peso_total: float = 0.0
	for esp_var in candidatas:
		peso_total += float((esp_var as Dictionary).get("rareza", 1.0))
	var tomados: Array = domesticados_por_planeta.get(clave_planeta, [])
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla_actual + 31337
	for i in range(MAX_SALVAJES):
		var tirada: float = rng.randf() * peso_total
		var elegida: Dictionary = candidatas[0]
		var acumulado: float = 0.0
		for esp_var in candidatas:
			acumulado += float((esp_var as Dictionary).get("rareza", 1.0))
			if tirada <= acumulado:
				elegida = esp_var
				break
		var px: float = 0.0
		var pz: float = 0.0
		for intento in range(6):
			px = rng.randf_range(-12.5, 12.5)
			pz = rng.randf_range(-12.5, 12.5)
			if Vector2(px, pz).length() > 5.0:
				break
		var genes: Dictionary = {"tono": rng.randf_range(-0.04, 0.04), "tamano": rng.randf_range(0.9, 1.15)}
		if indice_en_lista(tomados, i):
			continue
		crear_salvaje(i, elegida, genes, Vector3(px, 0.0, pz))


func color_de_eco(esp: Dictionary, genes: Dictionary) -> Color:
	var base := Color(str(esp.get("color", "#ffffff")))
	var tono: float = wrapf(base.h + float(genes.get("tono", 0.0)), 0.0, 1.0)
	return Color.from_hsv(tono, base.s, base.v)


func crear_nodo_eco(esp: Dictionary, genes: Dictionary, texto: String) -> Dictionary:
	var raiz := Node3D.new()
	var cuerpo := MeshInstance3D.new()
	var tam: float = float(esp.get("tamano", 0.5)) * float(genes.get("tamano", 1.0))
	var forma: String = str(esp.get("forma", "esfera"))
	var malla: Mesh = null
	var altura_cuerpo: float = tam
	match forma:
		"cono":
			var cono := CylinderMesh.new()
			cono.top_radius = 0.0
			cono.bottom_radius = tam * 0.55
			cono.height = tam * 1.3
			cono.radial_segments = 6
			malla = cono
			altura_cuerpo = tam * 1.3
		"cubo":
			var caja := BoxMesh.new()
			caja.size = Vector3(tam, tam, tam)
			malla = caja
		"capsula":
			var capsula := CapsuleMesh.new()
			capsula.radius = tam * 0.35
			capsula.height = tam * 1.4
			capsula.radial_segments = 8
			capsula.rings = 3
			malla = capsula
			altura_cuerpo = tam * 1.4
		_:
			var esfera := SphereMesh.new()
			esfera.radius = tam * 0.5
			esfera.height = tam
			esfera.radial_segments = 8
			esfera.rings = 4
			malla = esfera
	cuerpo.mesh = malla
	cuerpo.position = Vector3(0.0, altura_cuerpo * 0.5 + 0.05, 0.0)
	var color: Color = color_de_eco(esp, genes)
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.8
	material.emission_enabled = true
	material.emission = color
	material.emission_energy_multiplier = 0.45
	cuerpo.material_override = material
	cuerpo.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	raiz.add_child(cuerpo)

	# Ojitos para darle presencia.
	for lado in [-1.0, 1.0]:
		var ojo := MeshInstance3D.new()
		var esfera_ojo := SphereMesh.new()
		esfera_ojo.radius = tam * 0.07
		esfera_ojo.height = tam * 0.14
		esfera_ojo.radial_segments = 5
		esfera_ojo.rings = 3
		ojo.mesh = esfera_ojo
		var mat_ojo := StandardMaterial3D.new()
		mat_ojo.albedo_color = Color(0.05, 0.05, 0.08)
		ojo.material_override = mat_ojo
		ojo.position = Vector3(float(lado) * tam * 0.18, altura_cuerpo * 0.62 + 0.05, tam * 0.34)
		ojo.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		raiz.add_child(ojo)

	var etiqueta := Label3D.new()
	etiqueta.text = texto
	etiqueta.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	etiqueta.pixel_size = 0.0055
	etiqueta.font_size = 36
	etiqueta.outline_size = 10
	etiqueta.no_depth_test = true
	etiqueta.position = Vector3(0.0, altura_cuerpo + 0.55, 0.0)
	etiqueta.modulate = Color(1, 1, 1, 0.95)
	raiz.add_child(etiqueta)
	nodo_raiz.add_child(raiz)
	return {"nodo": raiz, "etiqueta": etiqueta, "cuerpo": cuerpo, "altura": altura_cuerpo}


func crear_salvaje(indice: int, esp: Dictionary, genes: Dictionary, pos_xz: Vector3) -> Dictionary:
	var nombre_esp: String = str(esp.get("nombre", "Eco"))
	var visual: Dictionary = crear_nodo_eco(esp, genes, nombre_esp)
	var altura_inicial: float = float(host.call("altura_superficie_en", pos_xz.x, pos_xz.z))
	var pos: Vector3 = Vector3(pos_xz.x, altura_inicial, pos_xz.z)
	var nodo: Node3D = visual["nodo"]
	nodo.position = pos
	var e: Dictionary = {
		"indice": indice,
		"especie": str(esp.get("id", "")),
		"genes": genes,
		"nodo": nodo,
		"etiqueta": visual["etiqueta"],
		"pos": pos,
		"inicio": pos,
		"destino": pos,
		"estado": "quieto",
		"t": randf_range(0.5, 3.0),
		"sintonia": 0,
		"cooldown_resp": 0.0,
		"cantando": false,
		"revelado": 0.0,
		"fase": randf() * TAU
	}
	(visual["etiqueta"] as Label3D).text = texto_base_etiqueta(e)
	salvajes.append(e)
	return e


func crear_nodos_grupo() -> void:
	# Recrea los nodos de los Ecos vinculados junto al jugador (tras cambiar de planeta o cargar).
	var jug: Vector3 = host.get("jugador").global_position
	var n: int = grupo.size()
	for i in range(n):
		var a: Dictionary = grupo[i]
		var viejo: Variant = a.get("nodo")
		if viejo != null and is_instance_valid(viejo):
			(viejo as Node).queue_free()
		var esp: Dictionary = especies.get(str(a.get("especie", "")), {})
		if esp.is_empty():
			continue
		var genes: Dictionary = a.get("genes", {})
		var visual: Dictionary = crear_nodo_eco(esp, genes, "(+) " + str(a.get("apodo", "Eco")))
		var ang: float = TAU * float(i) / float(maxi(1, n))
		var pos: Vector3 = Vector3(jug.x + cos(ang) * 2.0, 0.0, jug.z + sin(ang) * 2.0)
		pos.y = float(host.call("altura_superficie_en", pos.x, pos.z))
		(visual["nodo"] as Node3D).position = pos
		a["nodo"] = visual["nodo"]
		a["etiqueta"] = visual["etiqueta"]
		a["pos"] = pos
		a["fase"] = randf() * TAU
		grupo[i] = a


# ---------------------------------------------------------------------------
# Entrada: canto
# ---------------------------------------------------------------------------

func nota_desde_tecla(codigo: int) -> int:
	match codigo:
		KEY_1:
			return 0
		KEY_2:
			return 1
		KEY_3:
			return 2
		KEY_4:
			return 3
		KEY_5:
			return 4
		KEY_6:
			return 5
		KEY_7:
			return 6
	return -1


func procesar_tecla(evento) -> bool:
	if evento.keycode == KEY_C:
		alternar_canto()
		return true
	if evento.keycode == KEY_H:
		iniciar_cria()
		return true
	if modo_canto:
		var idx: int = nota_desde_tecla(evento.keycode)
		if idx >= 0:
			cantar(idx)
			return true
	return false


func alternar_canto() -> void:
	if modo_canto:
		salir_canto()
		return
	modo_canto = true
	buffer_notas.clear()
	if bool(host.get("modo_construccion")):
		host.set("modo_construccion", false)
		host.call("actualizar_etiqueta_construccion")
	host.call("aviso", "CANTO activado: teclas 1-7 = notas. Acércate a un Eco y escucha su respuesta. (C para salir)", 5.0)
	var audio: Variant = host.get("m_audio")
	if audio != null and is_instance_valid(audio):
		audio.call("tocar_nota", 0, 0.5, 0.2, 1)
	actualizar_hud()


func salir_canto() -> void:
	if not modo_canto:
		return
	modo_canto = false
	buffer_notas.clear()
	host.call("aviso", "Canto desactivado.", 1.5)
	actualizar_hud()


func cantar(idx: int) -> void:
	tiempo_ultima_nota = tiempo
	buffer_notas.append(idx)
	while buffer_notas.size() > 8:
		buffer_notas.pop_front()
	var audio: Variant = host.get("m_audio")
	if audio != null and is_instance_valid(audio):
		audio.call("tocar_nota", idx, 0.8, 0.28, 1)
	evaluar_canto()
	actualizar_hud()


func sufijo_igual(buf: Array, patron: Array) -> bool:
	if patron.is_empty() or buf.size() < patron.size():
		return false
	var desfase: int = buf.size() - patron.size()
	for i in range(patron.size()):
		if int(buf[desfase + i]) != int(patron[i]):
			return false
	return true


func prefijo_parcial(buf: Array, patron: Array) -> int:
	var mejor: int = 0
	for k in range(1, patron.size()):
		if buf.size() < k:
			break
		var ok: bool = true
		for i in range(k):
			if int(buf[buf.size() - k + i]) != int(patron[i]):
				ok = false
				break
		if ok:
			mejor = k
	return mejor


func eco_salvaje_mas_cercano(distancia_max: float) -> Dictionary:
	var jug: Vector3 = host.get("jugador").global_position
	var mejor: Dictionary = {}
	var mejor_d: float = 99999.0
	for e in salvajes:
		var pos: Vector3 = e["pos"]
		var d: float = Vector2(jug.x - pos.x, jug.z - pos.z).length()
		if d < distancia_max and d < mejor_d:
			mejor = e
			mejor_d = d
	return mejor


func resonancias_requeridas(pos: Vector3) -> int:
	var req: int = 2 + int(estatica_en(pos) * 3.0)
	req -= int(float(host.call("bonus", "estatica_resistencia")) * 2.0)
	return maxi(1, req)


func evaluar_canto() -> void:
	var jug: Vector3 = host.get("jugador").global_position
	var objetivo: Dictionary = eco_salvaje_mas_cercano(DIST_CANTO)
	var acierto_eco: bool = false
	if not objetivo.is_empty():
		var esp: Dictionary = especies.get(str(objetivo["especie"]), {})
		var patron: Array = esp.get("patron", [])
		if sufijo_igual(buffer_notas, patron):
			acierto_eco = true
			objetivo["sintonia"] = int(objetivo["sintonia"]) + 1
			buffer_notas.clear()
			var pos_e: Vector3 = objetivo["pos"]
			var req: int = resonancias_requeridas(pos_e)
			if int(objetivo["sintonia"]) >= req:
				domesticar(objetivo)
			else:
				host.call("aviso", "¡Resonancia con " + str(esp.get("nombre", "Eco")) + "! " + str(objetivo["sintonia"]) + "/" + str(req) + " — repite su canto.", 3.0)
				pulso_visual(objetivo)
		else:
			var parcial: int = prefijo_parcial(buffer_notas, patron)
			if parcial > 0:
				host.call("aviso", str(esp.get("nombre", "Eco")) + " se inclina hacia ti (" + str(parcial) + "/" + str(patron.size()) + ")", 1.6)
			if float(objetivo["cooldown_resp"]) <= 0.0:
				responder_eco(objetivo)
	if not acierto_eco and sufijo_igual(buffer_notas, patron_maestro):
		disolver_estatica(jug)


func pulso_visual(e: Dictionary) -> void:
	var nodo: Variant = e.get("nodo")
	if nodo != null and is_instance_valid(nodo):
		var tween := create_tween()
		tween.tween_property(nodo, "scale", Vector3(1.35, 1.35, 1.35), 0.12)
		tween.tween_property(nodo, "scale", Vector3.ONE, 0.2)


func responder_eco(e: Dictionary) -> void:
	e["cooldown_resp"] = 10.0
	e["cantando"] = true
	var esp: Dictionary = especies.get(str(e["especie"]), {})
	var patron: Array = esp.get("patron", [])
	var audio: Variant = host.get("m_audio")
	var jug: Vector3 = host.get("jugador").global_position
	var pos: Vector3 = e["pos"]
	var d: float = Vector2(jug.x - pos.x, jug.z - pos.z).length()
	var amp: float = clampf(0.34 - d * 0.02, 0.08, 0.3)
	if audio != null and is_instance_valid(audio):
		audio.call("tocar_secuencia", patron, 0.55, amp, 2)
	var etiqueta: Variant = e.get("etiqueta")
	var nombre_esp: String = str(esp.get("nombre", "Eco"))
	var texto: String = ""
	for i in range(patron.size()):
		if etiqueta == null or not is_instance_valid(etiqueta):
			return
		texto += str(int(patron[i]) + 1) + " "
		(etiqueta as Label3D).text = nombre_esp + "\n" + texto
		pulso_visual(e)
		await get_tree().create_timer(0.55).timeout
	await get_tree().create_timer(1.2).timeout
	e["cantando"] = false
	if salvajes.has(e) and etiqueta != null and is_instance_valid(etiqueta):
		(etiqueta as Label3D).text = texto_base_etiqueta(e)


func refrescar_etiquetas() -> void:
	for e in salvajes:
		var etiqueta: Variant = e.get("etiqueta")
		if etiqueta != null and is_instance_valid(etiqueta) and not bool(e["cantando"]):
			(etiqueta as Label3D).text = texto_base_etiqueta(e)


func texto_base_etiqueta(e: Dictionary) -> String:
	var esp: Dictionary = especies.get(str(e.get("especie", "")), {})
	var nombre_esp: String = str(esp.get("nombre", "Eco"))
	var industria: Variant = host.get("m_industria")
	if industria != null and is_instance_valid(industria) and bool(industria.call("tiene_tecnologia", "decodificador")):
		var patron: Array = esp.get("patron", [])
		return nombre_esp + "\n[" + patron_como_texto(patron) + "]"
	return nombre_esp


# ---------------------------------------------------------------------------
# Vinculo, grupo y crianza
# ---------------------------------------------------------------------------

func descubrir(id_especie: String) -> void:
	if descubiertas.has(id_especie):
		return
	descubiertas[id_especie] = true
	var esp: Dictionary = especies.get(id_especie, {})
	host.call("emitir_evento", "eco_descubierto", {"especie": id_especie})
	host.call("aviso", "Nueva especie catalogada: " + str(esp.get("nombre", id_especie)), 3.5)


func domesticar(e: Dictionary) -> void:
	if grupo.size() >= MAX_GRUPO:
		host.call("aviso", "Tu grupo está completo (" + str(MAX_GRUPO) + ").", 3.0)
		return
	var id_esp: String = str(e["especie"])
	var esp: Dictionary = especies.get(id_esp, {})
	var nodo: Variant = e.get("nodo")
	var etiqueta: Variant = e.get("etiqueta")
	var aliado: Dictionary = {
		"especie": id_esp,
		"apodo": str(esp.get("nombre", "Eco")),
		"genes": e.get("genes", {}),
		"vinculo": 0.1,
		"nodo": nodo,
		"etiqueta": etiqueta,
		"pos": e["pos"],
		"fase": e.get("fase", 0.0)
	}
	if etiqueta != null and is_instance_valid(etiqueta):
		(etiqueta as Label3D).text = "(+) " + str(aliado["apodo"])
	var indice: int = int(e["indice"])
	if indice >= 0:
		var lista: Array = domesticados_por_planeta.get(clave_planeta, [])
		lista.append(indice)
		domesticados_por_planeta[clave_planeta] = lista
	salvajes.erase(e)
	grupo.append(aliado)
	descubrir(id_esp)
	host.call("aviso", "¡" + str(esp.get("nombre", "Eco")) + " se ha vinculado contigo! " + str(esp.get("rasgo", "")), 6.0)
	pulso_visual(aliado)
	var audio: Variant = host.get("m_audio")
	if audio != null and is_instance_valid(audio):
		audio.call("tocar_secuencia", [0, 2, 4, 6], 0.1, 0.22, 2)
	host.call("emitir_evento", "eco_domesticado", {"especie": id_esp})
	actualizar_capas_audio()
	actualizar_hud()


func bonus(nombre_bonus: String) -> float:
	var total: float = 0.0
	for a in grupo:
		var esp: Dictionary = especies.get(str(a.get("especie", "")), {})
		var efectos: Dictionary = esp.get("efectos", {})
		if efectos.has(nombre_bonus):
			total += float(efectos[nombre_bonus]) * (0.5 + 0.5 * float(a.get("vinculo", 0.0)))
	return total


func actualizar_capas_audio() -> void:
	var audio: Variant = host.get("m_audio")
	if audio == null or not is_instance_valid(audio):
		return
	var capas: Array = []
	for i in range(grupo.size()):
		var esp: Dictionary = especies.get(str(grupo[i].get("especie", "")), {})
		capas.append({"patron": esp.get("patron", [0]), "pan": (float(i % 3) - 1.0) * 0.6})
	audio.call("set_capas", capas)


func iniciar_cria() -> void:
	if grupo.size() < 2:
		host.call("aviso", "Necesitas al menos dos Ecos vinculados para criar.", 3.0)
		return
	if enfriamiento_cria > 0.0:
		host.call("aviso", "Los Ecos necesitan descansar: " + str(int(enfriamiento_cria)) + " s.", 2.5)
		return
	if grupo.size() + huevos.size() >= MAX_GRUPO:
		host.call("aviso", "No hay espacio en el grupo para otra cría.", 3.0)
		return
	var ordenados: Array = grupo.duplicate()
	ordenados.sort_custom(func(a, b): return float(a.get("vinculo", 0.0)) > float(b.get("vinculo", 0.0)))
	var padre_a: Dictionary = ordenados[0]
	var padre_b: Dictionary = ordenados[1]
	if float(padre_a.get("vinculo", 0.0)) < 0.2 or float(padre_b.get("vinculo", 0.0)) < 0.2:
		host.call("aviso", "Sus vínculos son demasiado débiles todavía. Pasad más tiempo juntos.", 3.5)
		return
	var ga: Dictionary = padre_a.get("genes", {})
	var gb: Dictionary = padre_b.get("genes", {})
	var tono: float = (float(ga.get("tono", 0.0)) + float(gb.get("tono", 0.0))) * 0.5 + randf_range(-0.05, 0.05)
	var tam: float = clampf((float(ga.get("tamano", 1.0)) + float(gb.get("tamano", 1.0))) * 0.5 + randf_range(-0.08, 0.08), 0.7, 1.4)
	var id_hijo: String = str(padre_a["especie"]) if randf() < 0.5 else str(padre_b["especie"])
	var mutante: bool = randf() < 0.12
	if mutante and not lista_especies.is_empty():
		id_hijo = str((lista_especies[randi() % lista_especies.size()] as Dictionary).get("id", id_hijo))
		tono += randf_range(-0.2, 0.2)
	var industria: Variant = host.get("m_industria")
	var factor_tiempo: float = 1.0
	if industria != null and is_instance_valid(industria):
		factor_tiempo = 1.0 - clampf(float(industria.call("efecto", "cria_rapida")), 0.0, 0.8)
	huevos.append({"especie": id_hijo, "genes": {"tono": tono, "tamano": tam}, "restante": DURACION_HUEVO * factor_tiempo, "mutante": mutante})
	enfriamiento_cria = ENFRIAMIENTO_CRIA
	host.call("aviso", "Un huevo resonante aparece entre " + str(padre_a["apodo"]) + " y " + str(padre_b["apodo"]) + ". Eclosionará en " + str(int(DURACION_HUEVO * factor_tiempo)) + " s.", 5.0)
	host.call("marcar_progreso_sucio")
	actualizar_hud()


func eclosionar(huevo: Dictionary) -> void:
	var esp: Dictionary = especies.get(str(huevo.get("especie", "")), {})
	if esp.is_empty():
		return
	var jug: Vector3 = host.get("jugador").global_position
	var genes: Dictionary = huevo.get("genes", {})
	var visual: Dictionary = crear_nodo_eco(esp, genes, "(+) " + str(esp.get("nombre", "Eco")))
	var pos: Vector3 = Vector3(jug.x + 1.5, 0.0, jug.z + 1.0)
	pos.y = float(host.call("altura_superficie_en", pos.x, pos.z))
	(visual["nodo"] as Node3D).position = pos
	var aliado: Dictionary = {
		"especie": str(huevo.get("especie", "")),
		"apodo": str(esp.get("nombre", "Eco")) + (" mutante" if bool(huevo.get("mutante", false)) else " (cría)"),
		"genes": genes,
		"vinculo": 0.3,
		"nodo": visual["nodo"],
		"etiqueta": visual["etiqueta"],
		"pos": pos,
		"fase": randf() * TAU
	}
	(aliado["etiqueta"] as Label3D).text = "(+) " + str(aliado["apodo"])
	grupo.append(aliado)
	descubrir(str(huevo.get("especie", "")))
	host.call("aviso", "¡El huevo eclosiona! Nace " + str(aliado["apodo"]) + ".", 5.0)
	host.call("emitir_evento", "eco_nacido", {"especie": str(huevo.get("especie", ""))})
	host.call("emitir_evento", "eco_domesticado", {"especie": str(huevo.get("especie", ""))})
	actualizar_capas_audio()


# ---------------------------------------------------------------------------
# Examinar / escanear
# ---------------------------------------------------------------------------

func eco_en_mira(distancia_max: float) -> Dictionary:
	var camara: Camera3D = host.get("camara")
	if camara == null:
		return {}
	var origen: Vector3 = camara.global_position
	var adelante: Vector3 = -camara.global_transform.basis.z
	var mejor: Dictionary = {}
	var mejor_dot: float = 0.93
	var todas: Array = []
	for e in salvajes:
		todas.append(e)
	for a in grupo:
		todas.append(a)
	for e in todas:
		var pos: Vector3 = e["pos"]
		var hacia: Vector3 = (pos + Vector3(0.0, 0.5, 0.0)) - origen
		var d: float = hacia.length()
		if d > distancia_max or d < 0.1:
			continue
		var punto: float = adelante.dot(hacia / d)
		if punto > mejor_dot:
			mejor_dot = punto
			mejor = e
	return mejor


func examinar_eco_apuntado() -> bool:
	var e: Dictionary = eco_en_mira(14.0)
	if e.is_empty():
		return false
	var id_esp: String = str(e["especie"])
	var esp: Dictionary = especies.get(id_esp, {})
	descubrir(id_esp)
	var industria: Variant = host.get("m_industria")
	var decodifica: bool = industria != null and is_instance_valid(industria) and bool(industria.call("tiene_tecnologia", "decodificador"))
	var patron: Array = esp.get("patron", [])
	var texto: String = str(esp.get("nombre", "Eco")) + ": " + str(esp.get("descripcion", "")) + " | Rasgo: " + str(esp.get("rasgo", "—"))
	if e.has("indice"):
		var req: int = resonancias_requeridas(e["pos"])
		texto += " | Sintonía " + str(int(e["sintonia"])) + "/" + str(req)
		if decodifica:
			texto += " | Patrón: " + patron_como_texto(patron)
		else:
			texto += " | Canta cerca (C) para oír su patrón."
	else:
		texto += " | Vínculo " + str(int(float(e.get("vinculo", 0.0)) * 100.0)) + "%"
	host.call("aviso", texto, 8.0)
	print("ECO EXAMINADO: ", texto)
	return true


func escanear_ecos(radio: float) -> int:
	var jug: Vector3 = host.get("jugador").global_position
	var contados: int = 0
	for e in salvajes:
		var pos: Vector3 = e["pos"]
		if Vector2(jug.x - pos.x, jug.z - pos.z).length() <= radio:
			e["revelado"] = 6.0
			contados += 1
	return contados


func aparecer_eco_cerca() -> void:
	if lista_especies.is_empty():
		return
	var jug: Vector3 = host.get("jugador").global_position
	var esp: Dictionary = lista_especies[randi() % lista_especies.size()]
	var camara: Camera3D = host.get("camara")
	var adelante: Vector3 = Vector3(0, 0, -1)
	if camara != null:
		adelante = -camara.global_transform.basis.z
		adelante.y = 0.0
		adelante = adelante.normalized()
	var destino: Vector3 = jug + adelante * 4.0
	destino.x = clampf(destino.x, -LIMITE_MUNDO, LIMITE_MUNDO)
	destino.z = clampf(destino.z, -LIMITE_MUNDO, LIMITE_MUNDO)
	crear_salvaje(-1, esp, {"tono": 0.0, "tamano": 1.0}, destino)
	host.call("aviso", "DEPURACION: aparece un " + str(esp.get("nombre", "Eco")) + " (patrón " + patron_como_texto(esp.get("patron", [])) + ")", 5.0)


# ---------------------------------------------------------------------------
# Estatica
# ---------------------------------------------------------------------------

func estatica_en(pos: Vector3) -> float:
	if ruido_estatica == null:
		return 0.0
	var v: float = estatica_base + ruido_estatica.get_noise_2d(pos.x, pos.z) * 0.9 * 0.5
	v = clampf(v, 0.0, 1.0)
	var zonas: Array = zonas_disueltas.get(clave_planeta, [])
	for zona in zonas:
		var cx: float = float((zona as Array)[0])
		var cz: float = float((zona as Array)[1])
		var r: float = float((zona as Array)[2])
		var d: float = Vector2(pos.x - cx, pos.z - cz).length()
		if d < r:
			v *= clampf(d / r, 0.0, 1.0) * 0.5
	return clampf(v, 0.0, 1.0)


func disolver_estatica(pos: Vector3) -> void:
	var local: float = estatica_en(pos)
	buffer_notas.clear()
	if local < 0.12:
		host.call("aviso", "La secuencia de sintonía resuena limpia: aquí ya no hay Estática.", 3.0)
		return
	var industria: Variant = host.get("m_industria")
	var multiplicador: float = 1.0
	if industria != null and is_instance_valid(industria):
		multiplicador += float(industria.call("efecto", "radio_disolucion"))
	var zonas: Array = zonas_disueltas.get(clave_planeta, [])
	zonas.append([pos.x, pos.z, 6.5 * multiplicador])
	zonas_disueltas[clave_planeta] = zonas
	host.call("aviso", "¡La Estática se disuelve a tu alrededor! (radio " + str(snappedf(6.5 * multiplicador, 0.1)) + " m)", 5.0)
	var audio: Variant = host.get("m_audio")
	if audio != null and is_instance_valid(audio):
		audio.call("tocar_secuencia", [0, 2, 4, 6, 4, 2, 0], 0.09, 0.22, 1)
	host.call("emitir_evento", "estatica_disuelta", {})
	host.call("marcar_progreso_sucio")


# ---------------------------------------------------------------------------
# Bucle
# ---------------------------------------------------------------------------

func _process(delta: float) -> void:
	if host == null:
		return
	var jugador: Variant = host.get("jugador")
	if jugador == null or not is_instance_valid(jugador):
		return
	tiempo += delta
	if modo_canto and tiempo - tiempo_ultima_nota > TIEMPO_BUFFER and not buffer_notas.is_empty():
		buffer_notas.clear()
		actualizar_hud()
	if enfriamiento_cria > 0.0:
		enfriamiento_cria = maxf(0.0, enfriamiento_cria - delta)

	var jug: Vector3 = (jugador as Node3D).global_position
	for e in salvajes:
		actualizar_salvaje(e, delta, jug)
	for i in range(grupo.size()):
		actualizar_aliado(grupo[i], i, delta, jug)

	# Huevos
	for i in range(huevos.size() - 1, -1, -1):
		var h: Dictionary = huevos[i]
		h["restante"] = float(h["restante"]) - delta
		if float(h["restante"]) <= 0.0:
			huevos.remove_at(i)
			eclosionar(h)
			actualizar_hud()

	temporizador_estatica -= delta
	if temporizador_estatica <= 0.0:
		temporizador_estatica = 0.2
		estatica_jugador = estatica_en(jug)
		var audio: Variant = host.get("m_audio")
		if audio != null and is_instance_valid(audio):
			audio.call("set_estatica", estatica_jugador * (1.0 - clampf(bonus("estatica_resistencia") * 0.3, 0.0, 0.6)))
		if rect_estatica != null:
			var intensidad: float = clampf(estatica_jugador * 1.4 - 0.15, 0.0, 1.0)
			rect_estatica.visible = intensidad > 0.04
			material_estatica.set_shader_parameter("intensidad", intensidad)
		actualizar_hud()


func altura_o(x: float, z: float) -> float:
	return float(host.call("altura_superficie_en", x, z))


func actualizar_salvaje(e: Dictionary, delta: float, jug: Vector3) -> void:
	var nodo: Variant = e.get("nodo")
	if nodo == null or not is_instance_valid(nodo):
		return
	var esp: Dictionary = especies.get(str(e["especie"]), {})
	var pos: Vector3 = e["pos"]
	var d: float = Vector2(jug.x - pos.x, jug.z - pos.z).length()
	e["cooldown_resp"] = maxf(0.0, float(e["cooldown_resp"]) - delta)
	e["revelado"] = maxf(0.0, float(e["revelado"]) - delta)
	e["t"] = float(e["t"]) - delta

	var dir: Vector3 = Vector3.ZERO
	var velocidad: float = 0.0
	var timido: bool = bool(esp.get("timido", false))
	if modo_canto and d < 12.0 and d > 2.4:
		dir = Vector3(jug.x - pos.x, 0.0, jug.z - pos.z).normalized()
		velocidad = 0.9
	elif timido and d < 4.0 and not modo_canto:
		dir = Vector3(pos.x - jug.x, 0.0, pos.z - jug.z).normalized()
		velocidad = 2.3
	else:
		if float(e["t"]) <= 0.0:
			e["t"] = randf_range(2.0, 5.0)
			if randf() < 0.6:
				var inicio: Vector3 = e["inicio"]
				e["destino"] = Vector3(inicio.x + randf_range(-4.5, 4.5), 0.0, inicio.z + randf_range(-4.5, 4.5))
				e["estado"] = "andando"
			else:
				e["estado"] = "quieto"
		if str(e["estado"]) == "andando":
			var destino: Vector3 = e["destino"]
			var hacia: Vector3 = Vector3(destino.x - pos.x, 0.0, destino.z - pos.z)
			if hacia.length() < 0.3:
				e["estado"] = "quieto"
			else:
				dir = hacia.normalized()
				velocidad = 1.0
	pos.x = clampf(pos.x + dir.x * velocidad * delta, -LIMITE_MUNDO, LIMITE_MUNDO)
	pos.z = clampf(pos.z + dir.z * velocidad * delta, -LIMITE_MUNDO, LIMITE_MUNDO)
	pos.y = altura_o(pos.x, pos.z)
	e["pos"] = pos

	var salto: float = 0.0
	if velocidad > 0.05:
		salto = absf(sin(tiempo * 7.0 + float(e["fase"]))) * 0.18
	var n3: Node3D = nodo
	n3.position = Vector3(pos.x, pos.y + salto, pos.z)
	if dir.length() > 0.01:
		n3.rotation.y = lerp_angle(n3.rotation.y, atan2(dir.x, dir.z), clampf(6.0 * delta, 0.0, 1.0))

	# Estatica visual: parpadeo y temblor.
	var est: float = estatica_en(pos)
	if est > 0.45:
		n3.scale = Vector3.ONE * (1.0 + (randf() - 0.5) * 0.16 * est)
		n3.visible = randf() > est * 0.06
	else:
		if n3.scale != Vector3.ONE and not bool(e["cantando"]):
			n3.scale = Vector3.ONE
		n3.visible = true
	var etiqueta: Variant = e.get("etiqueta")
	if etiqueta != null and is_instance_valid(etiqueta) and not bool(e["cantando"]):
		var visible_etiqueta: bool = d < 12.0 or float(e["revelado"]) > 0.0
		(etiqueta as Label3D).visible = visible_etiqueta
		if visible_etiqueta and (etiqueta as Label3D).text == "":
			(etiqueta as Label3D).text = texto_base_etiqueta(e)


func actualizar_aliado(a: Dictionary, indice: int, delta: float, jug: Vector3) -> void:
	var nodo: Variant = a.get("nodo")
	if nodo == null or not is_instance_valid(nodo):
		return
	var pos: Vector3 = a["pos"]
	var ang: float = TAU * float(indice) / float(maxi(1, grupo.size())) + tiempo * 0.15
	var meta: Vector3 = Vector3(jug.x + cos(ang) * 2.2, 0.0, jug.z + sin(ang) * 2.2)
	var hacia: Vector3 = Vector3(meta.x - pos.x, 0.0, meta.z - pos.z)
	var dist: float = hacia.length()
	if dist > 28.0:
		pos.x = meta.x
		pos.z = meta.z
	elif dist > 0.35:
		var v: float = clampf((dist - 0.3) * 1.8, 0.0, 6.5)
		pos.x += hacia.x / dist * v * delta
		pos.z += hacia.z / dist * v * delta
	pos.x = clampf(pos.x, -LIMITE_MUNDO, LIMITE_MUNDO)
	pos.z = clampf(pos.z, -LIMITE_MUNDO, LIMITE_MUNDO)
	pos.y = altura_o(pos.x, pos.z)
	a["pos"] = pos
	var salto: float = 0.0
	if dist > 0.6:
		salto = absf(sin(tiempo * 8.0 + float(a.get("fase", 0.0)))) * 0.16
	var n3: Node3D = nodo
	n3.position = Vector3(pos.x, pos.y + salto, pos.z)
	if dist > 0.4:
		n3.rotation.y = lerp_angle(n3.rotation.y, atan2(hacia.x, hacia.z), clampf(8.0 * delta, 0.0, 1.0))
	if dist < 6.0:
		a["vinculo"] = minf(1.0, float(a.get("vinculo", 0.0)) + delta * 0.004)


# ---------------------------------------------------------------------------
# HUD y persistencia
# ---------------------------------------------------------------------------

func actualizar_hud() -> void:
	if etiqueta_hud == null:
		return
	var lineas: Array[String] = []
	var partes: Array[String] = []
	for a in grupo:
		partes.append(str(a.get("apodo", "Eco")) + " " + str(int(float(a.get("vinculo", 0.0)) * 100.0)) + "%")
	lineas.append("ECOS " + str(grupo.size()) + "/" + str(MAX_GRUPO) + ": " + (", ".join(partes) if not partes.is_empty() else "ninguno (C para cantar)"))
	if modo_canto:
		var notas: Array[String] = []
		for n in buffer_notas:
			notas.append(str(int(n) + 1))
		lineas.append("CANTO ACTIVO [teclas 1-7]: " + (" ".join(notas) if not notas.is_empty() else "...") + "   (C salir)")
	var est_texto: String = "ESTÁTICA local: " + str(int(estatica_jugador * 100.0)) + "%"
	if estatica_jugador > 0.25:
		est_texto += " | disuélvela cantando la secuencia: " + patron_como_texto(patron_maestro) + " (pista de prueba)"
	lineas.append(est_texto)
	if not huevos.is_empty():
		var restos: Array[String] = []
		for h in huevos:
			restos.append(str(int(float(h["restante"]))) + " s")
		lineas.append("Huevos: " + ", ".join(restos))
	elif enfriamiento_cria > 0.0 and grupo.size() >= 2:
		lineas.append("Cría disponible en " + str(int(enfriamiento_cria)) + " s")
	etiqueta_hud.text = "\n".join(lineas)


func serializar() -> Dictionary:
	var g: Array = []
	for a in grupo:
		g.append({"especie": a.get("especie", ""), "apodo": a.get("apodo", "Eco"), "genes": a.get("genes", {}), "vinculo": a.get("vinculo", 0.1)})
	return {
		"grupo": g,
		"huevos": huevos,
		"descubiertas": descubiertas.keys(),
		"domesticados": domesticados_por_planeta,
		"zonas": zonas_disueltas,
		"enfriamiento": enfriamiento_cria
	}


func restaurar(datos: Dictionary) -> void:
	grupo.clear()
	for entrada in datos.get("grupo", []):
		if entrada is Dictionary:
			var d: Dictionary = entrada
			if especies.has(str(d.get("especie", ""))):
				grupo.append({
					"especie": str(d.get("especie", "")),
					"apodo": str(d.get("apodo", "Eco")),
					"genes": d.get("genes", {}),
					"vinculo": float(d.get("vinculo", 0.1)),
					"nodo": null, "etiqueta": null, "pos": Vector3.ZERO, "fase": 0.0
				})
	huevos.clear()
	for h in datos.get("huevos", []):
		if h is Dictionary:
			huevos.append(h)
	descubiertas.clear()
	for id_d in datos.get("descubiertas", []):
		descubiertas[str(id_d)] = true
	var dom: Variant = datos.get("domesticados", {})
	if dom is Dictionary:
		domesticados_por_planeta = dom
	var zon: Variant = datos.get("zonas", {})
	if zon is Dictionary:
		zonas_disueltas = zon
	enfriamiento_cria = float(datos.get("enfriamiento", 0.0))


func texto_depuracion() -> String:
	return "ecos: salvajes " + str(salvajes.size()) + " | grupo " + str(grupo.size()) + " | huevos " + str(huevos.size()) + " | estatica local " + str(snappedf(estatica_jugador, 0.01)) + " | canto " + str(modo_canto)
