extends Node

# Entrada 015 — Ciclo dia/noche y supervivencia basica.
#
# * El tiempo avanza por planeta (duracion de dia propia): cambian el Sol, la luz ambiente,
#   el color del cielo y la potencia de tu lampara.
# * Oxigeno / energia / salud. La atmosfera sale del perfil del planeta (data/perfiles_planetarios.json).
# * Un REFUGIO (al menos 2 paredes y 1 techo a menos de 5 m) repone oxigeno y energia: aqui la
#   construccion modular tiene una funcion de juego real.
# * Z duerme en un refugio durante la noche. F3 activa/desactiva la supervivencia (util para probar).

var id_modulo: String = "ciclo"
var host = null

var hora: float = 0.33
var dia: int = 1
var duracion_dia: float = 300.0
var supervivencia_activa: bool = true

var oxigeno: float = 100.0
var oxigeno_max: float = 100.0
var energia: float = 100.0
var salud: float = 100.0

var respirable: bool = true
var toxico: bool = false
var estres_termico: float = 0.0
var refugio: bool = false
var nivel_refugio: int = 0
var nombre_refugio_actual: String = "ninguno"
var regeneracion_refugio: float = 0.0
var proteccion_termica_refugio: float = 0.0
var refugio_sella_oxigeno: bool = false
var gracia_atmosfera: float = 0.0
var temporizador_refugio: float = 0.0
var temporizador_ui: float = 0.0
var elevacion_sol: float = 1.0

var panel: PanelContainer = null
var etiqueta_info: Label = null
var barra_oxigeno: ProgressBar = null
var barra_energia: ProgressBar = null
var barra_salud: ProgressBar = null


func iniciar(h) -> void:
	host = h
	crear_interfaz()


func crear_interfaz() -> void:
	var capa: CanvasLayer = host.get("capa_ui")
	panel = PanelContainer.new()
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.anchor_left = 0.0
	panel.anchor_right = 0.0
	panel.anchor_top = 1.0
	panel.anchor_bottom = 1.0
	panel.offset_left = 14.0
	panel.offset_right = 14.0
	panel.offset_top = -14.0
	panel.offset_bottom = -14.0
	panel.grow_horizontal = Control.GROW_DIRECTION_END
	panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	var columna := VBoxContainer.new()
	columna.add_theme_constant_override("separation", 3)
	panel.add_child(columna)
	etiqueta_info = Label.new()
	etiqueta_info.add_theme_font_size_override("font_size", 13)
	columna.add_child(etiqueta_info)
	barra_oxigeno = crear_fila(columna, "Oxígeno", Color(0.45, 0.8, 1.0))
	barra_energia = crear_fila(columna, "Energía", Color(1.0, 0.85, 0.35))
	barra_salud = crear_fila(columna, "Salud", Color(1.0, 0.45, 0.45))
	capa.add_child(panel)


func crear_fila(padre: VBoxContainer, titulo: String, color: Color) -> ProgressBar:
	var fila := HBoxContainer.new()
	var etiqueta := Label.new()
	etiqueta.text = titulo
	etiqueta.custom_minimum_size = Vector2(70.0, 0.0)
	etiqueta.add_theme_font_size_override("font_size", 12)
	fila.add_child(etiqueta)
	var barra := ProgressBar.new()
	barra.custom_minimum_size = Vector2(160.0, 14.0)
	barra.min_value = 0.0
	barra.max_value = 100.0
	barra.value = 100.0
	barra.show_percentage = false
	barra.modulate = color
	fila.add_child(barra)
	padre.add_child(fila)
	return barra


func on_evento(nombre_evento: String, _datos: Dictionary) -> void:
	if nombre_evento == "planeta_generado":
		configurar_planeta()
	elif nombre_evento in ["pieza_colocada", "pieza_desmontada"]:
		refugio = calcular_refugio()


