extends Node3D
## Cinemática de inicio (Entrada 002). Historia: una señal antigua cruza el cosmos, llega a un sistema joven,
## varios protoplanetas chocan y se funden en un mundo con lunas, y "algo escucha".
## Fases: 0 universo, 1 galaxia, 2 sistema joven, 3 colisión, 4 mundo. Cada cambio usa la transición de salto.

const SEMILLA := 20261206
const T_FASES := [0.0, 7.0, 13.0, 20.5, 30.0, 34.2]
const T_PRIMER_CHOQUE := 24.5   # debe coincidir con tools/componer_tema.py
const T_ENTRE_CHOQUES := 1.1
const DURACION := 40.5
const FRASES := [
	[0.3, "Antes de que hubiera nombres, hubo un silencio."],
	[3.6, "Y en el silencio, algo comenzó a llamar."],
	[7.6, "Una señal recorre las galaxias, sin prisa y sin dueño."],
	[13.6, "En un sistema joven, los mundos aún no son mundos."],
	[17.4, "La señal los alcanza…"],
	[21.0, "Cuando los mundos chocan, el silencio se rompe."],
	[30.6, "Millones de años después, de los restos nacen un mundo y sus lunas."],
	[34.8, "En la oscuridad del agua, algo diminuto siente un pulso."],
]
const RESUMEN := "Antes de ti hubo un silencio.\nY en el silencio, una señal: antigua, sin dueño, que recorre las galaxias.\nCuando alcanza un sistema joven, los mundos aún no son mundos. Chocan, se funden, y de sus restos nacen un planeta y sus lunas.\nEntonces, por primera vez, alguien escucha."

var universo: Universo
var mundo: Dictionary
var formacion: Dictionary
var entorno: Dictionary
var env: Environment
var titulo: Label
var camara: Camera3D
var etiqueta: Label
var boton_saltar: Button
var panel_confirma: PanelContainer
var panel_resumen: PanelContainer
var etiqueta_modo: Label
var transicion: Transicion
var raices := {}
var t := 0.0
var fase := 0
var pausado := false
var terminado := false
var en_montaje := false
var captura := false
var capturas_hechas := {}
var musica: AudioStreamPlayer
var sting: AudioStreamPlayer
var frase_actual := -1
var tween_texto: Tween

# colisión
var cuerpo_central: Node3D
var capa_fundida: MeshInstance3D
var luz_choque: OmniLight3D
var proyectiles: Array = []
var choques_hechos := 0
var lunas_nodos: Array = []
var particulas: Array = []
# ondas
var conchas: Array = []
var planetas_sistema: Array = []

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	Partida.asegurar()
	var pm := Partida.mundo()
	universo = pm["universo"]; mundo = pm["mundo"]; formacion = pm["formacion"]; entorno = pm["entorno"]
	mundo["datos_sistema"]["planetas"][mundo["planeta"]]["lunas"] = formacion["lunas"]
	_crear_ambiente()
	_crear_universo()
	_crear_galaxia()
	_crear_sistema_joven()
	_crear_colision()
	_crear_origen()
	_crear_ui()
	_crear_audio()
	_mostrar_fase(0)

# ------------------------------------------------------------------ construcción
	add_child(Pausa.new())

func _crear_ambiente() -> void:
	env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.008, 0.01, 0.02)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.14, 0.16, 0.22)
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	camara = Camera3D.new(); camara.far = 100000.0; camara.near = 0.05; camara.fov = 60.0
	add_child(camara)
	var sol := DirectionalLight3D.new(); sol.name = "LuzSol"; sol.light_energy = 1.7; sol.rotation_degrees = Vector3(-25, 140, 0); add_child(sol)
	var luz := OmniLight3D.new(); luz.name = "LuzEstrella"; luz.light_energy = 9.0; luz.omni_range = 900.0; luz.omni_attenuation = 0.6; add_child(luz)
	transicion = Transicion.new(); add_child(transicion)

func _puntos(posiciones: PackedVector3Array, colores: PackedColorArray, tam: float) -> MeshInstance3D:
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = posiciones
	arr[Mesh.ARRAY_COLOR] = colores
	var m := ArrayMesh.new()
	m.add_surface_from_arrays(Mesh.PRIMITIVE_POINTS, arr)
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.vertex_color_use_as_albedo = true
	mat.use_point_size = true
	mat.point_size = tam
	var mi := MeshInstance3D.new(); mi.mesh = m; mi.material_override = mat
	return mi

