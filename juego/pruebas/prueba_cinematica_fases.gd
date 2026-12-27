extends SceneTree
## ORIGIN 001 — 010A.5: preparación progresiva de fases cinematográficas.
## Ejecutar: godot --headless --audio-driver Dummy --path juego --script res://pruebas/prueba_cinematica_fases.gd

var fallos := 0

func comprobar(condicion: bool, mensaje: String) -> void:
	print(("OK   " if condicion else "FALLO ") + mensaje)
	if not condicion:
		fallos += 1

func _init() -> void:
	call_deferred("_ejecutar")

func _ejecutar() -> void:
	var semilla_anterior := Partida.semilla
	Partida.semilla = 731205
	# Datos mínimos deterministas: esta prueba cubre el montaje, no la búsqueda de un mundo habitable.
	var universo := Universo.new(Partida.UNIVERSO)
	var estrella := {"radio_rsol": 1.0, "color": Color(1.0, 0.82, 0.58)}
	var planeta := {"familia": "rocoso", "forma": "esfera", "anillos": false}
	var datos_sistema := {"estrella": estrella, "planetas": [planeta]}
	var mundo := {"galaxia": 0, "sistema": 0, "planeta": 0, "datos_sistema": datos_sistema}
	var formacion := {"cuerpos": 3, "masas": [1.0, 1.4, 2.0]}
	# Para que la ruta real de impacto se ejercite siempre, buscamos una semilla
	# reproducible que el catálogo marque como impacto para esta formación.
	var semilla_con_impacto := -1
	for candidata in range(500):
		var candidata_evento: Dictionary = CatalogoEventosCosmicos.seleccionar(formacion, candidata)
		if str(candidata_evento.get("id", "")) == CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
			semilla_con_impacto = candidata
			break
	comprobar(semilla_con_impacto >= 0, "existe una semilla reproducible que habilita un impacto protoplanetario")
	if semilla_con_impacto >= 0:
		Partida.semilla = semilla_con_impacto
	var entorno := {"tipo": "poza_termal"}

	# Contrato del catálogo: reproducibilidad, elegibilidad y variedad entre semillas.
	var evento_semilla_a: Dictionary = CatalogoEventosCosmicos.seleccionar(formacion, 731205)
	var evento_semilla_b: Dictionary = CatalogoEventosCosmicos.seleccionar(formacion, 731205)
	comprobar(evento_semilla_a == evento_semilla_b,
		"la misma semilla produce el mismo suceso y parámetros")
	var eventos_vistos: Dictionary = {}
	for semilla_catalogo in range(200):
		var evento_muestra: Dictionary = CatalogoEventosCosmicos.seleccionar(formacion, semilla_catalogo)
		eventos_vistos[str(evento_muestra.get("id", ""))] = true
	comprobar(eventos_vistos.size() == 3,
		"un conjunto de semillas produce impacto, encuentro cercano y ausencia de gran colisión")
	var evento_sin_companero: Dictionary = CatalogoEventosCosmicos.seleccionar(
		{"cuerpos": 1, "masas": [1.0]}, 77)
	comprobar(str(evento_sin_companero.get("id", "")) == CatalogoEventosCosmicos.SIN_GRAN_COLISION,
		"sin cuerpos secundarios no se inventa un impacto de protoplanetas")
	comprobar(str(evento_semilla_a.get("metodo_pesos", "")) == "prototipo_no_calibrado",
		"los pesos iniciales se identifican como parámetros de diseño, no como frecuencias científicas")

	var script_cinematica: Script = load("res://scripts/vista/cinematica_inicio.gd")
	var cinematica := Node3D.new()
	cinematica.set_script(script_cinematica)
	cinematica.set("universo", universo)
	cinematica.set("mundo", mundo)
	cinematica.set("formacion", formacion)
	cinematica.set("entorno", entorno)
	# Se incorpora al árbol para que look_at(), visibilidad efectiva y liberación
	# de nodos reproduzcan el comportamiento de la escena real.
	root.add_child(cinematica)
	# El test prepara explícitamente cámara, luces y entorno que normalmente crea _ready().
	cinematica.call("_crear_ambiente")

	# Contrato de morfología: el relieve debe existir en geometría y ser reproducible.
	var planeta_morfologico := FormasPlaneta.construir({
		"familia": "rocoso", "forma": "esfera", "atmosfera": {"color": Color(0.35, 0.65, 0.9)}
	}, 731)
	var superficie_morfologica := planeta_morfologico.get_node_or_null("SuperficiePlanetaria") as MeshInstance3D
	var atmosfera_morfologica := planeta_morfologico.get_node_or_null("CapaAtmosferica") as MeshInstance3D
	comprobar(is_instance_valid(superficie_morfologica) and is_instance_valid(atmosfera_morfologica),
		"la superficie y la atmósfera se construyen como capas independientes")
	var malla_morfologica := superficie_morfologica.mesh as ArrayMesh if is_instance_valid(superficie_morfologica) else null
	var vertices_morfologicos: PackedVector3Array = malla_morfologica.surface_get_arrays(0)[Mesh.ARRAY_VERTEX] if is_instance_valid(malla_morfologica) else PackedVector3Array()
	var radio_minimo := INF
	var radio_maximo := 0.0
	for vertice in vertices_morfologicos:
		radio_minimo = minf(radio_minimo, vertice.length())
		radio_maximo = maxf(radio_maximo, vertice.length())
	comprobar(vertices_morfologicos.size() > 500 and radio_maximo - radio_minimo > 0.005,
		"el relieve modifica vértices reales y no depende solo de la textura")
	var planeta_morfologico_repetido := FormasPlaneta.construir({
		"familia": "rocoso", "forma": "esfera", "atmosfera": {"color": Color(0.35, 0.65, 0.9)}
	}, 731)
	var vertices_repetidos: PackedVector3Array = (planeta_morfologico_repetido.get_node("SuperficiePlanetaria") as MeshInstance3D).mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	var relieve_reproducible := vertices_morfologicos.size() == vertices_repetidos.size()
	for indice in mini(vertices_morfologicos.size(), vertices_repetidos.size()):
		if not vertices_morfologicos[indice].is_equal_approx(vertices_repetidos[indice]):
			relieve_reproducible = false
			break
	comprobar(relieve_reproducible, "la misma semilla genera exactamente el mismo relieve")
	planeta_morfologico.queue_free()
	planeta_morfologico_repetido.queue_free()

	cinematica.call("_preparar_fase", 0)
	var raices: Dictionary = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(0),
		"al inicio solo se construye la fase del universo temprano")
	var primordial: Node3D = raices[0]
	comprobar(primordial.scale.is_equal_approx(Vector3.ONE * 0.12),
		"el campo temprano comienza compacto, no como una explosión en un punto")

	cinematica.set("fase", 0)
	cinematica.set("t", 0.0)
	cinematica.call("_animar_expansion_primordial")
	comprobar(is_equal_approx(primordial.scale.x, 0.12),
		"el factor de escala conserva el estado inicial")
	cinematica.set("t", 3.5)
	cinematica.call("_animar_expansion_primordial")
	comprobar(primordial.scale.x > 0.12 and primordial.scale.x < 1.0,
		"la expansión se desarrolla gradualmente durante la primera fase")
	cinematica.set("t", 7.0)
	cinematica.call("_animar_expansion_primordial")
	comprobar(is_equal_approx(primordial.scale.x, 1.0),
		"la expansión llega al tamaño completo al terminar la fase")

	cinematica.call("_preparar_fase", 1)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 2 and raices.has(0) and raices.has(1),
		"la galaxia se prepara como siguiente fase sin borrar la actual")
	comprobar(not (raices[1] as Node3D).visible,
		"la fase futura permanece oculta mientras se prepara la transición")
	cinematica.call("_liberar_fases_anteriores", 1)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(1),
		"tras el fundido se libera el campo primordial y permanece la galaxia")
	cinematica.call("_mostrar_fase", 1)
	cinematica.set("t", 7.35)
	var fuente_galaxia := raices[1].get_node_or_null("Fuente") as Node3D
	if is_instance_valid(fuente_galaxia) and fuente_galaxia.get_child_count() > 0:
		cinematica.call("_animar_ondas")
		var onda_galaxia := fuente_galaxia.get_child(0) as MeshInstance3D
		var alfa_galaxia: float = (onda_galaxia.material_override as ShaderMaterial).get_shader_parameter("alfa")
		comprobar(alfa_galaxia < 0.05,
			"la onda galáctica no crea un anillo luminoso dominante")

	cinematica.call("_preparar_fase", 2)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 2 and raices.has(1) and raices.has(2),
		"el sistema planetario se prepara junto a la galaxia antes del cambio")
	cinematica.call("_liberar_fases_anteriores", 2)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(2),
		"al entrar al sistema se liberan las geometrías de la galaxia anterior")
	comprobar((cinematica.get("planetas_sistema") as Array).size() > 0,
		"los cuerpos orbitales de la fase activa siguen registrados")

	# Activa la fase como lo haría la cinemática real; así sus nodos quedan visibles.
	cinematica.call("_mostrar_fase", 2)
	var pista_objetivo := raices[2].get_node_or_null("Orbita_00") as MeshInstance3D
	comprobar(is_instance_valid(pista_objetivo) and pista_objetivo.mesh is ImmediateMesh
		and (pista_objetivo.mesh as ImmediateMesh).get_surface_count() > 0,
		"cada órbita genera geometría elíptica visible")
	var material_objetivo: StandardMaterial3D = null
	if is_instance_valid(pista_objetivo):
		material_objetivo = pista_objetivo.material_override as StandardMaterial3D
	comprobar(is_instance_valid(material_objetivo)
		and material_objetivo.cull_mode == BaseMaterial3D.CULL_DISABLED
		and material_objetivo.albedo_color.a >= 0.4,
		"la órbita del objetivo usa un material visible desde ambos lados")
	var indice_impactor_prueba := int(cinematica.get("indice_impactador_principal"))
	var pista_impactor := raices[2].get_node_or_null("Orbita_%02d" % indice_impactor_prueba) as MeshInstance3D
	var material_impactor: StandardMaterial3D = null
	if is_instance_valid(pista_impactor):
		material_impactor = pista_impactor.material_override as StandardMaterial3D
	comprobar(is_instance_valid(material_impactor)
		and material_impactor.albedo_color.r > material_impactor.albedo_color.b,
		"la órbita del impactor se distingue cromáticamente de la del objetivo")
	var objetivo_en_orbita: Node3D = cinematica.get("cuerpo_objetivo_sistema")
	comprobar(objetivo_en_orbita.position.length() > 10.0,
		"el mundo objetivo ocupa su posición orbital antes del encuentro")
	cinematica.call("_animar_sistema", 7.5)
	# En el sistema joven, el frente de onda debe llegar al sistema sin llenar el encuadre.
	cinematica.set("t", 16.0)
	var fuente_sistema := raices[2].get_node_or_null("Fuente") as Node3D
	comprobar(is_instance_valid(fuente_sistema) and fuente_sistema.get_child_count() == 2,
		"el sistema joven usa dos frentes de onda, no tres anillos superpuestos")
	if is_instance_valid(fuente_sistema) and fuente_sistema.get_child_count() > 0:
		cinematica.call("_animar_ondas")
		var onda_sistema := fuente_sistema.get_child(0) as MeshInstance3D
		var material_onda := onda_sistema.material_override as ShaderMaterial
		comprobar(onda_sistema.scale.x > 150.0 and onda_sistema.scale.x < 165.0,
			"la onda del sistema avanza a una velocidad que la lleva hacia la estrella")
		var alfa_onda: float = material_onda.get_shader_parameter("alfa")
		comprobar(alfa_onda < 0.05,
			"el frente de onda del sistema es tenue y no domina la composición")

	# Reproduce la transición real: la cámara aún mira desde el sistema joven
	# cuando se prepara la colisión. La trayectoria debe usar la pose futura.
	cinematica.set("t", 20.5)
	cinematica.call("_mover_camara")
	var direccion_camara_fase_anterior := (cinematica.get("camara") as Camera3D).position.normalized()
	# La fase de impacto comparte un fondo estelar procedural de un solo draw call.
	cinematica.call("_preparar_fase", 3)
	raices = cinematica.get("raices")
	var colision: Node3D = raices[3]
	var capa_fundida_prueba := cinematica.get("capa_fundida") as MeshInstance3D
	var luz_choque_prueba := cinematica.get("luz_choque") as OmniLight3D
	var material_fundido_prueba := capa_fundida_prueba.material_override as StandardMaterial3D if is_instance_valid(capa_fundida_prueba) else null
	comprobar(is_instance_valid(capa_fundida_prueba)
		and capa_fundida_prueba.scale.x <= float(cinematica.get("radio_objetivo")) * 0.95,
		"la capa fundida se mantiene pegada al planeta y no crea un halo gigante")
	comprobar(is_instance_valid(material_fundido_prueba)
		and material_fundido_prueba.albedo_color.a <= 0.11,
		"el resplandor fundido mantiene opacidad moderada")
	comprobar(is_instance_valid(luz_choque_prueba)
		and luz_choque_prueba.omni_range <= 24.0,
		"la luz del impacto tiene alcance local y no baña toda la toma")
	var fondo_estelar := colision.get_node_or_null("FondoEstelar") as MeshInstance3D
	comprobar(is_instance_valid(fondo_estelar) and fondo_estelar.mesh is ArrayMesh,
		"la fase de impacto incluye un fondo estelar procedural")
	if is_instance_valid(fondo_estelar) and fondo_estelar.mesh is ArrayMesh:
		var malla := fondo_estelar.mesh as ArrayMesh
		var datos_malla := malla.surface_get_arrays(0)
		var vertices: PackedVector3Array = datos_malla[Mesh.ARRAY_VERTEX]
		var colores: PackedColorArray = datos_malla[Mesh.ARRAY_COLOR]
		comprobar(malla.get_surface_count() == 1
			and malla.surface_get_primitive_type(0) == Mesh.PRIMITIVE_POINTS
			and vertices.size() == 900 and colores.size() == 900,
			"el campo usa una única malla de 900 puntos y sus colores")
		var luminancia_total := 0.0
		for color in colores:
			luminancia_total += color.get_luminance()
		var luminancia_media := luminancia_total / float(maxi(colores.size(), 1))
		comprobar(luminancia_media > 0.15,
			"las estrellas conservan brillo suficiente para distinguirse del fondo")
	comprobar(colision.get_node_or_null("NebulosaLejanaAzul") != null
		and colision.get_node_or_null("NebulosaLejanaCobre") != null,
		"el fondo incorpora dos brumas de color discretas")
	var bruma_azul := colision.get_node("NebulosaLejanaAzul") as MeshInstance3D
	var bruma_cobre := colision.get_node("NebulosaLejanaCobre") as MeshInstance3D
	comprobar((bruma_azul.mesh as QuadMesh).size.x <= 64.0
		and (bruma_cobre.mesh as QuadMesh).size.x <= 58.0,
		"las brumas del mundo mantienen un tamaño contenido para no recortar el encuadre")
	cinematica.call("_mostrar_fase", 3)
	var progreso_contacto: float = float(cinematica.call("_suavizar_toma", (24.5 - 20.5) / 9.5))
	var direccion_prevista_contacto := Vector3(0.0, 5.5, 17.0).lerp(
		Vector3(-1.5, 2.2, 7.8), float(progreso_contacto)).normalized()
	var direccion_trayectoria := cinematica.call("_direccion_frontal_camara") as Vector3
	var proyectiles_regresion: Array = cinematica.get("proyectiles")
	var fin_trayectoria_regresion: Vector3 = proyectiles_regresion[0]["fin"]
	comprobar(fin_trayectoria_regresion.normalized().dot(direccion_prevista_contacto) > 0.999,
		"el punto de llegada del impactor coincide con el eje de visión en el contacto")
	comprobar(direccion_camara_fase_anterior.dot(direccion_prevista_contacto) < 0.97,
		"la prueba reproduce el encuadre heredado de la fase orbital")
	comprobar(direccion_trayectoria.dot(direccion_prevista_contacto) > 0.999,
		"la trayectoria se calcula con la pose de cámara prevista al contacto, no con la anterior")
	var objetivo_reutilizado: Node3D = cinematica.get("cuerpo_central")
	var impactor_reutilizado: Node3D = cinematica.get("cuerpo_impactador_sistema")
	comprobar(objetivo_reutilizado == cinematica.get("cuerpo_objetivo_sistema")
		and objetivo_reutilizado.get_parent() == colision,
		"el mundo objetivo conserva su identidad al pasar del sistema joven al impacto")
	comprobar(impactor_reutilizado.get_parent() == colision,
		"el protoplaneta impactor es el mismo cuerpo que se vio en su órbita")
	var inclinacion_objetivo: float = float(objetivo_reutilizado.get_meta("inclinacion"))
	var inclinacion_impactor: float = float(impactor_reutilizado.get_meta("inclinacion"))
	comprobar(absf(inclinacion_objetivo - inclinacion_impactor) > 0.08,
		"el objetivo y el impactor siguen planos orbitales distinguibles")
	var resultado: Dictionary = cinematica.get("resultado_impacto")
	var masa_repartida := float(resultado["fraccion_reacretada"]) + float(resultado["fraccion_ligada"]) + float(resultado["fraccion_escapa"]) + float(resultado.get("fraccion_gas_escapa", 0.0))
	comprobar(is_equal_approx(masa_repartida, 1.0),
		"el modelo determinista reparte toda la masa entre reacreción, restos ligados y escape")
	var proyectiles: Array = cinematica.get("proyectiles")
	var datos_impacto: Dictionary = proyectiles[0]
	var distancia_inicio: float = (datos_impacto["inicio"] as Vector3).length()
	# La referencia usa la suma de los radios visibles. Se exige penetración adicional,
	# no simple tangencia ni un roce que a ojo parezca que el cuerpo esquiva al objetivo.
	var radio_objetivo_test: float = float(cinematica.get("radio_objetivo"))
	var radio_impactor_test: float = float(cinematica.get("radio_impactador"))
	var distancia_contacto: float = radio_objetivo_test + radio_impactor_test
	var margen_solapamiento_test: float = radio_impactor_test * 1.25
	comprobar(distancia_inicio > distancia_contacto + 0.8 and distancia_inicio < distancia_contacto + 3.0,
		"el impactor inicia el acercamiento desde su posición orbital relativa, sin teletransportarse")
	cinematica.set("t", 24.48)
	cinematica.call("_mover_camara")
	cinematica.call("_animar_colision", 0.0)
	var camara_impacto: Camera3D = cinematica.get("camara")
	var posicion_impactor_cerca: Vector3 = impactor_reutilizado.position
	comprobar(camara_impacto.position.length() < 18.0,
		"la cámara se acerca lo suficiente para leer el contacto entre cuerpos")
	comprobar(camara_impacto.fov <= 50.0,
		"el encuadre utiliza un zoom cinematográfico cercano durante el impacto")
	var evento_actual: Dictionary = cinematica.get("evento_cosmico")
	if str(evento_actual.get("id", "")) == CatalogoEventosCosmicos.IMPACTO_PROTOPLANETARIO:
		var solapamiento_real := distancia_contacto - posicion_impactor_cerca.length()
		var penetracion_real := radio_objetivo_test - posicion_impactor_cerca.length()
		var alineacion_camara := posicion_impactor_cerca.normalized().dot(camara_impacto.position.normalized())
		comprobar(solapamiento_real >= margen_solapamiento_test * 0.90,
			"el impactor se solapa más de un radio propio; no basta con rozar la envolvente")
		comprobar(penetracion_real >= radio_impactor_test * 0.10,
			"el centro del impactor cruza la superficie del planeta")
		comprobar(alineacion_camara >= 0.98,
			"el impacto queda alineado con la cámara en el hemisferio visible")
	else:
		comprobar(posicion_impactor_cerca.length() > distancia_contacto + 0.35,
			"el encuentro cercano conserva separación visible y no simula un contacto")
	# Se avanza al instante exacto de contacto para probar el camino real _animar_colision -> _impacto.
	cinematica.set("t", 24.5)
	cinematica.call("_animar_colision", 0.0)
	var cuerpo_prueba: Node3D = cinematica.get("cuerpo_central")
	var fragmentos_impacto_real: Array = cinematica.get("fragmentos_rotura")
	comprobar(int(cinematica.get("choques_hechos")) == 1 and not cuerpo_prueba.visible
		and fragmentos_impacto_real.size() >= 10 and fragmentos_impacto_real.size() <= 24,
		"el contacto real activa la fractura y sustituye temporalmente la superficie por fragmentos")
	# La coreografía puede verificarse también de forma aislada para depurar limpieza y saltos de fase.
	cinematica.call("_crear_rotura_visual", {"fin": Vector3(1.2, 0.3, 0.8), "masa": 0.42}, Vector3.ONE * float(cinematica.get("radio_objetivo")))
	var rotura_prueba: Array = cinematica.get("fragmentos_rotura")
	comprobar(not cuerpo_prueba.visible and rotura_prueba.size() >= 10 and rotura_prueba.size() <= 24,
		"el impacto produce una fractura visible acotada y oculta la superficie intacta durante la eyección")
	cinematica.call("_limpiar_rotura_visual")
	var rotura_limpia: Array = cinematica.get("fragmentos_rotura")
	comprobar(cuerpo_prueba.visible and rotura_limpia.is_empty(),
		"la limpieza y el salto de fase recuperan el remanente sin fragmentos huérfanos")
	var disco_prueba: MeshInstance3D = cinematica.get("disco_escombros")
	comprobar(not disco_prueba.visible,
		"un impacto ordinario no genera un anillo toroidal artificialmente perfecto")
	var fuente_impacto := colision.get_node_or_null("Fuente") as Node3D
	comprobar(is_instance_valid(fuente_impacto) and fuente_impacto.get_child_count() == 2,
		"la fase de impactos utiliza dos frentes discretos")
	if is_instance_valid(fuente_impacto) and fuente_impacto.get_child_count() > 0:
		cinematica.call("_animar_ondas")
		var onda_impacto := fuente_impacto.get_child(0) as MeshInstance3D
		var alfa_impacto: float = (onda_impacto.material_override as ShaderMaterial).get_shader_parameter("alfa")
		comprobar(alfa_impacto < 0.05 and not onda_impacto.visible,
			"el impacto se comunica con fragmentos y reacreción, sin conchas gigantes")

	var fragmentos: Array = cinematica.get("fragmentos_acrecion")
	var fragmentos_iniciales := fragmentos.size()
	var marcas_iniciales := 0
	var ligados_iniciales := 0
	for dato in fragmentos:
		if dato["tipo"] == "ligado": ligados_iniciales += 1
	for hijo in colision.get_children():
		if hijo.name == "MarcaAcrecion": marcas_iniciales += 1
	var fragmentos_esperados := clampi(
		int(round(float(resultado.get("cantidad_fragmentos", 12)) * Ajustes.factor_particulas())),
		8,
		32
	)
	comprobar(fragmentos_iniciales == fragmentos_esperados,
		"la reacreción respeta el presupuesto de fragmentos y la calidad seleccionada")
	comprobar(ligados_iniciales >= 2 and ligados_iniciales <= 8,
		"una fracción de los restos permanece ligada en órbita")
	comprobar(marcas_iniciales == 1, "cada impacto deja una marca superficial de remodelación")
	fragmentos = cinematica.get("fragmentos_acrecion")
	var posicion_inicial: Vector3 = fragmentos[0]["nodo"].position
	cinematica.call("_animar_acrecion", 0.25)
	fragmentos = cinematica.get("fragmentos_acrecion")
	comprobar(not fragmentos.is_empty() and not (fragmentos[0]["nodo"].position as Vector3).is_equal_approx(posicion_inicial),
		"los fragmentos se desplazan durante la eyección")
	cinematica.call("_animar_acrecion", 3.0)
	fragmentos = cinematica.get("fragmentos_acrecion")
	comprobar(fragmentos.size() == ligados_iniciales,
		"el material reacretado y el que escapa se retiran, pero los restos ligados permanecen")
	var todos_orbitales := true
	for dato in fragmentos:
		if dato["tipo"] != "orbital": todos_orbitales = false
	comprobar(todos_orbitales, "los restos ligados pasan a una órbita persistente alrededor del remanente")

	cinematica.call("_mostrar_fase", 4)
	cinematica.call("_liberar_fases_anteriores", 4)
	raices = cinematica.get("raices")
	comprobar(raices.size() == 1 and raices.has(3)
		and is_instance_valid(raices[3].get_node_or_null("FondoEstelar")),
		"el fondo estelar permanece durante la fase de enfriamiento del mundo")
	var mundo_enfriado: Node3D = cinematica.get("cuerpo_central")
	comprobar(is_instance_valid(mundo_enfriado) and mundo_enfriado.get_parent() == raices[3]
		and mundo_enfriado.visible and mundo_enfriado.scale.x > 3.0,
		"el remanente planetario permanece visible y ampliado durante el enfriamiento")
	# Simula una pérdida del nodo visual y verifica que la fase puede recuperarlo.
	if is_instance_valid(mundo_enfriado):
		mundo_enfriado.queue_free()
		await process_frame
	cinematica.set("cuerpo_central", null)
	var recuperado: bool = cinematica.call("_asegurar_cuerpo_central")
	var mundo_recuperado: Node3D = cinematica.get("cuerpo_central")
	comprobar(recuperado and is_instance_valid(mundo_recuperado)
		and mundo_recuperado.get_parent() == raices[3],
		"la fase de enfriamiento reconstruye el mundo si pierde su nodo visual")

	cinematica.call("_liberar_audio")
	var musica_liberada: AudioStreamPlayer = cinematica.get("musica")
	comprobar(is_instance_valid(musica_liberada) and not musica_liberada.playing
		and musica_liberada.stream == null,
		"la cinemática detiene su música y libera el recurso OGG al salir")
	cinematica.queue_free()
	Sonido.liberar()
	await process_frame
	await process_frame
	Partida.semilla = semilla_anterior
	comprobar(not Sonido.listo(), "el cierre de la prueba libera el nodo persistente y sus reproductores de audio")
	print("RESULTADO fallos=", fallos)
	quit(1 if fallos > 0 else 0)
