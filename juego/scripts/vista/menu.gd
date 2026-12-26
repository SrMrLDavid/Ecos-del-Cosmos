extends Node3D
## Menú principal: escena viva (la célula nada entre partículas y burbujas de luz), logo con brillo,
## botones de vidrio con icono, tarjeta de novedades y opciones de calidad y volumen.

const NOVEDADES := "MENU_NEWS_BODY"
const SOMBRA_LOGO := """
shader_type canvas_item;
uniform float alto = 100.0;
varying vec2 lp;
void vertex() { lp = VERTEX; }
void fragment() {
	float u = clamp(lp.y / alto, 0.0, 1.0);
	vec3 papel = vec3(0.94, 0.82, 0.62);
	vec3 arcilla = vec3(0.66, 0.31, 0.20);
	float grano = fract(sin(dot(floor(lp * 0.22), vec2(12.9898, 78.233))) * 43758.5453);
	float variacion = (grano - 0.5) * 0.035;
	float relieve = pow(max(0.0, 1.0 - abs(lp.x * 0.0012 + lp.y * 0.0007 - 0.35) * 8.0), 2.0);
	vec3 tinta = mix(papel, arcilla, pow(u, 0.92)) + vec3(variacion);
	COLOR = vec4(tinta + vec3(relieve) * 0.07, COLOR.a);
}
"""

var env: Environment
var camara: Camera3D
var criatura: Criatura
var nieve: CPUParticles3D
var luces: CPUParticles3D
var mols: Array = []
var t := 0.0
const ESCALA_CRIATURA_MENU := 1.15
const AJUSTE_VERTICAL_CRIATURA_MENU := -0.35
var tp_prev := Vector3.ZERO
var captura := false
var cap_hecho := {}
var rng := RandomNumberGenerator.new()
var columna: VBoxContainer
var l_version: Label
var logo_a: Label
var logo_b: Label
var logo_c: Label
var logo_d: Label
var panel_opc: PanelContainer
var panel_conf: PanelContainer
var l_conf: Label
var velo_conf: ColorRect
var b_si: Button
var botones_calidad := {}
var l_detectado: Label
var boton_restaurar: Button
var tarjeta: PanelContainer
# --- navegación (E006): pila de pantallas; "principal" es la raíz
var nav := Pantallas.new("principal")
var paneles := {}                      # id de pantalla -> Control
var btn_continuar: Button
var l_aviso_ranuras: Label
var lista_partidas: VBoxContainer
var l_msg_partidas: Label
var l_aviso_salida: Label
var l_modo_entrada: Label
var detector_entrada: Node
var te_codigo: TextEdit
var l_codigo_titulo: Label
var l_codigo_msg: Label
var fila_exportar: HBoxContainer
var fila_importar: HBoxContainer
var cod_ranura := 1
var accion_conf: Callable = Callable()

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	rng.seed = 2026
	Ajustes.preparar_buses()
	_crear_escena()
	_crear_ui()
	_crear_audio()
	Entrada.al_atras = _atras
	detector_entrada = get_node_or_null("/root/DetectorEntrada")
	if is_instance_valid(detector_entrada):
		detector_entrada.connect("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada"))
	_actualizar_modo_entrada()
	_mostrar()
	Cargador.fundir_a(0.0, 0.01)

func _exit_tree() -> void:
	if is_instance_valid(detector_entrada) and detector_entrada.is_connected("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada")):
		detector_entrada.disconnect("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada"))
	if Entrada.al_atras == _atras: Entrada.al_atras = Callable()

func _al_cambiar_modo_entrada(_modo: int, _dispositivo_id: int, _nombre: String) -> void:
	_actualizar_modo_entrada()