func _luz_suave(color: Color, tam: float, alfa: float) -> MeshInstance3D:
	var q := QuadMesh.new(); q.size = Vector2(tam, tam)
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat.albedo_texture = TemaHud.brillo(color, alfa, 96)
	var mi := MeshInstance3D.new(); mi.mesh = q; mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

func _concha_onda(color: Color) -> MeshInstance3D:
	# Frente de onda esférico: cascarón transparente con borde brillante (fresnel).
	var sh := Shader.new()
	sh.code = """
shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never;
uniform vec4 color : source_color = vec4(0.6, 0.85, 1.0, 1.0);
uniform float alfa = 0.5;
void fragment() {
	float f = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 2.2);
	ALBEDO = color.rgb;
	ALPHA = clamp(f * alfa, 0.0, 1.0);
}
"""
	var mat := ShaderMaterial.new(); mat.shader = sh
	mat.set_shader_parameter("color", color)
	var sm := SphereMesh.new(); sm.radial_segments = 40; sm.rings = 20; sm.radius = 1.0; sm.height = 2.0
	var mi := MeshInstance3D.new(); mi.mesh = sm; mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

func _crear_universo() -> void:
	var r := Node3D.new(); add_child(r); raices[0] = r
	var rng := RandomNumberGenerator.new(); rng.seed = SEMILLA
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for f in 90:
		var a := Vector3(rng.randfn(0, 260), rng.randfn(0, 120), rng.randfn(0, 260))
		var b := Vector3(rng.randfn(0, 260), rng.randfn(0, 120), rng.randfn(0, 260))
		for k in 60:
			var u := rng.randf()
			pos.append(a.lerp(b, u) + Vector3(rng.randfn(0, 5), rng.randfn(0, 5), rng.randfn(0, 5)))
			col.append(Color(0.6, 0.7, 1.0).lerp(Color(1.0, 0.85, 0.7), rng.randf()) * rng.randf_range(0.5, 1.0))
	r.add_child(_puntos(pos, col, 2.5))
	# La señal nace lejos: dos frentes de onda esféricos que se expanden desde un punto.
	var c := Node3D.new(); c.name = "Fuente"; c.position = Vector3(90, 10, -150); r.add_child(c)
	for i in 3:
		var s := _concha_onda(Color(0.6, 0.85, 1.0)); s.name = "Onda%d" % i; c.add_child(s)

func _crear_galaxia() -> void:
	var r := Node3D.new(); add_child(r); raices[1] = r
	var g := universo.galaxia(mundo["galaxia"])
	var muestra := universo.muestra_galaxia(g, 9000)
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for m in muestra:
		pos.append(m["pos"] * 120.0); col.append(m["color"])
	r.add_child(_puntos(pos, col, 2.0))
	for n in universo.nebulosas_de_galaxia(g, 45):
		var l := _luz_suave(n["color"], 11.0 * n["tam"] * 10.0, 0.30 if n["tipo"] != "oscura" else 0.0)
		l.position = n["pos"] * 120.0
		r.add_child(l)
	var bh := MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 1.6; sm.height = 3.2; bh.mesh = sm
	var mn := StandardMaterial3D.new(); mn.albedo_color = Color.BLACK; mn.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bh.material_override = mn; r.add_child(bh)
	var disco := MeshInstance3D.new(); var tm := TorusMesh.new(); tm.inner_radius = 2.2; tm.outer_radius = 5.0
	disco.mesh = tm; disco.scale = Vector3(1, 0.03, 1)
	var md := StandardMaterial3D.new(); md.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; md.albedo_color = Color(1.0, 0.7, 0.35)
	disco.material_override = md; r.add_child(disco)
	r.add_child(_luz_suave(Color(1.0, 0.7, 0.4), 30.0, 0.8))
	# Una onda atraviesa la galaxia entera.
	var c := Node3D.new(); c.name = "Fuente"; c.position = Vector3(-80, 6, 70); r.add_child(c)
	for i in 2:
		var s := _concha_onda(Color(0.6, 0.85, 1.0)); s.name = "Onda%d" % i; c.add_child(s)

