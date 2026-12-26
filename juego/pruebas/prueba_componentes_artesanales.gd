extends SceneTree
## ORIGIN 001 — 010A.2: biblioteca de componentes artesanales.
## Ejecutar: godot --headless --path juego --script res://pruebas/prueba_componentes_artesanales.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	var contenido := TemaHud.etiqueta("Contenido", 14, TemaHud.TINTA)
	var tarjeta := TemaHud.tarjeta_de_contenido(contenido, "papel", 14)
	comprobar(tarjeta is PanelContainer, "la tarjeta reutilizable crea PanelContainer")
	comprobar(tarjeta.get_child_count() == 1 and tarjeta.get_child(0) == contenido, "la tarjeta conserva el contenido recibido")
	comprobar(tarjeta.get_theme_stylebox("panel") is StyleBoxTexture, "la tarjeta usa una superficie artesanal")
	comprobar(tarjeta.size_flags_horizontal == Control.SIZE_EXPAND_FILL, "la tarjeta se adapta al ancho disponible")

	var sello_vida := TemaHud.insignia("UNIVERSO VIVO", "vida")
	var sello_alerta := TemaHud.insignia("AVISO", "alerta")
	comprobar(sello_vida is PanelContainer and sello_alerta is PanelContainer, "las insignias crean contenedores reutilizables")
	comprobar(sello_vida.get_child(0) is Label and sello_vida.get_child(0).text == "UNIVERSO VIVO", "la insignia muestra su texto")
	comprobar(sello_vida.get_theme_stylebox("panel") is StyleBoxTexture, "la insignia de vida usa madera")
	comprobar(sello_alerta.get_theme_stylebox("panel") is StyleBoxFlat, "la insignia de alerta usa superficie de alerta")

	var linea := TemaHud.separador(0.25, 2.0)
	comprobar(linea is ColorRect and linea.custom_minimum_size.y == 2.0, "el separador tiene altura configurable")
	comprobar(linea.mouse_filter == Control.MOUSE_FILTER_IGNORE, "el separador no bloquea la interacción")

	var grupo := ButtonGroup.new()
	var pestana_a := TemaHud.pestana("Automática", grupo, true, 130.0, 48.0)
	var pestana_b := TemaHud.pestana("Baja", grupo, false, 130.0, 48.0)
	comprobar(pestana_a is Button and pestana_a.toggle_mode, "las pestañas son botones seleccionables")
	comprobar(pestana_a.button_group == grupo and pestana_b.button_group == grupo, "las pestañas comparten un ButtonGroup")
	comprobar(pestana_a.button_pressed and not pestana_b.button_pressed, "la pestaña inicial conserva la selección")
	comprobar(pestana_a.get_theme_stylebox("normal") is StyleBoxTexture, "la pestaña inactiva usa papel")
	comprobar(pestana_a.get_theme_stylebox("pressed") is StyleBoxTexture, "la pestaña activa usa madera")
	comprobar(pestana_a.focus_mode == Control.FOCUS_ALL, "la pestaña admite teclado y mando")

	var contenedor := HBoxContainer.new()
	root.add_child(contenedor)
	contenedor.add_child(pestana_a)
	contenedor.add_child(pestana_b)
	pestana_b.button_pressed = true
	comprobar(not pestana_a.button_pressed and pestana_b.button_pressed, "el grupo mantiene una única pestaña seleccionada")
	contenedor.free()
	# Tarjeta, insignias y separador se crearon fuera de un árbol y necesitan liberación explícita.
	tarjeta.free()
	sello_vida.free()
	sello_alerta.free()
	linea.free()

	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