func _actualizar_modo_entrada() -> void:
	if is_instance_valid(l_modo_entrada):
		l_modo_entrada.text = "Entrada activa: " + (str(detector_entrada.call("modo_texto")) if is_instance_valid(detector_entrada) else "No detectada")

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
	g = Genoma.con_parte(g, "flagelo", 0.35)      # flagelo corto para que el organismo decorativo se lea completo
	criatura = Criatura.new()
	add_child(criatura)
	criatura.aplicar(g)
	# El organismo del menú tiene una membrana cálida y mate, como una pieza orgánica modelada a mano.
	# Este tratamiento solo afecta a la criatura decorativa del menú, no al material global de la biología.
	criatura.mat_cuerpo.albedo_color = Color(0.72, 0.53, 0.39, 1.0)
	criatura.mat_cuerpo.roughness = 0.78
	criatura.mat_cuerpo.metallic_specular = 0.06
	criatura.mat_cuerpo.rim = 0.12
	criatura.mat_cuerpo.rim_tint = 0.18
	criatura.mat_cuerpo.emission = Color(0.08, 0.035, 0.018)
	criatura.mat_cuerpo.emission_energy_multiplier = 0.03
	criatura.mat_fino.albedo_color = Color(0.86, 0.67, 0.49, 0.94)
	criatura.mat_fino.roughness = 0.82
	criatura.mat_fino.emission = Color(0.12, 0.055, 0.025)
	criatura.mat_fino.emission_energy_multiplier = 0.03
	criatura.scale = Vector3.ONE * 1.5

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
	var mat := StandardMaterial3D.new(); mat.albedo_color = Color(0.72, 0.54, 0.34); mat.roughness = 0.68; mat.emission_enabled = true; mat.emission = Color(0.30, 0.15, 0.07); mat.emission_energy_multiplier = 0.12; cm.material = mat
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
	if criatura:
		var posicion_criatura := tp + Vector3(0.0, AJUSTE_VERTICAL_CRIATURA_MENU, 0.0)
		var orientacion_criatura := Basis.looking_at(dir, Vector3.UP).scaled(Vector3.ONE * ESCALA_CRIATURA_MENU)
		criatura.global_transform = Transform3D(orientacion_criatura, posicion_criatura)
	var m := get_viewport().get_mouse_position() / Vector2(get_viewport().get_visible_rect().size) - Vector2(0.5, 0.5)
	camara.position = Vector3(m.x * 0.8, 0.4 - m.y * 0.5, 7.0 + sin(t * 0.2) * 0.3)
	camara.look_at(Vector3(0, 0.1, 0) + Vector3(-m.x * 0.3, 0, 0))
	for i in mols.size():
		var d: Dictionary = mols[i]; var c: Vector3 = d["c"]
		var p := c + Vector3(sin(t * d["v"] + d["f"]) * 0.5, sin(t * d["v"] * 1.3 + d["f"]) * 0.4, 0)
		(d["n"] as Node3D).transform = Transform3D(Basis.from_euler(Vector3(t * d["v"], d["f"], t * 0.3)), p)
	logo_b.position.y = 2.0 + sin(t * 1.2) * 2.0; logo_a.position.y = logo_b.position.y
	logo_d.position.y = 96.0 + sin(t * 1.2) * 2.0; logo_c.position.y = logo_d.position.y
	# Los sonidos sintéticos de interfaz están desactivados hasta sustituirlos por efectos táctiles propios.
	if captura: _capturar()

# ------------------------------------------------------------------ interfaz
func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	var ancla := Control.new(); ancla.set_anchors_preset(Control.PRESET_FULL_RECT); cl.add_child(ancla)
	columna = VBoxContainer.new(); columna.position = Vector2(54, 16); columna.custom_minimum_size = Vector2(460, 0); columna.add_theme_constant_override("separation", 7); ancla.add_child(columna)
	var zona := Control.new(); zona.custom_minimum_size = Vector2(460, 150); columna.add_child(zona)
	var sh := Shader.new(); sh.code = SOMBRA_LOGO
	logo_a = _etiqueta_logo("ECOS", 96, true, zona); logo_b = _etiqueta_logo("ECOS", 96, false, zona, sh, 116.0)
	logo_c = _etiqueta_logo("DEL COSMOS", 40, true, zona); logo_d = _etiqueta_logo("DEL COSMOS", 40, false, zona, sh, 50.0)
	logo_a.position = Vector2(0, 2); logo_b.position = Vector2(0, 2); logo_c.position = Vector2(7, 96); logo_d.position = Vector2(7, 96)
	l_aviso_ranuras = TemaHud.etiqueta("", 15, Color(1.0, 0.85, 0.4)); l_aviso_ranuras.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_aviso_ranuras.custom_minimum_size = Vector2(460, 0); columna.add_child(l_aviso_ranuras)
	var vista_menu := get_viewport().get_visible_rect().size
	var ancho_boton := clampf(vista_menu.x * 0.36, 280.0, 380.0)
	var alto_boton := clampf(vista_menu.y * 0.075, 48.0, 56.0)
	btn_continuar = TemaHud.boton_menu(tr("MENU_CONTINUE"), "▶", ancho_boton, alto_boton); btn_continuar.pressed.connect(func(): _sonido(1.0); _continuar()); columna.add_child(btn_continuar)
	var btn_n := TemaHud.boton_menu(tr("MENU_NEW_GAME"), "✚", ancho_boton, alto_boton); btn_n.pressed.connect(func(): _sonido(1.0); _nueva()); columna.add_child(btn_n)
	var btn_pa := TemaHud.boton_menu(tr("MENU_SAVES"), "☰", ancho_boton, alto_boton); btn_pa.pressed.connect(func(): _sonido(1.0); _ir("partidas")); columna.add_child(btn_pa)
	# Las herramientas de desarrollo no compiten con las acciones de la partida en una compilación pública.
	if OS.is_debug_build():
		var btn_l := TemaHud.boton_menu(tr("MENU_LABS"), "⚗", ancho_boton, alto_boton)
		btn_l.pressed.connect(func(): _sonido(1.0); _ir("laboratorios"))
		columna.add_child(btn_l)
	var btn_o := TemaHud.boton_menu(tr("MENU_OPTIONS"), "⚙", ancho_boton, alto_boton); btn_o.pressed.connect(func(): _sonido(1.1); _ir("opciones")); columna.add_child(btn_o)
	if not OS.has_feature("mobile"):
		var btn_s := TemaHud.boton_menu(tr("MENU_EXIT"), "✕", ancho_boton, alto_boton); btn_s.pressed.connect(func(): get_tree().quit()); columna.add_child(btn_s)
	paneles["principal"] = columna
	for b in columna.get_children():
		if b is Button: b.mouse_entered.connect(func(): _sonido(1.7, -14.0))
	# entrada animada
	for i in columna.get_child_count():
		var c: Control = columna.get_child(i); c.modulate.a = 0.0; c.position.x -= 30
		var tw := create_tween(); tw.tween_interval(0.15 * i); tw.tween_property(c, "modulate:a", 1.0, 0.5)
	# Tarjeta de novedades: composición física mediante componentes reutilizables.
	var vt := VBoxContainer.new()
	vt.add_theme_constant_override("separation", 8)
	vt.add_child(TemaHud.insignia(tr("MENU_NEWS_TAG"), "vida"))
	var ln := TemaHud.etiqueta(tr(NOVEDADES).replace("\\n", "\n"), 15, TemaHud.TINTA)
	ln.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	ln.custom_minimum_size = Vector2(320, 0)
	vt.add_child(ln)
	tarjeta = TemaHud.tarjeta_de_contenido(vt, "papel", 16, 0.98)
	tarjeta.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	tarjeta.offset_left = -380; tarjeta.offset_right = -28; tarjeta.offset_top = -190; tarjeta.offset_bottom = -52
	ancla.add_child(tarjeta)
	l_version = TemaHud.etiqueta("Ecos del Cosmos · " + Version.texto(), 13, TemaHud.TENUE); l_version.set_anchors_preset(Control.PRESET_BOTTOM_LEFT); l_version.offset_left = 16; l_version.offset_top = -28; l_version.offset_bottom = -6; ancla.add_child(l_version)
	l_modo_entrada = TemaHud.etiqueta("", 12, TemaHud.TENUE)
	l_modo_entrada.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	l_modo_entrada.offset_left = 16; l_modo_entrada.offset_top = -54; l_modo_entrada.offset_right = 300; l_modo_entrada.offset_bottom = -32
	ancla.add_child(l_modo_entrada)
	_crear_opciones(ancla); _crear_laboratorios(ancla); _crear_partidas(ancla); _crear_codigo(ancla); _crear_creditos(ancla); _crear_confirmacion(ancla)
	l_aviso_salida = TemaHud.etiqueta("", 18, Color(1.0, 0.9, 0.5)); l_aviso_salida.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	l_aviso_salida.offset_left = -240; l_aviso_salida.offset_right = 240; l_aviso_salida.offset_top = -90; l_aviso_salida.offset_bottom = -50
	l_aviso_salida.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; l_aviso_salida.visible = false; ancla.add_child(l_aviso_salida)
	TemaHud.ajustar_toque(ancla, get_viewport())
	for id in paneles:
		# La columna principal comparte el borde inferior con el pie de versión.
		var margen_encaje := 32.0 if id == "principal" else 12.0
		TemaHud.encajar_siempre(paneles[id], get_viewport(), margen_encaje, id == "principal")
	TemaHud.encajar_siempre(panel_conf, get_viewport())
	_refrescar_principal()