func _crear_sistema_joven() -> void:
	var r := Node3D.new(); add_child(r); raices[2] = r
	var e: Dictionary = mundo["datos_sistema"]["estrella"]
	var est := MeshInstance3D.new(); var sm := SphereMesh.new()
	var rad: float = clampf(e["radio_rsol"] * 2.0, 1.0, 5.0)
	sm.radius = rad; sm.height = rad * 2.0; est.mesh = sm
	var me := StandardMaterial3D.new(); me.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; me.albedo_color = e["color"]
	est.material_override = me; r.add_child(est)
	r.add_child(_luz_suave(e["color"], rad * 9.0, 0.9))
	# Disco de polvo y gas del que nacen los mundos.
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 5
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for i in 2600:
		var d := rng.randf_range(8.0, 60.0)
		var a := rng.randf() * TAU
		pos.append(Vector3(cos(a) * d, rng.randfn(0, 0.6), sin(a) * d))
		col.append(Color(0.9, 0.7, 0.5).lerp(Color(0.5, 0.6, 0.9), rng.randf()) * rng.randf_range(0.25, 0.8))
	r.add_child(_puntos(pos, col, 1.6))
	# Protoplanetas: los mismos cuerpos que luego chocarán. Cada uno orbita a su ritmo.
	for i in formacion["cuerpos"]:
		var rad_p: float = 0.5 + 0.9 * sqrt(formacion["masas"][i])
		var nodo := MeshInstance3D.new(); var s := SphereMesh.new(); s.radius = rad_p; s.height = rad_p * 2.0; nodo.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = Color(0.45, 0.35, 0.3).lerp(Color(0.7, 0.55, 0.4), float(i) / 5.0); m.emission_enabled = true; m.emission = Color(0.5, 0.2, 0.05) * 0.35
		nodo.material_override = m
		var dist := 22.0 + float(i) * 2.6
		nodo.set_meta("dist", dist); nodo.set_meta("ang", float(i) * 0.9 + 0.4); nodo.set_meta("vel", 0.35 / sqrt(dist / 22.0))
		r.add_child(nodo); planetas_sistema.append(nodo)
	# Una onda entra al sistema desde fuera.
	var c := Node3D.new(); c.name = "Fuente"; c.position = Vector3(-130, 10, -70); r.add_child(c)
	for i in 3:
		var s2 := _concha_onda(Color(0.6, 0.85, 1.0)); s2.name = "Onda%d" % i; c.add_child(s2)

func _crear_colision() -> void:
	var r := Node3D.new(); add_child(r); raices[3] = r
	var p: Dictionary = mundo["datos_sistema"]["planetas"][mundo["planeta"]]
	cuerpo_central = FormasPlaneta.construir(p, Partida.semilla + 99)
	cuerpo_central.scale = Vector3.ONE * 0.7 * 2.6
	r.add_child(cuerpo_central)
	# Capa de roca fundida que se enfría.
	capa_fundida = MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 0.52; sm.height = 1.04; capa_fundida.mesh = sm
	var mf := StandardMaterial3D.new(); mf.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mf.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mf.albedo_color = Color(1.0, 0.45, 0.12, 0.0)
	capa_fundida.material_override = mf; capa_fundida.scale = Vector3.ONE * 2.6 * 1.02; r.add_child(capa_fundida)
	luz_choque = OmniLight3D.new(); luz_choque.light_color = Color(1.0, 0.6, 0.3); luz_choque.omni_range = 60.0; luz_choque.light_energy = 0.0; r.add_child(luz_choque)
	# Impactores: llegan con trayectorias desiguales, no todos de frente.
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 11
	for i in range(1, formacion["cuerpos"]):
		var rad_p: float = 0.35 + 0.55 * sqrt(formacion["masas"][i])
		var nodo := MeshInstance3D.new(); var s := SphereMesh.new(); s.radius = rad_p; s.height = rad_p * 2.0; nodo.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = Color(0.55, 0.42, 0.34); m.emission_enabled = true; m.emission = Color(0.8, 0.3, 0.05) * 0.5
		nodo.material_override = m
		var dir := Vector3(rng.randfn(), rng.randfn() * 0.4, rng.randfn()).normalized()
		var inicio := dir * rng.randf_range(34.0, 44.0)
		var tramo := dir.cross(Vector3.UP).normalized() * rng.randf_range(-0.55, 0.55) * 2.6 # impacto oblicuo
		nodo.position = inicio; r.add_child(nodo)
		proyectiles.append({"nodo": nodo, "inicio": inicio, "fin": dir * 2.6 * 0.5 + tramo, "t_llegada": T_PRIMER_CHOQUE + T_ENTRE_CHOQUES * float(i - 1), "t_salida": 20.5 + 0.3 * float(i), "hecho": false, "radio": rad_p})
	# Ondas que ya atraviesan el lugar del choque.
	var c := Node3D.new(); c.name = "Fuente"; c.position = Vector3(-90, 12, -40); r.add_child(c)
	for i in 3:
		var s2 := _concha_onda(Color(0.6, 0.85, 1.0)); s2.name = "Onda%d" % i; c.add_child(s2)

