extends Node3D
## Cinemática de inicio: universo → galaxia → sistema → planeta → llegada del Eco.
## Todo se construye por código a partir de la semilla; no hay recursos pesados.

const SEMILLA := 20261206
const FASES := [
	{"t": 0.0, "texto": "El universo"},
	{"t": 9.0, "texto": "Una galaxia"},
	{"t": 19.0, "texto": "Un sistema solar"},
	{"t": 28.0, "texto": "Un mundo"},
	{"t": 36.0, "texto": "Una señal antigua cruza el cosmos…"},
	{"t": 46.0, "texto": "Algo escucha."},
]
const DURACION := 54.0

var universo: Universo
var mundo: Dictionary
var camara: Camera3D
var etiqueta: Label
var pista: Label
var raices := {}
var t := 0.0
var fase_actual := -1
var eco_anillos: Array = []
var audio: AudioStreamPlayer
var generador: AudioStreamGeneratorPlayback
var fase_audio := 0.0
var captura := false
var capturas_hechas := {}
var planeta_nodo: Node3D
var estrella_pos := Vector3.ZERO

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	universo = Universo.new(SEMILLA)
	mundo = universo.buscar_mundo_inicial(0)
	_crear_ambiente()
	_crear_universo()
	_crear_galaxia()
	_crear_sistema()
	_crear_planeta()
	_crear_ui()
	_crear_audio()
	_mostrar_fase(0)

func _crear_ambiente() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.008, 0.01, 0.02)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.12, 0.14, 0.2)
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	camara = Camera3D.new(); camara.far = 100000.0; camara.near = 0.05; camara.fov = 60.0
	add_child(camara)
	var luz := OmniLight3D.new(); luz.light_energy = 9.0; luz.omni_range = 900.0; luz.omni_attenuation = 0.6; luz.name = "LuzEstrella"
	add_child(luz)
	var sol := DirectionalLight3D.new(); sol.name = "LuzSol"; sol.light_energy = 1.6; sol.rotation_degrees = Vector3(-25, 140, 0); add_child(sol)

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
	var g := GradientTexture2D.new()
	g.fill = GradientTexture2D.FILL_RADIAL
	g.fill_from = Vector2(0.5, 0.5); g.fill_to = Vector2(1.0, 0.5)
	var gr := Gradient.new()
	gr.colors = PackedColorArray([Color(color.r, color.g, color.b, alfa), Color(color.r, color.g, color.b, 0.0)])
	g.gradient = gr; g.width = 128; g.height = 128
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat.albedo_texture = g
	mat.no_depth_test = false
	var mi := MeshInstance3D.new(); mi.mesh = q; mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

func _crear_universo() -> void:
	var r := Node3D.new(); add_child(r); raices["universo"] = r
	var rng := RandomNumberGenerator.new(); rng.seed = SEMILLA
	var pos := PackedVector3Array(); var col := PackedColorArray()
	# Red cósmica: las galaxias se agrupan en filamentos y dejan vacíos.
	for f in 90:
		var a := Vector3(rng.randfn(0, 260), rng.randfn(0, 120), rng.randfn(0, 260))
		var b := Vector3(rng.randfn(0, 260), rng.randfn(0, 120), rng.randfn(0, 260))
		for k in 60:
			var u := rng.randf()
			var p := a.lerp(b, u) + Vector3(rng.randfn(0, 5), rng.randfn(0, 5), rng.randfn(0, 5))
			pos.append(p)
			col.append(Color(0.6, 0.7, 1.0).lerp(Color(1.0, 0.85, 0.7), rng.randf()) * rng.randf_range(0.5, 1.0))
	r.add_child(_puntos(pos, col, 2.5))

func _crear_galaxia() -> void:
	var r := Node3D.new(); add_child(r); raices["galaxia"] = r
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
	# Agujero negro supermasivo: esfera oscura con disco de acreción brillante.
	var bh := MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 1.6; sm.height = 3.2; bh.mesh = sm
	var mn := StandardMaterial3D.new(); mn.albedo_color = Color.BLACK; mn.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bh.material_override = mn; r.add_child(bh)
	var disco := MeshInstance3D.new(); var tm := TorusMesh.new(); tm.inner_radius = 2.2; tm.outer_radius = 5.0
	disco.mesh = tm; disco.scale = Vector3(1, 0.03, 1)
	var md := StandardMaterial3D.new(); md.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; md.albedo_color = Color(1.0, 0.7, 0.35)
	disco.material_override = md; r.add_child(disco)
	var halo := _luz_suave(Color(1.0, 0.7, 0.4), 30.0, 0.8); r.add_child(halo)