func _etiqueta_logo(texto: String, tam: int, contorno: bool, padre: Control, sh: Shader = null, alto: float = 100.0) -> Label:
	var l := Label.new(); l.text = texto; l.add_theme_font_override("font", TemaHud.fuente()); l.add_theme_font_size_override("font_size", tam)
	if contorno:
		l.add_theme_color_override("font_color", Color(0.22, 0.12, 0.075)); l.add_theme_color_override("font_outline_color", Color(0.22, 0.12, 0.075)); l.add_theme_constant_override("outline_size", int(tam * 0.16))
		l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.5)); l.add_theme_constant_override("shadow_offset_y", 6)
	else:
		var m := ShaderMaterial.new(); m.shader = sh; m.set_shader_parameter("alto", alto); l.material = m
	padre.add_child(l); return l

func _crear_opciones(padre: Control) -> void:
	panel_opc = TemaHud.panel(1.0)
	panel_opc.set_anchors_preset(Control.PRESET_CENTER)
	TemaHud.centrar(panel_opc, 660)
	padre.add_child(panel_opc)

	var desplazamiento := ScrollContainer.new()
	desplazamiento.name = "OpcionesDesplazables"
	desplazamiento.custom_minimum_size = Vector2(0, 360)
	desplazamiento.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desplazamiento.size_flags_vertical = Control.SIZE_EXPAND_FILL
	desplazamiento.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel_opc.add_child(desplazamiento)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	desplazamiento.add_child(v)
	var t1 := TemaHud.etiqueta(tr("OPTIONS_TITLE"), 30, TemaHud.ACENTO)
	t1.add_theme_font_override("font", TemaHud.fuente())
	v.add_child(t1)

	# Selector de idioma. La preferencia se guarda y se refresca solo el menú.
	var bloque_idioma := VBoxContainer.new()
	bloque_idioma.add_theme_constant_override("separation", 8)
	bloque_idioma.add_child(TemaHud.insignia(tr("OPTIONS_LANGUAGE_TAG"), "vida"))
	bloque_idioma.add_child(TemaHud.etiqueta(tr("OPTIONS_LANGUAGE_LABEL"), 16, TemaHud.TENUE))
	var selector_idioma := OptionButton.new()
	selector_idioma.custom_minimum_size = Vector2(0, 48)
	for opcion in Localizacion.OPCIONES:
		var indice_idioma := selector_idioma.item_count
		selector_idioma.add_item(str(opcion["nombre"]))
		selector_idioma.set_item_metadata(indice_idioma, str(opcion["codigo"]))
		if str(opcion["codigo"]) == Ajustes.idioma:
			selector_idioma.select(indice_idioma)
	selector_idioma.item_selected.connect(func(indice: int):
		Ajustes.idioma = str(selector_idioma.get_item_metadata(indice))
		Ajustes.guardar()
		Localizacion.aplicar(Ajustes.idioma)
		Cargador.ir_a("res://escenas/menu.tscn", false, "ajustes")
	)
	bloque_idioma.add_child(selector_idioma)
	v.add_child(TemaHud.tarjeta_de_contenido(bloque_idioma, "papel", 12, 0.98))

	# Calidad gráfica en una tarjeta propia.
	var imagen := VBoxContainer.new()
	imagen.add_theme_constant_override("separation", 9)
	imagen.add_child(TemaHud.insignia(tr("OPTIONS_IMAGE_TAG"), "agua"))
	imagen.add_child(TemaHud.etiqueta(tr("OPTIONS_GRAPHIC_QUALITY"), 16, TemaHud.TENUE))
	var fila := HBoxContainer.new()
	fila.add_theme_constant_override("separation", 8)
	imagen.add_child(fila)
	var grupo_calidad := ButtonGroup.new()
	for par in [["auto", tr("OPTIONS_AUTO")], ["baja", tr("OPTIONS_LOW")], ["media", tr("OPTIONS_MEDIUM")], ["alta", tr("OPTIONS_HIGH")]]:
		var clave: String = par[0]
		var b := TemaHud.pestana(par[1], grupo_calidad, Ajustes.calidad == clave, 140.0, 48.0)
		b.pressed.connect(func():
			Ajustes.calidad = clave
			Ajustes.guardar()
			_refrescar_calidad()
		)
		fila.add_child(b)
		botones_calidad[clave] = b
	l_detectado = TemaHud.etiqueta("", 14, TemaHud.TENUE)
	l_detectado.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_detectado.custom_minimum_size = Vector2(600, 0)
	imagen.add_child(TemaHud.tarjeta_de_contenido(l_detectado, "papel", 12, 0.98))
	v.add_child(TemaHud.tarjeta_de_contenido(imagen, "carton", 12, 0.94))

	# Los cuatro buses son iguales en Opciones y en Pausa.
	var sonido := VBoxContainer.new()
	sonido.add_theme_constant_override("separation", 7)
	sonido.add_child(TemaHud.insignia(tr("OPTIONS_SOUND_TAG"), "papel"))
	sonido.add_child(_deslizador(tr("OPTIONS_GENERAL"), Ajustes.maestro, func(x: float): Ajustes.maestro = x; Ajustes.aplicar_volumen()))
	sonido.add_child(_deslizador(tr("OPTIONS_MUSIC"), Ajustes.musica, func(x: float): Ajustes.musica = x; Ajustes.aplicar_volumen()))
	sonido.add_child(_deslizador(tr("OPTIONS_AMBIENCE"), Ajustes.ambiente, func(x: float): Ajustes.ambiente = x; Ajustes.aplicar_volumen()))
	sonido.add_child(_deslizador(tr("OPTIONS_EFFECTS"), Ajustes.efectos, func(x: float): Ajustes.efectos = x; Ajustes.aplicar_volumen(); _sonido(1.0)))
	v.add_child(TemaHud.tarjeta_de_contenido(sonido, "papel", 12, 0.98))

	v.add_child(TemaHud.separador(0.28))
	var br := TemaHud.boton(tr("OPTIONS_RESTORE_EFFECTS"), 16)
	br.pressed.connect(func(): Ajustes.reiniciar_etapas(); _refrescar_calidad())
	v.add_child(br)
	var bcr := TemaHud.boton(tr("MENU_CREDITS"), 18)
	bcr.pressed.connect(func(): _ir("creditos"))
	v.add_child(bcr)
	var bc := TemaHud.boton(tr("MENU_BACK"), 20)
	bc.pressed.connect(func(): Ajustes.guardar(); _atras())
	v.add_child(bc)

	panel_opc.visible = false
	paneles["opciones"] = panel_opc
	_refrescar_calidad()
