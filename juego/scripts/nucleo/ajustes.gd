class_name Ajustes
extends RefCounted
## Ajustes del jugador (calidad y volumen) guardados en user://ajustes.json.
## La calidad "auto" elige según el dispositivo para que el juego corra en equipos viejos, móviles y nuevos.

const RUTA := "user://ajustes.json"
static var calidad := "auto"       # auto | baja | media | alta
static var idioma := "auto"        # auto | es | en | zh_CN
static var maestro := 1.0
static var musica := 0.8
static var ambiente := 0.8
static var efectos := 0.9
static var mostrar_fps := false
static var cargado := false

static func cargar() -> void:
	cargado = true
	if not FileAccess.file_exists(RUTA): return
	var f := FileAccess.open(RUTA, FileAccess.READ)
	if f == null: return
	var d: Variant = JSON.parse_string(f.get_as_text())
	if typeof(d) != TYPE_DICTIONARY: return
	if str(d.get("calidad", "auto")) in ["auto", "baja", "media", "alta"]: calidad = str(d["calidad"])
	if str(d.get("idioma", "auto")) in ["auto", "es", "en", "zh_CN"]: idioma = str(d.get("idioma", "auto"))
	maestro = clampf(float(d.get("maestro", 1.0)), 0.0, 1.0)
	musica = clampf(float(d.get("musica", 0.8)), 0.0, 1.0)
	ambiente = clampf(float(d.get("ambiente", 0.8)), 0.0, 1.0)
	efectos = clampf(float(d.get("efectos", 0.9)), 0.0, 1.0)
	mostrar_fps = bool(d.get("mostrar_fps", false))

static func guardar() -> void:
	var f := FileAccess.open(RUTA, FileAccess.WRITE)
	if f == null:
		Registro.anotar("error", "ajustes: no se pudo guardar"); return
	f.store_string(JSON.stringify({"calidad": calidad, "idioma": idioma, "maestro": maestro, "musica": musica, "ambiente": ambiente, "efectos": efectos, "mostrar_fps": mostrar_fps}))
	Calidad.reiniciar()
	Eventos.emitir(Eventos.AJUSTE_CAMBIADO, {"calidad": calidad, "musica": musica, "efectos": efectos})

## Nivel efectivo: 0 baja, 1 media, 2 alta.
static func nivel() -> int:
	if not cargado: cargar()
	match calidad:
		"baja": return 0
		"media": return 1
		"alta": return 2
	return nivel_auto(RenderingServer.get_video_adapter_name(), OS.has_feature("mobile"), OS.get_processor_count())

static func nivel_auto(adaptador: String, movil: bool, nucleos: int) -> int:
	var a := adaptador.to_lower()
	for malo in ["llvmpipe", "swiftshader", "software", "basic render", "gma", "hd 3", "hd 4", "hd 5", "hd graphics 2", "hd graphics 3"]:
		if malo in a: return 0
	if movil: return 0 if nucleos <= 4 else 1
	return 1 if nucleos <= 4 else 2

## Los buses y volúmenes los gestiona `Sonido`; estas dos quedan como puerta de compatibilidad.
static func preparar_buses() -> void: Sonido.preparar_buses()

static func aplicar_volumen() -> void: Sonido.aplicar_volumen()

## Multiplicador de cantidad de partículas según el nivel.
static func factor_particulas() -> float: return float(Calidad.perfil_actual().get("particulas", 1.0))
static func paso_modelado(intermedio: bool) -> float:
	var p := Calidad.perfil_actual()
	return float(p.get("paso_modelado_int" if intermedio else "paso_modelado", 0.2))

# ---- Etapas protegidas: si el juego se cierra a mitad de una etapa gráfica, la próxima vez esa etapa se omite sola.
const RUTA_ETAPAS := "user://etapas.json"
static var etapas_off: Array = []
static var etapa_pendiente := ""
static var etapas_leidas := false

static func _leer_etapas() -> void:
	if etapas_leidas: return
	etapas_leidas = true
	if not FileAccess.file_exists(RUTA_ETAPAS): return
	var f := FileAccess.open(RUTA_ETAPAS, FileAccess.READ)
	if f == null: return
	var d: Variant = JSON.parse_string(f.get_as_text())
	if typeof(d) != TYPE_DICTIONARY: return
	etapas_off = d.get("off", []); etapa_pendiente = str(d.get("pendiente", ""))
	if etapa_pendiente != "":
		if not etapa_pendiente in etapas_off: etapas_off.append(etapa_pendiente)
		registro("Cierre inesperado durante la etapa '%s': se omitirá." % etapa_pendiente)
		etapa_pendiente = ""; _guardar_etapas()

static func _guardar_etapas() -> void:
	var f := FileAccess.open(RUTA_ETAPAS, FileAccess.WRITE)
	if f: f.store_string(JSON.stringify({"off": etapas_off, "pendiente": etapa_pendiente})); f.flush()

static func etapa_activa(n: String) -> bool:
	_leer_etapas(); return not n in etapas_off

static func etapa_inicio(n: String) -> void:
	_leer_etapas(); etapa_pendiente = n; _guardar_etapas(); registro("etapa inicio: " + n)

static func etapa_fin(n: String) -> void:
	etapa_pendiente = ""; _guardar_etapas(); registro("etapa ok: " + n)

static func reiniciar_etapas() -> void:
	etapas_off = []; etapa_pendiente = ""; _guardar_etapas()

## Se conserva por compatibilidad: ahora escribe en Registro (anillo en memoria + registro.log), no en registro.txt.
static func registro(msg: String) -> void:
	Registro.anotar("juego", msg)
