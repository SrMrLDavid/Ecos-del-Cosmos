extends SceneTree
## ORIGIN 001 — 010A.1
## Ejecutar con:
## godot --headless --path juego --script res://pruebas/prueba_tema_artesanal.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _linealizar(c: float) -> float:
	return c / 12.92 if c <= 0.04045 else pow((c + 0.055) / 1.055, 2.4)

func _luminancia(color: Color) -> float:
	return 0.2126 * _linealizar(color.r) + 0.7152 * _linealizar(color.g) + 0.0722 * _linealizar(color.b)

func _contraste(a: Color, b: Color) -> float:
	var la := _luminancia(a)
	var lb := _luminancia(b)
	var alto := maxf(la, lb)
	var bajo := minf(la, lb)
	return (alto + 0.05) / (bajo + 0.05)

func _init() -> void:
	var papel := TemaArtesanal.textura_papel()
	var papel_claro := TemaArtesanal.textura_papel_claro()
	var carton := TemaArtesanal.textura_carton()
	var madera := TemaArtesanal.textura_madera()

	comprobar(papel != null and papel.get_width() == 96 and papel.get_height() == 96, "textura de papel RGBA8 96x96")
	comprobar(papel_claro != null and papel_claro.get_width() == 96 and papel_claro.get_height() == 96, "textura de papel claro RGBA8 96x96")
	comprobar(carton != null and carton.get_width() == 96 and carton.get_height() == 96, "textura de cartón RGBA8 96x96")
	comprobar(madera != null and madera.get_width() == 96 and madera.get_height() == 96, "textura de madera RGBA8 96x96")
	var img_carton := carton.get_image() if carton != null else null
	comprobar(img_carton != null and img_carton.get_pixel(0, 48).a < 0.1 and img_carton.get_pixel(48, 48).a > 0.99, "cartón conserva borde irregular y centro opaco")
	comprobar(TemaArtesanal.textura_papel() == papel, "papel cacheado")
	comprobar(TemaArtesanal.textura_papel_claro() == papel_claro, "papel claro cacheado")
	comprobar(TemaArtesanal.textura_carton() == carton, "cartón cacheado")
	comprobar(TemaArtesanal.textura_madera() == madera, "madera cacheada")

	var panel := TemaArtesanal.panel_carton()
	var hoja := TemaArtesanal.panel_papel()
	var boton_papel := TemaArtesanal.boton_papel()
	var boton_madera := TemaArtesanal.boton_madera()
	comprobar(panel is StyleBoxTexture and panel.texture == carton, "panel usa cartón")
	comprobar(hoja is StyleBoxTexture and hoja.texture == papel_claro, "panel claro usa papel claro")
	comprobar(boton_papel is StyleBoxTexture and boton_papel.texture == papel, "botón usa papel")
	comprobar(boton_madera is StyleBoxTexture and boton_madera.texture == madera, "insignia usa madera")

	var hud_panel := TemaHud.panel()
	var hud_boton := TemaHud.boton("Aceptar")
	var menu_boton := TemaHud.boton_menu("Nueva partida", "✦", 400.0, 62.0)
	var deslizador := HSlider.new()
	TemaHud.aplicar_deslizador(deslizador)
	var campo := TextEdit.new()
	TemaHud.aplicar_campo_texto(campo)
	var casilla := CheckButton.new()
	TemaHud.aplicar_casilla(casilla)

	comprobar(hud_panel != null, "TemaHud conserva fábrica de paneles")
	var estilo_panel := hud_panel.get_theme_stylebox("panel") as StyleBoxTexture if hud_panel != null else null
	comprobar(estilo_panel != null and is_equal_approx(estilo_panel.modulate_color.a, 1.0),
		"panel compartido evita transparencia excesiva por defecto")
	comprobar(hud_boton is Button, "TemaHud conserva fábrica de botones")
	comprobar(menu_boton is Button, "TemaHud conserva botón de menú")
	comprobar(hud_boton.focus_mode == Control.FOCUS_ALL, "botón genérico admite foco de teclado/mando")
	comprobar(menu_boton.focus_mode == Control.FOCUS_ALL, "botón principal admite foco de teclado/mando")
	comprobar(hud_boton.get_theme_stylebox("normal") is StyleBoxTexture, "botón genérico usa papel")
	comprobar(menu_boton.get_theme_stylebox("normal") is StyleBoxTexture, "botón principal usa papel")
	var sombra_menu := menu_boton.get_node_or_null("SombraMaterial") as Panel
	comprobar(sombra_menu != null, "botón principal incluye capa inferior de material")
	comprobar(sombra_menu != null and sombra_menu.z_index < 0, "la sombra queda detrás del botón sin cambiar el orden de controles")
	comprobar(
		sombra_menu != null
		and sombra_menu.position.x + sombra_menu.size.x > menu_boton.custom_minimum_size.x
		and sombra_menu.position.y + sombra_menu.size.y > menu_boton.custom_minimum_size.y,
		"la capa inferior sobresale por los bordes derecho e inferior del botón"
	)
	comprobar(deslizador.focus_mode == Control.FOCUS_ALL, "deslizador admite foco")
	comprobar(deslizador.get_theme_stylebox("slider") is StyleBoxFlat, "pista del deslizador usa estilo artesanal")
	comprobar(deslizador.get_theme_icon("grabber") is Texture2D, "deslizador usa pomo procedural")
	comprobar(campo.get_theme_stylebox("normal") is StyleBoxFlat, "campo de texto usa placa oscura")
	comprobar(casilla.focus_mode == Control.FOCUS_ALL, "casilla admite foco de teclado/mando")
	comprobar(_contraste(TemaHud.TEXTO, TemaArtesanal.CARTON_BASE) >= 4.5, "texto claro sobre cartón cumple contraste AA")
	comprobar(_contraste(TemaHud.TINTA, TemaArtesanal.PAPEL_BASE) >= 4.5, "tinta sobre papel cumple contraste AA")
	comprobar(_contraste(TemaHud.ACENTO, TemaArtesanal.CARTON_BASE) >= 3.0, "acento de foco sobre cartón es distinguible")

	# Liberar los controles temporales creados por la prueba para no dejar ObjectDB/RID vivos.
	for control in [hud_panel, hud_boton, menu_boton, deslizador, campo, casilla]:
		if is_instance_valid(control):
			control.free()
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
