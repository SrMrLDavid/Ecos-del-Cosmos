class_name Partida
extends RefCounted
## Estado de la partida. El UNIVERSO es siempre el mismo; cada partida nueva elige una semilla distinta
## que decide el mundo inicial, la cinemática (choques, lunas, ondas) y el entorno donde empieza la vida.

const UNIVERSO := 20261206
const RUTA := "user://partida.json"
static var semilla := 0
static var etapa := "origen"     # origen | origen_completo
static var pulsos := 0
static var _cache: Dictionary = {}
static var _cache_sem := -1

static func hay_guardada() -> bool:
	return FileAccess.file_exists(RUTA)

static func nueva() -> void:
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	semilla = rng.randi_range(1, 2000000000)
	etapa = "origen"; pulsos = 0
	guardar()

static func guardar() -> void:
	var f := FileAccess.open(RUTA, FileAccess.WRITE)
	if f == null: return
	f.store_string(JSON.stringify({"semilla": semilla, "etapa": etapa, "pulsos": pulsos}))

static func cargar() -> bool:
	if not hay_guardada(): return false
	var f := FileAccess.open(RUTA, FileAccess.READ)
	if f == null: return false
	var d: Variant = JSON.parse_string(f.get_as_text())
	if typeof(d) != TYPE_DICTIONARY or not d.has("semilla"): return false
	semilla = int(d["semilla"]); etapa = str(d.get("etapa", "origen")); pulsos = int(d.get("pulsos", 0))
	return true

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
