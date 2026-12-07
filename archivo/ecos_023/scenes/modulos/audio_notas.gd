extends Node

# Entrada 012 (mejorada en 016) — Audio procedural por notas (sin archivos de audio).
#
# Genera sonido en tiempo real con AudioStreamGenerator:
#   * un "pad" ambiental por planeta con SU PROPIO timbre, acorde y capa ambiente
#     (olas/viento, cristales de hielo, drone grave, siseo seco...),
#   * una capa de arpegio por cada Eco vinculado (su patron de notas),
#   * notas puntuales del jugador (teclas 1-7 en modo canto),
#   * "Estatica": ruido y desafinacion. Desde 016 es MUCHO mas suave y se puede reducir o apagar con N.
#   * efectos de mundo: retumbar() y crujido() (derrumbes).
#
# Diseno portable: escalas y perfiles sonoros viven en data/audio_notas.json.
# Si el audio falla en un equipo, el resto del juego sigue (este modulo es opcional).

const RUTA_AUDIO := "res://data/audio_notas.json"
const MAX_CAPAS: int = 4
const MAX_VOCES: int = 6
const MAX_FRAMES_POR_CUADRO: int = 2048

var id_modulo: String = "audio"
var host = null

var reproductor: AudioStreamPlayer = null
var playback: AudioStreamGeneratorPlayback = null
var tasa: float = 22050.0
var datos_audio: Dictionary = {}

var escala: Array = [0, 3, 5, 7, 10, 12, 15]
var raiz_hz: float = 110.0
var tempo_bpm: float = 60.0
var duracion_paso: float = 0.5
var reloj_paso: float = 0.0

var estatica: float = 0.0
var estatica_suave: float = 0.0
var modo_estatica: int = 1          # 0 apagada, 1 reducida (por defecto), 2 normal
var volumen: float = 0.55
var silencio: bool = false

# Timbre del planeta
var onda_pad: int = 0               # 0 seno, 1 triangulo, 2 diente suave, 3 cuadrada suave
var ganancia_pad: float = 0.07
var vibrato_pad: float = 0.0
var ambiente: int = 0               # 0 nada, 1 olas/viento, 2 cristales, 3 drone, 4 siseo seco
var ganancia_ambiente: float = 1.0
var acorde_grados: Array = [0, 2, 4, 7]
var nombre_timbre: String = "-"

# Pad (4 osciladores)
var pad_fases: PackedFloat32Array = PackedFloat32Array([0.0, 0.0, 0.0, 0.0])
var pad_freqs: PackedFloat32Array = PackedFloat32Array([100.0, 150.0, 200.0, 250.0])
var lfo_fase: float = 0.0
var lfo2_fase: float = 0.0

# Ambiente
var amb_lp: float = 0.0
var amb_fase: float = 0.0
var amb_fase_tono: float = 0.0
var amb_temporizador: float = 1.0
var amb_freq: float = 880.0
var amb_env: float = 0.0
var amb_trem: float = 0.0

# Efectos de mundo
var retumbo_t: float = 0.0
var retumbo_dur: float = 1.0
var retumbo_amp: float = 0.0
var retumbo_lp: float = 0.0
var crujido_t: float = 0.0
var crujido_lp: float = 0.0

# Capas (una por Eco vinculado)
var capas_n: int = 0
var capas_patron: Array = []
var capas_paso: PackedInt32Array = PackedInt32Array()
var capas_fase: PackedFloat32Array = PackedFloat32Array()
var capas_freq: PackedFloat32Array = PackedFloat32Array()
var capas_env: PackedFloat32Array = PackedFloat32Array()
var capas_pan: PackedFloat32Array = PackedFloat32Array()
var decaimiento_capa: float = 0.9997

# Voces puntuales
var voz_freq: PackedFloat32Array = PackedFloat32Array()
var voz_fase: PackedFloat32Array = PackedFloat32Array()
var voz_t: PackedFloat32Array = PackedFloat32Array()
var voz_dur: PackedFloat32Array = PackedFloat32Array()
var voz_amp: PackedFloat32Array = PackedFloat32Array()
var voz_activa: PackedByteArray = PackedByteArray()
var voz_siguiente: int = 0

var ruido_lp: float = 0.0
var disponible: bool = false


