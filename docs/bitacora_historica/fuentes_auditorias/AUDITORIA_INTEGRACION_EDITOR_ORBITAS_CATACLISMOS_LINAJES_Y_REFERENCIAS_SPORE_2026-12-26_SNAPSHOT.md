<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_INTEGRACION_EDITOR_ORBITAS_CATACLISMOS_LINAJES_Y_REFERENCIAS_SPORE_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 6c4bbad152c1a1d45c704124ce584a123fe34fa3. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de integración: editor, órbitas, cataclismos, linajes y referencias Spore

**Fecha:** 26-dic-2026  
**Estado:** diagnóstico confirmado + especificación de correcciones y dependencias; no declarar implementadas las propuestas.  
**Repositorios revisados:** `SrMrLDavid/Ecos-del-Cosmos`, `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` y comprobación de separación de `SrMrLDavid/CISPPH`.  
**Código observado:** rama `chatgpt/ORIGIN001-admin-consola-pruebas-20261226`, HEAD `9f500c91cf36c93c352b859305ca0ab439d06894`, apilada sobre PR #62; no es `main`.  
**Referencia visual:** vídeo MP4 adjuntado por el PO en esta conversación (67,4 s; 1080×1920; 60 fps).

## 1. Resumen ejecutivo

El PO reporta que las pruebas reales desde PC y teléfono siguen mostrando cuatro carencias centrales: no hay editor anatómico integrado; las células descendientes no actúan como organismos autónomos; la cinemática no hace legible la destrucción/reconstrucción de un planeta; y las ondas/“ecos” no producen la interacción ambiental y biológica esperada. También solicita que el juego se diseñe para PC, móviles, consolas y demás plataformas compatibles desde la arquitectura inicial, y que se estudien/aprovechen las referencias del repositorio privado Spore.

La inspección del código confirma la mayor parte de estas observaciones. Se detectan además dos matices importantes:
- Los protoplanetas sí reciben radios orbitales, velocidades, fases, excentricidades e inclinaciones individuales; sin embargo, las inclinaciones son pequeñas y sus planos casi coplanares, por lo que la imagen puede leerse como un solo plano/carril. El problema es principalmente de representación y variedad orbital, no que el código asigne literalmente una órbita única.
- La colisión actual no es una simulación de destrucción/reacreción. El cuerpo final ya está creado; los impactores se ocultan al contacto, se emiten partículas y una onda, el planeta aumenta algo de escala y se añaden pequeños fragmentos/marcas. No se rompe el cuerpo central ni se reconstruye desde un conjunto de fragmentos.

La prioridad es cerrar estas brechas con especificaciones y pruebas explícitas, no etiquetar como completado un sistema que solo tiene una parte visual.

## 2. Auditoría del editor de organismos

### 2.1 Estado real confirmado

En el árbol del proyecto de la rama inspeccionada no hay escena/módulo de editor anatómico integrado. En `juego/scripts/etapas/celula/escena_celula.gd` existen `panel_evo`, `botones_evo` y funciones como `_refrescar_evo()` y `_evolucionar()`. La selección de una parte aplica directamente `Genoma.con_parte()` al organismo actual y actualiza su representación. Es un panel de mejoras/rasgos automáticos, no un editor espacial de anatomía.

El sistema de genoma `juego/scripts/etapas/celula/genoma.gd` mantiene dimensiones corporales, color y una lista de partes, pero no expone todavía un flujo de edición con puntos de inserción, manipulación espacial, compatibilidad anatómica, historial de cambios, previsualización y confirmación.

**Veredicto:** el editor prometido sigue pendiente. No describir los botones actuales como editor de criaturas ni como equivalente funcional al editor de Spore.

### 2.2 Especificación funcional propuesta

Diseñar dos experiencias relacionadas, no un único editor que asuma que toda vida es vertebrada:

1. **Editor microbiano/protocelular:** cuerpo blando, membrana, polos, gradientes, simetría, núcleo/compartimentos cuando corresponda, cilios, flagelos, pseudópodos, sensores y estructuras de alimentación/defensa.
2. **Editor de organismos multicelulares:** cuerpo malleable con eje morfogenético cuando corresponda, módulos flexibles, ejes segmentados, grafos ramificados, extremidades, aletas, alas, tentáculos, órganos sensoriales, boca/aparato de alimentación, cubiertas y estructuras reproductivas.

