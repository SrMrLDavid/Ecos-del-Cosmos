extends Node3D
## Apertura en tiempo real: presenta escalas cósmicas y lleva el mundo generado por la semilla hasta la protocélula.
## La historia, los diálogos y el motivo narrativo siguen abiertos; aquí solo se implementa la puesta en escena técnica.
## Fases: 0 expansión, 1 galaxia, 2 sistema joven, 3 colisión, 4 mundo, 5 origen celular.

const SEMILLA := 20261206
const T_FASES := [0.0, 7.0, 13.0, 20.5, 30.0, 34.2]
const T_PRIMER_CHOQUE := 24.5   # debe coincidir con tools/componer_tema.py
const T_ENTRE_CHOQUES := 1.1
# Umbral visual para diferenciar una colisión real de una tangencia.
const FRACCION_SOLAPAMIENTO_IMPACTOR := 1.25
const DURACION := 40.5

var universo: Universo
var mundo: Dictionary
var formacion: Dictionary
var entorno: Dictionary
var env: Environment
var titulo: Label
var etiqueta_evento: Label
var camara: Camera3D
var boton_saltar: Button
var transicion: Transicion
var raices := {}
var fases_preparadas := {}
var t := 0.0
var fase := 0
var terminado := false
var en_montaje := false
var captura := false
var capturas_hechas := {}
var musica: AudioStreamPlayer
## Permite que los tests de cinemática validen la puesta en escena sin abrir un flujo OGG real.
var audio_desactivado := false

# colisión
var cuerpo_central: Node3D
var cuerpo_objetivo_sistema: Node3D
var cuerpo_impactador_sistema: Node3D
var indice_impactador_principal := -1
var radio_objetivo := 1.82
var radio_impactador := 0.7
var resultado_impacto: Dictionary = {}
var evento_cosmico: Dictionary = {}
var disco_escombros: MeshInstance3D
var capa_fundida: MeshInstance3D
var luz_choque: OmniLight3D
var luz_relleno_mundo: OmniLight3D
var proyectiles: Array = []
var choques_hechos := 0
var lunas_nodos: Array = []
var particulas: Array = []
var fragmentos_acrecion: Array[Dictionary] = []
var fragmentos_rotura: Array[Node3D] = []
# ondas
var conchas: Array = []
var planetas_sistema: Array = []

func _ready() -> void:
	add_to_group("admin_objetivo")
	captura = "--captura" in OS.get_cmdline_user_args()
	Partida.asegurar()
	var pm := Partida.mundo()
	universo = pm["universo"]; mundo = pm["mundo"]; formacion = pm["formacion"]; entorno = pm["entorno"]
	mundo["datos_sistema"]["planetas"][mundo["planeta"]]["lunas"] = formacion["lunas"]
	_crear_ambiente()
	_crear_ui()
	if not audio_desactivado:
		_crear_audio()
	# Solo se construye la primera fase al inicio. Las demás se preparan antes de entrar en ellas.
	_preparar_fase(0)
	_mostrar_fase(0)
	boton_saltar.grab_focus()

# ------------------------------------------------------------------ construcción
	add_child(Pausa.new())

func _preparar_fase(indice: int) -> void:
	# La consola permite volver a fases ya liberadas; el indicador por sí solo no basta.
	# La fase 4 reutiliza la raíz 3 (colisión/enfriamiento).
	var clave_raiz := 3 if indice == 4 else indice
	if fases_preparadas.get(indice, false) and raices.has(clave_raiz) and is_instance_valid(raices[clave_raiz]):
		return
	fases_preparadas.erase(indice)
	if indice == 4 and not raices.has(3):
		fases_preparadas.erase(3)
	match indice:
		0:
			_crear_universo()
		1:
			_crear_galaxia()
		2:
			_crear_sistema_joven()
		3:
			_crear_colision()
		4:
			# La fase «mundo» reutiliza la escena de colisión ya enfriada.
			if not fases_preparadas.get(3, false):
				_crear_colision()
				fases_preparadas[3] = true
		5:
			_crear_origen()
	# Las fases futuras se construyen con antelación, pero nunca deben renderizarse
	# antes de su transición. add_child() las deja visibles por defecto.
	if indice != fase and raices.has(indice):
		raices[indice].visible = false
	fases_preparadas[indice] = true

## Tras el fundido, conserva solo la fase actual (la 4 conserva la raíz 3 enfriada).
func _liberar_fases_anteriores(indice: int) -> void:
	var conservar := 3 if indice == 4 else indice
	for clave in raices.keys().duplicate():
		if int(clave) == conservar:
			continue
		var raiz: Node = raices[clave]
		raices.erase(clave)
		raiz.queue_free()
		if int(clave) == 2:
			planetas_sistema.clear()
		elif int(clave) == 3:
			proyectiles.clear()
			particulas.clear()
			lunas_nodos.clear()

func _crear_ambiente() -> void:
	env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.008, 0.01, 0.02)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.14, 0.16, 0.22)
	var we := WorldEnvironment.new(); we.environment = env; add_child(we)
	camara = Camera3D.new(); camara.far = 100000.0; camara.near = 0.05; camara.fov = 60.0
	add_child(camara)
	var sol := DirectionalLight3D.new(); sol.name = "LuzSol"; sol.light_energy = 1.7; sol.rotation_degrees = Vector3(-25, 140, 0); add_child(sol)
	var luz := OmniLight3D.new(); luz.name = "LuzEstrella"; luz.light_energy = 9.0; luz.omni_range = 900.0; luz.omni_attenuation = 0.6; add_child(luz)
	transicion = Transicion.new(); add_child(transicion)

func _puntos(posiciones: PackedVector3Array, colores: PackedColorArray, tam: float) -> MeshInstance3D:
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = posiciones
	arr[Mesh.ARRAY_COLOR] = colores
	var m := ArrayMesh.new()
	m.add_surface_from_arrays(Mesh.PRIMITIVE_POINTS, arr)
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.vertex_color_use_as_albedo = true
	mat.use_point_size = true
	mat.point_size = tam
	var mi := MeshInstance3D.new(); mi.mesh = m; mi.material_override = mat
	return mi

func _luz_suave(color: Color, tam: float, alfa: float) -> MeshInstance3D:
	var q := QuadMesh.new(); q.size = Vector2(tam, tam)
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	mat.albedo_texture = TemaHud.brillo(color, alfa, 96)
	var mi := MeshInstance3D.new(); mi.mesh = q; mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

func _concha_onda(color: Color) -> MeshInstance3D:
	# Frente de onda esférico: cascarón transparente con borde brillante (fresnel).
	var sh := Shader.new()
	sh.code = """
shader_type spatial;
render_mode unshaded, blend_add, cull_disabled, depth_draw_never;
uniform vec4 color : source_color = vec4(0.6, 0.85, 1.0, 1.0);
uniform float alfa = 0.5;
void fragment() {
	float f = pow(1.0 - abs(dot(normalize(NORMAL), normalize(VIEW))), 2.2);
	ALBEDO = color.rgb;
	ALPHA = clamp(f * alfa, 0.0, 1.0);
}
"""
	var mat := ShaderMaterial.new(); mat.shader = sh
	mat.set_shader_parameter("color", color)
	var sm := SphereMesh.new(); sm.radial_segments = 40; sm.rings = 20; sm.radius = 1.0; sm.height = 2.0
	var mi := MeshInstance3D.new(); mi.mesh = sm; mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi

func _crear_universo() -> void:
	var r := Node3D.new()
	r.name = "ExpansionDelEspacio"
	r.scale = Vector3.ONE * 0.12
	add_child(r)
	raices[0] = r

	# Motivo visual del universo temprano: el espacio se expande y los patrones se separan.
	# No se representa como una bomba que explota desde un centro hacia un vacío exterior.
	var rng := RandomNumberGenerator.new()
	rng.seed = SEMILLA
	var pos := PackedVector3Array()
	var col := PackedColorArray()
	for f in 90:
		var a := Vector3(rng.randfn(0, 260), rng.randfn(0, 120), rng.randfn(0, 260))
		var b := Vector3(rng.randfn(0, 260), rng.randfn(0, 120), rng.randfn(0, 260))
		for k in 60:
			var u := rng.randf()
			pos.append(a.lerp(b, u) + Vector3(rng.randfn(0, 5), rng.randfn(0, 5), rng.randfn(0, 5)))
			col.append(Color(0.72, 0.68, 0.62).lerp(Color(0.45, 0.66, 0.92), rng.randf()) * rng.randf_range(0.45, 0.95))
	r.add_child(_puntos(pos, col, 2.5))
	var resplandor := _luz_suave(Color(1.0, 0.78, 0.52), 190.0, 0.42)
	resplandor.position = Vector3.ZERO
	r.add_child(resplandor)

