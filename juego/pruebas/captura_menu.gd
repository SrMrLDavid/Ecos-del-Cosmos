extends Node
## Capturas de la E006 (menú, selector de partidas, confirmación, exportar, opciones) con partidas de ejemplo
## en una carpeta temporal. Uso: ver docs/ARQUITECTURA.md (render con xvfb).
const SALIDA := "/tmp/claude-0/e006_"
func _foto(nombre: String) -> void:
	await get_tree().create_timer(0.8).timeout
	get_viewport().get_texture().get_image().save_png(SALIDA + nombre + ".png")

func _ready() -> void:
	TemaHud.dpi_prueba = 400.0; TemaHud.pantalla_prueba = Vector2(2400, 1080)    # simula un teléfono de ~400 dpi (botones táctiles grandes)
	Partidas.carpeta = "user://captura_partidas/"; Partidas.preparado = false; Partidas.activa = 1
	DirAccess.make_dir_recursive_absolute(Partidas.carpeta)
	for n in 3: Partidas.borrar(n + 1)
	Partidas.escribir(1, {"version": Partida.VERSION, "semilla": 7919, "etapa": "protocelula", "completadas": [], "pulsos": 2, "mejoras": ["flagelo"], "adn": 9, "macro": [0, 0, 0], "segundos": 1830.0})
	var f := FileAccess.open(Partidas.ruta(3), FileAccess.WRITE); f.store_string("{ archivo cortado"); f.close()
	var m: Node = load("res://escenas/menu.tscn").instantiate(); add_child(m)
	Cargador.fundir_a(0.0, 0.01)
	await get_tree().create_timer(3.5).timeout
	await _foto("1_principal")
	m._ir("partidas"); await _foto("2_partidas")
	m._borrar(1); await _foto("3_confirmar_borrar")
	m._cerrar_modal(); m._abrir_exportar(1); await _foto("4_exportar")
	m._atras(); m._atras(); m._ir("laboratorios"); await _foto("5_laboratorios")
	m._atras(); m._ir("opciones"); await _foto("6_opciones")
	for n in 3: Partidas.borrar(n + 1)
	DirAccess.remove_absolute(Partidas.carpeta)
	get_tree().quit()