El editor debe permitir:
- seleccionar y colocar rasgos sobre puntos de inserción compatibles;
- mover, rotar, escalar y reflejar cuando la anatomía admita simetría;
- editar cuerpo y proporciones, no solo adjuntar piezas prefabricadas;
- deshacer/rehacer, comparar antes/después y cancelar sin perder el organismo;
- ver una previsualización 3D actualizada y probar locomoción, estabilidad, alimentación, percepción y coste energético;
- mostrar capacidad, coste, contrapartida, incompatibilidades y consecuencias de cada cambio;
- conservar una identidad genética/linaje y generar el fenotipo a partir de datos, sin convertir la evolución en una tienda de órganos.

La UI debe adaptar paneles, tamaño de objetivos táctiles, cámara, rotación, arrastre y controles a ratón/teclado, mando y pantalla táctil. En móviles, preferir paneles plegables, gestos explícitos, botones grandes y evitar depender de hover o precisión de cursor.

## 3. Auditoría de descendientes y población autónoma

### 3.1 Estado real confirmado

En `escena_celula.gd`, `_hijas()` instancia dos objetos `Criatura`, les aplica el mismo `genoma` y `_actualizar_visual_hijas()` les asigna posiciones sinusoidales alrededor de `sim.pos`. En `sim_celula.gd`, `dividir()` registra dos posiciones en `hijas`, incrementa divisiones y reinicia contadores químicos. No se observa una simulación individual conectada a esas dos criaturas.

La población ambiental se genera mediante `Microbios`, pero la escena actual los presenta como individuos ambientales sensoriales que derivan y reaccionan a pulsos; no se ha demostrado un bucle completo de alimentación, reproducción, selección y linaje para cada uno.

**Veredicto:** las hijas actuales son duplicados visuales. No tienen todavía IA autónoma ni utilidad ecológica demostrada.

### 3.2 Arquitectura necesaria

Cada individuo debe poseer, como mínimo:
- ID persistente y linaje/padre;
- genoma heredable y fenotipo;
- energía/metabolismo, salud, edad y estado vital;
- percepción y señales disponibles;
- objetivos y prioridades: buscar recursos, alimentarse, huir, defenderse, explorar, descansar, reproducirse y responder a ecos;
- locomoción limitada por anatomía y medio;
- decisiones con memoria corta/contextual, no movimientos aleatorios sin propósito;
- variación heredable acotada y mutaciones reproducibles por semilla;
- ciclo de vida y persistencia tras guardar/cargar.

Para el coste multiplataforma, separar agentes cercanos (simulación completa), agentes a media distancia (actualización reducida) y poblaciones lejanas (estadística agregada por especie/nicho). El LOD de población nunca debe fingir una extinción narrativa: una reducción de detalle de simulación es una optimización técnica, no una catástrofe del mundo.

## 4. Órbitas: causa probable de la lectura visual incorrecta

En `juego/scripts/vista/cinematica_inicio.gd`, `_crear_sistema_joven()` asigna a cada protoplaneta:
- `dist = 22 + i × 5.2`;
- velocidad `0.35 / sqrt(dist / 22)`;
- fase inicial diferente;
- excentricidad e inclinación distintas, aunque pequeñas;
- un carril visual Torus por radio.

`_animar_sistema()` actualiza el ángulo de cada nodo por separado y calcula una órbita elíptica simplificada. Por tanto, el código no pone todos los planetas en una misma órbita circular de igual radio. El defecto visible es que las órbitas son casi coplanares, de inclinaciones limitadas a pocos grados, las diferencias se perciben poco en cámara y los carriles circulares no comunican bien la trayectoria elíptica.

### Corrección de diseño

Representar cada órbita con elementos orbitales deterministas propios: semieje mayor, excentricidad, inclinación, longitud del nodo ascendente, argumento del periastro y fase/anomalía inicial. El período debe derivarse de masa estelar y semieje mayor, no asignarse arbitrariamente. La inclinación debe variar con límites razonables; no todos los sistemas deben ser dramáticamente caóticos, pero la cámara debe poder distinguir planos y separaciones. Dibujar carriles elípticos inclinados y permitir ocultarlos desde UI. Añadir lunas con órbitas alrededor de su planeta, sin confundirlas con la órbita estelar.

