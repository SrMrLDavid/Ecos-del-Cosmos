extends Node3D
## Entrada 003: primer mundo jugable. Caminas por la superficie del mundo nacido de la colisión,
## con gravedad hacia el centro, ciclo día/noche, las lunas de la formación y tres balizas de Eco que debes encontrar.
## El mundo jugable es una versión a escala reducida del planeta real (datos reales en el panel).

const SEMILLA := 20261206
const RADIO := 90.0
const DIA_SEG := 160.0
const N_BALIZAS := 3

var universo: Universo
var mundo: Dictionary
var planeta: Dictionary
var formacion: Dictionary
var terreno: Terreno
var jugador: Jugador
var camara: Camera3D
var luz: DirectionalLight3D
var env: Environment
var perfil_entorno: PerfilEntornoPlanetario
var estrellas: MeshInstance3D
var disco_sol: MeshInstance3D
var lunas: Array = []
var balizas: Array = []
var recogidas := 0
var t := 0.0
var pitch := 0.0
var captura := false
var hecho_cap := {}
# entrada
var tactil := EntradaTactil.new(0.45)
var sens_tactil := 0.006
var sens_raton := 0.004
# interfaz
var l_info: Label
var l_flecha: Label
var l_dist: Label
var l_aviso: Label
var l_ayuda: Label
var b_saltar: Button
var circulo_joy: Panel
var s_recoger: AudioStreamPlayer
var s_baliza: AudioStreamPlayer
var panner_baliza: AudioEffectPanner
var bus_baliza_idx := -1

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	Partida.asegurar()
	perfil_entorno = PerfilEntornoPlanetario.new()
	var pm := Partida.mundo()
	universo = pm["universo"]; mundo = pm["mundo"]; planeta = pm["planeta"]; formacion = pm["formacion"]
	terreno = Terreno.new(Partida.semilla + 3, RADIO, 11.0, planeta["familia"] == "oceanico")
	_crear_mundo()
	_crear_cielo()
	_crear_lunas()
	_crear_balizas()
	jugador = Jugador.new(terreno, planeta["gravedad_g"], Vector3(0.3, 0.9, 0.4))
	camara = Camera3D.new(); camara.far = 20000.0; camara.near = 0.05; camara.fov = 72.0; add_child(camara)
	_crear_ui()
	s_recoger = AudioStreamPlayer.new(); s_recoger.stream = load("res://audio/eco_recogido.ogg"); add_child(s_recoger)
	_aviso("Algo llama a lo lejos. Escúchalo.", 5.0)

func _crear_mundo() -> void:
	var mi := MeshInstance3D.new(); mi.mesh = terreno.malla(110)
	var m := StandardMaterial3D.new(); m.vertex_color_use_as_albedo = true; m.roughness = 1.0
	mi.material_override = m; add_child(mi)
	env = Environment.new(); env.background_mode = Environment.BG_COLOR
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.fog_enabled = true; env.fog_density = 0.004
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	luz = DirectionalLight3D.new(); luz.light_energy = 1.6; add_child(luz)

func _crear_cielo() -> void:
	var rng := RandomNumberGenerator.new(); rng.seed = SEMILLA
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for i in 1800:
		var d := Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized()
		pos.append(d * 9000.0); col.append(Color(0.7, 0.8, 1.0).lerp(Color(1, 0.9, 0.75), rng.randf()) * rng.randf_range(0.5, 1.0))
	var arr := []; arr.resize(Mesh.ARRAY_MAX); arr[Mesh.ARRAY_VERTEX] = pos; arr[Mesh.ARRAY_COLOR] = col
	var am := ArrayMesh.new(); am.add_surface_from_arrays(Mesh.PRIMITIVE_POINTS, arr)
	var mat := StandardMaterial3D.new(); mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.vertex_color_use_as_albedo = true; mat.use_point_size = true; mat.point_size = 2.5
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.no_depth_test = false
	estrellas = MeshInstance3D.new(); estrellas.mesh = am; estrellas.material_override = mat; add_child(estrellas)
	var sm := SphereMesh.new(); sm.radius = 90.0; sm.height = 180.0
	disco_sol = MeshInstance3D.new(); disco_sol.mesh = sm
	var ms := StandardMaterial3D.new(); ms.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ms.albedo_color = mundo["datos_sistema"]["estrella"]["color"] * 1.2
	disco_sol.material_override = ms; add_child(disco_sol)

