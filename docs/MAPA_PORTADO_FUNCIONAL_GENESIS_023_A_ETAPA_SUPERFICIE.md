# Mapa de portado funcional — GENESIS Entrada 023 a las etapas modernas

**Corte:** 27-dic-2026  
**Fuente principal:** `archivo/GENESIS/proyecto_entrada_023/` en el repositorio Ecos del Cosmos.  
**Destino principal:** `juego/scripts/etapas/superficie/`, catálogos de `juego/datos/` y los sistemas especializados de evolución/exploración.  
**Estado:** inventario funcional contrastado con el código fuente; el portado completo todavía está pendiente. Este mapa evita que el prototipo antiguo se confunda con código inútil.

## 1. Regla de portado

El proyecto GENESIS Entrada 023 es una fuente de capacidades, reglas, parámetros y sistemas propios del juego. No se incorpora como segundo proyecto Godot ni se ejecuta su arquitectura acoplada al host antiguo. Se rescatan las funciones, los datos y las reglas útiles, se separan de los nodos/voxel/UI antiguos y se conectan con los módulos actuales de Ecos.

**No se considera preservada una función solo por guardar el archivo.** La integración exige una implementación actual, consumidor, persistencia, pruebas y calidad adaptable. Cuando una mecánica esté anticuada, se moderniza; no se borra el resultado jugable que proporcionaba.

## 2. Inventario de datos original confirmado

| Archivo | Contenido confirmado | Destino funcional |
|---|---|---|
| `data/perfiles_planetarios.json` | Cinco mundos: Oryos, Iriion, Velos, Zarion y Oryeth; semilla, gravedad, humedad, temperatura, océano, relieve, gases, recursos y abundancia elemental relativa. | Generación planetaria, clima, química, geología, biomas y economía natural. |
| `data/ecos.json` | Ocho especies: Luminar, Quelo, Nimbo, Cinder, Sylvo, Dunar, Prisma y Umbra; parámetros de hábitat, comportamiento, patrón de resonancia y efectos. | Simulación ecológica, fauna, comunicación y bestiario. |
| `data/catalogo_materiales.json` | 17 entradas materiales. | Recursos naturales, inventario, fabricación y análisis. |
| `data/elementos_base.json` | 21 elementos. | Química, composición planetaria y cadenas de fabricación. |
| `data/suelos.json` | 16 tipos de suelo y 13 relaciones con bloques del prototipo antiguo. | Propiedades geológicas, resistencia, soporte, excavación, humedad y materiales. El mapa de bloques no se porta literalmente. |
| `data/vegetacion.json` | 6 nodos; objetivo histórico de 42 nodos por mundo; cantidades, herramienta y rebrote de 0 a 1200 segundos. | Recursos distribuibles por semilla, vegetación y regeneración ecológica. |
| `data/recetas.json` | 9 recetas y 19 nombres de objetos. | Fabricación y progresión. |
| `data/tecnologia.json` | 11 tecnologías. | Desbloqueos, requisitos, efectos y costes. |
| `data/refugios.json` | 4 niveles/tipos de refugio. | Construcción, protección ambiental, descanso y regeneración. |
| `data/audio_notas.json` | 6 escalas, 5 perfiles planetarios y valores globales de tono/tempo. | Identidad sonora de planetas, comunicación y señales de criaturas. |

Estos archivos deben migrar a catálogos validados por `Datos` o subsistemas de datos equivalentes. No se deja lectura directa de JSON dentro de escenas ni módulos de presentación.

## 3. Superficie: qué ya existe y qué debe recuperarse

### 3.1 Prototipo 2D anterior — `scenes/superficie_planeta.gd`

Funciones identificadas en la fuente:

- `iniciar`, `configurar_bioma`, `generar_mundo`: mundo determinista por semilla, nombre del planeta, perfil de bioma, ambiente, temperatura y riesgos ambientales.
- `crear_interfaz`, `crear_cuaderno`, `abrir_cuaderno`, `cerrar_cuaderno`, `actualizar_cuaderno`: HUD y libreta de campo.
- `interactuar`, `buscar_recurso_cercano`, `recoger_recurso`: interacción contextual y recolección.
- `iniciar_escaneo`, `observar_eco`, `analizar_resonador`: pulso de escaneo, observación y descubrimiento.
- `obtener_estado_actual`, `restaurar_estado_superficie`, `guardar_estado_actual`: persistencia de jugador, recursos recogidos, energía, oxígeno, temperatura y estática.
- `_draw`, `dibujar_resonador`, `dibujar_eco`, `dibujar_jugador`: representación top-down que se sustituye por geometría/animación 3D, conservando el comportamiento y la información visual.
- `actualizar_estado`, `recurso_cercano_al_jugador`, `volver_al_espacio`: feedback y transición.

