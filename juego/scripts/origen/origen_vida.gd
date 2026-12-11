extends Node3D
## Fase de origen de la vida en 3D volumétrico: la célula nada en todas direcciones (arriba/abajo incluidos),
## con niebla de profundidad, partículas y un modelado suave generado por código. HUD limpio y táctil.

const FONDO := {
	"fumarola_hidrotermal": Color(0.01, 0.04, 0.09), "poza_de_marea": Color(0.07, 0.15, 0.13),
	"poza_termal": Color(0.12, 0.09, 0.06), "oceano_bajo_hielo": Color(0.02, 0.06, 0.12), "gotas_atmosfericas": Color(0.2, 0.12, 0.06)}
const COL_MOL := [Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)]

var sim: SimOrigen
var entorno: Dictionary
var planeta: Dictionary
var criatura: Criatura
var hijas_nodos: Array = []
var camara: Camera3D
var pivote: Node3D
var env: Environment
var yaw := 0.0
var pitch := -0.25
var dist_cam := 7.0
var captura := false
var l_dieta: Label
var hecho_cap := {}
var t := 0.0
var direccion_nado := Vector3(0, 0, -1)
var multi: Array = []         # MultiMeshInstance3D por tipo de molécula
var onda: MeshInstance3D
var luz_vent: OmniLight3D
var luz_uv: MeshInstance3D
var rayo_luz: OmniLight3D
var rayo_malla: MeshInstance3D
var genoma: Dictionary
var guardado_fin := false
# entrada
var id_joy := -1
var origen_joy := Vector2.ZERO
var mov_tactil := Vector2.ZERO
var id_mirar := -1
var sube := false
var baja := false
# interfaz
var l_lugar: Label
var l_obj: Label
var barras: Array = []
var l_cargas: Array = []
var b_membrana: ProgressBar
var l_adn: Label
var l_ecos: Label
var b_accion: Button
var b_sube: Button
var b_baja: Button
var l_aviso: Label
var flecha: Label
var destello: ColorRect
var panel_evo: PanelContainer
var botones_evo := {}
var panel_fin: PanelContainer
var circulo_joy: Panel
var snd_amb: AudioStreamPlayer
var snd_pulso: AudioStreamPlayer
var snd_burb: AudioStreamPlayer
var snd_evo: AudioStreamPlayer
var temblor := 0.0

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	if captura: Cargador.fundir_a(0.0, 0.01)
	Partida.asegurar()
	var m := Partida.mundo()
	planeta = m["planeta"]; entorno = m["entorno"]
	sim = SimOrigen.new(entorno["tipo"], Partida.semilla)
	genoma = Genoma.inicial(Partida.semilla)
	if Ajustes.nivel() >= 2: get_viewport().msaa_3d = Viewport.MSAA_2X
	_crear_mundo()
	_crear_moleculas()
	criatura = Criatura.new(); add_child(criatura); criatura.aplicar(genoma)
	camara = Camera3D.new(); camara.far = 1200.0; camara.fov = 70.0; camara.near = 0.05; add_child(camara)
	_crear_ui()
	_crear_audio()
	_aviso("%s.\nReúne lípidos, aminoácidos y nucleótidos. Evita el peligro. A lo lejos, algo late." % entorno["titulo"], 7.0)

# ------------------------------------------------------------------ mundo
func _crear_mundo() -> void:
	var tipo: String = entorno["tipo"]
	env = Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = FONDO[tipo]
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = (FONDO[tipo] as Color).lerp(Color.WHITE, 0.45)
	env.ambient_light_energy = 0.9
	env.fog_enabled = true; env.fog_light_color = FONDO[tipo]; env.fog_density = 0.011
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	var sol := DirectionalLight3D.new(); sol.rotation_degrees = Vector3(-60, 30, 0); sol.light_energy = 0.55; sol.light_color = Color(0.7, 0.85, 1.0); add_child(sol)
	if tipo in ["fumarola_hidrotermal", "poza_termal", "oceano_bajo_hielo", "poza_de_marea"]: _suelo(tipo)
	if tipo in ["fumarola_hidrotermal", "poza_termal", "oceano_bajo_hielo"]: _chimenea(tipo)
	if tipo == "poza_de_marea" or tipo == "oceano_bajo_hielo": _techo(tipo)
	if tipo == "gotas_atmosfericas": _gotas()
	_nieve_marina()
	onda = MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 1.0; sm.height = 2.0; sm.radial_segments = 48; sm.rings = 24; onda.mesh = sm
	var sh := Shader.new()
	sh.code = "shader_type spatial; render_mode unshaded, blend_add, cull_disabled, depth_draw_never, fog_disabled;\nuniform float alfa = 0.5;\nvoid fragment(){ float f = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 2.0); ALBEDO = vec3(0.6,0.9,1.0); ALPHA = clamp(f*alfa,0.0,1.0); }"
	var ms := ShaderMaterial.new(); ms.shader = sh; onda.material_override = ms; onda.visible = false; add_child(onda)