func iniciar(h) -> void:
	host = h
	cargar_datos_audio()
	preparar_voces()
	reproductor = AudioStreamPlayer.new()
	reproductor.name = "SintetizadorNotas"
	var generador := AudioStreamGenerator.new()
	generador.mix_rate = tasa
	generador.buffer_length = 0.25
	reproductor.stream = generador
	reproductor.volume_db = -2.0
	add_child(reproductor)
	reproductor.play()
	var pb: Variant = reproductor.get_stream_playback()
	if pb is AudioStreamGeneratorPlayback:
		playback = pb
		disponible = true
		print("AUDIO: sintetizador procedural activo a ", int(tasa), " Hz")
	else:
		push_warning("AUDIO: no se pudo obtener el playback del generador; el modulo queda en silencio.")
	decaimiento_capa = pow(0.5, 1.0 / (0.32 * tasa))
	configurar_escala("menor_pentatonica", 110.0, 60.0)


func cargar_datos_audio() -> void:
	if not FileAccess.file_exists(RUTA_AUDIO):
		push_warning("AUDIO: no se encontro " + RUTA_AUDIO + "; se usan valores por defecto.")
		return
	var archivo := FileAccess.open(RUTA_AUDIO, FileAccess.READ)
	if archivo == null:
		return
	var contenido: Variant = JSON.parse_string(archivo.get_as_text())
	archivo.close()
	if contenido is Dictionary:
		datos_audio = contenido


func preparar_voces() -> void:
	voz_freq.resize(MAX_VOCES)
	voz_fase.resize(MAX_VOCES)
	voz_t.resize(MAX_VOCES)
	voz_dur.resize(MAX_VOCES)
	voz_amp.resize(MAX_VOCES)
	voz_activa.resize(MAX_VOCES)
	for i in range(MAX_VOCES):
		voz_freq[i] = 0.0
		voz_fase[i] = 0.0
		voz_t[i] = 0.0
		voz_dur[i] = 0.0
		voz_amp[i] = 0.0
		voz_activa[i] = 0


func configurar_escala(nombre_escala: String, raiz: float, bpm: float) -> void:
	var escalas: Dictionary = datos_audio.get("escalas", {})
	var lista: Variant = escalas.get(nombre_escala, null)
	if lista is Array and (lista as Array).size() >= 7:
		escala = lista
	else:
		escala = [0, 3, 5, 7, 10, 12, 15]
	raiz_hz = raiz
	tempo_bpm = bpm
	duracion_paso = 60.0 / maxf(30.0, tempo_bpm) / 2.0
	aplicar_acorde()


func aplicar_acorde() -> void:
	# El acorde del pad usa los grados indicados por el perfil (grado 7 = octava de la raiz).
	for k in range(4):
		var grado: int = int(acorde_grados[k % acorde_grados.size()])
		if grado >= 7:
			pad_freqs[k] = frecuencia_grado(grado - 7, 1)
		else:
			pad_freqs[k] = frecuencia_grado(grado, 0)


func nombre_a_onda(nombre_onda: String) -> int:
	match nombre_onda:
		"triangulo":
			return 1
		"diente":
			return 2
		"cuadrada":
			return 3
	return 0


func configurar_planeta(perfil: Dictionary) -> void:
	var id_planeta: String = str(perfil.get("id", ""))
	var perfiles: Dictionary = datos_audio.get("perfiles", {})
	var semilla: int = int(perfil.get("semilla", 0))
	# Valores por defecto del timbre (se sobreescriben con el perfil del planeta si existe).
	onda_pad = 0
	ganancia_pad = 0.07
	vibrato_pad = 0.0
	ambiente = 0
	ganancia_ambiente = 1.0
	acorde_grados = [0, 2, 4, 7]
	nombre_timbre = "generico"
	if perfiles.has(id_planeta):
		var p: Dictionary = perfiles[id_planeta]
		var timbre: Dictionary = p.get("timbre", {})
		onda_pad = nombre_a_onda(str(timbre.get("onda", "seno")))
		ganancia_pad = float(timbre.get("ganancia_pad", 0.07))
		vibrato_pad = float(timbre.get("vibrato", 0.0))
		ambiente = int(timbre.get("ambiente", 0))
		ganancia_ambiente = float(timbre.get("ganancia_ambiente", 1.0))
		var acorde: Variant = timbre.get("acorde", [0, 2, 4, 7])
		if acorde is Array and (acorde as Array).size() >= 1:
			acorde_grados = acorde
		nombre_timbre = str(timbre.get("nombre", id_planeta))
		configurar_escala(str(p.get("escala", "menor_pentatonica")), float(p.get("raiz_hz", 110.0)), float(p.get("bpm", 60.0)))
	else:
		var nombres: Array = (datos_audio.get("escalas", {}) as Dictionary).keys()
		var nombre_escala: String = str(datos_audio.get("escala_por_defecto", "menor_pentatonica"))
		if not nombres.is_empty():
			nombre_escala = str(nombres[posmod(semilla, nombres.size())])
		onda_pad = posmod(semilla, 4)
		ambiente = 1 + posmod(semilla, 4)
		configurar_escala(nombre_escala, 90.0 + float(posmod(semilla, 40)), 52.0 + float(posmod(semilla, 24)))
	print("AUDIO: planeta ", id_planeta, " | timbre ", nombre_timbre, " | onda ", onda_pad, " | ambiente ", ambiente, " | raiz ", snappedf(raiz_hz, 0.1), " Hz | bpm ", snappedf(tempo_bpm, 0.1))


