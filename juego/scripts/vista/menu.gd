extends Node3D
## Menú principal: escena viva (la célula nada entre partículas y burbujas de luz), logo con brillo,
## botones de vidrio con icono, tarjeta de novedades y opciones de calidad y volumen.

const NOVEDADES := "ORIGIN 001 (PROTOTYPE)\\nNueva generación: mundo celular sin paredes, corrientes y escala real, pausa con contador de rendimiento."
const SOMBRA_LOGO := """
shader_type canvas_item;
uniform float alto = 100.0;
varying vec2 lp;
void vertex() { lp = VERTEX; }
void fragment() {
	float u = clamp(lp.y / alto, 0.0, 1.0);
	vec3 col = mix(vec3(1.0, 0.97, 0.72), vec3(0.3, 0.95, 0.95), pow(u, 0.9));
	float s = pow(max(0.0, 1.0 - abs(lp.x * 0.0016 + lp.y * 0.0009 - (fract(TIME * 0.16) * 2.6 - 0.5)) * 9.0), 2.0);
	COLOR = vec4(col + vec3(s) * 0.55, COLOR.a);
}
"""

var env: Environment
var camara: Camera3D
var criatura: Criatura
var nieve: CPUParticles3D
var luces: CPUParticles3D
var mols: Array = []
var t := 0.0
var tp_prev := Vector3.ZERO
var captura := false
var cap_hecho := {}
var rng := RandomNumberGenerator.new()
var snd_amb: AudioStreamPlayer
var snd_click: AudioStreamPlayer
var snd_eco: AudioStreamPlayer
var prox_eco := 6.0
var columna: VBoxContainer
var logo_a: Label
var logo_b: Label
var logo_c: Label
var logo_d: Label
var panel_opc: PanelContainer
var panel_conf: PanelContainer
var l_conf: Label
var b_si: Button
var botones_calidad := {}
var l_detectado: Label
var boton_restaurar: Button
var tarjeta: PanelContainer

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	rng.seed = 2026
	Ajustes.preparar_buses()
	_crear_escena()
	_crear_ui()
	_crear_audio()
	Cargador.fundir_a(0.0, 0.01)

# ------------------------------------------------------------------ escena 3D viva
func _crear_escena() -> void:
	env = Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = Color(0.015, 0.1, 0.16)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = Color(0.35, 0.6, 0.7); env.ambient_light_energy = 0.9
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	camara = Camera3D.new(); camara.fov = 62.0; camara.far = 300.0; add_child(camara); camara.position = Vector3(0, 0.4, 7.0); camara.h_offset = -2.4
	_etapas()

## Cada pieza del fondo se crea por separado, con la interfaz ya visible. Si el dispositivo se cierra durante una,
## la próxima vez se omite sola (ver Ajustes.etapa_*), así el menú siempre abre.
func _etapas() -> void:
	await get_tree().create_timer(0.4).timeout
	var lista := [["niebla", _et_niebla], ["luz", _et_luz], ["particulas", _et_nieve], ["moleculas", _et_moleculas], ["destellos", _et_luces], ["criatura", _et_criatura]]
	for e in lista:
		var n: String = e[0]
		if not Ajustes.etapa_activa(n) and n != "criatura": continue
		var propia := n == "criatura"      # la criatura lleva sus propias etapas de comprobación
		if not propia: Ajustes.etapa_inicio(n)
		(e[1] as Callable).call()
		for i in 6: await get_tree().process_frame
		if not propia: Ajustes.etapa_fin(n)
		await get_tree().create_timer(0.15).timeout

func _et_niebla() -> void:
	env.fog_enabled = true; env.fog_light_color = Color(0.02, 0.16, 0.24); env.fog_density = 0.035

func _et_luz() -> void:
	var sol := DirectionalLight3D.new(); sol.rotation_degrees = Vector3(-55, 25, 0); sol.light_energy = 0.9; sol.light_color = Color(0.75, 0.95, 1.0); add_child(sol)

func _et_criatura() -> void:
	var g := Genoma.inicial(Partida.semilla if Partida.semilla != 0 else 4242)
	g = Genoma.con_parte(g, "flagelo")      # masa blanda con cola; sin espinas rígidas
	criatura = Criatura.new(); add_child(criatura); criatura.aplicar(g); criatura.scale = Vector3.ONE * 1.5

