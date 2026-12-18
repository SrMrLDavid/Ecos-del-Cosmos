class_name Criatura
extends Node3D
## Criatura gelatinosa. Un cuerpo blando (malla de pocos vértices que se deforma por código cada cuadro, sin shaders),
## con un "resorte de gelatina" que lo hace estirarse, rebotar y doblarse al acelerar o girar, orgánulos que flotan por
## dentro con retraso (se nota la masa blanda) y apéndices que se mueven de verdad: flagelo corto desde el inicio,
## flagelo largo, cilios, espinas, mancha ocular y pelos sensores al evolucionar.
## Sin hilos, sin shaders propios y sin MultiMesh: seguro en móviles. (La versión con campos de distancia está en archivo/.)

var genoma: Dictionary = {}
var listo := false
var estrem := 0.0                       # 0..1: sacudida cuando la membrana sufre daño

static var probado := false             # el cuerpo blando ya se comprobó sin cierres en este arranque
var estatico := false                   # modo seguro: sin deformación por cuadro
var _cuadros := 0

var cuerpo: MeshInstance3D
var apend: MeshInstance3D
var mat_cuerpo: StandardMaterial3D
var mat_fino: StandardMaterial3D
var dirs: PackedVector3Array
var uvs: PackedVector2Array
var indices: PackedInt32Array
var radios := Vector3(1.0, 0.85, 1.15)
var t := 0.0
var _acum := 0.0
# gelatina
var J := Vector3.ZERO
var Jv := Vector3.ZERO
var _vl_prev := Vector3.ZERO
var _st := 0.0
var _fl := 0.0
var _fl_v := 0.0
var _dir_prev := Vector3(0, 0, -1)
var _impulso := 0.0                     # 0..1, qué tan fuerte empuja ahora
# partes y orgánulos
var _orgs: Array = []                   # {nodo, base, fase, k}
var _partes: Array = []                 # {tipo, nodo, dir, grupo}
var _crec: Dictionary = {}              # tipo -> crecimiento actual 0..1
var _crec_obj: Dictionary = {}
var _color := Color(0.4, 0.9, 0.9)
var _onda := 0.0                        # amplitud de la onda de rebote (de atrás hacia adelante)
var _fase_onda := 0.0
var _bocados: Array = []                # {dir, t, nodo}: partículas que se están tragando
var _brillo := 0.0                      # destello del núcleo al digerir
var _nucleo_mat: StandardMaterial3D
const DIR_BOCA := Vector3(0.0, -0.12, -1.0)

const LADOS_COLA := 5
const SEG_COLA := 14

func _init() -> void:
	t = randf() * 20.0
	mat_cuerpo = StandardMaterial3D.new()
	mat_cuerpo.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
	mat_cuerpo.albedo_texture = TemaArtesanal.textura_plastilina()
	mat_cuerpo.roughness = 0.88; mat_cuerpo.metallic_specular = 0.18
	mat_cuerpo.rim_enabled = true; mat_cuerpo.rim = 0.22; mat_cuerpo.rim_tint = 0.12
	mat_cuerpo.emission_enabled = true; mat_cuerpo.emission_energy_multiplier = 0.08
	mat_fino = StandardMaterial3D.new()
	mat_fino.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; mat_fino.roughness = 0.68
	mat_fino.emission_enabled = true; mat_fino.emission_energy_multiplier = 0.18; mat_fino.cull_mode = BaseMaterial3D.CULL_DISABLED
	var esf := SphereMesh.new(); esf.radial_segments = 28; esf.rings = 14
	var arr := esf.get_mesh_arrays()
	dirs = (arr[Mesh.ARRAY_VERTEX] as PackedVector3Array).duplicate()
	uvs = (arr[Mesh.ARRAY_TEX_UV] as PackedVector2Array).duplicate()
	for i in dirs.size(): dirs[i] = dirs[i].normalized()
	indices = arr[Mesh.ARRAY_INDEX]
	cuerpo = MeshInstance3D.new(); cuerpo.mesh = ArrayMesh.new(); cuerpo.material_override = mat_cuerpo
	cuerpo.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(cuerpo)
	apend = MeshInstance3D.new(); apend.mesh = ArrayMesh.new(); apend.material_override = mat_fino
	apend.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(apend)
	estatico = not Ajustes.etapa_activa("blando")
	if not probado and not estatico: Ajustes.etapa_inicio("blando")
	_deformar()

