class_name SimSupervivencia
extends RefCounted
## Núcleo matemático de supervivencia para la etapa de superficie.
## No crea nodos, no lee archivos ni consulta entrada. El host aporta perfiles,
## movimiento y refugio; este modelo devuelve estados y resultados deterministas.
##
## Los umbrales fisiológicos llegan por perfil de organismo. No se infiere
## habitabilidad solo del porcentaje de gases: se necesita presión total y
## tolerancias del organismo para calcular presiones parciales.

const OXIGENO_MAXIMO := 100.0
const ENERGIA_MAXIMA := 100.0
const SALUD_MAXIMA := 100.0
const HORA_INICIAL := 0.33
const HORA_AMANECER := 0.25

var oxigeno := OXIGENO_MAXIMO
var energia := ENERGIA_MAXIMA
var salud := SALUD_MAXIMA
var hora := HORA_INICIAL
var dia := 1
var duracion_dia_s := 300.0
var gracia_atmosfera_s := 0.0
var supervivencia_activa := true
var colapsado := false

var perfil_planetario: Dictionary = {}
var perfil_fisiologico: Dictionary = {}
var presion_total_kpa := 0.0
var estado_atmosfera: Dictionary = {}
var estado_termico: Dictionary = {}

func configurar_planeta(
	perfil: Dictionary,
	fisiologia: Dictionary,
	presion_kpa: float = -1.0,
	semilla: int = 1
) -> void:
	perfil_planetario = perfil.duplicate(true)
	perfil_fisiologico = fisiologia.duplicate(true)
	presion_total_kpa = maxf(
		0.0,
		presion_kpa if presion_kpa >= 0.0 else float(perfil.get("presion_kpa", 0.0))
	)
	var gases_var: Variant = perfil.get("gases", [])
	var gases: Array = gases_var if gases_var is Array else []
	estado_atmosfera = analizar_atmosfera(gases, presion_total_kpa, perfil_fisiologico)
	var temperatura_k := float(perfil.get("temperatura_k", -1.0))
	estado_termico = analizar_estres_termico(temperatura_k, perfil_fisiologico)
	duracion_dia_s = maxf(
		30.0,
		float(perfil.get("duracion_dia_s", 240.0 + float(posmod(semilla, 7)) * 30.0))
	)
	hora = HORA_INICIAL
	dia = 1
	gracia_atmosfera_s = (
		maxf(0.0, float(perfil_fisiologico.get("gracia_atmosfera_s", 12.0)))
		if str(estado_atmosfera.get("estado", "")) != "compatible" else 0.0
	)
	colapsado = false

static func analizar_atmosfera(
	gases: Array,
	presion_kpa: float,
	fisiologia: Dictionary
) -> Dictionary:
	var fracciones: Dictionary = {}
	var suma_porcentajes := 0.0
	for gas_var in gases:
		if not gas_var is Dictionary:
			return {"estado": "composicion_invalida", "compatible": false}
		var gas: Dictionary = gas_var
		var id := str(gas.get("id", "")).strip_edges().to_lower()
		var porcentaje := float(gas.get("proporcion_relativa", -1.0))
		if id.is_empty() or porcentaje < 0.0 or porcentaje > 100.0:
			return {"estado": "composicion_invalida", "compatible": false}
		fracciones[id] = porcentaje
		suma_porcentajes += porcentaje

	if fracciones.is_empty() or absf(suma_porcentajes - 100.0) > 0.5:
		return {
			"estado": "composicion_incompleta",
			"compatible": false,
			"suma_porcentajes": suma_porcentajes
		}
	if presion_kpa <= 0.0:
		return {
			"estado": "presion_no_disponible",
			"compatible": false,
			"suma_porcentajes": suma_porcentajes
		}

	var campos_necesarios := [
		"presion_min_kpa",
		"presion_max_kpa",
		"oxigeno_parcial_min_kpa",
		"oxigeno_parcial_max_kpa"
	]
	for campo in campos_necesarios:
		if not fisiologia.has(campo):
			return {
				"estado": "fisiologia_incompleta",
				"compatible": false,
				"presion_total_kpa": presion_kpa
			}

	var parciales: Dictionary = {}
	for id in fracciones:
		parciales[id] = presion_kpa * float(fracciones[id]) / 100.0

	var id_oxigeno := "oxigeno" if fracciones.has("oxigeno") else "o2"
	var oxigeno_parcial := float(parciales.get(id_oxigeno, 0.0))
	var limites_toxicos: Dictionary = fisiologia.get("gases_toxicos_max_kpa", {})
	var gases_toxicos: Array[String] = []
	for gas_id in limites_toxicos:
		var parcial := float(parciales.get(str(gas_id).to_lower(), 0.0))
		if parcial > float(limites_toxicos[gas_id]):
			gases_toxicos.append(str(gas_id))

	var estado := "compatible"
	var presion_min := float(fisiologia["presion_min_kpa"])
	var presion_max := float(fisiologia["presion_max_kpa"])
	var oxigeno_min := float(fisiologia["oxigeno_parcial_min_kpa"])
	var oxigeno_max := float(fisiologia["oxigeno_parcial_max_kpa"])
	if not gases_toxicos.is_empty():
		estado = "toxico"
	elif presion_kpa < presion_min or presion_kpa > presion_max:
		estado = "presion_incompatible"
	elif oxigeno_parcial < oxigeno_min:
		estado = "hipoxia"
	elif oxigeno_parcial > oxigeno_max:
		estado = "hiperoxia"

	return {
		"estado": estado,
		"compatible": estado == "compatible",
		"presion_total_kpa": presion_kpa,
		"oxigeno_parcial_kpa": oxigeno_parcial,
		"presiones_parciales_kpa": parciales,
		"gases_toxicos": gases_toxicos,
		"suma_porcentajes": suma_porcentajes
	}

