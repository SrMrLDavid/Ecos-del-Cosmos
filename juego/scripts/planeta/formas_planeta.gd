class_name FormasPlaneta
extends RefCounted
## Construye cuerpos planetarios de baja complejidad geométrica.
## El relieve es geometría real de baja resolución, no solo una textura de color.
## La misma semilla produce exactamente la misma superficie.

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

## Desplaza los vértices sobre la normal radial. El resultado mantiene una forma
## global aproximadamente esférica, pero incorpora cuencas, dorsales y montañas.
## Los cuerpos pequeños e irregulares reciben amplitudes mayores que los mundos masivos.
static func _relieve_esferico(semilla: int, familia: String, segmentos: int = 48, anillos: int = 32) -> ArrayMesh:
	var base := SphereMesh.new()
	base.radial_segments = segmentos
	base.rings = anillos
	var arr := base.get_mesh_arrays()
	var vertices: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var ruido_grande := FastNoiseLite.new()
	ruido_grande.seed = semilla
	ruido_grande.frequency = 1.65
	ruido_grande.fractal_octaves = 4
	ruido_grande.fractal_gain = 0.52
	var ruido_fino := FastNoiseLite.new()
	ruido_fino.seed = semilla ^ 0x5A17
	ruido_fino.frequency = 5.2
	ruido_fino.fractal_octaves = 2
	var amplitud := 0.075
	if familia == "cuerpo_menor": amplitud = 0.19
	elif familia == "helado" or familia == "gigante_helado": amplitud = 0.045
	elif familia == "oceanico": amplitud = 0.035
	elif familia.begins_with("gigante"): amplitud = 0.012
	for i in vertices.size():
		var direccion := vertices[i].normalized()
		var continental := ruido_grande.get_noise_3dv(direccion * 2.0)
		var detalle := ruido_fino.get_noise_3dv(direccion * 2.0)
		# Una cresta suave separa dorsales elevadas de cuencas amplias.
		var cresta := 1.0 - absf(ruido_grande.get_noise_3dv(direccion * 3.7))
		var desplazamiento := continental * amplitud + detalle * amplitud * 0.18
		desplazamiento += (cresta - 0.5) * amplitud * 0.16
		vertices[i] = direccion * (1.0 + desplazamiento)
	arr[Mesh.ARRAY_VERTEX] = vertices
	var temporal := ArrayMesh.new()
	temporal.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var superficie := SurfaceTool.new()
	superficie.create_from(temporal, 0)
	superficie.generate_normals()
	return superficie.commit()

## Forma de asteroides y cuerpos de poca gravedad: contorno irregular y asimétrico.
static func _irregular(semilla: int) -> ArrayMesh:
	return _relieve_esferico(semilla, "cuerpo_menor", 32, 20)

static func _agregar_capa_atmosferica(raiz: Node3D, color: Color, escala: Vector3 = Vector3.ONE * 1.035) -> void:
	var capa := MeshInstance3D.new()
	capa.name = "CapaAtmosferica"
	var esfera := SphereMesh.new()
	esfera.radial_segments = 32
	esfera.rings = 20
	capa.mesh = esfera
	capa.scale = escala
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	mat.cull_mode = BaseMaterial3D.CULL_FRONT
	mat.albedo_color = Color(color.r, color.g, color.b, 0.075)
	mat.emission_enabled = true
	mat.emission = color * 0.12
	capa.material_override = mat
	capa.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	raiz.add_child(capa)

static func construir(planeta: Dictionary, semilla: int) -> Node3D:
	var raiz := Node3D.new()
	var familia := str(planeta.get("familia", "rocoso"))
	var mat := material(familia, semilla)
	var forma: String = str(planeta.get("forma", "esfera"))
	var piezas: Array = []
	match forma:
		"esfera":
			piezas.append([_relieve_esferico(semilla, familia), Vector3.ONE, Vector3.ZERO])
		"esferoide_oblato":
			piezas.append([_relieve_esferico(semilla, familia), Vector3(1.0, 0.86, 1.0), Vector3.ZERO])
		"elipsoide":
			piezas.append([_relieve_esferico(semilla, familia), Vector3(1.25, 0.85, 0.8), Vector3.ZERO])
		"irregular":
			piezas.append([_irregular(semilla), Vector3.ONE, Vector3.ZERO])
		"cubico_cristalino":
			var b := BoxMesh.new()
			b.size = Vector3(1.6, 1.6, 1.6)
			piezas.append([b, Vector3.ONE, Vector3.ZERO])
		"toroidal_ficticio":
			var t := TorusMesh.new()
			t.inner_radius = 0.45
			t.outer_radius = 1.0
			piezas.append([t, Vector3.ONE, Vector3.ZERO])
		"cuerpo_binario_de_contacto":
			var a := SphereMesh.new()
			var b := SphereMesh.new()
			piezas.append([a, Vector3.ONE * 0.9, Vector3(-0.55, 0, 0)])
			piezas.append([b, Vector3.ONE * 0.7, Vector3(0.65, 0, 0)])
		_:
			piezas.append([_relieve_esferico(semilla, familia), Vector3.ONE, Vector3.ZERO])
	for pieza in piezas:
		var mi := MeshInstance3D.new()
		mi.mesh = pieza[0]
		mi.scale = pieza[1]
		mi.position = pieza[2]
		mi.material_override = mat
		mi.name = "SuperficiePlanetaria"
		raiz.add_child(mi)
	# Atmósfera separada: añade limbo/bruma, nunca determina la forma del cuerpo.
	var datos_atmosfera: Variant = planeta.get("atmosfera", null)
	var tiene_atmosfera := false
	if datos_atmosfera is Dictionary:
		tiene_atmosfera = true
	elif datos_atmosfera is Color:
		tiene_atmosfera = true
	elif datos_atmosfera is bool:
		tiene_atmosfera = datos_atmosfera
	elif datos_atmosfera is String:
		tiene_atmosfera = not datos_atmosfera.is_empty() and datos_atmosfera.to_lower() not in ["ninguna", "sin_atmosfera", "vacío", "vacio"]
	if tiene_atmosfera:
		var color_atmosfera := Color(0.42, 0.68, 0.9)
		if datos_atmosfera is Dictionary:
			var color_dato: Variant = datos_atmosfera.get("color", color_atmosfera)
			if color_dato is Color:
				color_atmosfera = color_dato
		elif datos_atmosfera is Color:
			color_atmosfera = datos_atmosfera
		_agregar_capa_atmosferica(raiz, color_atmosfera)
	if planeta.get("anillos", false):
		var anillo := MeshInstance3D.new()
		var t := TorusMesh.new()
		t.inner_radius = 1.6
		t.outer_radius = 2.4
		anillo.mesh = t
		anillo.scale = Vector3(1, 0.02, 1)
		var am := StandardMaterial3D.new()
		am.albedo_color = Color(0.8, 0.75, 0.65)
		am.roughness = 1.0
		anillo.material_override = am
		anillo.name = "AnillosPlanetarios"
		raiz.add_child(anillo)
	return raiz
