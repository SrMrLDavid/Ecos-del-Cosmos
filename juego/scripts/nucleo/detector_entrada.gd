extends Node
## Detecta el último dispositivo de entrada REAL usado.
## Es una capa de presentación: Entrada y la simulación siguen usando acciones lógicas.
## Ignora entradas emuladas para evitar que un toque se confunda con un ratón.

signal modo_cambiado(modo: int, dispositivo_id: int, nombre_dispositivo: String)

const MODO_TECLADO_RATON := 0
const MODO_MANDO := 1
const MODO_TACTIL := 2

const UMBRAL_EJE_MANDO := 0.55
const UMBRAL_RATON := 2.5
const UMBRAL_GESTO := 4.0

const BOTONES_XBOX := {
	0: "A", 1: "B", 2: "X", 3: "Y",
	4: "LB", 5: "RB", 6: "Vista", 7: "Menú",
	8: "L3", 9: "R3"
}
const BOTONES_PLAYSTATION := {
	0: "✕", 1: "○", 2: "□", 3: "△",
	4: "L1", 5: "R1", 6: "Crear", 7: "Opciones",
	8: "L3", 9: "R3"
}
const BOTONES_NINTENDO := {
	0: "B", 1: "A", 2: "Y", 3: "X",
	4: "L", 5: "R", 6: "−", 7: "+",
	8: "L3", 9: "R3"
}
const BOTONES_GENERICO := {
	0: "Botón inferior", 1: "Botón derecho",
	2: "Botón izquierdo", 3: "Botón superior",
	4: "Gatillo izq.", 5: "Gatillo der.",
	6: "Atrás", 7: "Menú", 8: "Stick izq.", 9: "Stick der."
}

var modo_actual: int = MODO_TECLADO_RATON
var pantalla_tactil_disponible := false
var dispositivo_mando_actual := -1
var nombre_mando_actual := ""
var familia_mando_actual := "generico"

func _ready() -> void:
	# Debe poder detectar cambios incluso si el jugador abre la pausa.
	process_mode = Node.PROCESS_MODE_ALWAYS
	pantalla_tactil_disponible = DisplayServer.is_touchscreen_available()
	modo_actual = _modo_inicial()
	if not Input.joy_connection_changed.is_connected(_al_cambiar_mando):
		Input.joy_connection_changed.connect(_al_cambiar_mando)

func _exit_tree() -> void:
	if Input.joy_connection_changed.is_connected(_al_cambiar_mando):
		Input.joy_connection_changed.disconnect(_al_cambiar_mando)

func _input(evento: InputEvent) -> void:
	registrar_evento(evento)

func _modo_inicial() -> int:
	# En móvil empezamos en táctil. En PC híbrido esperamos un toque real.
	if OS.has_feature("mobile") and pantalla_tactil_disponible:
		return MODO_TACTIL
	return MODO_TECLADO_RATON

## Clasificador puro para pruebas. Devuelve -1 si el evento no debe cambiar el modo.
static func clasificar_evento(evento: InputEvent) -> int:
	if evento is InputEventKey:
		var tecla := evento as InputEventKey
		return MODO_TECLADO_RATON if tecla.pressed and not tecla.echo else -1

	if evento is InputEventScreenTouch:
		var toque := evento as InputEventScreenTouch
		if toque.device == InputEvent.DEVICE_ID_EMULATION:
			return -1
		return MODO_TACTIL if toque.pressed else -1

	if evento is InputEventScreenDrag:
		var arrastre := evento as InputEventScreenDrag
		if arrastre.device == InputEvent.DEVICE_ID_EMULATION:
			return -1
		return MODO_TACTIL if arrastre.relative.length() >= UMBRAL_GESTO else -1

	if evento is InputEventMouseButton:
		var raton := evento as InputEventMouseButton
		if raton.device == InputEvent.DEVICE_ID_EMULATION or not raton.pressed:
			return -1
		return MODO_TECLADO_RATON

	if evento is InputEventMouseMotion:
		var movimiento := evento as InputEventMouseMotion
		if movimiento.device == InputEvent.DEVICE_ID_EMULATION:
			return -1
		return MODO_TECLADO_RATON if movimiento.relative.length() >= UMBRAL_RATON else -1

	if evento is InputEventJoypadButton:
		var boton := evento as InputEventJoypadButton
		return MODO_MANDO if boton.pressed else -1

	if evento is InputEventJoypadMotion:
		var eje := evento as InputEventJoypadMotion
		return MODO_MANDO if absf(eje.axis_value) >= UMBRAL_EJE_MANDO else -1

	return -1