func _suelo(tipo: String) -> void:
	var base := PlaneMesh.new(); base.size = Vector2(SimOrigen.ANCHO, SimOrigen.PROF); base.subdivide_width = 60; base.subdivide_depth = 60
	var arr := base.get_mesh_arrays(); var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var col := PackedColorArray(); col.resize(v.size())
	var ru := FastNoiseLite.new(); ru.seed = Partida.semilla; ru.frequency = 0.03; ru.fractal_octaves = 3
	var c0: Color = {"fumarola_hidrotermal": Color(0.07, 0.07, 0.09), "poza_termal": Color(0.25, 0.2, 0.14), "oceano_bajo_hielo": Color(0.08, 0.1, 0.14), "poza_de_marea": Color(0.3, 0.27, 0.2)}[tipo]
	for i in v.size():
		var h := (ru.get_noise_2d(v[i].x, v[i].z) * 0.5 + 0.5) * 3.2
		v[i] = Vector3(v[i].x + SimOrigen.ANCHO * 0.5, h, v[i].z + SimOrigen.PROF * 0.5)
		col[i] = c0 * (0.6 + 0.6 * h / 3.2)
	arr[Mesh.ARRAY_VERTEX] = v; arr[Mesh.ARRAY_COLOR] = col
	var tmp := ArrayMesh.new(); tmp.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var st := SurfaceTool.new(); st.create_from(tmp, 0); st.generate_normals()
	var mi := MeshInstance3D.new(); mi.mesh = st.commit()
	var mat := StandardMaterial3D.new(); mat.vertex_color_use_as_albedo = true; mat.roughness = 1.0; mi.material_override = mat; add_child(mi)

func _chimenea(_tipo: String) -> void:
	var f := sim.fuente
	var cono := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 1.4; cm.bottom_radius = 7.5; cm.height = 9.0; cono.mesh = cm
	var mr := StandardMaterial3D.new(); mr.albedo_color = Color(0.08, 0.06, 0.07); mr.roughness = 1.0; cono.material_override = mr
	cono.position = f + Vector3(0, 3.0, 0); add_child(cono)
	var punta := MeshInstance3D.new(); var sp := SphereMesh.new(); sp.radius = 1.7; sp.height = 3.4; punta.mesh = sp
	var mp := StandardMaterial3D.new(); mp.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mp.albedo_color = Color(1.0, 0.6, 0.25); punta.material_override = mp
	punta.position = f + Vector3(0, 7.8, 0); add_child(punta)
	luz_vent = OmniLight3D.new(); luz_vent.light_color = Color(1.0, 0.6, 0.3); luz_vent.light_energy = 2.6; luz_vent.omni_range = 55.0; luz_vent.position = f + Vector3(0, 9, 0); add_child(luz_vent)
	var pen := CPUParticles3D.new(); pen.amount = int(140 * Ajustes.factor_particulas()); pen.lifetime = 7.0; pen.preprocess = 7.0; pen.position = f + Vector3(0, 8.5, 0)
	pen.direction = Vector3.UP; pen.spread = 14.0; pen.initial_velocity_min = 3.0; pen.initial_velocity_max = 7.0; pen.gravity = Vector3.ZERO
	pen.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE; pen.emission_sphere_radius = 1.2; pen.scale_amount_min = 0.5; pen.scale_amount_max = 1.8
	var pm := SphereMesh.new(); pm.radius = 0.25; pm.height = 0.5; pm.radial_segments = 6; pm.rings = 3
	var pmat := StandardMaterial3D.new(); pmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; pmat.albedo_color = Color(1.0, 0.65, 0.3, 0.55); pmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	pm.material = pmat; pen.mesh = pm
	var gr := Gradient.new(); gr.colors = PackedColorArray([Color(1.0, 0.8, 0.4, 0.9), Color(1.0, 0.4, 0.1, 0.5), Color(0.3, 0.2, 0.2, 0.0)]); gr.offsets = PackedFloat32Array([0.0, 0.4, 1.0])
	pen.color_ramp = gr; add_child(pen)

