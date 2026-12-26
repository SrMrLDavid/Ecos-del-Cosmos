extends Node3D
## Fase de origen de la vida en 3D volumétrico: la célula nada en todas direcciones (arriba/abajo incluidos),
## con niebla de profundidad, partículas y un modelado suave generado por código. HUD limpio y táctil.

const FONDO := {
	"fumarola_hidrotermal": Color(0.01, 0.04, 0.09), "poza_de_marea": Color(0.07, 0.15, 0.13),
	"poza_termal": Color(0.12, 0.09, 0.06), "oceano_bajo_hielo": Color(0.02, 0.06, 0.12), "gotas_atmosfericas": Color(0.2, 0.12, 0.06)}
const COL_MOL := [Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)]

var sim: SimCelula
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
var entrada_cinematica_activa := false
var tiempo_entrada_cinematica := 0.0
var distancia_camara_entrada := 7.0
var fov_entrada := 70.0
var escala_celula_entrada := 1.0
var escala_celula_actual := 1.0
const DURACION_TRASPASO_CINEMATICA := 2.4
var pausa: Pausa
var microcinematica: Microcinematica
var integracion_microcinematica: MicrocinematicaDivision
var detector_entrada: Node
const MODO_TECLADO_RATON := 0
const MODO_MANDO := 1
const MODO_TACTIL := 2
var l_dieta: Label
var hecho_cap := {}
var t := 0.0
var direccion_nado := Vector3(0, 0, -1)
var micro_mm: MultiMeshInstance3D   # microbios sensoriales (1 llamada de dibujo)
var multi: Array = []         # MultiMeshInstance3D por tipo de molécula
var onda: MeshInstance3D
var decorado: DecoradoMicro
var l_escala: Label
var t_guardado := 0.0
var genoma: Dictionary
var guardado_fin := false
# entrada
var tactil := EntradaTactil.new(0.42)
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
var l_ayuda_entrada: Label
var tarjeta_ayuda_entrada: PanelContainer
var temblor := 0.0

func _ready() -> void:
	add_to_group("admin_objetivo")
	captura = "--captura" in OS.get_cmdline_user_args()
	if captura: Cargador.fundir_a(0.0, 0.01)
	Partida.asegurar()
	var m := Partida.mundo()
	planeta = m["planeta"]; entorno = m["entorno"]
	sim = SimCelula.new(entorno["tipo"], Partida.semilla)
	if not captura: Partida.recolector = _recoger
	Eventos.emitir(Eventos.ETAPA_INICIADA, {"etapa": Partida.etapa, "semilla": Partida.semilla, "entorno": entorno["tipo"]})
	genoma = Genoma.inicial(Partida.semilla)
	if Partida.etapa == "protocelula" and not captura:
		sim.macro = Partida.macro if Partida.macro != Vector3.ZERO else sim.macro; sim.adn = Partida.adn
		for pn in Partida.mejoras:
			if Genoma.PARTES.has(pn): sim.mejoras.append(pn); genoma = Genoma.con_parte(genoma, pn)
		if "protocelula" in Partida.completadas: sim.fase = "completo"; guardado_fin = true; sim.pulsos_sentidos = SimCelula.PULSOS_META
	if int(Calidad.perfil_actual().get("msaa", 0)) >= 2: get_viewport().msaa_3d = Viewport.MSAA_2X
	_crear_mundo()
	_crear_moleculas()
	_crear_microbios()
	criatura = Criatura.new(); add_child(criatura); criatura.aplicar(genoma)
	camara = Camera3D.new(); camara.far = 1200.0; camara.fov = 70.0; camara.near = 0.05; add_child(camara)
	_aplicar_traspaso_cinematica()
	_crear_ui()
	pausa = Pausa.new()
	add_child(pausa)
	microcinematica = Microcinematica.new()
	add_child(microcinematica)
	integracion_microcinematica = MicrocinematicaDivision.new(microcinematica)
	detector_entrada = get_node_or_null("/root/DetectorEntrada")
	if is_instance_valid(detector_entrada) and not detector_entrada.is_connected("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada")):
		detector_entrada.connect("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada"))
	_actualizar_ayuda_entrada()
	_crear_audio()
	_aviso("%s.\nReúne lípidos, aminoácidos y nucleótidos. Evita el peligro. A lo lejos, algo late." % entorno["titulo"], 7.0)


