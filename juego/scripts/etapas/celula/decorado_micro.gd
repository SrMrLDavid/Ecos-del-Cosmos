class_name DecoradoMicro
extends Node3D
## Decorado del hábitat, colocado según la posición MACRO de la célula (no hay un "suelo del mundo" fijo):
## chimenea / grieta, sedimento, superficie o hielo, gotas y rayos. Solo se dibuja lo que está en el mapa cerca;
## las distancias están comprimidas (MundoMicro.K_VIS) para poder verlas: el decorado no está a escala.

var tipo: String
var h: Dictionary
var suelo: MeshInstance3D
var techo: MeshInstance3D
var cono: MeshInstance3D
var punta: MeshInstance3D
var luz_vent: OmniLight3D
var pluma: CPUParticles3D
var piedras: Array = []          # [{nodo, mm: Vector3}]
var gotas: Array = []            # [{nodo, mm: Vector3}]
var rayo_luz: OmniLight3D
var rayo_malla: MeshInstance3D

func construir(tipo_habitat: String, semilla: int) -> void:
	tipo = tipo_habitat; h = MundoMicro.HABITATS[tipo]
	var rng := RandomNumberGenerator.new(); rng.seed = semilla + 77
	if float(h["fondo"]) > -INF: _suelo(rng)
	if float(h["techo"]) < INF: _techo()
	if float(h["r_peligro"]) > 0.0: _chimenea()
	if tipo == "gotas_atmosfericas": _gotas(rng)

func _suelo(rng: RandomNumberGenerator) -> void:
	suelo = MeshInstance3D.new(); var pl := PlaneMesh.new(); pl.size = Vector2(3000, 3000); suelo.mesh = pl
	var c0: Color = {"fumarola_hidrotermal": Color(0.07, 0.07, 0.09), "poza_termal": Color(0.25, 0.2, 0.14), "oceano_bajo_hielo": Color(0.08, 0.1, 0.14), "poza_de_marea": Color(0.3, 0.27, 0.2)}.get(tipo, Color(0.1, 0.1, 0.1))
	var mat := StandardMaterial3D.new(); mat.albedo_color = c0; mat.roughness = 1.0; suelo.material_override = mat; add_child(suelo)
	for i in int(70 * Ajustes.factor_particulas()):
		var n := MeshInstance3D.new(); var s := SphereMesh.new(); var r := rng.randf_range(1.5, 9.0)
		s.radius = r; s.height = r * 1.2; s.radial_segments = 8; s.rings = 4; n.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = c0 * rng.randf_range(0.7, 1.5); m.roughness = 1.0; n.material_override = m; add_child(n)
		piedras.append({"nodo": n, "mm": Vector3(rng.randf_range(-70, 70), float(h["fondo"]), rng.randf_range(-70, 70)), "r": r})

func _techo() -> void:
	techo = MeshInstance3D.new(); var pl := PlaneMesh.new(); pl.size = Vector2(3000, 3000); techo.mesh = pl
	var m := StandardMaterial3D.new(); m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.albedo_color = {"poza_de_marea": Color(1.0, 0.95, 0.5, 0.35), "oceano_bajo_hielo": Color(0.8, 0.92, 1.0, 0.6), "poza_termal": Color(0.8, 0.9, 1.0, 0.25)}.get(tipo, Color(1, 1, 1, 0.3))
	techo.material_override = m; add_child(techo)