func _et_nieve() -> void:
	nieve = CPUParticles3D.new(); nieve.amount = int(160 * Ajustes.factor_particulas()); nieve.lifetime = 10.0; nieve.preprocess = 10.0
	nieve.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX; nieve.emission_box_extents = Vector3(14, 8, 12); nieve.direction = Vector3.UP; nieve.spread = 180.0
	nieve.initial_velocity_min = 0.1; nieve.initial_velocity_max = 0.5; nieve.gravity = Vector3.ZERO
	var sm := SphereMesh.new(); sm.radius = 0.04; sm.height = 0.08; sm.radial_segments = 6; sm.rings = 3
	var mt := StandardMaterial3D.new(); mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mt.albedo_color = Color(0.85, 1.0, 1.0, 0.4); mt.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	sm.material = mt; nieve.mesh = sm; add_child(nieve)

func _et_luces() -> void:
	luces = CPUParticles3D.new(); luces.amount = int(26 * Ajustes.factor_particulas()) + 4; luces.lifetime = 14.0; luces.preprocess = 14.0
	luces.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX; luces.emission_box_extents = Vector3(12, 6, 8); luces.position = Vector3(0, 0, -4)
	luces.direction = Vector3.UP; luces.spread = 20.0; luces.initial_velocity_min = 0.3; luces.initial_velocity_max = 0.8; luces.gravity = Vector3.ZERO
	luces.scale_amount_min = 0.5; luces.scale_amount_max = 2.2
	var q := QuadMesh.new(); q.size = Vector2(1.0, 1.0)
	var mq := StandardMaterial3D.new(); mq.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mq.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mq.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mq.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED; mq.albedo_texture = TemaHud.brillo(Color(0.7, 1.0, 1.0), 0.35); q.material = mq; luces.mesh = q; add_child(luces)

func _et_moleculas() -> void:
	var cm := CapsuleMesh.new(); cm.radius = 0.08; cm.height = 0.32
	var mat := StandardMaterial3D.new(); mat.albedo_color = Color(1.0, 0.85, 0.3); mat.emission_enabled = true; mat.emission = Color(1.0, 0.8, 0.3); mat.emission_energy_multiplier = 1.2; cm.material = mat
	# Nodos sueltos en vez de MultiMesh: en el modo Compatibility el MultiMesh usa una textura float que algunos móviles no soportan.
	var n := int(24 * Ajustes.factor_particulas()) + 6
	for i in n:
		var mi := MeshInstance3D.new(); mi.mesh = cm; add_child(mi)
		mols.append({"n": mi, "c": Vector3(rng.randf_range(-7, 7), rng.randf_range(-3.5, 3.5), rng.randf_range(-6, 3)), "f": rng.randf() * TAU, "v": rng.randf_range(0.2, 0.6)})

func _process(delta: float) -> void:
	t += delta
	# la célula recorre una trayectoria suave; la cámara respira con un pequeño paralaje
	var tp := Vector3(sin(t * 0.37) * 1.6, sin(t * 0.53) * 0.9, cos(t * 0.29) * 1.2)
	var dir := Vector3(cos(t * 0.37) * 1.6 * 0.37, cos(t * 0.53) * 0.9 * 0.53, -sin(t * 0.29) * 1.2 * 0.29).normalized()
	var v_prev := tp_prev
	if criatura: criatura.avanzar((tp - tp_prev) / maxf(delta, 0.001), delta); tp_prev = tp
	if criatura: criatura.global_transform = Transform3D(Basis.looking_at(dir, Vector3.UP).scaled(Vector3.ONE * 1.5), tp)
	var m := get_viewport().get_mouse_position() / Vector2(get_viewport().get_visible_rect().size) - Vector2(0.5, 0.5)
	camara.position = Vector3(m.x * 0.8, 0.4 - m.y * 0.5, 7.0 + sin(t * 0.2) * 0.3)
	camara.look_at(Vector3(0, 0.1, 0) + Vector3(-m.x * 0.3, 0, 0))
	for i in mols.size():
		var d: Dictionary = mols[i]; var c: Vector3 = d["c"]
		var p := c + Vector3(sin(t * d["v"] + d["f"]) * 0.5, sin(t * d["v"] * 1.3 + d["f"]) * 0.4, 0)
		(d["n"] as Node3D).transform = Transform3D(Basis.from_euler(Vector3(t * d["v"], d["f"], t * 0.3)), p)
	logo_b.position.y = 18.0 + sin(t * 1.2) * 3.0; logo_a.position.y = logo_b.position.y
	logo_d.position.y = 118.0 + sin(t * 1.2) * 3.0; logo_c.position.y = logo_d.position.y
	prox_eco -= delta
	if prox_eco <= 0.0: prox_eco = rng.randf_range(14.0, 22.0); snd_eco.play()
	if captura: _capturar()