## Consume el encuadre final de la cinemática sin guardar ese estado en la partida.
func _aplicar_traspaso_cinematica() -> void:
	var datos := Partida.consumir_traspaso_inicio()
	if datos.is_empty():
		return
	var base: Basis = datos.get("camara_base", Basis.IDENTITY)
	var rotacion := base.get_euler()
	yaw = rotacion.y
	pitch = clampf(rotacion.x, -1.3, 1.3)
	distancia_camara_entrada = clampf(float(datos.get("camara_distancia", 7.0)), 1.2, 16.0)
	dist_cam = distancia_camara_entrada
	fov_entrada = clampf(float(datos.get("camara_fov", 70.0)), 45.0, 85.0)
	camara.fov = fov_entrada
	escala_celula_entrada = clampf(float(datos.get("escala_celula", 1.5)) / 1.5, 0.12, 1.0)
	escala_celula_actual = escala_celula_entrada
	var objetivo := sim.pos + Vector3(0.0, 0.45, 0.0)
	camara.global_transform = Transform3D(base, objetivo + base.z * dist_cam)
	tiempo_entrada_cinematica = 0.0
	entrada_cinematica_activa = true

## La cámara y la célula crecen desde el mismo encuadre hasta sus valores normales de juego.
func _actualizar_entrada_cinematica(delta: float) -> void:
	if not entrada_cinematica_activa:
		return
	tiempo_entrada_cinematica += delta
	var u := clampf(tiempo_entrada_cinematica / DURACION_TRASPASO_CINEMATICA, 0.0, 1.0)
	var suave := u * u * (3.0 - 2.0 * u)
	dist_cam = lerpf(distancia_camara_entrada, 7.0, suave)
	escala_celula_actual = lerpf(escala_celula_entrada, 1.0, suave)
	camara.fov = lerpf(fov_entrada, 70.0, suave)
	if u >= 1.0:
		entrada_cinematica_activa = false
		escala_celula_actual = 1.0
		dist_cam = 7.0
		camara.fov = 70.0

# ------------------------------------------------------------------ mundo
func _crear_mundo() -> void:
	var tipo: String = entorno["tipo"]
	env = Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = FONDO[tipo]
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = (FONDO[tipo] as Color).lerp(Color.WHITE, 0.45)
	env.ambient_light_energy = 0.9
	env.fog_enabled = true; env.fog_light_color = FONDO[tipo]; env.fog_density = 0.011
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	var sol := DirectionalLight3D.new(); sol.rotation_degrees = Vector3(-60, 30, 0); sol.light_energy = 0.55; sol.light_color = Color(0.7, 0.85, 1.0); add_child(sol)
	decorado = DecoradoMicro.new(); add_child(decorado); decorado.construir(tipo, Partida.semilla)
	_nieve_marina()
	onda = MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 1.0; sm.height = 2.0; sm.radial_segments = 48; sm.rings = 24; onda.mesh = sm
	var sh := Shader.new()
	sh.code = "shader_type spatial; render_mode unshaded, blend_add, cull_disabled, depth_draw_never, fog_disabled;\nuniform float alfa = 0.5;\nvoid fragment(){ float f = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 2.0); ALBEDO = vec3(0.6,0.9,1.0); ALPHA = clamp(f*alfa,0.0,1.0); }"
	var ms := ShaderMaterial.new(); ms.shader = sh; onda.material_override = ms; onda.visible = false; add_child(onda)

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
		var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.mesh = mallas[k]; mm.instance_count = SimCelula.N_MOLECULAS / 3
		var mat := StandardMaterial3D.new(); mat.albedo_color = COL_MOL[k]; mat.emission_enabled = true; mat.emission = COL_MOL[k]; mat.emission_energy_multiplier = 1.1; mat.roughness = 0.4
		(mallas[k] as Mesh).material = mat
		var mi := MultiMeshInstance3D.new(); mi.multimesh = mm; add_child(mi); multi.append(mi)

