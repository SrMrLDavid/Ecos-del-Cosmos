extends SceneTree
## ORIGIN001-E004: Plataforma. Prueba Entrada (acciones), EntradaTactil, VigilanteCalidad y Calidad (perfiles como datos).
## Solo PC headless: no mide GPU ni toca un teléfono real.
var fallos := 0
func ok(c: bool, m: String) -> void:
	print(("OK   " if c else "FALLO ") + m)
	if not c: fallos += 1

func _tecla(k: Key, pulsada := true, eco := false) -> InputEventKey:
	var e := InputEventKey.new(); e.physical_keycode = k; e.pressed = pulsada; e.echo = eco; return e

func _toque(i: int, pos: Vector2, pulsado: bool) -> InputEventScreenTouch:
	var e := InputEventScreenTouch.new(); e.index = i; e.position = pos; e.pressed = pulsado; return e

func _arrastre(i: int, pos: Vector2, rel: Vector2) -> InputEventScreenDrag:
	var e := InputEventScreenDrag.new(); e.index = i; e.position = pos; e.relative = rel; return e

## Simula `seg` segundos de fotogramas con duración dt; devuelve la lista de acciones ocurridas.
func _correr(v: VigilanteCalidad, dt: float, seg: float, base: int) -> Array:
	var acc: Array = []
	for i in int(seg / dt):
		var a := v.registrar(dt, base)
		if a != "": acc.append(a)
	return acc

