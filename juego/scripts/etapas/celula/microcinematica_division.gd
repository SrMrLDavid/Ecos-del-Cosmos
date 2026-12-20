class_name MicrocinematicaDivision
extends RefCounted
## Integra el microevento de primera división con controles y UI de la etapa celular.
## No conoce la escena completa ni el cargador, por lo que puede probarse independientemente.

var gestor: Microcinematica
var _manejador_atras_anterior := Callable()
var _aviso_visible_anterior := true
var _boton_pausa: CanvasItem
var _boton_pausa_visible_anterior := true
var _controles_visibles_anteriores: Array[bool] = []
var _aviso: CanvasItem
var _controles: Array[CanvasItem] = []
var _joy: CanvasItem
var _joy_visible_anterior := false
var _conectada := false

func _init(micro: Microcinematica) -> void:
	gestor = micro
	if is_instance_valid(gestor):
		gestor.finalizada.connect(_al_finalizar)

## Lanza la única microcinemática conectada en esta etapa: la primera división exitosa.
func iniciar_primera_division(
	simulacion: SimCelula,
	captura: bool,
	hijas: Array,
	camara: Camera3D,
	actualizar_hijas: Callable,
	boton_pausa: CanvasItem,
	aviso: CanvasItem,
	controles: Array[CanvasItem],
	joy: CanvasItem,
	joy_activo: bool
) -> bool:
	if captura or simulacion == null or simulacion.divisiones != 1:
		return false
	if not is_instance_valid(gestor) or gestor.activa:
		return false
	if hijas.size() != 2 or not is_instance_valid(camara):
		return false
	if not actualizar_hijas.is_valid():
		return false

	# La escena debe colocar las hijas antes de congelar su _process.
	actualizar_hijas.call()
	var hija_a := hijas[0] as Node3D
	var hija_b := hijas[1] as Node3D
	if not is_instance_valid(hija_a) or not is_instance_valid(hija_b):
		return false
	var foco: Vector3 = (hija_a.global_position + hija_b.global_position) * 0.5

	if not gestor.iniciar(
		"primera_division",
		"Una vida se divide",
		"De una protocélula surgen dos células hijas. El linaje empieza a multiplicarse.",
		camara,
		foco,
		5.4
	):
		return false

	_boton_pausa = boton_pausa
	_aviso = aviso
	_controles = controles
	_controles_visibles_anteriores.clear()
	for control in _controles:
		_controles_visibles_anteriores.append(is_instance_valid(control) and control.visible)
	_joy = joy
	_joy_visible_anterior = joy_activo
	if is_instance_valid(_joy):
		_joy_visible_anterior = _joy.visible
	if is_instance_valid(_boton_pausa):
		_boton_pausa_visible_anterior = _boton_pausa.visible
	_manejador_atras_anterior = Entrada.al_atras

	if is_instance_valid(_aviso):
		_aviso_visible_anterior = _aviso.visible
		_aviso.visible = false
	if is_instance_valid(_boton_pausa):
		_boton_pausa.visible = false
	for control in _controles:
		if is_instance_valid(control):
			control.visible = false
	if is_instance_valid(_joy):
		_joy.visible = false

	Entrada.al_atras = _omitir_atras
	_conectada = true
	return true

## Intercepta acciones antes de que la UI de pausa pueda capturar Escape.
func debe_omitir_entrada(ev: InputEvent) -> bool:
	return gestor != null and gestor.activa and (
		Entrada.es(ev, "accion")
		or Entrada.es(ev, "atras")
		or Entrada.es(ev, "pausa")
	)

func procesar_entrada(ev: InputEvent) -> bool:
	if not debe_omitir_entrada(ev):
		return false
	gestor.omitir()
	return true

func omitir_atras() -> bool:
	if is_instance_valid(gestor) and gestor.activa:
		gestor.omitir()
	return true

func _omitir_atras() -> bool:
	return omitir_atras()

func _al_finalizar(_id: String, _omitida: bool) -> void:
	if not _conectada:
		return
	if Entrada.al_atras == Callable(self, "_omitir_atras"):
		Entrada.al_atras = _manejador_atras_anterior
	_manejador_atras_anterior = Callable()
	_conectada = false

	if is_instance_valid(_boton_pausa):
		_boton_pausa.visible = _boton_pausa_visible_anterior
	if is_instance_valid(_aviso):
		_aviso.visible = _aviso_visible_anterior
	for i in range(_controles.size()):
		var control: CanvasItem = _controles[i]
		if is_instance_valid(control):
			control.visible = _controles_visibles_anteriores[i]
	_controles_visibles_anteriores.clear()
	if is_instance_valid(_joy):
		_joy.visible = _joy_visible_anterior

	_boton_pausa = null
	_aviso = null
	_controles.clear()
	_joy = null

## Limpieza defensiva si la etapa se abandona mientras el momento sigue activo.
func liberar() -> void:
	if _conectada:
		_al_finalizar("", true)