func _crear_microbios() -> void:
	var sm := SphereMesh.new(); var r := float(sim.microbios.p["radio_visual"]); sm.radius = r; sm.height = r * 2.0; sm.radial_segments = 10; sm.rings = 5
	var mat := StandardMaterial3D.new(); mat.vertex_color_use_as_albedo = true; mat.emission_enabled = true; mat.emission = Color(0.3, 0.85, 0.6); mat.emission_energy_multiplier = 0.7; mat.albedo_color = Color(0.35, 0.8, 0.6)
	sm.material = mat
	var mm := MultiMesh.new(); mm.transform_format = MultiMesh.TRANSFORM_3D; mm.use_colors = true; mm.mesh = sm; mm.instance_count = sim.microbios.cantidad()
	micro_mm = MultiMeshInstance3D.new(); micro_mm.multimesh = mm; add_child(micro_mm)

func _actualizar_microbios() -> void:
	var mm := micro_mm.multimesh
	for i in sim.microbios.cantidad():
		var e := sim.microbios.excitacion(i)
		var contraccion := 1.0 - 0.35 * e
		var escala: Vector3 = sim.microbios.escala_visual(i)
		# Cada individuo conserva su morfología y pigmento, incluso al reaccionar al pulso.
		var forma := Vector3(escala.x, escala.y, escala.z) * contraccion
		mm.set_instance_transform(i, Transform3D(Basis.IDENTITY.scaled(forma), sim.microbios.posicion_visual(i, sim.pos)))
		var pigmento: Color = sim.microbios.pigmento_visual(i)
		mm.set_instance_color(i, pigmento.lerp(Color(1.0, 0.98, 0.72), e * 0.72))

