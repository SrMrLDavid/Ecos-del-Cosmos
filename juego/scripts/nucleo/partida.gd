class_name Partida
extends RefCounted
## Estado de la partida. El UNIVERSO es siempre el mismo; cada partida nueva elige una semilla distinta
## que decide el mundo inicial, la cinemática (choques, lunas, ondas) y el entorno donde empieza la vida.

const UNIVERSO := 20261206
const VERSION := 2
static var semilla := 0
static var etapa := "protocelula"      # id de Etapas.LISTA
static var completadas: Array = []     # ids de etapas ya superadas
static var pulsos := 0
static var mejoras: Array = []         # partes del genoma evolucionadas
static var adn := 0
static var macro := Vector3.ZERO       # posición macroscópica (mm) dentro del hábitat; (0,0,0) = inicio
static var segundos_jugados := 0.0
## Se activa al desbloquear la consola: evita que las pruebas contaminen ranuras normales.
static var modo_pruebas := false
static var _cache: Dictionary = {}
static var _cache_sem := -1
## La escena en juego la registra para que `guardar_ahora()` (pausa, segundo plano) recoja el estado vivo antes de escribir.
static var recolector: Callable = Callable()

# Traspaso efímero desde la cinemática de apertura a la primera escena jugable.
# Nunca se serializa en los archivos de partida.
static var _traspaso_inicio: Dictionary = {}

## Guarda la composición final de cámara/célula para reconstruirla al entrar en la etapa jugable.
static func registrar_traspaso_inicio(camara: Camera3D, celula: Node3D) -> bool:
	if camara == null or celula == null or semilla <= 0:
		return false
	var objetivo := celula.global_position + Vector3(0.0, 0.45, 0.0)
	var offset := camara.global_position - objetivo
	if offset.length_squared() < 0.01:
		return false
	_traspaso_inicio = {
		"version": 1,
		"semilla": semilla,
		"camara_base": camara.global_transform.basis.orthonormalized(),
		"camara_offset": offset,
		"camara_distancia": offset.length(),
		"camara_fov": camara.fov,
		"escala_celula": maxf(celula.scale.x, 0.01)
	}
	return true

## Entrega el traspaso una sola vez y solo a la misma semilla que lo generó.
static func consumir_traspaso_inicio() -> Dictionary:
	var datos := _traspaso_inicio
	_traspaso_inicio = {}
	if datos.is_empty() or int(datos.get("version", 0)) != 1:
		return {}
	if int(datos.get("semilla", -1)) != semilla:
		return {}
	return datos

static func limpiar_traspaso_inicio() -> void:
	_traspaso_inicio = {}

## ¿Hay alguna ranura con una partida que se pueda continuar?
static func hay_guardada() -> bool:
	Partidas.preparar(); return Partidas.mas_reciente() != -1

## ¿Empezar una partida nueva reemplazaría algo? Sí si no queda ninguna ranura libre (aunque estén dañadas o sean de
## una versión futura: ocupada no es lo mismo que usable).
static func nueva_pisa() -> bool:
	Partidas.preparar(); return Partidas.primera_libre() == -1

## ¿Se puede empezar una partida nueva? No si las 3 ranuras son de un formato más nuevo (no se pisan nunca).
static func nueva_posible() -> bool:
	Partidas.preparar(); return Partidas.ranura_para_nueva() != -1

## Partida nueva en la primera ranura libre; si no hay, en una dañada o en la activa (con copia .danada de lo ilegible).
## Devuelve false, sin tocar nada, si no hay dónde ponerla.
## Con `ranura > 0` la partida va a esa ranura (la eligió el jugador); nunca a una de formato futuro.
static func nueva(ranura: int = 0) -> bool:
	Partidas.preparar()
	var n := ranura if ranura > 0 else Partidas.ranura_para_nueva()
	if ranura > 0 and (not Partidas.valida(ranura) or Partidas.leer(ranura)["estado"] == "futura"):
		Registro.anotar("aviso", "nueva partida rechazada: la ranura %d no es válida o es de un formato más nuevo" % ranura); return false
	if n == -1:
		Registro.anotar("aviso", "nueva partida bloqueada: las 3 ranuras son de un formato más nuevo y no se pisan"); return false
	Partidas.elegir(n)
	limpiar_traspaso_inicio()
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	semilla = rng.randi_range(1, 2000000000)
	etapa = Etapas.inicial(); completadas = []; pulsos = 0; mejoras = []; adn = 0; macro = Vector3.ZERO; segundos_jugados = 0.0
	return guardar()

