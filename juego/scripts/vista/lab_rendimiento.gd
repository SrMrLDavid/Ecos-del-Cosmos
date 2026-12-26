extends Node3D
## Laboratorio de rendimiento (ORIGIN001-E004): mide el coste de cada efecto del renderizador Compatibility
## sobre una escena de referencia (cuerpos translúcidos + suelo + niebla). Pensado para correrlo en el teléfono y en el PC.
## El panel de resultados se oculta mientras se mide para que no sume llamadas de dibujo.
## Cada prueba: 1 s de calentamiento + 3 s de medición. Resultado: ms medios, p95 y llamadas de dibujo, comparado con la base.
## IMPORTANTE: con el renderizador por software (llvmpipe) los números NO representan una GPU real; el informe lo declara.

const CALENTAR := 1.0
const MEDIR := 3.0
const PRUEBAS := [
	["base", "Base (sin efectos extra)"], ["glow", "Resplandor (glow)"], ["niebla", "Niebla de profundidad"],
	["tonal", "Mapeo tonal ACES + ajuste de color"], ["msaa2", "MSAA 2x"], ["msaa4", "MSAA 4x"],
	["escala75", "Resolución 3D al 75 %"], ["escala50", "Resolución 3D al 50 %"],
	["cpu800", "800 partículas en CPU"], ["gpu800", "800 partículas en GPU"], ["transp", "40 cuerpos translúcidos extra (relleno)"],
	["pantalla", "Lectura de la textura de pantalla (shader)"], ["profundidad", "Lectura de la textura de profundidad (shader)"],
	["luces3", "3 luces puntuales sin sombra"], ["sombra", "Sombra de la luz direccional"],
	["alta", "Combinado: glow + niebla + tonal + MSAA 2x + 800 partículas CPU"],
]

var env: Environment
var sol: DirectionalLight3D
var cuerpos: Node3D
var extra: Node3D
var camara: Camera3D
var panel: Label
var caja: Control
var estado: Label
var indice := -1
var fase := "espera"     # espera | calentar | medir | fin
var t := 0.0
var tiempos: PackedFloat32Array = []
var llamadas := 0
var resultados: Array = []
var auto := false
var base_ms := 0.0
var activos: Array = []   # nodos temporales de la prueba en curso

func _ready() -> void:
	auto = "--lab-auto" in OS.get_cmdline_user_args()
	Entrada.al_atras = _atras
	Cargador.fundir_a(0.0, 0.01)
	env = Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = Color(0.01, 0.03, 0.05)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = Color(0.2, 0.3, 0.4)
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	sol = DirectionalLight3D.new(); sol.rotation_degrees = Vector3(-35, -30, 0); sol.light_energy = 1.2; add_child(sol)
	camara = Camera3D.new(); camara.position = Vector3(0, 3.5, 11); add_child(camara); camara.look_at(Vector3(0, 0.5, 0))
	_escena_base()
	_interfaz()
	Registro.anotar("lab", "laboratorio de rendimiento abierto")
	_siguiente()

func _escena_base() -> void:
	var suelo := MeshInstance3D.new(); var pm := PlaneMesh.new(); pm.size = Vector2(60, 60); suelo.mesh = pm
	var ms := StandardMaterial3D.new(); ms.albedo_color = Color(0.08, 0.12, 0.14); suelo.material_override = ms; add_child(suelo)
	cuerpos = Node3D.new(); add_child(cuerpos)
	for i in 30:
		cuerpos.add_child(_cuerpo(Vector3((i % 10 - 4.5) * 1.6, 0.9 + 0.5 * sin(i), -float(i / 10) * 2.4), Color.from_hsv(0.5 + 0.03 * (i % 7), 0.6, 0.9, 0.55)))

func _cuerpo(pos: Vector3, col: Color) -> MeshInstance3D:
	var m := MeshInstance3D.new(); var s := SphereMesh.new(); s.radius = 0.7; s.height = 1.4; s.radial_segments = 24; s.rings = 12; m.mesh = s
	var mat := StandardMaterial3D.new(); mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mat.albedo_color = col
	mat.rim_enabled = true; mat.rim = 0.8; mat.emission_enabled = true; mat.emission = col * 0.35
	m.material_override = mat; m.position = pos; return m

func _interfaz() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	var pc := TemaHud.panel(0.7); pc.position = Vector2(16, 16); cl.add_child(pc); caja = pc; pc.visible = false  # oculto durante la medición para no contar su dibujo
	panel = TemaHud.etiqueta("", 13); pc.add_child(panel)
	estado = TemaHud.etiqueta("", 18, Color(0.7, 1.0, 0.8)); estado.position = Vector2(16, 670); cl.add_child(estado)
	var b := TemaHud.boton("Volver", 20); b.custom_minimum_size = Vector2(160, 56); b.position = Vector2(1100, 640)
	b.pressed.connect(func(): Cargador.ir_a("res://escenas/menu.tscn", false)); cl.add_child(b)

