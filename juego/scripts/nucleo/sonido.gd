class_name Sonido
extends RefCounted
## Audio del juego: buses, mezcla, efectos, ambiente por hábitat y música. Puerta única de sonido para las escenas.
##   Sonido.efecto("comer")            sonido corto (receta de datos/sonidos.json, o archivo)
##   Sonido.ambiente("poza_termal")    paisaje sonoro continuo del hábitat (se genera en segundo plano y entra en fundido)
##   Sonido.musica("ambiente_origen")  tema en bucle; si ya suena el mismo no se reinicia (sigue entre escenas)
## Los sonidos sintetizados se generan con `Sintesis` (pura) al arrancar; el sonido no depende de _process de ninguna escena:
## un nodo propio (colgado de la raíz) lo mantiene vivo al cambiar de escena.
## Buses: Master (limitador) → Musica, Ambiente, Efectos, Interfaz. Volúmenes en Ajustes (maestro, musica, ambiente, efectos).

const BUSES := ["Musica", "Ambiente", "Efectos", "Interfaz"]
## Buses intermedios: sus ganancias controlan fundidos sin modificar reproductores activos.
const BUSES_VOZ := [
	"VozInterfaz01", "VozInterfaz02", "VozInterfaz03",
	"VozEfectos01", "VozEfectos02", "VozEfectos03", "VozEfectos04", "VozEfectos05"
]
const BUSES_CAPA := {
	"MusicaCapa": "Musica",
	"MusicaCinematica": "Musica",
	"BalizaEspacial": "Ambiente",
	"AmbienteA": "Ambiente",
	"AmbienteB": "Ambiente",
	"VozInterfaz01": "Interfaz",
	"VozInterfaz02": "Interfaz",
	"VozInterfaz03": "Interfaz",
	"VozEfectos01": "Efectos",
	"VozEfectos02": "Efectos",
	"VozEfectos03": "Efectos",
	"VozEfectos04": "Efectos",
	"VozEfectos05": "Efectos"
}
const BUS_MUSICA_CAPA := "MusicaCapa"
const BUSES_AMBIENTE_CAPAS := ["AmbienteA", "AmbienteB"]
const VOCES := 8
const MIN_REPETICION_MS := 35
const FUNDIDO_DB_S := 36.0     # velocidad de los fundidos
const SILENCIO_DB := -60.0

static var _nodo: Nodo = null
static var _recetas: Dictionary = {}              # efectos / ambientes / musica
static var _cache_efectos: Dictionary = {}        # id -> AudioStreamWAV | AudioStream
static var _cache_amb: Dictionary = {}            # habitat -> AudioStreamWAV (lo usa Nodo)
static var _ultimo_ms: Dictionary = {}
static var reproducidos := 0                       # para pruebas y diagnóstico
static var _atenuado := false

# ------------------------------------------------------------------ preparación
static func preparar_buses() -> void:
	if not Ajustes.cargado: Ajustes.cargar()
	# La topología se declara en default_bus_layout.tres antes de iniciar el hilo de audio.
	# Nunca crear buses dinámicamente: Godot 4.7.2 tiene una carrera en add_bus() bajo carga.
	for nombre in BUSES:
		var indice := AudioServer.get_bus_index(nombre)
		if indice == -1:
			push_error("Falta el bus de audio obligatorio '%s' en default_bus_layout.tres." % nombre)
			return
	for nombre in BUSES_CAPA:
		var indice := AudioServer.get_bus_index(nombre)
		if indice == -1:
			push_error("Falta el bus de audio obligatorio '%s' en default_bus_layout.tres." % nombre)
			return
		var destino := StringName(BUSES_CAPA[nombre])
		if AudioServer.get_bus_send(indice) != destino:
			push_error("El bus '%s' debe enviar a '%s'." % [nombre, destino])
			return
	if AudioServer.get_bus_effect_count(0) == 0:
		push_error("El bus Master no tiene el limitador declarado en default_bus_layout.tres.")
		return
	aplicar_volumen()

static func aplicar_volumen() -> void:
	_poner("Master", Ajustes.maestro)
	_poner("Musica", Ajustes.musica); _poner("Ambiente", Ajustes.ambiente)
	_poner("Efectos", Ajustes.efectos); _poner("Interfaz", Ajustes.efectos)