func _techo(tipo: String) -> void:
	var q := MeshInstance3D.new(); var pl := PlaneMesh.new(); pl.size = Vector2(SimOrigen.ANCHO * 2.0, SimOrigen.PROF * 2.0); q.mesh = pl
	var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_color = Color(1.0, 0.95, 0.5, 0.35) if tipo == "poza_de_marea" else Color(0.8, 0.92, 1.0, 0.6)
	q.material_override = m; q.position = Vector3(SimOrigen.ANCHO * 0.5, SimOrigen.ALTO + 0.5, SimOrigen.PROF * 0.5); add_child(q); luz_uv = q

func _gotas() -> void:
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 77
	for i in 55:
		var mi := MeshInstance3D.new(); var s := SphereMesh.new(); var r := rng.randf_range(2.0, 7.0); s.radius = r; s.height = r * 2.0; s.radial_segments = 16; s.rings = 8; mi.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = Color(1.0, 0.8, 0.5, 0.12); m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; m.emission_enabled = true; m.emission = Color(0.9, 0.5, 0.2) * 0.25
		mi.material_override = m; mi.position = Vector3(rng.randf() * SimOrigen.ANCHO, rng.randf() * SimOrigen.ALTO, rng.randf() * SimOrigen.PROF); add_child(mi)
	rayo_luz = OmniLight3D.new(); rayo_luz.light_color = Color(1, 0.95, 0.8); rayo_luz.omni_range = 70.0; rayo_luz.light_energy = 0.0; add_child(rayo_luz)
	rayo_malla = MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.35; cm.bottom_radius = 0.35; cm.height = 400.0; rayo_malla.mesh = cm
	var mm := StandardMaterial3D.new(); mm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mm.albedo_color = Color(1, 1, 0.9); rayo_malla.material_override = mm; rayo_malla.visible = false; add_child(rayo_malla)

var nieve: CPUParticles3D
func _nieve_marina() -> void:
	nieve = CPUParticles3D.new(); nieve.amount = int(220 * Ajustes.factor_particulas()); nieve.lifetime = 12.0; nieve.preprocess = 12.0; nieve.local_coords = false
	nieve.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX; nieve.emission_box_extents = Vector3(40, 25, 40)
	nieve.direction = Vector3.UP; nieve.spread = 180.0; nieve.initial_velocity_min = 0.2; nieve.initial_velocity_max = 0.9; nieve.gravity = Vector3.ZERO
	var sm := SphereMesh.new(); sm.radius = 0.07; sm.height = 0.14; sm.radial_segments = 6; sm.rings = 3
	var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.albedo_color = Color(0.8, 0.95, 1.0, 0.35); mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	sm.material = mt; nieve.mesh = sm; add_child(nieve)

func _crear_moleculas() -> void:
	var mallas := [CapsuleMesh.new(), PrismMesh.new(), TorusMesh.new()]
	(mallas[0] as CapsuleMesh).radius = 0.28; (mallas[0] as CapsuleMesh).height = 1.1
	(mallas[1] as PrismMesh).size = Vector3(0.7, 0.8, 0.5)
	(mallas[2] as TorusMesh).inner_radius = 0.2; (mallas[2] as TorusMesh).outer_radius = 0.4
	for k in 3:
		var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = mallas[k]; mm.instance_count = SimOrigen.N_MOLECULAS / 3
		var mat := StandardMaterial3D.new(); mat.albedo_color = COL_MOL[k]; mat.emission_enabled = true; mat.emission = COL_MOL[k]; mat.emission_energy_multiplier = 1.1; mat.roughness = 0.4
		(mallas[k] as Mesh).material = mat
		var mi := MultiMeshInstance3D.new(); mi.multimesh = mm; add_child(mi); multi.append(mi)

