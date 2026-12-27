extends SceneTree
## Pruebas deterministas del reparto de masa para colisiones cósmicas.

const Modelo = preload("res://scripts/vista/modelo_colision_cosmica.gd")
var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var masas_impactores: Array = [0.65, 0.22]
	var a: Dictionary = Modelo.calcular_reparto(1.0, masas_impactores, 34.0, 1.0, 741)
	var b: Dictionary = Modelo.calcular_reparto(1.0, masas_impactores, 34.0, 1.0, 741)
	comprobar(a == b, "la misma semilla y los mismos cuerpos reproducen el mismo reparto")
	comprobar(float(a.get("masa_total_relativa", 0.0)) > 1.0,
		"el modelo suma la masa del objetivo y de varios impactores")
	var suma_masas := (
		float(a.get("masa_remanente", 0.0))
		+ float(a.get("masa_ligada", 0.0))
		+ float(a.get("masa_escape", 0.0))
		+ float(a.get("masa_gas_escapa", 0.0))
	)
	comprobar(absf(suma_masas - float(a.get("masa_total_relativa", 0.0))) < Modelo.TOLERANCIA_MASA,
		"remanente, restos ligados, escape y gas suman la masa inicial")
	var suma_fracciones := (
		float(a.get("fraccion_remanente", 0.0))
		+ float(a.get("fraccion_ligada", 0.0))
		+ float(a.get("fraccion_escapa", 0.0))
		+ float(a.get("fraccion_gas_escapa", 0.0))
	)
	comprobar(is_equal_approx(suma_fracciones, 1.0),
		"las fracciones de destino conservan el 100 por ciento de la masa")
	comprobar(float(a.get("fraccion_remanente", 0.0)) >= 0.52,
		"la primera versión conserva un remanente central mínimo")
	comprobar(int(a.get("cantidad_fragmentos", 0)) >= 12 and int(a.get("cantidad_fragmentos", 0)) <= 32,
		"el presupuesto de fragmentos está acotado para Compatibility y móvil")
	comprobar(float(a.get("error_balance_masa", 1.0)) < Modelo.TOLERANCIA_MASA,
		"el diagnóstico interno del balance de masa queda dentro de tolerancia")

	var oblicuo: Dictionary = Modelo.calcular_reparto(1.0, [0.8], 68.0, 1.5, 741)
	comprobar(str(oblicuo.get("destino_impactor", "")) == "remanente_parcial_y_material_escapado",
		"un encuentro muy oblicuo y energético puede conservar parte del impactor fuera del remanente")
	comprobar(float(oblicuo.get("fraccion_escapa", 0.0)) > float(a.get("fraccion_escapa", 0.0)),
		"un choque más energético expulsa una fracción sólida mayor que el caso base")

	var sin_masa: Dictionary = Modelo.calcular_reparto(0.0, [], 30.0, 1.0, 9)
	comprobar(float(sin_masa.get("masa_total_relativa", -1.0)) == 0.0
		and int(sin_masa.get("cantidad_fragmentos", -1)) == 0,
		"una formación sin masa no inventa fragmentos ni un planeta")

	print("RESULTADO fallos=%d" % fallos)
	quit(0 if fallos == 0 else 1)
