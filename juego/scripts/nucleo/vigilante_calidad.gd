class_name VigilanteCalidad
extends RefCounted
## Degradación automática por FPS, según la política de CALIDAD_VISUAL_Y_RENDIMIENTO.md §6.
## Puro (sin nodos): recibe duraciones de fotograma y decide. Orden al bajar: 1) resolución de render, luego 2) nivel de efectos.
## Al subir, el orden se invierte (primero se recupera el nivel de efectos, luego la resolución). Con histéresis para no oscilar.

var fps_objetivo := 30.0
var ventana_s := 3.0
var ventanas_para_bajar := 2
var ventanas_para_subir := 7
var margen_subir := 1.35
var paso_escala := 0.1
var escala_min := 0.6
var recorte_max := 2

var escala := 1.0       # escala de resolución 3D (1.0 = completa)
var recorte := 0        # niveles de calidad de efectos recortados
var ultimo_fps := 0.0

var _t := 0.0
var _n := 0
var _malas := 0
var _buenas := 0

func _init(cfg: Dictionary = {}) -> void:
	fps_objetivo = float(cfg.get("fps_objetivo", fps_objetivo)); ventana_s = float(cfg.get("ventana_s", ventana_s))
	ventanas_para_bajar = int(cfg.get("ventanas_para_bajar", ventanas_para_bajar)); ventanas_para_subir = int(cfg.get("ventanas_para_subir", ventanas_para_subir))
	margen_subir = float(cfg.get("margen_subir", margen_subir)); paso_escala = float(cfg.get("paso_escala", paso_escala))

## Alimenta un fotograma. Devuelve "" si no cambió nada, o "baja_escala", "baja_nivel", "sube_nivel", "sube_escala".
## Los fotogramas de más de 1 s (carga de escena, pausa del sistema) no cuentan.
func registrar(dt: float, nivel_base: int) -> String:
	if dt <= 0.0 or dt > 1.0 or is_nan(dt): return ""
	_t += dt; _n += 1
	if _t < ventana_s: return ""
	ultimo_fps = _n / _t
	_t = 0.0; _n = 0
	if ultimo_fps < fps_objetivo * 0.93:
		_malas += 1; _buenas = 0
	elif ultimo_fps > fps_objetivo * margen_subir:
		_buenas += 1; _malas = 0
	else:
		_malas = 0; _buenas = 0
	if _malas >= ventanas_para_bajar:
		_malas = 0
		if escala > escala_min + 0.001:
			escala = maxf(escala_min, snappedf(escala - paso_escala, 0.01)); return "baja_escala"
		if recorte < mini(recorte_max, nivel_base):
			recorte += 1; return "baja_nivel"
	elif _buenas >= ventanas_para_subir:
		_buenas = 0
		if recorte > 0:
			recorte -= 1; return "sube_nivel"
		if escala < 1.0 - 0.001:
			escala = minf(1.0, snappedf(escala + paso_escala, 0.01)); return "sube_escala"
	return ""

func reiniciar() -> void:
	escala = 1.0; recorte = 0; _t = 0.0; _n = 0; _malas = 0; _buenas = 0; ultimo_fps = 0.0