# ------------------------------------------------------------------ interfaz
func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	destello = ColorRect.new(); destello.color = Color(0.6, 0.9, 1.0, 0.0); destello.set_anchors_preset(Control.PRESET_FULL_RECT); destello.mouse_filter = Control.MOUSE_FILTER_IGNORE; cl.add_child(destello)
	# tarjeta superior izquierda: lugar y objetivo
	var tarjeta := TemaHud.panel(0.5); tarjeta.position = Vector2(16, 14); cl.add_child(tarjeta)
	var vb := VBoxContainer.new(); vb.add_theme_constant_override("separation", 2); tarjeta.add_child(vb)
	l_lugar = TemaHud.etiqueta("", 15, TemaHud.TENUE); vb.add_child(l_lugar)
	l_obj = TemaHud.etiqueta("", 20); vb.add_child(l_obj)
	# esquina superior derecha: ADN y ecos
	var der := TemaHud.panel(0.5); der.set_anchors_preset(Control.PRESET_TOP_RIGHT); der.offset_left = -190; der.offset_right = -16; der.offset_top = 14; cl.add_child(der)
	var vd := VBoxContainer.new(); der.add_child(vd)
	l_adn = TemaHud.etiqueta("ADN 0", 22, Color(1.0, 0.85, 0.4)); vd.add_child(l_adn)
	l_ecos = TemaHud.etiqueta("Pulsos 0/3", 16, TemaHud.ACENTO); vd.add_child(l_ecos)
	l_dieta = TemaHud.etiqueta("", 13, TemaHud.TENUE); l_dieta.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l_dieta.custom_minimum_size = Vector2(150, 0); vd.add_child(l_dieta)
	# brújula del pulso (mecanorreceptor)
	flecha = TemaHud.etiqueta("◀", 40, TemaHud.ACENTO); flecha.set_anchors_preset(Control.PRESET_CENTER_TOP); flecha.offset_top = 70; flecha.offset_left = -30; flecha.offset_right = 30
	flecha.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; flecha.pivot_offset = Vector2(30, 28); flecha.visible = false; cl.add_child(flecha)
	# abajo: membrana + química
	var abajo := TemaHud.panel(0.5); abajo.set_anchors_preset(Control.PRESET_CENTER_BOTTOM); abajo.offset_left = -260; abajo.offset_right = 260; abajo.offset_top = -108; abajo.offset_bottom = -16; cl.add_child(abajo)
	var vab := VBoxContainer.new(); vab.add_theme_constant_override("separation", 6); abajo.add_child(vab)
	var fm := HBoxContainer.new(); fm.add_theme_constant_override("separation", 10); vab.add_child(fm)
	fm.add_child(TemaHud.etiqueta("Membrana", 14, TemaHud.TENUE))
	b_membrana = TemaHud.barra(Color(0.5, 1.0, 0.85), 360, 9); b_membrana.size_flags_vertical = Control.SIZE_SHRINK_CENTER; fm.add_child(b_membrana)
	var fq := HBoxContainer.new(); fq.add_theme_constant_override("separation", 18); fq.alignment = BoxContainer.ALIGNMENT_CENTER; vab.add_child(fq)
	var nombres := ["Lípidos", "Aminoácidos", "Nucleótidos"]
	for k in 3:
		var c := VBoxContainer.new(); c.add_theme_constant_override("separation", 2); fq.add_child(c)
		var l := TemaHud.etiqueta(nombres[k], 13, COL_MOL[k]); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; c.add_child(l)
		var b := TemaHud.barra(COL_MOL[k], 140, 8, float(SimOrigen.NECESARIAS)); c.add_child(b); barras.append(b); l_cargas.append(l)
	# aviso
	l_aviso = TemaHud.etiqueta("", 24); l_aviso.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	l_aviso.offset_left = -500; l_aviso.offset_right = 500; l_aviso.offset_top = -200; l_aviso.offset_bottom = -120
	l_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l_aviso.modulate.a = 0.0; cl.add_child(l_aviso)
	# botones de acción y vertical (derecha)
	b_accion = TemaHud.boton("Dividir", 22, true); b_accion.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	b_accion.offset_left = -176; b_accion.offset_right = -24; b_accion.offset_top = -176; b_accion.offset_bottom = -24; b_accion.visible = false
	b_accion.pressed.connect(_accion); cl.add_child(b_accion)
	b_sube = TemaHud.boton("▲", 24, true); b_sube.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	b_sube.offset_left = -270; b_sube.offset_right = -190; b_sube.offset_top = -170; b_sube.offset_bottom = -90
	b_sube.button_down.connect(func(): sube = true); b_sube.button_up.connect(func(): sube = false); cl.add_child(b_sube)
	b_baja = TemaHud.boton("▼", 24, true); b_baja.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	b_baja.offset_left = -270; b_baja.offset_right = -190; b_baja.offset_top = -80; b_baja.offset_bottom = 0; b_baja.offset_bottom = -10
	b_baja.button_down.connect(func(): baja = true); b_baja.button_up.connect(func(): baja = false); cl.add_child(b_baja)
	circulo_joy = Panel.new(); circulo_joy.size = Vector2(150, 150); circulo_joy.visible = false; circulo_joy.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := StyleBoxFlat.new(); sb.bg_color = Color(1, 1, 1, 0.08); sb.set_corner_radius_all(75); sb.set_border_width_all(2); sb.border_color = Color(1, 1, 1, 0.35)
	circulo_joy.add_theme_stylebox_override("panel", sb); cl.add_child(circulo_joy)
	# panel de evolución
	panel_evo = TemaHud.panel(0.88); panel_evo.set_anchors_preset(Control.PRESET_CENTER); panel_evo.offset_left = -330; panel_evo.offset_right = 330; panel_evo.offset_top = -230; panel_evo.offset_bottom = 230
	var ve := VBoxContainer.new(); ve.add_theme_constant_override("separation", 10); panel_evo.add_child(ve)
	ve.add_child(TemaHud.etiqueta("Evolución", 28, TemaHud.ACENTO))
	ve.add_child(TemaHud.etiqueta("Gasta ADN para que tu cuerpo cambie. Cada parte nace y crece poco a poco.", 15, TemaHud.TENUE))
	for pn in Genoma.PARTES.keys():
		var b := TemaHud.boton("", 18); b.alignment = HORIZONTAL_ALIGNMENT_LEFT; b.custom_minimum_size = Vector2(0, 54)
		b.pressed.connect(func(): _evolucionar(pn)); ve.add_child(b); botones_evo[pn] = b
	var bc := TemaHud.boton("Cerrar", 18); bc.pressed.connect(func(): panel_evo.visible = false); ve.add_child(bc)
	panel_evo.visible = false; cl.add_child(panel_evo)
	# panel final
	panel_fin = TemaHud.panel(0.9); panel_fin.set_anchors_preset(Control.PRESET_CENTER); panel_fin.offset_left = -400; panel_fin.offset_right = 400; panel_fin.offset_top = -170; panel_fin.offset_bottom = 170
	var vf := VBoxContainer.new(); vf.add_theme_constant_override("separation", 14); panel_fin.add_child(vf)
	var lf := TemaHud.etiqueta("Hay vida.\nDos células donde antes no había ninguna, y algo que vibra a lo lejos y que aún no entienden.\n\nSigue nadando y evolucionando: la siguiente etapa llegará en próximas entradas.", 20)
	lf.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; lf.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; lf.custom_minimum_size = Vector2(740, 0); vf.add_child(lf)
	var b1 := TemaHud.boton("Seguir nadando", 20); b1.pressed.connect(func(): panel_fin.visible = false); vf.add_child(b1)
	var b2 := TemaHud.boton("Explorar la superficie (demo)", 20); b2.pressed.connect(func(): Cargador.ir_a("res://escenas/juego.tscn", true)); vf.add_child(b2)
	var b3 := TemaHud.boton("Volver al menú", 20); b3.pressed.connect(func(): Cargador.ir_a("res://escenas/menu.tscn", false)); vf.add_child(b3)
	panel_fin.visible = false; cl.add_child(panel_fin)

