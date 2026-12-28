class_name PlanetaProc
extends Node3D
## Planeta procedural completo, visto desde el espacio: relieve, océanos, biomas por clima, nubes, atmósfera y anillos.
## Todo sale de los datos del universo (familia, temperatura, atmósfera, rotación) y de una semilla.
## Seguro para móviles: solo StandardMaterial3D con colores por vértice (sin shaders propios ni MultiMesh).
## La malla se calcula en un hilo (solo arreglos) y se crea en el hilo principal.

signal generado

var datos: Dictionary = {}
var semilla := 0
var resolucion := 48
var info: Dictionary = {}
var cuerpo: MeshInstance3D
var nubes: MeshInstance3D
var giro := 0.0
var listo := false
var _hilo: Thread

const ATMOS := {
	"nitrogeno_oxigeno": [Color(0.35, 0.62, 1.0), 1.0], "nitrogeno": [Color(0.6, 0.7, 0.9), 0.45],
	"co2": [Color(0.95, 0.62, 0.45), 0.5], "co2_densa": [Color(0.95, 0.75, 0.45), 1.3],
	"metano_nitrogeno": [Color(0.85, 0.6, 0.25), 1.1], "vapor_amoniaco": [Color(0.82, 0.86, 0.6), 0.9],
	"hidrogeno_helio": [Color(0.9, 0.8, 0.6), 0.5],
}

func iniciar(planeta: Dictionary, sem: int, res: int = 48) -> void:
	datos = planeta; semilla = sem; resolucion = res
	giro = TAU / (maxf(float(planeta.get("rotacion_horas", 24.0)), 4.0) * 3.0)
	_hilo = Thread.new()
	var p := planeta.duplicate(); var s := sem; var r := res
	_hilo.start(func() -> Dictionary: return generar(p, s, r))

func _process(delta: float) -> void:
	if _hilo and not _hilo.is_alive():
		var res: Dictionary = _hilo.wait_to_finish(); _hilo = null
		_montar(res)
	if listo:
		if cuerpo: cuerpo.rotation.y += giro * delta
		if nubes: nubes.rotation.y += giro * delta * 1.25

func _exit_tree() -> void:
	if _hilo: _hilo.wait_to_finish(); _hilo = null

func _montar(res: Dictionary) -> void:
	info = res["info"]
	var m := ArrayMesh.new(); m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, res["arrays"])
	cuerpo = MeshInstance3D.new(); cuerpo.mesh = m
	var mat := StandardMaterial3D.new(); mat.vertex_color_use_as_albedo = true; mat.roughness = 0.82; mat.metallic_specular = 0.25
	var ruta_textura := str(datos.get("textura_superficie", "")).strip_edges()
	if not ruta_textura.is_empty():
		var textura := load(ruta_textura) as Texture2D
		if textura:
			mat.albedo_texture = textura
			mat.vertex_color_use_as_albedo = false
			mat.roughness = clampf(float(datos.get("rugosidad_superficie", 0.88)), 0.05, 1.0)
		else:
			push_warning("PlanetaProc: no se pudo cargar la textura '%s'; se conserva el color procedural." % ruta_textura)
	cuerpo.material_override = mat; add_child(cuerpo)
	var fam: String = datos.get("familia", "rocoso")
	var atm: String = datos.get("atmosfera", "ninguna")
	if info.get("anillos", false): _anillos()
	if ATMOS.has(atm):
		var a: Array = ATMOS[atm]
		var col: Color = a[0]; var fuerza: float = a[1]
		if fam != "gigante_gaseoso" and fam != "gigante_helado" and atm in ["nitrogeno_oxigeno", "co2_densa", "metano_nitrogeno", "vapor_amoniaco"]: _nubes(col, fuerza)
		_halo(col, fuerza)
	listo = true
	generado.emit()

func _halo(col: Color, fuerza: float) -> void:
	for k in 3:
		var s := SphereMesh.new(); var r: float = [1.03, 1.07, 1.12][k]; s.radius = r; s.height = r * 2.0; s.radial_segments = 48; s.rings = 24
		var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.cull_mode = BaseMaterial3D.CULL_FRONT; m.albedo_color = Color(col.r, col.g, col.b, [0.16, 0.08, 0.04][k] * fuerza)
		var mi := MeshInstance3D.new(); mi.mesh = s; mi.material_override = m; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(mi)

