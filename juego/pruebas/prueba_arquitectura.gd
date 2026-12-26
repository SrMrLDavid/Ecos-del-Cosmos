extends SceneTree
## Hace cumplir las convenciones de docs/ARQUITECTURA.md:
##  1. La simulación y la ciencia no tocan nodos, entrada, árbol de escena ni archivos.
##  2. Solo nucleo/{partida,ajustes,datos}.gd acceden a archivos.
##  3. Los catálogos JSON existen y cumplen su esquema.
##  4. Los hábitats, partes y escalas se leen de los catálogos (no hay copias en el código).
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _archivos(dir: String, acc: Array) -> void:
	var d := DirAccess.open(dir)
	if d == null: return
	for f in d.get_files():
		if f.ends_with(".gd"): acc.append(dir.path_join(f))
	for sub in d.get_directories():
		if not sub.begins_with("."): _archivos(dir.path_join(sub), acc)

func _init() -> void:
	var todos: Array = []
	_archivos("res://scripts", todos)
	# 1. archivos "de simulación": no deben contener nada de dibujo, entrada, árbol ni E/S
	var puros: Array = []
	for f in todos:
		var n: String = f.get_file()
		if f.contains("/ciencia/") or n.begins_with("sim_") or n.begins_with("mundo_micro") or n in ["escala.gd", "etapas.gd", "genoma.gd", "sdf_malla.gd", "version.gd", "eventos.gd", "vigilante_calidad.gd", "entrada_tactil.gd", "pantallas.gd", "sintesis.gd", "microbios.gd"]:
			puros.append(f)
	var prohibido := ["Node3D", "MeshInstance3D", "Control", "add_child(", "get_tree(", "Input.", "FileAccess", "DirAccess", "preload(", "AudioStream", "Camera3D", "queue_free("]
	var infracciones: Array = []
	for f in puros:
		var txt := FileAccess.get_file_as_string(f)
		for linea in txt.split("\n"):
			var l := linea.strip_edges()
			if l.begins_with("#") or l.begins_with("##"): continue
			var sin_com := l.split(" #")[0]
			for t in prohibido:
				if sin_com.contains(t): infracciones.append("%s usa '%s'" % [f.get_file(), t])
	ok(infracciones.is_empty(), "la simulación y la ciencia no tocan nodos, entrada ni archivos (%d archivos revisados)%s" % [puros.size(), "" if infracciones.is_empty() else ": " + str(infracciones.slice(0, 5))])
	# 2. acceso a archivos
	var permitidos := ["partida.gd", "ajustes.gd", "datos.gd", "registro.gd", "partidas.gd"]
	var io: Array = []
	for f in todos:
		if f.get_file() in permitidos: continue
		var txt := FileAccess.get_file_as_string(f)
		if txt.contains("FileAccess.") or txt.contains("DirAccess."): io.append(f.get_file())
	ok(io.is_empty(), "solo Partida, Ajustes y Datos acceden a archivos%s" % ("" if io.is_empty() else ": " + str(io)))
	# 2b. una sola capa de entrada: ninguna escena lee teclas directamente
	var teclas: Array = []
	for f in todos:
		if f.get_file() == "entrada.gd": continue
		var txt2 := FileAccess.get_file_as_string(f)
		if txt2.contains("is_key_pressed") or txt2.contains(".keycode ==") or txt2.contains("is_physical_key_pressed"): teclas.append(f.get_file())
	ok(teclas.is_empty(), "ninguna escena lee teclas directamente: todo pasa por Entrada%s" % ("" if teclas.is_empty() else ": " + str(teclas)))
	# 3. esquemas
	var prob := Datos.validar_todo()
	ok(prob.is_empty(), "los catálogos JSON cumplen su esquema%s" % ("" if prob.is_empty() else ": " + str(prob.slice(0, 5))))
	ok(Datos.catalogo("habitats").size() == 5 and Datos.catalogo("partes").size() >= 6 and Datos.catalogo("escalas").size() == 6 and Datos.catalogo("locomocion").size() == 4, "catálogos completos: 5 hábitats, ≥6 partes, 6 niveles de escala, 4 locomociones")
	# 4. los consumidores leen de los datos
	var m := MundoMicro.perfil("fumarola_hidrotermal")
	ok(m["fuente"] is Vector3 and m["techo"] == INF and float(m["r_peligro"]) > 0.0, "MundoMicro.perfil convierte vectores y límites infinitos")
	ok(Genoma.PARTES.has("flagelo") and Escala.u_m("protocelula") == 1.0e-6 and Escala.locomocion().has("flagelo"), "Genoma y Escala leen de los catálogos")
	var malo := Datos.obtener("habitats", "no_existe")
	ok(malo.is_empty() and Datos.errores.size() > 0, "un id inexistente devuelve vacío y deja un error legible")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