# ------------------------------------------------------------------ genoma
func aplicar(g: Dictionary, animar: bool = false, _pasos: int = 4) -> void:
	genoma = g
	radios = Vector3(float(g.get("rx", 1.0)), float(g.get("ry", 0.85)), float(g.get("rz", 1.15)))
	_color = Genoma.color(g)
	mat_cuerpo.albedo_color = Color(_color.r, _color.g, _color.b, 0.82); mat_cuerpo.emission = _color * 0.12
	mat_cuerpo.rim_tint = 0.12
	mat_fino.albedo_color = Color(_color.r * 0.9 + 0.1, _color.g * 0.9 + 0.1, _color.b * 0.9 + 0.1, 0.7); mat_fino.emission = _color
	_orgánulos()
	_crear_partes(animar)
	listo = true
	_deformar()

## Traga una partícula que está en `pos_mundo`: la membrana se hunde, la envuelve y la lleva al interior (fagocitosis).
func ingerir(pos_mundo: Vector3, color: Color) -> void:
	var loc := global_transform.affine_inverse() * pos_mundo
	var d := loc.normalized() if loc.length() > 0.01 else Vector3(0, 0, -1)
	if _bocados.size() >= 4:
		_agregar_vesicula(color, d); return
	var nodo := _esfera(0.1, color, 1.2); add_child(nodo)
	_bocados.append({"dir": d, "t": 0.0, "nodo": nodo, "color": color})

func _agregar_vesicula(color: Color, d: Vector3) -> void:
	var v := _esfera(randf_range(0.07, 0.12), color, 0.7); add_child(v)
	_orgs.append({"nodo": v, "base": d * radios * 0.35, "fase": randf() * TAU, "k": randf_range(0.7, 1.2)})
	while _orgs.size() > 13:
		(_orgs[1]["nodo"] as Node).queue_free(); _orgs.remove_at(1)    # la más antigua (el núcleo es el 0)
	_brillo = 1.0

func aplicar_ahora(g: Dictionary) -> void: aplicar(g, false)

func _tiene(tipo: String) -> bool: return genoma.has("partes") and Genoma.tiene(genoma, tipo)

func _orgánulos() -> void:
	for o in _orgs: (o["nodo"] as Node).queue_free()
	_orgs.clear()
	var rr := RandomNumberGenerator.new(); rr.seed = int(genoma.get("hue", 0.5) * 1000.0) + 5
	var nuc := _esfera(0.3, Color(1.0, 0.62, 0.55), 0.5); add_child(nuc)
	_nucleo_mat = nuc.material_override
	_orgs.append({"nodo": nuc, "base": Vector3(0, 0, 0.05), "fase": 0.0, "k": 0.5})
	var cols := [Color(1.0, 0.55, 0.7), Color(1.0, 0.8, 0.45), Color(0.55, 0.95, 0.95), Color(0.6, 0.95, 0.5)]
	for i in 8:
		var c: Color = cols[i % cols.size()]
		var v := _esfera(rr.randf_range(0.06, 0.13), c, 0.6); add_child(v)
		var dir := Vector3(rr.randfn(), rr.randfn(), rr.randfn()).normalized()
		_orgs.append({"nodo": v, "base": dir * rr.randf_range(0.3, 0.62) * radios, "fase": rr.randf() * TAU, "k": rr.randf_range(0.7, 1.2)})

func _esfera(r: float, c: Color, emi: float) -> MeshInstance3D:
	var mi := MeshInstance3D.new(); var s := SphereMesh.new(); s.radius = r; s.height = r * 2.0; s.radial_segments = 12; s.rings = 6; mi.mesh = s
	var m := StandardMaterial3D.new(); m.albedo_color = c; m.roughness = 0.45; m.emission_enabled = true; m.emission = c; m.emission_energy_multiplier = emi
	mi.material_override = m; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; return mi

