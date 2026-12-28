extends SceneTree
## Pruebas de supervivencia ambiental desacoplada: gases, presión, fisiología,
## termorregulación, energía, refugio, descanso y persistencia.

const Sim = preload("res://scripts/simulacion/sim_supervivencia.gd")
var fallos := 0

func ok(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	# Parámetros sintéticos de test: son un fixture de balance, no una prescripción
	# fisiológica ni umbrales médicos universales.
	var fisiologia := {
		"presion_min_kpa": 75.0,
		"presion_max_kpa": 125.0,
		"oxigeno_parcial_min_kpa": 16.0,
		"oxigeno_parcial_max_kpa": 30.0,
		"gases_toxicos_max_kpa": {"dioxido_azufre": 0.2, "monoxido_carbono": 0.05},
		"temperatura_min_k": 260.0,
		"temperatura_max_k": 315.0,
		"escala_estres_termico_k": 30.0,
		"gracia_atmosfera_s": 0.0
	}
	var aire := [
		{"id": "oxigeno", "proporcion_relativa": 21.0},
		{"id": "nitrogeno", "proporcion_relativa": 79.0}
	]
	var compatible := Sim.analizar_atmosfera(aire, 100.0, fisiologia)
	ok(compatible.get("estado") == "compatible" and compatible.get("compatible", false),
		"la compatibilidad usa presión total y tolerancias del organismo")
	ok(is_equal_approx(float(compatible.get("oxigeno_parcial_kpa", 0.0)), 21.0),
		"la presión parcial de oxígeno se calcula a partir de porcentaje y presión")

	var hipoxia := Sim.analizar_atmosfera([
		{"id": "oxigeno", "proporcion_relativa": 5.0},
		{"id": "nitrogeno", "proporcion_relativa": 95.0}
	], 100.0, fisiologia)
	ok(hipoxia.get("estado") == "hipoxia", "una fracción de oxígeno insuficiente se identifica como hipoxia")

	var toxica := Sim.analizar_atmosfera([
		{"id": "oxigeno", "proporcion_relativa": 20.0},
		{"id": "nitrogeno", "proporcion_relativa": 78.0},
		{"id": "dioxido_azufre", "proporcion_relativa": 2.0}
	], 100.0, fisiologia)
	ok(toxica.get("estado") == "toxico" and toxica.get("gases_toxicos", []).has("dioxido_azufre"),
		"los gases tóxicos se evalúan por presión parcial y tolerancia de especie")

	var presion_baja := Sim.analizar_atmosfera(aire, 40.0, fisiologia)
	ok(presion_baja.get("estado") == "presion_incompatible", "una presión total fuera del rango no se clasifica como respirable")
	var desconocida := Sim.analizar_atmosfera(aire, 0.0, fisiologia)
	ok(desconocida.get("estado") == "presion_no_disponible" and not desconocida.get("compatible", true),
		"si falta la presión, no se inventa habitabilidad a partir del porcentaje de gases")
	var incompleta := Sim.analizar_atmosfera([
		{"id": "oxigeno", "proporcion_relativa": 21.0},
		{"id": "nitrogeno", "proporcion_relativa": 70.0}
	], 100.0, fisiologia)
	ok(incompleta.get("estado") == "composicion_incompleta", "una mezcla gaseosa que no suma 100% queda marcada incompleta")

	var termico_frio := Sim.analizar_estres_termico(230.0, fisiologia)
	var termico_calor := Sim.analizar_estres_termico(330.0, fisiologia)
	var termico_ok := Sim.analizar_estres_termico(288.0, fisiologia)
	ok(termico_frio.get("estado") == "frio" and float(termico_frio.get("nivel", 0.0)) > 0.0,
		"el frío calcula estrés gradual")
	ok(termico_calor.get("estado") == "calor" and float(termico_calor.get("nivel", 0.0)) > 0.0,
		"el calor calcula estrés gradual")
	ok(termico_ok.get("estado") == "confort" and float(termico_ok.get("nivel", -1.0)) == 0.0,
		"el rango tolerado no produce daño térmico")

	var sim := Sim.new()
	sim.configurar_planeta({
		"gases": aire,
		"temperatura_k": 288.0,
		"duracion_dia_s": 240.0
	}, fisiologia, 100.0, 731)
	sim.oxigeno = 50.0
	sim.energia = 80.0
	var despues_movimiento := sim.paso(5.0, true, true)
	ok(sim.oxigeno > 50.0, "la atmósfera compatible repone la reserva de oxígeno")
	ok(sim.energia < 80.0, "caminar/correr consume energía según el esfuerzo")
	ok(float(despues_movimiento.get("hora", 0.0)) > Sim.HORA_INICIAL,
		"el ciclo día/noche avanza con el tiempo simulado")

	var sin_presion := Sim.new()
	sin_presion.configurar_planeta({"gases": aire, "temperatura_k": 288.0}, fisiologia, 0.0, 9)
	sin_presion.oxigeno = 30.0
	sin_presion.paso(10.0)
	ok(sin_presion.oxigeno < 30.0, "una atmósfera sin presión confirmada no repone oxígeno")

	var refugio_sellado := {
		"activo": true,
		"nivel": 2,
		"sella_oxigeno": true,
		"proteccion_termica": 0.8,
		"regeneracion_energia_u_s": 1.0,
		"recuperacion_oxigeno_u_s": 5.0
	}
	sin_presion.oxigeno = 20.0
	sin_presion.energia = 20.0
	var en_refugio := sin_presion.paso(2.0, false, false, refugio_sellado)
	ok(sin_presion.oxigeno > 20.0 and sin_presion.energia > 20.0,
		"el refugio sellado repone oxígeno y energía con tasas configurables")
	ok(en_refugio.get("hora", 0.0) > 0.0, "el descanso ambiental conserva el ciclo temporal")

	var refugio_abierto := {
		"activo": true,
		"nivel": 1,
		"sella_oxigeno": false,
		"regeneracion_energia_u_s": 0.5
	}
	sin_presion.oxigeno = 20.0
	sin_presion.energia = 20.0
	sin_presion.paso(2.0, false, false, refugio_abierto)
	ok(sin_presion.oxigeno < 20.0 and sin_presion.energia > 20.0,
		"un refugio no sellado regenera energía, pero no crea oxígeno y la reserva sigue consumiéndose")

	var dormir_sin_refugio := sim.dormir({}, -1.0)
	ok(not dormir_sin_refugio.get("ok", true), "no se puede dormir sin refugio")
	sim.hora = 0.5
	var dormir_dia := sim.dormir(refugio_sellado, 1.0)
	ok(not dormir_dia.get("ok", true), "no se fuerza el sueño durante el día")
	sim.hora = 0.0
	sim.energia = 10.0
	sim.oxigeno = 15.0
	sim.salud = 80.0
	var dormir_noche := sim.dormir(refugio_sellado, -1.0)
	ok(dormir_noche.get("ok", false), "el refugio permite descansar durante la noche")
	ok(sim.energia == Sim.ENERGIA_MAXIMA and sim.oxigeno == Sim.OXIGENO_MAXIMO,
		"el descanso seguro repone energía y oxígeno")
	ok(sim.dia >= 2 and sim.hora == Sim.HORA_AMANECER,
		"el descanso avanza al siguiente día y despierta al amanecer")

	sim.energia = 0.0
	ok(sim.multiplicador_velocidad() == 0.5, "el agotamiento reduce la velocidad")
	sim.energia = 30.0
	ok(sim.multiplicador_velocidad() == 0.82, "la energía baja ralentiza parcialmente")
	sim.supervivencia_activa = false
	ok(sim.multiplicador_velocidad() == 1.0, "desactivar supervivencia elimina el modificador de movimiento")
	sim.supervivencia_activa = true

	var guardado := sim.serializar()
	var restaurada := Sim.new()
	restaurada.configurar_planeta({"gases": aire, "temperatura_k": 288.0}, fisiologia, 100.0, 731)
	restaurada.restaurar(guardado)
	ok(is_equal_approx(restaurada.oxigeno, sim.oxigeno)
		and is_equal_approx(restaurada.energia, sim.energia)
		and restaurada.dia == sim.dia,
		"el estado de supervivencia se serializa y restaura sin perder las variables")

	var colapso := Sim.new()
	colapso.configurar_planeta({"gases": [], "temperatura_k": 288.0}, fisiologia, 0.0, 1)
	colapso.herir(100.0)
	ok(colapso.colapsado and colapso.salud == 0.0, "la salud cero activa el estado de colapso")
	colapso.reiniciar_tras_colapso()
	ok(not colapso.colapsado and colapso.salud > 0.0 and colapso.oxigeno > 0.0,
		"la recuperación tras colapso restablece reservas sin simular movimiento ni nodos")

	# Los perfiles históricos contienen gases, pero no presión total ni fisiología
	# validada: deben permanecer indeterminados, nunca asumir oxígeno respirable.
	var oryos := PerfilesPlanetariosGenesis.obtener("oryos")
	var evaluacion_oryos := Sim.analizar_atmosfera(oryos.get("gases", []), 0.0, fisiologia)
	ok(evaluacion_oryos.get("estado") == "presion_no_disponible",
		"GENESIS conserva su mezcla gaseosa sin atribuirle una presión científica ausente")

	print("RESULTADO fallos=%d" % fallos)
	quit(0 if fallos == 0 else 1)
