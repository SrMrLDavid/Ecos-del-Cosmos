class_name Criatura
extends Node3D
## Criatura con membrana translúcida suave. La malla se genera en un hilo y se cambia al terminar,
## así evolucionar no congela el juego. Con `animar` el crecimiento de una parte nueva se ve en pasos.

## Shader de membrana en dos niveles: sin animación de vértices (más simple y seguro) o con ella.
static func _codigo(vertices: bool) -> String:
	var c := "shader_type spatial;\nrender_mode blend_mix, cull_back, unshaded;\n"
	c += "uniform vec4 color : source_color = vec4(0.4, 0.9, 0.9, 1.0);\nuniform float estrem = 0.0;\nuniform float cola = 0.0;\nuniform float cilios = 0.0;\nuniform float flexion = 0.0;\n"
	if vertices:
		c += """void vertex() {
	float atras = smoothstep(0.8, 3.0, VERTEX.z);
	VERTEX.x += flexion * VERTEX.z * VERTEX.z * 0.07;
	VERTEX.x += sin(VERTEX.z * 3.2 - TIME * 7.0) * 0.2 * atras * cola;
	VERTEX += NORMAL * (0.07 * sin(TIME * 1.3 + VERTEX.y * 1.7 + VERTEX.x * 1.2) + 0.05 * sin(TIME * 1.9 + VERTEX.z * 1.5 - VERTEX.x) + 0.05 * estrem * sin(TIME * 60.0 + VERTEX.x * 9.0));   // lóbulos lentos de gelatina, no temblor
	VERTEX += NORMAL * cilios * 0.012 * sin(TIME * 5.0 + VERTEX.x * 12.0 + VERTEX.y * 9.0);
}
"""
	c += """void fragment() {
	float f = pow(1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0), 2.4);
	float brillo = smoothstep(0.90, 0.94, dot(normalize(NORMAL), normalize(vec3(-0.45, 0.65, 0.6))));
	ALBEDO = color.rgb * 0.7 + vec3(0.75, 1.0, 1.0) * f * 0.8 + vec3(brillo) * 0.85;
	ALPHA = clamp(0.3 + f * 0.65, 0.0, 1.0);
}
"""
	return c

var genoma: Dictionary = {}
var malla_inst: MeshInstance3D
var material: ShaderMaterial
var organelos: Node3D
var hilo: Thread
var material_seguro: StandardMaterial3D
static var malla_ok := false      # la malla SDF ya se probó sin cierres en este arranque
static var sombra_ok := false     # el shader de membrana ya se probó
static var vertice_ok := false    # la animación de vértices ya se probó
var tiempo := 0.0
# Cuerpo blando (gelatinoso): se estira al acelerar y se dobla al girar con un pequeño rebote.
var _escala_base := Vector3.ONE
var _st := 0.0           # estiramiento
var _fl := 0.0           # flexión lateral
var _fl_v := 0.0
var _vel_prev := 0.0
var _dir_prev := Vector3(0, 0, -1)
var validando := false
var _elip := false
var pendientes: Array = []    # [genoma, crec]
var ocupado := false
var listo := false
var estrem := 0.0 : set = _set_estrem

func _set_estrem(v: float) -> void:
	estrem = v
	if material: material.set_shader_parameter("estrem", v)

func _init() -> void:
	malla_inst = MeshInstance3D.new(); add_child(malla_inst)
	malla_inst.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var sh := Shader.new(); sh.code = _codigo(false)
	material = ShaderMaterial.new(); material.shader = sh; 	organelos = Node3D.new(); add_child(organelos)
	material_seguro = StandardMaterial3D.new(); material_seguro.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material_seguro.emission_enabled = true; material_seguro.emission_energy_multiplier = 0.6
	malla_inst.material_override = material_seguro

## Cambia el genoma. Con `animar`, la última parte crece en `pasos` etapas.
func aplicar(g: Dictionary, animar: bool = false, pasos: int = 4) -> void:
	genoma = g
	_aplicar_color(g)
	_organelos(g)
	pendientes.clear()
	if animar and g["partes"].size() > 0:
		for i in pasos: pendientes.append([g, float(i + 1) / float(pasos)])
	else:
		pendientes.append([g, 1.0])
	_siguiente()

func _aplicar_color(g: Dictionary) -> void:
	var c: Color = Genoma.color(g)
	material.set_shader_parameter("color", c)
	material.set_shader_parameter("cola", 1.0 if Genoma.tiene(g, "flagelo") else 0.0)
	material.set_shader_parameter("cilios", 1.0 if Genoma.tiene(g, "cilios") else 0.0)
	material_seguro.albedo_color = Color(c.r, c.g, c.b, 0.55); material_seguro.emission = c

## Modo seguro: si la malla volumétrica cerró el juego antes, se usa un elipsoide simple.
func _elipsoide(g: Dictionary) -> Mesh:
	var s := SphereMesh.new(); s.radius = 1.0; s.height = 2.0; s.radial_segments = 24; s.rings = 12
	_elip = true
	_escala_base = Vector3(float(g.get("rx", 1.2)), float(g.get("ry", 1.0)), float(g.get("rz", 1.0)))
	return s

## Asigna la malla y comprueba, paso a paso, que el dispositivo la soporta (ver Ajustes.etapa_*).
func _poner_malla(m: Mesh) -> void:
	malla_inst.mesh = m
	if not validando and not (malla_ok and sombra_ok and vertice_ok): _validar()
	else: _aplicar_material()