# ------------------------------------------------------------------ interfaz
func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	destello = ColorRect.new(); destello.color = Color(0.6, 0.9, 1.0, 0.0); destello.set_anchors_preset(Control.PRESET_FULL_RECT); destello.mouse_filter = Control.MOUSE_FILTER_IGNORE; cl.add_child(destello)
	# tarjeta superior izquierda: lugar y objetivo
	var tarjeta := TemaHud.panel(0.5); tarjeta.position = Vector2(16, 14); cl.add_child(tarjeta)
	var vb := VBoxContainer.new(); vb.add_theme_constant_override("separation", 2); tarjeta.add_child(vb)
	l_lugar = TemaHud.etiqueta("", 15, TemaHud.TENUE); vb.add_child(l_lugar)
	l_obj = TemaHud.etiqueta("", 20); vb.add_child(l_obj)
	l_escala = TemaHud.etiqueta("", 12, TemaHud.TENUE); vb.add_child(l_escala)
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
		var b := TemaHud.barra(COL_MOL[k], 140, 8, float(SimCelula.NECESARIAS)); c.add_child(b); barras.append(b); l_cargas.append(l)
	# aviso
	l_aviso = TemaHud.etiqueta("", 22); l_aviso.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	l_aviso.offset_left = -570; l_aviso.offset_right = 570; l_aviso.offset_top = -214; l_aviso.offset_bottom = -118
	l_aviso.custom_minimum_size = Vector2(1140, 96)
	l_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l_aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_aviso.clip_text = true
	l_aviso.modulate.a = 0.0
	cl.add_child(l_aviso)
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
	# Ayuda compacta y dinámica: cambia con el último dispositivo usado.
	var ayuda := VBoxContainer.new()
	ayuda.add_theme_constant_override("separation", 2)
	l_ayuda_entrada = TemaHud.etiqueta("", 12, TemaArtesanal.TINTA)
	l_ayuda_entrada.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l_ayuda_entrada.custom_minimum_size = Vector2(340, 0)
	l_ayuda_entrada.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ayuda.add_child(l_ayuda_entrada)
	tarjeta_ayuda_entrada = TemaHud.tarjeta_de_contenido(ayuda, "papel", 9, 0.88)
	tarjeta_ayuda_entrada.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	tarjeta_ayuda_entrada.offset_left = 14
	tarjeta_ayuda_entrada.offset_right = 380
	tarjeta_ayuda_entrada.offset_top = -102
	tarjeta_ayuda_entrada.offset_bottom = -14
	tarjeta_ayuda_entrada.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(tarjeta_ayuda_entrada)
	# panel de evolución
	panel_evo = TemaHud.panel(0.88); TemaHud.centrar(panel_evo, 660)
	var ve := VBoxContainer.new(); ve.add_theme_constant_override("separation", 10); panel_evo.add_child(ve)
	ve.add_child(TemaHud.etiqueta("Evolución", 28, TemaHud.ACENTO))
	ve.add_child(TemaHud.etiqueta("Gasta ADN para que tu cuerpo cambie. Cada parte nace y crece poco a poco.", 15, TemaHud.TENUE))
	for pn in Genoma.PARTES.keys():
		var b := TemaHud.boton("", 18); b.alignment = HORIZONTAL_ALIGNMENT_LEFT; b.custom_minimum_size = Vector2(0, 54)
		b.pressed.connect(func(): _evolucionar(pn)); ve.add_child(b); botones_evo[pn] = b
	var bc := TemaHud.boton("Cerrar", 18); bc.pressed.connect(func(): panel_evo.visible = false); ve.add_child(bc)
	panel_evo.visible = false; cl.add_child(panel_evo); TemaHud.encajar_siempre(panel_evo, get_viewport())
	# panel final
	panel_fin = TemaHud.panel(0.9); TemaHud.centrar(panel_fin, 800)
	var vf := VBoxContainer.new(); vf.add_theme_constant_override("separation", 14); panel_fin.add_child(vf)
	var lf := TemaHud.etiqueta("Hay vida.\nDos células donde antes no había ninguna, y algo que vibra a lo lejos y que aún no entienden.\n\nTu linaje seguirá evolucionando, paso a paso: de célula primitiva a bacteria, de bacteria a célula compleja… Esas etapas se construyen en las próximas entradas. Por ahora puedes seguir nadando.", 20)
	lf.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; lf.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER; lf.custom_minimum_size = Vector2(740, 0); vf.add_child(lf)
	var b1 := TemaHud.boton("Seguir nadando", 20); b1.pressed.connect(func(): panel_fin.visible = false); vf.add_child(b1)
	var b3 := TemaHud.boton("Volver al menú", 20); b3.pressed.connect(func(): Cargador.ir_a("res://escenas/menu.tscn", false)); vf.add_child(b3)
	panel_fin.visible = false; cl.add_child(panel_fin); TemaHud.encajar_siempre(panel_fin, get_viewport())

func _crear_audio() -> void:
	Sonido.ambiente(str(entorno["tipo"]))     # paisaje sonoro del hábitat (se genera en segundo plano y entra en fundido)
	Sonido.musica("ambiente_origen", -16.0)   # la música de fondo queda baja; el ambiente del hábitat es la capa principal

func _aviso(texto: String, seg: float) -> void:
	l_aviso.text = texto
	# Los avisos extensos conservan margen de lectura sin invadir el borde de la vista.
	l_aviso.add_theme_font_size_override("font_size", 20 if texto.length() > 78 else 22)
	var tw := create_tween(); l_aviso.modulate.a = 0.0
	tw.tween_property(l_aviso, "modulate:a", 1.0, 0.6); tw.tween_interval(seg); tw.tween_property(l_aviso, "modulate:a", 0.0, 0.8)

# ------------------------------------------------------------------ acciones
func _accion() -> void:
	if microcinematica != null and microcinematica.activa:
		return
	if sim.fase == "lista":
		if sim.dividir():
			b_accion.visible = false
			_aviso("La membrana se estrecha… y se parte en dos. Ahora hay dos.", 4.0)
			_hijas()
			_iniciar_microcinematica_primera_division()
	elif sim.fase in ["dividida", "completo"]:
		panel_evo.visible = not panel_evo.visible
		_refrescar_evo()