El 2D no se reactiva como presentación final. Sus interacciones, escaneo, registro, recursos y estado deben formar parte de la superficie 3D.

### 3.2 Prototipo 3D actual — `juego/scripts/etapas/superficie/`

**`mundo_jugable.gd` ya conserva:** inicialización desde `Partida`; creación de terreno, cielo estrellado, estrella, lunas y tres balizas; ciclo día/noche; caminante y cámara; interacción con balizas; sonido de recogida y baliza; control táctil/ratón; HUD y pruebas de captura.

**`terreno.gd` ya conserva:** altura esférica determinista por semilla con `FastNoiseLite`, ruido de dos escalas, radio de suelo, nivel de mar y malla de color por vértices con normales generadas.

**`jugador.gd` ya conserva:** gravedad radial hacia el centro, movimiento sobre tangente esférica, salto, pegado al suelo y limitación de pendientes, todo sin una simulación de física costosa.

**Ya conectado en commits recientes:** preset Blue Marble opcional en `PlanetaProc`; perfiles Qwantani HDRI y ciclo de luz en el prototipo 3D, condicionados a atmósfera nitrógeno-oxígeno y temperatura templada. La CI de HDRI aún debe cerrar la validación visual de su commit correctivo.

## 4. Sistemas GENESIS: capacidades que deben permanecer

### 4.1 Ciclo de supervivencia — `modulos/ciclo_supervivencia.gd`

Métodos originales: `configurar_planeta`, `recalcular`, `mult_velocidad`, `dormir`, `calcular_refugio`, `actualizar_luces`, `actualizar_supervivencia`, `herir`, `colapso`, `serializar`, `restaurar`.

Capacidades a conservar:
- Día, hora, duración del ciclo y elevación solar.
- Oxígeno, gases respirables/tóxicos, energía, salud y estrés térmico.
- Gastos por movimiento/carrera, daño por temperatura o atmósfera y períodos de gracia.
- Sueño y regeneración, condicionados por tipo/calidad de refugio.
- Evaluación de cobertura, paredes y techo, sellado, aislamiento térmico y protección.
- Recuperación/colapso y persistencia de estado.

**Mejora obligatoria:** la habitabilidad no se decide por una bandera universal de oxígeno. Debe usar composición, presión, temperatura, tolerancias y metabolismo de cada organismo/etapa. Una célula anaerobia o una especie no humana no hereda automáticamente las necesidades humanas. El sistema ambiental y el de supervivencia deben ser desacoplados.

### 4.2 Ecología, fauna, comunicación y cría — `modulos/ecos_3d.gd`

Funciones originales agrupadas:
- Especies y selección: `cargar_especies`, `preparar_planeta`, `generar_patron_maestro`, `generar_salvajes`, `crear_salvaje`, `crear_nodo_eco`, `actualizar_salvaje`.
- Movimiento de grupos: `crear_nodos_grupo`, `actualizar_aliado`, `eco_salvaje_mas_cercano`, `eco_en_mira`, `aparecer_eco_cerca`.
- Comunicación: `nota_desde_tecla`, `alternar_canto`, `cantar`, `evaluar_canto`, `resonancias_requeridas`, `responder_eco`, `pulso_visual`, `actualizar_capas_audio`.
- Descubrimiento e interacción: `descubrir`, `domesticar`, `examinar_eco_apuntado`, `escanear_ecos`, `refrescar_etiquetas`.
- Herencia y población: `iniciar_cria`, `eclosionar`; atributos heredables, variación, mutación, huevos y temporizadores.
- Entorno: `estatica_en`, `disolver_estatica`, `zonas_disueltas`.
- Persistencia: `serializar`, `restaurar`.

Parámetros originales detectados (punto de partida, no valores finales inmutables): hasta 7 salvajes, grupo de hasta 6, canto a 11 unidades, huevos de 45 s, enfriamiento de cría de 90 s. No se deben convertir en límites de diseño sin pruebas de balance.

**Mejora obligatoria:** los Ecos no pueden ser solo cuerpos estáticos que orbitan al jugador. Deben tener objetivos, estados de comportamiento, percepción, necesidad, respuesta ambiental y relaciones ecológicas; la animación debe adaptarse al terreno y a su anatomía. La cría debe dar lugar a individuos autónomos, no solo una recompensa visual. El canal de resonancia debe ser sutil, orgánico e interactuar con el ambiente.