func _crear_sistema() -> void:
	var r := Node3D.new(); add_child(r); raices["sistema"] = r
	var e: Dictionary = mundo["datos_sistema"]["estrella"]
	var est := MeshInstance3D.new(); var sm := SphereMesh.new()
	var rad: float = clampf(e["radio_rsol"] * 2.0, 1.0, 6.0)
	sm.radius = rad; sm.height = rad * 2.0; est.mesh = sm
	var me := StandardMaterial3D.new(); me.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; me.albedo_color = e["color"]
	est.material_override = me; r.add_child(est)
	r.add_child(_luz_suave(e["color"], rad * 9.0, 0.9))
	var n := 0
	for p in mundo["datos_sistema"]["planetas"]:
		var dist: float = 14.0 + n * 11.0
		var ang := float(n) * 1.7
		var nodo := FormasPlaneta.construir(p, SEMILLA + n)
		nodo.position = Vector3(cos(ang) * dist, 0.0, sin(ang) * dist)
		nodo.scale = Vector3.ONE * clampf(p["radio_tierras"] * 2.2, 1.4, 7.0)
		r.add_child(nodo)
		var orbita := MeshInstance3D.new(); var tm := TorusMesh.new(); tm.inner_radius = dist - 0.03; tm.outer_radius = dist + 0.03
		orbita.mesh = tm; orbita.scale = Vector3(1, 0.01, 1)
		var mo := StandardMaterial3D.new(); mo.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mo.albedo_color = Color(0.4, 0.5, 0.7, 1.0)
		orbita.material_override = mo; r.add_child(orbita)
		n += 1

func _crear_planeta() -> void:
	var r := Node3D.new(); add_child(r); raices["planeta"] = r
	var p: Dictionary = mundo["datos_sistema"]["planetas"][mundo["planeta"]]
	planeta_nodo = FormasPlaneta.construir(p, SEMILLA + 99)
	planeta_nodo.scale = Vector3.ONE * 3.0
	r.add_child(planeta_nodo)
	# Eco: anillos que se expanden desde lejos y alcanzan el planeta.
	for i in 5:
		var a := MeshInstance3D.new(); var tm := TorusMesh.new(); tm.inner_radius = 0.98; tm.outer_radius = 1.0
		a.mesh = tm; a.rotation_degrees = Vector3(90, 0, 0)
		var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; m.albedo_color = Color(0.6, 0.85, 1.0, 0.0)
		a.material_override = m; a.visible = false
		a.position = Vector3(-40, 5, -14)
		r.add_child(a); eco_anillos.append(a)

func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	etiqueta = Label.new()
	etiqueta.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	etiqueta.offset_top = -120.0; etiqueta.offset_left = -400.0; etiqueta.offset_right = 400.0; etiqueta.offset_bottom = -70.0
	etiqueta.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta.add_theme_font_size_override("font_size", 28)
	etiqueta.add_theme_color_override("font_color", Color(0.85, 0.92, 1.0))
	cl.add_child(etiqueta)
	pista = Label.new(); pista.text = "Espacio: saltar cinemática"
	pista.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	pista.offset_left = -300.0; pista.offset_top = -34.0; pista.offset_right = -12.0; pista.offset_bottom = -8.0
	pista.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	pista.add_theme_font_size_override("font_size", 14); pista.modulate = Color(1, 1, 1, 0.45)
	cl.add_child(pista)

func _crear_audio() -> void:
	audio = AudioStreamPlayer.new()
	var s := AudioStreamGenerator.new(); s.mix_rate = 22050.0; s.buffer_length = 0.4
	audio.stream = s; add_child(audio); audio.play()
	generador = audio.get_stream_playback()

