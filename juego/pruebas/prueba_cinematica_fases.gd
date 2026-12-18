extends SceneTree
## ORIGIN 001 — 010A.5: preparación progresiva de fases cinematográficas.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_cinematica_fases.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var semilla_anterior := Partida.semilla
	Partida.semilla = 731205
	# Datos mínimos deterministas: esta prueba cubre el montaje, no la búsqueda de un mundo habitable.
	var universo := Universo.new(Partida.UNIVERSO)
	var estrella := {"radio_rsol": 1.0, "color": Color(1.0, 0.82, 0.58)}
	var datos_sistema := {"estrella": estrella}
	var mundo := {"galaxia": 0, "sistema": 0, "planeta": 0, "datos_sistema": datos_sistema}
	var formacion := {"cuerpos": 3, "masas": [1.0, 1.4, 2.0]}
	var entorno := {"tipo": "poza_termal"}

	var script_cinematica: Script = load("res://scripts/vista/cinematica_inicio.gd")
	var cinematica := Node3D.new()
	cinematica.set_script(script_cinematica)
	cinematica.set("universo", universo)
	cinematica.set("mundo", mundo)
	cinematica.set("formacion", formacion)
	cinematica.set("entorno", entorno)

	cinematica.call("_preparar_fase", 0)
	var raices: Dictionary = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(0),
		"al inicio solo se construye la fase del universo temprano")
	var primordial: Node3D = raices[0]
	comprobar(primordial.scale.is_equal_approx(Vector3.ONE * 0.12),
		"el campo temprano comienza compacto, no como una explosión en un punto")

	cinematica.set("fase", 0)
	cinematica.set("t", 0.0)
	cinematica.call("_animar_expansion_primordial")
	comprobar(is_equal_approx(primordial.scale.x, 0.12),
		"el factor de escala conserva el estado inicial")
	cinematica.set("t", 3.5)
	cinematica.call("_animar_expansion_primordial")
	comprobar(primordial.scale.x > 0.12 and primordial.scale.x < 1.0,
		"la expansión se desarrolla gradualmente durante la primera fase")
	cinematica.set("t", 7.0)
	cinematica.call("_animar_expansion_primordial")
	comprobar(is_equal_approx(primordial.scale.x, 1.0),
		"la expansión llega al tamaño completo al terminar la fase")

	cinematica.call("_preparar_fase", 1)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 2 and raices.has(0) and raices.has(1),
		"la galaxia se prepara como siguiente fase sin borrar la actual")
	cinematica.call("_liberar_fases_anteriores", 1)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(1),
		"tras el fundido se libera el campo primordial y permanece la galaxia")

	cinematica.call("_preparar_fase", 2)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 2 and raices.has(1) and raices.has(2),
		"el sistema planetario se prepara junto a la galaxia antes del cambio")
	cinematica.call("_liberar_fases_anteriores", 2)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(2),
		"al entrar al sistema se liberan las geometrías de la galaxia anterior")
	comprobar((cinematica.get("planetas_sistema") as Array).size() > 0,
		"los cuerpos orbitales de la fase activa siguen registrados")

	cinematica.free()
	Partida.semilla = semilla_anterior
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