### 4.3 Recolección y regeneración — `modulos/recoleccion.gd`

Funciones originales: `_estado_planeta`, `crear_nodos_planetarios`, `_elegir_tipo_nodo`, `_definicion_nodo`, `_crear_visual_natural`, `procesar_bloque_minado`, `retirar_nodos_sin_suelo`, `serializar`, `restaurar`.

Capacidades:
- Nodos de recolección distribuidos de forma determinista por planeta/semilla.
- Elegir recurso según suelo, bioma y perfil planetario.
- Cantidad variable, herramienta requerida, estado por mundo y temporizador de rebrote.
- Eliminar recursos de sitios donde ya no haya soporte natural y persistir recogidas.

**Mejora obligatoria:** sustituir la dependencia de matriz voxel por consultas al terreno esférico/continuo, normales, material y bioma. La regeneración debe respetar ecología, extracción excesiva y tiempos del mundo.

### 4.4 Refugios y construcción — `modulos/refugios.gd` + `modulos/fantasma_construccion.gd`

Funciones originales: `es_refugio`, `definicion_refugio`, `costes_refugio`, `validar_refugio`, `crear_visual_refugio`, `evaluar_refugio_jugador`, `serializar`, `restaurar`; además, vista previa de colocación válida/no válida, giro, tamaño y evaluación del lugar.

Capacidades:
- Niveles de refugio con materiales, coste y requisitos.
- Evaluar cobertura, paredes, techo, sellado y protección ambiental.
- Construcción fantasma que anticipa la ubicación y explica por qué una colocación no es válida.

**Mejora obligatoria:** conservar la validación y el feedback, pero con componentes modulares, anclajes a superficies curvas, estabilidad gravitatoria, colisiones simples y apariencia artesanal propia (no cubos genéricos).

### 4.5 Geología, excavación y derrumbes — `modulos/derrumbes.gd`

Funciones originales: `propiedades_suelo`, `motivo_rechazo_soporte`, `celda_acepta_soportes`, `suelo_acepta_edificacion`, `procesar_zona_minada`, `programar_derrumbre`, `procesar_derrumbes_pendientes`, `_hacer_caer_bloque`, `procesar_flujo_granular`, `_comprobar_impacto_granular`, `cancelar_derrumbes_con_soporte`, `serializar`, `restaurar`.

Capacidades:
- Materiales con resistencia y soporte, cavidades, tramos bajo techo, daño/impacto granular, colapso diferido y reconstrucción.
- Flujo granular acotado por un presupuesto de movimientos para evitar picos de CPU.

**Mejora obligatoria:** no portar los cubos como presentación o terreno final. Transformar el modelo de estabilidad y desprendimiento a terreno continuo con fragmentos/geometría local, zonas de influencia y presupuesto de simulación por actualización. Mantener consecuencias físicas y seguridad.

### 4.6 Industria, investigación y tecnología — `modulos/industria.gd`

Funciones originales: `cargar_recetas`, `cargar_tecnologias`, `tiene_tecnologia`, `efecto`, `cantidad`, `agregar_rp`, `receta_disponible`, `puede_fabricar`, `fabricar`, `prerrequisitos_cumplidos`, `puede_desbloquear`, `desbloquear`, `serializar`, `restaurar`.

Capacidades:
- Inventario y costes de ingredientes, salidas múltiples, requisitos y tecnologías previas.
- Puntos de investigación, descubrimientos, efectos y desbloqueos.
- Registrar materiales, minerales, piezas y fabricaciones conocidos.

**Mejora obligatoria:** reequilibrar cadenas con química/geología y progresión real del organismo/civilización. No adelantar tecnología industrial a la etapa celular.

### 4.7 Cuaderno científico — `modulos/cuaderno.gd`

Páginas originales: minerales, Ecos, fabricación, tecnología, estática y canto; funciones `abrir`, `cerrar`, `accionar`, `ventana`, `refrescar`, `texto_minerales`, `texto_ecos`, `texto_fabricacion`, `texto_tecnologia`, `texto_estatica`.

Capacidad a preservar: registrar descubrimientos y enseñar progresivamente lo que el jugador ha observado/desbloqueado, no exponer toda la información desde el inicio. Debe evolucionar a un diario/bestiario científico unificado con filtros, ilustraciones, hábitats, linajes, mapas y fuentes de datos.

