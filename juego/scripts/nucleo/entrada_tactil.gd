class_name EntradaTactil
extends RefCounted
## Gestos táctiles reutilizables: joystick flotante a la izquierda y arrastre para mirar a la derecha.
## No toca nodos: la escena lee `activo`/`origen` para dibujar el círculo y recibe el giro de `procesar`.

var frontera := 0.42        # fracción del ancho: a la izquierda joystick, a la derecha mirar
var radio := 70.0           # píxeles de arrastre para llegar al máximo
var mov := Vector2.ZERO     # x derecha, y adelante (la pantalla crece hacia abajo, aquí se invierte)
var activo := false         # joystick en uso
var origen := Vector2.ZERO
var _id_joy := -1
var _id_mirar := -1

func _init(p_frontera: float = 0.42) -> void: frontera = p_frontera

## Devuelve el desplazamiento de mirada (en píxeles) de este evento; (0,0) si no hubo.
## `excluir`: zonas (botones) donde un toque no debe iniciar gestos.
func procesar(ev: InputEvent, vista: Vector2, excluir: Array = []) -> Vector2:
	if ev is InputEventScreenTouch:
		if ev.device == InputEvent.DEVICE_ID_EMULATION: return Vector2.ZERO
		if ev.pressed:
			for r in excluir:
				if (r as Rect2).has_point(ev.position): return Vector2.ZERO
			if ev.position.x < vista.x * frontera and _id_joy == -1:
				_id_joy = ev.index; origen = ev.position; activo = true
			elif ev.position.x >= vista.x * frontera and _id_mirar == -1:
				_id_mirar = ev.index
		else:
			if ev.index == _id_joy: _id_joy = -1; mov = Vector2.ZERO; activo = false
			if ev.index == _id_mirar: _id_mirar = -1
	elif ev is InputEventScreenDrag:
		if ev.device == InputEvent.DEVICE_ID_EMULATION: return Vector2.ZERO
		if ev.index == _id_joy:
			var d: Vector2 = (ev.position - origen) / radio
			mov = Vector2(d.x, -d.y).limit_length(1.0)
		elif ev.index == _id_mirar:
			return ev.relative
	return Vector2.ZERO

func reiniciar() -> void:
	mov = Vector2.ZERO; activo = false; _id_joy = -1; _id_mirar = -1