Para móviles/Compatibility, mantener un modelo orbital determinista y simplificado, no una integración N-body costosa. Los encuentros/perturbaciones se calculan como eventos seleccionados y no exigen simular millones de cuerpos.

## 5. Impactos: diagnóstico de destrucción ausente

En `_crear_colision()` se crea primero el planeta final con `FormasPlaneta.construir()`. Luego se generan impactores pequeños que siguen trayectorias de aproximación. En `_animar_colision()`, al llegar, se llama `_impacto()`. Esta función incrementa el contador, aumenta un poco la escala del cuerpo central, oculta el impactor, crea una concha de onda y partículas CPU, y llama a `_crear_acrecion()`. La reacreción actual coloca una marca superficial y genera pequeños fragmentos que retornan. No hay fractura del cuerpo central, presupuesto de masa, nube de fragmentos a escala planetaria ni reconstrucción del planeta desde los restos.

**Veredicto:** el sistema actual representa impactos menores sobre un planeta ya formado; no representa la secuencia de destrucción y nueva formación solicitada por el PO.

### Modelo procedural nuevo

Separar:
1. **Evento físico/determinista:** cuerpos, masas relativas, densidad/composición, velocidad relativa, ángulo, energía, rotación y estado térmico.
2. **Clasificación del resultado:** acreción/fusión, impacto rasante (hit-and-run), cráter/eyección, erosión, disco de escombros, disrupción parcial o fragmentación extensa.
3. **Contabilidad de masa:** cuerpo remanente, fragmentos ligados, material que escapa, lunas/anillos y material reacretado. El modelo puede ser simplificado, pero no debe crear/destruir masa arbitrariamente.
4. **Presentación:** silueta que se deforma/rompe, grietas y eyección, fragmentos con trayectorias legibles, polvo y material fundido, nube/disco, reacreción gravitatoria, coalescencia y remodelado del cuerpo.
5. **Evolución posterior:** océano de magma cuando corresponda, diferenciación interna, corteza, enfriamiento, desgasificación, atmósfera e hidrosfera potencial. La habitabilidad se evalúa con varios factores y no por cambiar el color del planeta.

La escena del vídeo del PO aporta una referencia de lectura visual: planeta vivo/estable, fenómeno energético, ruptura extensa, fragmentación con material incandescente, restos distribuidos en el espacio y transición a un mundo reconstruido. No se debe copiar el estilo voxel ni sus recursos; la adaptación será artesanal y propia, con fragmentación legible, escala y ritmo controlados.

## 6. Catástrofes aleatorias, extinciones y reinicio ecológico

El PO propone que el universo no tenga un único origen de partida. Un planeta o sistema puede tener una historia biológica anterior, sufrir una catástrofe, quedar esterilizado o alterado y, tras escalas temporales enormes, volver a ser escenario de vida nueva. La catástrofe puede ser natural, cósmica, biológica, anómala o provocada por una civilización inteligente.

### Catálogo de familias de eventos

- **Local/planetario:** impacto, volcanismo extremo, cambio climático, glaciación, pérdida de océanos, atmósfera erosionada, inversión/cambio del campo magnético, mareas extremas, colapso ecológico, patógeno ficticio, invasión biológica o cambio químico.
- **Estelar/sistema:** fase evolutiva estelar coherente con masa/edad, fulguración/radiación, supernova/GRB a distancia físicamente relevante, inestabilidad orbital, planeta errante o colisión de cuerpos.
- **Galáctico/cósmico:** encuentro/merger galáctico, interacción con agujero negro, paso por región de radiación o perturbación de gran escala. Sus consecuencias deben respetar escalas de masa y energía.
- **Inteligencia/ciencia ficción:** flota de una especie desconocida, guerra, extracción de recursos, arma planetaria o destrucción deliberada. Debe ser un evento narrativo raro, con señales/ruinas/fragmentos tecnológicos y no presentarse como fenómeno natural.
- **Anomalía única:** sucesos excepcionales ligados al misterio del origen; mantenerlos como ficción y no atribuirles explicación científica hasta decisión del PO.

### Reglas de coherencia