func _crear_audio() -> void:
	snd_amb = AudioStreamPlayer.new(); var a = load("res://audio/ambiente_origen.ogg"); if a: a.loop = true; snd_amb.stream = a
	snd_amb.volume_db = -8.0; snd_amb.bus = &"Musica"; add_child(snd_amb); snd_amb.play()
	snd_pulso = AudioStreamPlayer.new(); snd_pulso.stream = load("res://audio/pulso_eco.ogg"); snd_pulso.bus = &"Efectos"; snd_pulso.volume_db = -10.0; add_child(snd_pulso)
	snd_burb = AudioStreamPlayer.new(); snd_burb.stream = load("res://audio/burbuja.ogg"); snd_burb.bus = &"Efectos"; snd_burb.volume_db = -14.0; add_child(snd_burb)
	snd_evo = AudioStreamPlayer.new(); snd_evo.stream = load("res://audio/eco_recogido.ogg"); snd_evo.bus = &"Efectos"; snd_evo.volume_db = -8.0; add_child(snd_evo)

func _aviso(texto: String, seg: float) -> void:
	l_aviso.text = texto
	var tw := create_tween(); l_aviso.modulate.a = 0.0
	tw.tween_property(l_aviso, "modulate:a", 1.0, 0.6); tw.tween_interval(seg); tw.tween_property(l_aviso, "modulate:a", 0.0, 0.8)

