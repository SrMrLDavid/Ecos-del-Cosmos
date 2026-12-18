extends SceneTree
## Verifica que percibir luz no se confunda con obtener energía lumínica.
## Ejecutar: godot --headless --path juego --script res://pruebas/prueba_genoma_dieta.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	var base := Genoma.inicial(1701)
	var dieta_base := Genoma.dieta(base)
	comprobar(dieta_base == "Heterótrofo absorbente (moléculas del medio)",
		"sin boca ni fotorreceptor, absorbe moléculas del medio")

	var sensor := Genoma.con_parte(base, "fotorreceptor")
	var dieta_sensor := Genoma.dieta(sensor)
	comprobar(dieta_sensor.contains("percibe luz"),
		"el fotorreceptor se describe como percepción de luz")
	comprobar(not dieta_sensor.contains("Mixótrofo") and not dieta_sensor.contains("aprovecha luz"),
		"el fotorreceptor no se presenta como fuente de energía")

	var boca := Genoma.con_parte(base, "boca")
	var dieta_boca := Genoma.dieta(boca)
	comprobar(dieta_boca.contains("ingestión"),
		"la boca se describe como ingestión de partículas")

	var boca_sensor := Genoma.con_parte(boca, "fotorreceptor")
	var dieta_boca_sensor := Genoma.dieta(boca_sensor)
	comprobar(dieta_boca_sensor.contains("ingestión") and dieta_boca_sensor.contains("percibe luz"),
		"ingestión y percepción de luz se muestran como funciones distintas")
	comprobar(not dieta_boca_sensor.contains("Mixótrofo") and not dieta_boca_sensor.contains("aprovecha luz"),
		"la combinación de boca y fotorreceptor no implica fototrofia")

	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
