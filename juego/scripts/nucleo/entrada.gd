class_name Entrada
extends RefCounted
## Capa única de entrada: teclado, mando y táctil se leen como ACCIONES.
## Las acciones salen de datos/controles.json y se registran en InputMap una sola vez.
## Ninguna escena debería leer teclas directamente (Input.is_key_pressed) ni usar keycode.

static var preparada := false
## Estado táctil compartido (lo alimenta EntradaTactil); se suma al vector de teclado y mando.
static var tactil_mover := Vector2.ZERO
## Quien atiende «atrás» (botón atrás de Android, Esc/B en menús): la escena activa registra aquí su manejador y lo quita al salir.
## Devuelve true si lo atendió. Sin manejador, «atrás» se ignora (p. ej. durante una carga).
static var al_atras: Callable = Callable()

static func atras() -> bool:
	if not al_atras.is_valid(): return false
	return bool(al_atras.call())

static func preparar() -> void:
	if preparada: return
	preparada = true
	var acciones := Datos.catalogo("controles")
	for id in acciones:
		if not InputMap.has_action(id): InputMap.add_action(id, 0.25)
		var a: Dictionary = acciones[id]
		for t in a.get("teclas", []):
			var k := OS.find_keycode_from_string(str(t))
			if k == KEY_NONE: Registro.anotar("error", "controles: tecla desconocida '%s' en %s" % [t, id]); continue
			var ev := InputEventKey.new(); ev.physical_keycode = k
			if not InputMap.action_has_event(id, ev): InputMap.action_add_event(id, ev)
		var m: Variant = a.get("mando", null)
		if typeof(m) == TYPE_DICTIONARY:
			if m.has("eje"):
				var e := InputEventJoypadMotion.new(); e.axis = int(m["eje"]) as JoyAxis; e.axis_value = float(m.get("signo", 1))
				InputMap.action_add_event(id, e)
			elif m.has("boton"):
				var b := InputEventJoypadButton.new(); b.button_index = int(m["boton"]) as JoyButton
				InputMap.action_add_event(id, b)

## Movimiento plano combinado (teclado + mando + táctil), con longitud ≤ 1. y+ = adelante.
static func mover() -> Vector2:
	preparar()
	var v := Input.get_vector("mover_izq", "mover_der", "mover_abajo", "mover_arriba") + tactil_mover
	return v.limit_length(1.0)

## +1 subir, -1 bajar, 0 nada (la entrada táctil suma por separado en la escena).
## Vector del stick derecho del mando para mirar (x = horizontal, y = vertical).
## La misma interfaz lógica se puede conectar a otro dispositivo sin cambiar la cámara.
static func mirar() -> Vector2:
	preparar()
	return Input.get_vector("mirar_izq", "mirar_der", "mirar_arriba", "mirar_abajo")

static func vertical() -> float:
	preparar()
	return Input.get_action_strength("subir") - Input.get_action_strength("bajar")

## ¿Este evento es la acción pedida (al pulsar, sin repetición)?
static func es(ev: InputEvent, accion: String) -> bool:
	preparar()
	return ev.is_action_pressed(accion, false, true)

## Tamaño mínimo cómodo de un objetivo táctil, en unidades de la vista (px del viewport base).
## dp_minimo (48 dp) → píxeles físicos según dpi → unidades de vista según la escala de la ventana.
static func toque_minimo(dpi: float, px_pantalla: Vector2, vista: Vector2) -> float:
	var cfg := Datos.seccion("calidad", "toque")
	var dp := float(cfg.get("dp_minimo", 48)); var base := float(cfg.get("dpi_base", 160))
	var px_fisicos := dp * maxf(dpi, 60.0) / base
	var escala := minf(px_pantalla.x / maxf(vista.x, 1.0), px_pantalla.y / maxf(vista.y, 1.0))
	return px_fisicos / maxf(escala, 0.01)