func _llenar_audio() -> void:
	if generador == null: return
	var base := 98.0 + float(SEMILLA % 40)
	var libres := generador.get_frames_available()
	var dt := 1.0 / 22050.0
	for i in libres:
		var tt := t + float(i) * dt
		var volumen := 0.0
		# Un zumbido de fondo muy bajo; el Eco aparece desde la fase 4.
		volumen += 0.03 * sin(TAU * 55.0 * tt)
		if tt > FASES[4]["t"]:
			var local := fmod(tt - FASES[4]["t"], 4.0)
			var env := exp(-local * 0.9) * minf(local * 6.0, 1.0)
			var crecer := clampf((tt - FASES[4]["t"]) / 8.0, 0.2, 1.0)
			var v := sin(TAU * base * tt) + 0.5 * sin(TAU * base * 1.5 * tt) + 0.25 * sin(TAU * base * 2.01 * tt)
			volumen += 0.18 * env * crecer * v
		generador.push_frame(Vector2(volumen, volumen))

func _mostrar_fase(i: int) -> void:
	fase_actual = i
	etiqueta.text = FASES[i]["texto"]
	var clave: String = ["universo", "galaxia", "sistema", "planeta", "planeta", "planeta"][i]
	for k in raices: raices[k].visible = (k == clave)
	get_node("LuzEstrella").visible = (clave == "sistema")
	get_node("LuzSol").visible = (clave == "planeta")

func _process(delta: float) -> void:
	t += delta
	_llenar_audio()
	var i := fase_actual
	for k in range(FASES.size() - 1, -1, -1):
		if t >= FASES[k]["t"]:
			i = k; break
	if i != fase_actual: _mostrar_fase(i)
	_mover_camara()
	_animar_eco()
	if captura: _capturar()
	if t >= DURACION: _terminar()

func _mover_camara() -> void:
	var u: float
	match fase_actual:
		0:
			u = t / 9.0
			camara.position = Vector3(0, 40, 380).rotated(Vector3.UP, u * 0.6).lerp(Vector3(0, 30, 120).rotated(Vector3.UP, u * 0.6), u)
			camara.look_at(Vector3.ZERO)
		1:
			u = (t - 9.0) / 10.0
			camara.position = Vector3(0, 150, 260).lerp(Vector3(0, 40, 90), u).rotated(Vector3.UP, u * 0.9)
			camara.look_at(Vector3.ZERO)
		2:
			u = (t - 19.0) / 9.0
			camara.position = Vector3(0, 90, 130).lerp(Vector3(0, 12, 60), u).rotated(Vector3.UP, u * 0.7)
			camara.look_at(Vector3.ZERO)
		_:
			u = clampf((t - 28.0) / 26.0, 0.0, 1.0)
			camara.position = Vector3(-3, 1.6, 10).lerp(Vector3(-1.2, 0.8, 6.2), u)
			planeta_nodo.rotation.y = t * 0.15
			camara.look_at(Vector3.ZERO)

func _animar_eco() -> void:
	if t < FASES[4]["t"]:
		for a in eco_anillos: a.visible = false
		return
	var local := t - FASES[4]["t"]
	for i in eco_anillos.size():
		var a: MeshInstance3D = eco_anillos[i]
		var ciclo := fmod(local - float(i) * 0.9, 6.0)
		if local - float(i) * 0.9 < 0.0 or ciclo < 0.0:
			a.visible = false; continue
		a.visible = true
		var avance := ciclo / 6.0
		a.position = Vector3(-40, 5, -14).lerp(Vector3(0, 0, 0), avance)
		var esc := 2.0 + avance * 13.0
		a.scale = Vector3.ONE * esc
		var mat := a.material_override as StandardMaterial3D
		mat.albedo_color.a = (1.0 - avance) * 0.8

func _capturar() -> void:
	for ts in [4.0, 13.0, 23.0, 31.0, 42.0, 50.0]:
		if t >= ts and not capturas_hechas.has(ts):
			capturas_hechas[ts] = true
			var img := get_viewport().get_texture().get_image()
			img.save_png("/tmp/claude-0/cap_%d.png" % int(ts))

func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.pressed and (ev.keycode == KEY_SPACE or ev.keycode == KEY_ENTER or ev.keycode == KEY_ESCAPE):
		_terminar()

func _terminar() -> void:
	set_process(false)
	etiqueta.text = "Fin de la cinemática. Aquí empieza el despertar (Entrada 002)."
	if captura: get_tree().quit()
