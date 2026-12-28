extends CanvasLayer
## Consola de pruebas persistente entre escenas. No forma parte del progreso normal.
## El acceso es una barrera de comodidad para pruebas locales, NO un sistema de seguridad:
## la clave y el código cliente pueden inspeccionarse en una compilación distribuida.

const CLAVE_SHA256 := "bb2a04e8cf51cad8a5e7b8411bb39100532ae0d529b0156cea9612d158992c5b"
const MAX_LINEAS := 80

var desbloqueada := false
var lineas_salida := 0
var panel: PanelContainer
var boton: Button
var zona_acceso: VBoxContainer
var zona_consola: VBoxContainer
var entrada_clave: LineEdit
var entrada_comando: LineEdit
var salida: RichTextLabel
var aviso: Label

static func herramientas_habilitadas() -> bool:
	# La consola es una herramienta de desarrollo; no aparece por defecto en builds de distribución.
	return OS.is_debug_build() or OS.get_environment("ECOS_ADMIN_TOOLS") == "1"

func _ready() -> void:
	if not herramientas_habilitadas():
		visible = false
		process_mode = Node.PROCESS_MODE_DISABLED
		set_process(false)
		set_process_unhandled_input(false)
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	_crear_interfaz()
	set_process_unhandled_input(true)

func _crear_interfaz() -> void:
	boton = Button.new()
	boton.text = "🔒 Admin"
	boton.tooltip_text = "Abrir herramientas de pruebas"
	boton.custom_minimum_size = Vector2(92, 38)
	boton.anchor_left = 1.0
	boton.anchor_top = 1.0
	boton.anchor_right = 1.0
	boton.anchor_bottom = 1.0
	# Franja libre justo encima de los controles de acción inferiores de la célula.
	boton.offset_left = -108.0
	boton.offset_right = -12.0
	boton.offset_top = -224.0
	boton.offset_bottom = -184.0
	boton.pressed.connect(_alternar_panel)
	add_child(boton)

	panel = PanelContainer.new()
	panel.visible = false
	panel.anchor_left = 0.5
	panel.anchor_top = 0.5
	panel.anchor_right = 0.5
	panel.anchor_bottom = 0.5
	panel.offset_left = -190.0
	panel.offset_top = -205.0
	panel.offset_right = 190.0
	panel.offset_bottom = 205.0
	panel.custom_minimum_size = Vector2(340, 360)
	panel.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(panel)

	var margen := MarginContainer.new()
	margen.add_theme_constant_override("margin_left", 12)
	margen.add_theme_constant_override("margin_right", 12)
	margen.add_theme_constant_override("margin_top", 10)
	margen.add_theme_constant_override("margin_bottom", 10)
	panel.add_child(margen)

	var raiz := VBoxContainer.new()
	raiz.add_theme_constant_override("separation", 8)
	margen.add_child(raiz)
	var titulo := Label.new()
	titulo.text = "ECOS DEL COSMOS · HERRAMIENTAS"
	titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	raiz.add_child(titulo)

	zona_acceso = VBoxContainer.new()
	zona_acceso.add_theme_constant_override("separation", 8)
	raiz.add_child(zona_acceso)
	var explicacion := Label.new()
	explicacion.text = "Introduce la clave de pruebas para activar la consola durante esta sesión."
	explicacion.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	zona_acceso.add_child(explicacion)
	entrada_clave = LineEdit.new()
	entrada_clave.placeholder_text = "Clave de acceso"
	entrada_clave.secret = true
	entrada_clave.text_submitted.connect(_validar_clave)
	zona_acceso.add_child(entrada_clave)
	var validar := Button.new()
	validar.text = "Desbloquear modo administrador"
	validar.pressed.connect(func(): _validar_clave(entrada_clave.text))
	zona_acceso.add_child(validar)
	aviso = Label.new()
	aviso.text = "El modo no modifica partidas hasta ejecutar un comando."
	aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	zona_acceso.add_child(aviso)

	zona_consola = VBoxContainer.new()
	zona_consola.visible = false
	zona_consola.size_flags_vertical = Control.SIZE_EXPAND_FILL
	zona_consola.add_theme_constant_override("separation", 6)
	raiz.add_child(zona_consola)
	var nota := Label.new()
	nota.text = "Comandos locales de prueba · escribe ayuda para verlos."
	nota.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	zona_consola.add_child(nota)
	salida = RichTextLabel.new()
	salida.bbcode_enabled = true
	salida.scroll_following = true
	salida.size_flags_vertical = Control.SIZE_EXPAND_FILL
	salida.custom_minimum_size = Vector2(0, 190)
	zona_consola.add_child(salida)
	entrada_comando = LineEdit.new()
	entrada_comando.placeholder_text = "Ej. adn 500"
	entrada_comando.text_submitted.connect(_ejecutar_texto)
	zona_consola.add_child(entrada_comando)
	var fila := HBoxContainer.new()
	zona_consola.add_child(fila)
	var ejecutar := Button.new()
	ejecutar.text = "Ejecutar"
	ejecutar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ejecutar.pressed.connect(func(): _ejecutar_texto(entrada_comando.text))
	fila.add_child(ejecutar)
	var bloquear := Button.new()
	bloquear.text = "Bloquear"
	bloquear.pressed.connect(_bloquear)
	fila.add_child(bloquear)
	_anotar("Consola preparada. No se ejecutan trucos automáticamente.")

