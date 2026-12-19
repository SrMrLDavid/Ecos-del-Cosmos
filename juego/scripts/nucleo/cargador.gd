extends Node
## Autoload "Cargador": cambia de escena con fundidos suaves y pantalla de carga con consejos.
## Nada desaparece de golpe: fundido a negro → carga (progreso real) → fundido de entrada.

const ESCENA_CARGA := "res://escenas/carga.tscn"
var destino := "res://escenas/menu.tscn"
var tipo_carga := "arranque"      # arranque | partida
## Contexto temporal de una transición de escena; no forma parte del guardado.
var contexto_entrada: Dictionary = {}
var cambiando := false
var capa: CanvasLayer
var velo: ColorRect

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	capa = CanvasLayer.new(); capa.layer = 100; add_child(capa)
	velo = ColorRect.new(); velo.color = Color(0.01, 0.02, 0.04, 1.0); velo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	velo.set_anchors_preset(Control.PRESET_FULL_RECT); capa.add_child(velo)
	Sonido.preparar()
	Registro.iniciar_sesion()
	Partidas.preparar()
	Entrada.preparar()
	Calidad.aplicar(get_viewport())
	get_tree().root.go_back_requested.connect(_al_atras_sistema)

var _t_volcado := 0.0

## Botón «atrás» del sistema (Android). Lo atiende la escena activa vía Entrada.al_atras; durante un cambio de escena se ignora.
func _al_atras_sistema() -> void:
	if cambiando: return
	Entrada.atras()

## El rastro se vuelca cada pocos segundos; en pausa y al cerrar, de inmediato.
func _process(d: float) -> void:
	Calidad.paso(d, get_viewport())
	_t_volcado += d
	if _t_volcado >= 3.0:
		_t_volcado = 0.0; Registro.volcar()

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Partida.guardar_ahora()
		Registro.cerrar_limpio()
	elif what == NOTIFICATION_APPLICATION_PAUSED:
		Registro.anotar("sesion", "aplicación en segundo plano"); Partida.guardar_ahora(); Registro.volcar(); Sonido.segundo_plano(true)
	elif what == NOTIFICATION_APPLICATION_RESUMED:
		Registro.anotar("sesion", "aplicación en primer plano"); Sonido.segundo_plano(false)

func fundir_a(alfa: float, seg: float) -> void:
	var tw := create_tween(); tw.tween_property(velo, "color:a", alfa, seg).set_trans(Tween.TRANS_SINE)
	await tw.finished

## Cambia de escena. Con `con_carga` pasa por la pantalla de carga (progreso real y consejos).
## El contexto es efímero: solo existe para que la escena destino continúe una puesta en escena anterior.
## Reemplaza cualquier contexto anterior. Un diccionario vacío limpia un relevo que ya no se usará.
func preparar_contexto_entrada(contexto: Dictionary) -> void:
	contexto_entrada = contexto.duplicate(true)

func ir_a(
	ruta: String,
	con_carga: bool = true,
	tipo: String = "partida",
	contexto: Dictionary = {}
) -> void:
	if cambiando: return
	preparar_contexto_entrada(contexto)
	cambiando = true
	Eventos.emitir(Eventos.ESCENA_CAMBIA, {"a": ruta, "con_carga": con_carga})
	Registro.volcar()
	await fundir_a(1.0, 0.35)
	if con_carga:
		destino = ruta; tipo_carga = tipo
		get_tree().change_scene_to_file(ESCENA_CARGA)
	else:
		get_tree().change_scene_to_file(ruta)
	await get_tree().process_frame
	await get_tree().process_frame
	await fundir_a(0.0, 0.5)
	cambiando = false

## Devuelve el contexto de entrada una sola vez y lo elimina de memoria.
func consumir_contexto_entrada() -> Dictionary:
	var resultado := contexto_entrada.duplicate(true)
	contexto_entrada.clear()
	return resultado

## La escena de carga lo llama al terminar.
func entrar(escena: PackedScene) -> void:
	if cambiando: return
	cambiando = true
	await fundir_a(1.0, 0.45)
	get_tree().change_scene_to_packed(escena)
	await get_tree().process_frame
	await get_tree().process_frame
	await fundir_a(0.0, 0.7)
	cambiando = false