func frecuencia_grado(grado: int, octava: int) -> float:
	var semitonos: float = float(escala[posmod(grado, escala.size())]) + 12.0 * float(octava)
	return raiz_hz * pow(2.0, semitonos / 12.0)


func tocar_nota(grado: int, duracion: float = 0.7, amplitud: float = 0.26, octava: int = 1) -> void:
	if not disponible:
		return
	var f: float = frecuencia_grado(grado, octava)
	var indice: int = voz_siguiente
	voz_siguiente = (voz_siguiente + 1) % MAX_VOCES
	voz_freq[indice] = f
	voz_fase[indice] = 0.0
	voz_t[indice] = 0.0
	voz_dur[indice] = maxf(0.08, duracion)
	voz_amp[indice] = amplitud
	voz_activa[indice] = 1


func tocar_secuencia(grados: Array, separacion: float, amplitud: float = 0.2, octava: int = 2) -> void:
	for g in grados:
		if not is_inside_tree():
			return
		tocar_nota(int(g), separacion * 1.4, amplitud, octava)
		await get_tree().create_timer(separacion).timeout


func retumbar(duracion: float, intensidad: float) -> void:
	# Rumor grave (derrumbes). intensidad 0..1
	retumbo_dur = maxf(0.2, duracion)
	retumbo_t = retumbo_dur
	retumbo_amp = clampf(intensidad, 0.0, 1.0)


func crujido() -> void:
	# Entrada 019: señal breve pero más larga para sobrevivir a picos ocasionales de carga.
	crujido_t = maxf(crujido_t, 0.55)


func set_estatica(valor: float) -> void:
	estatica = clampf(valor, 0.0, 1.0)


func ciclar_modo_estatica() -> void:
	modo_estatica = (modo_estatica + 1) % 3
	var textos: Array[String] = ["APAGADA", "reducida", "normal"]
	if host != null:
		host.call("aviso", "Sonido de la Estática: " + textos[modo_estatica] + " (N para cambiar)", 2.5)
	host.call("marcar_progreso_sucio")


func set_capas(lista: Array) -> void:
	capas_n = mini(lista.size(), MAX_CAPAS)
	capas_patron.clear()
	capas_paso.resize(capas_n)
	capas_fase.resize(capas_n)
	capas_freq.resize(capas_n)
	capas_env.resize(capas_n)
	capas_pan.resize(capas_n)
	for i in range(capas_n):
		var entrada: Dictionary = lista[i]
		var patron: Array = entrada.get("patron", [0])
		capas_patron.append(construir_patron(patron))
		capas_paso[i] = 0
		capas_fase[i] = 0.0
		capas_freq[i] = 220.0
		capas_env[i] = 0.0
		capas_pan[i] = float(entrada.get("pan", 0.0))


func construir_patron(patron: Array) -> PackedInt32Array:
	var salida := PackedInt32Array()
	salida.resize(8)
	var n: int = maxi(1, patron.size())
	for k in range(8):
		if k % 2 == 0:
			salida[k] = int(patron[int(float(k) / 2.0) % n]) if not patron.is_empty() else 0
		elif k % 4 == 3:
			salida[k] = int(patron[(int(float(k) / 2.0) + 1) % n]) if not patron.is_empty() else 0
		else:
			salida[k] = -1
	return salida


func alternar_silencio() -> void:
	silencio = not silencio
	if host != null:
		host.call("aviso", "Audio silenciado." if silencio else "Audio activado.", 1.8)


func avanzar_paso() -> void:
	for j in range(capas_n):
		capas_paso[j] = (capas_paso[j] + 1) % 8
		var grado: int = (capas_patron[j] as PackedInt32Array)[capas_paso[j]]
		if grado >= 0:
			capas_freq[j] = frecuencia_grado(grado, 1 + (j % 2))
			capas_env[j] = 1.0