## Solo el primer evento de división genera una microcinemática; nunca cada recurso o acción repetida.
func _iniciar_microcinematica_primera_division() -> void:
	if integracion_microcinematica == null or pausa == null:
		return
	var controles: Array[CanvasItem] = [b_sube, b_baja, b_accion, tarjeta_ayuda_entrada]
	integracion_microcinematica.iniciar_primera_division(
		sim,
		captura,
		hijas_nodos,
		camara,
		_actualizar_visual_hijas,
		pausa.boton_pausa,
		l_aviso,
		controles,
		circulo_joy,
		tactil.activo
	)

func _hijas() -> void:
	for h in hijas_nodos:
		h.queue_free()
	hijas_nodos.clear()
	for i in 2:
		var h := Criatura.new()
		add_child(h)
		h.aplicar(genoma)
		h.scale = Vector3.ONE * 0.85
		hijas_nodos.append(h)
	_actualizar_visual_hijas()

## Actualiza la posición inicial de las dos hijas en el mismo instante en que nacen.
## También se usa antes de una microcinemática, porque durante ella la simulación no avanza.
func _actualizar_visual_hijas() -> void:
	for i in hijas_nodos.size():
		var h: Node3D = hijas_nodos[i]
		var off := Vector3(
			sin(t * 0.8 + i * 3.0) * 2.2 + (3.0 if i == 0 else -3.0),
			cos(t * 0.6 + i) * 0.9,
			sin(t * 0.5 + i) * 2.0
		)
		h.global_position = sim.pos + off
		h.global_transform.basis = Basis.looking_at(
			direccion_nado.rotated(Vector3.UP, 0.4 if i == 0 else -0.4),
			Vector3.UP
		).scaled(Vector3.ONE * 0.85)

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
	Sonido.efecto("evolucion"); _refrescar_evo()
	_aviso("Algo nuevo crece en tu cuerpo: %s." % Genoma.PARTES[pn]["nombre"], 3.5)

# ------------------------------------------------------------------ entrada
func _input(ev: InputEvent) -> void:
	# El componente intercepta antes de que el panel de pausa capture Escape.
	if integracion_microcinematica != null and integracion_microcinematica.procesar_entrada(ev):
		get_viewport().set_input_as_handled()

func _unhandled_input(ev: InputEvent) -> void:
	if microcinematica != null and microcinematica.activa:
		get_viewport().set_input_as_handled()
		return
	var vs := get_viewport().get_visible_rect().size
	var g := Vector2.ZERO
	if _usa_entrada_tactil():
		g = tactil.procesar(ev, vs)
	else:
		tactil.reiniciar()
	Entrada.tactil_mover = tactil.mov
	circulo_joy.visible = _usa_entrada_tactil() and tactil.activo
	if tactil.activo: circulo_joy.position = tactil.origen - Vector2(75, 75)
	_actualizar_ayuda_entrada()
	if g != Vector2.ZERO: _mirar(g * 0.006)
	if ev is InputEventMouseMotion:
		if ev.device != -1 and (ev.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0: _mirar(ev.relative * 0.004)
	elif Entrada.es(ev, "accion"):
		_accion()
	elif ev is InputEventMouseButton and ev.pressed and ev.device != -1:
		if ev.button_index == MOUSE_BUTTON_WHEEL_UP: dist_cam = maxf(4.5, dist_cam - 0.7)
		elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN: dist_cam = minf(16.0, dist_cam + 0.7)

func _exit_tree() -> void:
	if is_instance_valid(detector_entrada) and detector_entrada.is_connected("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada")):
		detector_entrada.disconnect("modo_cambiado", Callable(self, "_al_cambiar_modo_entrada"))
	if integracion_microcinematica != null:
		integracion_microcinematica.liberar()
	tactil.reiniciar()
	Entrada.tactil_mover = Vector2.ZERO
	Partida.recolector = Callable()

func _usa_entrada_tactil() -> bool:
	return is_instance_valid(detector_entrada) and bool(detector_entrada.call("usa_controles_tactiles"))

func _modo_entrada_actual() -> int:
	return int(detector_entrada.get("modo_actual")) if is_instance_valid(detector_entrada) else MODO_TECLADO_RATON