func _init() -> void:
	# ---------------- Entrada: acciones desde datos
	Entrada.preparada = false
	Entrada.preparar()
	for a in ["mover_arriba", "mover_abajo", "mover_izq", "mover_der", "subir", "bajar", "accion", "pausa"]:
		ok(InputMap.has_action(a) and InputMap.action_get_events(a).size() >= 1, "acción '%s' registrada con eventos" % a)
	var n_ev := InputMap.action_get_events("accion").size()
	Entrada.preparada = false; Entrada.preparar()
	ok(InputMap.action_get_events("accion").size() == n_ev, "preparar() es idempotente (no duplica eventos)")
	ok(Entrada.es(_tecla(KEY_ESCAPE), "pausa"), "Esc = acción pausa")
	ok(not Entrada.es(_tecla(KEY_ESCAPE, true, true), "pausa"), "la repetición de tecla (eco) no cuenta")
	ok(not Entrada.es(_tecla(KEY_ESCAPE, false), "pausa"), "soltar la tecla no cuenta")
	ok(not Entrada.es(_tecla(KEY_P), "pausa"), "otra tecla no dispara pausa")
	ok(Entrada.es(_tecla(KEY_SPACE), "accion"), "Espacio = acción")
	var jm := InputEventJoypadMotion.new(); jm.axis = JOY_AXIS_LEFT_Y; jm.axis_value = -1.0
	ok(InputMap.event_is_action(jm, "mover_arriba"), "mando: palanca izquierda arriba = mover_arriba")
	var jb := InputEventJoypadButton.new(); jb.button_index = JOY_BUTTON_A; jb.pressed = true
	ok(Entrada.es(jb, "accion"), "mando: botón A = acción")
	# mover(): combinación y límite
	Entrada.tactil_mover = Vector2.ZERO
	Input.action_press("mover_der"); Input.action_press("mover_arriba")
	var m := Entrada.mover()
	ok(m.x > 0.65 and m.y > 0.65 and absf(m.length() - 1.0) < 0.01, "mover(): la diagonal se normaliza a longitud 1 (%.2f, %.2f)" % [m.x, m.y])
	Input.action_release("mover_der"); Input.action_release("mover_arriba")
	ok(Entrada.mover() == Vector2.ZERO, "mover(): en reposo es cero")
	Entrada.tactil_mover = Vector2(0.5, 0.0)
	ok(is_equal_approx(Entrada.mover().x, 0.5), "mover(): suma el joystick táctil")
	Input.action_press("mover_der"); Entrada.tactil_mover = Vector2(1, 0)
	ok(Entrada.mover().length() <= 1.0001, "mover(): teclado + táctil nunca pasa de 1")
	Input.action_release("mover_der"); Entrada.tactil_mover = Vector2.ZERO
	Input.action_press("subir"); ok(Entrada.vertical() > 0.9, "vertical(): subir = +1"); Input.action_release("subir")
	Input.action_press("bajar"); ok(Entrada.vertical() < -0.9, "vertical(): bajar = -1"); Input.action_release("bajar")
	Input.action_press("subir"); Input.action_press("bajar"); ok(absf(Entrada.vertical()) < 0.01, "vertical(): subir y bajar a la vez se anulan")
	Input.action_release("subir"); Input.action_release("bajar")
	# tamaño táctil: 48 dp; Moto g54 ≈ 400 dpi, 2400x1080, vista 1280x720
	var t_moto := Entrada.toque_minimo(400.0, Vector2(2400, 1080), Vector2(1280, 720))
	ok(absf(t_moto - 80.0) < 0.5, "toque mínimo en un móvil de ~400 dpi = 80 unidades de vista (%.1f)" % t_moto)
	var t_pc := Entrada.toque_minimo(96.0, Vector2(1280, 720), Vector2(1280, 720))
	ok(absf(t_pc - 28.8) < 0.5, "toque mínimo en un PC de 96 dpi = 28.8 unidades (%.1f)" % t_pc)
	ok(Entrada.toque_minimo(0.0, Vector2(0, 0), Vector2(0, 0)) > 0.0 and is_finite(Entrada.toque_minimo(0.0, Vector2(0, 0), Vector2(0, 0))), "toque mínimo con datos inválidos sigue siendo finito y positivo")

	# ---------------- EntradaTactil
	var tt := EntradaTactil.new(0.42)
	var vs := Vector2(1280, 720)
	tt.procesar(_toque(0, Vector2(200, 400), true), vs)
	ok(tt.activo and tt.origen == Vector2(200, 400), "toque a la izquierda inicia el joystick")
	tt.procesar(_arrastre(0, Vector2(270, 400), Vector2(70, 0)), vs)
	ok(is_equal_approx(tt.mov.x, 1.0) and absf(tt.mov.y) < 0.001, "arrastre a la derecha del joystick = x +1")
	tt.procesar(_arrastre(0, Vector2(200, 330), Vector2(0, -70)), vs)
	ok(is_equal_approx(tt.mov.y, 1.0), "arrastre hacia arriba de la pantalla = adelante (+y)")
	tt.procesar(_arrastre(0, Vector2(900, 900), Vector2(5, 5)), vs)
	ok(tt.mov.length() <= 1.0001, "el joystick limita a longitud 1")
	var g := tt.procesar(_toque(1, Vector2(900, 300), true), vs)
	var g2 := tt.procesar(_arrastre(1, Vector2(910, 300), Vector2(10, 0)), vs)
	ok(g == Vector2.ZERO and g2 == Vector2(10, 0), "segundo dedo a la derecha mira y devuelve el desplazamiento")
	var g3 := tt.procesar(_arrastre(0, Vector2(210, 400), Vector2(10, 0)), vs)
	ok(g3 == Vector2.ZERO, "el dedo del joystick nunca gira la cámara")
	tt.procesar(_toque(0, Vector2(210, 400), false), vs)
	ok(not tt.activo and tt.mov == Vector2.ZERO, "soltar el dedo del joystick lo reinicia")
	g3 = tt.procesar(_arrastre(1, Vector2(920, 300), Vector2(10, 0)), vs)
	ok(g3 == Vector2(10, 0), "mirar sigue activo tras soltar el joystick")
	tt.reiniciar()
	var tt2 := EntradaTactil.new(0.45)
	tt2.procesar(_toque(0, Vector2(100, 100), true), vs, [Rect2(50, 50, 100, 100)])
	ok(not tt2.activo, "un toque dentro de una zona excluida (botón) no inicia el joystick")
	tt2.procesar(_toque(2, Vector2(100, 300), true), vs); tt2.procesar(_toque(3, Vector2(120, 320), true), vs)
	var primero := tt2.origen
	ok(tt2.activo and primero == Vector2(100, 300), "un segundo dedo en la zona izquierda no roba el joystick")
	tt2.procesar(_toque(9, Vector2(5, 5), false), vs)
	ok(tt2.activo, "soltar un dedo desconocido no afecta")

	# ---------------- VigilanteCalidad
	var cfg := Datos.seccion("calidad", "vigilante")
	ok(not cfg.is_empty() and float(cfg["fps_objetivo"]) == 30.0, "el vigilante lee sus parámetros de datos/calidad.json")
	var v := VigilanteCalidad.new(cfg); v.escala_min = 0.6
	ok(_correr(v, 1.0 / 60.0, 20.0, 2).is_empty() and v.escala == 1.0, "a 60 FPS (por encima del objetivo, sin margen para subir) no cambia nada")
	var a1 := _correr(v, 1.0 / 20.0, 12.0, 2)
	ok(a1 == ["baja_escala"] and is_equal_approx(v.escala, 0.9), "a 20 FPS durante 2 ventanas baja la escala un paso: %s" % [a1])
	var a2 := _correr(v, 1.0 / 20.0, 60.0, 2)
	ok(is_equal_approx(v.escala, 0.6), "sigue bajando hasta el mínimo de escala (0.6), sin pasarse: %.2f" % v.escala)
	ok(v.recorte == 2 and "baja_nivel" in a2, "agotada la escala, recorta niveles de efectos (recorte %d)" % v.recorte)
	var a3 := _correr(v, 1.0 / 20.0, 60.0, 2)
	ok(a3.is_empty() and v.recorte == 2 and v.escala >= 0.599, "en el piso no sigue recortando: no hay nada más que bajar")
	var vb := VigilanteCalidad.new(cfg); vb.escala_min = 0.6
	_correr(vb, 1.0 / 20.0, 80.0, 0)
	ok(vb.recorte == 0 and is_equal_approx(vb.escala, 0.6), "con nivel base 0 no se recorta por debajo de 0 (solo escala)")
	# subir con histéresis
	var s1 := _correr(v, 1.0 / 100.0, 10.0, 2)
	ok(s1.is_empty(), "10 s buenos no bastan para subir (histéresis de 7 ventanas)")
	var s2 := _correr(v, 1.0 / 100.0, 60.0, 2)
	ok(s2.size() >= 2 and s2[0] == "sube_nivel", "tras un rato estable sube primero el nivel de efectos: %s" % [s2.slice(0, 3)])
	_correr(v, 1.0 / 100.0, 200.0, 2)
	ok(v.recorte == 0 and is_equal_approx(v.escala, 1.0), "y al final recupera toda la resolución (escala %.2f, recorte %d)" % [v.escala, v.recorte])
	# zona intermedia: no oscila
	var vz := VigilanteCalidad.new(cfg)
	ok(_correr(vz, 1.0 / 32.0, 120.0, 2).is_empty(), "a 32 FPS (zona intermedia) no hace nada en 2 minutos")
	# robustez
	var vr := VigilanteCalidad.new(cfg)
	ok(vr.registrar(5.0, 2) == "" and vr.registrar(-1.0, 2) == "" and vr.registrar(NAN, 2) == "" and vr.registrar(0.0, 2) == "", "fotogramas inválidos o de carga (>1 s) se ignoran")
	_correr(vr, 1.0 / 20.0, 2.5, 2)
	vr.registrar(3.0, 2)  # un tirón de carga a mitad de ventana no debe contar
	ok(vr.escala == 1.0, "un tirón de 3 s por carga de escena no dispara la degradación")
	vr.reiniciar(); ok(vr.escala == 1.0 and vr.recorte == 0, "reiniciar() devuelve el estado inicial")

	# ---------------- Calidad: perfiles como datos
	Ajustes.cargar()      # la primera lectura de nivel() carga el archivo de ajustes y pisaría la calidad que fija la prueba
	var viejo := {"baja": 0.35, "media": 0.7, "alta": 1.0}
	var cal0 := Ajustes.calidad
	Calidad.vigilante = null
	for k in viejo:
		Ajustes.calidad = k; Calidad.reiniciar()
		ok(is_equal_approx(Ajustes.factor_particulas(), viejo[k]), "perfil %s: partículas ×%.2f (igual que antes de pasar a datos)" % [k, viejo[k]])
	Ajustes.calidad = "baja"
	ok(is_equal_approx(Ajustes.paso_modelado(false), 0.22) and is_equal_approx(Ajustes.paso_modelado(true), 0.28), "perfil baja: paso de modelado 0.22/0.28 igual que antes")
	Ajustes.calidad = "alta"
	ok(is_equal_approx(Ajustes.paso_modelado(false), 0.14) and is_equal_approx(Ajustes.paso_modelado(true), 0.2), "perfil alta: paso de modelado 0.14/0.2 igual que antes")
	ok(int(Calidad.perfil(2)["msaa"]) == 2 and int(Calidad.perfil(0)["hz_animacion"]) == 30 and int(Calidad.perfil(2)["hz_animacion"]) == 60, "alta tiene MSAA 2x; baja anima a 30 Hz")
	ok(int(Calidad.perfil(-5)["nivel"]) == 0 and int(Calidad.perfil(99)["nivel"]) == 2, "perfil() con nivel fuera de rango se acota")
	# nivel efectivo y recorte
	Ajustes.calidad = "auto"; Calidad.vigilante = null; Calidad._asegurar()
	var base := Ajustes.nivel()
	Calidad.vigilante.recorte = 1
	ok(Calidad.nivel() == maxi(base - 1, 0), "en modo auto el recorte baja el nivel efectivo (base %d)" % base)
	Ajustes.calidad = "alta"
	ok(Calidad.nivel() == 2, "con calidad fija el recorte automático NO se aplica")
	# escala de render sobre un viewport real
	var vp: Viewport = root
	Ajustes.calidad = "auto"; Calidad.vigilante.escala = 0.8; Calidad.vigilante.recorte = 0
	Calidad.aplicar(vp)
	ok(is_equal_approx(vp.scaling_3d_scale, 0.8) and vp.scaling_3d_mode == Viewport.SCALING_3D_MODE_BILINEAR, "aplicar(): la escala 3D del viewport pasa a 0.8 (bilineal)")
	Ajustes.calidad = "media"; Calidad.aplicar(vp)
	ok(is_equal_approx(vp.scaling_3d_scale, 1.0), "con calidad fija la escala vuelve a 1.0")
	Calidad.reiniciar(); Calidad.vigilante = null
	Ajustes.calidad = cal0; vp.scaling_3d_scale = 1.0
	# evento de calidad: constante existe
	ok(Eventos.CALIDAD_CAMBIADA == "calidad_cambiada", "el evento calidad_cambiada existe")
	# datos
	ok(Datos.validar_todo().is_empty(), "todos los catálogos (incluidos controles y calidad) cumplen su esquema")
	print("Fallos: ", fallos)
	quit(1 if fallos > 0 else 0)