func configurar_planeta() -> void:
	var perfil: Dictionary = host.get("perfil_actual")
	var semilla: int = int(perfil.get("semilla", 0))
	duracion_dia = 240.0 + float(posmod(semilla, 7)) * 30.0
	var o2: float = 0.0
	var so2: float = 0.0
	var gases: Array = perfil.get("gases", [])
	for gas_var in gases:
		if gas_var is Dictionary:
			var gas: Dictionary = gas_var
			var id_gas: String = str(gas.get("id", ""))
			if id_gas == "oxigeno":
				o2 = float(gas.get("proporcion_relativa", 0.0))
			elif id_gas == "dioxido_azufre":
				so2 = float(gas.get("proporcion_relativa", 0.0))
	respirable = o2 >= 15.0 and so2 < 10.0
	toxico = so2 >= 10.0
	var temperatura: float = float(perfil.get("temperatura", 0.0))
	estres_termico = maxf(0.0, absf(temperatura - 0.1) - 0.45)
	# Breve margen de adaptación al entrar en una atmósfera hostil durante las pruebas.
	# No sustituye un traje ni un refugio sellado.
	gracia_atmosfera = 12.0 if not respirable else 0.0
	refugio = false
	nivel_refugio = 0
	nombre_refugio_actual = "ninguno"
	regeneracion_refugio = 0.0
	proteccion_termica_refugio = 0.0
	refugio_sella_oxigeno = false
	temporizador_refugio = 0.0
	recalcular()
	print("CICLO: dia de ", int(duracion_dia), " s | O2 ", o2, "% | respirable: ", respirable, " | toxico: ", toxico, " | estres termico: ", snappedf(estres_termico, 0.01), " | gracia atmosfera: ", gracia_atmosfera, " s")
	var texto_atm: String = "respirable" if respirable else ("TÓXICA: usa un refugio" if toxico else "sin oxígeno suficiente: usa un refugio")
	host.call("aviso", "Atmósfera de " + str(perfil.get("nombre", "este mundo")) + ": " + texto_atm, 5.0)


func recalcular() -> void:
	oxigeno_max = 100.0 * (1.0 + float(host.call("bonus", "oxigeno_max")))
	oxigeno = minf(oxigeno, oxigeno_max)


func mult_velocidad() -> float:
	if not supervivencia_activa:
		return 1.0
	if energia <= 0.0:
		return 0.5
	if energia < 15.0:
		return 0.75
	return 1.0


func procesar_tecla(evento) -> bool:
	var codigo: int = evento.keycode
	if codigo == KEY_F3:
		supervivencia_activa = not supervivencia_activa
		host.call("aviso", "Supervivencia " + ("ACTIVADA" if supervivencia_activa else "DESACTIVADA (modo prueba)"), 3.0)
		return true
	if codigo == KEY_Z:
		dormir()
		return true
	return false


func dormir() -> void:
	if not refugio:
		host.call("aviso", "Para dormir necesitas un refugio cerca. Puedes empezar con un cobertizo de ramas (B + 6; requiere ramas y fibra).", 4.5)
		return
	if elevacion_sol > 0.2:
		host.call("aviso", "Todavía hay luz: solo puedes dormir de noche.", 3.0)
		return
	hora = 0.27
	dia += 1
	energia = 100.0
	var nota_oxigeno: String = ""
	if respirable or refugio_sella_oxigeno:
		oxigeno = oxigeno_max
	else:
		nota_oxigeno = " El refugio no sella la atmósfera, así que el oxígeno no se repone."
	var curacion: float = 8.0 + float(nivel_refugio) * 8.0
	salud = minf(100.0, salud + curacion)
	host.call("aviso", "Descansas en " + nombre_refugio_actual + ". Amanece el día " + str(dia) + "." + nota_oxigeno, 6.0)
	host.call("marcar_progreso_sucio")


