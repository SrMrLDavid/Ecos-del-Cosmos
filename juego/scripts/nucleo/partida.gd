class_name Partida
extends RefCounted
## Estado de la partida. El UNIVERSO es siempre el mismo; cada partida nueva elige una semilla distinta
## que decide el mundo inicial, la cinemática (choques, lunas, ondas) y el entorno donde empieza la vida.

const UNIVERSO := 20261206
const VERSION := 2
const RUTA := "user://partida.json"
const RUTA_COPIA := "user://partida.bak"
static var semilla := 0
static var etapa := "protocelula"      # id de Etapas.LISTA
static var completadas: Array = []     # ids de etapas ya superadas
static var pulsos := 0
static var mejoras: Array = []         # partes del genoma evolucionadas
static var adn := 0
static var macro := Vector3.ZERO       # posición macroscópica (mm) dentro del hábitat; (0,0,0) = inicio
static var segundos_jugados := 0.0
static var _cache: Dictionary = {}
static var _cache_sem := -1

static func hay_guardada() -> bool:
	return FileAccess.file_exists(RUTA) or FileAccess.file_exists(RUTA_COPIA)

static func nueva() -> void:
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	semilla = rng.randi_range(1, 2000000000)
	etapa = Etapas.inicial(); completadas = []; pulsos = 0; mejoras = []; adn = 0; macro = Vector3.ZERO; segundos_jugados = 0.0
	guardar()

static func a_diccionario() -> Dictionary:
	return {"version": VERSION, "semilla": semilla, "etapa": etapa, "completadas": completadas, "pulsos": pulsos,
		"mejoras": mejoras, "adn": adn, "macro": [macro.x, macro.y, macro.z], "segundos": segundos_jugados}

## Guarda de forma segura: escribe un archivo temporal, conserva una copia de la partida anterior y luego lo renombra.
## Si el teléfono se cierra a mitad de escritura, la partida anterior sigue intacta.
static func guardar() -> bool:
	var tmp := "user://partida.tmp"
	var f := FileAccess.open(tmp, FileAccess.WRITE)
	if f == null:
		Registro.anotar("error", "guardar: no se pudo crear el archivo temporal"); return false
	f.store_string(JSON.stringify(a_diccionario())); f.close()
	var da := DirAccess.open("user://")
	if da == null:
		Registro.anotar("error", "guardar: no se pudo abrir user://"); return false
	if FileAccess.file_exists(RUTA):
		if FileAccess.file_exists(RUTA_COPIA): da.remove("partida.bak")
		da.rename("partida.json", "partida.bak")
	var err := da.rename("partida.tmp", "partida.json")
	if err != OK:
		Registro.anotar("error", "guardar: renombrar falló (código %d)" % err); return false
	Eventos.emitir(Eventos.PARTIDA_GUARDADA, {"etapa": etapa, "pulsos": pulsos})
	Registro.volcar()
	return true

## Convierte datos de cualquier versión anterior al formato actual.
static func migrar(d: Dictionary) -> Dictionary:
	var v := int(d.get("version", 1))
	if v < 2:
		var e := str(d.get("etapa", "origen"))
		d["etapa"] = "protocelula"
		d["completadas"] = ["protocelula"] if e == "origen_completo" else []
		d["pulsos"] = int(d.get("pulsos", 0))
		d["version"] = 2
	return d

static func cargar() -> bool:
	for ruta in [RUTA, RUTA_COPIA]:
		if not FileAccess.file_exists(ruta): continue
		var f := FileAccess.open(ruta, FileAccess.READ)
		if f == null: continue
		var d: Variant = JSON.parse_string(f.get_as_text())
		if typeof(d) != TYPE_DICTIONARY or not d.has("semilla"):
			Registro.anotar("aviso", "cargar: %s está dañado o incompleto; se prueba la copia" % ruta.get_file()); continue
		d = migrar(d)
		semilla = int(d["semilla"]); etapa = str(d.get("etapa", "protocelula")); completadas = d.get("completadas", [])
		pulsos = int(d.get("pulsos", 0)); mejoras = d.get("mejoras", []); adn = int(d.get("adn", 0))
		var m: Array = d.get("macro", [0, 0, 0]); macro = Vector3(m[0], m[1], m[2]) if m.size() == 3 else Vector3.ZERO
		segundos_jugados = float(d.get("segundos", 0.0))
		if Etapas.indice(etapa) < 0:
			Registro.anotar("aviso", "cargar: etapa desconocida '%s'; se usa la inicial" % etapa); etapa = Etapas.inicial()
		Eventos.emitir(Eventos.PARTIDA_CARGADA, {"etapa": etapa, "semilla": semilla, "origen": ruta.get_file()})
		return true
	Registro.anotar("aviso", "cargar: no hay partida legible")
	return false

## Garantiza una semilla. Argumento `--semilla=N` (solo pruebas/capturas) la fija; si no, usa la guardada o crea una nueva.
static func asegurar() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--semilla="):
			semilla = int(a.trim_prefix("--semilla=")); return
	if semilla != 0: return
	if not cargar(): nueva()

## Mundo de esta partida: todo derivado de forma determinista de la semilla.
static func mundo(sem: int = -1) -> Dictionary:
	if sem < 0 and _cache_sem == semilla and not _cache.is_empty(): return _cache
	var s := semilla if sem < 0 else sem
	var u := Universo.new(UNIVERSO)
	var m := u.buscar_mundo_inicial(0, 4000, s % 100000)
	var p: Dictionary = m["datos_sistema"]["planetas"][m["planeta"]]
	var f := u.formacion_mundo(m["galaxia"], m["sistema"], m["planeta"])
	p["lunas"] = f["lunas"]
	return {"universo": u, "mundo": m, "planeta": p, "formacion": f, "entorno": u.entorno_origen(p, f["lunas"])}

## Calcula el mundo de la partida por adelantado (la pantalla de carga lo hace en un hilo).
static func precalentar() -> void:
	asegurar()
	var m := mundo()
	_cache = m; _cache_sem = semilla