func registrar_evento(evento: InputEvent) -> void:
	var nuevo_modo := clasificar_evento(evento)
	if nuevo_modo < 0:
		return

	var nuevo_dispositivo := -1
	var nuevo_nombre := ""
	var nueva_familia := "generico"

	if nuevo_modo == MODO_MANDO:
		nuevo_dispositivo = evento.device
		nuevo_nombre = Input.get_joy_name(nuevo_dispositivo)
		nueva_familia = detectar_familia_mando(nuevo_nombre)
	elif nuevo_modo == MODO_TACTIL:
		# Necesario también en PC híbridos que no anuncian capacidad táctil al arrancar.
		pantalla_tactil_disponible = true

	if nuevo_modo == modo_actual and nuevo_dispositivo == dispositivo_mando_actual and nuevo_nombre == nombre_mando_actual:
		return

	modo_actual = nuevo_modo
	dispositivo_mando_actual = nuevo_dispositivo
	nombre_mando_actual = nuevo_nombre
	familia_mando_actual = nueva_familia
	modo_cambiado.emit(modo_actual, dispositivo_mando_actual, nombre_mando_actual)

func _al_cambiar_mando(dispositivo: int, conectado: bool) -> void:
	if conectado:
		# Conectar un mando no cambia el HUD: esperamos una acción deliberada.
		return
	if dispositivo == dispositivo_mando_actual:
		modo_actual = _modo_inicial()
		dispositivo_mando_actual = -1
		nombre_mando_actual = ""
		familia_mando_actual = "generico"
		modo_cambiado.emit(modo_actual, dispositivo_mando_actual, nombre_mando_actual)

static func detectar_familia_mando(nombre: String) -> String:
	var n := nombre.to_lower()
	if "xbox" in n or "xinput" in n:
		return "xbox"
	if "playstation" in n or "dualshock" in n or "dualsense" in n or "ps4" in n or "ps5" in n:
		return "playstation"
	if "nintendo" in n or "switch" in n:
		return "nintendo"
	return "generico"

func modo_texto() -> String:
	match modo_actual:
		MODO_MANDO: return "Mando"
		MODO_TACTIL: return "Pantalla táctil"
		_: return "Teclado y ratón"

func usa_controles_tactiles() -> bool:
	return modo_actual == MODO_TACTIL and pantalla_tactil_disponible

func hay_mando_conectado() -> bool:
	return not Input.get_connected_joypads().is_empty()

## Devuelve el prompt consultando el InputMap real.
func etiqueta_accion(accion: String) -> String:
	if accion in ["mirar", "camara"]:
		match modo_actual:
			MODO_TACTIL: return "Desliza"
			MODO_MANDO: return "Stick derecho"
			_: return "Ratón"
	if modo_actual == MODO_TACTIL:
		return "Joystick" if accion.begins_with("mover_") else "Toca"
	if not InputMap.has_action(StringName(accion)):
		return accion

	var eventos := InputMap.action_get_events(StringName(accion))
	if modo_actual == MODO_MANDO:
		for evento in eventos:
			if evento is InputEventJoypadButton:
				return _etiqueta_boton(evento.button_index)
			if evento is InputEventJoypadMotion:
				return _etiqueta_eje(evento.axis, evento.axis_value)
		return "Mando"

	for evento in eventos:
		if evento is InputEventKey:
			var tecla := evento as InputEventKey
			var codigo := tecla.physical_keycode if tecla.physical_keycode != KEY_NONE else tecla.keycode
			if codigo != KEY_NONE:
				return OS.get_keycode_string(codigo)
		if evento is InputEventMouseButton:
			return _etiqueta_boton_raton((evento as InputEventMouseButton).button_index)
	return accion

func _etiqueta_boton(indice: int) -> String:
	var mapa: Dictionary = BOTONES_GENERICO
	match familia_mando_actual:
		"xbox": mapa = BOTONES_XBOX
		"playstation": mapa = BOTONES_PLAYSTATION
		"nintendo": mapa = BOTONES_NINTENDO
	return str(mapa.get(indice, "Botón %d" % (indice + 1)))

func _etiqueta_eje(eje: int, signo: float) -> String:
	match eje:
		JOY_AXIS_LEFT_X: return "Stick izq. " + ("→" if signo > 0.0 else "←")
		JOY_AXIS_LEFT_Y: return "Stick izq. " + ("↓" if signo > 0.0 else "↑")
		JOY_AXIS_RIGHT_X: return "Stick der. " + ("→" if signo > 0.0 else "←")
		JOY_AXIS_RIGHT_Y: return "Stick der. " + ("↓" if signo > 0.0 else "↑")
		_: return "Eje %d" % eje

func _etiqueta_boton_raton(indice: int) -> String:
	match indice:
		MOUSE_BUTTON_LEFT: return "Clic izq."
		MOUSE_BUTTON_RIGHT: return "Clic der."
		MOUSE_BUTTON_MIDDLE: return "Clic central"
		MOUSE_BUTTON_WHEEL_UP: return "Rueda arriba"
		MOUSE_BUTTON_WHEEL_DOWN: return "Rueda abajo"
		_: return "Ratón"