func _deslizador(nombre: String, valor: float, cambio: Callable) -> Control:
	var f := HBoxContainer.new(); f.add_theme_constant_override("separation", 14)
	var l := TemaHud.etiqueta(nombre, 18); l.custom_minimum_size = Vector2(110, 0); f.add_child(l)
	var s := HSlider.new(); s.min_value = 0.0; s.max_value = 1.0; s.step = 0.05; s.value = valor; s.custom_minimum_size = Vector2(420, 30); s.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	TemaHud.aplicar_deslizador(s)
	s.value_changed.connect(cambio); f.add_child(s); return f

func _refrescar_calidad() -> void:
	for k in botones_calidad:
		var boton: Button = botones_calidad[k]
		boton.button_pressed = k == Ajustes.calidad
	if boton_restaurar: boton_restaurar.visible = not Ajustes.etapas_off.is_empty()
	var nombres := ["Baja", "Media", "Alta"]
	l_detectado.text = tr("OPTIONS_PROFILE_INFO") % [tr("OPTIONS_LEVEL_" + str(nombres[Ajustes.nivel()]).to_upper()), RenderingServer.get_video_adapter_name(), OS.get_processor_count()]
	if not Ajustes.etapas_off.is_empty(): l_detectado.text += "\n" + tr("OPTIONS_DISABLED_EFFECTS") + ": " + ", ".join(Ajustes.etapas_off)