### 4.8 Audio procedural, canto y respuesta — `modulos/audio_notas.gd`

Funciones originales: escalas/tempo/acordes, perfil sonoro por planeta, voces polifónicas, hasta 4 capas de patrones, notas/secuencias, silencio, intensidad de estática, pads, ambiente, retumbos y crujidos; serialización/restauración.

Datos de la versión histórica: 22050 Hz, 6 voces, 4 capas; 6 escalas y 5 perfiles planetarios. Se conservan como capacidades/medidas de referencia, no como restricciones técnicas finales.

**Mejora obligatoria:** reconstruir timbres y variaciones para que sean orgánicos, naturales y coherentes con el material/biología/entorno. Evitar pitidos genéricos, repetición evidente y sonido sintético plano. Los patrones de comunicación entre especies y el motor procedural deben trabajar juntos.

## 5. Lo que no se porta literalmente

- `scenes/demostraciones/cispph_control_parqueaderos.gd` corresponde a una demostración del proyecto CISPPH y se mantiene separada; no es funcionalidad de Ecos del Cosmos.
- Las interfaces top-down, rejillas voxel, estructuras cuboides y rutas de teclado antiguas son implementaciones de prototipo, no contratos visuales que deban copiarse.
- Los nombres, cantidades y tiempos antiguos son parámetros iniciales a revisar contra ciencia, diseño y pruebas.
- No se incorpora el proyecto GENESIS entero como subproyecto Godot, ni se añade una segunda copia de sus dependencias.

## 6. Orden de integración y pruebas

1. **Perfiles planetarios y ambiente:** reconciliar los cinco mundos, gases/elementos/suelos con los datos actuales; unificar clima, atmósfera, luz, bioma y materiales. Los HDRI recientes son solo uno de los perfiles, no sustituyen la atmósfera procedural alienígena.
2. **Supervivencia desacoplada:** simular O₂/toxicidad/temperatura/energía/salud/refugio sin UI ni nodos en el núcleo matemático; adaptar salida a HUD accesible. Pruebas de planeta respirable, tóxico, sin O₂, frío/calor y organismo con tolerancia no humana.
3. **Ecología/IA:** selección de hábitat, comportamientos, señales, canto y resonancia, grupos, domesticación y reproducción; pruebas de autonomía, equilibrio y persistencia.
4. **Descubrimiento/diario:** integrar observación, escaneo, catálogo, recursos, Ecos y evolución de la información.
5. **Recursos/recolección:** migrar los 42 nodos históricos a posiciones geodésicas sobre terreno continuo; persistencia por planeta, regeneración y dependencia de bioma/suelo.
6. **Construcción/refugios:** anclajes a superficie esférica, estabilidad y pruebas de interior/protección.
7. **Excavación/geología:** adaptar estabilidad/derrumbes/fragmentos a terreno local continuo con presupuesto de CPU.
8. **Tecnología/fabricación:** conservar 9 recetas/11 tecnologías como punto de partida y reequilibrar por fase y química.
9. **Audio:** aislar síntesis, añadir timbres biológicos/contextuales, comparar por escucha y verificar rendimiento/ausencia de fugas.

Cada fase debe tener: datos validados, prueba lógica, integración en una escena real, evidencia visual/auditiva y perfilado en PC modesto/móvil. La CI no sustituye las pruebas de hardware real.

## 7. Estado a este corte

| Área | Estado |
|---|---|
| Prototipo de superficie 2D | Fuente histórica inventariada; sus interacciones deben migrar a 3D. |
| Prototipo de superficie 3D | Movimiento radial, terreno, ciclo solar, lunas, balizas, audio y entrada táctil existentes. |
| Blue Marble opcional | Incorporado a PlanetaProc/laboratorio; CI 52191907315 success. |
| Perfiles HDRI | Conectados al prototipo 3D; la primera CI reveló acceso JSON fuera de Datos; corregido centralizando el catálogo y añadiendo esquema. CI correctiva 52192783604 completada en success, incluidas captura visual y subida de evidencia. |
| Supervivencia ambiental | Núcleo matemático modular `SimSupervivencia` añadido y probado en CI 52197059831; todavía sin consumidor en `mundo_jugable`, `jugador` o `Partida`. Evaluación geométrica de refugios, HUD, controles, persistencia conectada y reaparición siguen pendientes. |
| Ocho especies/ecología/canto/cría | Fuente preservada; portado integrado pendiente. |
| Recolección (42 nodos) | Fuente preservada; migración del voxel a esfera pendiente. |
| Refugios/construcción | Fuente preservada; integración modular y anclaje a esfera pendiente. |
| Derrumbes/flujo granular | Fuente preservada; adaptación a terreno continuo pendiente. |
| 9 recetas/11 tecnologías | Fuente preservada; integración por etapas pendiente. |
| Cuaderno/bestiario | Prototipos existentes; unificación y descubrimiento progresivo pendiente. |
| Audio procedural | Fuente preservada; modernización orgánica y escucha pendiente. |