func _crear_galaxia() -> void:
	var r := Node3D.new(); add_child(r); raices[1] = r
	var g := universo.galaxia(mundo["galaxia"])
	var muestra := universo.muestra_galaxia(g, 9000)
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for m in muestra:
		pos.append(m["pos"] * 120.0); col.append(m["color"])
	r.add_child(_puntos(pos, col, 2.0))
	for n in universo.nebulosas_de_galaxia(g, 45):
		var l := _luz_suave(n["color"], 11.0 * n["tam"] * 10.0, 0.30 if n["tipo"] != "oscura" else 0.0)
		l.position = n["pos"] * 120.0
		r.add_child(l)
	var bh := MeshInstance3D.new(); var sm := SphereMesh.new(); sm.radius = 1.6; sm.height = 3.2; bh.mesh = sm
	var mn := StandardMaterial3D.new(); mn.albedo_color = Color.BLACK; mn.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bh.material_override = mn; r.add_child(bh)
	var disco := MeshInstance3D.new(); var tm := TorusMesh.new(); tm.inner_radius = 2.2; tm.outer_radius = 5.0
	disco.mesh = tm; disco.scale = Vector3(1, 0.03, 1)
	var md := StandardMaterial3D.new(); md.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; md.albedo_color = Color(1.0, 0.7, 0.35)
	disco.material_override = md; r.add_child(disco)
	r.add_child(_luz_suave(Color(1.0, 0.7, 0.4), 30.0, 0.8))
	# Una onda atraviesa la galaxia entera.
	var c := Node3D.new(); c.name = "Fuente"; c.position = Vector3(-80, 6, 70); r.add_child(c)
	for i in 2:
		var s := _concha_onda(Color(0.6, 0.85, 1.0)); s.name = "Onda%d" % i; c.add_child(s)

func _crear_sistema_joven() -> void:
	var r := Node3D.new(); add_child(r); raices[2] = r
	evento_cosmico = CatalogoEventosCosmicos.seleccionar(formacion, Partida.semilla)
	var e: Dictionary = mundo["datos_sistema"]["estrella"]
	var est := MeshInstance3D.new(); var sm := SphereMesh.new()
	var rad: float = clampf(e["radio_rsol"] * 2.4, 1.4, 6.0)
	sm.radius = rad; sm.height = rad * 2.0; est.mesh = sm
	var me := StandardMaterial3D.new(); me.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; me.albedo_color = e["color"]; me.emission_enabled = true; me.emission = e["color"] * 0.45
	est.material_override = me; r.add_child(est)
	# Disco de polvo y gas del que nacen los mundos.
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 5
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for i in 1800:
		var d := rng.randf_range(8.0, 48.0)
		var a := rng.randf() * TAU
		pos.append(Vector3(cos(a) * d, rng.randfn(0, 0.6), sin(a) * d))
		col.append(Color(0.9, 0.7, 0.5).lerp(Color(0.5, 0.6, 0.9), rng.randf()) * rng.randf_range(0.18, 0.55))
	r.add_child(_puntos(pos, col, 1.3))
	# El cuerpo 0 es el mundo objetivo que continuará en la toma de impacto.
	# El impactor principal se selecciona por masa, de forma determinista.
	indice_impactador_principal = -1
	var masa_mayor := -1.0
	for i in range(1, int(formacion["cuerpos"])):
		var masa_i := float(formacion["masas"][i]) if i < formacion["masas"].size() else 0.1
		if masa_i > masa_mayor:
			masa_mayor = masa_i
			indice_impactador_principal = i
	cuerpo_objetivo_sistema = null
	cuerpo_impactador_sistema = null
	planetas_sistema.clear()
	var planeta_objetivo: Dictionary = mundo["datos_sistema"]["planetas"][mundo["planeta"]]
	for i in int(formacion["cuerpos"]):
		var masa: float = float(formacion["masas"][i]) if i < formacion["masas"].size() else 0.2
		var nodo: Node3D
		var radio_cuerpo: float
		if i == 0:
			# Se usa la misma geometría del mundo que aparecerá después del impacto.
			nodo = FormasPlaneta.construir(planeta_objetivo, Partida.semilla + 99)
			radio_cuerpo = 0.72
			nodo.scale = Vector3.ONE * radio_cuerpo
		else:
			radio_cuerpo = 0.35 + 0.55 * sqrt(maxf(masa, 0.01))
			var esfera := MeshInstance3D.new()
			var malla := SphereMesh.new()
			malla.radius = 1.0
			malla.height = 2.0
			esfera.mesh = malla
			esfera.scale = Vector3.ONE * 0.68
			var material := StandardMaterial3D.new()
			material.albedo_color = Color(0.38, 0.27, 0.21).lerp(Color(0.72, 0.39, 0.22), clampf(masa, 0.0, 1.0))
			material.roughness = 1.0
			material.emission_enabled = true
			material.emission = Color(0.75, 0.24, 0.07) * 0.12
			esfera.material_override = material
			nodo = esfera
		var dist := 22.0 + float(i) * 5.2
		var excentricidad := 0.015 + 0.012 * float(i % 4)
		# La mayoría mantiene una inclinación moderada; el impactor principal
		# tiene una órbita excéntrica cuyo periastro pasa cerca del objetivo.
		var inclinacion := 0.0 if i == 0 else deg_to_rad(4.0 + float(i) * 2.2)
		var nodo_ascendente := float(i) * 0.73
		var fase_orbital := float(i) * 0.9 + 0.4
		if i == indice_impactador_principal:
			if str(evento_cosmico.get("id", CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO)) == CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
				# Solo el evento seleccionado como impacto recibe una órbita de encuentro.
				dist = 32.5
				excentricidad = 0.20
				inclinacion = deg_to_rad(15.0)
				nodo_ascendente = -3.025
				fase_orbital = -2.16
			else:
				# Los eventos sin contacto conservan una órbita amplia.
				dist = 34.0
				excentricidad = 0.07
				inclinacion = deg_to_rad(8.0 + float(i) * 1.5)
				nodo_ascendente = -1.85
				fase_orbital = 0.35
		nodo.set_meta("id_cuerpo", "protoplaneta_%02d" % i)
		nodo.set_meta("masa", masa)
		nodo.set_meta("radio_visual", radio_cuerpo)
		nodo.set_meta("dist", dist)
		nodo.set_meta("ang", fase_orbital)
		nodo.set_meta("vel", 0.35 / sqrt(dist / 22.0))
		nodo.set_meta("excentricidad", excentricidad)
		nodo.set_meta("inclinacion", inclinacion)
		nodo.set_meta("nodo_ascendente", nodo_ascendente)
		# Pista orbital tenue con orientación propia.
		var mo := StandardMaterial3D.new()
		mo.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		var color_pista := Color(0.5, 0.68, 0.82, 0.34)
		if i == 0:
			color_pista = Color(0.28, 0.78, 0.94, 0.48)
		elif i == indice_impactador_principal:
			color_pista = Color(0.96, 0.56, 0.24, 0.68)
		mo.albedo_color = color_pista
		mo.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mo.cull_mode = BaseMaterial3D.CULL_DISABLED
		mo.emission_enabled = true
		mo.emission = color_pista * 0.55
		mo.emission_energy_multiplier = 0.7
		mo.render_priority = 1
		var malla_orbita := ImmediateMesh.new()
		var normal_plano := Vector3.UP.rotated(Vector3.RIGHT, inclinacion)
		var ancho_pista := 0.34 if i != indice_impactador_principal else 0.48
		if i == 0: ancho_pista = 0.4
		malla_orbita.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP, mo)
		for segmento in range(97):
			var angulo_pista := TAU * float(segmento) / 96.0
			var punto_pista := _posicion_orbital(angulo_pista, dist, excentricidad, inclinacion, nodo_ascendente)
			var anterior := _posicion_orbital(angulo_pista - 0.01, dist, excentricidad, inclinacion, nodo_ascendente)
			var siguiente := _posicion_orbital(angulo_pista + 0.01, dist, excentricidad, inclinacion, nodo_ascendente)
			var tangente_pista := (siguiente - anterior).normalized()
			var lado_pista := normal_plano.cross(tangente_pista).normalized() * ancho_pista * 0.5
			malla_orbita.surface_add_vertex(punto_pista + lado_pista)
			malla_orbita.surface_add_vertex(punto_pista - lado_pista)
		malla_orbita.surface_end()
		var orbita := MeshInstance3D.new()
		orbita.name = "Orbita_%02d" % i
		orbita.mesh = malla_orbita
		orbita.material_override = mo
		r.add_child(orbita)
		nodo.position = _posicion_orbital(fase_orbital, dist, excentricidad, inclinacion, nodo_ascendente)
		r.add_child(nodo)
		planetas_sistema.append(nodo)
		if i == 0:
			cuerpo_objetivo_sistema = nodo
		if i == indice_impactador_principal:
			cuerpo_impactador_sistema = nodo
			radio_impactador = radio_cuerpo
	# Una onda entra al sistema desde fuera.
	var c := Node3D.new(); c.name = "Fuente"; c.position = Vector3(-130, 10, -70); r.add_child(c)
	for i in 2:
		var s2 := _concha_onda(Color(0.6, 0.85, 1.0)); s2.name = "Onda%d" % i; c.add_child(s2)

func _direccion_frontal_camara() -> Vector3:
	# La trayectoria se prepara antes de que la cámara termine de abandonar
	# el encuadre del sistema joven. No usar camara.position en ese instante:
	# apuntaría el impacto hacia una posición obsoleta y podría ocultarlo.
	var progreso_contacto := _suavizar_toma((T_PRIMER_CHOQUE - T_FASES[3]) / (T_FASES[4] - T_FASES[3]))
	var posicion_prevista := Vector3(0.0, 5.5, 17.0).lerp(
		Vector3(-1.5, 2.2, 7.8), progreso_contacto)
	if posicion_prevista.length_squared() < 0.001:
		posicion_prevista = Vector3(-0.3, 4.1, 13.2)
	return posicion_prevista.normalized()