func _crear_lunas() -> void:
	var i := 0
	for d in formacion["datos_lunas"]:
		var mi := MeshInstance3D.new(); var sm := SphereMesh.new()
		var r: float = 6.0 + 26.0 * d["radio_rel"]
		sm.radius = r; sm.height = r * 2.0; sm.radial_segments = 32; sm.rings = 16; mi.mesh = sm
		var m := StandardMaterial3D.new(); m.albedo_color = Color(0.6, 0.57, 0.53).lerp(Color(0.75, 0.68, 0.6), float(i % 3) / 3.0); m.roughness = 1.0
		mi.material_override = m; add_child(mi)
		mi.set_meta("orb", 380.0 + 130.0 * float(d["orbita_rel"])); mi.set_meta("ang", float(i) * 2.3 + 0.8)
		mi.set_meta("sent", d["sentido"]); mi.set_meta("incl", 0.15 + 0.1 * float(i))
		lunas.append(mi); i += 1

func _crear_balizas() -> void:
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 21
	var sh := Shader.new()
	sh.code = "shader_type spatial; render_mode unshaded, blend_add, cull_disabled, depth_draw_never;\nuniform float alfa = 0.5;\nvoid fragment(){ float f = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 2.0); ALBEDO = vec3(0.6,0.85,1.0); ALPHA = clamp(f*alfa,0.0,1.0); }"
	for i in N_BALIZAS:
		var dir := Vector3(rng.randfn(), rng.randfn(), rng.randfn()).normalized()
		# Las dos primeras cerca del inicio, la última más lejos.
		if i == 0: dir = (Vector3(0.3, 0.9, 0.4).normalized() + Vector3(0.35, 0.0, -0.1)).normalized()
		elif i == 1: dir = (Vector3(0.3, 0.9, 0.4).normalized() + Vector3(-0.3, -0.35, 0.3)).normalized()
		var n := Node3D.new(); n.position = dir * terreno.radio_suelo(dir)
		var ref := Vector3.RIGHT if absf(dir.x) < 0.9 else Vector3.UP
		var bx := ref.cross(dir).normalized()
		n.basis = Basis(bx, dir, bx.cross(dir).normalized())
		var pilar := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.25; cm.bottom_radius = 0.7; cm.height = 12.0
		pilar.mesh = cm; pilar.position = dir * 0.0 + n.basis.y * 6.0
		var mp := StandardMaterial3D.new(); mp.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mp.albedo_color = Color(0.7, 0.9, 1.0)
		pilar.material_override = mp; n.add_child(pilar)
		var concha := MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 1.0; sm.height = 2.0; sm.radial_segments = 32; sm.rings = 16
		concha.mesh = sm; concha.position = n.basis.y * 6.0
		var msh := ShaderMaterial.new(); msh.shader = sh; concha.material_override = msh; concha.name = "Concha"; n.add_child(concha)
		var luz_b := OmniLight3D.new(); luz_b.light_color = Color(0.6, 0.85, 1.0); luz_b.light_energy = 2.5; luz_b.omni_range = 22.0; luz_b.position = n.basis.y * 8.0; n.add_child(luz_b)
		add_child(n)
		balizas.append({"nodo": n, "activa": i == 0, "concha": concha, "dir": dir})
		n.visible = (i == 0)
	# Solo hay una baliza activa a la vez. Un reproductor no espacial evita el
	# AudioStreamPlayer3D, que en Godot 4.7.2 actualiza datos de mezcla por panning.
	s_baliza = AudioStreamPlayer.new()
	var st = load("res://audio/baliza_eco.ogg")
	if st:
		if st is AudioStreamOggVorbis: st.loop = true
		s_baliza.stream = st
	s_baliza.bus = &"BalizaEspacial"
	add_child(s_baliza)
	bus_baliza_idx = AudioServer.get_bus_index("BalizaEspacial")
	if bus_baliza_idx >= 0 and AudioServer.get_bus_effect_count(bus_baliza_idx) > 0:
		panner_baliza = AudioServer.get_bus_effect(bus_baliza_idx, 0) as AudioEffectPanner
	if s_baliza.stream != null:
		s_baliza.play()