func _etiqueta_entrada(accion: String) -> String:
	return str(detector_entrada.call("etiqueta_accion", accion)) if is_instance_valid(detector_entrada) else accion

func _al_cambiar_modo_entrada(_modo: int, _dispositivo_id: int, _nombre: String) -> void:
	if not _usa_entrada_tactil():
		tactil.reiniciar()
		Entrada.tactil_mover = Vector2.ZERO
	_actualizar_ayuda_entrada()

func _actualizar_ayuda_entrada() -> void:
	if not is_instance_valid(l_ayuda_entrada):
		return
	if microcinematica != null and microcinematica.activa:
		l_ayuda_entrada.visible = false
		if is_instance_valid(tarjeta_ayuda_entrada):
			tarjeta_ayuda_entrada.visible = false
		return
	match _modo_entrada_actual():
		MODO_TACTIL:
			l_ayuda_entrada.text = "Mover: joystick · Altura: ▲/▼ · Mirar: desliza · Acción: Dividir"
			l_ayuda_entrada.visible = not tactil.activo
		MODO_MANDO:
			l_ayuda_entrada.text = "Stick izq. mover · Der. mirar · %s acción · %s pausa" % [_etiqueta_entrada("accion"), _etiqueta_entrada("pausa")]
			l_ayuda_entrada.visible = true
		_:
			l_ayuda_entrada.text = "WASD mover · Ratón mirar · %s acción · %s pausa" % [_etiqueta_entrada("accion"), _etiqueta_entrada("pausa")]
			l_ayuda_entrada.visible = true
	# Las flechas ▲/▼ son controles táctiles, no botones flotantes sobre teclado o mando.
	if is_instance_valid(b_sube):
		b_sube.visible = _modo_entrada_actual() == MODO_TACTIL
	if is_instance_valid(b_baja):
		b_baja.visible = _modo_entrada_actual() == MODO_TACTIL
	if is_instance_valid(tarjeta_ayuda_entrada):
		tarjeta_ayuda_entrada.visible = l_ayuda_entrada.visible

func _mirar(rel: Vector2) -> void:
	yaw -= rel.x
	pitch = clampf(pitch - rel.y, -1.3, 1.3)

# ------------------------------------------------------------------ bucle
func _process(delta: float) -> void:
	# La escena se queda inmóvil mientras la cámara del microevento se anima en su propio CanvasLayer.
	if microcinematica != null and microcinematica.activa:
		return
	t += delta
	_actualizar_entrada_cinematica(delta)
	var base := Basis.from_euler(Vector3(pitch, yaw, 0.0))
	# El stick derecho controla la mirada sin interferir con ratón ni gestos táctiles.
	var mirada_mando := Entrada.mirar()
	if mirada_mando.length_squared() > 0.0001:
		_mirar(mirada_mando * delta * 2.4)
		base = Basis.from_euler(Vector3(pitch, yaw, 0.0))
	circulo_joy.visible = _usa_entrada_tactil() and tactil.activo
	_actualizar_ayuda_entrada()
	var mov := Vector3.ZERO
	var m2 := Entrada.mover()
	mov = (-base.z * m2.y + base.x * m2.x)
	if sube: mov += Vector3.UP
	if baja: mov += Vector3.DOWN
	mov += Vector3.UP * Entrada.vertical()
	if captura: mov = _auto()
	var fase_antes := sim.fase
	sim.paso(delta, mov)
	_eventos(fase_antes)
	_actualizar_visual(delta, base)
	_actualizar_ui()
	t_guardado += delta; Partida.segundos_jugados += delta
	if t_guardado > 20.0 and not captura: t_guardado = 0.0; _guardar()
	if captura: _capturar()

## Interfaz controlada por ConsolaAdmin. Solo existe para acelerar pruebas locales.
func admin_estado() -> Dictionary:
	return {"escena": "protocelula", "fase": sim.fase, "membrana": sim.membrana, "quimica": sim.carga.duplicate(), "adn": sim.adn, "pulsos": sim.pulsos_sentidos, "divisiones": sim.divisiones, "mejoras": sim.mejoras.duplicate()}