func _distancia_contacto_total() -> float:
	return radio_objetivo + radio_impactador

func _distancia_final_impacto() -> float:
	var solapamiento := maxf(radio_impactador * FRACCION_SOLAPAMIENTO_IMPACTOR, 0.12)
	return maxf(_distancia_contacto_total() - solapamiento, radio_objetivo * 0.45)

func _crear_colision() -> void:
	# La escena de impacto reutiliza los dos cuerpos que se vieron en el sistema.
	# Si una prueba o una ruta de depuración salta fases, se prepara el sistema aquí.
	if not fases_preparadas.get(2, false):
		_preparar_fase(2)
	var r := Node3D.new(); r.name = "ColisionYEnfriamiento"; add_child(r); raices[3] = r
	var rng_fondo := RandomNumberGenerator.new()
	rng_fondo.seed = Partida.semilla + 211
	var estrellas := PackedVector3Array()
	var colores := PackedColorArray()
	for _i in 900:
		var direccion := Vector3(rng_fondo.randf_range(-1.0, 1.0), rng_fondo.randf_range(-1.0, 1.0), rng_fondo.randf_range(-1.0, 1.0))
		if direccion.length_squared() < 0.001: direccion = Vector3.UP
		direccion = direccion.normalized()
		estrellas.append(direccion * rng_fondo.randf_range(95.0, 175.0))
		var tono := Color(0.42, 0.53, 0.78).lerp(Color(0.9, 0.76, 0.56), rng_fondo.randf())
		colores.append(tono * rng_fondo.randf_range(0.36, 0.68))
	var fondo_estelar := _puntos(estrellas, colores, 1.8)
	fondo_estelar.name = "FondoEstelar"
	r.add_child(fondo_estelar)
	var bruma_azul := _luz_suave(Color(0.18, 0.32, 0.58), 64.0, 0.09)
	bruma_azul.name = "NebulosaLejanaAzul"
	bruma_azul.position = Vector3(-30.0, 12.0, -105.0)
	r.add_child(bruma_azul)
	var bruma_cobre := _luz_suave(Color(0.52, 0.24, 0.14), 58.0, 0.07)
	bruma_cobre.name = "NebulosaLejanaCobre"
	bruma_cobre.position = Vector3(40.0, -18.0, -115.0)
	r.add_child(bruma_cobre)
	if not is_instance_valid(cuerpo_objetivo_sistema):
		var planeta_objetivo: Dictionary = mundo["datos_sistema"]["planetas"][mundo["planeta"]]
		cuerpo_objetivo_sistema = FormasPlaneta.construir(planeta_objetivo, Partida.semilla + 99)
		cuerpo_objetivo_sistema.scale = Vector3.ONE * 0.42
	cuerpo_central = cuerpo_objetivo_sistema
	capa_fundida = MeshInstance3D.new()
	var sm := SphereMesh.new(); sm.radius = 0.52; sm.height = 1.04
	capa_fundida.mesh = sm
	var mf := StandardMaterial3D.new()
	mf.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mf.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mf.albedo_color = Color(1.0, 0.45, 0.12, 0.0)
	capa_fundida.material_override = mf
	capa_fundida.scale = Vector3.ONE * radio_objetivo * 0.92
	r.add_child(capa_fundida)
	luz_choque = OmniLight3D.new()
	luz_choque.light_color = Color(1.0, 0.6, 0.3)
	luz_choque.omni_range = 24.0
	luz_choque.light_energy = 0.0
	r.add_child(luz_choque)
	luz_relleno_mundo = OmniLight3D.new()
	luz_relleno_mundo.name = "LuzRellenoMundo"
	luz_relleno_mundo.light_color = Color(0.58, 0.72, 0.9)
	luz_relleno_mundo.light_energy = 2.8
	luz_relleno_mundo.omni_range = 28.0
	luz_relleno_mundo.omni_attenuation = 1.0
	luz_relleno_mundo.position = Vector3(-4.0, 5.0, 8.0)
	r.add_child(luz_relleno_mundo)
	# Disco temporal de material ligado: una parte del impacto permanece orbitando.
	disco_escombros = MeshInstance3D.new()
	disco_escombros.name = "DiscoEscombros"
	var malla_disco := TorusMesh.new()
	malla_disco.inner_radius = 2.55
	malla_disco.outer_radius = 2.7
	malla_disco.rings = 28
	malla_disco.ring_segments = 16
	disco_escombros.mesh = malla_disco
	disco_escombros.rotation.x = PI * 0.5
	disco_escombros.scale = Vector3(1.0, 0.025, 1.0)
	var material_disco := StandardMaterial3D.new()
	material_disco.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material_disco.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material_disco.albedo_color = Color(0.8, 0.32, 0.12, 0.0)
	disco_escombros.material_override = material_disco
	disco_escombros.visible = false
	r.add_child(disco_escombros)
	var fuente_impacto := Node3D.new()
	fuente_impacto.name = "Fuente"
	r.add_child(fuente_impacto)
	for i in 2:
		var onda_impacto := _concha_onda(Color(0.68, 0.82, 1.0))
		onda_impacto.name = "Onda%d" % i
		fuente_impacto.add_child(onda_impacto)
	if not is_instance_valid(cuerpo_impactador_sistema):
		var esfera := MeshInstance3D.new()
		var malla := SphereMesh.new(); malla.radius = 1.0; malla.height = 2.0
		esfera.mesh = malla
		var material := StandardMaterial3D.new(); material.albedo_color = Color(0.65, 0.32, 0.18); material.roughness = 1.0
		esfera.material_override = material
		cuerpo_impactador_sistema = esfera
		radio_impactador = 0.7
	var masa_objetivo := float(formacion["masas"][0]) if formacion.get("masas", []).size() > 0 else 1.0
	var masa_impactador := float(formacion["masas"][indice_impactador_principal]) if indice_impactador_principal >= 0 and indice_impactador_principal < formacion.get("masas", []).size() else 0.35
	resultado_impacto = _generar_resultado_impacto(masa_objetivo, masa_impactador, Partida.semilla)
	var normal_impacto := _direccion_frontal_camara()
	var tangente := Vector3.UP.cross(normal_impacto).normalized()
	if tangente.length_squared() < 0.01: tangente = Vector3.RIGHT
	var inicio := normal_impacto * (_distancia_contacto_total() + 4.0)
	var fin := normal_impacto * _distancia_final_impacto()
	# Conserva una pequeña componente lateral, pero atraviesa la silueta objetivo.
	var control := inicio.lerp(fin, 0.5) + tangente * radio_impactador * 0.18 + Vector3.UP * radio_impactador * 0.10
	proyectiles.clear()
	proyectiles.append({
		"nodo": cuerpo_impactador_sistema,
		"inicio": inicio,
		"fin": fin,
		"control": control,
		"t_llegada": T_PRIMER_CHOQUE,
		"t_salida": 20.5,
		"hecho": false,
		"radio": radio_impactador,
		"masa": masa_impactador,
		"tipo_evento": str(evento_cosmico.get("id", CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO)),
	})

func _generar_resultado_impacto(masa_objetivo: float, masa_impactador: float, semilla: int) -> Dictionary:
	var rng := RandomNumberGenerator.new()
	rng.seed = semilla + 413
	var angulo := float(evento_cosmico.get("angulo_grados", rng.randf_range(22.0, 62.0)))
	var relacion := clampf(masa_impactador / maxf(masa_objetivo, 0.001), 0.05, 1.5)
	var tipo_evento := str(evento_cosmico.get("id", CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO))
	if tipo_evento != CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
		return {
			"tipo": tipo_evento,
			"angulo_grados": angulo,
			"relacion_masas": relacion,
			"fraccion_reacretada": 1.0,
			"fraccion_ligada": 0.0,
			"fraccion_escapa": 0.0,
			"masa_total_relativa": masa_objetivo + masa_impactador,
		}
	var velocidad_relativa := float(evento_cosmico.get("velocidad_relativa", 1.0))
	var reparto := ModeloColisionCosmica.calcular_reparto(
		masa_objetivo, [masa_impactador], angulo, velocidad_relativa, semilla
	)
	reparto["tipo"] = "fusion_acrecion" if angulo < 40.0 else "impacto_rasante"
	reparto["angulo_grados"] = angulo
	reparto["relacion_masas"] = relacion
	return reparto