func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	l_info = Label.new(); l_info.position = Vector2(18, 12); l_info.add_theme_font_size_override("font_size", 18)
	l_info.add_theme_color_override("font_color", Color(0.85, 0.93, 1.0)); l_info.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	cl.add_child(l_info)
	l_flecha = Label.new(); l_flecha.text = "▲"; l_flecha.add_theme_font_size_override("font_size", 46)
	l_flecha.add_theme_color_override("font_color", Color(0.6, 0.9, 1.0)); l_flecha.set_anchors_preset(Control.PRESET_CENTER_TOP)
	l_flecha.offset_top = 14; l_flecha.offset_left = -40; l_flecha.offset_right = 40; l_flecha.custom_minimum_size = Vector2(80, 60)
	l_flecha.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_flecha.pivot_offset = Vector2(40, 30)
	cl.add_child(l_flecha)
	l_dist = Label.new(); l_dist.set_anchors_preset(Control.PRESET_CENTER_TOP); l_dist.offset_top = 76; l_dist.offset_left = -60; l_dist.offset_right = 60
	l_dist.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_dist.add_theme_font_size_override("font_size", 22)
	l_dist.add_theme_color_override("font_color", Color(0.6, 0.9, 1.0)); l_dist.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	cl.add_child(l_dist)
	l_aviso = Label.new(); l_aviso.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	l_aviso.offset_left = -480; l_aviso.offset_right = 480; l_aviso.offset_top = -160; l_aviso.offset_bottom = -90
	l_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_aviso.add_theme_font_size_override("font_size", 26); l_aviso.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9)); l_aviso.modulate.a = 0.0
	cl.add_child(l_aviso)
	l_ayuda = Label.new(); l_ayuda.text = "Mover: stick izquierdo / WASD · Mirar: arrastrar a la derecha / ratón (clic izq.) · Saltar: botón / Espacio"
	l_ayuda.position = Vector2(18, 690); l_ayuda.add_theme_font_size_override("font_size", 14); l_ayuda.modulate = Color(1, 1, 1, 0.55)
	cl.add_child(l_ayuda)
	b_saltar = Button.new(); b_saltar.text = "Saltar"; b_saltar.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	b_saltar.offset_left = -190; b_saltar.offset_right = -30; b_saltar.offset_top = -170; b_saltar.offset_bottom = -60
	b_saltar.add_theme_font_size_override("font_size", 26); b_saltar.modulate = Color(1, 1, 1, 0.7)
	b_saltar.button_down.connect(func(): jugador.saltar())
	b_saltar.focus_mode = Control.FOCUS_NONE
	cl.add_child(b_saltar)
	circulo_joy = Panel.new(); circulo_joy.size = Vector2(150, 150); circulo_joy.visible = false
	var sb := StyleBoxFlat.new(); sb.bg_color = Color(1, 1, 1, 0.10); sb.set_corner_radius_all(75); sb.set_border_width_all(2); sb.border_color = Color(1, 1, 1, 0.4)
	circulo_joy.add_theme_stylebox_override("panel", sb); circulo_joy.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(circulo_joy)

func _aviso(texto: String, seg: float) -> void:
	l_aviso.text = texto
	var tw := create_tween(); l_aviso.modulate.a = 0.0
	tw.tween_property(l_aviso, "modulate:a", 1.0, 0.6); tw.tween_interval(seg); tw.tween_property(l_aviso, "modulate:a", 0.0, 0.8)