- El evento se elige por semilla y contexto: estrella, distancia, órbita, masa, atmósfera, océanos, biosfera, edad y región galáctica.
- No todos los planetas deben sufrir catástrofes ni todas las catástrofes deben destruir toda la vida.
- Distinguir extinción parcial, colapso de ecosistema, esterilización, destrucción planetaria, pérdida del sistema y evento galáctico.
- Un planeta destruido puede dejar fragmentos, disco, anillos, lunas, meteoritos o material que más tarde se incorpora a otros cuerpos.
- Restos de un planeta no forman por sí solos una galaxia: una galaxia exige una escala de masa y proceso cosmológico totalmente distintos. Un evento galáctico debe proceder de dinámica galáctica, no de la materia de un planeta.
- Una civilización que destruye un planeta/sistema se clasifica como historia de inteligencia tecnológica, no como catástrofe natural.

### Compatibilidad con la regla de planeta inicial virgen

La PR #43 ya registra la regla del PO de iniciar una partida en un planeta sin vida previa. La nueva idea introduce un posible conflicto semántico: ¿“virgen” significa sin vida actual, o sin vida en toda su historia? No cambiar esa regla en silencio. Se proponen dos modos pendientes de decisión:
- **Origen primario:** mundo sin biosfera anterior conocida.
- **Renacimiento tras catástrofe:** mundo que tuvo vida, fue devastado/esterilizado y recibe una nueva historia evolutiva después de mucho tiempo.

Ambos pueden comenzar sin organismos actuales, pero la segunda opción conserva fósiles, química, minerales, ruinas o señales de una biosfera anterior. El PO debe confirmar si esta excepción forma parte de la regla canónica.

### Separar catástrofe real de “limpieza de bots”

La limpieza de población por exceso de agentes no debe borrar individuos silenciosamente ni convertirse en un botón técnico. Si el PO quiere que la población se renueve mediante eventos, el sistema debe generar una causa diegética coherente y registrar su consecuencia ecológica. En cambio, el LOD, el pooling y la reducción de agentes lejanos son optimizaciones invisibles que jamás deben contarse como extinción real ni generar recursos.

## 7. Recipiente sellado, recurrencia de Poincaré y Boltzmann

La idea del PO se registra como inspiración para un misterio narrativo, pero necesita una corrección científica para no convertir una simplificación viral en un hecho.

- El teorema de recurrencia de Poincaré requiere condiciones matemáticas específicas: espacio de estados de medida finita y dinámica que preserve la medida. Para casi todos los estados iniciales, el sistema vuelve arbitrariamente cerca de una región/estado anterior repetidamente. No garantiza que cada átomo regrese exactamente a la misma posición ni que una manzana reaparezca idéntica en todos sus detalles.
- La descripción “hay un número finito de combinaciones” es una simplificación incorrecta para un espacio clásico continuo de posiciones y momentos. La conclusión relevante es recurrencia cercana bajo hipótesis concretas, no una reconstrucción exacta garantizada.
- La segunda ley de la termodinámica es estadística y la recurrencia idealizada no la elimina; el tiempo de recurrencia puede ser descomunal. No fijar (10^{10^{50}}) años como valor científico universal para una manzana: depende del modelo y no queda respaldado como una cifra general.
- Los cerebros de Boltzmann son una discusión especulativa en ciertos modelos cosmológicos sobre fluctuaciones raras, no una demostración de que una caja pueda generar un nuevo Big Bang/universo.
- Una caja con masa/energía finitas no contiene por sí sola los recursos para formar estrellas/galaxias reales. La idea de “universo dentro” se mantiene como ficción/anomalía narrativa, no consecuencia física demostrada.

### Uso narrativo propuesto

El recipiente podría contener rastros de patrones, estructuras o información que parecen reconstruirse después de una destrucción, sin afirmar que los mismos átomos vuelven exactamente a su configuración. Puede ser una pista sobre memoria física, recurrencia, observación incompleta o un fenómeno ficticio. La conexión con el misterio de la manzana encerrada sigue no canónica hasta que el PO recupere la historia original y la apruebe.

## 8. Extracción de conocimiento del repositorio privado Spore

Se consultaron los árboles Git reales y archivos de texto seleccionados, no solo los resúmenes anteriores.

### Inventario observado

