extends Node3D
## Laboratorio de planetas: muestra mundos procedurales del universo, vistos desde el espacio.
## Arrastra para girar, rueda o pellizco para acercar. "Otro planeta" recorre los distintos tipos y semillas.

var u: Universo
var lista: Array = []          # [planeta, semilla]
var indice := -1
var actual: PlanetaProc
var camara: Camera3D
var rot := Vector2(0.25, 0.6)
var dist := 3.6
var t := 0.0
var etiqueta: Label
var estado: Label
var arrastrando := false
var toques := {}
var captura := false
var cap_n := 0
var t_cap := 0.0

func _ready() -> void:
	captura = "--captura" in OS.get_cmdline_user_args()
	Ajustes.preparar_buses()
	Cargador.fundir_a(0.0, 0.01)
	var env := Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = Color(0.005, 0.01, 0.025)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = Color(0.16, 0.2, 0.32); env.ambient_light_energy = 0.9
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	var sol := DirectionalLight3D.new(); sol.rotation_degrees = Vector3(-18, -50, 0); sol.light_energy = 1.7; sol.light_color = Color(1.0, 0.96, 0.9); add_child(sol)
	camara = Camera3D.new(); camara.fov = 45.0; add_child(camara)
	_estrellas()
	u = Universo.new(Partida.UNIVERSO)
	_reunir()
	_crear_ui()
	_siguiente()
	add_child(Pausa.new())

func _reunir() -> void:
	var vistas := {}
	for g in 2:
		for s in 80:
			for p in u.sistema(g, s)["planetas"]:
				var f: String = p["familia"]
				if not vistas.has(f): vistas[f] = 0
				if vistas[f] < 3: vistas[f] += 1; lista.append([p, g * 1000 + s * 10 + int(p["indice"])])
	lista.shuffle()
	# el primero siempre es uno con océanos (el más parecido a casa) para que se vea el contraste
	for i in lista.size():
		if lista[i][0]["familia"] == "oceanico": var x = lista[i]; lista.remove_at(i); lista.push_front(x); break
	# Muestra de referencia con mapa NASA de dominio público. No reemplaza la
	# generación procedural de los planetas aleatorios ni define el estilo final.
	var tierra_referencia := {
		"nombre": "Terra · Blue Marble (NASA)",
		"familia": "oceanico",
		"atmosfera": "ninguna",
		"temperatura_k": 288.0,
		"radio_tierras": 1.0,
		"gravedad_g": 1.0,
		"rotacion_horas": 24.0,
		"lunas": 1,
		"anillos": false,
		"textura_superficie": "res://recursos_planetarios/blue_marble_nasa.webp",
		"rugosidad_superficie": 0.92
	}
	lista.push_front([tierra_referencia, 20041204])
	# Los cinco escenarios GENESIS se añaden como presets históricos seleccionables;
	# no reemplazan el universo procedural ni el inicio de una partida nueva.
	for id in PerfilesPlanetariosGenesis.listar_ids():
		var escenario := PerfilesPlanetariosGenesis.para_vista(str(id))
		if not escenario.is_empty():
			lista.append([escenario, int(escenario["semilla_genesis"])])

func _estrellas() -> void:
	var rr := RandomNumberGenerator.new(); rr.seed = 5
	var s := SphereMesh.new(); s.radius = 0.05; s.height = 0.1; s.radial_segments = 4; s.rings = 2
	var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; m.albedo_color = Color(0.9, 0.95, 1.0)
	s.material = m
	for i in 220:
		var mi := MeshInstance3D.new(); mi.mesh = s; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var d := Vector3(rr.randfn(), rr.randfn(), rr.randfn()).normalized()
		mi.position = d * rr.randf_range(60.0, 90.0); mi.scale = Vector3.ONE * rr.randf_range(0.5, 1.8); add_child(mi)

func _crear_ui() -> void:
	var cl := CanvasLayer.new(); add_child(cl)
	var raiz := Control.new(); raiz.set_anchors_preset(Control.PRESET_FULL_RECT); raiz.mouse_filter = Control.MOUSE_FILTER_IGNORE; cl.add_child(raiz)
	var p := TemaHud.panel(0.6); p.position = Vector2(24, 24); raiz.add_child(p)
	etiqueta = TemaHud.etiqueta("", 16); etiqueta.custom_minimum_size = Vector2(340, 0); etiqueta.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART; p.add_child(etiqueta)
	estado = TemaHud.etiqueta("Generando…", 20, TemaHud.ACENTO); estado.set_anchors_preset(Control.PRESET_CENTER_BOTTOM); estado.offset_top = -150; raiz.add_child(estado)
	var fila := HBoxContainer.new(); fila.add_theme_constant_override("separation", 14); fila.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	fila.offset_left = -660; fila.offset_right = -24; fila.offset_top = -90; fila.offset_bottom = -24; raiz.add_child(fila)
	var b1 := TemaHud.boton("Otro planeta", 20); b1.custom_minimum_size = Vector2(220, 60); b1.pressed.connect(_siguiente); fila.add_child(b1)
	var b2 := TemaHud.boton("Materiales", 20); b2.custom_minimum_size = Vector2(200, 60); b2.pressed.connect(func(): Cargador.ir_a("res://escenas/laboratorio_materiales.tscn", false)); fila.add_child(b2)
	var b3 := TemaHud.boton("Volver", 20); b3.custom_minimum_size = Vector2(170, 60); b3.pressed.connect(func(): Cargador.ir_a("res://escenas/menu.tscn", false)); fila.add_child(b3)