func _crear_partes(animar: bool) -> void:
	for p in _partes: (p["nodo"] as Node).queue_free()
	_partes.clear(); _crec_obj.clear()
	var lista: Array = genoma.get("partes", [])
	for i in lista.size():
		var tipo: String = lista[i]["tipo"]
		_crec_obj[tipo] = 1.0
		if not _crec.has(tipo): _crec[tipo] = 0.0 if (animar and i == lista.size() - 1) else 1.0
		match tipo:
			"espinas":
				for k in 10:
					var a := float(k) * 2.399 ; var y := 1.0 - (float(k) + 0.5) / 5.0
					var d := Vector3(cos(a) * sqrt(maxf(0.0, 1.0 - y * y)), y, sin(a) * sqrt(maxf(0.0, 1.0 - y * y))).normalized()
					var mi := MeshInstance3D.new(); var cil := CylinderMesh.new(); cil.top_radius = 0.0; cil.bottom_radius = 0.075; cil.height = 0.42; cil.radial_segments = 8
					mi.mesh = cil; mi.material_override = mat_fino; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(mi)
					_partes.append({"tipo": tipo, "nodo": mi, "dir": d, "largo": 0.42})
			"boca":
				var mi := MeshInstance3D.new(); var tor := TorusMesh.new(); tor.inner_radius = 0.1; tor.outer_radius = 0.2; tor.rings = 16; tor.ring_segments = 8; mi.mesh = tor
				var lm := StandardMaterial3D.new(); lm.albedo_color = Color(1.0, 0.55, 0.62); lm.roughness = 0.4; lm.emission_enabled = true; lm.emission = Color(1.0, 0.45, 0.55); lm.emission_energy_multiplier = 0.5
				mi.material_override = lm; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(mi)
				_partes.append({"tipo": tipo, "nodo": mi, "dir": DIR_BOCA.normalized(), "largo": 0.01})
			"fotorreceptor":
				var o := _esfera(0.17, Color(1.0, 1.0, 0.95), 0.25); add_child(o)
				var pu := _esfera(0.09, Color(0.04, 0.07, 0.1), 0.0); pu.position = Vector3(0, 0, -0.12); o.add_child(pu)
				var br := _esfera(0.03, Color.WHITE, 1.0); br.position = Vector3(0.04, 0.045, -0.17); o.add_child(br)
				_partes.append({"tipo": tipo, "nodo": o, "dir": Vector3(0.0, 0.45, -0.9).normalized(), "largo": 0.0})
			"mecanorreceptor":
				for k in 7:
					var a := float(k) * 2.399; var y := 0.55 - float(k) * 0.16
					var d := Vector3(cos(a) * sqrt(maxf(0.0, 1.0 - y * y)), y, sin(a) * sqrt(maxf(0.0, 1.0 - y * y))).normalized()
					var mi := MeshInstance3D.new(); var cil := CylinderMesh.new(); cil.top_radius = 0.012; cil.bottom_radius = 0.02; cil.height = 0.5; cil.radial_segments = 5
					mi.mesh = cil; mi.material_override = mat_fino; mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF; add_child(mi)
					var bulbo := _esfera(0.04, Color(1.0, 0.9, 0.5), 0.8); bulbo.position = Vector3(0, 0.27, 0); mi.add_child(bulbo)
					_partes.append({"tipo": tipo, "nodo": mi, "dir": d, "largo": 0.5})

# ------------------------------------------------------------------ movimiento
## Llamar cada cuadro con la velocidad en el mundo: el cuerpo se estira, rebota y se dobla como una masa blanda.
func avanzar(vel: Vector3, dt: float) -> void:
	if dt <= 0.0 or estatico: return
	var sp := vel.length()
	_impulso += (clampf(sp / 12.0, 0.0, 1.0) - _impulso) * minf(1.0, dt * 4.0)
	var vl := global_transform.basis.inverse() * vel
	var a := ((vl - _vl_prev) / dt).limit_length(70.0)
	_vl_prev = vl
	Jv += (-90.0 * J - 9.0 * Jv - a * 0.014) * dt
	_onda = maxf(_onda - dt * 0.9, minf(a.length() * 0.02, 1.0))
	J = (J + Jv * dt).limit_length(0.5)
	_st += (clampf(sp * 0.012, 0.0, 0.2) - _st) * minf(1.0, dt * 6.0)
	var giro := 0.0
	if sp > 0.5:
		var dir := vel / sp
		giro = clampf(_dir_prev.cross(dir).y / dt * 0.3, -1.0, 1.0)
		_dir_prev = dir
	var acc := (giro - _fl) * 70.0 - _fl_v * 9.0
	_fl_v += acc * dt; _fl = clampf(_fl + _fl_v * dt, -1.0, 1.0)

func _process(d: float) -> void:
	t += d
	_fase_onda += d * 12.0
	_brillo = maxf(0.0, _brillo - d * 1.6)
	if _nucleo_mat: _nucleo_mat.emission_energy_multiplier = 0.5 + _brillo * 2.2
	for k in _crec.keys():
		var obj: float = float(_crec_obj.get(k, 0.0))
		_crec[k] = move_toward(float(_crec[k]), obj, d * 0.7)
	_cuadros += 1
	if not probado and not estatico and _cuadros > 20:
		Ajustes.etapa_fin("blando"); probado = true
	if estatico: return
	_acum += d
	var intervalo := 1.0 / float(Calidad.perfil_actual().get("hz_animacion", 60))
	if _acum >= intervalo:
		_acum = 0.0
		_deformar()
	_mover_partes()

