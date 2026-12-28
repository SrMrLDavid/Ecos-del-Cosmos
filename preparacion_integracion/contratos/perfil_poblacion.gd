class_name EcosPerfilPoblacion
extends RefCounted
## Describe una población de una especie y sus límites declarativos.
## No crea individuos ni ejecuta reproducción, competencia o migración.

const ROLES_VALIDOS := ["productor", "consumidor_primario", "consumidor_secundario", "consumidor_terciario", "descomponedor", "detritivoro", "parasito", "simbionte", "mixto", "desconocido"]
const DIETAS_VALIDAS := ["autotrofa", "quimioautotrofa", "heterotrofa", "mixotrofa", "detritivora", "parasitaria", "sin_dieta_modelada"]
const CAMPOS := ["id", "especie_id", "rol", "dieta", "minimo_viable", "maximo_objetivo", "capacidad_habitat", "recursos"]

static func validar(perfil: Dictionary) -> PackedStringArray:
	var errores := PackedStringArray()
	for campo in CAMPOS:
		if not perfil.has(campo):
			errores.append("Falta el campo obligatorio '%s'." % campo)
	if not errores.is_empty():
		return errores
	for campo in ["id", "especie_id"]:
		if str(perfil[campo]).strip_edges().is_empty():
			errores.append("'%s' no puede estar vacío." % campo)
	if str(perfil.rol) not in ROLES_VALIDOS:
		errores.append("Rol ecológico no reconocido: '%s'." % str(perfil.rol))
	if str(perfil.dieta) not in DIETAS_VALIDAS:
		errores.append("Dieta no reconocida: '%s'." % str(perfil.dieta))
	var minimo: Variant = perfil.minimo_viable
	var maximo: Variant = perfil.maximo_objetivo
	var capacidad: Variant = perfil.capacidad_habitat
	if not minimo is int or int(minimo) < 0:
		errores.append("'minimo_viable' debe ser un entero no negativo.")
	if not maximo is int or int(maximo) < 1:
		errores.append("'maximo_objetivo' debe ser un entero positivo.")
	if not capacidad is int or int(capacidad) < 1:
		errores.append("'capacidad_habitat' debe ser un entero positivo.")
	if minimo is int and maximo is int and int(maximo) < int(minimo):
		errores.append("'maximo_objetivo' no puede ser menor que 'minimo_viable'.")
	if maximo is int and capacidad is int and int(maximo) > int(capacidad):
		errores.append("'maximo_objetivo' no puede superar la capacidad del hábitat.")
	var recursos: Variant = perfil.recursos
	if not recursos is Array:
		errores.append("'recursos' debe ser una lista.")
	else:
		var vistos: Array[String] = []
		for recurso in recursos:
			var id := str(recurso).strip_edges()
			if id.is_empty() or id in vistos:
				errores.append("Los recursos deben tener IDs únicos y no vacíos.")
			vistos.append(id)
	return errores