const FONDO_ORIGEN := {
	"fumarola_hidrotermal": Color(0.01, 0.03, 0.07), "poza_de_marea": Color(0.05, 0.09, 0.08), "poza_termal": Color(0.07, 0.06, 0.04),
	"oceano_bajo_hielo": Color(0.02, 0.05, 0.1), "gotas_atmosfericas": Color(0.14, 0.09, 0.05)}
var celula_cin: Node3D
var onda_origen: MeshInstance3D

func _crear_origen() -> void:
	# Escena final: en el agua oscura, junto a una fuente de calor, una célula siente el primer pulso.
	var r := Node3D.new(); add_child(r); raices[5] = r
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 31
	var fuente := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.5; cm.bottom_radius = 2.2; cm.height = 4.0; fuente.mesh = cm
	var mf := StandardMaterial3D.new(); mf.albedo_color = Color(0.07, 0.05, 0.06); mf.roughness = 1.0; fuente.material_override = mf
	fuente.position = Vector3(2.5, -3.6, -1.0); r.add_child(fuente)
	var brillo := _luz_suave(Color(1.0, 0.55, 0.2), 9.0, 0.7); brillo.position = Vector3(2.5, -1.4, -1.2); r.add_child(brillo)
	var luz_f := OmniLight3D.new(); luz_f.light_color = Color(1.0, 0.6, 0.3); luz_f.light_energy = 2.4; luz_f.omni_range = 14.0; luz_f.position = Vector3(2.5, -1.2, -0.5); r.add_child(luz_f)
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for i in 260:
		pos.append(Vector3(rng.randfn(0, 7), rng.randfn(0, 3.5), rng.randfn(-2, 5)))
		var k := rng.randi() % 3
		col.append([Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)][k] * rng.randf_range(0.4, 0.9))
	r.add_child(_puntos(pos, col, 3.0))
	var cel := Criatura.new(); cel.aplicar_ahora(Genoma.inicial(Partida.semilla))
	celula_cin = cel; celula_cin.scale = Vector3.ONE * 0.4
	celula_cin.position = Vector3(-0.4, 0.2, 3.0); r.add_child(celula_cin)
	onda_origen = _concha_onda(Color(0.6, 0.9, 1.0)); onda_origen.position = Vector3(-40.0, 0.0, -10.0); r.add_child(onda_origen)

func _crear_ui() -> void:
	var cl := CanvasLayer.new(); cl.layer = 60; add_child(cl)
	etiqueta = Label.new()
	etiqueta.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	etiqueta.offset_top = -150.0; etiqueta.offset_left = -520.0; etiqueta.offset_right = 520.0; etiqueta.offset_bottom = -70.0
	etiqueta.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; etiqueta.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	etiqueta.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	etiqueta.add_theme_font_size_override("font_size", 26)
	etiqueta.add_theme_color_override("font_color", Color(0.88, 0.94, 1.0))
	etiqueta.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9)); etiqueta.add_theme_constant_override("shadow_offset_x", 2); etiqueta.add_theme_constant_override("shadow_offset_y", 2)
	etiqueta.modulate.a = 0.0
	cl.add_child(etiqueta)
	boton_saltar = Button.new(); boton_saltar.text = "Saltar  ▶▶"
	boton_saltar.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	boton_saltar.offset_left = -190.0; boton_saltar.offset_right = -20.0; boton_saltar.offset_top = 18.0; boton_saltar.offset_bottom = 74.0
	boton_saltar.add_theme_font_size_override("font_size", 22); boton_saltar.modulate = Color(1, 1, 1, 0.75)
	boton_saltar.pressed.connect(_pedir_saltar)
	cl.add_child(boton_saltar)
	# Confirmación
	panel_confirma = _panel(cl, "¿Seguro que quieres saltar la cinemática?\nEs breve y cuenta de dónde viene todo.")
	var fila := HBoxContainer.new(); fila.alignment = BoxContainer.ALIGNMENT_CENTER; fila.add_theme_constant_override("separation", 24)
	var vbox: VBoxContainer = panel_confirma.get_child(0)
	vbox.add_child(fila)
	var b_no := _boton("Seguir viendo"); b_no.pressed.connect(_cancelar_saltar)
	var b_si := _boton("Sí, saltar"); b_si.pressed.connect(_confirmar_saltar)
	fila.add_child(b_no); fila.add_child(b_si)
	panel_confirma.visible = false
	# Resumen
	panel_resumen = _panel(cl, RESUMEN)
	var b_cont := _boton("Continuar"); b_cont.pressed.connect(_continuar_resumen)
	panel_resumen.get_child(0).add_child(b_cont)
	panel_resumen.visible = false
	titulo = Label.new(); titulo.text = "E C O S   D E L   C O S M O S"; titulo.set_anchors_preset(Control.PRESET_CENTER)
	titulo.offset_left = -560.0; titulo.offset_right = 560.0; titulo.offset_top = -200.0; titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 54); titulo.add_theme_color_override("font_color", Color(0.8, 0.95, 1.0))
	titulo.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9)); titulo.modulate.a = 0.0; cl.add_child(titulo)
	etiqueta_modo = Label.new(); etiqueta_modo.text = ""
	etiqueta_modo.set_anchors_preset(Control.PRESET_CENTER); etiqueta_modo.offset_left = -400.0; etiqueta_modo.offset_right = 400.0
	etiqueta_modo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta_modo.add_theme_font_size_override("font_size", 28)
	cl.add_child(etiqueta_modo)

