class_name EcosAdaptadorEventosPresentacion
extends RefCounted
## Puente de presentación: traduce un evento semántico a canales del juego existente.
## No reemplaza Eventos, Sonido, Sintesis ni los futuros controladores de animación/VFX.
## Se conserva fuera de juego/ hasta completar pruebas de integración.

static func publicar(evento: EcosEventoPresentacion) -> int:
	if evento == null:
		return -1
	var errores := evento.validar()
	if not errores.is_empty():
		for error in errores:
			push_warning("Evento de presentación rechazado: " + error)
		return -1

	var datos := evento.como_diccionario()
	var recibidos := 0
	# Un canal por consumidor: los sistemas visuales pueden suscribirse sin acoplarse
	# directamente a SimCelula, Genoma o Criatura.
	for canal in evento.canales:
		# El audio se despacha abajo por Sonido; no se publica también un canal que
		# pudiera reproducirlo otra vez y causar duplicación.
		if canal == "audio":
			continue
		recibidos += Eventos.emitir("presentacion_" + canal, datos, false)

	# El sonido sigue pasando por la única puerta de audio ya existente.
	# No se sintetiza ni reproduce nada si la receta no existe.
	if "audio" in evento.canales:
		var presentacion: Dictionary = evento.datos.get("presentacion", {})
		var sonido_id := str(presentacion.get("audio", "")).strip_edges()
		if not sonido_id.is_empty() and Sonido.recetas("efectos").has(sonido_id):
			Sonido.efecto(sonido_id)
		elif not sonido_id.is_empty():
			push_warning("Evento '%s': no existe la receta de sonido '%s'." % [evento.id, sonido_id])

	# Evento global para telemetría, depuración y consumidores que necesitan el paquete completo.
	recibidos += Eventos.emitir("presentacion_emitida", datos, false)
	return recibidos