func calcular_refugio() -> bool:
	# Primero se consultan las cuatro estructuras del módulo nuevo.
	# El sistema antiguo de paredes + techo queda como compatibilidad.
	var modulo_refugios: Variant = host.get("m_refugios")
	if modulo_refugios != null and is_instance_valid(modulo_refugios) and modulo_refugios.has_method("evaluar_refugio_jugador"):
		var evaluacion: Variant = modulo_refugios.call("evaluar_refugio_jugador")
		if evaluacion is Dictionary and not (evaluacion as Dictionary).is_empty():
			var datos: Dictionary = evaluacion
			nivel_refugio = int(datos.get("nivel", 1))
			nombre_refugio_actual = str(datos.get("nombre", "Refugio"))
			regeneracion_refugio = maxf(0.0, float(datos.get("regeneracion", 0.35)))
			proteccion_termica_refugio = clampf(float(datos.get("proteccion_termica", 0.0)), 0.0, 0.95)
			refugio_sella_oxigeno = bool(datos.get("sella_oxigeno", false))
			return true

	# Estructuras tradicionales hechas con piezas básicas siguen dando protección modesta.
	var jugador_nodo: Node3D = host.get("jugador")
	if jugador_nodo == null:
		nivel_refugio = 0
		nombre_refugio_actual = "ninguno"
		regeneracion_refugio = 0.0
		proteccion_termica_refugio = 0.0
		refugio_sella_oxigeno = false
		return false
	var jug: Vector3 = jugador_nodo.global_position
	var piezas: Array = host.get("edificaciones_planeta")
	var paredes: int = 0
	var techos: int = 0
	for pieza_var in piezas:
		if not (pieza_var is Dictionary):
			continue
		var pieza: Dictionary = pieza_var
		var px: float = float(pieza.get("x", 0.0))
		var pz: float = float(pieza.get("z", 0.0))
		if Vector2(px - jug.x, pz - jug.z).length() > 5.0:
			continue
		var tipo: String = str(pieza.get("tipo", ""))
		if tipo == "pared":
			paredes += 1
		elif tipo == "techo" and float(pieza.get("y", 0.0)) > jug.y + 0.5:
			techos += 1
	var refugio_tradicional: bool = paredes >= 2 and techos >= 1
	nivel_refugio = 1 if refugio_tradicional else 0
	nombre_refugio_actual = "Refugio construido" if refugio_tradicional else "ninguno"
	regeneracion_refugio = 0.35 if refugio_tradicional else 0.0
	proteccion_termica_refugio = 0.18 if refugio_tradicional else 0.0
	refugio_sella_oxigeno = false
	return refugio_tradicional


func _process(delta: float) -> void:
	if host == null:
		return
	hora += delta / maxf(30.0, duracion_dia)
	if hora >= 1.0:
		hora -= 1.0
		dia += 1
	actualizar_luces()

	temporizador_refugio -= delta
	if temporizador_refugio <= 0.0:
		temporizador_refugio = 0.5
		refugio = calcular_refugio()

	if supervivencia_activa:
		if gracia_atmosfera > 0.0:
			gracia_atmosfera = maxf(0.0, gracia_atmosfera - delta)
		actualizar_supervivencia(delta)

	temporizador_ui -= delta
	if temporizador_ui <= 0.0:
		temporizador_ui = 0.2
		actualizar_ui()


func actualizar_luces() -> void:
	var angulo: float = (hora - 0.25) * TAU
	elevacion_sol = sin(angulo)
	var luz_dia: float = clampf(elevacion_sol * 1.6 + 0.15, 0.0, 1.0)
	var sol: DirectionalLight3D = host.get("sol_luz")
	if sol != null:
		sol.light_energy = clampf(elevacion_sol * 2.0, 0.0, 1.0) * 1.05
		sol.rotation_degrees = Vector3(-(12.0 + 66.0 * clampf(elevacion_sol, 0.0, 1.0)), cos(angulo) * 70.0 - 32.0, 0.0)
	var entorno: Environment = host.get("entorno")
	if entorno != null:
		entorno.ambient_light_energy = lerpf(0.24, 0.72, luz_dia)
		entorno.ambient_light_color = Color("#6d82b5").lerp(Color("#b7c5d4"), luz_dia)
		var cielo: Color = Color("#05070d").lerp(Color("#17212e"), luz_dia)
		var crepusculo: float = clampf(1.0 - absf(elevacion_sol) * 4.0, 0.0, 1.0)
		entorno.background_color = cielo.lerp(Color("#7a4a3a"), crepusculo * 0.35)
	var lampara: OmniLight3D = host.get("luz_jugador")
	if lampara != null:
		var extra: float = float(host.call("bonus", "luz"))
		lampara.light_energy = lerpf(1.5, 0.65, luz_dia) * (1.0 + extra)
		lampara.omni_range = lerpf(11.0, 9.0, luz_dia) * (1.0 + extra * 0.3)