func onda_pad_valor(ph: float) -> float:
	# ph en [0, TAU). Formas suaves para no herir el oido.
	match onda_pad:
		1:
			return 1.0 - 4.0 * absf(ph / TAU - 0.5)
		2:
			return (ph / PI - 1.0) * 0.45 + sin(ph) * 0.5
		3:
			return clampf(sin(ph) * 2.5, -1.0, 1.0) * 0.55 + sin(ph) * 0.3
	return sin(ph)


func _process(delta: float) -> void:
	if not disponible or playback == null:
		return
	estatica_suave = lerpf(estatica_suave, estatica, clampf(delta * 2.0, 0.0, 1.0))
	var disponibles: int = playback.get_frames_available()
	if disponibles <= 0:
		return
	var n: int = mini(disponibles, MAX_FRAMES_POR_CUADRO)
	var buffer := PackedVector2Array()
	buffer.resize(n)
	if silencio:
		for i in range(n):
			buffer[i] = Vector2.ZERO
		playback.push_buffer(buffer)
		return

	var dt: float = 1.0 / tasa
	# La Estatica sonora es opcional y mucho mas suave que en la Entrada 012.
	var factor_est: float = 0.0
	if modo_estatica == 1:
		factor_est = 0.35
	elif modo_estatica == 2:
		factor_est = 1.0
	var e: float = estatica_suave * factor_est
	var ganancia_ruido: float = clampf(e - 0.3, 0.0, 1.0) * 0.06
	var desafine: float = e * 0.012
	var crujir: bool = e > 0.72
	var niveles: float = lerpf(64.0, 20.0, clampf((e - 0.72) / 0.28, 0.0, 1.0))
	var ganancia_p: float = ganancia_pad
	for i in range(n):
		reloj_paso += dt
		if reloj_paso >= duracion_paso:
			reloj_paso -= duracion_paso
			avanzar_paso()

		lfo_fase += dt * TAU * 0.11
		lfo2_fase += dt * TAU * 0.37
		if lfo_fase > TAU:
			lfo_fase -= TAU
		if lfo2_fase > TAU:
			lfo2_fase -= TAU
		var swell: float = 0.65 + 0.35 * sin(lfo_fase)
		var wobble: float = sin(lfo2_fase)

		var izq: float = 0.0
		var der: float = 0.0

		# Pad con la onda del planeta
		var suma_pad: float = 0.0
		for k in range(4):
			var f: float = pad_freqs[k] * (1.0 + (float(k) - 1.5) * 0.0015 + desafine * wobble * float(k + 1) * 0.5 + vibrato_pad * wobble * 0.004)
			var ph: float = pad_fases[k] + dt * TAU * f
			if ph > TAU:
				ph -= TAU
			pad_fases[k] = ph
			suma_pad += onda_pad_valor(ph)
		suma_pad *= ganancia_p * swell * 0.62
		izq += suma_pad
		der += suma_pad

		# Capa ambiente propia del planeta
		if ambiente != 0:
			var amb: float = 0.0
			var r: float = randf() * 2.0 - 1.0
			if ambiente == 1:
				amb_lp += (r - amb_lp) * 0.04
				amb_fase += dt * TAU * 0.09
				if amb_fase > TAU:
					amb_fase -= TAU
				amb = amb_lp * (0.5 + 0.5 * sin(amb_fase)) * 1.3
			elif ambiente == 2:
				amb_temporizador -= dt
				if amb_temporizador <= 0.0:
					amb_temporizador = randf_range(1.2, 3.6)
					amb_freq = frecuencia_grado(randi() % 7, 3)
					amb_env = 1.0
				if amb_env > 0.002:
					amb_fase_tono += dt * TAU * amb_freq
					if amb_fase_tono > TAU:
						amb_fase_tono -= TAU
					amb = sin(amb_fase_tono) * amb_env * 0.05
					amb_env *= 0.99988
			elif ambiente == 3:
				amb_fase_tono += dt * TAU * raiz_hz * 0.5
				if amb_fase_tono > TAU:
					amb_fase_tono -= TAU
				amb_trem += dt * TAU * 5.5
				if amb_trem > TAU:
					amb_trem -= TAU
				amb_lp += (r - amb_lp) * 0.02
				amb = (sin(amb_fase_tono) * (0.6 + 0.4 * sin(amb_trem)) * 0.05) + amb_lp * 0.35
			elif ambiente == 4:
				amb_lp += (r - amb_lp) * 0.3
				amb_fase += dt * TAU * 0.15
				if amb_fase > TAU:
					amb_fase -= TAU
				amb = (r - amb_lp) * (0.5 + 0.5 * sin(amb_fase)) * 0.045
			amb *= ganancia_ambiente
			izq += amb
			der += amb

		# Capas de Ecos
		for j in range(capas_n):
			var env: float = capas_env[j]
			if env > 0.002:
				var fj: float = capas_freq[j] * (1.0 + desafine * wobble)
				var phj: float = capas_fase[j] + dt * TAU * fj
				if phj > TAU:
					phj -= TAU
				capas_fase[j] = phj
				var sj: float = (sin(phj) * 0.7 + sin(phj * 2.0) * 0.18) * env * 0.075
				capas_env[j] = env * decaimiento_capa
				var pan: float = capas_pan[j]
				izq += sj * (0.5 - pan * 0.5)
				der += sj * (0.5 + pan * 0.5)

		# Voces puntuales
		for v in range(MAX_VOCES):
			if voz_activa[v] == 0:
				continue
			var t: float = voz_t[v] + dt
			voz_t[v] = t
			var dur: float = voz_dur[v]
			if t >= dur:
				voz_activa[v] = 0
				continue
			var ataque: float = minf(t / 0.012, 1.0)
			var resto: float = 1.0 - t / dur
			var envv: float = ataque * resto * resto
			var phv: float = voz_fase[v] + dt * TAU * voz_freq[v] * (1.0 + desafine * 0.6 * wobble)
			if phv > TAU:
				phv -= TAU
			voz_fase[v] = phv
			var sv: float = (sin(phv) + sin(phv * 2.0) * 0.28 + sin(phv * 3.0) * 0.08) * envv * voz_amp[v]
			izq += sv
			der += sv

		# Efectos de mundo: retumbo grave y crujido seco
		if retumbo_t > 0.0:
			retumbo_t -= dt
			var rr: float = randf() * 2.0 - 1.0
			retumbo_lp += (rr - retumbo_lp) * 0.015
			var fase_r: float = clampf(retumbo_t / retumbo_dur, 0.0, 1.0)
			var gr: float = retumbo_lp * 7.0 * retumbo_amp * minf(fase_r * 3.0, 1.0)
			izq += gr
			der += gr
		if crujido_t > 0.0:
			crujido_t -= dt
			var rc: float = randf() * 2.0 - 1.0
			crujido_lp += (rc - crujido_lp) * 0.35
			var gc: float = (rc - crujido_lp) * clampf(crujido_t / 0.55, 0.0, 1.0) * 0.36
			izq += gc
			der += gc

		# Estatica (opcional y suave): ruido filtrado solo cuando es alta
		if ganancia_ruido > 0.0:
			var rn: float = randf() * 2.0 - 1.0
			ruido_lp += (rn - ruido_lp) * 0.2
			var ruido: float = ruido_lp * ganancia_ruido
			izq += ruido
			der += ruido * 0.9
			if crujir:
				izq = roundf(izq * niveles) / niveles
				der = roundf(der * niveles) / niveles

		izq = clampf(izq, -0.95, 0.95)
		der = clampf(der, -0.95, 0.95)
		buffer[i] = Vector2(izq * volumen, der * volumen)
	playback.push_buffer(buffer)