func _process(_delta: float) -> void:
	boton.visible = not get_tree().get_nodes_in_group("admin_objetivo").is_empty()
	if not boton.visible and panel.visible:
		panel.visible = false

func _unhandled_input(ev: InputEvent) -> void:
	if Entrada.es(ev, "admin_consola"):
		_alternar_panel()
		get_viewport().set_input_as_handled()
	elif panel.visible and Entrada.es(ev, "atras"):
		panel.visible = false
		get_viewport().set_input_as_handled()

func _alternar_panel() -> void:
	panel.visible = not panel.visible
	if panel.visible:
		if desbloqueada: entrada_comando.grab_focus()
		else: entrada_clave.grab_focus()

func _validar_clave(valor: String) -> void:
	if valor.strip_edges().sha256_text() != CLAVE_SHA256:
		aviso.text = "Clave incorrecta."
		entrada_clave.clear()
		return
	desbloqueada = true
	Partida.modo_pruebas = true
	zona_acceso.visible = false
	zona_consola.visible = true
	boton.text = "⚙ Consola"
	_anotar("Modo administrador activado. Guardado normal BLOQUEADO hasta cerrar el juego para proteger tus partidas.")
	entrada_comando.grab_focus()

func _bloquear() -> void:
	desbloqueada = false
	zona_consola.visible = false
	zona_acceso.visible = true
	entrada_clave.clear()
	boton.text = "🔒 Admin"
	_anotar("Consola bloqueada. El modo de pruebas y el bloqueo de guardado siguen activos hasta cerrar el juego.")

func _ejecutar_texto(texto: String) -> void:
	var limpio := texto.strip_edges()
	entrada_comando.clear()
	if limpio.is_empty(): return
	_anotar("[color=khaki]> %s[/color]" % limpio)
	var partes := limpio.split(" ", false)
	var comando := str(partes[0]).to_lower()
	var args: Array = []
	for i in range(1, partes.size()): args.append(str(partes[i]))
	if comando == "ayuda":
		_anotar("ayuda · estado · etapas · llenar_quimica · adn [cantidad] · membrana [0-100] · dividir · desbloquear_evolucion · evolucionar [parte] · pulsos · fase [0-5] · omitir_cinematica")
		_anotar("Los comandos solo funcionan si la escena activa implementa esa herramienta. Las etapas futuras no jugables no se pueden abrir.")
		return
	if comando == "etapas":
		for etapa in Etapas.LISTA:
			_anotar("%s — %s" % [etapa["id"], etapa["estado"]])
		return
	var objetivo := _objetivo_activo()
	if objetivo == null:
		_anotar("[color=orange]No hay una escena compatible activa.[/color]")
		return
	if comando == "estado":
		if objetivo.has_method("admin_estado"):
			_anotar(str(objetivo.call("admin_estado")))
		else: _anotar("La escena activa no ofrece estado de administrador.")
		return
	if not objetivo.has_method("admin_ejecutar"):
		_anotar("La escena activa no admite comandos.")
		return
	var resultado: Variant = objetivo.call("admin_ejecutar", comando, args)
	_anotar(str(resultado))
	if comando in ["dividir", "omitir_cinematica", "fase"]:
		panel.visible = false

func _objetivo_activo() -> Node:
	var nodos := get_tree().get_nodes_in_group("admin_objetivo")
	for i in range(nodos.size() - 1, -1, -1):
		if is_instance_valid(nodos[i]) and nodos[i].is_inside_tree():
			return nodos[i]
	return null

func _anotar(mensaje: String) -> void:
	if not is_instance_valid(salida): return
	salida.append_text(mensaje + "\n")
	lineas_salida += 1
	if lineas_salida > MAX_LINEAS:
		salida.clear()
		lineas_salida = 1
		salida.append_text("Historial limpiado para limitar memoria.\n")