func _crear_confirmacion(padre: Control) -> void:
	velo_conf = ColorRect.new(); velo_conf.color = Color(0, 0.02, 0.04, 0.6); velo_conf.set_anchors_preset(Control.PRESET_FULL_RECT)
	velo_conf.mouse_filter = Control.MOUSE_FILTER_STOP; velo_conf.z_index = 19; velo_conf.visible = false; padre.add_child(velo_conf)   # tapa y bloquea lo de debajo
	panel_conf = TemaHud.panel(1.0); panel_conf.set_anchors_preset(Control.PRESET_CENTER)
	TemaHud.centrar(panel_conf, 600); padre.add_child(panel_conf)
	panel_conf.z_index = 20
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 14); panel_conf.add_child(v)
	var l := TemaHud.etiqueta("", 18)
	l_conf = l; l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l.custom_minimum_size = Vector2(540, 0); l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; v.add_child(l)
	var f := HBoxContainer.new(); f.add_theme_constant_override("separation", 16); f.alignment = BoxContainer.ALIGNMENT_CENTER; v.add_child(f)
	var no := TemaHud.boton("Cancelar", 20); no.pressed.connect(_cerrar_modal); f.add_child(no)
	var si := TemaHud.boton("Aceptar", 20); si.pressed.connect(_aceptar_conf); f.add_child(si); b_si = si
	panel_conf.visible = false

## Ventana de confirmación. `accion` se ejecuta solo si el jugador acepta; con `texto_si == ""` solo informa.
func _confirmar(texto: String, texto_si: String, accion: Callable) -> void:
	l_conf.text = texto; accion_conf = accion
	b_si.visible = texto_si != ""; b_si.text = texto_si
	panel_conf.visible = true; velo_conf.visible = true

func _cerrar_modal() -> void:
	panel_conf.visible = false; velo_conf.visible = false; accion_conf = Callable()

func _aceptar_conf() -> void:
	var f := accion_conf
	_cerrar_modal()
	if f.is_valid(): f.call()

func _crear_audio() -> void:
	Sonido.musica("ambiente_origen")      # no se reinicia si ya sonaba en el aviso o la carga

## Sonido de interfaz. `tono` cambia la altura (1 = normal); `db` lo baja o sube respecto al valor de la receta.
func _sonido(_tono: float, _db: float = 0.0) -> void:
	# Silencio temporal: no reemplazar papel/madera por tonos electrónicos genéricos.
	pass

# ------------------------------------------------------------------ navegación
func pantalla_actual() -> String: return nav.actual()

func _ir(id: String) -> void:
	var de := nav.actual()
	if not nav.abrir(id): return
	_mostrar(); _emitir_nav(de)

func _emitir_nav(de: String) -> void:
	Eventos.emitir(Eventos.PANTALLA_CAMBIADA, {"de": de, "a": nav.actual(), "profundidad": nav.profundidad()}, false)

## Muestra solo la pantalla actual (la confirmación es una ventana aparte, encima).
func _mostrar() -> void:
	for id in paneles: (paneles[id] as Control).visible = id == nav.actual()
	tarjeta.visible = nav.actual() == "principal"
	if nav.actual() == "principal": _refrescar_principal()
	elif nav.actual() == "partidas": _msg(""); _refrescar_partidas()
	elif nav.actual() == "opciones": _refrescar_calidad()

## «Atrás»: Esc / B del mando / botón atrás de Android. Cierra primero la confirmación, luego la pantalla de más arriba;
## en la raíz, en móvil, hace falta pulsarlo dos veces para salir; en PC no hace nada (hay botón Salir).
func _atras() -> bool:
	if panel_conf.visible: _cerrar_modal(); return true
	var r := nav.atras()
	if not r["raiz"]:
		if r["cerrada"] == "opciones": Ajustes.guardar()
		_mostrar(); _emitir_nav(r["cerrada"]); return true
	if OS.has_feature("mobile"):
		if nav.doble_atras(Time.get_ticks_msec()): get_tree().quit()
		else:
			l_aviso_salida.text = "Pulsa «atrás» otra vez para salir"; l_aviso_salida.visible = true
			get_tree().create_timer(2.0).timeout.connect(_ocultar_aviso_salida)
	return true

func _ocultar_aviso_salida() -> void:
	if is_instance_valid(l_aviso_salida): l_aviso_salida.visible = false