func _panel(padre: Node, texto: String) -> PanelContainer:
	var p := PanelContainer.new()
	TemaHud.centrar(p, 860.0)
	var sb := StyleBoxFlat.new(); sb.bg_color = Color(0.02, 0.03, 0.07, 0.92); sb.set_corner_radius_all(14); sb.set_border_width_all(2); sb.border_color = Color(0.45, 0.65, 0.95, 0.7)
	sb.content_margin_left = 30; sb.content_margin_right = 30; sb.content_margin_top = 24; sb.content_margin_bottom = 24
	p.add_theme_stylebox_override("panel", sb)
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 22); p.add_child(v)
	var l := Label.new(); l.text = texto; l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l.add_theme_font_size_override("font_size", 24)
	l.add_theme_color_override("font_color", Color(0.88, 0.94, 1.0)); l.custom_minimum_size = Vector2(780, 0)
	v.add_child(l)
	padre.add_child(p)
	TemaHud.encajar_siempre(p, padre.get_viewport())
	return p

func _boton(texto: String) -> Button:
	var b := Button.new(); b.text = texto; b.custom_minimum_size = Vector2(230, 58); b.add_theme_font_size_override("font_size", 22)
	return b

func _crear_audio() -> void:
	musica = AudioStreamPlayer.new(); sting = AudioStreamPlayer.new()
	var m = load("res://audio/tema_cinematica.ogg"); var s = load("res://audio/sting_salto.ogg")
	if m: musica.stream = m
	if s: sting.stream = s
	musica.bus = &"Musica"; sting.bus = &"Efectos"; add_child(musica); add_child(sting)
	# Niveles del catálogo (antes sonaban a 0 dB y eran lo más fuerte del juego; mezcla v2).
	musica.volume_db = float(Sonido.recetas("musica").get("tema_cinematica", {}).get("db", -11.0))
	sting.volume_db = float(Sonido.recetas("efectos").get("sting", {}).get("db", -14.0))
	if musica.stream: musica.play()

# ------------------------------------------------------------------ control de fases
func _mostrar_fase(i: int) -> void:
	fase = i
	for k in raices: raices[k].visible = (k == i or (i == 4 and k == 3))
	get_node("LuzEstrella").visible = (i == 2)
	get_node("LuzSol").visible = (i == 3 or i == 4)
	env.background_color = FONDO_ORIGEN[entorno["tipo"]] if i == 5 else Color(0.008, 0.01, 0.02)
	if i == 4:
		_enfriar_mundo()

func _enfriar_mundo() -> void:
	cuerpo_central.scale = Vector3.ONE * 2.6 * 1.25
	capa_fundida.scale = Vector3.ONE * 2.6 * 1.25 * 1.02
	(capa_fundida.material_override as StandardMaterial3D).albedo_color.a = 0.0
	for p in proyectiles: p["nodo"].visible = false
	for pa in particulas: pa.emitting = false; pa.visible = false
	_crear_lunas(true)

func _crear_lunas(listas: bool) -> void:
	for n in lunas_nodos: n.queue_free()
	lunas_nodos.clear()
	var r: Node3D = raices[3]
	var i := 0
	for d in formacion["datos_lunas"]:
		var nodo := MeshInstance3D.new(); var s := SphereMesh.new(); var rr: float = 0.5 * d["radio_rel"] * 2.6 * 1.25 * 1.1
		s.radius = rr; s.height = rr * 2.0; nodo.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = Color(0.55, 0.53, 0.5).lerp(Color(0.7, 0.62, 0.55), float(i % 3) / 3.0); m.roughness = 1.0
		nodo.material_override = m
		nodo.set_meta("orb", float(d["orbita_rel"]) * 2.6 * 1.25 * 0.5 + 1.4); nodo.set_meta("ang", float(i) * 2.1); nodo.set_meta("sent", d["sentido"]); nodo.set_meta("incl", 0.12 * float(i % 3))
		r.add_child(nodo); lunas_nodos.append(nodo); i += 1