# ------------------------------------------------------------------ geometría
func _punto(d: Vector3) -> Vector3:
	var l := 0.06 * sin(t * 1.1 + d.x * 2.3 + d.y * 1.7) + 0.05 * sin(t * 0.8 + d.y * 2.9 - d.z * 2.1) + 0.04 * sin(t * 1.5 + d.z * 2.5 + d.x * 1.9)
	if estrem > 0.0: l += estrem * 0.07 * sin(t * 35.0 + d.x * 9.0 + d.y * 7.0)
	if _onda > 0.01: l += _onda * 0.17 * sin(4.5 * d.z * radios.z + _fase_onda) * (1.0 - 0.5 * absf(d.z))     # onda de atrás hacia adelante
	var hoyo := 0.0
	for b in _bocados: hoyo += float(b.get("prof", 0.0)) * 0.34 * exp(-(1.0 - d.dot(b["dir"] as Vector3)) * 7.0)
	if _tiene("boca"):
		var kb := float(_crec.get("boca", 0.0)); hoyo += kb * kb * 0.5 * exp(-(1.0 - d.dot(DIR_BOCA.normalized())) * 16.0)
	var p := Vector3(d.x * radios.x, d.y * radios.y, d.z * radios.z) * (1.0 + l) * (1.0 - hoyo)
	var jn := J.normalized() if J.length_squared() > 0.000001 else Vector3.ZERO
	p += J * (0.5 + 0.5 * d.dot(jn))
	p.x += _fl * p.z * p.z * 0.2
	return p

func _normal(d: Vector3) -> Vector3:
	return Vector3(d.x / radios.x, d.y / radios.y, d.z / radios.z).normalized()

func _deformar() -> void:
	var n := dirs.size()
	var vs := PackedVector3Array(); vs.resize(n)
	var ns := PackedVector3Array(); ns.resize(n)
	for i in n:
		var d := dirs[i]
		vs[i] = _punto(d); ns[i] = _normal(d)
	var arr := []; arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = vs; arr[Mesh.ARRAY_NORMAL] = ns; arr[Mesh.ARRAY_TEX_UV] = uvs; arr[Mesh.ARRAY_INDEX] = indices
	var m: ArrayMesh = cuerpo.mesh
	m.clear_surfaces(); m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	cuerpo.scale = Vector3(1.0 - 0.3 * _st, 1.0 - 0.3 * _st, 1.0 + _st)
	_apendices()

func _apendices() -> void:
	var vs := PackedVector3Array(); var ns := PackedVector3Array(); var ix := PackedInt32Array()
	# flagelo: corto desde el inicio (la célula primitiva ya puede nadar un poco); largo y rápido al evolucionar
	var k_fl := float(_crec.get("flagelo", 0.0)) if _tiene("flagelo") else 0.0
	var largo := 0.9 + 1.5 * k_fl
	var amp := 0.06 + 0.07 * k_fl + 0.12 * _impulso * (0.6 + 0.4 * k_fl)
	var freq := 3.0 + 9.0 * _impulso + 3.0 * k_fl
	var raiz := _punto(Vector3(0, 0, 1)) + Vector3(0, 0, -0.05)
	var pts: Array = []
	for i in SEG_COLA + 1:
		var u := float(i) / SEG_COLA
		var x := amp * u * sin(t * freq - u * 7.0)
		var y := amp * 0.5 * u * sin(t * freq * 0.9 - u * 6.0 + 1.0)
		pts.append(raiz + Vector3(x, y, u * largo) + J * u * 0.8)
	_tubo(pts, 0.075, 0.014, LADOS_COLA, vs, ns, ix)
	# cilios: pelillos que ondulan en cadena
	if _tiene("cilios"):
		var kc := float(_crec.get("cilios", 0.0))
		for k in 30:
			var a := float(k) * 2.399; var y := 1.0 - (float(k) + 0.5) / 15.0
			var d := Vector3(cos(a) * sqrt(maxf(0.0, 1.0 - y * y)), y, sin(a) * sqrt(maxf(0.0, 1.0 - y * y))).normalized()
			var nrm := _normal(d); var raiz_c := _punto(d)
			var tang := nrm.cross(Vector3.UP if absf(nrm.y) < 0.9 else Vector3.RIGHT).normalized()
			var onda := sin(t * (7.0 + 6.0 * _impulso) - float(k) * 0.9) * (0.35 + 0.3 * _impulso)
			var cp: Array = []
			for s in 4:
				var u2 := float(s) / 3.0
				cp.append(raiz_c + nrm * (u2 * 0.3 * kc) + tang * (onda * u2 * u2 * 0.3 * kc))
			_tubo(cp, 0.022, 0.006, 3, vs, ns, ix)
	var arr := []; arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = vs; arr[Mesh.ARRAY_NORMAL] = ns; arr[Mesh.ARRAY_INDEX] = ix
	var m: ArrayMesh = apend.mesh
	m.clear_surfaces(); m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)

