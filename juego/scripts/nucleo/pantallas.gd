class_name Pantallas
extends RefCounted
## Pila de pantallas de un menú (lógica pura: no toca nodos, ni disco, ni entrada).
## Una escena de menú crea una instancia con su pantalla raíz; `abrir` apila, `atras` desapila.
## La raíz nunca se desapila: `atras()` en la raíz devuelve {"raiz": true} y la escena decide (salir, doble pulsación…).
## También reúne los textos que describen una ranura de partida y los errores de importar, para poder probarlos sin interfaz.

const MAX_PROFUNDIDAD := 8
const VENTANA_DOBLE_ATRAS_MS := 2000

var raiz := ""
var pila: Array = []
var _ultimo_atras_ms := -100000

func _init(id_raiz: String = "principal") -> void:
	raiz = id_raiz
	pila = [id_raiz]

func actual() -> String: return pila[pila.size() - 1]
func profundidad() -> int: return pila.size()
func en_raiz() -> bool: return pila.size() == 1

## Apila una pantalla. Devuelve false (sin cambios) si ya es la actual, si el id está vacío o si la pila está llena.
func abrir(id: String) -> bool:
	if id == "" or id == actual() or pila.size() >= MAX_PROFUNDIDAD: return false
	pila.append(id)
	return true

## Retrocede una pantalla. {"raiz": true} si ya estaba en la raíz; si no {"raiz": false, "cerrada": id, "ahora": id}.
func atras() -> Dictionary:
	if pila.size() <= 1: return {"raiz": true, "cerrada": "", "ahora": raiz}
	var cerrada: String = pila.pop_back()
	return {"raiz": false, "cerrada": cerrada, "ahora": actual()}

## Vuelve a una pantalla que ya está en la pila (descartando las de encima). false si no está.
func volver_a(id: String) -> bool:
	var i := pila.rfind(id)
	if i < 0: return false
	pila.resize(i + 1)
	return true

func reiniciar() -> void: pila = [raiz]

## Patrón móvil «pulsa atrás otra vez para salir»: true si ésta es la segunda pulsación dentro de la ventana.
## `ahora_ms` lo da quien llama (así no depende del reloj y se puede probar).
func doble_atras(ahora_ms: int) -> bool:
	var segunda := ahora_ms - _ultimo_atras_ms <= VENTANA_DOBLE_ATRAS_MS
	_ultimo_atras_ms = -100000 if segunda else ahora_ms
	return segunda

# ------------------------------------------------------------------ textos de las ranuras
const NOMBRES_ESTADO := {
	"vacia": "Vacía", "ok": "Guardada", "copia": "Recuperada de la copia de seguridad",
	"danada": "Dañada (no se puede leer)", "futura": "De una versión más nueva del juego",
}

static func duracion(segundos: float) -> String:
	var s := int(maxf(segundos, 0.0))
	if s < 60: return "%d s" % s
	if s < 3600: return "%d min" % (s / 60)
	return "%d h %02d min" % [s / 3600, (s % 3600) / 60]

## Una línea que identifica una ranura. `e` es un elemento de Partidas.listar().
static func resumen_ranura(e: Dictionary) -> String:
	var est: String = e.get("estado", "vacia")
	var cab := "Ranura %d · %s" % [int(e.get("ranura", 0)), NOMBRES_ESTADO.get(est, est)]
	if est != "ok" and est != "copia": return cab
	var nombre_etapa := str(Etapas.datos(str(e.get("etapa", ""))).get("nombre", "etapa desconocida"))
	var fecha := ""
	if int(e.get("guardado", 0)) > 0:
		fecha = " · guardada " + Time.get_datetime_string_from_unix_time(int(e["guardado"]), true).replace("T", " ").substr(0, 16)
	return "%s\n%s · jugado %s · semilla %d%s" % [cab, nombre_etapa, duracion(float(e.get("segundos", 0.0))), int(e.get("semilla", 0)), fecha]

## Qué acciones ofrece una ranura según su estado: {jugar, nueva, exportar, borrar, importar}.
## Una ranura de versión futura no admite ninguna acción (nunca se pisa ni se borra desde el juego); una dañada no se puede
## jugar ni exportar, pero sí reemplazar (queda copia .danada), borrar o importar encima.
static func acciones_ranura(estado: String) -> Dictionary:
	match estado:
		"ok", "copia": return {"jugar": true, "nueva": true, "exportar": true, "borrar": true, "importar": true}
		"danada": return {"jugar": false, "nueva": true, "exportar": false, "borrar": true, "importar": true}
		"futura": return {"jugar": false, "nueva": false, "exportar": false, "borrar": false, "importar": false}
		_: return {"jugar": false, "nueva": true, "exportar": false, "borrar": false, "importar": true}

## ¿Aceptar la acción pisa algo que hay en la ranura? (pide confirmación)
static func pisa(estado: String) -> bool: return estado != "vacia"

static func mensaje_importar(error: String) -> String:
	match error:
		"formato": return "Eso no parece un código de partida de Ecos del Cosmos (debe empezar por ECOS1:)."
		"ilegible": return "El código está incompleto o dañado. Cópialo de nuevo completo."
		"suma": return "El código no pasó la comprobación de integridad: se alteró o se copió mal."
		"sin_suma": return "El código no trae comprobación de integridad; no se importa."
		"futuro": return "Esa partida es de una versión más nueva del juego. Actualiza el juego para abrirla."
		"ocupada": return "La ranura ya tiene una partida."
		"ranura": return "Ranura no válida."
		"disco": return "No se pudo escribir en el dispositivo (¿sin espacio?). No se cambió nada."
		_: return "No se pudo importar (%s)." % error