# ------------------------------------------------------------------ interfaz
func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	var ancla := Control.new(); ancla.set_anchors_preset(Control.PRESET_FULL_RECT); cl.add_child(ancla)
	columna = VBoxContainer.new(); columna.position = Vector2(70, 40); columna.custom_minimum_size = Vector2(520, 0); columna.add_theme_constant_override("separation", 14); ancla.add_child(columna)
	var zona := Control.new(); zona.custom_minimum_size = Vector2(520, 210); columna.add_child(zona)
	var sh := Shader.new(); sh.code = SOMBRA_LOGO
	logo_a = _etiqueta_logo("ECOS", 110, true, zona); logo_b = _etiqueta_logo("ECOS", 110, false, zona, sh, 130.0)
	logo_c = _etiqueta_logo("DEL COSMOS", 46, true, zona); logo_d = _etiqueta_logo("DEL COSMOS", 46, false, zona, sh, 56.0)
	logo_a.position = Vector2(0, 18); logo_b.position = Vector2(0, 18); logo_c.position = Vector2(8, 118); logo_d.position = Vector2(8, 118)
	var btn_c: Button = null
	if Partida.hay_guardada():
		btn_c = TemaHud.boton_menu("Continuar", "▶"); btn_c.pressed.connect(func(): _sonido(1.0); _continuar()); columna.add_child(btn_c)
	var btn_n := TemaHud.boton_menu("Nueva partida", "✚"); btn_n.pressed.connect(func(): _sonido(1.0); _nueva()); columna.add_child(btn_n)
	var btn_p := TemaHud.boton_menu("Laboratorio de planetas", "◍"); btn_p.pressed.connect(func(): _sonido(1.0); Cargador.ir_a("res://escenas/planeta_lab.tscn", false)); columna.add_child(btn_p)
	var btn_r := TemaHud.boton_menu("Laboratorio de rendimiento", "⏱"); btn_r.pressed.connect(func(): _sonido(1.0); Cargador.ir_a("res://escenas/lab_rendimiento.tscn", false)); columna.add_child(btn_r)
	var btn_o := TemaHud.boton_menu("Opciones", "⚙"); btn_o.pressed.connect(func(): _sonido(1.1); panel_opc.visible = true; panel_conf.visible = false); columna.add_child(btn_o)
	if not OS.has_feature("mobile"):
		var btn_s := TemaHud.boton_menu("Salir", "✕"); btn_s.pressed.connect(func(): get_tree().quit()); columna.add_child(btn_s)
	for b in columna.get_children():
		if b is Button: b.mouse_entered.connect(func(): _sonido(1.7, -22.0))
	# entrada animada
	for i in columna.get_child_count():
		var c: Control = columna.get_child(i); c.modulate.a = 0.0; c.position.x -= 30
		var tw := create_tween(); tw.tween_interval(0.15 * i); tw.tween_property(c, "modulate:a", 1.0, 0.5)
	# tarjeta de novedades
	tarjeta = TemaHud.panel(0.55); tarjeta.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	tarjeta.offset_left = -380; tarjeta.offset_right = -28; tarjeta.offset_top = -190; tarjeta.offset_bottom = -52; ancla.add_child(tarjeta)
	var vt := VBoxContainer.new(); tarjeta.add_child(vt)
	var etiqueta_nuevo := TemaHud.etiqueta("NOVEDADES", 13, Color(1.0, 0.85, 0.4)); etiqueta_nuevo.add_theme_font_override("font", TemaHud.fuente()); vt.add_child(etiqueta_nuevo)
	var ln := TemaHud.etiqueta(NOVEDADES.replace("\\n", "\n"), 15); ln.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; ln.custom_minimum_size = Vector2(320, 0); vt.add_child(ln)
	var v := TemaHud.etiqueta("Ecos del Cosmos · " + Version.texto(), 13, TemaHud.TENUE); v.set_anchors_preset(Control.PRESET_BOTTOM_LEFT); v.offset_left = 16; v.offset_top = -34; v.offset_bottom = -8; ancla.add_child(v)
	_crear_opciones(ancla); _crear_confirmacion(ancla)

