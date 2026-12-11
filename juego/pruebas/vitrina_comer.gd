extends Node3D
## Vitrina: la criatura traga una partícula (con boca) y recibe un empujón; saca capturas de cada momento.
var c: Criatura
var t := 0.0
var n := 0
func _ready() -> void:
	Cargador.fundir_a(0.0, 0.01)
	var env := Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = Color(0.02, 0.1, 0.16)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = Color(0.4, 0.6, 0.7)
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	var sol := DirectionalLight3D.new(); sol.rotation_degrees = Vector3(-40, 30, 0); add_child(sol)
	var cam := Camera3D.new(); add_child(cam); cam.position = Vector3(2.2, 1.2, -4.5); cam.look_at(Vector3(0, 0, -0.3))
	var g := Genoma.inicial(4242); g = Genoma.con_parte(g, "boca"); g = Genoma.con_parte(g, "flagelo")
	c = Criatura.new(); add_child(c); c.aplicar(g); c.scale = Vector3.ONE * 1.6
func _process(d: float) -> void:
	t += d
	if n == 0 and t > 0.8: n = 1; c.ingerir(c.global_position + Vector3(0.1, -0.1, -1.7), Color(1.0, 0.85, 0.3))
	var vel := Vector3.ZERO
	if t > 3.0 and t < 3.6: vel = Vector3(0, 0, -9.0 * (t - 3.0) / 0.6)
	elif t >= 3.6: vel = Vector3(0, 0, -9.0 * exp(-(t - 3.6) * 1.25))
	c.avanzar(c.global_transform.basis * vel, d)
	for k in [[0.9, "a"], [1.15, "b"], [1.5, "c"], [3.5, "d"], [3.9, "e"], [4.3, "f"]]:
		if t >= k[0] and not has_meta("s" + k[1]):
			set_meta("s" + k[1], true); get_viewport().get_texture().get_image().save_png("/tmp/claude-0/comer_%s.png" % k[1])
	if t > 4.6: get_tree().quit()