# ------------------------------------------------------------------ acciones
func _accion() -> void:
	if sim.fase == "lista":
		if sim.dividir():
			b_accion.visible = false
			_aviso("La membrana se estrecha… y se parte en dos. Ahora hay dos.", 4.0)
			_hijas()
	elif sim.fase in ["dividida", "completo"]:
		panel_evo.visible = not panel_evo.visible
		_refrescar_evo()

func _hijas() -> void:
	for h in hijas_nodos: h.queue_free()
	hijas_nodos.clear()
	for i in 2:
		var h := Criatura.new(); add_child(h); h.aplicar(genoma); h.scale = Vector3.ONE * 0.85; hijas_nodos.append(h)

func _refrescar_evo() -> void:
	for pn in botones_evo:
		var b: Button = botones_evo[pn]
		var p: Dictionary = Genoma.PARTES[pn]
		if sim.tiene(pn): b.text = "%s — ya evolucionado" % p["nombre"]; b.disabled = true
		else: b.text = "%s  (%d ADN)\n%s" % [p["nombre"], p["coste"], p["texto"]]; b.disabled = not sim.puede_evolucionar(pn)

func _evolucionar(pn: String) -> void:
	if not sim.evolucionar(pn): return
	genoma = Genoma.con_parte(genoma, pn)
	criatura.aplicar(genoma, true, 4)
	for h in hijas_nodos: h.aplicar(genoma)
	snd_evo.play(); _refrescar_evo()
	_aviso("Algo nuevo crece en tu cuerpo: %s." % Genoma.PARTES[pn]["nombre"], 3.5)

# ------------------------------------------------------------------ entrada
func _unhandled_input(ev: InputEvent) -> void:
	var vs := get_viewport().get_visible_rect().size
	if ev is InputEventScreenTouch:
		if ev.pressed:
			if ev.position.x < vs.x * 0.42 and id_joy == -1:
				id_joy = ev.index; origen_joy = ev.position; circulo_joy.visible = true; circulo_joy.position = ev.position - Vector2(75, 75)
			elif ev.position.x >= vs.x * 0.42 and id_mirar == -1:
				id_mirar = ev.index
		else:
			if ev.index == id_joy: id_joy = -1; mov_tactil = Vector2.ZERO; circulo_joy.visible = false
			if ev.index == id_mirar: id_mirar = -1
	elif ev is InputEventScreenDrag:
		if ev.index == id_joy:
			var d: Vector2 = (ev.position - origen_joy) / 70.0
			mov_tactil = Vector2(d.x, -d.y).limit_length(1.0)
		elif ev.index == id_mirar:
			_mirar(ev.relative * 0.006)
	elif ev is InputEventMouseMotion:
		if ev.device != -1 and (ev.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0: _mirar(ev.relative * 0.004)
	elif ev is InputEventKey and ev.pressed and ev.keycode == KEY_SPACE:
		_accion()
	elif ev is InputEventMouseButton and ev.pressed and ev.device != -1:
		if ev.button_index == MOUSE_BUTTON_WHEEL_UP: dist_cam = maxf(4.5, dist_cam - 0.7)
		elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN: dist_cam = minf(16.0, dist_cam + 0.7)

func _mirar(rel: Vector2) -> void:
	yaw -= rel.x
	pitch = clampf(pitch - rel.y, -1.3, 1.3)

func _teclas() -> Vector2:
	var v := Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP): v.y += 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN): v.y -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT): v.x += 1
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT): v.x -= 1
	return v

