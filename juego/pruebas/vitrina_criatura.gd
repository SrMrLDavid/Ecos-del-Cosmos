extends Node3D
## Vitrina: muestra la criatura básica y con todas las partes desde varios ángulos (solo para revisar el modelado).
func _ready() -> void:
	var env := Environment.new(); env.background_mode = Environment.BG_COLOR; env.background_color = Color(0.02, 0.05, 0.1)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR; env.ambient_light_color = Color(0.4, 0.5, 0.6)
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	var l := DirectionalLight3D.new(); l.rotation_degrees = Vector3(-40, 30, 0); add_child(l)
	var g := Genoma.inicial(4242)
	var a := Criatura.new(); add_child(a); a.aplicar_ahora(g); a.position = Vector3(-5, 0, 0)
	var gt := g
	for t in Genoma.PARTES.keys(): gt = Genoma.con_parte(gt, t)
	var b := Criatura.new(); add_child(b); b.aplicar_ahora(gt); b.position = Vector3(1.5, 0, 0)
	var cam := Camera3D.new(); add_child(cam); cam.position = Vector3(-1.8, 2.2, 7.5); cam.look_at(Vector3(-1.8, 0.2, 0.8))
	get_tree().create_timer(2.0).timeout.connect(func():
		get_viewport().get_texture().get_image().save_png("/tmp/claude-0/vit_1.png")
		a.rotation.y = 1.6; b.rotation.y = 1.6; cam.position = Vector3(-1.8, 4.5, 7.0); cam.look_at(Vector3(-1.8, 0.0, 0.5)))
	get_tree().create_timer(3.0).timeout.connect(func():
		get_viewport().get_texture().get_image().save_png("/tmp/claude-0/vit_2.png"); get_tree().quit())