func _etiqueta_logo(texto: String, tam: int, contorno: bool, padre: Control, sh: Shader = null, alto: float = 100.0) -> Label:
	var l := Label.new(); l.text = texto; l.add_theme_font_override("font", TemaHud.fuente()); l.add_theme_font_size_override("font_size", tam)
	if contorno:
		l.add_theme_color_override("font_color", Color(0.02, 0.22, 0.3)); l.add_theme_color_override("font_outline_color", Color(0.02, 0.22, 0.3)); l.add_theme_constant_override("outline_size", int(tam * 0.2))
		l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.5)); l.add_theme_constant_override("shadow_offset_y", 6)
	else:
		var m := ShaderMaterial.new(); m.shader = sh; m.set_shader_parameter("alto", alto); l.material = m
	padre.add_child(l); return l

func _crear_opciones(padre: Control) -> void:
	panel_opc = TemaHud.panel(0.9); panel_opc.set_anchors_preset(Control.PRESET_CENTER)
	panel_opc.offset_left = -330; panel_opc.offset_right = 330; panel_opc.offset_top = -240; panel_opc.offset_bottom = 240; padre.add_child(panel_opc)
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 12); panel_opc.add_child(v)
	var t1 := TemaHud.etiqueta("Opciones", 30, TemaHud.ACENTO); t1.add_theme_font_override("font", TemaHud.fuente()); v.add_child(t1)
	v.add_child(TemaHud.etiqueta("Calidad gráfica", 16, TemaHud.TENUE))
	var fila := HBoxContainer.new(); fila.add_theme_constant_override("separation", 8); v.add_child(fila)
	for par in [["auto", "Automática"], ["baja", "Baja"], ["media", "Media"], ["alta", "Alta"]]:
		var b := TemaHud.boton(par[1], 17); b.custom_minimum_size = Vector2(140, 48); var clave: String = par[0]
		b.pressed.connect(func(): Ajustes.calidad = clave; Ajustes.guardar(); _refrescar_calidad()); fila.add_child(b); botones_calidad[clave] = b
	l_detectado = TemaHud.etiqueta("", 14, TemaHud.TENUE); l_detectado.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l_detectado.custom_minimum_size = Vector2(600, 0); v.add_child(l_detectado)
	v.add_child(_deslizador("Música", Ajustes.musica, func(x: float): Ajustes.musica = x; Ajustes.aplicar_volumen()))
	v.add_child(_deslizador("Efectos", Ajustes.efectos, func(x: float): Ajustes.efectos = x; Ajustes.aplicar_volumen(); _sonido(1.0)))
	var br := TemaHud.boton("Restaurar efectos de fondo desactivados por fallo", 16); br.pressed.connect(func(): Ajustes.reiniciar_etapas(); _refrescar_calidad()); v.add_child(br); boton_restaurar = br
	var bc := TemaHud.boton("Cerrar", 20); bc.pressed.connect(func(): Ajustes.guardar(); panel_opc.visible = false); v.add_child(bc)
	panel_opc.visible = false; _refrescar_calidad()

func _deslizador(nombre: String, valor: float, cambio: Callable) -> Control:
	var f := HBoxContainer.new(); f.add_theme_constant_override("separation", 14)
	var l := TemaHud.etiqueta(nombre, 18); l.custom_minimum_size = Vector2(110, 0); f.add_child(l)
	var s := HSlider.new(); s.min_value = 0.0; s.max_value = 1.0; s.step = 0.05; s.value = valor; s.custom_minimum_size = Vector2(420, 30); s.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	s.value_changed.connect(cambio); f.add_child(s); return f

