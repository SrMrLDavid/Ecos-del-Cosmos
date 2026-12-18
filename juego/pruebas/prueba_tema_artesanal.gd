extends SceneTree
## ORIGIN001-010A: verifica la generación de texturas y StyleBox del tema artesanal.
## Ejecutar con Godot headless al validar la rama.
var fallos := 0

func ok(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	var papel := TemaArtesanal.textura_papel()
	var carton := TemaArtesanal.textura_carton()
	var plastilina := TemaArtesanal.textura_plastilina()
	ok(papel != null and papel.get_width() == 96 and papel.get_height() == 96, "textura de papel RGBA8 de 96x96")
	ok(carton != null and carton.get_width() == 96 and carton.get_height() == 96, "textura de cartón RGBA8 de 96x96")
	ok(plastilina != null and plastilina.get_width() == 96 and plastilina.get_height() == 96, "textura de plastilina RGBA8 de 96x96")
	ok(TemaArtesanal.textura_plastilina() == plastilina, "textura de plastilina reutiliza caché")
	ok(TemaArtesanal.textura_papel() == papel, "textura de papel reutiliza caché")
	ok(TemaArtesanal.textura_carton() == carton, "textura de cartón reutiliza caché")
	var panel := TemaArtesanal.panel_carton()
	var boton := TemaArtesanal.boton_papel()
	ok(panel is StyleBoxTexture and panel.texture == carton, "panel usa textura de cartón")
	ok(boton is StyleBoxTexture and boton.texture == papel, "botón usa textura de papel")
	var hud := TemaHud.panel()
	ok(hud != null, "TemaHud mantiene la fábrica de paneles")
	var b := TemaHud.boton_menu("Prueba", "•")
	ok(b is Button and b.get_theme_stylebox("normal") is StyleBoxTexture, "botón de menú usa estilo artesanal")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