static func _poner(bus: String, lineal: float) -> void:
	var i := AudioServer.get_bus_index(bus)
	if i >= 0: AudioServer.set_bus_volume_db(i, linear_to_db(maxf(lineal, 0.0001)))

## Prepara el motor (recetas, nodo) y genera los efectos en segundo plano para que no haya tirones al sonar por primera vez.
static func preparar() -> void:
	preparar_buses()
	_cargar_recetas()
	_asegurar_nodo()
	if _nodo != null: _nodo.precargar_efectos()

static func _cargar_recetas() -> void:
	if not _recetas.is_empty(): return
	for sec in ["efectos", "ambientes", "musica"]:
		_recetas[sec] = Datos.seccion("sonidos", sec)

static func recetas(seccion: String) -> Dictionary:
	_cargar_recetas(); return _recetas.get(seccion, {})

static func _asegurar_nodo() -> void:
	if is_instance_valid(_nodo): return
	var arbol := Engine.get_main_loop() as SceneTree
	if arbol == null: return
	_nodo = Nodo.new(); _nodo.name = "Sonido"
	arbol.root.add_child.call_deferred(_nodo)

static func listo() -> bool: return is_instance_valid(_nodo) and _nodo.is_inside_tree()

# ------------------------------------------------------------------ interfaz para las escenas
## Reproduce un efecto. `db` lo sube o baja; `tono` cambia la altura (1 = original). false si no existe o se ignoró (rebote).
static func efecto(id: String, db: float = 0.0, tono: float = 1.0) -> bool:
	_cargar_recetas(); _asegurar_nodo()
	if not recetas("efectos").has(id):
		Registro.anotar("aviso", "sonido: no existe el efecto '%s'" % id); return false
	var ahora := Time.get_ticks_msec()
	if ahora - int(_ultimo_ms.get(id, -100000)) < MIN_REPETICION_MS: return false
	if not listo(): return false
	_ultimo_ms[id] = ahora
	return _nodo.tocar(id, db, tono)

## Paisaje sonoro del hábitat. "" lo apaga. Un hábitat sin receta usa «generico».
static func ambiente(habitat: String) -> void:
	_cargar_recetas(); _asegurar_nodo()
	if is_instance_valid(_nodo): _nodo.pedir_ambiente(habitat)
	else: _pendiente_amb = habitat
static var _pendiente_amb := ""

## Música en bucle. `db` = null usa el valor del catálogo. El mismo tema no se reinicia. "" la apaga.
static func musica(id: String, db: Variant = null) -> void:
	_cargar_recetas(); _asegurar_nodo()
	if is_instance_valid(_nodo): _nodo.pedir_musica(id, db)

## Baja la mezcla de ambiente y música (p. ej. con el menú de pausa abierto).
static func atenuar(si: bool) -> void:
	_atenuado = si
	if is_instance_valid(_nodo): _nodo.atenuar = si

## Silencia todo mientras la aplicación está en segundo plano (Android) y lo devuelve al volver.
static func segundo_plano(si: bool) -> void:
	var i := AudioServer.get_bus_index("Master")
	if i >= 0: AudioServer.set_bus_mute(i, si)

## Cierre total del subsistema de audio para apagar la aplicación o limpiar una prueba.
## No usar al cambiar de escena: la música y el ambiente deben persistir entre escenas.
static func liberar() -> void:
	if is_instance_valid(_nodo):
		_nodo.liberar_reproductores()
		_nodo.queue_free()
	_nodo = null
	_recetas.clear()
	_cache_efectos.clear()
	_cache_amb.clear()
	_ultimo_ms.clear()
	_pendiente_amb = ""
	_atenuado = false

static func estado() -> Dictionary:
	var e := {"nodo": listo(), "reproducidos": reproducidos, "atenuado": _atenuado, "ambiente": "", "ambiente_generando": "", "musica": "", "efectos_listos": _cache_efectos.size()}
	if is_instance_valid(_nodo):
		e["ambiente"] = _nodo.amb_actual; e["ambiente_generando"] = _nodo.amb_generando; e["musica"] = _nodo.mus_actual
	return e