func _activar_colision(mostrar_impactor: bool = true) -> void:
	var raiz: Node3D = raices.get(3)
	if not is_instance_valid(raiz):
		return
	var capturar_posicion_orbital := false
	var posicion_orbital_relativa := Vector3.ZERO
	if is_instance_valid(cuerpo_objetivo_sistema) and is_instance_valid(cuerpo_impactador_sistema):
		if cuerpo_objetivo_sistema.get_parent() != raiz and cuerpo_impactador_sistema.get_parent() != raiz:
			capturar_posicion_orbital = true
			posicion_orbital_relativa = cuerpo_impactador_sistema.position - cuerpo_objetivo_sistema.position
	if is_instance_valid(cuerpo_central):
		if cuerpo_central.get_parent() != raiz:
			var padre_objetivo := cuerpo_central.get_parent()
			if padre_objetivo != null: padre_objetivo.remove_child(cuerpo_central)
			raiz.add_child(cuerpo_central)
		cuerpo_central.position = Vector3.ZERO
		cuerpo_central.scale = Vector3.ONE * radio_objetivo
		cuerpo_central.visible = true
	if mostrar_impactor:
		if not is_instance_valid(cuerpo_impactador_sistema) or cuerpo_impactador_sistema.is_queued_for_deletion():
			var esfera := MeshInstance3D.new()
			var malla := SphereMesh.new()
			malla.radius = 1.0
			malla.height = 2.0
			esfera.mesh = malla
			var material := StandardMaterial3D.new()
			material.albedo_color = Color(0.65, 0.32, 0.18)
			material.roughness = 1.0
			material.emission_enabled = true
			material.emission = Color(0.8, 0.22, 0.06) * 0.18
			esfera.material_override = material
			cuerpo_impactador_sistema = esfera
		if cuerpo_impactador_sistema.get_parent() != raiz:
			var padre_impactor := cuerpo_impactador_sistema.get_parent()
			if padre_impactor != null: padre_impactor.remove_child(cuerpo_impactador_sistema)
			raiz.add_child(cuerpo_impactador_sistema)
		cuerpo_impactador_sistema.scale = Vector3.ONE * radio_impactador
		if proyectiles.is_empty():
			var normal := Vector3(0.62, 0.24, 0.74).normalized()
			var tangente := Vector3.UP.cross(normal).normalized()
			var inicio_fallback := normal * (radio_objetivo + radio_impactador + 4.0)
			var fin_fallback := normal * _distancia_final_impacto()
			var control_fallback := inicio_fallback.lerp(fin_fallback, 0.5) + tangente * radio_impactador * 0.18 + Vector3.UP * radio_impactador * 0.10
			proyectiles.append({"nodo": cuerpo_impactador_sistema, "inicio": inicio_fallback, "fin": fin_fallback, "control": control_fallback, "t_llegada": T_PRIMER_CHOQUE, "t_salida": 20.5, "hecho": false, "radio": radio_impactador, "masa": 0.35, "tipo_evento": str(evento_cosmico.get("id", CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO))})
		var p: Dictionary = proyectiles[0]
		p["nodo"] = cuerpo_impactador_sistema
		if not p.has("inicio_base"):
			# En el primer traslado se conserva la posición orbital real del impactor
			# respecto al objetivo; no aparece teletransportado en el plano cercano.
			var inicio_orbital := posicion_orbital_relativa if capturar_posicion_orbital else Vector3.ZERO
			var normal_orbital := inicio_orbital.normalized()
			if normal_orbital.length_squared() < 0.01: normal_orbital = Vector3(0.62, 0.24, 0.74).normalized()
			var distancia_contacto := _distancia_contacto_total()
			var inicio_relativo := inicio_orbital
			if inicio_relativo.length() < distancia_contacto + 1.2:
				inicio_relativo = normal_orbital * (distancia_contacto + 1.2)
			var tangente_orbital := Vector3.UP.cross(normal_orbital).normalized()
			if tangente_orbital.length_squared() < 0.01: tangente_orbital = Vector3.RIGHT
			var tipo_evento := str(p.get("tipo_evento", CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO))
			var fin_relativo: Vector3
			var control_relativo: Vector3
			if tipo_evento == CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
				# Se conserva el punto orbital de partida, pero la curva termina en la
				# cara visible del mundo y penetra la superficie, no solo la envolvente.
				var direccion_visible := _direccion_frontal_camara()
				var tangente_visible := Vector3.UP.cross(direccion_visible).normalized()
				if tangente_visible.length_squared() < 0.01:
					tangente_visible = Vector3.RIGHT
				fin_relativo = direccion_visible * _distancia_final_impacto()
				control_relativo = inicio_relativo.lerp(fin_relativo, 0.5) + tangente_visible * radio_impactador * 0.035
			else:
				# Curva de pasada: extremos opuestos y periastro separado de la superficie.
				var margen := float(evento_cosmico.get("margen_pasada", 0.7))
				var radio_pasada := distancia_contacto + margen
				var longitud := maxf(inicio_relativo.length(), radio_pasada + 2.0)
				inicio_relativo = normal_orbital * longitud
				fin_relativo = -normal_orbital * longitud
				control_relativo = tangente_orbital * (radio_pasada * 2.0)
			p["inicio_base"] = inicio_relativo
			p["fin_base"] = fin_relativo
			p["control_base"] = control_relativo
			p["margen_solapamiento"] = radio_impactador * FRACCION_SOLAPAMIENTO_IMPACTOR
		p["inicio"] = p["inicio_base"]
		p["fin"] = p["fin_base"]
		p["control"] = p["control_base"]
		p["hecho"] = false
		cuerpo_impactador_sistema.position = p["inicio"]
		cuerpo_impactador_sistema.visible = true
		if choques_hechos > 0:
			_limpiar_rotura_visual()
			for dato in fragmentos_acrecion:
				if is_instance_valid(dato.get("nodo")): dato["nodo"].queue_free()
			fragmentos_acrecion.clear()
			for luna in lunas_nodos:
				if is_instance_valid(luna): luna.queue_free()
			lunas_nodos.clear()
			for hijo in raiz.get_children():
				if hijo.name == "MarcaAcrecion" or str(hijo.name).begins_with("Fragmento_"):
					hijo.queue_free()
			for pa in particulas:
				if is_instance_valid(pa): pa.queue_free()
			particulas.clear()
			choques_hechos = 0
		if is_instance_valid(disco_escombros):
			disco_escombros.visible = false
			disco_escombros.scale = Vector3(1.0, 0.035, 1.0)
			(disco_escombros.material_override as StandardMaterial3D).albedo_color.a = 0.0
		if is_instance_valid(capa_fundida):
			(capa_fundida.material_override as StandardMaterial3D).albedo_color.a = 0.0
		if is_instance_valid(luz_choque): luz_choque.light_energy = 0.0
	else:
		if is_instance_valid(cuerpo_impactador_sistema):
			cuerpo_impactador_sistema.visible = false
	if is_instance_valid(disco_escombros):
		# La banda toroidal perfecta se reserva para una futura disrupción de disco;
		# un impacto ordinario deja fragmentos discretos, no un aro geométrico uniforme.
		disco_escombros.visible = false

const FONDO_ORIGEN := {
	"fumarola_hidrotermal": Color(0.01, 0.03, 0.07), "poza_de_marea": Color(0.05, 0.09, 0.08), "poza_termal": Color(0.07, 0.06, 0.04),
	"oceano_bajo_hielo": Color(0.02, 0.05, 0.1), "gotas_atmosfericas": Color(0.14, 0.09, 0.05)}
var celula_cin: Node3D
var onda_origen: MeshInstance3D

func _crear_origen() -> void:
	# Escena final: en el agua oscura, junto a una fuente de calor, una célula siente el primer pulso.
	var r := Node3D.new(); add_child(r); raices[5] = r
	var rng := RandomNumberGenerator.new(); rng.seed = Partida.semilla + 31
	var fuente := MeshInstance3D.new(); var cm := CylinderMesh.new(); cm.top_radius = 0.5; cm.bottom_radius = 2.2; cm.height = 4.0; fuente.mesh = cm
	var mf := StandardMaterial3D.new(); mf.albedo_color = Color(0.07, 0.05, 0.06); mf.roughness = 1.0; fuente.material_override = mf
	fuente.position = Vector3(2.5, -3.6, -1.0); r.add_child(fuente)
	var brillo := _luz_suave(Color(1.0, 0.55, 0.2), 9.0, 0.7); brillo.position = Vector3(2.5, -1.4, -1.2); r.add_child(brillo)
	var luz_f := OmniLight3D.new(); luz_f.light_color = Color(1.0, 0.6, 0.3); luz_f.light_energy = 2.4; luz_f.omni_range = 14.0; luz_f.position = Vector3(2.5, -1.2, -0.5); r.add_child(luz_f)
	var pos := PackedVector3Array(); var col := PackedColorArray()
	for i in 260:
		pos.append(Vector3(rng.randfn(0, 7), rng.randfn(0, 3.5), rng.randfn(-2, 5)))
		var k := rng.randi() % 3
		col.append([Color(1.0, 0.85, 0.3), Color(0.5, 0.95, 0.5), Color(1.0, 0.55, 0.75)][k] * rng.randf_range(0.4, 0.9))
	r.add_child(_puntos(pos, col, 3.0))
	var cel := Criatura.new(); cel.aplicar_ahora(Genoma.inicial(Partida.semilla))
	celula_cin = cel; celula_cin.scale = Vector3.ONE * 0.4
	celula_cin.position = Vector3(-0.4, 0.2, 3.0); r.add_child(celula_cin)
	onda_origen = _concha_onda(Color(0.6, 0.9, 1.0)); onda_origen.position = Vector3(-40.0, 0.0, -10.0); r.add_child(onda_origen)