func _chimenea() -> void:
	cono = MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 6.0; cm.bottom_radius = 70.0; cm.height = 90.0; cono.mesh = cm
	var mr := StandardMaterial3D.new(); mr.albedo_color = Color(0.08, 0.06, 0.07); mr.roughness = 1.0; cono.material_override = mr; add_child(cono)
	punta = MeshInstance3D.new(); var sp := SphereMesh.new(); sp.radius = 12.0; sp.height = 24.0; punta.mesh = sp
	var mp := StandardMaterial3D.new(); mp.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mp.disable_fog = true
	mp.albedo_color = Color(0.7, 0.85, 1.0) if tipo == "oceano_bajo_hielo" else Color(1.0, 0.6, 0.25); punta.material_override = mp; add_child(punta)
	luz_vent = OmniLight3D.new(); luz_vent.light_color = Color(1.0, 0.6, 0.3); luz_vent.light_energy = 2.6; luz_vent.omni_range = 160.0; add_child(luz_vent)
	pluma = CPUParticles3D.new(); pluma.amount = int(140 * Ajustes.factor_particulas()); pluma.lifetime = 7.0; pluma.preprocess = 7.0
	pluma.direction = Vector3.UP; pluma.spread = 14.0; pluma.initial_velocity_min = 6.0; pluma.initial_velocity_max = 16.0; pluma.gravity = Vector3.ZERO
	pluma.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE; pluma.emission_sphere_radius = 8.0; pluma.scale_amount_min = 1.0; pluma.scale_amount_max = 4.0
	var pm := SphereMesh.new(); pm.radius = 1.0; pm.height = 2.0; pm.radial_segments = 6; pm.rings = 3
	var pmat := StandardMaterial3D.new(); pmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; pmat.albedo_color = Color(1.0, 0.65, 0.3, 0.55); pmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	pm.material = pmat; pluma.mesh = pm
	var gr := Gradient.new(); gr.colors = PackedColorArray([Color(1.0, 0.8, 0.4, 0.9), Color(1.0, 0.4, 0.1, 0.5), Color(0.3, 0.2, 0.2, 0.0)]); gr.offsets = PackedFloat32Array([0.0, 0.4, 1.0])
	pluma.color_ramp = gr; add_child(pluma)

func _gotas(rng: RandomNumberGenerator) -> void:
	for i in int(55 * Ajustes.factor_particulas() + 10):
		var mi := MeshInstance3D.new(); var s := SphereMesh.new(); var r := rng.randf_range(8.0, 28.0); s.radius = r; s.height = r * 2.0; s.radial_segments = 16; s.rings = 8; mi.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = Color(1.0, 0.8, 0.5, 0.12); m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA; m.emission_enabled = true; m.emission = Color(0.9, 0.5, 0.2) * 0.25
		mi.material_override = m; add_child(mi)
		gotas.append({"nodo": mi, "mm": Vector3(rng.randf_range(-14, 14), rng.randf_range(-14, 14), rng.randf_range(-14, 14))})
	rayo_luz = OmniLight3D.new(); rayo_luz.light_color = Color(1, 0.95, 0.8); rayo_luz.omni_range = 220.0; rayo_luz.light_energy = 0.0; add_child(rayo_luz)
	rayo_malla = MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 1.2; cm.bottom_radius = 1.2; cm.height = 600.0; rayo_malla.mesh = cm
	var mm := StandardMaterial3D.new(); mm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mm.albedo_color = Color(1, 1, 0.9); rayo_malla.material_override = mm; rayo_malla.visible = false; add_child(rayo_malla)

func actualizar(sim: SimCelula, t: float) -> void:
	var K := MundoMicro.K_VIS
	if suelo:
		var y := sim.punto_visual(Vector3(0, float(h["fondo"]), 0)).y
		suelo.global_position = Vector3(sim.pos.x, y, sim.pos.z)
		for p in piedras:
			var q := sim.punto_visual(p["mm"]); (p["nodo"] as Node3D).global_position = Vector3(q.x, q.y + float(p["r"]) * 0.2, q.z)
	if techo:
		techo.global_position = Vector3(sim.pos.x, sim.punto_visual(Vector3(0, float(h["techo"]), 0)).y, sim.pos.z)
		if tipo == "poza_de_marea": (techo.material_override as StandardMaterial3D).albedo_color.a = 0.15 + 0.3 * sim.mundo.uv(t)
	if cono:
		var f := sim.mundo.fuente()
		cono.global_position = sim.punto_visual(f + Vector3(0, -45.0 / K, 0)) + Vector3(0, 0, 0)
		punta.global_position = sim.punto_visual(f) + Vector3(0, 2.0, 0)
		luz_vent.global_position = punta.global_position + Vector3(0, 8, 0); luz_vent.light_energy = 2.4 + 0.5 * sin(t * 3.0)
		pluma.global_position = punta.global_position + Vector3(0, 6, 0)
	for g in gotas: (g["nodo"] as Node3D).global_position = sim.punto_visual(g["mm"])
	if rayo_luz:
		rayo_luz.light_energy = 0.0; rayo_malla.visible = false
		for r in sim.rayos:
			if r["t"] > 0.25 and r["t"] < 0.9:
				var q := sim.punto_visual(r["pos"])
				rayo_luz.global_position = q; rayo_luz.light_energy = 6.0 * (1.0 - (r["t"] - 0.25) / 0.65)
				rayo_malla.global_position = q + Vector3(0, 300, 0); rayo_malla.visible = true