static func analizar_estres_termico(temperatura_k: float, fisiologia: Dictionary) -> Dictionary:
	if temperatura_k <= 0.0 or not fisiologia.has("temperatura_min_k") or not fisiologia.has("temperatura_max_k"):
		return {"evaluado": false, "nivel": 0.0, "estado": "temperatura_no_disponible"}
	var minimo := float(fisiologia["temperatura_min_k"])
	var maximo := float(fisiologia["temperatura_max_k"])
	if minimo >= maximo:
		return {"evaluado": false, "nivel": 0.0, "estado": "rango_fisiologico_invalido"}
	var escala := maxf(1.0, float(fisiologia.get("escala_estres_termico_k", 30.0)))
	var nivel := 0.0
	var estado := "confort"
	if temperatura_k < minimo:
		nivel = clampf((minimo - temperatura_k) / escala, 0.0, 1.0)
		estado = "frio"
	elif temperatura_k > maximo:
		nivel = clampf((temperatura_k - maximo) / escala, 0.0, 1.0)
		estado = "calor"
	return {
		"evaluado": true,
		"nivel": nivel,
		"estado": estado,
		"temperatura_k": temperatura_k
	}

func avanzar_reloj(delta: float) -> Dictionary:
	if delta <= 0.0:
		return estado_reloj()
	var tiempo_total := hora + delta / maxf(duracion_dia_s, 30.0)
	var dias_transcurridos := int(floor(tiempo_total))
	if dias_transcurridos > 0:
		dia += dias_transcurridos
	hora = fposmod(tiempo_total, 1.0)
	return estado_reloj()

func estado_reloj() -> Dictionary:
	return {
		"dia": dia,
		"hora": hora,
		"duracion_dia_s": duracion_dia_s,
		"elevacion_solar": sin((hora - 0.25) * TAU)
	}

func multiplicador_velocidad() -> float:
	if not supervivencia_activa:
		return 1.0
	if energia <= 0.0:
		return 0.5
	if energia < 20.0:
		return 0.65
	if energia < 50.0:
		return 0.82
	return 1.0

func paso(
	delta: float,
	moviendo: bool = false,
	corriendo: bool = false,
	refugio: Dictionary = {}
) -> Dictionary:
	if delta <= 0.0:
		return estado_actual()
	avanzar_reloj(delta)
	if not supervivencia_activa or colapsado:
		return estado_actual()

	var refugio_activo := bool(refugio.get("activo", false))
	var refugio_sellado := refugio_activo and bool(refugio.get("sella_oxigeno", false))
	var atmosfera_compatible := bool(estado_atmosfera.get("compatible", false))
	if atmosfera_compatible or refugio_sellado:
		var recuperacion_o2 := maxf(0.0, float(refugio.get(
			"recuperacion_oxigeno_u_s",
			perfil_fisiologico.get("recuperacion_oxigeno_u_s", 8.0)
		)))
		oxigeno = minf(OXIGENO_MAXIMO, oxigeno + recuperacion_o2 * delta)
	else:
		var tiempo_expuesto := delta
		if gracia_atmosfera_s > 0.0:
			var tiempo_gracia := minf(gracia_atmosfera_s, tiempo_expuesto)
			gracia_atmosfera_s -= tiempo_gracia
			tiempo_expuesto -= tiempo_gracia
		if tiempo_expuesto > 0.0:
			var consumo := float(perfil_fisiologico.get("consumo_oxigeno_u_s", 0.55))
			if str(estado_atmosfera.get("estado", "")) == "toxico":
				consumo = float(perfil_fisiologico.get("consumo_oxigeno_toxico_u_s", consumo * 1.5))
			oxigeno = maxf(0.0, oxigeno - maxf(0.0, consumo) * tiempo_expuesto)

	if refugio_activo:
		var regeneracion := maxf(0.0, float(refugio.get(
			"regeneracion_energia_u_s",
			perfil_fisiologico.get("regeneracion_refugio_u_s", 0.35)
		)))
		energia = minf(ENERGIA_MAXIMA, energia + regeneracion * delta)
	else:
		var gasto := maxf(0.0, float(perfil_fisiologico.get("gasto_energia_base_u_s", 0.12)))
		if moviendo:
			gasto += maxf(0.0, float(perfil_fisiologico.get("gasto_energia_movimiento_u_s", 0.16)))
		if corriendo:
			gasto += maxf(0.0, float(perfil_fisiologico.get("gasto_energia_carrera_u_s", 0.75)))
		energia = maxf(0.0, energia - gasto * delta)

	var proteccion_termica := 0.0
	if refugio_activo:
		proteccion_termica = clampf(float(refugio.get("proteccion_termica", 0.0)), 0.0, 1.0)
	var estres := float(estado_termico.get("nivel", 0.0))
	var dano := estres * maxf(0.0, float(perfil_fisiologico.get("dano_termico_u_s", 2.0))) * (1.0 - proteccion_termica)
	if str(estado_atmosfera.get("estado", "")) == "toxico":
		dano += maxf(0.0, float(perfil_fisiologico.get("dano_toxico_u_s", 1.5)))
	var oxigeno_critico := maxf(0.0, float(perfil_fisiologico.get("umbral_oxigeno_critico_u", 15.0)))
	if oxigeno <= oxigeno_critico:
		var factor_falta_o2 := 1.0 - clampf(oxigeno / maxf(oxigeno_critico, 1.0), 0.0, 1.0)
		dano += factor_falta_o2 * maxf(0.0, float(perfil_fisiologico.get("dano_hipoxia_u_s", 2.0)))
	if energia <= 0.0:
		dano += maxf(0.0, float(perfil_fisiologico.get("dano_agotamiento_u_s", 0.35)))

	if dano > 0.0:
		salud = maxf(0.0, salud - dano * delta)
	elif oxigeno > oxigeno_critico and energia > 20.0:
		salud = minf(SALUD_MAXIMA, salud + maxf(0.0, float(perfil_fisiologico.get("recuperacion_salud_u_s", 0.2))) * delta)

	if salud <= 0.0:
		colapsado = true
	return estado_actual()

