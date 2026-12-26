class_name Eventos
extends RefCounted
## Bus de eventos sencillo: quien produce algo lo anuncia, quien lo necesita se suscribe. Así las partes del
## juego no se llaman entre sí. Cada evento emitido queda anotado en Registro (salvo `registrar = false`,
## para eventos que ocurren muchas veces por segundo).
## Reglas: suscribirse con un MÉTODO con nombre (una lambda nueva no se puede cancelar); el receptor recibe un
## Dictionary; una suscripción cuyo objeto fue liberado se elimina sola; un receptor puede cancelarse mientras
## recibe el evento.

# Nombres de eventos que ya existen en el juego. Añadir uno = añadir una constante aquí.
const ETAPA_INICIADA := "etapa_iniciada"       # {etapa, semilla, entorno}
const PARTIDA_GUARDADA := "partida_guardada"   # {etapa, pulsos}
const PARTIDA_CARGADA := "partida_cargada"     # {etapa, semilla, origen}
const AJUSTE_CAMBIADO := "ajuste_cambiado"     # {clave, valor}
const PAUSA_CAMBIADA := "pausa_cambiada"       # {pausada}
const ESCENA_CAMBIA := "escena_cambia"         # {a}
const RANURA_RECUPERADA := "ranura_recuperada" # {ranura}
const CALIDAD_CAMBIADA := "calidad_cambiada"   # {accion, escala, recorte}
const PANTALLA_CAMBIADA := "pantalla_cambiada" # {de, a, profundidad}
const MICROCINEMATICA_INICIADA := "microcinematica_iniciada" # {id, duracion}
const MICROCINEMATICA_TERMINADA := "microcinematica_terminada" # {id, omitida}

const MAX_SUSCRIPTORES := 32
static var _susc: Dictionary = {}              # nombre -> Array[Callable]
static var emitidos := 0

static func suscribir(evento: String, f: Callable) -> bool:
	if evento == "" or not f.is_valid():
		Registro.anotar("aviso", "suscripción rechazada para '%s'" % evento); return false
	var l: Array = _susc.get(evento, [])
	if f in l: return true
	if l.size() >= MAX_SUSCRIPTORES:
		Registro.anotar("aviso", "demasiados suscriptores en '%s' (máximo %d)" % [evento, MAX_SUSCRIPTORES]); return false
	l.append(f); _susc[evento] = l
	return true

static func desuscribir(evento: String, f: Callable) -> void:
	if not _susc.has(evento): return
	var l: Array = _susc[evento]
	l.erase(f)
	if l.is_empty(): _susc.erase(evento)

## Devuelve a cuántos receptores llegó.
static func emitir(evento: String, datos: Dictionary = {}, registrar: bool = true) -> int:
	emitidos += 1
	if registrar: Registro.anotar("evento", evento + _resumen(datos))
	var l: Array = _susc.get(evento, [])
	if l.is_empty(): return 0
	var n := 0
	for f in l.duplicate():
		if not f.is_valid(): desuscribir(evento, f); continue
		f.call(datos); n += 1
	return n

static func suscriptores(evento: String = "") -> int:
	if evento != "": return (_susc.get(evento, []) as Array).size()
	var t := 0
	for k in _susc: t += (_susc[k] as Array).size()
	return t

static func limpiar() -> void:
	_susc = {}; emitidos = 0

static func _resumen(datos: Dictionary) -> String:
	if datos.is_empty(): return ""
	var s := str(datos)
	return " " + (s if s.length() <= 80 else s.substr(0, 79) + "…")