func _tubo(pts: Array, r0: float, r1: float, lados: int, vs: PackedVector3Array, ns: PackedVector3Array, ix: PackedInt32Array) -> void:
	var base := vs.size(); var n := pts.size()
	for i in n:
		var p: Vector3 = pts[i]
		var tg: Vector3 = ((pts[mini(i + 1, n - 1)] as Vector3) - (pts[maxi(i - 1, 0)] as Vector3)).normalized()
		var nn := tg.cross(Vector3.UP if absf(tg.y) < 0.95 else Vector3.RIGHT).normalized(); var bb := tg.cross(nn)
		var r := lerpf(r0, r1, float(i) / float(n - 1))
		for j in lados:
			var a := TAU * float(j) / lados
			var off := nn * cos(a) + bb * sin(a)
			vs.append(p + off * r); ns.append(off)
	for i in n - 1:
		for j in lados:
			var j2 := (j + 1) % lados
			var a0 := base + i * lados + j; var a1 := base + i * lados + j2; var b0 := base + (i + 1) * lados + j; var b1 := base + (i + 1) * lados + j2
			ix.append_array(PackedInt32Array([a0, b0, a1, a1, b0, b1]))

func _mover_bocados(dt: float) -> void:
	var fin: Array = []
	for b in _bocados:
		b["t"] = float(b["t"]) + dt
		var tt: float = b["t"]; var d: Vector3 = b["dir"]; var nodo: Node3D = b["nodo"]
		var sup := _punto(d)
		if tt < 0.4:
			var u := smoothstep(0.0, 1.0, tt / 0.4)
			b["prof"] = u
			nodo.position = sup + _normal(d) * (0.9 * (1.0 - u)) + _normal(d) * 0.05
			nodo.scale = Vector3.ONE
		elif tt < 1.0:
			var u2 := smoothstep(0.0, 1.0, (tt - 0.4) / 0.6)
			b["prof"] = (1.0 - u2) - 0.25 * sin(u2 * PI)               # se cierra con un pequeño rebote
			nodo.position = sup.lerp(d * radios * 0.3 + J * 0.9, u2)
			nodo.scale = Vector3.ONE * lerpf(1.0, 0.7, u2)
		else: fin.append(b)
	for b in fin:
		(b["nodo"] as Node).queue_free(); _bocados.erase(b); _agregar_vesicula(b["color"], b["dir"])

func _mover_partes() -> void:
	_mover_bocados(get_process_delta_time())
	for o in _orgs:
		var f: float = o["fase"]; var k: float = o["k"]; var b: Vector3 = o["base"]
		var p := b + Vector3(sin(t * 0.7 * k + f), cos(t * 0.5 * k + f * 2.0), sin(t * 0.6 * k + f * 3.0)) * 0.07 + J * 0.9
		(o["nodo"] as Node3D).position = p
	for pa in _partes:
		var d: Vector3 = pa["dir"]; var nodo: Node3D = pa["nodo"]
		var k := float(_crec.get(pa["tipo"], 1.0)); k = k * k * (3.0 - 2.0 * k)
		var nrm := _normal(d); var raiz := _punto(d)
		var largo: float = pa["largo"]
		nodo.position = raiz + nrm * (largo * 0.4 * k)
		if largo > 0.0:
			nodo.basis = Basis(Quaternion(Vector3.UP, nrm)).scaled(Vector3.ONE * maxf(k, 0.001))
			if pa["tipo"] == "mecanorreceptor": nodo.rotate_object_local(Vector3.RIGHT, 0.12 * sin(t * 2.0 + d.x * 5.0))
		else:
			nodo.basis = Basis.looking_at(-nrm, Vector3.UP).scaled(Vector3.ONE * maxf(k, 0.001))