- Rama privada `main`: 50.565 entradas en el árbol recursivo; 49.994 archivos bajo `Spore (Game & Graphics)/`.
- Rama `study/01-inventario-y-analisis-inicial`: incluye índice maestro, 11 manifiestos/README y dos estudios escritos; mantiene el archivo gráfico y la documentación de investigación.
- Rama `carga/referencias-spore-p1-p2`: 56.517 entradas en el árbol consultado; incluye la carpeta `Spore Audio` (5.946 entradas observadas) además de los recursos gráficos. La extensión `.snr` aparece 3.381 veces en esa rama.
- La documentación privada indica que el inventario de 49.994 archivos gráficos se ha clasificado por extensiones y rutas, pero no que cada binario haya sido decodificado. La carga LFS masiva se validó mediante una muestra por los límites indicados por GitHub; no afirmar verificación individual de todos los objetos.

### Familias útiles encontradas

- `CellEditorTemplates/`: plantillas de ojo, boca, movimiento ciliar/flagelar/jet y armas celulares.
- `CreatureEditorTemplates/`: plantillas de antenas, ojos, orejas, pies, agarres, boca, aletas, alas, extremidades y detalles.
- `editor_rigblock~/`, `creature_rigblock~/`: plantillas, conectores, partes, capacidades, escalas y metadatos anatómicos.
- `animations~/`: clips, canales, eventos y acciones.
- `gait1.gait.gait_t`, `gait2.gait.gait_t`: perfiles de marcha separados de clips.
- `gameEffects_3~/`: definiciones de efectos, partículas, duración, rampas, LOD y asociaciones.
- `CreaturePartIcons~/`, `editors_creature~/`, `AssetBrowserGraphics/`, `global_ui~/`, `layouts_atlas_2~/`: patrones de catálogo, miniaturas, navegación y estados de interfaz.
- `skinPaint_script~/`, `skinPaint_texture~/`: flujo de mapas de superficie/pintura.

### Archivos de metadatos consultados directamente

- `CellEditorTemplates/CellMovementFlagellaTemplate.prop.prop_t`: hereda de una plantilla de movimiento celular, asocia el rasgo a capacidades de flagelo/movimiento/velocidad y registra coste, iconos y tipo de rigblock.
- `CreatureEditorTemplates/CreatureFootTemplate.prop.prop_t`: declara conectores bola, ejes de deformación, restricciones de orientación, comportamiento de pie y tipo de rigblock.
- `CreatureEditorTemplates/LimbAssemblyTemplate.prop.prop_t`: declara un tipo de elemento de ensamblaje de extremidad y referencias de editor/desbloqueo.

Esto confirma un patrón de arquitectura útil: **definición biológica → plantilla/conectores → geometría/rig → capacidades → animación/gait → eventos de audio/VFX → miniatura y UI**. No se importan assets, modelos, texturas, animaciones ni código propietario. La privacidad del repositorio no concede derechos de redistribución; el juego final debe reconstruir sistemas y recursos originales o utilizar licencias verificadas.

Los estudios privados `INDICE_MAESTRO.md`, `estudios/2026-12-18_ESTUDIO_001_primera_lectura.md`, `ESTUDIO_002_muestras_visuales_UI_editor_y_piel.md` y `manifiestos/README_INVENTARIO_REMOTO.md` ya conservan un análisis más amplio. El documento `docs/investigacion/ESTUDIO_SPORE_P1_P2_INICIAL.md` en PR #38 del repo principal sintetiza la primera lectura; PR #38 sigue siendo documental y no significa que los recursos estén integrados en el juego.

## 9. Multiplataforma como requisito de arquitectura

La matriz de plataformas debe incluir PC, Android/iOS cuando sean viables, consolas con sus requisitos de publicación y otros dispositivos compatibles. No prometer compatibilidad universal sin pruebas y SDKs de cada fabricante. La arquitectura común debe separar simulación y presentación, usar controles abstractos, UI adaptable, presupuestos de memoria/CPU/GPU por perfil, calidad dinámica, guardado robusto y alternativas para hardware débil.