func _process(delta: float) -> void:
	if pausado or terminado: return
	t += delta
	if not en_montaje:
		_orquestar()
		_animar_frases()
	_animar_ondas()
	_animar_sistema(delta)
	_animar_colision(delta)
	_animar_origen()
	_mover_camara()
	for n in lunas_nodos:
		var a: float = n.get_meta("ang") + delta * 0.6 * n.get_meta("sent") / sqrt(n.get_meta("orb") / 4.0)
		n.set_meta("ang", a)
		var o: float = n.get_meta("orb"); var inc: float = n.get_meta("incl")
		n.position = Vector3(cos(a) * o, sin(a) * o * inc, sin(a) * o)
	if captura: _capturar()
	if not en_montaje and t >= DURACION: _terminar()

func _orquestar() -> void:
	# Pide la transición cuando se alcanza el tiempo de cada fase; el cambio ocurre en el pico del efecto.
	for k in range(1, T_FASES.size()):
		if t >= T_FASES[k] - 0.75 and fase < k and not transicion.ocupada:
			var destino := k
			transicion.salto(camara, func(): _mostrar_fase(destino))
			break

func _animar_frases() -> void:
	var idx := -1
	for i in FRASES.size():
		if t >= FRASES[i][0]: idx = i
	if idx != frase_actual and idx >= 0:
		frase_actual = idx
		etiqueta.text = FRASES[idx][1]
		if tween_texto: tween_texto.kill()
		tween_texto = create_tween()
		etiqueta.modulate.a = 0.0
		tween_texto.tween_property(etiqueta, "modulate:a", 1.0, 0.9)
		tween_texto.tween_interval(maxf(1.4, (FRASES[idx + 1][0] if idx + 1 < FRASES.size() else DURACION) - FRASES[idx][0] - 2.4))
		tween_texto.tween_property(etiqueta, "modulate:a", 0.0, 0.9)

func _animar_ondas() -> void:
	# Frentes esféricos: radio crece a velocidad constante; la amplitud cae como 1/r (energía repartida en la esfera).
	for k in raices:
		var fuente: Node = raices[k].get_node_or_null("Fuente")
		if fuente == null or not raices[k].visible: continue
		var vel: float = [28.0, 40.0, 26.0, 24.0][mini(k, 3)]
		var sep: float = [34.0, 30.0, 26.0, 22.0][mini(k, 3)]
		for ch in fuente.get_children():
			var i: int = int(str(ch.name).trim_prefix("Onda"))
			var radio: float = fmod(maxf(t - 0.4 * float(i), 0.0) * vel + float(i) * sep, 360.0)
			ch.scale = Vector3.ONE * maxf(radio, 0.1)
			var a: float = clampf(14.0 / (radio * 0.18 + 6.0), 0.0, 0.7)
			a *= clampf((360.0 - radio) / 80.0, 0.0, 1.0)
			(ch.material_override as ShaderMaterial).set_shader_parameter("alfa", a)

func _animar_origen() -> void:
	if fase != 5: return
	var u := t - 34.2
	celula_cin.position.y = 0.2 + sin(t * 1.3) * 0.05
	# El pulso nace lejos y cruza la escena; al pasar por la célula, ésta se estremece.
	var radio := maxf(t - 35.2, 0.0) * 34.0
	onda_origen.scale = Vector3.ONE * maxf(radio, 0.1)
	var dist := onda_origen.position.distance_to(celula_cin.position)
	var a := clampf(1.0 - radio / 140.0, 0.0, 1.0) * 0.8 if radio > 0.0 else 0.0
	(onda_origen.material_override as ShaderMaterial).set_shader_parameter("alfa", a)
	var sacudida := clampf(1.0 - absf(radio - dist) / 3.0, 0.0, 1.0)
	celula_cin.scale = Vector3.ONE * 0.4 * (1.0 + 0.2 * sacudida * sin(t * 50.0))
	(celula_cin as Criatura).estrem = sacudida
	celula_cin.position.x = -0.4 + 0.05 * sacudida * sin(t * 70.0)
	if t > 37.4: titulo.modulate.a = clampf((t - 37.4) / 1.6, 0.0, 1.0)
	_u_unused(u)

func _u_unused(_u: float) -> void: pass

