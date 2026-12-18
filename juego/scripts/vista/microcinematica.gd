class_name Microcinematica
extends CanvasLayer
## Microcinemáticas reutilizables para acontecimientos raros.
## No se usan como feedback cotidiano ni se disparan por cada recurso recogido.
## La escena anfitriona congela su simulación mientras este nodo mantiene la cámara y el overlay.

signal finalizada(id: String, omitida: bool)

const DURACION_PREDETERMINADA := 5.4
const DURACION_ENTRADA := 1.05
const DURACION_PAUSA := 3.2
const DURACION_SALIDA := 1.15

const EVENTOS_PERMITIDOS := [
	"primera_division",
	"primera_simbiosis",
	"primera_especie_rara",
	"comportamiento_inusual",
	"hito_evolutivo"
]

static var _vistos_sesion: Dictionary = {}

var activa := false
var _id_actual := ""
var _tiempo := 0.0
var _duracion := DURACION_PREDETERMINADA
var _camara: Camera3D
var _transform_original := Transform3D.IDENTITY
var _fov_original := 70.0
var _foco := Vector3.ZERO
var _posicion_cercana := Vector3.ZERO
var _duracion_entrada := DURACION_ENTRADA
var _duracion_pausa := DURACION_PAUSA
var _duracion_salida := DURACION_SALIDA
var _panel: PanelContainer
var _titulo: Label
var _descripcion: Label
var _omitir: Button

func _ready() -> void:
	layer = 65
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

## Comienza un acontecimiento una sola vez por sesión.
## Devuelve false si no es un momento permitido, ya ocurrió, la app está pausada o falta cámara.
func iniciar(
	id: String,
	titulo: String,
	descripcion: String,
	camara: Camera3D,
	foco: Vector3,
	duracion: float = DURACION_PREDETERMINADA
) -> bool:
	if activa or get_tree().paused:
		return false
	if not id in EVENTOS_PERMITIDOS or _vistos_sesion.has(id):
		return false
	if not is_instance_valid(camara) or duracion < 2.0:
		return false

	_camara = camara
	_transform_original = camara.global_transform
	_fov_original = camara.fov
	_foco = foco
	var vector := _transform_original.origin - foco
	var distancia := vector.length()
	if distancia < 0.5:
		return false
	_posicion_cercana = foco + vector.normalized() * maxf(1.8, distancia * 0.58)
	_id_actual = id
	_tiempo = 0.0
	_duracion = clampf(duracion, 2.0, 8.0)
	var factor_tiempo := _duracion / (DURACION_ENTRADA + DURACION_PAUSA + DURACION_SALIDA)
	_duracion_entrada = DURACION_ENTRADA * factor_tiempo
	_duracion_pausa = DURACION_PAUSA * factor_tiempo
	_duracion_salida = DURACION_SALIDA * factor_tiempo
	_vistos_sesion[id] = true
	_crear_panel(titulo, descripcion)
	visible = true
	activa = true
	_actualizar_camara(0.0)
	Eventos.emitir(Eventos.MICROCINEMATICA_INICIADA, {"id": id, "duracion": _duracion})
	return true

func _crear_panel(titulo: String, descripcion: String) -> void:
	if is_instance_valid(_panel):
		_panel.queue_free()

	var contenido := VBoxContainer.new()
	contenido.add_theme_constant_override("separation", 7)
	contenido.add_child(TemaHud.insignia("MOMENTO DE DESCUBRIMIENTO", "vida"))

	_titulo = TemaHud.etiqueta(titulo, 23, TemaArtesanal.TINTA)
	_titulo.add_theme_font_override("font", TemaHud.fuente())
	contenido.add_child(_titulo)

	_descripcion = TemaHud.etiqueta(descripcion, 16, TemaArtesanal.TINTA)
	_descripcion.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_descripcion.custom_minimum_size = Vector2(520, 0)
	contenido.add_child(_descripcion)

	_omitir = TemaHud.boton("Omitir", 16)
	_omitir.custom_minimum_size = Vector2(150, 52)
	_omitir.pressed.connect(omitir)
	contenido.add_child(_omitir)

	_panel = TemaHud.tarjeta_de_contenido(contenido, "papel", 16, 0.98)
	_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_panel.offset_left = -320.0
	_panel.offset_right = 320.0
	_panel.offset_top = -190.0
	_panel.offset_bottom = -28.0
	add_child(_panel)
	TemaHud.ajustar_toque(_panel, get_viewport())
	TemaHud.encajar_siempre(_panel, get_viewport(), 12.0)

func _process(delta: float) -> void:
	if not activa:
		return
	_tiempo += delta
	_actualizar_camara(_tiempo)

	if _tiempo >= _duracion:
		_finalizar(false)

func _actualizar_camara(tiempo: float) -> void:
	if not is_instance_valid(_camara):
		_finalizar(true)
		return

	var progreso := 0.0
	if tiempo < _duracion_entrada:
		progreso = _suave(tiempo / _duracion_entrada)
	elif tiempo <= _duracion_entrada + _duracion_pausa:
		progreso = 1.0
	else:
		var salida := (tiempo - _duracion_entrada - _duracion_pausa) / _duracion_salida
		progreso = 1.0 - _suave(salida)

	_camara.global_position = _transform_original.origin.lerp(_posicion_cercana, progreso)
	if progreso > 0.001:
		_camara.look_at(_foco, Vector3.UP)
	_camara.fov = lerpf(_fov_original, maxf(44.0, _fov_original - 14.0), progreso)

func _suave(u: float) -> float:
	var x := clampf(u, 0.0, 1.0)
	return x * x * (3.0 - 2.0 * x)

## Omitir restaura la transformación y el FOV originales en el mismo instante.
func omitir() -> void:
	if activa:
		_finalizar(true)

func _finalizar(omitida: bool) -> void:
	if not activa:
		return
	if is_instance_valid(_camara):
		_camara.global_transform = _transform_original
		_camara.fov = _fov_original
	activa = false
	visible = false
	Eventos.emitir(Eventos.MICROCINEMATICA_TERMINADA, {"id": _id_actual, "omitida": omitida})
	finalizada.emit(_id_actual, omitida)
	_id_actual = ""
	_camara = null

static func vista_en_sesion(id: String) -> bool:
	return _vistos_sesion.has(id)

static func limpiar_vistas_sesion() -> void:
	_vistos_sesion.clear()