## «Atrás» (Esc, mando, Android): vuelve al menú. Interrumpe la medición en curso (el archivo de resultados queda como estaba).
func _atras() -> bool:
	Cargador.ir_a("res://escenas/menu.tscn", false); return true

func _exit_tree() -> void:
	if Entrada.al_atras == _atras: Entrada.al_atras = Callable()

func _unhandled_input(ev: InputEvent) -> void:
	if Entrada.es(ev, "atras"):
		_atras(); get_viewport().set_input_as_handled()

func _process(d: float) -> void:
	for c in cuerpos.get_children(): c.rotation.y += d * 0.3
	if fase == "fin" or fase == "espera": return
	t += d
	if fase == "calentar" and t >= CALENTAR: fase = "medir"; t = 0.0; tiempos.clear(); llamadas = 0
	elif fase == "medir":
		tiempos.append(d * 1000.0)
		llamadas = maxi(llamadas, int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
		if t >= MEDIR: _cerrar_prueba()
	estado.text = "Prueba %d/%d · %s · %s" % [indice + 1, PRUEBAS.size(), PRUEBAS[clampi(indice, 0, PRUEBAS.size() - 1)][1], fase]

func _siguiente() -> void:
	indice += 1
	if indice >= PRUEBAS.size(): _terminar(); return
	_limpiar()
	_aplicar(PRUEBAS[indice][0])
	fase = "calentar"; t = 0.0

func _cerrar_prueba() -> void:
	var s := Array(tiempos); s.sort()
	var media := 0.0
	for x in s: media += x
	media /= maxf(s.size(), 1.0)
	var p95: float = s[int(s.size() * 0.95)] if s.size() > 0 else 0.0
	if indice == 0: base_ms = media
	resultados.append({"id": PRUEBAS[indice][0], "nombre": PRUEBAS[indice][1], "ms_medio": snappedf(media, 0.01), "ms_p95": snappedf(p95, 0.01),
		"fps": snappedf(1000.0 / maxf(media, 0.001), 0.1), "dibujos_max": llamadas, "delta_ms": snappedf(media - base_ms, 0.01)})
	_pintar()
	_siguiente()

func _pintar() -> void:
	var l := "RENDIMIENTO · %s\n" % _cabecera()
	for r in resultados:
		l += "%-52s %6.2f ms  p95 %6.2f  %5.1f FPS  Δ %+6.2f  dibujos máx %d\n" % [r["nombre"], r["ms_medio"], r["ms_p95"], r["fps"], r["delta_ms"], r["dibujos_max"]]
	panel.text = l

func _cabecera() -> String:
	return "%s · %d núcleos · %s · ventana %dx%d" % [RenderingServer.get_video_adapter_name(), OS.get_processor_count(), OS.get_name(), get_viewport().size.x, get_viewport().size.y]

static func es_software(adaptador: String) -> bool:
	var a := adaptador.to_lower()
	return "llvmpipe" in a or "swiftshader" in a or "software" in a

func _terminar() -> void:
	fase = "fin"; _limpiar()
	var adaptador := RenderingServer.get_video_adapter_name()
	var aviso := "SOFTWARE conocido detectado: estos números no representan una GPU real." if es_software(adaptador) else "Adaptador no clasificado como software (puede ser GPU real; el nombre exacto va en la cabecera)."
	var informe := {"cabecera": _cabecera(), "tipo": aviso, "version": Version.texto(), "resultados": resultados}
	Registro.guardar_informe("lab_rendimiento.json", JSON.stringify(informe, "  "))
	Registro.anotar("lab", "informe guardado (%s; adaptador %s)" % [aviso, adaptador])
	caja.visible = true; _pintar(); panel.text += "\n" + aviso + "\nGuardado en user://lab_rendimiento.json (carpeta de datos del juego)."
	estado.text = "Listo. " + aviso
	if auto:
		get_viewport().get_texture().get_image().save_png("/tmp/claude-0/lab_rend.png")
		get_tree().quit()

# ---- configuración de cada prueba -------------------------------------------------------------
func _limpiar() -> void:
	env.glow_enabled = false; env.fog_enabled = false; env.tonemap_mode = Environment.TONE_MAPPER_LINEAR
	env.adjustment_enabled = false; sol.shadow_enabled = false
	var vp := get_viewport(); vp.msaa_3d = Viewport.MSAA_DISABLED; vp.scaling_3d_scale = 1.0
	for n in activos: if is_instance_valid(n): n.queue_free()
	activos.clear()

func _añadir(n: Node) -> void: add_child(n); activos.append(n)

func _aplicar(id: String) -> void:
	var vp := get_viewport()
	match id:
		"glow": env.glow_enabled = true; env.glow_intensity = 0.8; env.glow_bloom = 0.1
		"niebla": env.fog_enabled = true; env.fog_density = 0.04; env.fog_light_color = Color(0.1, 0.25, 0.3)
		"tonal": env.tonemap_mode = Environment.TONE_MAPPER_ACES; env.adjustment_enabled = true; env.adjustment_saturation = 1.15; env.adjustment_contrast = 1.05
		"msaa2": vp.msaa_3d = Viewport.MSAA_2X
		"msaa4": vp.msaa_3d = Viewport.MSAA_4X
		"escala75": vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR; vp.scaling_3d_scale = 0.75
		"escala50": vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR; vp.scaling_3d_scale = 0.5
		"cpu800": _añadir(_particulas_cpu(800))
		"gpu800": _añadir(_particulas_gpu(800))
		"transp":
			var g := Node3D.new()
			for i in 40: g.add_child(_cuerpo(Vector3(randf_range(-7, 7), randf_range(0.4, 3.0), randf_range(-3, 6)), Color(0.4, 0.8, 0.9, 0.35)))
			_añadir(g)
		"pantalla": _añadir(_capa_pantalla())
		"profundidad": _añadir(_capa_profundidad())
		"luces3":
			for i in 3:
				var o := OmniLight3D.new(); o.position = Vector3(-4 + 4 * i, 2.5, 2); o.omni_range = 7.0; o.light_energy = 1.2; o.light_color = Color.from_hsv(0.5 + 0.1 * i, 0.5, 1.0); _añadir(o)
		"sombra": sol.shadow_enabled = true
		"alta":
			env.glow_enabled = true; env.fog_enabled = true; env.fog_density = 0.04; env.tonemap_mode = Environment.TONE_MAPPER_ACES
			vp.msaa_3d = Viewport.MSAA_2X; _añadir(_particulas_cpu(800))

func _particulas_cpu(n: int) -> CPUParticles3D:
	var p := CPUParticles3D.new(); p.amount = n; p.lifetime = 6.0; p.preprocess = 6.0; p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(9, 3, 6); p.gravity = Vector3(0, 0.05, 0); p.position = Vector3(0, 2, 0)
	var q := QuadMesh.new(); q.size = Vector2(0.08, 0.08); var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED; m.albedo_color = Color(0.7, 1.0, 1.0, 0.6); m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; q.material = m
	p.mesh = q; return p

func _particulas_gpu(n: int) -> GPUParticles3D:
	var p := GPUParticles3D.new(); p.amount = n; p.lifetime = 6.0; p.preprocess = 6.0; p.position = Vector3(0, 2, 0)
	p.visibility_aabb = AABB(Vector3(-12, -5, -10), Vector3(24, 12, 20))
	var pm := ParticleProcessMaterial.new(); pm.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX; pm.emission_box_extents = Vector3(9, 3, 6)
	pm.gravity = Vector3(0, 0.05, 0); p.process_material = pm
	var q := QuadMesh.new(); q.size = Vector2(0.08, 0.08); var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED; m.albedo_color = Color(0.7, 1.0, 1.0, 0.6); m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; q.material = m
	p.draw_pass_1 = q; return p

func _capa_pantalla() -> CanvasLayer:
	var cl := CanvasLayer.new(); cl.layer = -1
	var r := ColorRect.new(); r.set_anchors_preset(Control.PRESET_FULL_RECT); r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh := Shader.new(); sh.code = "shader_type canvas_item;\nuniform sampler2D pant : hint_screen_texture, filter_linear_mipmap;\nvoid fragment(){ vec3 c = textureLod(pant, SCREEN_UV + vec2(sin(SCREEN_UV.y*40.0+TIME)*0.002, 0.0), 0.0).rgb; COLOR = vec4(c * vec3(0.95,1.0,1.05), 1.0); }"
	var mat := ShaderMaterial.new(); mat.shader = sh; r.material = mat; cl.add_child(r)
	cl.layer = 1; return cl

func _capa_profundidad() -> MeshInstance3D:
	var m := MeshInstance3D.new(); var q := QuadMesh.new(); q.size = Vector2(2, 2); m.mesh = q; m.extra_cull_margin = 16384.0
	var sh := Shader.new(); sh.code = "shader_type spatial;\nrender_mode unshaded, depth_test_disabled, blend_mix;\nuniform sampler2D prof : hint_depth_texture, filter_nearest;\nvoid vertex(){ POSITION = vec4(VERTEX.xy, 1.0, 1.0); }\nvoid fragment(){ float d = texture(prof, SCREEN_UV).r; ALBEDO = vec3(0.0, 0.2, 0.3); ALPHA = clamp((1.0 - d) * 0.25, 0.0, 0.25); }"
	var mat := ShaderMaterial.new(); mat.shader = sh; m.material_override = mat; return m