func _animar_sistema(delta: float) -> void:
	if fase != 2: return
	for n in planetas_sistema:
		var a: float = n.get_meta("ang") + delta * n.get_meta("vel")
		n.set_meta("ang", a)
		var d: float = n.get_meta("dist")
		# El sistema se contrae hacia el punto de encuentro: los orbitales se acercan.
		d = lerpf(d, d * 0.8, clampf((t - 13.0) / 8.0, 0.0, 1.0))
		n.position = Vector3(cos(a) * d, 0.0, sin(a) * d)

func _animar_colision(delta: float) -> void:
	if fase < 3: return
	for p in proyectiles:
		if p["hecho"] or fase == 4: continue
		var u := clampf((t - p["t_salida"]) / (p["t_llegada"] - p["t_salida"]), 0.0, 1.0)
		var ease_u := u * u * (1.0 + 1.2 * (1.0 - u))  # cae acelerando por gravedad
		p["nodo"].position = (p["inicio"] as Vector3).lerp(p["fin"], clampf(ease_u, 0.0, 1.0))
		if u >= 1.0:
			p["hecho"] = true
			_impacto(p)
	if luz_choque.light_energy > 0.0:
		luz_choque.light_energy = maxf(0.0, luz_choque.light_energy - delta * 14.0)
	var mf := capa_fundida.material_override as StandardMaterial3D
	if choques_hechos > 0 and fase == 3:
		var ultimo := T_PRIMER_CHOQUE + T_ENTRE_CHOQUES * float(maxi(formacion["cuerpos"] - 2, 0))
		var calor := 0.0
		if t >= ultimo: calor = clampf(1.0 - (t - ultimo) / 6.0, 0.0, 1.0)
		else: calor = 0.6
		mf.albedo_color.a = calor * 0.8

func _impacto(p: Dictionary) -> void:
	choques_hechos += 1
	luz_choque.light_energy = 18.0
	cuerpo_central.scale *= 1.0 + 0.09 * sqrt(p["radio"])
	p["nodo"].visible = false
	var r: Node3D = raices[3]
	# Onda de choque: cascarón naranja que se expande rápido.
	var sh := _concha_onda(Color(1.0, 0.55, 0.2)); sh.position = p["fin"]; r.add_child(sh)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(sh, "scale", Vector3.ONE * 26.0, 1.6).from(Vector3.ONE * 1.0).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tw.tween_method(func(v): (sh.material_override as ShaderMaterial).set_shader_parameter("alfa", v), 0.9, 0.0, 1.6)
	tw.chain().tween_callback(sh.queue_free)
	# Escombros.
	var pa := CPUParticles3D.new(); pa.one_shot = true; pa.amount = 70; pa.lifetime = 5.0; pa.explosiveness = 1.0
	pa.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE; pa.emission_sphere_radius = 0.6
	pa.direction = (p["fin"] as Vector3).normalized(); pa.spread = 110.0
	pa.initial_velocity_min = 3.0; pa.initial_velocity_max = 11.0; pa.gravity = Vector3.ZERO
	pa.damping_min = 0.5; pa.damping_max = 1.5; pa.scale_amount_min = 0.5; pa.scale_amount_max = 1.6
	var pm := SphereMesh.new(); pm.radius = 0.08; pm.height = 0.16; pm.radial_segments = 6; pm.rings = 3
	var mat := StandardMaterial3D.new(); mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mat.albedo_color = Color(1.0, 0.7, 0.35)
	pm.material = mat; pa.mesh = pm; pa.position = p["fin"]
	r.add_child(pa); pa.emitting = true; particulas.append(pa)

func _mover_camara() -> void:
	var u: float
	match fase:
		0:
			u = clampf(t / 7.0, 0.0, 1.0)
			camara.position = Vector3(0, 40, 380).rotated(Vector3.UP, u * 0.6).lerp(Vector3(0, 30, 160).rotated(Vector3.UP, u * 0.6), u)
			camara.look_at(Vector3(40, 5, -60).lerp(Vector3.ZERO, 0.5))
		1:
			u = clampf((t - 7.0) / 6.0, 0.0, 1.0)
			camara.position = Vector3(0, 150, 260).lerp(Vector3(0, 55, 110), u).rotated(Vector3.UP, u * 0.8)
			camara.look_at(Vector3.ZERO)
		2:
			u = clampf((t - 13.0) / 7.5, 0.0, 1.0)
			camara.position = Vector3(0, 70, 105).lerp(Vector3(0, 28, 62), u).rotated(Vector3.UP, u * 0.6)
			camara.look_at(Vector3.ZERO)
		3:
			u = clampf((t - 20.5) / 9.5, 0.0, 1.0)
			camara.position = Vector3(0, 9, 30).lerp(Vector3(-3, 5, 15), u)
			camara.look_at(Vector3.ZERO)
		5:
			u = clampf((t - 34.2) / 6.0, 0.0, 1.0)
			camara.position = Vector3(-0.2, 0.5, 6.2).lerp(Vector3(-0.35, 0.3, 4.6), u)
			camara.look_at(Vector3(-0.4, 0.2, 3.0))
		_:
			u = clampf((t - 30.0) / 9.0, 0.0, 1.0)
			camara.position = Vector3(-6, 3, 17).lerp(Vector3(-3.5, 1.5, 11), u)
			cuerpo_central.rotation.y = t * 0.12
			camara.look_at(Vector3.ZERO)