func _nubes(col: Color, fuerza: float) -> void:
	var s := SphereMesh.new(); s.radius = 1.0 + float(info.get("amp", 0.03)) * 1.4 + 0.012; s.height = s.radius * 2.0; s.radial_segments = 128; s.rings = 64
	var arr := s.get_mesh_arrays(); var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var n := FastNoiseLite.new(); n.seed = semilla + 77; n.frequency = 1.0; n.fractal_octaves = 5
	var blanco := Color(1, 1, 1).lerp(col, 0.25 if col.b < 0.9 else 0.0)
	var cols := PackedColorArray()
	for p in v:
		var d := p.normalized()
		var x := n.get_noise_3dv(d * 2.4) + 0.35 * n.get_noise_3dv(d * 6.0)
		cols.append(Color(blanco.r, blanco.g, blanco.b, clampf(smoothstep(0.02, 0.5, x), 0.0, 0.9) * clampf(fuerza, 0.0, 1.0)))
	arr[Mesh.ARRAY_COLOR] = cols
	var m := ArrayMesh.new(); m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var mat := StandardMaterial3D.new(); mat.vertex_color_use_as_albedo = true; mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mat.roughness = 1.0
	nubes = MeshInstance3D.new(); nubes.mesh = m; nubes.material_override = mat; nubes.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(nubes)

func _anillos() -> void:
	var rr := RandomNumberGenerator.new(); rr.seed = semilla + 5
	var verts := PackedVector3Array(); var cols := PackedColorArray(); var idx := PackedInt32Array()
	var tramos := 60; var seg := 120
	var base := Color.from_hsv(rr.randf_range(0.05, 0.12), rr.randf_range(0.1, 0.35), rr.randf_range(0.7, 0.95))
	for i in tramos + 1:
		var u := float(i) / tramos
		var rad := lerpf(1.45, 2.4, u)
		var dens := clampf(0.5 + 0.5 * sin(u * 37.0 + rr.randf() * 0.0) * sin(u * 11.0 + 1.0), 0.0, 1.0) * smoothstep(0.0, 0.08, u) * smoothstep(1.0, 0.85, u)
		for j in seg + 1:
			var a := TAU * float(j) / seg
			verts.append(Vector3(cos(a) * rad, 0.0, sin(a) * rad)); cols.append(Color(base.r, base.g, base.b, dens * 0.8))
	for i in tramos:
		for j in seg:
			var a0 := i * (seg + 1) + j; var a1 := a0 + 1; var b0 := a0 + seg + 1; var b1 := b0 + 1
			idx.append_array(PackedInt32Array([a0, b0, a1, a1, b0, b1]))
	var arr := []; arr.resize(Mesh.ARRAY_MAX); arr[Mesh.ARRAY_VERTEX] = verts; arr[Mesh.ARRAY_COLOR] = cols; arr[Mesh.ARRAY_INDEX] = idx
	var m := ArrayMesh.new(); m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var mat := StandardMaterial3D.new(); mat.vertex_color_use_as_albedo = true; mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	var mi := MeshInstance3D.new(); mi.mesh = m; mi.material_override = mat; mi.rotation_degrees = Vector3(rr.randf_range(8, 28), 0, rr.randf_range(-10, 10)); add_child(mi)

# ------------------------------------------------------------------ generación (se puede llamar desde un hilo)
static func _ruido(sem: int, tipo: int, octavas: int = 5) -> FastNoiseLite:
	var n := FastNoiseLite.new(); n.seed = sem; n.frequency = 1.0; n.fractal_octaves = octavas
	n.noise_type = tipo
	return n