# ------------------------------------------------------------------ bucle
func _process(delta: float) -> void:
	t += delta
	var base := Basis.from_euler(Vector3(pitch, yaw, 0.0))
	var mov := Vector3.ZERO
	var m2 := mov_tactil + _teclas()
	mov = (-base.z * m2.y + base.x * m2.x)
	if sube or Input.is_key_pressed(KEY_E) or Input.is_key_pressed(KEY_SHIFT): mov += Vector3.UP
	if baja or Input.is_key_pressed(KEY_Q) or Input.is_key_pressed(KEY_CTRL): mov += Vector3.DOWN
	if captura: mov = _auto()
	var fase_antes := sim.fase
	sim.paso(delta, mov)
	_eventos(fase_antes)
	_actualizar_visual(delta, base)
	_actualizar_ui()
	if captura: _capturar()

func _eventos(fase_antes: String) -> void:
	for c in sim.comidas: criatura.ingerir(c["pos"], COL_MOL[int(c["tipo"])])
	sim.comidas.clear()
	if sim.evento_recoger:
		sim.evento_recoger = false; snd_burb.pitch_scale = randf_range(0.9, 1.25); snd_burb.play()
	if sim.pulso_emitido:
		sim.pulso_emitido = false; snd_pulso.volume_db = -14.0; snd_pulso.play(); onda.visible = true
	if sim.estremecimiento > 0.98:
		snd_pulso.volume_db = -3.0; snd_pulso.play(); _aviso("Algo vibra…", 2.5)
		destello.color.a = 0.25; create_tween().tween_property(destello, "color:a", 0.0, 0.7)
	if sim.fase == "lista" and fase_antes != "lista":
		b_accion.text = "Dividir"; b_accion.visible = true
		_aviso("La química está completa. Ya puedes dividirte.", 5.0)
	if sim.fase == "completo" and not guardado_fin:
		guardado_fin = true; Partida.etapa = "origen_completo"; Partida.pulsos = sim.pulsos_sentidos; Partida.guardar()
		panel_fin.visible = true

func _actualizar_visual(delta: float, base: Basis) -> void:
	# la criatura mira hacia donde nada
	if sim.vel.length() > 0.8:
		direccion_nado = direccion_nado.slerp(sim.vel.normalized(), clampf(delta * 5.0, 0.0, 1.0)).normalized()
	var arriba := Vector3.UP if absf(direccion_nado.dot(Vector3.UP)) < 0.97 else Vector3.RIGHT
	criatura.global_transform = Transform3D(Basis.looking_at(direccion_nado, arriba).scaled(Vector3.ONE * 1.5), sim.pos)
	criatura.estrem = sim.estremecimiento
	l_dieta.text = Genoma.dieta(genoma)
	criatura.avanzar(sim.vel, delta)
	for i in hijas_nodos.size():
		var h: Node3D = hijas_nodos[i]
		var off := Vector3(sin(t * 0.8 + i * 3.0) * 2.2 + (3.0 if i == 0 else -3.0), cos(t * 0.6 + i) * 0.9, sin(t * 0.5 + i) * 2.0)
		h.global_position = (sim.hijas[i] as Vector3) if false else sim.pos + off + Vector3(0, 0, 0)
		h.global_transform.basis = Basis.looking_at(direccion_nado.rotated(Vector3.UP, 0.4 * (1 if i == 0 else -1)), Vector3.UP).scaled(Vector3.ONE * 0.85)
	var cuenta := [0, 0, 0]
	for mo in sim.moleculas:
		var k: int = mo["tipo"]; var mm: MultiMesh = (multi[k] as MultiMeshInstance3D).multimesh
		var j: int = cuenta[k]; cuenta[k] += 1
		if j >= mm.instance_count: continue
		var b := Basis.from_euler(Vector3(t * 0.7 + j, t * 0.5 + j * 2.0, 0.0))
		mm.set_instance_transform(j, Transform3D(b, mo["pos"]))
	# cámara en tercera persona con suavizado
	var objetivo := sim.pos + base.z * dist_cam + Vector3(0, 0.45, 0)
	camara.global_position = camara.global_position.lerp(objetivo, clampf(delta * 6.0, 0.0, 1.0))
	camara.global_transform.basis = base
	if sim.estremecimiento > 0.0:
		camara.global_position += Vector3(randf_range(-1, 1), randf_range(-1, 1), randf_range(-1, 1)) * 0.12 * sim.estremecimiento
	nieve.global_position = sim.pos
	# pulso del Eco
	if sim.radio_pulso >= 0.0:
		onda.global_position = sim.origen_pulso; onda.scale = Vector3.ONE * maxf(sim.radio_pulso, 0.1)
		(onda.material_override as ShaderMaterial).set_shader_parameter("alfa", clampf(1.0 - sim.radio_pulso / 350.0, 0.0, 1.0) * 0.8)
	else: onda.visible = false
	# entorno vivo
	if luz_vent: luz_vent.light_energy = 2.4 + 0.5 * sin(t * 3.0)
	if luz_uv and entorno["tipo"] == "poza_de_marea": (luz_uv.material_override as StandardMaterial3D).albedo_color.a = 0.15 + 0.3 * (0.5 + 0.5 * sin(t * 0.35))
	if rayo_luz:
		rayo_luz.light_energy = 0.0; rayo_malla.visible = false
		for r in sim.rayos:
			if r["t"] > 0.25 and r["t"] < 0.9:
				rayo_luz.global_position = r["pos"]; rayo_luz.light_energy = 6.0 * (1.0 - (r["t"] - 0.25) / 0.65)
				rayo_malla.global_position = (r["pos"] as Vector3) + Vector3(0, 200, 0); rayo_malla.visible = true