## Genera (si no estaba) y devuelve el sonido de un efecto sintetizado. Se usa también para exportar muestras.
static func generar_efecto(id: String) -> AudioStream:
	if _cache_efectos.has(id): return _cache_efectos[id]
	var r: Dictionary = recetas("efectos").get(id, {})
	var w: AudioStream = null
	if r.has("archivo"): w = load(str(r["archivo"]))
	elif not r.is_empty(): w = a_wav(Sintesis.efecto(r, Sintesis.TASA_EFECTOS, _semilla(id)), Sintesis.TASA_EFECTOS, false)
	if w != null: _cache_efectos[id] = w
	return w

static func a_wav(m: PackedFloat32Array, tasa: int, bucle: bool) -> AudioStreamWAV:
	var w := AudioStreamWAV.new(); w.format = AudioStreamWAV.FORMAT_16_BITS; w.mix_rate = tasa; w.stereo = false
	w.data = Sintesis.a_pcm16(m)
	if bucle: w.loop_mode = AudioStreamWAV.LOOP_FORWARD; w.loop_begin = 0; w.loop_end = m.size()
	return w

static func _semilla(id: String) -> int: return absi(id.hash()) % 100000 + 1

## Callables estables para WorkerThreadPool: evitar lambdas de GDScript en tareas no ligadas a una escena.
static func _tarea_efecto(resultado: Array, receta: Dictionary, semilla: int) -> void:
	resultado[0] = Sintesis.efecto(receta, Sintesis.TASA_EFECTOS, semilla)

static func _tarea_ambiente(resultado: Array, receta: Dictionary, semilla: int) -> void:
	resultado[0] = Sintesis.ambiente(receta, Sintesis.TASA_AMBIENTE, semilla)