static func generar(p: Dictionary, sem: int, res: int) -> Dictionary:
	var fam: String = p.get("familia", "rocoso")
	var atm: String = p.get("atmosfera", "ninguna")
	var ruta_textura := str(p.get("textura_superficie", "")).strip_edges()
	var usa_textura := not ruta_textura.is_empty()
	var temp: float = float(p.get("temperatura_k", 280.0))
	var rr := RandomNumberGenerator.new(); rr.seed = sem * 31 + 7
	var cont := _ruido(sem, FastNoiseLite.TYPE_SIMPLEX_SMOOTH, 5)
	var cresta := _ruido(sem + 11, FastNoiseLite.TYPE_SIMPLEX_SMOOTH, 4); cresta.fractal_type = FastNoiseLite.FRACTAL_RIDGED
	var humedad := _ruido(sem + 23, FastNoiseLite.TYPE_SIMPLEX_SMOOTH, 3)
	var crater := _ruido(sem + 31, FastNoiseLite.TYPE_CELLULAR, 1); crater.cellular_return_type = FastNoiseLite.RETURN_DISTANCE
	var banda := _ruido(sem + 41, FastNoiseLite.TYPE_SIMPLEX_SMOOTH, 4)
	var gas := fam.begins_with("gigante")
	var hay_agua := fam == "oceanico" or bool(p.get("agua_visual", false)) or (fam == "rocoso" and atm == "nitrogeno_oxigeno" and temp > 240.0 and temp < 330.0)
	var mar := -9.0
	if fam == "oceanico": mar = rr.randf_range(0.12, 0.3)
	elif bool(p.get("agua_visual", false)): mar = rr.randf_range(-0.02, 0.10)
	elif hay_agua: mar = rr.randf_range(-0.05, 0.12)
	var radio_t: float = float(p.get("radio_tierras", 1.0))
	var amp := 0.03 if radio_t < 0.5 else 0.014      # los mundos grandes son casi esféricos: su gravedad aplana el relieve
	if fam == "oceanico": amp = 0.016
	if fam == "cuerpo_menor": amp = 0.2
	if gas: amp = 0.0
	# Un mapa equirectangular ya contiene el relieve visual; se deja solo una
	# ondulación física muy suave para no desalinear costas y montañas del mapa.
	if usa_textura: amp = 0.003
	var tcentro := clampf(float(p.get("temperatura_visual", (temp - 285.0) / 45.0)), -2.0, 1.2)
	var factor_relieve_visual := clampf(float(p.get("factor_relieve_visual", 1.0)), 0.75, 1.5)
	amp *= factor_relieve_visual
	var humedad_base_visual := clampf(float(p.get("humedad_visual", 0.0)), -1.0, 1.0)
	var n := res + 1
	var verts := PackedVector3Array(); var norms := PackedVector3Array(); var cols := PackedColorArray(); var idx := PackedInt32Array()
	var uvs := PackedVector2Array()
	verts.resize(6 * n * n); norms.resize(6 * n * n); cols.resize(6 * n * n)
	if usa_textura: uvs.resize(6 * n * n)
	var base_ejes := [[Vector3.RIGHT, Vector3.UP, Vector3.BACK], [Vector3.LEFT, Vector3.UP, Vector3.FORWARD], [Vector3.UP, Vector3.BACK, Vector3.RIGHT],
		[Vector3.DOWN, Vector3.FORWARD, Vector3.RIGHT], [Vector3.BACK, Vector3.UP, Vector3.LEFT], [Vector3.FORWARD, Vector3.UP, Vector3.RIGHT]]
	var agua_total := 0
	var altura := func(d: Vector3) -> float:
		if gas: return 0.0
		var c := cont.get_noise_3dv(d * 1.25) * 1.25
		var cr := (cresta.get_noise_3dv(d * 3.2) + 1.0) * 0.5
		var h := c + 0.55 * pow(cr, 2.2) * smoothstep(0.0, 0.5, c) + 0.12 * cont.get_noise_3dv(d * 8.0)
		if mar < -5.0 and fam != "helado":
			# sin océanos: cráteres (distancia al centro de celdas) y relieve más rugoso
			var cd := crater.get_noise_3dv(d * (4.0 if fam != "cuerpo_menor" else 2.2))
			h += 0.55 * (smoothstep(-0.55, -0.9, cd) - 0.6 * smoothstep(-0.35, -0.55, cd) * 0.0) - 0.25 * smoothstep(-0.9, -0.55, cd)
		return h
	for f in 6:
		var ej: Array = base_ejes[f]
		var o: Vector3 = ej[0]; var a: Vector3 = ej[1]; var b: Vector3 = ej[2]
		for j in n:
			for i in n:
				var u := (float(i) / res) * 2.0 - 1.0; var v := (float(j) / res) * 2.0 - 1.0
				var cubo := o + a * v + b * u
				var d := cubo.normalized()
				var h: float = altura.call(d)
				var hr := maxf(h, mar) if mar > -5.0 else h
				var r := 1.0 + amp * hr
				var k := f * n * n + j * n + i
				verts[k] = d * r
				if usa_textura:
					# Rotación de 45°: sitúa la costura del mapa sobre una arista
					# del cubo-esfera en vez de atravesar una cara y estirar el continente.
					var lon_x := (d.x - d.z) * 0.7071067811865476
					var lon_z := (d.x + d.z) * 0.7071067811865476
					uvs[k] = Vector2(
						atan2(lon_x, lon_z) / TAU + 0.5,
						acos(clampf(d.y, -1.0, 1.0)) / PI
					)
				# normal por diferencias finitas del relieve
				var t1 := d.cross(Vector3.UP if absf(d.y) < 0.95 else Vector3.RIGHT).normalized(); var t2 := d.cross(t1)
				var e := 0.012
				var d1 := (d + t1 * e).normalized(); var d2 := (d + t2 * e).normalized()
				var h1: float = altura.call(d1); var h2: float = altura.call(d2)
				if mar > -5.0: h1 = maxf(h1, mar); h2 = maxf(h2, mar)
				var p0 := d * r; var p1 := d1 * (1.0 + amp * h1); var p2 := d2 * (1.0 + amp * h2)
				var nn := (p1 - p0).cross(p2 - p0).normalized()
				norms[k] = nn if nn.dot(d) > 0.0 else -nn
				var lat := absf(d.y)
				var col := Color.WHITE
				if gas:
					var t := d.y * 7.0 + banda.get_noise_3dv(d * 2.2) * 1.6 + banda.get_noise_3dv(d * 7.0) * 0.35
					var pal := _paleta_gas(fam, sem)
					col = pal[0].lerp(pal[1], clampf(smoothstep(0.25, 0.75, sin(t) * 0.5 + 0.5), 0.0, 1.0)).lerp(pal[2], clampf(sin(t * 0.37 + 1.0) * 0.5 + 0.5, 0.0, 1.0) * 0.7)
				elif fam == "helado":
					var gri := (cresta.get_noise_3dv(d * 5.0) + 1.0) * 0.5
					col = Color(0.86, 0.93, 1.0).lerp(Color(0.45, 0.65, 0.85), smoothstep(0.65, 0.95, gri) * 0.8)
				elif fam == "carbonoso":
					var g2 := (cresta.get_noise_3dv(d * 4.0) + 1.0) * 0.5
					col = Color(0.05, 0.05, 0.06).lerp(Color(0.18, 0.15, 0.14), clampf(h * 0.5 + 0.4, 0.0, 1.0))
					col = col.lerp(Color(0.9, 0.35, 0.08), smoothstep(0.9, 0.97, g2) * 0.7)
				elif mar > -5.0:
					var humedad_local := clampf(humedad_base_visual * 0.55 + humedad.get_noise_3dv(d * 2.0) * 0.75, -1.0, 1.0)
					col = _bioma(h, mar, lat, tcentro, humedad_local, cresta.get_noise_3dv(d * 6.0))
					if h < mar: agua_total += 1
				else:
					var tono := clampf(h * 0.35 + 0.5, 0.0, 1.0)
					var pal2: Array = FormasPlaneta.PALETAS.get(fam, FormasPlaneta.PALETAS["rocoso"])
					col = (pal2[0] as Color).lerp(pal2[1], tono).lerp(pal2[2], smoothstep(0.7, 1.0, tono) * 0.6)
					col = col.darkened(0.12 * humedad.get_noise_3dv(d * 5.0))
				cols[k] = col
	for f in 6:
		for j in res:
			for i in res:
				var a0 := f * n * n + j * n + i; var a1 := a0 + 1; var b0 := a0 + n; var b1 := b0 + 1
				idx.append_array(PackedInt32Array([a0, a1, b0, a1, b1, b0]))
	var arr := []; arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts; arr[Mesh.ARRAY_NORMAL] = norms; arr[Mesh.ARRAY_COLOR] = cols; arr[Mesh.ARRAY_INDEX] = idx
	if usa_textura: arr[Mesh.ARRAY_TEX_UV] = uvs
	return {"arrays": arr, "info": {"mar": mar, "amp": amp, "cobertura_agua": float(agua_total) / float(6 * n * n), "anillos": bool(p.get("anillos", false)), "textura_superficie": usa_textura}}

