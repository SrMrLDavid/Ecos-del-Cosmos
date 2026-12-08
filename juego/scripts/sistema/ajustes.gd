class_name Ajustes
extends RefCounted
## Ajustes del jugador (calidad y volumen) guardados en user://ajustes.json.
## La calidad "auto" elige según el dispositivo para que el juego corra en equipos viejos, móviles y nuevos.

const RUTA := "user://ajustes.json"
static var calidad := "auto"       # auto | baja | media | alta
static var musica := 0.8
static var efectos := 0.9
static var cargado := false

static func cargar() -> void:
	cargado = true
	if not FileAccess.file_exists(RUTA): return
	var f := FileAccess.open(RUTA, FileAccess.READ)
	if f == null: return
	var d: Variant = JSON.parse_string(f.get_as_text())
	if typeof(d) != TYPE_DICTIONARY: return
	if str(d.get("calidad", "auto")) in ["auto", "baja", "media", "alta"]: calidad = str(d["calidad"])
	musica = clampf(float(d.get("musica", 0.8)), 0.0, 1.0)
	efectos = clampf(float(d.get("efectos", 0.9)), 0.0, 1.0)

static func guardar() -> void:
	var f := FileAccess.open(RUTA, FileAccess.WRITE)
	if f == null: return
	f.store_string(JSON.stringify({"calidad": calidad, "musica": musica, "efectos": efectos}))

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

static func preparar_buses() -> void:
	if not cargado: cargar()
	for nombre in ["Musica", "Efectos"]:
		if AudioServer.get_bus_index(nombre) == -1:
			AudioServer.add_bus(); AudioServer.set_bus_name(AudioServer.bus_count - 1, nombre)
	aplicar_volumen()

static func aplicar_volumen() -> void:
	var im := AudioServer.get_bus_index("Musica"); var ie := AudioServer.get_bus_index("Efectos")
	if im >= 0: AudioServer.set_bus_volume_db(im, linear_to_db(maxf(musica, 0.0001)))
	if ie >= 0: AudioServer.set_bus_volume_db(ie, linear_to_db(maxf(efectos, 0.0001)))

## Multiplicador de cantidad de partículas según el nivel.
static func factor_particulas() -> float: return [0.35, 0.7, 1.0][nivel()]
static func paso_modelado(intermedio: bool) -> float:
	var n := nivel()
	return [0.28, 0.22, 0.2][n] if intermedio else [0.22, 0.17, 0.14][n]
