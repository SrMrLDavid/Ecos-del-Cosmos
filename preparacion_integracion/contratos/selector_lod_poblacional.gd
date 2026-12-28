class_name EcosSelectorLODPoblacional
extends RefCounted
## Selecciona una representación de simulación por distancia, relevancia y amenaza.
## No duerme ni actualiza entidades: solo devuelve el nivel recomendado.

static func seleccionar(perfil: Dictionary, distancia: float, importante: bool = false, amenaza_activa: bool = false) -> Dictionary:
	var errores := EcosPerfilLODPoblacional.validar(perfil)
	if not errores.is_empty():
		return {"valido": false, "errores": Array(errores)}
	if is_nan(distancia) or is_inf(distancia) or distancia < 0.0:
		return {"valido": false, "errores": ["La distancia debe ser finita y no negativa."]}
	if importante or amenaza_activa:
		return {"valido": true, "nivel": "individual_detallado", "intervalo_actualizacion_s": 0.0, "motivo": "Entidad importante o amenaza activa: conservar detalle."}
	if distancia <= float(perfil.distancia_detalle):
		return {"valido": true, "nivel": "individual_detallado", "intervalo_actualizacion_s": 0.0, "motivo": "Dentro del radio de detalle."}
	if distancia <= float(perfil.distancia_grupo):
		return {"valido": true, "nivel": "grupo_local", "intervalo_actualizacion_s": float(perfil.intervalo_grupo_s), "motivo": "Agrupar agentes cercanos y actualizar a menor frecuencia."}
	if distancia <= float(perfil.distancia_agregada):
		return {"valido": true, "nivel": "poblacion_agregada", "intervalo_actualizacion_s": float(perfil.intervalo_agregado_s), "motivo": "Conservar cantidades y tendencias sin simular cada individuo."}
	return {"valido": true, "nivel": "dormante", "intervalo_actualizacion_s": float(perfil.intervalo_dormante_s), "motivo": "Población lejana: mantener resumen y actualizar ocasionalmente."}
