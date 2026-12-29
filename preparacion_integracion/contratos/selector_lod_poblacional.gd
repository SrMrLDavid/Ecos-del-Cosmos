class_name EcosSelectorLODPoblacional
extends RefCounted
## Selecciona una representación por distancia, relevancia y amenaza.
## No duerme ni actualiza entidades: solo devuelve el nivel recomendado y el estado del presupuesto.

static func seleccionar(perfil: Dictionary, distancia: float, importante: bool = false, amenaza_activa: bool = false, detallados_activos: int = 0) -> Dictionary:
	var errores := EcosPerfilLODPoblacional.validar(perfil)
	if not errores.is_empty():
		return {"valido": false, "errores": Array(errores)}
	if is_nan(distancia) or is_inf(distancia) or distancia < 0.0:
		return {"valido": false, "errores": ["La distancia debe ser finita y no negativa."]}
	if detallados_activos < 0:
		return {"valido": false, "errores": ["detallados_activos no puede ser negativo."]}
	var presupuesto_disponible := detallados_activos < int(perfil.max_individuos_detallados)
	if importante or amenaza_activa:
		return {
			"valido": true,
			"nivel": "individual_detallado",
			"intervalo_actualizacion_s": 0.0,
			"requiere_reserva_prioritaria": not presupuesto_disponible,
			"presupuesto_excedido": not presupuesto_disponible,
			"motivo": "Entidad importante o amenaza activa; si el presupuesto está lleno, el gestor debe reservar una plaza prioritaria."
		}
	if distancia <= float(perfil.distancia_detalle):
		if presupuesto_disponible:
			return {"valido": true, "nivel": "individual_detallado", "intervalo_actualizacion_s": 0.0, "requiere_reserva_prioritaria": false, "presupuesto_excedido": false, "motivo": "Dentro del radio de detalle y hay plaza disponible."}
		return {"valido": true, "nivel": "grupo_local", "intervalo_actualizacion_s": float(perfil.intervalo_grupo_s), "requiere_reserva_prioritaria": false, "presupuesto_excedido": false, "motivo": "El presupuesto de agentes detallados está lleno; agrupar hasta liberar una plaza."}
	if distancia <= float(perfil.distancia_grupo):
		return {"valido": true, "nivel": "grupo_local", "intervalo_actualizacion_s": float(perfil.intervalo_grupo_s), "requiere_reserva_prioritaria": false, "presupuesto_excedido": false, "motivo": "Agrupar agentes cercanos y actualizar a menor frecuencia."}
	if distancia <= float(perfil.distancia_agregada):
		return {"valido": true, "nivel": "poblacion_agregada", "intervalo_actualizacion_s": float(perfil.intervalo_agregado_s), "requiere_reserva_prioritaria": false, "presupuesto_excedido": false, "motivo": "Conservar cantidades y tendencias sin simular cada individuo."}
	return {"valido": true, "nivel": "dormante", "intervalo_actualizacion_s": float(perfil.intervalo_dormante_s), "requiere_reserva_prioritaria": false, "presupuesto_excedido": false, "motivo": "Población lejana: mantener resumen y actualizar ocasionalmente."}
