class_name EcosEventoPresentacion
extends RefCounted
## Sobre semántico entre simulación y presentación.
## No reproduce el bus Eventos: describe un hecho puntual que un adaptador podría traducir a Eventos,
## Sintesis/Sonido, animación, partículas o cámara.

const CANALES_VALIDOS := ["animacion", "audio", "vfx", "camara", "interfaz"]
const PRIORIDADES_VALIDAS := ["ambiente", "normal", "importante", "critica"]

var id: String
var origen: String
var sujeto: String
var posicion: Vector3
var canales: PackedStringArray
var prioridad: String
var semilla: int
var datos: Dictionary

func _init(
	p_id: String = "",
	p_origen: String = "",
	p_sujeto: String = "",
	p_posicion: Vector3 = Vector3.ZERO,
	p_canales: PackedStringArray = PackedStringArray(),
	p_prioridad: String = "normal",
	p_semilla: int = 0,
	p_datos: Dictionary = {}
) -> void:
	id = p_id
	origen = p_origen
	sujeto = p_sujeto
	posicion = p_posicion
	canales = p_canales.duplicate()
	prioridad = p_prioridad
	semilla = p_semilla
	datos = p_datos.duplicate(true)

func validar() -> PackedStringArray:
	var errores := PackedStringArray()
	if id.strip_edges().is_empty():
		errores.append("El evento necesita un id semántico.")
	if origen.strip_edges().is_empty():
		errores.append("El evento necesita identificar su sistema de origen.")
	if prioridad not in PRIORIDADES_VALIDAS:
		errores.append("Prioridad no válida: '%s'." % prioridad)
	for canal in canales:
		if canal not in CANALES_VALIDOS:
			errores.append("Canal no válido: '%s'." % canal)
	return errores

func como_diccionario() -> Dictionary:
	return {
		"id": id,
		"origen": origen,
		"sujeto": sujeto,
		"posicion": [posicion.x, posicion.y, posicion.z],
		"canales": Array(canales),
		"prioridad": prioridad,
		"semilla": semilla,
		"datos": datos.duplicate(true)
	}