# ------------------------------------------------------------------ nodo que mantiene el sonido vivo entre escenas
class Nodo extends Node:
	var voces: Array[AudioStreamPlayer] = []
	var siguiente := 0
	var amb: Array[AudioStreamPlayer] = []        # dos reproductores para fundir de uno a otro
	var amb_idx := 0
	var amb_actual := ""
	var amb_pedido := ""
	var amb_generando := ""
	var _tarea := -1
	var _resultado: Array = [null]
	var mus: AudioStreamPlayer
	var mus_actual := ""
	var mus_db := -9.0
	var atenuar := false
	var _pre_tareas: Array = []
	var _precarga_iniciada := false
	var _pre_res: Array = []
	var _pre_ids: Array = []
	var _amb_db := -2.0

	func liberar_reproductores() -> void:
		for p in voces:
			if is_instance_valid(p):
				p.stop()
				p.stream = null
		for p in amb:
			if is_instance_valid(p):
				p.stop()
				p.stream = null
		if is_instance_valid(mus):
			mus.stop()
			mus.stream = null
		mus_actual = ""
		amb_actual = ""
		amb_generando = ""
		amb_pedido = ""

	func _init() -> void:      # los reproductores existen desde que se crea el nodo, aunque aún no esté en el árbol
		process_mode = Node.PROCESS_MODE_ALWAYS     # sigue sonando con el juego en pausa
		for i in Sonido.VOCES:
			var p := AudioStreamPlayer.new()
			# Cada voz conserva siempre su bus de ganancia individual; el bus enruta a UI o efectos.
			p.bus = StringName(Sonido.BUSES_VOZ[i])
			add_child(p)
			voces.append(p)
		# La ganancia inicial/fundidos vive en buses dedicados, nunca en volume_db de reproductores activos.
		var indice_musica := AudioServer.get_bus_index(Sonido.BUS_MUSICA_CAPA)
		if indice_musica >= 0: AudioServer.set_bus_volume_db(indice_musica, Sonido.SILENCIO_DB)
		for i in 2:
			var nombre_bus: String = Sonido.BUSES_AMBIENTE_CAPAS[i]
			var indice_bus := AudioServer.get_bus_index(nombre_bus)
			if indice_bus >= 0: AudioServer.set_bus_volume_db(indice_bus, Sonido.SILENCIO_DB)
			var p := AudioStreamPlayer.new()
			p.bus = StringName(nombre_bus)
			add_child(p)
			amb.append(p)
		mus = AudioStreamPlayer.new()
		mus.bus = StringName(Sonido.BUS_MUSICA_CAPA)
		add_child(mus)

	var _mus_pend: Array = []
	func _ready() -> void:
		if not _mus_pend.is_empty(): var m := _mus_pend; _mus_pend = []; pedir_musica(m[0], m[1])
		if Sonido._pendiente_amb != "": pedir_ambiente(Sonido._pendiente_amb); Sonido._pendiente_amb = ""
		elif amb_pedido != "": var h := amb_pedido; amb_pedido = ""; pedir_ambiente(h)

	func _exit_tree() -> void:      # no cerrar con hilos de síntesis a medias
		if _tarea != -1:
			WorkerThreadPool.wait_for_task_completion(_tarea)
			_tarea = -1
		for t in _pre_tareas:
			if t != -1:
				WorkerThreadPool.wait_for_task_completion(t)
		_pre_tareas.clear()
		_pre_res.clear()
		_pre_ids.clear()

	func precargar_efectos() -> void:
		# preparar() puede llamarse desde el autoload y desde pruebas/escenas.
		# No se deben perder identificadores de tareas que todavía están en vuelo.
		if _precarga_iniciada:
			return
		_precarga_iniciada = true
		var ids: Array = Sonido.recetas("efectos").keys()
		_pre_ids = ids
		_pre_res.clear()
		_pre_tareas.clear()
		for k in ids.size():
			var id: String = ids[k]
			var r: Dictionary = Sonido.recetas("efectos")[id]
			var cont: Array = [null]
			_pre_res.append(cont)
			if r.has("archivo") or Sonido._cache_efectos.has(id):
				_pre_tareas.append(-1)
				continue
			var rr: Dictionary = r.duplicate(true)
			var sem: int = Sonido._semilla(id)
			_pre_tareas.append(WorkerThreadPool.add_task(Sonido._tarea_efecto.bind(cont, rr, sem)))

	func tocar(id: String, db: float, tono: float) -> bool:
		var s: AudioStream = Sonido.generar_efecto(id)
		if s == null: return false
		var r: Dictionary = Sonido.recetas("efectos")[id]
		var bus_objetivo := str(r.get("bus", "Efectos"))
		if bus_objetivo != "Interfaz": bus_objetivo = "Efectos"
		# Los reproductores se crean en bancos con bus fijo; nunca se reasigna el bus
		# de una voz activa (ni al robarla). Se conserva la rotación entre voces del banco.
		var indices: Array[int] = []
		for i in Sonido.BUSES_VOZ.size():
			if str(Sonido.BUSES_CAPA[Sonido.BUSES_VOZ[i]]) == bus_objetivo: indices.append(i)
		if indices.is_empty(): return false
		var inicio := 0
		for i in indices.size():
			if indices[i] >= siguiente:
				inicio = i
				break
		var elegido := indices[inicio]
		# Si no hay una voz libre, se reutiliza la siguiente del banco.
		for k in indices.size():
			var candidato := indices[(inicio + k) % indices.size()]
			if not voces[candidato].playing:
				elegido = candidato
				break
		var p := voces[elegido]
		if p.playing: p.stop()
		p.stream = s
		p.pitch_scale = clampf(tono, 0.25, 4.0)
		# Ganancia individual desde un bus; nunca se escribe volume_db del reproductor.
		var nombre_bus: String = Sonido.BUSES_VOZ[elegido]
		var indice_bus := AudioServer.get_bus_index(nombre_bus)
		if indice_bus >= 0:
			AudioServer.set_bus_volume_db(indice_bus, clampf(float(r.get("db", 0.0)) + db, -80.0, 24.0))
		siguiente = (elegido + 1) % Sonido.VOCES
		p.play()
		Sonido.reproducidos += 1
		return true

	func pedir_ambiente(h: String) -> void:
		amb_pedido = h
		if not is_inside_tree(): return      # se atiende en _ready
		if h == amb_actual: return
		if h == "":
			amb_actual = ""; return
		var clave := h if Sonido.recetas("ambientes").has(h) else "generico"
		if Sonido._cache_amb.has(clave): _entrar_ambiente(h, Sonido._cache_amb[clave]); return
		if _tarea != -1: return      # ya se está generando otro; al terminar se mira qué se pidió al final
		amb_generando = clave
		var r: Dictionary = Sonido.recetas("ambientes").get(clave, {}).duplicate(true)
		var sem: int = Sonido._semilla(clave)
		_resultado = [null]
		_tarea = WorkerThreadPool.add_task(Sonido._tarea_ambiente.bind(_resultado, r, sem))

	func _entrar_ambiente(h: String, s: AudioStream) -> void:
		var nuevo_idx := 1 - amb_idx
		var nuevo := amb[nuevo_idx]
		if nuevo.playing: nuevo.stop()
		nuevo.stream = s
		var indice_bus := AudioServer.get_bus_index(Sonido.BUSES_AMBIENTE_CAPAS[nuevo_idx])
		if indice_bus >= 0: AudioServer.set_bus_volume_db(indice_bus, Sonido.SILENCIO_DB)
		amb_idx = nuevo_idx
		amb_actual = h
		nuevo.play()

	func pedir_musica(id: String, db: Variant) -> void:
		if not is_inside_tree(): _mus_pend = [id, db]; return
		if id == "":
			mus_actual = ""; return
		var cat: Dictionary = Sonido.recetas("musica").get(id, {})
		if cat.is_empty():
			Registro.anotar("aviso", "sonido: no existe la música '%s'" % id); return
		mus_db = float(db) if db != null else float(cat.get("db", -9.0))
		if id == mus_actual and mus.playing: return
		var s = load(str(cat["archivo"]))
		if s == null: return
		if s is AudioStreamOggVorbis: s.loop = true
		# Cambiar de tema nunca reasigna stream mientras el reproductor anterior sigue activo.
		if mus.playing: mus.stop()
		mus.stream = s
		var indice_musica := AudioServer.get_bus_index(Sonido.BUS_MUSICA_CAPA)
		if indice_musica >= 0: AudioServer.set_bus_volume_db(indice_musica, Sonido.SILENCIO_DB)
		mus.play()
		mus_actual = id

	func _process(dt: float) -> void:
		_revisar_tareas()
		var paso := Sonido.FUNDIDO_DB_S * dt
		var duck := -8.0 if atenuar else 0.0
		for i in 2:       # el ambiente activo sube; el otro baja y se detiene
			var p := amb[i]
			var indice_bus := AudioServer.get_bus_index(Sonido.BUSES_AMBIENTE_CAPAS[i])
			if indice_bus < 0: continue
			var objetivo := (_amb_db + duck) if (i == amb_idx and amb_actual != "") else Sonido.SILENCIO_DB
			var actual_db := AudioServer.get_bus_volume_db(indice_bus)
			var nuevo_db := move_toward(actual_db, objetivo, paso)
			AudioServer.set_bus_volume_db(indice_bus, nuevo_db)
			if p.playing and nuevo_db <= Sonido.SILENCIO_DB + 0.5 and objetivo == Sonido.SILENCIO_DB:
				p.stop()
		var obj_m := (mus_db + duck) if mus_actual != "" else Sonido.SILENCIO_DB
		var indice_musica := AudioServer.get_bus_index(Sonido.BUS_MUSICA_CAPA)
		if indice_musica >= 0:
			var actual_musica := AudioServer.get_bus_volume_db(indice_musica)
			var nueva_ganancia := move_toward(actual_musica, obj_m, paso)
			AudioServer.set_bus_volume_db(indice_musica, nueva_ganancia)
			if mus.playing and mus_actual == "" and nueva_ganancia <= Sonido.SILENCIO_DB + 0.5:
				mus.stop()

	func _revisar_tareas() -> void:
		if _tarea != -1 and WorkerThreadPool.is_task_completed(_tarea):
			WorkerThreadPool.wait_for_task_completion(_tarea); _tarea = -1
			var m: PackedFloat32Array = _resultado[0] if _resultado[0] != null else PackedFloat32Array()
			if not m.is_empty():
				Sonido._cache_amb[amb_generando] = Sonido.a_wav(m, Sintesis.TASA_AMBIENTE, true)
			amb_generando = ""
			if amb_pedido != "" and amb_pedido != amb_actual: pedir_ambiente(amb_pedido)   # lo último que se pidió manda
		for k in _pre_tareas.size():
			var t: int = _pre_tareas[k]
			if t != -1 and WorkerThreadPool.is_task_completed(t):
				WorkerThreadPool.wait_for_task_completion(t); _pre_tareas[k] = -1
				var id: String = _pre_ids[k]
				var cont: Array = _pre_res[k]
				if cont[0] != null and not Sonido._cache_efectos.has(id):
					Sonido._cache_efectos[id] = Sonido.a_wav(cont[0], Sintesis.TASA_EFECTOS, false)
