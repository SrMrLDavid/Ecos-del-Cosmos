class_name Terreno
extends RefCounted
## Relieve del primer mundo: altura según la dirección desde el centro (esfera con montañas y valles).
## Todo es función pura de (semilla, dirección): determinista y sin física del motor.

var radio: float
var relieve: float
var ruido: FastNoiseLite
var ruido_fino: FastNoiseLite
var nivel_mar: float = -9999.0

func _init(semilla: int, radio_mundo: float, relieve_max: float, con_mar: bool) -> void:
	radio = radio_mundo
	relieve = relieve_max
	ruido = FastNoiseLite.new(); ruido.seed = semilla; ruido.frequency = 0.9; ruido.fractal_octaves = 4
	ruido_fino = FastNoiseLite.new(); ruido_fino.seed = semilla + 7; ruido_fino.frequency = 4.0; ruido_fino.fractal_octaves = 2
	if con_mar: nivel_mar = -relieve * 0.15

## Altura sobre el radio base, en unidades del mundo.
func altura(dir: Vector3) -> float:
	var d := dir.normalized()
	var base := ruido.get_noise_3dv(d) * relieve
	var fino := ruido_fino.get_noise_3dv(d) * relieve * 0.08
	return base + fino

## Radio del suelo en esa dirección (el agua, si existe, actúa como suelo plano).
func radio_suelo(dir: Vector3) -> float:
	return radio + maxf(altura(dir), nivel_mar)

func malla(segmentos: int = 96) -> ArrayMesh:
	var base := SphereMesh.new()
	base.radial_segments = segmentos; base.rings = segmentos / 2
	var arr := base.get_mesh_arrays()
	var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var col := PackedColorArray(); col.resize(v.size())
	for i in v.size():
		var d := v[i].normalized()
		var h := altura(d)
		v[i] = d * (radio + maxf(h, nivel_mar))
		var u := clampf((h / relieve + 1.0) * 0.5, 0.0, 1.0)
		col[i] = Color(0.28, 0.2, 0.15).lerp(Color(0.6, 0.5, 0.38), u).lerp(Color(0.85, 0.82, 0.78), clampf((u - 0.75) * 4.0, 0.0, 1.0))
		if h < nivel_mar: col[i] = Color(0.08, 0.2, 0.32)
	arr[Mesh.ARRAY_VERTEX] = v
	arr[Mesh.ARRAY_COLOR] = col
	var tmp := ArrayMesh.new()
	tmp.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var st := SurfaceTool.new()
	st.create_from(tmp, 0)
	st.generate_normals()
	return st.commit()