func _siguiente() -> void:
	indice = (indice + 1) % lista.size()
	if actual: actual.queue_free(); actual = null
	var par: Array = lista[indice]; var p: Dictionary = par[0]
	estado.visible = true
	var nivel := Ajustes.nivel()
	actual = PlanetaProc.new(); add_child(actual)
	actual.generado.connect(func(): estado.visible = false)
	actual.iniciar(p, par[1], [64, 80, 104][nivel])
	var fam_txt := {"rocoso": "Rocoso", "oceanico": "Océanico", "helado": "Helado", "carbonoso": "Carbonoso", "gigante_gaseoso": "Gigante gaseoso", "gigante_helado": "Gigante helado", "cuerpo_menor": "Cuerpo menor"}
	if p.has("genesis_id"):
		var genesis_id := str(p["genesis_id"])
		etiqueta.text = PerfilesPlanetariosGenesis.resumen_laboratorio(genesis_id)
		etiqueta.tooltip_text = PerfilesPlanetariosGenesis.resumen_elementos(genesis_id)
	else:
		var nota_mapa := "\nMapa de color: Blue Marble · NASA (dominio público)" if p.has("textura_superficie") else ""
		etiqueta.text = "%s\nTipo: %s\nRadio: %.2f R⊕  ·  Gravedad: %.2f g\nTemperatura: %.0f K (%.0f °C)\nAtmósfera: %s\nDía: %.0f h  ·  Lunas: %d%s%s" % [p["nombre"], fam_txt.get(p["familia"], p["familia"]), p["radio_tierras"], p["gravedad_g"], p["temperatura_k"], p["temperatura_k"] - 273.15, str(p["atmosfera"]).replace("_", " "), p["rotacion_horas"], p["lunas"], "  ·  Anillos" if p["anillos"] else "", nota_mapa]
		etiqueta.tooltip_text = ""
	dist = 3.6 if not p["anillos"] else 5.2

func _process(delta: float) -> void:
	t += delta
	if not arrastrando and toques.size() == 0: rot.y += delta * 0.08
	var d := Vector3(cos(rot.x) * sin(rot.y), sin(rot.x), cos(rot.x) * cos(rot.y)) * dist
	camara.position = d; camara.look_at(Vector3.ZERO)
	if captura:
		t_cap += delta
		if actual and actual.listo and t_cap > 1.5:
			t_cap = 0.0; cap_n += 1
			get_viewport().get_texture().get_image().save_png("/tmp/claude-0/planeta_%d.png" % cap_n)
			if cap_n >= 5: get_tree().quit()
			else: _siguiente()

func _unhandled_input(ev: InputEvent) -> void:
	if ev is InputEventScreenTouch:
		if ev.pressed: toques[ev.index] = ev.position
		else: toques.erase(ev.index)
	elif ev is InputEventScreenDrag:
		var antes: Vector2 = toques.get(ev.index, ev.position)
		if toques.size() >= 2:
			var otro: Vector2 = Vector2.ZERO
			for k in toques: if k != ev.index: otro = toques[k]
			var d0: float = antes.distance_to(otro); var d1: float = ev.position.distance_to(otro)
			dist = clampf(dist * (d0 / maxf(d1, 1.0)), 1.6, 9.0)
		else:
			rot.y -= ev.relative.x * 0.006; rot.x = clampf(rot.x + ev.relative.y * 0.006, -1.4, 1.4)
		toques[ev.index] = ev.position
	elif ev is InputEventMouseButton:
		if ev.button_index == MOUSE_BUTTON_LEFT: arrastrando = ev.pressed
		elif ev.button_index == MOUSE_BUTTON_WHEEL_UP: dist = clampf(dist * 0.92, 1.6, 9.0)
		elif ev.button_index == MOUSE_BUTTON_WHEEL_DOWN: dist = clampf(dist * 1.08, 1.6, 9.0)
	elif ev is InputEventMouseMotion and arrastrando:
		rot.y -= ev.relative.x * 0.006; rot.x = clampf(rot.x + ev.relative.y * 0.006, -1.4, 1.4)