**Cierre:** ninguna capacidad anterior queda descartada por estar en código histórico. El objetivo es portar su contrato funcional a la arquitectura propia y mejorar sus resultados. ORIGIN 002 y las etapas posteriores se mantienen bajo sus hitos, y 010B/Entrada 011 siguen bloqueadas hasta aceptación expresa de 010A.

## Integración de cinco escenarios GENESIS — 28-dic-2026

Los cinco perfiles históricos se encuentran ahora en el catálogo central y disponibles desde PlanetaLab. Se conserva exactamente su información fuente y se genera una copia de presentación con parámetros visuales marcados. La validación de datos y la generación determinista de los cinco mundos pasó CI `52193771075` (success). No forman parte aún del sistema de inicio de partida ni del entorno jugable de superficie.

Pendiente: revisar en pantalla cada planeta, asegurar que sus zonas de agua/bioma representan el perfil de forma convincente y decidir con el PO cuándo pasan de presets de laboratorio a escenarios seleccionables en el juego principal.



## Primer núcleo modular de supervivencia — 28-dic-2026

Commit de código: `abbc9f36919f7efe6c62f49d2c112a4a73835211` (`sim_supervivencia.gd` + prueba) y corrección de fixture de test en `472165e0d24274664839fb8a59b593c2126ffc21`.

- `SimSupervivencia` es un modelo `RefCounted` puro: no crea nodos, no lee entrada ni archivos. Calcula presiones parciales, compatibilidad atmosférica por fisiología, hipoxia/hiperoxia/toxicidad, estrés térmico, reservas de O₂/energía/salud, día/noche, descanso, refugio recibido como datos y serialización versionada.
- Prueba dedicada: `prueba_supervivencia_ambiental.gd`, ejecutada automáticamente por el workflow. Cubre atmósfera compatible/tóxica/hipóxica, presión ausente, composición incompleta, estrés térmico, gasto energético, refugio sellado/no sellado, descanso, colapso y round-trip de estado.
- CI exacta `52197059831`: SUCCESS sobre `472165e0d24274664839fb8a59b593c2126ffc21`; importación, suite funcional, smoke test, captura Compatibility y subida de artefacto `18009044808`.
- El primer intento `52196889501` falló por una aserción incorrecta del test: el fixture esperaba que un refugio no sellado mantuviera oxígeno en un entorno sin presión. El modelo consumía O₂ correctamente; el test se corrigió para exigir consumo. No se ocultó el fallo histórico.
- No es aún supervivencia jugable: no hay referencia desde `mundo_jugable.gd`, `jugador.gd` ni `Partida`. Los perfiles GENESIS no declaran presión total validada ni temperatura Kelvin, y el test confirma que no se inventan esos datos.
- La geometría/validación de refugios, UI/barras, input/eventos, conexión con guardados, daño/respawn y diagnóstico deben portarse a sus módulos actuales. La lógica antigua `calcular_refugio()` no desaparece: queda pendiente como responsabilidad del módulo de refugios/adapter de escena.

La captura de apertura del mismo SHA muestra el contacto frontal y fragmentación breve (24,45–25,0 s), pero a 28 s el cuerpo principal permanece casi intacto y aún se ven restos. Es una evidencia del impacto individual actual, no de destrucción planetaria multicuerpo ni de reacreción completa. Revisión de imágenes del artefacto: 16 capturas de 1280×720.


## Colisión y reacreción: comparación de PRs — 28-dic-2026

Main conserva el impacto entre el planeta objetivo y un único impactor principal, seleccionado por masa. El modelo matemático acepta varias masas, pero la escena pasa una sola. PR #62 contiene una variante visual con varios proyectiles secuenciales; no se adopta como física agregada porque no conserva una masa individual por cuerpo en el cálculo. La destrucción multicuerpo, transferencia de composición y formación de lunas/cometas a partir de restos permanece como objetivo de ORIGIN 002. Ver `docs/auditorias/COMPARATIVA_PR62_PR65_PR67_MAIN_2026-12-27.md`.
