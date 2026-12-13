class_name Registro
extends RefCounted
## Rastro de las últimas acciones del juego, para diagnosticar cierres inesperados.
## Es un anillo en memoria (CAPACIDAD líneas) que se vuelca al disco cada pocos segundos y en momentos clave
## (cambio de escena, guardado, pausa, app a segundo plano). Si el juego se cierra de golpe, la próxima sesión
## conserva el rastro anterior en `registro_anterior.log` y lo avisa.
## Límite honesto: un cierre abrupto puede perder lo anotado desde el último volcado (hasta ~3 s).
## Convención: solo Partida, Ajustes, Datos y Registro tocan archivos (ver docs/ARQUITECTURA.md).

const CAPACIDAD := 200
const MAX_MENSAJE := 160
const MAX_CATEGORIA := 16
const MARCA_CIERRE := "cierre limpio"

static var ruta := "user://registro.log"
static var ruta_anterior := "user://registro_anterior.log"
static var sucio := false
static var sesion_anterior_anormal := false
static var _anillo: Array = []         # [ms, categoria, mensaje]
static var _total := 0                 # líneas anotadas desde el inicio (puede superar CAPACIDAD)

## Anota una línea. Nunca falla: recorta y limpia lo que reciba.
static func anotar(categoria: String, mensaje: String) -> void:
	var cat := categoria.strip_edges().to_lower().replace("\n", " ")
	if cat == "": cat = "general"
	if cat.length() > MAX_CATEGORIA: cat = cat.substr(0, MAX_CATEGORIA)
	var msg := mensaje.replace("\n", " ").replace("\r", " ")
	if msg.length() > MAX_MENSAJE: msg = msg.substr(0, MAX_MENSAJE - 1) + "…"
	var linea := [Time.get_ticks_msec(), cat, msg]
	if _anillo.size() < CAPACIDAD: _anillo.append(linea)
	else: _anillo[_total % CAPACIDAD] = linea
	_total += 1
	sucio = true

static func cantidad() -> int: return mini(_total, CAPACIDAD)
static func total_anotado() -> int: return _total

## Las últimas `n` líneas, de la más antigua a la más reciente. `n` fuera de rango se ajusta.
static func ultimos(n: int = CAPACIDAD) -> Array:
	var tam := cantidad()
	var k := clampi(n, 0, tam)
	var out: Array = []
	if k == 0: return out
	var primero := _total - k            # índice absoluto de la primera línea pedida
	for i in range(primero, _total):
		out.append(_anillo[i % CAPACIDAD])
	return out

static func texto(n: int = CAPACIDAD) -> String:
	var s := PackedStringArray()
	for l in ultimos(n): s.append("[%8.3f] %s: %s" % [float(l[0]) / 1000.0, l[1], l[2]])
	return "\n".join(s)

static func vaciar() -> void:
	_anillo = []; _total = 0; sucio = false

## Escribe el rastro en disco si hay algo nuevo. Devuelve false solo si no pudo escribir.
static func volcar() -> bool:
	if not sucio: return true
	var f := FileAccess.open(ruta, FileAccess.WRITE)
	if f == null: return false
	f.store_string(texto() + "\n"); f.close()
	sucio = false
	return true

## Guarda un informe de texto/JSON (p. ej. del laboratorio de rendimiento) en user://. Devuelve si se pudo.
static func guardar_informe(nombre: String, contenido: String) -> bool:
	var f := FileAccess.open("user://" + nombre.get_file(), FileAccess.WRITE)
	if f == null: anotar("error", "no se pudo guardar el informe " + nombre); return false
	f.store_string(contenido); f.close(); return true

## Llamar una vez al arrancar. Conserva el rastro de la sesión anterior y detecta si terminó sin «cierre limpio».
static func iniciar_sesion() -> bool:
	sesion_anterior_anormal = false
	if FileAccess.file_exists(ruta):
		var f := FileAccess.open(ruta, FileAccess.READ)
		if f != null:
			var previo := f.get_as_text(); f.close()
			var lineas := previo.strip_edges().split("\n")
			var ultima := lineas[lineas.size() - 1] if lineas.size() > 0 else ""
			sesion_anterior_anormal = previo.strip_edges() != "" and not ultima.ends_with(MARCA_CIERRE)
			var g := FileAccess.open(ruta_anterior, FileAccess.WRITE)
			if g != null: g.store_string(previo); g.close()
	vaciar()
	anotar("sesion", "inicio · %s" % Version.texto())
	if sesion_anterior_anormal:
		anotar("aviso", "la sesión anterior no terminó con cierre limpio (cierre del sistema, forzado o fallo): ver registro_anterior.log")
	volcar()
	return sesion_anterior_anormal

static func cerrar_limpio() -> void:
	anotar("sesion", MARCA_CIERRE)
	volcar()