# ------------------------------------------------------------------ entrada
func _unhandled_input(ev: InputEvent) -> void:
	var vs := get_viewport().get_visible_rect().size
	var g := tactil.procesar(ev, vs, [b_saltar.get_global_rect()])
	Entrada.tactil_mover = tactil.mov
	circulo_joy.visible = tactil.activo
	if tactil.activo: circulo_joy.position = tactil.origen - Vector2(75, 75)
	if g != Vector2.ZERO: _mirar(g * sens_tactil)
	if ev is InputEventMouseMotion:
		if ev.device != -1 and (ev.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0:
			_mirar(ev.relative * sens_raton)
	elif Entrada.es(ev, "accion"):
		jugador.saltar()

func _exit_tree() -> void:
	Entrada.tactil_mover = Vector2.ZERO

func _mirar(rel: Vector2) -> void:
	jugador.girar(-rel.x)
	pitch = clampf(pitch - rel.y, -1.3, 1.3)

# ------------------------------------------------------------------ bucle
func _process(delta: float) -> void:
	t += delta
	var mov := Entrada.mover()
	if captura: mov = _auto_captura(delta)
	jugador.paso(delta, mov, 7.0)
	var up := jugador.arriba()
	var der := jugador.adelante.cross(up).normalized()
	var base := Basis(der, up, -jugador.adelante).orthonormalized()
	camara.global_transform = Transform3D(base.rotated(der, pitch), jugador.pos + up * jugador.altura_ojos)
	_ciclo_dia()
	_mover_lunas(delta)
	_actualizar_audio_baliza()
	_balizas(delta)
	_hud()
	if captura: _capturar()

func _auto_captura(_delta: float) -> Vector2:
	# Solo para las capturas: camina hacia la baliza activa para comprobar el render.
	for b in balizas:
		if b["activa"]:
			var up := jugador.arriba()
			var h: Vector3 = (b["nodo"] as Node3D).position - jugador.pos
			h = (h - up * h.dot(up)).normalized()
			var ang := jugador.adelante.signed_angle_to(h, up)
			jugador.girar(clampf(ang, -0.04, 0.04))
			pitch = 0.08 if t < 14.0 else 0.75
	return Vector2(0, 1)

func _dir_sol() -> Vector3:
	var a := t / DIA_SEG * TAU + 1.1
	return Vector3(cos(a), 0.28, sin(a)).normalized()

func _ciclo_dia() -> void:
	var s := _dir_sol()
	var elev := jugador.arriba().dot(s)        # >0 de día en la posición del jugador
	luz.look_at_from_position(Vector3.ZERO, -s, Vector3.UP) if absf(s.dot(Vector3.UP)) < 0.99 else null
	var atmosfera := str(planeta.get("atmosfera", "ninguna"))
	var temperatura_k := float(planeta.get("temperatura_k", 0.0))
	var atmosfera_compatible := atmosfera == "nitrogeno_oxigeno" and temperatura_k >= 250.0 and temperatura_k <= 330.0
	if atmosfera_compatible and perfil_entorno != null:
		var fase_solar := t / DIA_SEG * TAU + 1.1
		var velocidad_solar := Vector3(-sin(fase_solar), 0.0, cos(fase_solar))
		var sol_subiendo := jugador.arriba().dot(velocidad_solar) > 0.0
		var clave := PerfilEntornoPlanetario.seleccionar_clave(elev, sol_subiendo)
		if perfil_entorno.aplicar(env, luz, clave, elev):
			env.fog_light_color = perfil_entorno.color_cielo_actual()
			estrellas.global_position = camara.global_position
			(estrellas.material_override as StandardMaterial3D).albedo_color.a = 1.0 - smoothstep(-0.12, 0.25, elev)
			disco_sol.global_position = camara.global_position + s * 8000.0
			return
		perfil_entorno.restaurar_fallback(env)
	# Fallback original: mundos sin atmósfera templada o si falla la carga HDRI.
	var dia := smoothstep(-0.12, 0.25, elev)
	var crepusculo := clampf(1.0 - absf(elev) * 5.0, 0.0, 1.0)
	var azul := Color(0.34, 0.55, 0.85) if planeta["atmosfera"] == "nitrogeno_oxigeno" else Color(0.6, 0.45, 0.35)
	var cielo := Color(0.012, 0.015, 0.03).lerp(azul, dia).lerp(Color(0.95, 0.5, 0.25), crepusculo * 0.55)
	env.background_color = cielo
	env.fog_light_color = cielo
	env.ambient_light_color = Color(0.1, 0.12, 0.2).lerp(Color(0.5, 0.55, 0.65), dia)
	env.ambient_light_energy = lerpf(0.5, 1.0, dia)
	luz.light_energy = 1.6 * smoothstep(-0.05, 0.2, elev)
	luz.light_color = Color(1, 1, 1).lerp(Color(1.0, 0.65, 0.4), crepusculo)
	estrellas.global_position = camara.global_position
	(estrellas.material_override as StandardMaterial3D).albedo_color.a = 1.0 - dia
	disco_sol.global_position = camara.global_position + s * 8000.0

func _mover_lunas(delta: float) -> void:
	for m in lunas:
		var a: float = m.get_meta("ang") + delta * 0.045 * m.get_meta("sent") / sqrt(m.get_meta("orb") / 400.0)
		m.set_meta("ang", a)
		var o: float = m.get_meta("orb"); var inc: float = m.get_meta("incl")
		m.position = Vector3(cos(a) * o, sin(a) * o * sin(inc), sin(a) * o * cos(inc))

func _actualizar_audio_baliza() -> void:
	if not is_instance_valid(s_baliza) or bus_baliza_idx < 0:
		return
	var activa: Dictionary = {}
	for b in balizas:
		if b["activa"]:
			activa = b
			break
	if activa.is_empty():
		if s_baliza.playing: s_baliza.stop()
		AudioServer.set_bus_volume_db(bus_baliza_idx, -60.0)
		return
	var nodo: Node3D = activa["nodo"]
	var origen := nodo.global_position + nodo.global_transform.basis.y * 6.0
	var delta := origen - camara.global_position
	var distancia := delta.length()
	var pan := 0.0
	if distancia > 0.001:
		pan = delta.normalized().dot(camara.global_transform.basis.x.normalized())
	if is_instance_valid(panner_baliza):
		panner_baliza.pan = clampf(pan, -1.0, 1.0)
	# Aproximación auditable del modelo inverso: tamaño de fuente 6 y corte a 260 m.
	var distancia_base := maxf(distancia, 6.0)
	var ganancia := minf(1.0, 6.0 / distancia_base)
	ganancia *= clampf((260.0 - distancia) / 40.0, 0.0, 1.0)
	var db := maxf(linear_to_db(maxf(ganancia, 0.0001)) + 2.0, -60.0)
	AudioServer.set_bus_volume_db(bus_baliza_idx, db)
	if s_baliza.stream != null and not s_baliza.playing:
		s_baliza.play()

func _balizas(_delta: float) -> void:
	for b in balizas:
		if not b["activa"]: continue
		var k := 1.0 + fmod(t * 0.9, 1.0) * 5.0
		(b["concha"] as MeshInstance3D).scale = Vector3.ONE * k
		((b["concha"] as MeshInstance3D).material_override as ShaderMaterial).set_shader_parameter("alfa", 0.9 * (1.0 - fmod(t * 0.9, 1.0)))
		if jugador.pos.distance_to((b["nodo"] as Node3D).position) < 4.0:
			_recoger(b)
			break

func _recoger(b: Dictionary) -> void:
	b["activa"] = false
	(b["nodo"] as Node3D).visible = false
	recogidas += 1
	s_recoger.play()
	if recogidas < N_BALIZAS:
		var sig: Dictionary = balizas[recogidas]
		sig["activa"] = true
		(sig["nodo"] as Node3D).visible = true
		# El reproductor único s_baliza sigue la nueva baliza en _actualizar_audio_baliza().
		_aviso("Un eco responde. (%d de %d) Hay otro más allá." % [recogidas, N_BALIZAS], 4.0)
	else:
		_aviso("Los tres ecos se reúnen en ti. La señal sabe que estás aquí.\n— Continuará en la Entrada 004 —", 9.0)

func _hud() -> void:
	var horas := fmod(t / DIA_SEG * float(planeta["rotacion_horas"]), float(planeta["rotacion_horas"]))
	l_info.text = "%s  ·  g %.2f  ·  %d K  ·  día de %.0f h\nHora local aprox.: %02d:%02d   Lunas: %d   Ecos: %d/%d" % [
		planeta["nombre"], planeta["gravedad_g"], int(planeta["temperatura_k"]), planeta["rotacion_horas"],
		int(horas), int(fmod(horas, 1.0) * 60.0), formacion["lunas"], recogidas, N_BALIZAS]
	# Flecha hacia la baliza activa
	var obj: Variant = null
	for b in balizas:
		if b["activa"]: obj = b
	l_flecha.visible = obj != null
	if obj != null:
		var up := jugador.arriba()
		var hacia: Vector3 = (obj["nodo"] as Node3D).position - jugador.pos
		hacia = (hacia - up * hacia.dot(up))
		if hacia.length() > 0.01:
			hacia = hacia.normalized()
			var ang := jugador.adelante.signed_angle_to(hacia, up)
			l_flecha.rotation = -ang
		l_dist.text = "%d m" % int(jugador.pos.distance_to((obj["nodo"] as Node3D).position))
	l_dist.visible = obj != null

func _capturar() -> void:
	for ts in [3.0, 9.0, 13.0, 20.0]:
		if t >= ts and not hecho_cap.has(ts):
			hecho_cap[ts] = true
			get_viewport().get_texture().get_image().save_png("/tmp/claude-0/jug_%d.png" % int(ts))
	if t >= 20.5: get_tree().quit()