func _crear_ui() -> void:
	var cl := CanvasLayer.new(); cl.layer = 60; add_child(cl)
	# Omitir nunca exige confirmación ni un resumen modal: entrega directamente el control.
	boton_saltar = TemaHud.boton("Omitir", 20)
	boton_saltar.tooltip_text = "Omitir la cinemática y entrar directamente al juego"
	boton_saltar.focus_mode = Control.FOCUS_ALL
	boton_saltar.custom_minimum_size = Vector2(150, 56)
	boton_saltar.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	boton_saltar.offset_left = -190.0; boton_saltar.offset_right = -20.0; boton_saltar.offset_top = 18.0; boton_saltar.offset_bottom = 74.0
	boton_saltar.add_theme_font_size_override("font_size", 22)
	boton_saltar.modulate = Color(1, 1, 1, 0.82)
	boton_saltar.pressed.connect(_saltar_cinematica)
	cl.add_child(boton_saltar)
	titulo = Label.new(); titulo.text = "E C O S   D E L   C O S M O S"; titulo.set_anchors_preset(Control.PRESET_CENTER)
	titulo.offset_left = -560.0; titulo.offset_right = 560.0; titulo.offset_top = -200.0; titulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titulo.add_theme_font_size_override("font_size", 54); titulo.add_theme_color_override("font_color", Color(0.8, 0.95, 1.0))
	titulo.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9)); titulo.modulate.a = 0.0; cl.add_child(titulo)
	etiqueta_evento = Label.new()
	etiqueta_evento.set_anchors_preset(Control.PRESET_CENTER)
	etiqueta_evento.offset_left = -520.0; etiqueta_evento.offset_right = 520.0
	etiqueta_evento.offset_top = -260.0; etiqueta_evento.offset_bottom = -220.0
	etiqueta_evento.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	etiqueta_evento.add_theme_font_size_override("font_size", 20)
	etiqueta_evento.add_theme_color_override("font_color", Color(0.88, 0.82, 0.70))
	etiqueta_evento.add_theme_color_override("font_shadow_color", Color(0.02, 0.025, 0.035, 0.95))
	etiqueta_evento.add_theme_constant_override("shadow_offset_x", 2)
	etiqueta_evento.add_theme_constant_override("shadow_offset_y", 2)
	etiqueta_evento.visible = false
	cl.add_child(etiqueta_evento)

func _etiquetar_evento_cosmico() -> void:
	if not is_instance_valid(etiqueta_evento):
		return
	match str(evento_cosmico.get("id", "")):
		CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
			etiqueta_evento.text = tr("CIN_EVENT_IMPACT")
			etiqueta_evento.add_theme_color_override("font_color", Color(0.96, 0.80, 0.62))
		CatalogoEventosCosmicos.ENCUENTRO_CERCANO:
			etiqueta_evento.text = tr("CIN_EVENT_CLOSE_PASS")
			etiqueta_evento.add_theme_color_override("font_color", Color(0.70, 0.86, 0.94))
		CatalogoEventosCosmicos.SIN_GRAN_COLISION:
			etiqueta_evento.text = tr("CIN_EVENT_NO_COLLISION")
			etiqueta_evento.add_theme_color_override("font_color", Color(0.82, 0.84, 0.78))
		_:
			etiqueta_evento.text = tr("CIN_EVENT_UNKNOWN")

## Al salir de la cinemática se detiene su música y se suelta el stream OGG.
## El reproductor pertenece a esta escena, no al gestor persistente Sonido.
func _liberar_audio() -> void:
	if is_instance_valid(musica):
		musica.stop()
		musica.stream = null

func _exit_tree() -> void:
	_liberar_audio()

func _crear_audio() -> void:
	musica = AudioStreamPlayer.new()
	musica.stream = load("res://audio/tema_cinematica.ogg")
	musica.bus = &"MusicaCinematica"
	add_child(musica)
	# La ganancia va al bus dedicado, no a volume_db del reproductor.
	var indice_bus := AudioServer.get_bus_index("MusicaCinematica")
	if indice_bus >= 0:
		AudioServer.set_bus_volume_db(indice_bus, float(Sonido.recetas("musica").get("tema_cinematica", {}).get("db", -11.0)))
	if musica.stream:
		musica.play()

# ------------------------------------------------------------------ control de fases
func _mostrar_fase(i: int) -> void:
	_preparar_fase(i)
	if i == 3:
		_activar_colision(true)
	elif i == 4:
		_activar_colision(false)
	fase = i
	if is_instance_valid(etiqueta_evento):
		etiqueta_evento.visible = i == 3
		if i == 3:
			_etiquetar_evento_cosmico()
	for k in raices:
		raices[k].visible = (k == i or (i == 4 and k == 3))
	var luz_estrella := get_node_or_null("LuzEstrella") as Node3D
	if is_instance_valid(luz_estrella):
		luz_estrella.visible = (i == 2)
	var luz_sol := get_node_or_null("LuzSol") as Node3D
	if is_instance_valid(luz_sol):
		luz_sol.visible = (i == 3 or i == 4)
	if is_instance_valid(luz_relleno_mundo):
		luz_relleno_mundo.visible = (i == 3 or i == 4)
	env.background_color = FONDO_ORIGEN[entorno["tipo"]] if i == 5 else Color(0.008, 0.01, 0.02)
	if i == 4:
		_enfriar_mundo()
	_liberar_fases_anteriores(i)

func _asegurar_cuerpo_central() -> bool:
	if is_instance_valid(cuerpo_central) and not cuerpo_central.is_queued_for_deletion():
		return true
	if not raices.has(3) or not is_instance_valid(raices[3]):
		return false
	# Recuperación defensiva: la fase de mundo nunca debe quedarse con un encuadre vacío
	# si una transición libera o invalida el nodo visual del objetivo.
	var planeta_objetivo: Dictionary = mundo["datos_sistema"]["planetas"][mundo["planeta"]]
	cuerpo_central = FormasPlaneta.construir(planeta_objetivo, Partida.semilla + 99)
	cuerpo_central.name = "MundoRemanenteRecuperado"
	cuerpo_central.position = Vector3.ZERO
	cuerpo_central.scale = Vector3.ONE * radio_objetivo
	raices[3].add_child(cuerpo_central)
	return true

func _enfriar_mundo() -> void:
	_limpiar_rotura_visual()
	if not _asegurar_cuerpo_central():
		push_error("No se pudo recuperar el cuerpo central para la fase de enfriamiento.")
		return
	cuerpo_central.scale = Vector3.ONE * 2.6 * 1.25
	capa_fundida.scale = Vector3.ONE * 2.6 * 1.25 * 1.02
	(capa_fundida.material_override as StandardMaterial3D).albedo_color.a = 0.0
	for p in proyectiles:
		if is_instance_valid(p.get("nodo")):
			p["nodo"].visible = false
	for pa in particulas:
		if is_instance_valid(pa):
			pa.emitting = false
			pa.visible = false
	if is_instance_valid(disco_escombros):
		disco_escombros.visible = false
		disco_escombros.scale = Vector3(1.55, 0.035, 1.55)
		(disco_escombros.material_override as StandardMaterial3D).albedo_color.a = 0.0
	var factor_orbita := (2.6 * 1.25) / radio_objetivo
	for dato in fragmentos_acrecion:
		if str(dato.get("tipo", "")) in ["ligado", "orbital"]:
			dato["orbita"] = float(dato.get("orbita_base", dato.get("orbita", radio_objetivo * 1.6))) * factor_orbita
	_crear_lunas(true)

func _crear_lunas(listas: bool) -> void:
	for n in lunas_nodos:
		if is_instance_valid(n): n.queue_free()
	lunas_nodos.clear()
	var r: Node3D = raices[3]
	var i := 0
	for d in formacion.get("datos_lunas", []):
		var nodo := MeshInstance3D.new(); var s := SphereMesh.new(); var rr: float = 0.5 * d["radio_rel"] * 2.6 * 1.25 * 1.1
		s.radius = rr; s.height = rr * 2.0; nodo.mesh = s
		var m := StandardMaterial3D.new(); m.albedo_color = Color(0.55, 0.53, 0.5).lerp(Color(0.7, 0.62, 0.55), float(i % 3) / 3.0); m.roughness = 1.0
		nodo.material_override = m
		nodo.set_meta("orb", float(d["orbita_rel"]) * 2.6 * 1.25 * 0.5 + 1.4); nodo.set_meta("ang", float(i) * 2.1); nodo.set_meta("sent", d["sentido"]); nodo.set_meta("incl", 0.12 * float(i % 3))
		r.add_child(nodo); lunas_nodos.append(nodo); i += 1

## Interfaz de la ConsolaAdmin para inspeccionar y recorrer la apertura sin reiniciar.
func admin_estado() -> Dictionary:
	return {"escena": "cinematica_inicio", "fase": fase, "tiempo": snappedf(t, 0.1), "terminado": terminado, "semilla": Partida.semilla, "evento_cosmico": str(evento_cosmico.get("id", "sin_seleccionar"))}