func _refrescar_calidad() -> void:
	for k in botones_calidad: (botones_calidad[k] as Button).modulate = Color(1, 1, 1, 1) if k == Ajustes.calidad else Color(1, 1, 1, 0.45)
	if boton_restaurar: boton_restaurar.visible = not Ajustes.etapas_off.is_empty()
	var nombres := ["Baja", "Media", "Alta"]
	l_detectado.text = "En uso: %s. Dispositivo: %s (%d núcleos). Si el juego va lento, baja la calidad." % [nombres[Ajustes.nivel()], RenderingServer.get_video_adapter_name(), OS.get_processor_count()]
	if not Ajustes.etapas_off.is_empty(): l_detectado.text += "\nEfectos omitidos porque el juego se cerró al crearlos: " + ", ".join(Ajustes.etapas_off)

func _crear_confirmacion(padre: Control) -> void:
	panel_conf = TemaHud.panel(0.92); panel_conf.set_anchors_preset(Control.PRESET_CENTER)
	panel_conf.offset_left = -300; panel_conf.offset_right = 300; panel_conf.offset_top = -110; panel_conf.offset_bottom = 110; padre.add_child(panel_conf)
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 14); panel_conf.add_child(v)
	var l := TemaHud.etiqueta("Tus 3 ranuras de partida están ocupadas.\n¿Empezar una nueva? Tendrás otro planeta y se reemplaza la de la ranura activa.", 18)
	l_conf = l; l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l.custom_minimum_size = Vector2(540, 0); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; v.add_child(l)
	var f := HBoxContainer.new(); f.add_theme_constant_override("separation", 16); f.alignment = BoxContainer.ALIGNMENT_CENTER; v.add_child(f)
	var no := TemaHud.boton("Cancelar", 20); no.pressed.connect(func(): panel_conf.visible = false); f.add_child(no)
	var si := TemaHud.boton("Sí, nueva partida", 20); si.pressed.connect(_empezar_nueva); f.add_child(si); b_si = si
	panel_conf.visible = false

func _crear_audio() -> void:
	snd_amb = AudioStreamPlayer.new(); var a = load("res://audio/ambiente_origen.ogg"); if a: a.loop = true; snd_amb.stream = a
	snd_amb.bus = &"Musica"; snd_amb.volume_db = -9.0; add_child(snd_amb); snd_amb.play()
	snd_click = AudioStreamPlayer.new(); snd_click.stream = load("res://audio/burbuja.ogg"); snd_click.bus = &"Efectos"; snd_click.volume_db = -10.0; add_child(snd_click)
	snd_eco = AudioStreamPlayer.new(); snd_eco.stream = load("res://audio/pulso_eco.ogg"); snd_eco.bus = &"Efectos"; snd_eco.volume_db = -16.0; add_child(snd_eco)

func _sonido(tono: float, db: float = -10.0) -> void:
	snd_click.pitch_scale = tono; snd_click.volume_db = db; snd_click.play()

# ------------------------------------------------------------------ acciones
func _continuar() -> void:
	if not Partida.cargar(): _nueva(); return
	var escena := Etapas.escena_de(Partida.etapa)
	if escena == "":
		Registro.anotar("aviso", "continuar: la etapa '%s' no es jugable; se usa la inicial" % Partida.etapa)
		escena = Etapas.escena_de(Etapas.inicial())
	Cargador.ir_a(escena, true, "partida")

func _nueva() -> void:
	if not Partida.nueva_posible():
		l_conf.text = "Tus 3 ranuras guardan partidas de una versión más nueva del juego y no se pueden reemplazar.\nActualiza el juego para abrirlas."
		b_si.visible = false; panel_conf.visible = true; panel_opc.visible = false; return
	if Partida.nueva_pisa():
		l_conf.text = "Tus 3 ranuras de partida están ocupadas.\n¿Empezar una nueva? Tendrás otro planeta y se reemplaza la ranura %d (si estaba dañada, queda una copia .danada)." % Partidas.ranura_para_nueva()
		b_si.visible = true; panel_conf.visible = true; panel_opc.visible = false
	else: _empezar_nueva()

func _empezar_nueva() -> void:
	if not Partida.nueva(): return
	Cargador.ir_a("res://escenas/inicio.tscn", true, "partida")

func _capturar() -> void:
	if t >= 3.0 and not cap_hecho.has(1):
		cap_hecho[1] = true; get_viewport().get_texture().get_image().save_png("/tmp/claude-0/menu_1.png"); panel_opc.visible = true
	if t >= 4.0 and not cap_hecho.has(2):
		cap_hecho[2] = true; get_viewport().get_texture().get_image().save_png("/tmp/claude-0/menu_2.png"); get_tree().quit()
