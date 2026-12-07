class_name FormasPlaneta
extends RefCounted
## Construye la malla 3D de un planeta según su forma y su familia.

const PALETAS := {
	"rocoso": [Color(0.32, 0.22, 0.16), Color(0.55, 0.42, 0.3), Color(0.72, 0.62, 0.5)],
	"oceanico": [Color(0.04, 0.12, 0.35), Color(0.1, 0.35, 0.6), Color(0.85, 0.9, 0.95)],
	"helado": [Color(0.6, 0.7, 0.8), Color(0.85, 0.9, 0.95), Color(1.0, 1.0, 1.0)],
	"carbonoso": [Color(0.05, 0.05, 0.06), Color(0.15, 0.13, 0.14), Color(0.3, 0.27, 0.25)],
	"gigante_gaseoso": [Color(0.55, 0.4, 0.25), Color(0.85, 0.7, 0.5), Color(0.95, 0.9, 0.8)],
	"gigante_helado": [Color(0.2, 0.45, 0.7), Color(0.4, 0.7, 0.85), Color(0.7, 0.9, 0.95)],
	"cuerpo_menor": [Color(0.25, 0.23, 0.22), Color(0.4, 0.37, 0.34), Color(0.55, 0.5, 0.45)],
}

static func material(familia: String, semilla: int) -> StandardMaterial3D:
	var pal: Array = PALETAS.get(familia, PALETAS["rocoso"])
	var g := Gradient.new()
	g.offsets = PackedFloat32Array([0.0, 0.55, 1.0])
	g.colors = PackedColorArray([pal[0], pal[1], pal[2]])
	var ruido := FastNoiseLite.new()
	ruido.seed = semilla
	ruido.frequency = 0.02 if not familia.begins_with("gigante") else 0.006
	ruido.fractal_octaves = 4
	var tex := NoiseTexture2D.new()
	tex.width = 512
	tex.height = 256
	tex.seamless = true
	tex.noise = ruido
	tex.color_ramp = g
	var m := StandardMaterial3D.new()
	m.albedo_texture = tex
	m.roughness = 0.9
	if familia == "oceanico": m.roughness = 0.4
	return m

static func _irregular(semilla: int) -> ArrayMesh:
	var base := SphereMesh.new()
	base.radial_segments = 24
	base.rings = 12
	var arr := base.get_mesh_arrays()
	var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var ruido := FastNoiseLite.new()
	ruido.seed = semilla
	ruido.frequency = 1.4
	for i in v.size():
		var d := v[i].normalized()
		var f := 1.0 + 0.45 * ruido.get_noise_3dv(d * 2.0)
		v[i] = d * 0.5 * 2.0 * f * Vector3(1.0, 0.8, 0.9)
	arr[Mesh.ARRAY_VERTEX] = v
	var out := ArrayMesh.new()
	out.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var sm := SurfaceTool.new()
	sm.create_from(out, 0)
	sm.generate_normals()
	return sm.commit()

static func construir(planeta: Dictionary, semilla: int) -> Node3D:
	var raiz := Node3D.new()
	var mat := material(planeta["familia"], semilla)
	var forma: String = planeta["forma"]
	var piezas: Array = []
	match forma:
		"esfera":
			var s := SphereMesh.new(); piezas.append([s, Vector3.ONE, Vector3.ZERO])
		"esferoide_oblato":
			var s := SphereMesh.new(); piezas.append([s, Vector3(1.0, 0.86, 1.0), Vector3.ZERO])
		"elipsoide":
			var s := SphereMesh.new(); piezas.append([s, Vector3(1.25, 0.85, 0.8), Vector3.ZERO])
		"irregular":
			piezas.append([_irregular(semilla), Vector3.ONE, Vector3.ZERO])
		"cubico_cristalino":
			var b := BoxMesh.new(); b.size = Vector3(1.6, 1.6, 1.6); piezas.append([b, Vector3.ONE, Vector3.ZERO])
		"toroidal_ficticio":
			var t := TorusMesh.new(); t.inner_radius = 0.45; t.outer_radius = 1.0; piezas.append([t, Vector3.ONE, Vector3.ZERO])
		"cuerpo_binario_de_contacto":
			var a := SphereMesh.new(); var b := SphereMesh.new()
			piezas.append([a, Vector3.ONE * 0.9, Vector3(-0.55, 0, 0)]); piezas.append([b, Vector3.ONE * 0.7, Vector3(0.65, 0, 0)])
		_:
			var s := SphereMesh.new(); piezas.append([s, Vector3.ONE, Vector3.ZERO])
	for p in piezas:
		var mi := MeshInstance3D.new()
		mi.mesh = p[0]
		mi.scale = p[1]
		mi.position = p[2]
		mi.material_override = mat
		raiz.add_child(mi)
	if planeta.get("anillos", false):
		var anillo := MeshInstance3D.new()
		var t := TorusMesh.new(); t.inner_radius = 1.6; t.outer_radius = 2.4
		anillo.mesh = t; anillo.scale = Vector3(1, 0.02, 1)
		var am := StandardMaterial3D.new(); am.albedo_color = Color(0.8, 0.75, 0.65); am.roughness = 1.0
		anillo.material_override = am
		raiz.add_child(anillo)
	return raiz