static func a_diccionario() -> Dictionary:
	return {"version": VERSION, "semilla": semilla, "etapa": etapa, "completadas": completadas, "pulsos": pulsos,
		"mejoras": mejoras, "adn": adn, "macro": [macro.x, macro.y, macro.z], "segundos": segundos_jugados}

## Guarda en la ranura activa (escritura verificada con copia de la anterior; ver `Partidas`).
static func guardar() -> bool:
	if modo_pruebas:
		Registro.anotar("aviso", "guardado omitido: el modo de pruebas protege las ranuras normales durante esta sesión")
		return false
	Partidas.preparar()
	if not Partidas.escribir(Partidas.activa, a_diccionario()): return false
	Eventos.emitir(Eventos.PARTIDA_GUARDADA, {"etapa": etapa, "pulsos": pulsos, "ranura": Partidas.activa})
	Registro.volcar()
	return true

## Guarda recogiendo antes el estado vivo de la escena en juego. Sin escena registrada no hace nada (devuelve false).
static func guardar_ahora() -> bool:
	if not recolector.is_valid(): return false
	recolector.call()
	return guardar()

## Convierte datos de cualquier versión anterior al formato actual, un paso por versión.
static func migrar(d: Dictionary) -> Dictionary:
	var v := int(d.get("version", 1))
	while v < VERSION:
		match v:
			1: d = _v1_a_v2(d)
			_: break   # versión sin camino de migración: se deja tal cual
		var nv := int(d.get("version", v))
		if nv <= v: break
		v = nv
	return d

static func _v1_a_v2(d: Dictionary) -> Dictionary:
	var e := str(d.get("etapa", "origen"))
	d["etapa"] = "protocelula"
	d["completadas"] = ["protocelula"] if e == "origen_completo" else []
	d["pulsos"] = int(d.get("pulsos", 0))
	d["version"] = 2
	return d

## Carga la ranura `n` (0 = la activa). Si no se puede, prueba las demás de la más reciente a la más antigua.
static func cargar(n: int = 0) -> bool:
	Partidas.preparar()
	var orden: Array = [n if n > 0 else Partidas.activa]
	var otras: Array = Partidas.listar()
	otras.sort_custom(func(a, b): return a["guardado"] > b["guardado"])
	for e in otras:
		if e["ranura"] != orden[0]: orden.append(e["ranura"])
	for r in orden:
		var l := Partidas.leer(r)
		if l["estado"] != "ok" and l["estado"] != "copia": continue
		var d: Dictionary = migrar(l["datos"])
		if int(d.get("version", VERSION)) > VERSION or not d.has("semilla"):
			Registro.anotar("aviso", "cargar: la ranura %d es de una versión más nueva o está incompleta" % r); continue
		semilla = int(d["semilla"])
		limpiar_traspaso_inicio()
		etapa = str(d.get("etapa", "protocelula")); completadas = d.get("completadas", [])
		pulsos = int(d.get("pulsos", 0)); mejoras = d.get("mejoras", []); adn = int(d.get("adn", 0))
		var m: Array = d.get("macro", [0, 0, 0]); macro = Vector3(m[0], m[1], m[2]) if m.size() == 3 else Vector3.ZERO
		segundos_jugados = float(d.get("segundos", 0.0))
		if Etapas.indice(etapa) < 0:
			Registro.anotar("aviso", "cargar: etapa desconocida '%s'; se usa la inicial" % etapa); etapa = Etapas.inicial()
		if r != Partidas.activa: Partidas.elegir(r)
		Eventos.emitir(Eventos.PARTIDA_CARGADA, {"etapa": etapa, "semilla": semilla, "ranura": r, "origen": l["estado"]})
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
