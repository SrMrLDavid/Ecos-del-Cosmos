class_name Jugador
extends RefCounted
## Física mínima del caminante sobre una esfera: gravedad hacia el centro, salto, suelo por función de altura.
## Sin motor de física: estable, ligera y comprobable en pruebas.

var terreno: Terreno
var pos: Vector3
var vel_radial := 0.0      # velocidad hacia arriba (+) o abajo (-)
var adelante: Vector3       # dirección tangente
var altura_ojos := 1.7
var gravedad: float         # u/s², escalada con la gravedad real del planeta
var salto_v: float
var en_suelo := true

func _init(t: Terreno, g_real: float, dir_inicial: Vector3) -> void:
	terreno = t
	gravedad = 9.81 * g_real * 1.6      # un poco exagerada para que se sienta bien en pantalla
	salto_v = 5.2
	var d := dir_inicial.normalized()
	pos = d * terreno.radio_suelo(d)
	var ref := Vector3.UP if absf(d.dot(Vector3.UP)) < 0.9 else Vector3.RIGHT
	adelante = (ref - d * ref.dot(d)).normalized()

func arriba() -> Vector3: return pos.normalized()

func girar(rad: float) -> void:
	adelante = adelante.rotated(arriba(), rad)

func saltar() -> void:
	if en_suelo:
		vel_radial = salto_v; en_suelo = false

func paso(delta: float, mov: Vector2, velocidad: float) -> void:
	# mov.y>0 = adelante, mov.x>0 = derecha
	var up := arriba()
	adelante = (adelante - up * adelante.dot(up)).normalized()
	var derecha := adelante.cross(up).normalized()
	var desplaz := (adelante * mov.y + derecha * mov.x)
	if desplaz.length() > 1.0: desplaz = desplaz.normalized()
	var nuevo := pos + desplaz * velocidad * delta
	var r := nuevo.length()
	var dir := nuevo / r
	var suelo := terreno.radio_suelo(dir)
	# Pendiente demasiado empinada (más de ~42°): no se sube.
	if en_suelo and suelo - pos.length() > 0.9 * velocidad * delta * desplaz.length() + 0.02:
		nuevo = pos
	else:
		pos = nuevo
	var rr := pos.length()
	# Pegado al suelo al bajar pendientes suaves (evita flotar y perder el salto).
	if en_suelo and vel_radial <= 0.0:
		var s0 := terreno.radio_suelo(pos.normalized())
		if rr - s0 < 0.5:
			rr = s0
			pos = pos.normalized() * rr
	vel_radial -= gravedad * delta
	rr += vel_radial * delta
	var s := terreno.radio_suelo(pos.normalized())
	if rr <= s:
		rr = s; vel_radial = 0.0; en_suelo = true
	else:
		en_suelo = false
	pos = pos.normalized() * rr
