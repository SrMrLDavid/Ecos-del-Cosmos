extends Control
## Una lámina de la pantalla de carga, dibujada por código. Hay varias y se alternan con fundido,
## como un GIF que cambia (el orden y los detalles son distintos cada vez). Provisional hasta tener arte propio.
var idx := 0
var t := 0.0
var semilla := randi()

func _process(_d: float) -> void: queue_redraw()

func _draw() -> void:
	var W := size.x; var H := size.y
	match idx:
		0: _mascota(Vector2(W * 0.66, H * 0.42 + sin(t * 1.6) * 12.0), 110.0 + 4.0 * sin(t * 3.0))
		1: _planeta(Vector2(W * 0.68, H * 0.42), minf(W, H) * 0.19)
		2: _galaxia(Vector2(W * 0.68, H * 0.42), minf(W, H) * 0.3)
		3: _microbios(W, H)

func _planeta(c: Vector2, r: float) -> void:
	var rr := RandomNumberGenerator.new(); rr.seed = semilla
	var base := Color.from_hsv(rr.randf(), 0.45, 0.8)
	draw_circle(c, r * 1.35, Color(base.r, base.g, base.b, 0.07))
	draw_arc(c, r * 1.9, PI, TAU, 40, Color(0.95, 0.9, 0.8, 0.35), 6.0, true)   # parte trasera del anillo
	draw_circle(c, r, base.darkened(0.25))
	for i in 5:
		var y := -r * 0.8 + r * 0.4 * i
		var w := sqrt(maxf(0.0, r * r - y * y))
		draw_line(c + Vector2(-w, y), c + Vector2(w, y), base.lightened(0.15 * (i % 2)).darkened(0.1), r * 0.14, true)
	draw_circle(c + Vector2(-r * 0.3, -r * 0.3), r * 0.55, Color(1, 1, 1, 0.08))
	draw_arc(c, r * 0.97, deg_to_rad(200), deg_to_rad(250), 12, Color(1, 1, 1, 0.8), 5.0, true)
	draw_arc(c, r * 1.9, 0.0, PI, 40, Color(0.95, 0.9, 0.8, 0.55), 6.0, true)    # parte delantera
	var a := t * 0.5
	draw_circle(c + Vector2(cos(a) * r * 2.4, sin(a) * r * 0.5), r * 0.16, Color(0.85, 0.85, 0.9))

func _galaxia(c: Vector2, r: float) -> void:
	var rr := RandomNumberGenerator.new(); rr.seed = semilla
	var tono := rr.randf_range(0.5, 0.85)
	for brazo in 2:
		for i in 90:
			var u := float(i) / 90.0
			var ang := u * 5.0 + brazo * PI + t * 0.12
			var rad := r * u
			var p := c + Vector2(cos(ang) * rad, sin(ang) * rad * 0.45) + Vector2(rr.randf_range(-6, 6), rr.randf_range(-6, 6))
			draw_circle(p, lerpf(5.0, 1.5, u), Color.from_hsv(tono + u * 0.15, 0.4, 1.0, 0.5 * (1.0 - u * 0.6)))
	draw_circle(c, r * 0.12, Color(1.0, 0.95, 0.8, 0.9)); draw_circle(c, r * 0.3, Color(1.0, 0.9, 0.7, 0.12))
	for i in 40:
		var p := Vector2(rr.randf() * size.x, rr.randf() * size.y)
		draw_circle(p, rr.randf_range(0.8, 2.0), Color(1, 1, 1, 0.4 + 0.4 * sin(t * 2.0 + i)))

func _microbios(W: float, H: float) -> void:
	var rr := RandomNumberGenerator.new(); rr.seed = semilla
	for i in 6:
		var c := Vector2(W * rr.randf_range(0.45, 0.9), H * rr.randf_range(0.15, 0.7)) + Vector2(sin(t * 0.6 + i) * 30.0, cos(t * 0.5 + i * 2.0) * 20.0)
		var r := rr.randf_range(22.0, 60.0); var col := Color.from_hsv(rr.randf_range(0.45, 0.95), 0.5, 0.95)
		draw_circle(c, r, Color(col.r, col.g, col.b, 0.28)); draw_arc(c, r, 0, TAU, 28, Color(1, 1, 1, 0.6), 2.0, true)
		draw_circle(c + Vector2(r * 0.2, 0), r * 0.3, Color(col.r, col.g, col.b, 0.7))
		draw_arc(c, r * 0.9, deg_to_rad(200), deg_to_rad(245), 8, Color(1, 1, 1, 0.8), 3.0, true)
		var prev := c + Vector2(-r, 0)
		for j in range(1, 7):
			var u := float(j) / 6.0
			var p := c + Vector2(-r * (1.0 + u * 0.8), sin(t * 5.0 + i - u * 5.0) * r * 0.2 * u)
			draw_line(prev, p, Color(1, 1, 1, 0.45), lerpf(4.0, 1.0, u), true); prev = p

## Célula amable dibujada por código (realismo orgánico + alma de caricatura).
func _mascota(c: Vector2, r: float) -> void:
	var pts := PackedVector2Array()
	for i in 48:
		var a := TAU * float(i) / 48.0
		pts.append(c + Vector2(cos(a) * r * 1.12, sin(a) * r * 0.92) * (1.0 + 0.03 * sin(a * 3.0 + t * 2.0)))
	draw_circle(c, r * 1.55, Color(0.4, 0.95, 0.9, 0.06))
	draw_colored_polygon(pts, Color(0.35, 0.85, 0.9, 0.38))
	var cierre := pts.duplicate(); cierre.append(pts[0])
	draw_polyline(cierre, Color(0.85, 1.0, 1.0, 0.85), 3.0, true)
	draw_circle(c + Vector2(-r * 0.15, r * 0.1), r * 0.3, Color(1.0, 0.7, 0.35))
	draw_circle(c + Vector2(-r * 0.15, r * 0.1), r * 0.3, Color(1, 1, 1, 0.12))
	var cols := [Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)]
	for i in 3:
		var a := t * (0.6 + 0.2 * i) + i * 2.1
		draw_circle(c + Vector2(cos(a) * r * 0.55, sin(a) * r * 0.4), r * 0.09, cols[i])
	# ojo
	var ojo := c + Vector2(r * 0.42, -r * 0.22)
	draw_circle(ojo, r * 0.26, Color(1, 1, 0.97)); draw_circle(ojo + Vector2(r * 0.05, 0), r * 0.13, Color(0.05, 0.08, 0.12))
	draw_circle(ojo + Vector2(r * 0.09, -r * 0.05), r * 0.045, Color.WHITE)
	# brillo de caricatura
	draw_arc(c, r * 0.95, deg_to_rad(200), deg_to_rad(250), 12, Color(1, 1, 1, 0.8), 6.0, true)
	# cola ondulante
	var prev := c + Vector2(-r * 1.05, 0)
	for j in range(1, 9):
		var u := float(j) / 8.0
		var p := c + Vector2(-r * (1.05 + u * 0.9), sin(t * 6.0 - u * 6.0) * r * 0.16 * u)
		draw_line(prev, p, Color(0.6, 0.95, 0.95, 0.7), lerpf(8.0, 2.0, u), true); prev = p