func dormir(refugio: Dictionary, elevacion_solar: float = -1.0) -> Dictionary:
	if not bool(refugio.get("activo", false)):
		return {"ok": false, "motivo": "sin_refugio"}
	if elevacion_solar > 0.2:
		return {"ok": false, "motivo": "todavia_es_de_dia"}
	var nivel_refugio := maxi(0, int(refugio.get("nivel", 0)))
	var sellado := bool(refugio.get("sella_oxigeno", false))
	hora = HORA_AMANECER
	dia += 1
	energia = ENERGIA_MAXIMA
	if bool(estado_atmosfera.get("compatible", false)) or sellado:
		oxigeno = OXIGENO_MAXIMO
	salud = minf(SALUD_MAXIMA, salud + 8.0 + float(nivel_refugio) * 8.0)
	return {
		"ok": true,
		"dia": dia,
		"oxigeno": oxigeno,
		"energia": energia,
		"salud": salud,
		"nota": "El refugio conserva el aire y la protección durante el descanso." if sellado else "El descanso no repone oxígeno en una atmósfera incompatible."
	}

func herir(cantidad: float) -> Dictionary:
	if cantidad > 0.0 and not colapsado:
		salud = maxf(0.0, salud - cantidad)
	if salud <= 0.0:
		colapsado = true
	return estado_actual()

func reiniciar_tras_colapso() -> Dictionary:
	oxigeno = OXIGENO_MAXIMO * 0.6
	energia = ENERGIA_MAXIMA * 0.5
	salud = SALUD_MAXIMA * 0.5
	colapsado = false
	return estado_actual()

func estado_actual() -> Dictionary:
	var estado := estado_reloj()
	estado.merge({
		"oxigeno": oxigeno,
		"energia": energia,
		"salud": salud,
		"supervivencia_activa": supervivencia_activa,
		"colapsado": colapsado,
		"atmosfera": estado_atmosfera.duplicate(true),
		"termico": estado_termico.duplicate(true),
		"gracia_atmosfera_s": gracia_atmosfera_s
	}, true)
	return estado

func serializar() -> Dictionary:
	return {
		"version": 1,
		"oxigeno": oxigeno,
		"energia": energia,
		"salud": salud,
		"hora": hora,
		"dia": dia,
		"gracia_atmosfera_s": gracia_atmosfera_s,
		"supervivencia_activa": supervivencia_activa,
		"colapsado": colapsado
	}

func restaurar(datos: Dictionary) -> void:
	var version := int(datos.get("version", 0))
	if version > 1 or version < 0:
		return
	oxigeno = clampf(float(datos.get("oxigeno", oxigeno)), 0.0, OXIGENO_MAXIMO)
	energia = clampf(float(datos.get("energia", energia)), 0.0, ENERGIA_MAXIMA)
	salud = clampf(float(datos.get("salud", salud)), 0.0, SALUD_MAXIMA)
	hora = fposmod(float(datos.get("hora", hora)), 1.0)
	dia = maxi(1, int(datos.get("dia", dia)))
	gracia_atmosfera_s = maxf(0.0, float(datos.get("gracia_atmosfera_s", gracia_atmosfera_s)))
	supervivencia_activa = bool(datos.get("supervivencia_activa", supervivencia_activa))
	colapsado = bool(datos.get("colapsado", salud <= 0.0))