func _unhandled_input(ev: InputEvent) -> void:
	if Entrada.es(ev, "atras"):
		_atras(); get_viewport().set_input_as_handled()

# ------------------------------------------------------------------ pantallas
func _fondo_pantalla(id: String, ancho: float, alto: float, padre: Control) -> VBoxContainer:
	var p := TemaHud.panel(0.92); p.set_anchors_preset(Control.PRESET_CENTER)
	TemaHud.centrar(p, ancho); padre.add_child(p)
	var v := VBoxContainer.new(); v.add_theme_constant_override("separation", 12); p.add_child(v)
	p.visible = false; paneles[id] = p
	return v

func _titulo(v: Control, texto: String) -> void:
	var t := TemaHud.etiqueta(texto, 30, TemaHud.ACENTO); t.add_theme_font_override("font", TemaHud.fuente()); v.add_child(t)

func _boton_volver(v: Control, texto: String = "Volver") -> void:
	var b := TemaHud.boton(texto, 20); b.pressed.connect(_atras); v.add_child(b)

func _texto(v: Control, texto: String, tam: int = 16, ancho: float = 800.0, color: Color = TemaHud.TEXTO) -> Label:
	var l := TemaHud.etiqueta(texto, tam, color); l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; l.custom_minimum_size = Vector2(ancho, 0); v.add_child(l); return l

func _crear_laboratorios(padre: Control) -> void:
	var v := _fondo_pantalla("laboratorios", 760, 440, padre)
	_titulo(v, "Laboratorios")
	_texto(v, "Herramientas de desarrollo. No forman parte de tu partida: sirven para ver cosas del juego por separado.", 16, 700, TemaHud.TENUE)
	var b1 := TemaHud.boton("Laboratorio de planetas", 20); b1.pressed.connect(func(): _sonido(1.0); Cargador.ir_a("res://escenas/planeta_lab.tscn", false)); v.add_child(b1)
	_texto(v, "Muestra planetas generados por el mismo procedimiento del juego, para revisar cómo se ven (tamaño, forma, relieve).", 15, 700, TemaHud.TENUE)
	var b2 := TemaHud.boton("Laboratorio de rendimiento", 20); b2.pressed.connect(func(): _sonido(1.0); Cargador.ir_a("res://escenas/lab_rendimiento.tscn", false)); v.add_child(b2)
	_texto(v, "Mide, en unos 70 segundos, cuántos efectos gráficos aguanta tu dispositivo y guarda el resultado en un archivo. Sirve para ajustar la calidad automática; no cambia nada de tu partida.", 15, 700, TemaHud.TENUE)
	_boton_volver(v)

func _crear_creditos(padre: Control) -> void:
	var v := _fondo_pantalla("creditos", 760, 400, padre)
	_titulo(v, "Créditos")
	_texto(v, "Ecos del Cosmos · " + Version.texto(), 18)
	_texto(v, "Dirección y diseño del juego: el Product Owner del proyecto.\nDesarrollo asistido por Claude (Anthropic) y ChatGPT (OpenAI), que trabajan por turnos y revisándose entre sí.", 16, 700)
	_texto(v, "Terceros: fuente DejaVu Sans Bold (licencia libre de DejaVu). Por ahora no se ha incorporado código ni recursos de otros proyectos; si ocurre, se anotará aquí con autor y licencia.", 15, 700, TemaHud.TENUE)
	_boton_volver(v)

func _crear_partidas(padre: Control) -> void:
	var v := _fondo_pantalla("partidas", 900, 590, padre)
	_titulo(v, "Partidas")
	_texto(v, "Cada ranura conserva su mundo y progreso. Las acciones que reemplazan o borran una partida siempre piden confirmación.", 14, 840, TemaHud.TENUE)
	l_msg_partidas = _texto(v, "", 15, 840, Color(1.0, 0.85, 0.4))
	l_msg_partidas.visible = false

	# La lista es la única zona desplazable: el título y «Volver» permanecen accesibles
	# incluso en móviles o ventanas muy bajas, sin reducir los botones táctiles.
	var desplazamiento := ScrollContainer.new()
	desplazamiento.name = "ListaDesplazable"
	desplazamiento.custom_minimum_size = Vector2(0, 360)
	desplazamiento.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desplazamiento.size_flags_vertical = Control.SIZE_EXPAND_FILL
	desplazamiento.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	v.add_child(desplazamiento)

	lista_partidas = VBoxContainer.new()
	lista_partidas.add_theme_constant_override("separation", 10)
	lista_partidas.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desplazamiento.add_child(lista_partidas)
	_boton_volver(v)