func admin_ejecutar(comando: String, args: Array) -> String:
	match comando:
		"llenar_quimica":
			for k in 3: sim.carga[k] = SimCelula.NECESARIAS
			if sim.fase == "quimica": sim.fase = "lista"
			b_accion.visible = sim.fase == "lista"
			_actualizar_ui()
			return "Química completada. La célula ya puede dividirse."
		"adn":
			var cantidad := clampi(int(args[0]) if args.size() > 0 else 500, 0, 1000000)
			sim.adn = cantidad
			_actualizar_ui()
			return "ADN establecido en %d." % sim.adn
		"membrana":
			sim.membrana = clampf(float(args[0]) if args.size() > 0 else 100.0, 0.0, 100.0)
			_actualizar_ui()
			return "Membrana: %.1f%%." % sim.membrana
		"dividir":
			if sim.fase == "quimica":
				for k in 3: sim.carga[k] = SimCelula.NECESARIAS
				sim.fase = "lista"
			if sim.fase != "lista": return "La división requiere fase lista; usa desbloquear_evolucion para preparar una prueba completa."
			_accion()
			return "Orden de división enviada; se conserva la microcinemática de división."
		"desbloquear_evolucion":
			if sim.fase == "quimica" or sim.fase == "lista":
				if sim.fase == "quimica":
					for k in 3: sim.carga[k] = SimCelula.NECESARIAS
					sim.fase = "lista"
				if sim.dividir(): _hijas()
			if hijas_nodos.is_empty(): _hijas()
			sim.divisiones = maxi(sim.divisiones, 1)
			sim.pulsos_sentidos = SimCelula.PULSOS_META
			sim.fase = "completo"
			sim.adn = maxi(sim.adn, 10000)
			if not "protocelula" in Partida.completadas: Partida.completadas.append("protocelula")
			panel_fin.visible = true
			_actualizar_ui()
			return "Protocélula completada en memoria para pruebas: descendientes creados y 10000 ADN mínimo. El guardado normal está bloqueado."
		"pulsos":
			if sim.fase not in ["dividida", "completo"]: return "Primero debes dividirte."
			if hijas_nodos.is_empty(): _hijas()
			sim.divisiones = maxi(sim.divisiones, 1)
			sim.pulsos_sentidos = SimCelula.PULSOS_META
			sim.fase = "completo"
			if not "protocelula" in Partida.completadas: Partida.completadas.append("protocelula")
			panel_fin.visible = true
			_actualizar_ui()
			return "Pulsos completados en memoria. La etapa celular queda marcada como terminada; el guardado normal está bloqueado."
		"evolucionar":
			if args.is_empty(): return "Partes disponibles: " + str(Genoma.PARTES.keys())
			var parte := str(args[0])
			if not Genoma.PARTES.has(parte): return "Parte desconocida. Usa evolucionar sin argumentos para listar opciones."
			if sim.fase not in ["dividida", "completo"]:
				sim.fase = "completo"; sim.pulsos_sentidos = SimCelula.PULSOS_META
			if hijas_nodos.is_empty(): _hijas()
			sim.divisiones = maxi(sim.divisiones, 1)
			sim.adn = maxi(sim.adn, int(Genoma.PARTES[parte]["coste"]))
			_evolucionar(parte)
			_actualizar_ui()
			return "Evolución aplicada: %s." % parte if sim.tiene(parte) else "No se pudo aplicar esa evolución."
		_ :
			return "Comando no disponible en la etapa celular: %s." % comando

func _recoger() -> void:
	Partida.pulsos = sim.pulsos_sentidos; Partida.mejoras = sim.mejoras.duplicate(); Partida.adn = sim.adn; Partida.macro = sim.macro

func _guardar() -> void:
	_recoger()
	Partida.guardar()