# ------------------------------------------------------------------ saltar, resumen y montaje
func _pedir_saltar() -> void:
	if terminado or en_montaje: return
	pausado = true; musica.stream_paused = true
	boton_saltar.visible = false; panel_confirma.visible = true

func _cancelar_saltar() -> void:
	panel_confirma.visible = false; boton_saltar.visible = true
	pausado = false; musica.stream_paused = false

func _confirmar_saltar() -> void:
	panel_confirma.visible = false
	musica.stop()
	etiqueta.modulate.a = 0.0
	panel_resumen.visible = true

func _continuar_resumen() -> void:
	panel_resumen.visible = false
	pausado = false
	_montaje_rapido()

func _montaje_rapido() -> void:
	en_montaje = true
	if sting.stream: sting.play()
	var cortes := [0, 1, 3, 5]
	for c in cortes:
		var destino: int = c
		transicion.salto(camara, func():
			_mostrar_fase(destino)
			if destino == 3:
				t = T_PRIMER_CHOQUE + 0.2
				for p in proyectiles:
					p["hecho"] = false
			if destino == 5: t = 36.0; titulo.modulate.a = 1.0,
			true)
		await get_tree().create_timer(1.05).timeout
	await get_tree().create_timer(0.4).timeout
	_terminar()

## Captura únicamente valores numéricos de la puesta en escena final.
## La escena de juego consume este contexto una vez; nunca se serializa en el guardado.
func _contexto_entrada_jugable() -> Dictionary:
	if not is_instance_valid(camara) or not is_instance_valid(celula_cin):
		return {}
	var direccion := -camara.global_transform.basis.z.normalized()
	var yaw_inicio := atan2(-direccion.x, -direccion.z)
	var pitch_inicio := asin(clampf(direccion.y, -1.0, 1.0))
	var distancia_cinematica := camara.global_position.distance_to(celula_cin.global_position)
	var escala_cinematica := maxf(absf(celula_cin.scale.x), 0.01)
	var escala_jugable := 1.5
	# Igualar el tamaño aparente de la célula al pasar de FOV 60° a FOV 70°.
	var distancia_inicio := maxf(distancia_cinematica, 0.1) * escala_jugable / escala_cinematica
	var fov_inicio := camara.fov
	var fov_final := 70.0
	var distancia_final := distancia_inicio * tan(deg_to_rad(fov_final * 0.5)) / tan(deg_to_rad(fov_inicio * 0.5))
	return {
		"tipo": "protocelula",
		"yaw": yaw_inicio,
		"pitch": pitch_inicio,
		"dist_cam": distancia_inicio,
		"fov_inicio": fov_inicio,
		"fov_final": fov_final,
		"dist_cam_final": distancia_final,
		"altura_inicio": 0.0,
		"altura_final": 0.45,
		"duracion": 1.1
	}

func _terminar() -> void:
	if terminado: return
	terminado = true
	if tween_texto: tween_texto.kill()
	etiqueta.modulate.a = 0.0
	boton_saltar.visible = false
	_mostrar_fase(5)
	if captura:
		_capturar_final()
		return
	await get_tree().create_timer(1.2).timeout
	var contexto := _contexto_entrada_jugable()
	# La capa global del cargador funde la escena en el pico; Transicion no vuelve a tocar esta cámara.
	transicion.salto_escena(camara, func():
		Cargador.ir_a(Etapas.escena_de(Etapas.inicial()), false, "partida", contexto)
	)

func _capturar() -> void:
	for ts in [4.0, 7.35, 10.0, 16.0, 19.0, 23.0, 25.0, 26.0, 28.0, 31.5, 35.0, 36.7, 39.5]:
		if t >= ts and not capturas_hechas.has(ts):
			capturas_hechas[ts] = true
			get_viewport().get_texture().get_image().save_png("/tmp/claude-0/cap_%s.png" % str(ts).replace(".", "_"))

func _capturar_final() -> void:
	get_viewport().get_texture().get_image().save_png("/tmp/claude-0/cap_fin.png")
	get_tree().quit()