Requisitos mínimos para cada nuevo sistema:
- ratón/teclado, mando y táctil desde el diseño;
- escalado de UI, safe areas, orientación y relación de aspecto;
- controles accesibles y reasignables;
- GDScript/Compatibility como ruta base mientras sea viable;
- evitar dependencias nativas/GDExtensions sin builds probados para cada plataforma;
- pruebas en PC antiguo y Moto G54, además de pruebas virtuales;
- reportar FPS, memoria, temperatura/consumo cuando se disponga de medición física.

El hecho de que el PO pruebe tanto en PC como en teléfono debe quedar en la matriz de aceptación, no como una prueba opcional posterior.

## 10. Orden de trabajo y dependencias

| Prioridad | Trabajo | Entrega / dependencia |
|---|---|---|
| P0 | Rediseño de cinemática: órbitas legibles, impacto con fractura, fragmentación, reacreción y enfriamiento | Revisión de 010A.5/010A.6; no cerrar por CI sola |
| P0 | Revisión del sistema de ecos y respuesta del entorno/membrana | Prototipo aislado; validar visual y audio en PC/móvil |
| P1 | Especificación y prototipo del editor microbiano y editor multicelular | 010B, después de aceptación 010A |
| P1 | Agentes descendientes autónomos, metabolismo, objetivos, linaje y herencia | 010B; no presentar clones actuales como IA |
| P1 | Sistema de catástrofes y memoria de biosferas anteriores | Diseño de universo; requiere resolver semántica de planeta virgen |
| P2 | Extraer y clasificar siguientes lotes de metadatos Spore: conectores, rigblocks, animaciones, gait, VFX y audio | Investigación en repo privado + reconstrucción independiente |
| Continuo | Matriz multiplataforma y pruebas físicas PC/teléfono | Cada PR de UI, simulación, cinemática o audio |

**Puerta de entrada:** 010A sigue sin aceptación formal; 010B permanece bloqueada. Se puede preparar la especificación y la investigación de 010B, pero no declarar iniciada su implementación. No crear entradas oficiales nuevas ni alterar la numeración ORIGIN. PR #62/#65 siguen separadas de `main`; PR #63 es la rama documental.

## 11. Fuentes científicas y de referencia

- Gabriel & Cambioni (2023), *The Role of Giant Impacts in Planet Formation*, Annual Review of Earth and Planetary Sciences: https://www.annualreviews.org/content/journals/10.1146/annurev-earth-031621-055545
- USGS, síntesis de resultados de impactos gigantes: https://www.usgs.gov/publications/role-giant-impacts-planet-formation
- National Academies, acreción de planetesimales y embriones: https://www.nationalacademies.org/read/26522/chapter/8
- National Academies, consecuencias geológicas/geofísicas/geoquímicas de colisiones: https://www.nationalacademies.org/read/26522/chapter/9
- Asphaug, Agnor & Williams (2006), *Hit-and-run planetary collisions*, Nature: https://www.nature.com/articles/nature04311
- Cambridge, *Foundations of Statistical Mechanics*, sección 2.4 Poincaré Recurrence: https://www.cambridge.org/core/elements/foundations-of-statistical-mechanics/6413B95F18EFDD5259DDAEB90E388031
- Stanford Encyclopedia of Philosophy, *Philosophy of Statistical Mechanics*: https://plato.stanford.edu/entries/statphys-statmech/
- Daniel Arovas (UC San Diego), *Irreversibility and Poincaré Recurrence*: https://phys.libretexts.org/Bookshelves/Thermodynamics_and_Statistical_Mechanics/Thermodynamics_and_Statistical_Mechanics_(Arovas)/03%3A_Ergodicity_and_the_Approach_to_Equilibrium/3.03%3A_Irreversibility_and_Poincare_Recurrence
- Saad (2024), *Lessons from the void: What Boltzmann brains teach*: https://onlinelibrary.wiley.com/doi/10.1111/phib.12353

## 12. Registro de veracidad

Esta auditoría confirma la ausencia del editor anatómico integrado, la naturaleza visual de las hijas, el comportamiento del código orbital y la falta de destrucción/reacreción planetaria real en la rama inspeccionada. Las propuestas de editor, agentes autónomos, catástrofes aleatorias y reconstrucción planetaria siguen siendo diseño/investigación hasta que existan código, pruebas y aceptación. No se copiaron activos de Spore, no se modificó `main`, no se fusionó ninguna PR y no se inició 010B.
