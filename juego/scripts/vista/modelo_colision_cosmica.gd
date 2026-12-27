class_name ModeloColisionCosmica
extends RefCounted
## Reparto determinista y acotado de masa para la coreografía de impactos.
## Es un modelo de juego, no una simulación hidrodinámica ni una predicción astrofísica.

const FRACCION_MINIMA_REMANTE := 0.52
const TOLERANCIA_MASA := 0.00001

static func calcular_reparto(
	masa_objetivo: float,
	masas_impactores: Array,
	angulo_grados: float,
	velocidad_relativa: float,
	semilla: int
) -> Dictionary:
	var objetivo := maxf(masa_objetivo, 0.0)
	var masa_impactores := 0.0
	for valor in masas_impactores:
		masa_impactores += maxf(float(valor), 0.0)
	var masa_total := objetivo + masa_impactores
	if masa_total <= 0.0:
		return {
			"masa_total_relativa": 0.0,
			"masa_remanente": 0.0,
			"masa_ligada": 0.0,
			"masa_escape": 0.0,
			"masa_gas_escapa": 0.0,
			"fraccion_reacretada": 0.0,
			"fraccion_remanente": 0.0,
			"fraccion_ligada": 0.0,
			"fraccion_escapa": 0.0,
			"fraccion_gas_escapa": 0.0,
			"energia_relativa": 0.0,
			"cantidad_fragmentos": 0,
			"cantidad_satelites": 0,
			"destino_impactor": "sin_masa",
			"modelo": "reparto_determinista_v1"
		}

	var angulo := clampf(angulo_grados, 0.0, 90.0)
	var velocidad := clampf(velocidad_relativa, 0.25, 2.5)
	var relacion := masa_impactores / maxf(objetivo, 0.001)
	var relacion_reducida := relacion / (1.0 + relacion)
	var energia := clampf(
		velocidad * velocidad * relacion_reducida * sin(deg_to_rad(angulo)) * 1.35,
		0.0,
		1.0
	)

	var rng := RandomNumberGenerator.new()
	rng.seed = int(semilla) + 413
	var variacion := rng.randf_range(-0.004, 0.004)

	var fraccion_ligada := clampf(
		0.055 + angulo / 90.0 * 0.105 + minf(relacion, 1.5) * 0.018 + energia * 0.035 + variacion,
		0.04,
		0.24
	)
	var fraccion_escapa := clampf(
		0.015 + energia * 0.065 + angulo / 90.0 * 0.025,
		0.015,
		0.12
	)
	var fraccion_gas := clampf(0.008 + energia * 0.055, 0.008, 0.09)

	var suma_no_remanente := fraccion_ligada + fraccion_escapa + fraccion_gas
	var limite_no_remanente := 1.0 - FRACCION_MINIMA_REMANTE
	if suma_no_remanente > limite_no_remanente:
		var factor := limite_no_remanente / suma_no_remanente
		fraccion_ligada *= factor
		fraccion_escapa *= factor
		fraccion_gas *= factor

	var fraccion_remanente := 1.0 - fraccion_ligada - fraccion_escapa - fraccion_gas
	var masa_remanente := masa_total * fraccion_remanente
	var masa_ligada := masa_total * fraccion_ligada
	var masa_escape := masa_total * fraccion_escapa
	var masa_gas := masa_total * fraccion_gas
	var masa_reconstruida := masa_remanente + masa_ligada + masa_escape + masa_gas

	var cantidad_fragmentos := clampi(
		12 + int(round(relacion_reducida * 8.0 + energia * 12.0)),
		12,
		32
	)
	var cantidad_satelites := 0
	if fraccion_ligada >= 0.11 and masa_ligada >= 0.08:
		cantidad_satelites = 1
	if fraccion_ligada >= 0.18 and masa_ligada >= 0.2:
		cantidad_satelites = 2

	var destino_impactor := "incorporado_al_remanente"
	if angulo >= 58.0 and velocidad >= 1.2:
		destino_impactor = "remanente_parcial_y_material_escapado"

	return {
		"masa_total_relativa": masa_total,
		"masa_remanente": masa_remanente,
		"masa_ligada": masa_ligada,
		"masa_escape": masa_escape,
		"masa_gas_escapa": masa_gas,
		"fraccion_reacretada": fraccion_remanente,
		"fraccion_remanente": fraccion_remanente,
		"fraccion_ligada": fraccion_ligada,
		"fraccion_escapa": fraccion_escapa,
		"fraccion_gas_escapa": fraccion_gas,
		"energia_relativa": energia,
		"cantidad_fragmentos": cantidad_fragmentos,
		"cantidad_satelites": cantidad_satelites,
		"destino_impactor": destino_impactor,
		"error_balance_masa": absf(masa_total - masa_reconstruida),
		"modelo": "reparto_determinista_v1"
	}