func _actualizar_ui() -> void:
	l_lugar.text = "%s  ·  %s" % [entorno["titulo"], planeta["nombre"]]
	match sim.fase:
		"quimica": l_obj.text = "Reúne la química de la vida"
		"lista": l_obj.text = "Divídete"
		"dividida": l_obj.text = "Sobrevive y siente los pulsos (%d/%d)" % [sim.pulsos_sentidos, SimOrigen.PULSOS_META]
		_: l_obj.text = "Hay vida"
	b_membrana.value = sim.membrana
	for k in 3: (barras[k] as ProgressBar).value = sim.carga[k]
	l_adn.text = "ADN %d" % sim.adn
	l_ecos.text = "Pulsos %d/%d" % [sim.pulsos_sentidos, SimOrigen.PULSOS_META]
	if sim.fase in ["dividida", "completo"]:
		b_accion.text = "Evolucionar"; b_accion.visible = true
	flecha.visible = sim.tiene("mecanorreceptor") and sim.radio_pulso >= 0.0
	if flecha.visible:
		var loc := camara.global_transform.basis.inverse() * sim.direccion_pulso()
		flecha.rotation = atan2(-loc.y, loc.x) + PI

func _auto() -> Vector3:
	# Solo capturas: la célula recolecta, se divide, evoluciona y revisa su cuerpo.
	if sim.fase == "lista": _accion()
	if sim.fase in ["dividida", "completo"]:
		for pn in Genoma.PARTES.keys():
			if sim.puede_evolucionar(pn): _evolucionar(pn); break
	var mejor := Vector3.ZERO; var dm := 1e9
	for mo in sim.moleculas:
		if sim.fase == "quimica" and sim.carga[mo["tipo"]] >= SimOrigen.NECESARIAS: continue
		var d: float = ((mo["pos"] as Vector3) - sim.pos).length() + 40.0 * sim.peligro_en(mo["pos"])
		if d < dm: dm = d; mejor = mo["pos"]
	if panel_fin.visible: panel_fin.visible = false
	if t >= 45.0: dist_cam = 5.2
	panel_evo.visible = t >= 69.0 and t < 72.0
	if panel_evo.visible: _refrescar_evo()
	yaw += 0.004
	return (mejor - sim.pos).normalized()

func _capturar() -> void:
	for ts in [5.0, 20.0, 45.0, 70.0, 100.0]:
		if t >= ts and not hecho_cap.has(ts):
			hecho_cap[ts] = true
			get_viewport().get_texture().get_image().save_png("/tmp/claude-0/o3_%d.png" % int(ts))
	if t >= 100.5: get_tree().quit()
