class_name Transicion
extends CanvasLayer
## Transición corta de cámara para cambios dentro de una escena o para entregar el control a otra escena.
## El coste del efecto se adapta al perfil gráfico para no penalizar equipos de baja potencia.

const CODIGO := """
shader_type canvas_item;
uniform sampler2D pantalla : hint_screen_texture, filter_linear;
uniform float fuerza : hint_range(0.0, 1.0) = 0.0;
uniform float destello : hint_range(0.0, 1.0) = 0.0;
uniform vec3 tinte : source_color = vec3(0.55, 0.75, 1.0);
uniform int muestras = 3;
void fragment() {
	vec2 uv = SCREEN_UV;
	vec2 c = uv - vec2(0.5);
	float d = length(c);
	float k = fuerza * (0.25 + d * 0.9);
	int total = clamp(muestras, 1, 4);
	vec3 col = vec3(0.0);
	for (int i = 0; i < 4; i++) {
		if (i >= total) { break; }
		float s = total == 1 ? 1.0 : float(i) / float(total - 1);
		vec2 o = c * s * k;
		col.r += texture(pantalla, uv - o * 1.00).r;
		col.g += texture(pantalla, uv - o * 1.07).g;
		col.b += texture(pantalla, uv - o * 1.15).b;
	}
	col /= float(total);
	col *= 1.0 + fuerza * 0.6;
	col *= 1.0 - smoothstep(0.35, 0.95, d) * fuerza * 0.7;
	col = mix(col, tinte, destello * destello);
	COLOR = vec4(col, 1.0);
}
"""

var rect: ColorRect
var mat: ShaderMaterial
var ocupada := false

static func muestras_por_nivel(nivel: int) -> int:
	if nivel <= 0:
		return 1
	if nivel == 1:
		return 3
	return 4

func _ready() -> void:
	layer = 50
	var sh := Shader.new()
	sh.code = CODIGO
	mat = ShaderMaterial.new()
	mat.shader = sh
	rect = ColorRect.new()
	rect.material = mat
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.visible = false
	add_child(rect)
	_actualizar_calidad()

func _actualizar_calidad() -> void:
	if mat == null:
		return
	mat.set_shader_parameter("muestras", muestras_por_nivel(Ajustes.nivel()))

func _iniciar(camara: Camera3D) -> bool:
	if ocupada or not is_instance_valid(camara) or mat == null or rect == null:
		return false
	ocupada = true
	_actualizar_calidad()
	rect.visible = true
	return true

func _duraciones(rapido: bool) -> Vector2:
	return Vector2(0.3, 0.35) if rapido else Vector2(0.75, 0.9)

func _subir_hasta_el_pico(camara: Camera3D, rapido: bool) -> float:
	var tiempos := _duraciones(rapido)
	var fov_inicial := camara.fov
	var tw := create_tween().set_parallel(true)
	tw.tween_method(
		func(v: float): mat.set_shader_parameter("fuerza", v),
		0.0, 1.0, tiempos.x
	).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tw.tween_method(
		func(v: float): mat.set_shader_parameter("destello", v),
		0.0, 1.0, tiempos.x
	).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tw.tween_property(camara, "fov", fov_inicial + 40.0, tiempos.x
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await tw.finished
	return fov_inicial

## Salto dentro de la misma escena: llama el callback en el pico y restaura la cámara al terminar.
func salto(camara: Camera3D, al_pico: Callable, rapido: bool = false) -> void:
	if not _iniciar(camara):
		return
	var fov_inicial: float = await _subir_hasta_el_pico(camara, rapido)
	if not is_instance_valid(self):
		return
	if al_pico.is_valid():
		al_pico.call()
	if not is_instance_valid(self) or not is_instance_valid(camara):
		return

	var tiempos := _duraciones(rapido)
	var tw2 := create_tween().set_parallel(true)
	tw2.tween_method(
		func(v: float): mat.set_shader_parameter("destello", v),
		1.0, 0.0, tiempos.y * 0.6
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw2.tween_method(
		func(v: float): mat.set_shader_parameter("fuerza", v),
		1.0, 0.0, tiempos.y
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw2.tween_property(camara, "fov", fov_inicial, tiempos.y
	).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	await tw2.finished
	if not is_instance_valid(self):
		return
	if is_instance_valid(camara):
		camara.fov = fov_inicial
	if is_instance_valid(rect):
		rect.visible = false
	ocupada = false

## Salto que entrega el control a otra escena.
## El callback debe iniciar el cambio de escena; esta función no vuelve a tocar la cámara ni esta capa
## después de llamarlo, porque ambas pueden ser destruidas durante el cambio.
func salto_escena(camara: Camera3D, al_pico: Callable, rapido: bool = false) -> void:
	if not _iniciar(camara):
		return
	await _subir_hasta_el_pico(camara, rapido)
	if not is_instance_valid(self):
		return
	if al_pico.is_valid():
		al_pico.call()
	# No restaurar el FOV ni ocultar el velo: el cargador global cubre el cambio con su propio fundido.