func actualizar_supervivencia(delta: float) -> void:
	var moviendo: bool = false
	if not bool(host.call("entrada_bloqueada")):
		moviendo = Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_D)
	var corriendo: bool = moviendo and Input.is_key_pressed(KEY_SHIFT)

	# Oxigeno: solamente una atmosfera respirable o un modulo sellado lo repone.
	if respirable or (refugio and refugio_sella_oxigeno):
		oxigeno = minf(oxigeno_max, oxigeno + 8.0 * delta)
	elif gracia_atmosfera <= 0.0:
		var gasto: float = 1.0 if toxico else 0.55
		gasto = maxf(0.0, gasto - float(host.call("bonus", "oxigeno_regen")) * 2.0)
		oxigeno = maxf(0.0, oxigeno - gasto * delta)

	# Energia: un buen refugio acelera el descanso sin hacer gratis la supervivencia exterior.
	if refugio:
		energia = minf(100.0, energia + maxf(0.15, regeneracion_refugio) * delta)
	else:
		var gasto_e: float = 0.12 + (0.8 if corriendo else 0.0)
		gasto_e = maxf(0.02, gasto_e - float(host.call("bonus", "energia_regen")))
		energia = maxf(0.0, energia - gasto_e * delta)

	# Salud
	var dano: float = 0.0
	if oxigeno <= 0.0 and gracia_atmosfera <= 0.0:
		dano += 2.0
	if estres_termico > 0.0:
		var resistencia: float = clampf(float(host.call("bonus", "resistencia_termica")), 0.0, 0.9)
		var proteccion_total: float = maxf(resistencia, proteccion_termica_refugio if refugio else 0.0)
		dano += estres_termico * 1.2 * (1.0 - proteccion_total)
	if energia <= 0.0:
		dano += 0.3
	if dano > 0.0:
		salud -= dano * delta
	elif oxigeno > 30.0 and energia > 20.0:
		salud = minf(100.0, salud + 0.6 * delta)
	if salud <= 0.0:
		colapso()


func herir(cantidad: float, motivo: String = "desconocido") -> void:
	if not supervivencia_activa or cantidad <= 0.0:
		return
	salud = maxf(0.0, salud - cantidad)
	host.call("aviso", "Daño recibido (" + motivo + "): -" + str(snappedf(cantidad, 0.1)) + " salud.", 3.0)
	host.call("marcar_progreso_sucio")
	if salud <= 0.0:
		colapso()


func colapso() -> void:
	var jugador_nodo: CharacterBody3D = host.get("jugador")
	var seguro: Vector3 = host.get("posicion_segura")
	if jugador_nodo != null:
		jugador_nodo.global_position = seguro
		jugador_nodo.velocity = Vector3.ZERO
	oxigeno = oxigeno_max * 0.6
	energia = 50.0
	salud = 50.0
	host.call("aviso", "Pierdes el conocimiento y despiertas en la zona de inicio. (Consejo: construye un refugio o pulsa F3 para desactivar la supervivencia)", 7.0)


func actualizar_ui() -> void:
	if etiqueta_info == null:
		return
	var horas: float = hora * 24.0
	var hh: int = int(horas)
	var mm: int = int((horas - float(hh)) * 60.0)
	var atm: String = "respirable" if respirable else ("TÓXICA" if toxico else "sin O2")
	var estado_refugio: String = nombre_refugio_actual + " (N" + str(nivel_refugio) + ")" if refugio else "ninguno"
	if refugio and refugio_sella_oxigeno:
		estado_refugio += " sellado"
	var grace_text: String = " | margen O2 " + str(int(ceil(gracia_atmosfera))) + "s" if gracia_atmosfera > 0.0 and not respirable else ""
	etiqueta_info.text = "Día %d  %02d:%02d | %s | Refugio: %s%s%s" % [dia, hh, mm, atm, estado_refugio, grace_text, " | SUPERVIVENCIA OFF (F3)" if not supervivencia_activa else ""]
	barra_oxigeno.max_value = oxigeno_max
	barra_oxigeno.value = oxigeno
	barra_energia.value = energia
	barra_salud.value = salud


func serializar() -> Dictionary:
	return {
		"hora": hora, "dia": dia, "oxigeno": oxigeno, "energia": energia, "salud": salud,
		"activa": supervivencia_activa
	}


func restaurar(datos: Dictionary) -> void:
	hora = float(datos.get("hora", 0.33))
	dia = int(datos.get("dia", 1))
	oxigeno = float(datos.get("oxigeno", 100.0))
	energia = float(datos.get("energia", 100.0))
	salud = clampf(float(datos.get("salud", 100.0)), 10.0, 100.0)
	supervivencia_activa = bool(datos.get("activa", true))


func texto_depuracion() -> String:
	return "ciclo: hora " + str(snappedf(hora * 24.0, 0.1)) + " | sol " + str(snappedf(elevacion_sol, 0.01)) + " | O2 " + str(int(oxigeno)) + " | E " + str(int(energia)) + " | S " + str(int(salud)) + " | refugio " + str(refugio)