func _crear_codigo(padre: Control) -> void:
	var v := _fondo_pantalla("codigo", 860, 470, padre)
	l_codigo_titulo = TemaHud.etiqueta("", 28, TemaHud.ACENTO); l_codigo_titulo.add_theme_font_override("font", TemaHud.fuente()); v.add_child(l_codigo_titulo)
	te_codigo = TextEdit.new(); te_codigo.custom_minimum_size = Vector2(800, 170); te_codigo.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	te_codigo.add_theme_font_size_override("font_size", 14)
	TemaHud.aplicar_campo_texto(te_codigo)
	v.add_child(te_codigo)
	l_codigo_msg = _texto(v, "", 16, 800, Color(1.0, 0.85, 0.4))
	fila_exportar = HBoxContainer.new(); fila_exportar.add_theme_constant_override("separation", 12); v.add_child(fila_exportar)
	var bco := TemaHud.boton("Copiar al portapapeles", 18); bco.pressed.connect(_copiar_codigo); fila_exportar.add_child(bco)
	var bce := TemaHud.boton("Cerrar", 18); bce.pressed.connect(_atras); fila_exportar.add_child(bce)
	fila_importar = HBoxContainer.new(); fila_importar.add_theme_constant_override("separation", 12); v.add_child(fila_importar)
	var bpe := TemaHud.boton("Pegar del portapapeles", 18); bpe.pressed.connect(func(): te_codigo.text = DisplayServer.clipboard_get().strip_edges()); fila_importar.add_child(bpe)
	var bim := TemaHud.boton("Importar", 18); bim.pressed.connect(_importar_codigo); fila_importar.add_child(bim)
	var bca := TemaHud.boton("Cancelar", 18); bca.pressed.connect(_atras); fila_importar.add_child(bca)

# ------------------------------------------------------------------ principal y partidas
func _refrescar_principal() -> void:
	btn_continuar.visible = Partida.hay_guardada()
	var avisos: Array = []
	for e in Partidas.listar():
		match str(e["estado"]):
			"copia": avisos.append(tr("SAVE_SLOT_RECOVERED") % int(e["ranura"]))
			"danada": avisos.append(tr("SAVE_SLOT_DAMAGED") % int(e["ranura"]))
			"futura": avisos.append(tr("SAVE_SLOT_FUTURE") % int(e["ranura"]))
	l_aviso_ranuras.text = "\n".join(avisos)
	l_aviso_ranuras.visible = not avisos.is_empty()
	# El contenido del aviso y el botón Continuar pueden aparecer después del encaje inicial.
	# Recalcular ahora evita que la columna invada el pie de versión con partidas recuperadas.
	if is_instance_valid(columna) and is_inside_tree():
		TemaHud.encajar(columna, get_viewport(), 32.0, true)

func _msg(texto: String) -> void:
	l_msg_partidas.text = texto; l_msg_partidas.visible = texto != ""

func _refrescar_partidas() -> void:
	for h in lista_partidas.get_children():
		lista_partidas.remove_child(h)
		h.queue_free()

	for e in Partidas.listar():
		var n: int = int(e["ranura"])
		var estado := str(e["estado"])
		var acc := Pantallas.acciones_ranura(estado)

		var contenido := VBoxContainer.new()
		contenido.add_theme_constant_override("separation", 9)

		var cabecera := HBoxContainer.new()
		cabecera.add_theme_constant_override("separation", 8)
		cabecera.add_child(TemaHud.insignia("RANURA %d" % n, "papel"))
		cabecera.add_child(TemaHud.insignia(
			str(Pantallas.NOMBRES_ESTADO.get(estado, estado)),
			_variante_estado(estado)
		))
		contenido.add_child(cabecera)

		var resumen := Pantallas.resumen_ranura(e)
		var salto := resumen.find("\n")
		var detalle := resumen.substr(salto + 1) if salto >= 0 else ""
		if detalle == "":
			match estado:
				"vacia":
					detalle = "Espacio disponible para comenzar una nueva partida o importar una."
				"danada":
					detalle = "No se pudo leer el guardado. Puedes reemplazarlo o importar otra partida."
				"futura":
					detalle = "Protegida: esta versión no puede abrir, reemplazar ni borrar este guardado."
		_texto(contenido, detalle, 15, 840, TemaHud.TENUE)

		var principales := HBoxContainer.new()
		principales.add_theme_constant_override("separation", 8)
		contenido.add_child(principales)
		_boton_ranura(principales, "Jugar", acc["jugar"], func(): _jugar(n))
		_boton_ranura(principales, "Nueva aquí", acc["nueva"], func(): _nueva_en(n))

		var gestion := HBoxContainer.new()
		gestion.add_theme_constant_override("separation", 8)
		contenido.add_child(gestion)
		_boton_ranura(gestion, "Exportar", acc["exportar"], func(): _abrir_exportar(n))
		_boton_ranura(gestion, "Importar", acc["importar"], func(): _abrir_importar(n))
		_boton_ranura(gestion, "Borrar", acc["borrar"], func(): _borrar(n))

		var tarjeta_r := TemaHud.tarjeta_de_contenido(contenido, "carton", 14, 0.94)
		tarjeta_r.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		lista_partidas.add_child(tarjeta_r)

	TemaHud.ajustar_toque(lista_partidas, get_viewport())

func _variante_estado(estado: String) -> String:
	match estado:
		"ok": return "vida"
		"copia": return "agua"
		"danada", "futura": return "alerta"
		_: return "papel"

func _boton_ranura(fila: HBoxContainer, texto: String, activo: bool, f: Callable) -> void:
	var b := TemaHud.boton(texto, 17); b.custom_minimum_size = Vector2(150, 0); b.disabled = not activo
	b.pressed.connect(func(): _sonido(1.0); f.call()); fila.add_child(b)

