class_name CatalogoEventosCosmicos
extends RefCounted
## Selector determinista de sucesos para la historia de formación de un sistema.
## Los pesos son parámetros de diseño del prototipo, no frecuencias astrofísicas medidas.
## La elegibilidad sí depende de las condiciones que realmente aporta la formación.

const IMPACTO_PROTOPLANETARIO := "impacto_protoplanetario"
const ENCUENTRO_CERCANO := "encuentro_cercano"
const SIN_GRAN_COLISION := "sin_gran_colision"

static func seleccionar(formacion: Dictionary, semilla: int) -> Dictionary:
	var cantidad := maxi(int(formacion.get("cuerpos", 0)), 0)
	var masas: Array = formacion.get("masas", [])
	var masa_objetivo := maxf(float(masas[0]), 0.001) if not masas.is_empty() else 1.0
	var masa_mayor := 0.0
	for i in range(1, masas.size()):
		masa_mayor = maxf(masa_mayor, maxf(float(masas[i]), 0.0))
	var relacion := masa_mayor / masa_objetivo
	var escombros := maxf(float(formacion.get("escombros", 0.0)), 0.0)

	var opciones: Array[Dictionary] = []
	if cantidad >= 2 and masa_mayor >= masa_objetivo * 0.20:
		# Mayor masa disponible: un encuentro entre embriones es una posibilidad.
		opciones.append({"id": IMPACTO_PROTOPLANETARIO, "peso": 12.0 + minf(relacion, 0.8) * 18.0})
	if cantidad >= 2:
		# Dos o más cuerpos permiten un sobrevuelo gravitatorio sin contacto.
		opciones.append({"id": ENCUENTRO_CERCANO, "peso": 18.0 + minf(float(cantidad), 5.0) * 1.5})
	# Siempre queda una historia posible sin gran colisión durante esta ventana.
	opciones.append({"id": SIN_GRAN_COLISION, "peso": 28.0 + (4.0 if cantidad < 2 else 0.0)})

	var peso_total := 0.0
	for opcion in opciones:
		peso_total += float(opcion["peso"])
	var rng := RandomNumberGenerator.new()
	rng.seed = int(semilla) + 8627
	var sorteo := rng.randf() * peso_total
	var elegido: Dictionary = opciones[opciones.size() - 1]
	for opcion in opciones:
		sorteo -= float(opcion["peso"])
		if sorteo <= 0.0:
			elegido = opcion
			break

	var id_evento := str(elegido["id"])
	var angulo := rng.randf_range(24.0, 36.0) if id_evento == IMPACTO_PROTOPLANETARIO else rng.randf_range(42.0, 68.0)
	var margen_pasada := rng.randf_range(0.55, 1.1) if id_evento == ENCUENTRO_CERCANO else rng.randf_range(2.8, 4.0)
	return {
		"id": id_evento,
		"semilla": int(semilla),
		"angulo_grados": angulo,
		"margen_pasada": margen_pasada,
		"relacion_masas": relacion,
		"cantidad_cuerpos": cantidad,
		"masa_mayor": masa_mayor,
		"escombros_disponibles": escombros,
		"peso_seleccionado": float(elegido["peso"]),
		"peso_total": peso_total,
		"metodo_pesos": "prototipo_no_calibrado",
	}