func _validar() -> void:
	validando = true
	if not malla_ok:
		for i in 8: await get_tree().process_frame
		if Ajustes.etapa_activa("malla"): Ajustes.etapa_fin("malla")
		malla_ok = true
	if not sombra_ok and Ajustes.etapa_activa("sombra"):
		Ajustes.etapa_inicio("sombra")
		malla_inst.material_override = material
		for i in 12: await get_tree().process_frame
		Ajustes.etapa_fin("sombra"); sombra_ok = true
	if sombra_ok and not vertice_ok and Ajustes.etapa_activa("vertice"):
		Ajustes.etapa_inicio("vertice")
		material.shader.code = _codigo(true)
		for i in 30: await get_tree().process_frame
		Ajustes.etapa_fin("vertice"); vertice_ok = true
	validando = false

func _aplicar_material() -> void:
	if sombra_ok and Ajustes.etapa_activa("sombra"): malla_inst.material_override = material

func _organelos(g: Dictionary) -> void:
	for h in organelos.get_children(): h.queue_free()
	var col_mol := [Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)]
	var nuc := _esfera(0.3, Color(1.0, 0.7, 0.35)); nuc.position = Vector3(0, 0, 0.1); organelos.add_child(nuc)
	for i in 3:
		var v := _esfera(0.1, col_mol[i]); v.position = Vector3(cos(i * 2.1 + 0.5) * 0.45, sin(i * 2.1 + 0.5) * 0.35, 0.1 + 0.25 * sin(i * 3.0)); organelos.add_child(v)
	if Genoma.tiene(g, "fotorreceptor"):
		# Ojo estilo dibujo: esclerótica, pupila y un destello (realismo orgánico con alma de caricatura).
		var o := _esfera(0.17, Color(1.0, 1.0, 0.95)); o.position = Vector3(0, g["ry"] * 0.6, -g["rz"] * 0.62); organelos.add_child(o)
		var pu := _esfera(0.09, Color(0.05, 0.08, 0.12)); pu.position = Vector3(0, 0, -0.11); o.add_child(pu)
		var br := _esfera(0.03, Color.WHITE); br.position = Vector3(0.035, 0.04, -0.17); o.add_child(br)

func _esfera(r: float, c: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new(); var s := SphereMesh.new(); s.radius = r; s.height = r * 2.0; s.radial_segments = 16; s.rings = 8; mi.mesh = s
	var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; m.albedo_color = c
	mi.material_override = m; return mi

func _siguiente() -> void:
	if ocupado or pendientes.is_empty(): return
	var job: Array = pendientes.pop_front()
	ocupado = true
	hilo = Thread.new()
	var paso := Ajustes.paso_modelado(pendientes.size() > 0)
	if not malla_ok:
		if not Ajustes.etapa_activa("malla"):
			ocupado = false; pendientes.clear(); _poner_malla(_elipsoide(job[0])); listo = true; return
		Ajustes.etapa_inicio("malla")
	hilo.start(func() -> Array: return Genoma.arrays(job[0], job[1], paso))

func _process(d: float) -> void:
	tiempo += d
	var con_vertices := vertice_ok and Ajustes.etapa_activa("vertice")
	var r := 1.0 if con_vertices else 1.0 + 0.02 * sin(tiempo * 2.5)
	malla_inst.scale = _escala_base * Vector3(r * (1.0 - _st * 0.45), (1.0 / r) * (1.0 - _st * 0.45), r * (1.0 + _st))
	malla_inst.rotation.y = 0.0 if con_vertices else _fl * 0.2
	malla_inst.rotation.z = 0.0 if con_vertices else 0.03 * sin(tiempo * 1.7)
	material.set_shader_parameter("flexion", _fl)
	if ocupado and hilo and not hilo.is_alive():
		var arr: Array = hilo.wait_to_finish()
		_poner_malla(SdfMalla.a_malla(arr))
		ocupado = false; listo = true
		_siguiente()

## Versión síncrona (pruebas y vitrina).
func aplicar_ahora(g: Dictionary) -> void:
	genoma = g
	_aplicar_color(g)
	_organelos(g)
	var usar_sdf := malla_ok or Ajustes.etapa_activa("malla")
	if usar_sdf and not malla_ok: Ajustes.etapa_inicio("malla")
	_poner_malla(Genoma.malla(g) if usar_sdf else _elipsoide(g))
	listo = true

## Llamar cada cuadro con la velocidad (mundo) con la que se mueve la criatura: el cuerpo se deforma como una masa blanda.
func avanzar(vel: Vector3, dt: float) -> void:
	if dt <= 0.0: return
	var sp := vel.length()
	var acel := (sp - _vel_prev) / dt
	_vel_prev = sp
	var objetivo_st := clampf(sp * 0.018 + acel * 0.006, -0.14, 0.32)
	_st += (objetivo_st - _st) * minf(1.0, dt * 8.0)
	var giro := 0.0
	if sp > 0.5:
		var dir := vel / sp
		giro = clampf(_dir_prev.cross(dir).y / dt * 0.22, -1.0, 1.0)
		_dir_prev = dir
	var a := (giro - _fl) * 70.0 - _fl_v * 9.0     # resorte amortiguado: se dobla y rebota un poco
	_fl_v += a * dt; _fl = clampf(_fl + _fl_v * dt, -1.2, 1.2)
