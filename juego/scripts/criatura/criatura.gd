class_name Criatura
extends Node3D
## Criatura con membrana translúcida suave. La malla se genera en un hilo y se cambia al terminar,
## así evolucionar no congela el juego. Con `animar` el crecimiento de una parte nueva se ve en pasos.

const SOMBRA := """
shader_type spatial;
render_mode blend_mix, cull_back, depth_draw_opaque;
uniform vec4 color : source_color = vec4(0.4, 0.9, 0.9, 1.0);
uniform float estrem = 0.0;
uniform float cola = 0.0;
uniform float cilios = 0.0;
void vertex() {
	float atras = smoothstep(0.8, 3.0, VERTEX.z);
	VERTEX.x += sin(VERTEX.z * 3.2 - TIME * 7.0) * 0.2 * atras * cola;
	VERTEX += NORMAL * (0.014 * sin(TIME * 2.5 + VERTEX.y * 6.0) + 0.05 * estrem * sin(TIME * 60.0 + VERTEX.x * 9.0));
	VERTEX += NORMAL * cilios * 0.025 * sin(TIME * 9.0 + VERTEX.x * 25.0 + VERTEX.y * 18.0);
}
void fragment() {
	float f = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 2.4);
	ALBEDO = color.rgb;
	EMISSION = color.rgb * 0.55 + vec3(0.75, 1.0, 1.0) * f * 0.8;
	ALPHA = clamp(0.26 + f * 0.7, 0.0, 1.0);
	float brillo = smoothstep(0.90, 0.94, dot(NORMAL, normalize(vec3(-0.45, 0.65, 0.6))));
	EMISSION += vec3(1.0) * brillo * 0.85;
	ROUGHNESS = 0.25;
	SPECULAR = 0.8;
}
"""

var genoma: Dictionary = {}
var malla_inst: MeshInstance3D
var material: ShaderMaterial
var organelos: Node3D
var hilo: Thread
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
	var sh := Shader.new(); sh.code = SOMBRA
	material = ShaderMaterial.new(); material.shader = sh; malla_inst.material_override = material
	organelos = Node3D.new(); add_child(organelos)

## Cambia el genoma. Con `animar`, la última parte crece en `pasos` etapas.
func aplicar(g: Dictionary, animar: bool = false, pasos: int = 4) -> void:
	genoma = g
	material.set_shader_parameter("color", Genoma.color(g))
	material.set_shader_parameter("cola", 1.0 if Genoma.tiene(g, "flagelo") else 0.0)
	material.set_shader_parameter("cilios", 1.0 if Genoma.tiene(g, "cilios") else 0.0)
	_organelos(g)
	pendientes.clear()
	if animar and g["partes"].size() > 0:
		for i in pasos: pendientes.append([g, float(i + 1) / float(pasos)])
	else:
		pendientes.append([g, 1.0])
	_siguiente()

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
	hilo.start(func() -> ArrayMesh: return Genoma.malla(job[0], job[1], paso))

func _process(_d: float) -> void:
	if ocupado and hilo and not hilo.is_alive():
		var m: ArrayMesh = hilo.wait_to_finish()
		malla_inst.mesh = m
		ocupado = false; listo = true
		_siguiente()

## Versión síncrona (pruebas y vitrina).
func aplicar_ahora(g: Dictionary) -> void:
	genoma = g
	material.set_shader_parameter("color", Genoma.color(g))
	material.set_shader_parameter("cola", 1.0 if Genoma.tiene(g, "flagelo") else 0.0)
	material.set_shader_parameter("cilios", 1.0 if Genoma.tiene(g, "cilios") else 0.0)
	_organelos(g)
	malla_inst.mesh = Genoma.malla(g); listo = true