# ------------------------------------------------------------------ acciones
func _entrar_a_partida() -> void:
	var escena := Etapas.escena_de(Partida.etapa)
	if escena == "":
		Registro.anotar("aviso", "continuar: la etapa '%s' no es jugable; se usa la inicial" % Partida.etapa)
		escena = Etapas.escena_de(Etapas.inicial())
	Cargador.ir_a(escena, true, "partida")

## «Continuar»: la ranura activa o, si no se puede leer, la más reciente legible.
func _continuar() -> void:
	if not Partida.cargar():
		# No transformar un fallo de lectura en un inicio nuevo que podría reemplazar un guardado.
		_confirmar(
			"No se pudo abrir ninguna partida guardada.\nRevisa el estado de las ranuras en «Partidas» antes de iniciar una nueva.",
			"",
			Callable()
		)
		return
	_entrar_a_partida()

func _jugar(n: int) -> void:
	if not Partida.cargar(n) or Partidas.activa != n:
		_msg("No se pudo abrir la ranura %d." % n); return
	_entrar_a_partida()

## «Nueva partida»: primera ranura libre; si no hay, pide confirmación indicando cuál se reemplaza.
func _nueva() -> void:
	if not Partida.nueva_posible():
		_confirmar("Tus 3 ranuras guardan partidas de una versión más nueva del juego y no se pueden reemplazar.\nActualiza el juego para abrirlas.", "", Callable()); return
	if Partida.nueva_pisa():
		var n := Partidas.ranura_para_nueva()
		_confirmar("Tus 3 ranuras de partida están ocupadas.\n¿Empezar una nueva? Tendrás otro planeta y se reemplaza la ranura %d (si estaba dañada, queda una copia .danada)." % n, "Sí, nueva partida", func(): _empezar_nueva(n))
	else: _empezar_nueva(0)

## «Nueva aquí» desde Partidas: si la ranura tiene algo, confirma antes de reemplazarlo.
func _nueva_en(n: int) -> void:
	var est: String = Partidas.leer(n)["estado"]
	if Pantallas.pisa(est):
		_confirmar("La ranura %d ya tiene una partida (%s).\n¿Reemplazarla por una nueva? La anterior se pierde." % [n, str(Pantallas.NOMBRES_ESTADO.get(est, est)).to_lower()], "Sí, reemplazar", func(): _empezar_nueva(n))
	else: _empezar_nueva(n)

func _empezar_nueva(n: int = 0) -> void:
	if not Partida.nueva(n): return
	Cargador.ir_a("res://escenas/inicio.tscn", true, "partida")

func _borrar(n: int) -> void:
	_confirmar("¿Borrar la ranura %d?\nSe elimina la partida y su copia de seguridad. No se puede deshacer." % n, "Sí, borrar", func():
		Partidas.borrar(n); _msg("Ranura %d borrada." % n); _refrescar_partidas(); _refrescar_principal())

func _abrir_exportar(n: int) -> void:
	var c := Partidas.exportar(n)
	if c == "": _msg("La ranura %d no se puede exportar." % n); return
	cod_ranura = n; l_codigo_titulo.text = "Exportar ranura %d" % n; te_codigo.text = c; te_codigo.editable = false
	l_codigo_msg.text = "Copia este código y guárdalo (un mensaje, un archivo de notas). Con él puedes restaurar la partida en otra ranura o dispositivo."
	fila_exportar.visible = true; fila_importar.visible = false; _ir("codigo")

func _abrir_importar(n: int) -> void:
	cod_ranura = n; l_codigo_titulo.text = "Importar en la ranura %d" % n; te_codigo.text = ""; te_codigo.editable = true
	l_codigo_msg.text = "Pega aquí un código que empiece por ECOS1:"
	fila_exportar.visible = false; fila_importar.visible = true; _ir("codigo")

func _copiar_codigo() -> void:
	DisplayServer.clipboard_set(te_codigo.text); l_codigo_msg.text = "Código copiado."

func _importar_codigo() -> void:
	var r := Partidas.importar(te_codigo.text, cod_ranura, false)
	if r["error"] == "ocupada":
		_confirmar("La ranura %d ya tiene una partida.\n¿Reemplazarla con la del código? Lo que hay ahora se pierde." % cod_ranura, "Sí, reemplazar", func():
			var r2 := Partidas.importar(te_codigo.text, cod_ranura, true)
			_fin_importar(r2)); return
	_fin_importar(r)

func _fin_importar(r: Dictionary) -> void:
	if not r["ok"]:
		l_codigo_msg.text = Pantallas.mensaje_importar(str(r["error"])); return
	_atras(); _msg("Partida importada en la ranura %d." % cod_ranura); _refrescar_principal()

func _capturar() -> void:
	if t >= 3.0 and not cap_hecho.has(1):
		cap_hecho[1] = true; get_viewport().get_texture().get_image().save_png("/tmp/claude-0/menu_1.png"); _ir("opciones")
	if t >= 4.0 and not cap_hecho.has(2):
		cap_hecho[2] = true; get_viewport().get_texture().get_image().save_png("/tmp/claude-0/menu_2.png"); get_tree().quit()