static func _paleta_gas(fam: String, sem: int) -> Array:
	var r := RandomNumberGenerator.new(); r.seed = sem + 99
	if fam == "gigante_helado":
		return [Color(0.25, 0.55, 0.8), Color(0.5, 0.8, 0.9), Color(0.7, 0.92, 0.95)]
	var h := r.randf_range(0.04, 0.12)
	return [Color.from_hsv(h, 0.5, 0.6), Color.from_hsv(h + 0.02, 0.25, 0.92), Color.from_hsv(h - 0.02, 0.6, 0.45)]

static func _bioma(h: float, mar: float, lat: float, tcentro: float, hum: float, rug: float) -> Color:
	if h < mar:
		var prof := mar - h
		var c := Color(0.02, 0.09, 0.28).lerp(Color(0.1, 0.5, 0.62), exp(-prof * 5.0))
		if tcentro - lat * 1.5 < -0.55: c = c.lerp(Color(0.85, 0.93, 0.98), 0.85)      # hielo marino
		return c
	var alt := h - mar
	var tl := tcentro - lat * 1.5 - alt * 0.9 + rug * 0.05
	if tl < -0.2: return Color(0.93, 0.96, 1.0)
	if alt < 0.035: return Color(0.82, 0.76, 0.55)
	if alt > 0.62: return Color(0.93, 0.95, 0.97) if tl < 0.45 else Color(0.5, 0.46, 0.42)
	if alt > 0.4: return Color(0.5, 0.46, 0.42).lerp(Color(0.38, 0.35, 0.33), clampf(rug, 0.0, 1.0))
	if tl < 0.1: return Color(0.45, 0.5, 0.45)
	if hum < -0.12: return Color(0.78, 0.64, 0.4).lerp(Color(0.62, 0.45, 0.28), clampf(-hum * 1.5, 0.0, 1.0))
	return Color(0.2, 0.5, 0.18).lerp(Color(0.08, 0.3, 0.12), clampf(hum * 1.6 + 0.4, 0.0, 1.0))