func on_evento(nombre_evento: String, _datos: Dictionary) -> void:
	match nombre_evento:
		"planeta_generado":
			configurar_planeta(host.get("perfil_actual"))
		"pieza_colocada":
			tocar_nota(2, 0.18, 0.16, 2)
		"recurso_extraido":
			tocar_nota(4, 0.35, 0.18, 2)
		"tecnologia_desbloqueada":
			tocar_secuencia([0, 2, 4, 6], 0.12, 0.2, 2)
		"fabricado":
			tocar_secuencia([1, 3], 0.1, 0.18, 2)
		"recolectado":
			tocar_nota(1, 0.2, 0.14, 2)
		"material_natural_recolectado":
			tocar_nota(1, 0.16, 0.10, 2)


func serializar() -> Dictionary:
	return {"modo_estatica": modo_estatica, "silencio": silencio}


func restaurar(datos: Dictionary) -> void:
	modo_estatica = clampi(int(datos.get("modo_estatica", 1)), 0, 2)
	silencio = bool(datos.get("silencio", false))


func texto_depuracion() -> String:
	return "audio: " + ("ON" if disponible and not silencio else "OFF") + " | timbre " + nombre_timbre + " | estatica " + str(snappedf(estatica_suave, 0.01)) + " (modo " + str(modo_estatica) + ") | capas " + str(capas_n) + " | raiz " + str(snappedf(raiz_hz, 0.1)) + " Hz"