func _eventos(fase_antes: String) -> void:
	for c in sim.comidas: criatura.ingerir(c["pos"], COL_MOL[int(c["tipo"])])
	sim.comidas.clear()
	if sim.evento_recoger:
		sim.evento_recoger = false; Sonido.efecto("comer", 0.0, randf_range(0.9, 1.25))
	if sim.pulso_emitido:
		sim.pulso_emitido = false; Sonido.efecto("pulso", -6.0); onda.visible = true
	if sim.estremecimiento > 0.98:
		Sonido.efecto("membrana"); Sonido.efecto("eco", 0.0); _aviso("Algo vibra…", 2.5)
		destello.color.a = 0.25; create_tween().tween_property(destello, "color:a", 0.0, 0.7)
	if sim.fase == "lista" and fase_antes != "lista":
		b_accion.text = "Dividir"; b_accion.visible = true
		_aviso("La química está completa. Ya puedes dividirte.", 5.0)
	if sim.fase == "completo" and not guardado_fin:
		guardado_fin = true; if not "protocelula" in Partida.completadas: Partida.completadas.append("protocelula")
		_guardar()
		panel_fin.visible = true

func _actualizar_visual(delta: float, base: Basis) -> void:
	# la criatura mira hacia donde nada
	if sim.vel.length() > 0.8:
		direccion_nado = direccion_nado.slerp(sim.vel.normalized(), clampf(delta * 5.0, 0.0, 1.0)).normalized()
	var arriba := Vector3.UP if absf(direccion_nado.dot(Vector3.UP)) < 0.97 else Vector3.RIGHT
	criatura.global_transform = Transform3D(Basis.looking_at(direccion_nado, arriba).scaled(Vector3.ONE * 1.5 * escala_celula_actual), sim.pos)
	criatura.estrem = sim.estremecimiento
	l_dieta.text = Genoma.dieta(genoma)
	criatura.avanzar(sim.vel, delta)
	_actualizar_visual_hijas()
	var cuenta := [0, 0, 0]
	for i in sim.moleculas.size():
		var k: int = sim.moleculas[i]["tipo"]; var mm: MultiMesh = (multi[k] as MultiMeshInstance3D).multimesh
		var j: int = cuenta[k]; cuenta[k] += 1
		if j >= mm.instance_count: continue
		var b := Basis.from_euler(Vector3(t * 0.7 + j, t * 0.5 + j * 2.0, 0.0))
		if not sim.activa(i): b = b.scaled(Vector3.ZERO)
		mm.set_instance_transform(j, Transform3D(b, sim.molecula_visual(i)))
	_actualizar_microbios()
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
	decorado.actualizar(sim, t)

func _actualizar_ui() -> void:
	l_lugar.text = "%s  ·  %s" % [entorno["titulo"], planeta["nombre"]]
	match sim.fase:
		"quimica": l_obj.text = "Reúne la química de la vida"
		"lista": l_obj.text = "Divídete"
		"dividida": l_obj.text = "Sobrevive y siente los pulsos (%d/%d)" % [sim.pulsos_sentidos, SimCelula.PULSOS_META]
		_: l_obj.text = "Hay vida"
	b_membrana.value = sim.membrana
	l_escala.text = sim.texto_escala() + (" · calor %d%%" % int(sim.mundo.calor(sim.macro) * 100.0) if sim.mundo.tiene_fuente() else "")
	for k in 3: (barras[k] as ProgressBar).value = sim.carga[k]
	l_adn.text = "ADN %d" % sim.adn
	l_ecos.text = "Pulsos %d/%d" % [mini(sim.pulsos_sentidos, SimCelula.PULSOS_META), SimCelula.PULSOS_META]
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
	if sim.mundo.tiene_fuente() and sim.mundo.distancia_fuente(sim.macro) < float(sim.mundo.h["r_peligro"]) * 2.6:
		mejor = (sim.macro - sim.mundo.fuente()).normalized() * 50.0 + sim.pos; dm = 0.0
	for i in sim.moleculas.size():
		if dm == 0.0: break
		var mo: Dictionary = sim.moleculas[i]
		if not sim.activa(i) or (sim.fase == "quimica" and sim.carga[mo["tipo"]] >= SimCelula.NECESARIAS): continue
		var d: float = MundoMicro.delta(mo["pos"], sim.pos).length()
		if d < dm: dm = d; mejor = sim.molecula_visual(i)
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