func admin_ejecutar(comando: String, args: Array) -> String:
	match comando:
		"fase":
			if args.is_empty(): return "Fases: 0 expansión, 1 galaxia, 2 sistema joven, 3 impactos, 4 mundo enfriado, 5 origen celular."
			var destino := clampi(int(args[0]), 0, 5)
			terminado = false
			en_montaje = false
			t = T_FASES[destino]
			_mostrar_fase(destino)
			boton_saltar.visible = true
			_mover_camara()
			return "Vista trasladada a fase %d (%s)." % [destino, ["expansión", "galaxia", "sistema joven", "impactos", "mundo", "origen celular"][destino]]
		"omitir_cinematica":
			_saltar_cinematica()
			return "Se solicitó omitir la cinemática y entrar en la etapa inicial."
		_ :
			return "Comando no disponible durante la cinemática: %s. Usa fase [0-5] u omitir_cinematica." % comando

func _process(delta: float) -> void:
	if terminado: return
	t += delta
	if not en_montaje:
		_orquestar()
	_animar_expansion_primordial()
	_animar_ondas()
	_animar_sistema(delta)
	_animar_colision(delta)
	_animar_acrecion(delta)
	_animar_origen()
	_mover_camara()
	for n in lunas_nodos:
		var a: float = n.get_meta("ang") + delta * 0.6 * n.get_meta("sent") / sqrt(n.get_meta("orb") / 4.0)
		n.set_meta("ang", a)
		var o: float = n.get_meta("orb"); var inc: float = n.get_meta("incl")
		n.position = Vector3(cos(a) * o, sin(a) * o * inc, sin(a) * o)
	if captura: _capturar()
	if not en_montaje and t >= DURACION: _terminar()

func _animar_expansion_primordial() -> void:
	if fase != 0 or not raices.has(0):
		return
	var progreso := _suavizar_toma(t / 7.0)
	var suave := progreso * progreso * (3.0 - 2.0 * progreso)
	var escala := lerpf(0.12, 1.0, suave)
	raices[0].scale = Vector3.ONE * escala

func _orquestar() -> void:
	# Preparar la siguiente fase con antelación y liberar la anterior al terminar el fundido.
	for k in range(1, T_FASES.size()):
		if fase < k and t >= T_FASES[k] - 2.5:
			_preparar_fase(k)
		if t >= T_FASES[k] - 0.75 and fase < k and not transicion.ocupada:
			var destino := k
			transicion.salto(camara, func(): _mostrar_fase(destino))
			break

func _animar_ondas() -> void:
	# Frentes esféricos: radio crece a velocidad constante; la amplitud cae como 1/r (energía repartida en la esfera).
	for k in raices:
		var fuente: Node = raices[k].get_node_or_null("Fuente")
		if fuente == null or not raices[k].visible: continue
		var vel: float = [28.0, 24.0, 10.0, 18.0][mini(k, 3)]
		var sep: float = [34.0, 24.0, 18.0, 18.0][mini(k, 3)]
		for ch in fuente.get_children():
			# En la fase de impactos el frente esférico a escala planetaria tapa el encuadre
			# en Compatibility; el choque se comunica con fragmentos, polvo y reacreción.
			# La propagación lógica se conserva, pero no se dibuja una concha gigante.
			ch.visible = (k != 3)
			var i: int = int(str(ch.name).trim_prefix("Onda"))
			var radio: float = fmod(maxf(t - 0.4 * float(i), 0.0) * vel + float(i) * sep, 360.0)
			ch.scale = Vector3.ONE * maxf(radio, 0.1)
			var a: float
			if k == 2:
				a = clampf(0.45 / (radio * 0.18 + 10.0), 0.0, 0.045)
			else:
				# En galaxia e impactos, la onda acompaña la escena sin dibujar anillos dominantes.
				a = clampf(0.55 / (radio * 0.18 + 6.0), 0.0, 0.06)
			a *= clampf((360.0 - radio) / 80.0, 0.0, 1.0)
			(ch.material_override as ShaderMaterial).set_shader_parameter("alfa", a)

func _animar_origen() -> void:
	if fase != 5: return
	var u := t - 34.2
	celula_cin.position.y = 0.2 + sin(t * 1.3) * 0.05
	# El pulso nace lejos y cruza la escena; al pasar por la célula, ésta se estremece.
	var radio := maxf(t - 35.2, 0.0) * 34.0
	onda_origen.scale = Vector3.ONE * maxf(radio, 0.1)
	var dist := onda_origen.position.distance_to(celula_cin.position)
	var a := clampf(1.0 - radio / 140.0, 0.0, 1.0) * 0.8 if radio > 0.0 else 0.0
	(onda_origen.material_override as ShaderMaterial).set_shader_parameter("alfa", a)
	var sacudida := clampf(1.0 - absf(radio - dist) / 3.0, 0.0, 1.0)
	celula_cin.scale = Vector3.ONE * 0.4 * (1.0 + 0.2 * sacudida * sin(t * 50.0))
	(celula_cin as Criatura).estrem = sacudida
	celula_cin.position.x = -0.4 + 0.05 * sacudida * sin(t * 70.0)
	if t > 37.4: titulo.modulate.a = clampf((t - 37.4) / 1.6, 0.0, 1.0)
	_u_unused(u)

func _u_unused(_u: float) -> void: pass

func _posicion_orbital(angulo: float, semieje: float, excentricidad: float, inclinacion: float, nodo_ascendente: float) -> Vector3:
	var radio := semieje * (1.0 - excentricidad * excentricidad) / (1.0 + excentricidad * cos(angulo))
	var punto := Vector3(cos(angulo) * radio, 0.0, sin(angulo) * radio)
	punto = punto.rotated(Vector3.UP, nodo_ascendente)
	punto = punto.rotated(Vector3.RIGHT, inclinacion)
	return punto

func _animar_sistema(delta: float) -> void:
	if fase != 2: return
	for n in planetas_sistema:
		var a: float = float(n.get_meta("ang")) + delta * float(n.get_meta("vel"))
		n.set_meta("ang", a)
		var semieje: float = float(n.get_meta("dist"))
		var excentricidad: float = float(n.get_meta("excentricidad"))
		var inclinacion: float = float(n.get_meta("inclinacion"))
		var nodo_ascendente: float = float(n.get_meta("nodo_ascendente"))
		n.position = _posicion_orbital(a, semieje, excentricidad, inclinacion, nodo_ascendente)

func _animar_colision(delta: float) -> void:
	if fase != 3: return
	for p in proyectiles:
		if p["hecho"] or fase == 4: continue
		if not is_instance_valid(p["nodo"]): continue
		var u := clampf((t - p["t_salida"]) / (p["t_llegada"] - p["t_salida"]), 0.0, 1.0)
		var ease_u := u * u
		var inversa := 1.0 - ease_u
		var inicio_trayectoria: Vector3 = p["inicio"]
		var control_trayectoria: Vector3 = p["control"]
		var fin_trayectoria: Vector3 = p["fin"]
		p["nodo"].position = inicio_trayectoria * inversa * inversa + control_trayectoria * 2.0 * inversa * ease_u + fin_trayectoria * ease_u * ease_u
		if u >= 1.0:
			p["hecho"] = true
			if str(p.get("tipo_evento", CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO)) == CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
				_impacto(p)
			else:
				_registrar_pasada_sin_contacto(p)
	if luz_choque.light_energy > 0.0:
		luz_choque.light_energy = maxf(0.0, luz_choque.light_energy - delta * 14.0)
	var mf := capa_fundida.material_override as StandardMaterial3D
	if choques_hechos > 0 and fase == 3:
		var ultimo := T_PRIMER_CHOQUE
		for proyectil in proyectiles:
			ultimo = maxf(ultimo, float(proyectil["t_llegada"]))
		var calor := 0.0
		if t >= ultimo: calor = clampf(1.0 - (t - ultimo) / 6.0, 0.0, 1.0)
		else: calor = 0.6
		mf.albedo_color.a = calor * 0.10

