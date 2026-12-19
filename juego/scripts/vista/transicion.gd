class_name Transicion
extends CanvasLayer
## Transición de "salto": zoom radial con estelas, separación cromática, destello y golpe de campo de visión.
## Se pide con `await salto(camara, al_pico)`. En el punto más fuerte se llama `al_pico` (aquí se cambia de escenario).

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

func _actualizar_calidad() -> void:
	if mat == null:
		return
	mat.set_shader_parameter("muestras", muestras_por_nivel(Ajustes.nivel()))

func _ready() -> void:
	layer = 50
	var sh := Shader.new(); sh.code = CODIGO
	mat = ShaderMaterial.new()
	mat.shader = sh
	_actualizar_calidad()
	rect = ColorRect.new()
	rect.material = mat
	rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.visible = false
	add_child(rect)

func salto(camara: Camera3D, al_pico: Callable, rapido: bool = false) -> void:
	if ocupada: return
	ocupada = true
	# La transición reduce las muestras en perfiles modestos para bajar el coste de GPU.
	mat.set_shader_parameter("calidad", Ajustes.nivel())
	var t_sube := 0.3 if rapido else 0.75
	var t_baja := 0.35 if rapido else 0.9
	rect.visible = true
	var fov0 := camara.fov
	var tw := create_tween().set_parallel(true)
	tw.tween_method(func(v): mat.set_shader_parameter("fuerza", v), 0.0, 1.0, t_sube).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tw.tween_method(func(v): mat.set_shader_parameter("destello", v), 0.0, 1.0, t_sube).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	tw.tween_property(camara, "fov", fov0 + 40.0, t_sube).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	await tw.finished
	al_pico.call()
	var tw2 := create_tween().set_parallel(true)
	tw2.tween_method(func(v): mat.set_shader_parameter("destello", v), 1.0, 0.0, t_baja * 0.6).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw2.tween_method(func(v): mat.set_shader_parameter("fuerza", v), 1.0, 0.0, t_baja).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw2.tween_property(camara, "fov", fov0, t_baja).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	await tw2.finished
	rect.visible = false
	ocupada = false