## Un encuentro cercano o una pasada amplia no se convierten en impacto.
## La malla solo recibe una deformación de marea breve y reversible.
func _registrar_pasada_sin_contacto(p: Dictionary) -> void:
	var tipo_evento := str(p.get("tipo_evento", CatalogoEventosCosmicos.ENCUENTRO_CERCANO))
	if is_instance_valid(cuerpo_central):
		var escala_base := Vector3.ONE * radio_objetivo
		var factor := 1.045 if tipo_evento == CatalogoEventosCosmicos.ENCUENTRO_CERCANO else 1.015
		cuerpo_central.scale = escala_base * Vector3(factor, 1.0 / factor, 1.0)
		var marea := create_tween()
		marea.tween_property(cuerpo_central, "scale", escala_base, 1.8).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	var cuerpo: Node3D = p.get("nodo")
	if is_instance_valid(cuerpo):
		var fin_pasada: Vector3 = p.get("fin", Vector3.ZERO)
		var salida := fin_pasada + fin_pasada.normalized() * 8.0
		var retirada := create_tween().set_parallel(true)
		retirada.tween_property(cuerpo, "position", salida, 1.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		retirada.tween_property(cuerpo, "scale", Vector3.ONE * radio_impactador * 0.55, 1.6)

func _impacto(p: Dictionary) -> void:
	choques_hechos += 1
	luz_choque.light_energy = 4.5
	var escala_final := Vector3.ONE * (radio_objetivo * (1.06 + 0.04 * float(p.get("masa", 0.4))))
	# La superficie se fragmenta durante el contacto. Los fragmentos son una
	# aproximación visual determinista y limitada, no una simulación hidrodinámica.
	_crear_rotura_visual(p, escala_final)
	var impactor: Node3D = p["nodo"]
	if is_instance_valid(impactor):
		var salida_impactor := create_tween()
		salida_impactor.tween_property(impactor, "scale", Vector3.ZERO, 0.32).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
		salida_impactor.tween_callback(impactor.queue_free)
	var r: Node3D = raices[3]
	# Onda local breve: el contacto se comunica por deformación y eyección, no por un anillo gigante.
	var sh := _concha_onda(Color(0.92, 0.48, 0.24)); sh.position = p["fin"]; r.add_child(sh)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(sh, "scale", Vector3.ONE * 0.92, 0.5).from(Vector3.ONE * 0.55).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tw.tween_method(func(v): (sh.material_override as ShaderMaterial).set_shader_parameter("alfa", v), 0.09, 0.0, 0.5)
	tw.chain().tween_callback(sh.queue_free)
	if is_instance_valid(disco_escombros):
		disco_escombros.visible = false
		(disco_escombros.material_override as StandardMaterial3D).albedo_color.a = 0.0
	# Escombros finitos y acotados para Compatibility/móvil.
	var pa := CPUParticles3D.new(); pa.one_shot = true; pa.amount = maxi(16, int(round(64.0 * Ajustes.factor_particulas()))); pa.lifetime = 4.0; pa.explosiveness = 1.0
	pa.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE; pa.emission_sphere_radius = 0.45
	pa.direction = (p["fin"] as Vector3).normalized(); pa.spread = 105.0
	pa.initial_velocity_min = 2.5; pa.initial_velocity_max = 8.5; pa.gravity = Vector3.ZERO
	pa.damping_min = 0.6; pa.damping_max = 1.6; pa.scale_amount_min = 0.45; pa.scale_amount_max = 1.3
	var pm := SphereMesh.new(); pm.radius = 0.075; pm.height = 0.15; pm.radial_segments = 6; pm.rings = 3
	var mat := StandardMaterial3D.new(); mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED; mat.albedo_color = Color(1.0, 0.7, 0.35)
	pm.material = mat; pa.mesh = pm; pa.position = p["fin"]
	r.add_child(pa); pa.emitting = true; particulas.append(pa)
	_crear_acrecion(p)

## Dispersa fragmentos rocosos de baja resolución y luego deja visible el remanente.
## La cantidad depende de la relación de masas; no intenta resolver la física interna del impacto.
func _crear_rotura_visual(impacto: Dictionary, escala_final: Vector3) -> void:
	if not is_instance_valid(cuerpo_central) or not raices.has(3):
		return
	_limpiar_rotura_visual()
	var raiz: Node3D = raices[3]
	var direccion_impacto: Vector3 = impacto.get("fin", Vector3.FORWARD)
	direccion_impacto = direccion_impacto.normalized()
	if direccion_impacto.length_squared() < 0.001:
		direccion_impacto = Vector3.FORWARD
	var rng := RandomNumberGenerator.new()
	rng.seed = int(Partida.semilla) + choques_hechos * 313 + 71
	var masas_formacion: Array = formacion.get("masas", [1.0])
	var masa_objetivo_fractura := 1.0
	if not masas_formacion.is_empty():
		masa_objetivo_fractura = maxf(float(masas_formacion[0]), 0.001)
	var relacion := clampf(float(impacto.get("masa", 0.4)) / masa_objetivo_fractura, 0.05, 1.5)
	var factor_calidad := Ajustes.factor_particulas()
	var presupuesto_fragmentos := int(resultado_impacto.get("cantidad_fragmentos", 16))
	var cantidad := clampi(int(round(float(presupuesto_fragmentos) * factor_calidad)), 10, 24)
	cuerpo_central.visible = false
	for i in cantidad:
		var direccion := Vector3(rng.randf_range(-1.0, 1.0), rng.randf_range(-1.0, 1.0), rng.randf_range(-1.0, 1.0)).normalized()
		if direccion.length_squared() < 0.001:
			direccion = Vector3.UP
		# Algo más de eyección en el hemisferio que recibió el impacto.
		if i % 2 == 0:
			direccion = (direccion + direccion_impacto * 0.85).normalized()
		var roca := MeshInstance3D.new()
		roca.name = "FragmentoRotura_%02d" % i
		var malla := SphereMesh.new()
		malla.radius = 1.0
		malla.height = 2.0
		malla.radial_segments = 6
		malla.rings = 3
		roca.mesh = malla
		var material := StandardMaterial3D.new()
		material.roughness = 1.0
		material.albedo_color = Color(0.22, 0.14, 0.12).lerp(Color(0.78, 0.36, 0.18), rng.randf_range(0.1, 0.8))
		material.emission_enabled = true
		material.emission = Color(1.0, 0.24, 0.07) * rng.randf_range(0.05, 0.16)
		roca.material_override = material
		var tamano := rng.randf_range(0.18, 0.34) * (1.0 + minf(relacion, 0.8) * 0.22)
		roca.scale = Vector3(tamano * rng.randf_range(0.75, 1.35), tamano * rng.randf_range(0.55, 1.05), tamano * rng.randf_range(0.75, 1.3))
		roca.position = direccion * radio_objetivo * rng.randf_range(0.55, 0.92)
		roca.rotation = Vector3(rng.randf_range(-PI, PI), rng.randf_range(-PI, PI), rng.randf_range(-PI, PI))
		raiz.add_child(roca)
		fragmentos_rotura.append(roca)
		var destino := direccion * radio_objetivo * rng.randf_range(1.18, 1.82)
		var movimiento := create_tween().set_parallel(true)
		movimiento.tween_property(roca, "position", destino, rng.randf_range(0.62, 0.92)).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		movimiento.tween_property(roca, "rotation", roca.rotation + Vector3(rng.randf_range(-1.8, 1.8), rng.randf_range(-1.8, 1.8), rng.randf_range(-1.8, 1.8)), 0.82)
	var cierre := create_tween()
	cierre.tween_interval(1.25)
	cierre.tween_callback(func():
		# Si el jugador salta a la fase de mundo, el cierre pendiente no debe
		# sobrescribir la escala ampliada ni resucitar fragmentos ya limpiados.
		if fase == 3 and not fragmentos_rotura.is_empty():
			if is_instance_valid(cuerpo_central):
				cuerpo_central.visible = true
				cuerpo_central.scale = escala_final * Vector3(0.84, 0.66, 0.84)
				var recuperar := create_tween()
				recuperar.tween_property(cuerpo_central, "scale", escala_final, 0.9).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			_limpiar_rotura_visual())

func _limpiar_rotura_visual() -> void:
	for fragmento in fragmentos_rotura:
		if is_instance_valid(fragmento):
			fragmento.queue_free()
	fragmentos_rotura.clear()
	if is_instance_valid(cuerpo_central):
		cuerpo_central.visible = true

## Modelo visual de masa: material reacretado + restos ligados + material que escapa = masa total.
## No es una simulación hidrodinámica; determina una coreografía reproducible y acotada.
func _crear_acrecion(impacto: Dictionary) -> void:
	var direccion: Vector3 = (impacto["fin"] as Vector3).normalized()
	if direccion.length_squared() < 0.001: direccion = Vector3.UP
	var rng := RandomNumberGenerator.new()
	rng.seed = Partida.semilla + choques_hechos * 97 + 13
	var superficie := radio_objetivo * 1.08
	var raiz: Node3D = raices[3]
	var marca := MeshInstance3D.new()
	marca.name = "MarcaAcrecion"
	var malla_marca := SphereMesh.new()
	malla_marca.radius = 0.18
	malla_marca.height = 0.12
	malla_marca.radial_segments = 8
	malla_marca.rings = 4
	marca.mesh = malla_marca
	var material_marca := StandardMaterial3D.new()
	material_marca.albedo_color = Color(0.16, 0.075, 0.045)
	material_marca.roughness = 1.0
	material_marca.emission_enabled = true
	material_marca.emission = Color(0.8, 0.22, 0.045) * 0.35
	marca.material_override = material_marca
	marca.position = direccion * superficie
	marca.scale = Vector3.ONE
	raiz.add_child(marca)
	var factor_calidad := Ajustes.factor_particulas()
	var presupuesto_fragmentos := int(resultado_impacto.get("cantidad_fragmentos", 12))
	var cantidad_total := clampi(int(round(float(presupuesto_fragmentos) * factor_calidad)), 8, 32)
	var max_ligados := mini(8, cantidad_total - 2)
	var ligados := clampi(int(round(float(resultado_impacto.get("fraccion_ligada", 0.16)) * float(cantidad_total))), 2, max_ligados)
	var max_escapes := mini(6, cantidad_total - ligados - 1)
	var escapes := clampi(int(round(float(resultado_impacto.get("fraccion_escapa", 0.06)) * float(cantidad_total))), 1, max_escapes)
	var reacretados := cantidad_total - ligados - escapes
	for i in cantidad_total:
		var tangente := Vector3(-direccion.z, rng.randf_range(-0.35, 0.35), direccion.x).normalized()
		if tangente.length_squared() < 0.01: tangente = Vector3.RIGHT
		var inicio := direccion * superficie
		var vector_salida := (direccion * 0.8 + tangente * rng.randf_range(-0.9, 0.9) + Vector3.UP * rng.randf_range(-0.3, 0.3)).normalized()
		var salida := inicio + vector_salida * rng.randf_range(1.0, 2.6)
		var destino := direccion.rotated(tangente, rng.randf_range(-0.1, 0.1)).normalized() * superficie
		var tipo := "reacrecion"
		if i >= reacretados and i < reacretados + ligados: tipo = "ligado"
		elif i >= reacretados + ligados: tipo = "escape"
		var fragmento := MeshInstance3D.new()
		fragmento.name = "Fragmento_" + tipo
		var roca := SphereMesh.new()
		roca.radius = rng.randf_range(0.075, 0.14)
		roca.height = roca.radius * 1.7
		roca.radial_segments = 6
		roca.rings = 3
		fragmento.mesh = roca
		var material_roca := StandardMaterial3D.new()
		material_roca.albedo_color = Color(0.42, 0.22, 0.12).lerp(Color(0.9, 0.43, 0.16), rng.randf())
		material_roca.roughness = 1.0
		material_roca.emission_enabled = true
		material_roca.emission = Color(1.0, 0.28, 0.055) * 0.24
		fragmento.material_override = material_roca
		fragmento.position = inicio
		raiz.add_child(fragmento)
		var radio_orbita := radio_objetivo * rng.randf_range(1.45, 1.85)
		fragmentos_acrecion.append({
			"nodo": fragmento, "tipo": tipo, "inicio": inicio, "salida": salida,
			"destino": destino, "progreso": 0.0, "duracion": 2.8,
			"orbita": radio_orbita, "orbita_base": radio_orbita,
			"angulo": rng.randf_range(0.0, TAU), "velocidad": rng.randf_range(0.25, 0.55),
			"vector_escape": vector_salida,
		})

func _animar_acrecion(delta: float) -> void:
	for i in range(fragmentos_acrecion.size() - 1, -1, -1):
		var dato: Dictionary = fragmentos_acrecion[i]
		var nodo_referencia: Variant = dato.get("nodo")
		if not is_instance_valid(nodo_referencia) or not nodo_referencia is MeshInstance3D:
			fragmentos_acrecion.remove_at(i)
			continue
		var nodo: MeshInstance3D = nodo_referencia as MeshInstance3D
		var tipo: String = str(dato["tipo"])
		if tipo == "orbital":
			dato["angulo"] = float(dato["angulo"]) + delta * float(dato["velocidad"])
			var orbita: float = float(dato["orbita"])
			nodo.position = Vector3(cos(float(dato["angulo"])) * orbita, sin(float(dato["angulo"])) * orbita * 0.12, sin(float(dato["angulo"])) * orbita)
			continue
		dato["progreso"] = minf(float(dato["progreso"]) + delta / float(dato["duracion"]), 1.0)
		var u: float = float(dato["progreso"])
		var suave := u * u * (3.0 - 2.0 * u)
		if tipo == "reacrecion":
			if u < 0.42:
				var salida_u := u / 0.42
				nodo.position = (dato["inicio"] as Vector3).lerp(dato["salida"], salida_u * salida_u * (3.0 - 2.0 * salida_u))
			else:
				var regreso := (u - 0.42) / 0.58
				nodo.position = (dato["salida"] as Vector3).lerp(dato["destino"], regreso * regreso * (3.0 - 2.0 * regreso))
			if u > 0.84: nodo.scale = Vector3.ONE * (1.0 - (u - 0.84) / 0.16)
			if u >= 1.0:
				nodo.queue_free()
				fragmentos_acrecion.remove_at(i)
		elif tipo == "escape":
			var inicio_escape: Vector3 = dato["salida"]
			var fin_escape: Vector3 = inicio_escape + (dato["vector_escape"] as Vector3) * 4.0
			nodo.position = inicio_escape.lerp(fin_escape, suave)
			nodo.scale = Vector3.ONE * (1.0 - u)
			if u >= 1.0:
				nodo.queue_free()
				fragmentos_acrecion.remove_at(i)
		elif tipo == "ligado":
			var angulo: float = float(dato["angulo"]) + u * 0.8
			var orbita: float = float(dato["orbita"])
			var destino_orbital := Vector3(cos(angulo) * orbita, sin(angulo) * orbita * 0.12, sin(angulo) * orbita)
			nodo.position = (dato["salida"] as Vector3).lerp(destino_orbital, suave)
			if u >= 1.0:
				dato["tipo"] = "orbital"
				dato["angulo"] = angulo

func _suavizar_toma(progreso: float) -> float:
	var u := clampf(progreso, 0.0, 1.0)
	return u * u * (3.0 - 2.0 * u)

func _mover_camara() -> void:
	var u: float
	match fase:
		0:
			u = _suavizar_toma(t / 7.0)
			camara.position = Vector3(0, 48, 360).lerp(Vector3(0, 24, 235), u)
			camara.look_at(Vector3.ZERO)
		1:
			u = _suavizar_toma((t - 7.0) / 6.0)
			camara.position = Vector3(0, 150, 260).lerp(Vector3(0, 55, 110), u).rotated(Vector3.UP, u * 0.8)
			camara.look_at(Vector3.ZERO)
		2:
			u = _suavizar_toma((t - 13.0) / 7.5)
			# Acercamiento para que los cuerpos y sus órbitas sean legibles en 1280x720
			# sin convertir el sistema en un primer plano de la estrella.
			camara.position = Vector3(0, 44, 82).lerp(Vector3(0, 20, 48), u).rotated(Vector3.UP, u * 0.45)
			camara.fov = 54.0
			camara.look_at(Vector3.ZERO)
		3:
			u = _suavizar_toma((t - 20.5) / 9.5)
			# El plano cercano debe permitir leer el contacto y la deformación,
			# no dejar los protoplanetas como dos puntos en un encuadre lejano.
			camara.position = Vector3(0, 5.5, 17).lerp(Vector3(-1.5, 2.2, 7.8), u)
			var zoom_impacto := _suavizar_toma((t - 20.5) / 4.5)
			camara.fov = lerpf(70.0, 48.0, zoom_impacto)
			camara.look_at(Vector3.ZERO)
		5:
			u = _suavizar_toma((t - 34.2) / 6.0)
			camara.position = Vector3(-0.2, 0.5, 6.2).lerp(Vector3(-0.35, 0.3, 4.6), u)
			camara.fov = 45.0
			# El objetivo final coincide con el punto de mira de la cámara jugable.
			camara.look_at(Vector3(-0.4, 0.65, 3.0))
		_:
			u = _suavizar_toma((t - 30.0) / 9.0)
			camara.position = Vector3(-6, 3, 17).lerp(Vector3(-3.5, 1.5, 11), u)
			camara.fov = lerpf(52.0, 60.0, u)
			if is_instance_valid(cuerpo_central) and not cuerpo_central.is_queued_for_deletion():
				cuerpo_central.rotation.y = t * 0.12
			camara.look_at(Vector3.ZERO)

# ------------------------------------------------------------------ omitir y entregar el control
func _entrada_omite(ev: InputEvent) -> bool:
	return Entrada.es(ev, "accion")

func _unhandled_input(ev: InputEvent) -> void:
	if terminado or en_montaje:
		return
	if _entrada_omite(ev):
		get_viewport().set_input_as_handled()
		_saltar_cinematica()

func _saltar_cinematica() -> void:
	if terminado or en_montaje:
		return
	terminado = true
	en_montaje = true
	boton_saltar.visible = false
	if is_instance_valid(musica):
		musica.stop()
	# No se transfiere la pose intermedia: se usa el encuadre normal de juego.
	# El universo, semilla y planeta son los mismos; solo se omite la presentación.
	Partida.limpiar_traspaso_inicio()
	await transicion.salto(camara, func(): pass, true)
	await Cargador.ir_a(Etapas.escena_de(Etapas.inicial()), false)

func _terminar() -> void:
	if terminado: return
	terminado = true
	boton_saltar.visible = false
	_mostrar_fase(5)
	if captura:
		_capturar_final()
		return
	await get_tree().create_timer(1.2).timeout
	# Capturamos cámara y escala ANTES del zoom de transición, para no transferir el FOV alterado.
	Partida.registrar_traspaso_inicio(camara, celula_cin)
	await transicion.salto(camara, func(): pass, true)
	await Cargador.ir_a(Etapas.escena_de(Etapas.inicial()), false)

func _capturar() -> void:
	for ts in [4.0, 7.35, 10.0, 16.0, 19.0, 23.0, 24.0, 24.45, 24.5, 25.0, 26.0, 28.0, 31.5, 35.0, 36.7, 39.5]:
		if t >= ts and not capturas_hechas.has(ts):
			capturas_hechas[ts] = true
			get_viewport().get_texture().get_image().save_png("/tmp/claude-0/cap_%s.png" % str(ts).replace(".", "_"))

func _capturar_final() -> void:
	get_viewport().get_texture().get_image().save_png("/tmp/claude-0/cap_fin.png")
	get_tree().quit()
