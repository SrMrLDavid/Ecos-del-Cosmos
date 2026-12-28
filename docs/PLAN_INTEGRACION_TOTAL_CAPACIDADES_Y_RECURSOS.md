# Plan de integración total de capacidades y recursos — Ecos del Cosmos

**Fecha:** 27-dic-2026  
**Base:** `main` en `36aa5e45192f24526bc6e7274a8fd1cf609362e1`  
**Estado:** regla de trabajo aprobada por instrucción expresa del PO; inventario y portado por fases en curso. Este documento no declara integradas las funciones que todavía no tienen consumidor y prueba.

## 1. Decisión operativa del PO

La optimización **no puede reducir el alcance funcional del videojuego**. El objetivo es conservar las capacidades útiles que ya existen o que están disponibles en los repositorios, mejorar su diseño e implementación y conectarlas en la fase de juego donde realmente aporten valor.

Se corrige expresamente el criterio usado en parte de la auditoría anterior:

- Que una carpeta no tenga referencias `res://` desde las diez escenas actuales **no significa** que su contenido no sirva, esté obsoleto o deba quedar fuera del juego.
- Que un módulo no esté en la escena de arranque tampoco demuestra que no tenga una función futura necesaria.
- `.gdignore` significa únicamente **cuarentena temporal de importación/escaneo de Godot**. No equivale a eliminar, rechazar, descartar, dar por inútil ni cerrar la tarea de integración.
- La presencia de un archivo dentro de Git tampoco significa que ya esté integrado: hace falta conectarlo a un sistema propio, mejorar su implementación y demostrarlo con pruebas.
- No se copiarán proyectos externos enteros ni se incorporarán dependencias incompatibles por volumen. Se conservará su contenido y se portarán las capacidades aprovechables con API, recursos y código originales de Ecos del Cosmos.
- La optimización se hará por calidad adaptable, LOD, streaming, pooling, cachés, compresión adecuada y algoritmos. No por eliminar mecánicas, ecosistemas, efectos, texturas útiles ni comportamientos.

**Resultado exigido:** todas las funciones que sigan siendo útiles para la visión del juego deben acabar en uno de estos estados: integradas y probadas; en desarrollo para su fase; sustituidas por una versión original mejor; o bloqueadas por una razón documentada de licencia/compatibilidad, con alternativa de implementación. No se marcarán como descartadas solo por estar sin usar hoy.

## 2. Estados obligatorios del inventario

| Estado | Significado |
|---|---|
| **Integrado y activo** | Tiene consumidor en el juego, participa en la experiencia y pasa pruebas. |
| **Integrado parcialmente** | Una parte funciona; faltan conexiones, comportamiento, presentación o cobertura. |
| **Portado/mejorado para otra fase** | Su capacidad está reservada a un hito posterior con contrato y criterio de aceptación. |
| **Referencia de adaptación** | Se conserva el original para estudio; la capacidad se implementará con tecnología/código/arte de Ecos. |
| **Pendiente de procedencia/licencia** | No se distribuye ni se carga aún; se investiga su fuente y, mientras tanto, se puede recrear una alternativa original. |
| **Sustituido por versión propia** | La función permanece, pero una implementación original más adecuada reemplaza el mecanismo anterior. |
| **No pertenece a Ecos** | Solo para material ajeno al videojuego, duplicados demostrados o el proyecto CISPPH, que permanece separado. |

La palabra **«Archivo»** en inventarios históricos debe leerse como memoria de prototipo y reserva para rescatar/portar capacidades a la fase adecuada, salvo que exista una decisión explícita de descarte del PO. No se usará como sinónimo de “no incorporar”.

## 3. Mapa de recursos gráficos y de planeta

| Fuente / carpeta | Lo que contiene y procedencia conocida | Sistema de destino | Trabajo de integración/mejora |
|---|---|---|---|
| `juego/recursos_planetarios/hdri/` | Siete HDRI Qwantani 1K de Poly Haven CC0 y catálogo solar. | Entornos de superficie, ciclo día/noche e iluminación de biomas. | Integrados bajo demanda en el prototipo 3D de superficie mediante `PerfilEntornoPlanetario`; radiancia 64 y fallback procedural. Pendiente de perfilado de hardware y conexión al flujo de partida. |
| `juego/recursos_materiales/arquitectura/` | Cinco conjuntos PBR 1K de Poly Haven CC0; albedo, normal OpenGL y ARM. | Mampostería, muros, refugios, ruinas, cimientos y pavimentos. | Biblioteca y laboratorio integrados; baja=albedo, media=albedo+normal, alta=PBR completo. No se usan como geología universal. Conectar a construcción/refugios cuando ese sistema se porte. |
| `juego/recursos_planetarios/blue_marble_nasa.webp` | Blue Marble Next Generation de NASA Visible Earth / NASA Earth Observatory, dominio público. | Preset terrestre de referencia y laboratorio planetario. | Integrado como textura opcional de `PlanetaProc` y preset Terra; la generación procedural continúa por defecto. |
| `juego/textures/` | Mapas de roca, hierba, arena, grava, suelo, nieve, estrellas, normales y gradientes; licencia/procedencia de esta carpeta aún por confirmar. | Biblioteca de biomas, relieve y materiales de superficie; mapas auxiliares para cuerpos celestes si corresponden. | Reconstruir procedencia archivo por archivo; validar resolución/UV/normal; convertir a variantes comprimidas; crear materiales propios y fallback procedural. Hasta aclarar licencia, no redistribuir como recursos finales. |
| `juego/images/` | Mapas de Sol, Tierra, Júpiter, Marte, Luna, asteroide, Vía Láctea/cubemap, órbitas y espacio; procedencia pendiente por archivo. | Referencias, atlas, cubemap, presets celestes y herramientas de diseño. | Identificar fuente/licencia y resolución; conectar solo las imágenes adecuadas o rehacerlas proceduralmente. Evitar cargar texturas 8K en dispositivos de baja memoria. |
| `juego/props/` | OBJ/escenas de rocas grandes, rocas, guijarros y hierba; procedencia pendiente. | Decoración planetaria, suelo, biomas, zonas de recolección y efectos de impacto. | Revisión de licencia; retopología/normalización de escala; colisión simplificada; LOD e instancing/pooling; variantes originales si la fuente no permite redistribución. |
| `juego/materials/` y `juego/shaders/` | Materiales y shaders de demos/Planet LOD u otros módulos, con dependencias acopladas. | Materiales de planeta, terreno, atmósfera, nubes y superficies. | No activar todos juntos. Extraer parámetros/ideas, reimplementar en materiales/shaders propios compatibles con Godot 4.7.2 Compatibility y crear rutas de calidad baja/media/alta. |
| `juego/referencias_externas/planet_lod/` | Planet, PlanetCamera, Quad, Chunk y TerrainNoise conservados como referencia; licencia del código aún no verificada. | Planeta de superficie a gran escala y futura exploración cercana (ORIGIN 002/etapas de superficie). | Portar conceptos, no asumir que el código externo es integrable: quadtree, presupuesto de subdivisiones/frame, pooling de chunks, frustum/horizon culling, origin shifting y coherencia ruido CPU/GPU. Integrar con `FormasPlaneta`/`PlanetaProc` propios y medir. |
| `juego/resources/` y `juego/terrain/` | Recursos voxel, iVoyager y motor de terreno C/C++; distintas procedencias y dependencias. | Deformación geológica, excavación, destrucción y modificación del entorno en etapa de superficie. | Conservar para estudio; extraer necesidades de API, persistencia, instancing y LOD. Diseñar terreno continuo/no cúbico y editable que encaje con Ecos. No activar todo el motor externo como dependencia obligatoria. |

### Priorización visual

1. Conectar una biblioteca de materiales de planeta/bioma que combine relieve procedural, capas y mapas compatibles con la licencia.
2. Reutilizar iluminación HDRI y perfiles solares en escenas donde el jugador esté sobre o cerca de una superficie planetaria.
3. Incorporar rocas, guijarros, vegetación y detalle con LOD, colisión barata y densidad por calidad.
4. Integrar mapas celestes de referencia solo con créditos verificados y límites de memoria; mantener generación procedural como fallback.
5. Mantener la dirección artesanal del juego: plastilina, papel, cartón, madera y materiales propios. Los recursos PBR realistas pueden ser una base de respuesta física, no una obligación de que todo termine con aspecto fotográfico/plano.

## 4. Audio y diseño sonoro

- Permanecen activos los OGG con consumidores actuales y el sistema de audio procedural catalogado en `juego/datos/sonidos.json`.
- `juego/sounds/` contiene ambientes y efectos de nave, superficie, excavación, impactos y otros prototipos. Su ausencia de referencias actuales no los hace inútiles. Se revisarán procedencia, licencia, loop, volumen, calidad y contenido mediante escucha; las piezas útiles se integrarán por contexto. Lo que no tenga licencia clara se recreará.
- `juego/audio/` conserva también `burbuja.ogg`, `pulso_eco.ogg` y varios MP3 sin consumidor actual. No se borran ni se convierten automáticamente en audio final. Se identificará fuente/licencia y se escucharán cuando corresponda.
- La línea de diseño exige sonido original, orgánico, natural, variado y coherente con el entorno. Evitar pitidos sintéticos repetitivos y música/audio de terceros sin permisos. El sintetizador procedural GENESIS/EON es una capacidad que debe modernizarse, no olvidarse.

## 5. Funciones recuperables de GENESIS y EON

| Sistema / funciones históricas | Valor que debe preservarse | Destino esperado |
|---|---|---|
| `audio_notas.gd`, `audio_notas.json` y patrones de ecos | Sonido/canto procedural, escalas, timbres por planeta, capas y variación. | Sistema sonoro biológico y Eco; rediseñar generación para que no suene a pitidos repetitivos. |
| `ecos.json`, ocho especies, hábitats y rasgos | Catálogo de diversidad y memoria de especies. | Bestiario/cuaderno de observación, fauna de etapas posteriores y linajes. |
| Perfiles planetarios, elementos, materiales, suelos y vegetación | Relaciones entre geología, química y ecología. | Catálogos científicos de planetas/biomas conectados con generación procedural y supervivencia. |
| `ciclo_supervivencia.gd` | Día/noche, oxígeno, estrés térmico y necesidades ambientales. | Rehacer como necesidades por etapa/especie: no asumir oxígeno libre antes de que exista, y separar atmósfera de metabolismo. |
| Recolección, refugios, construcción, minería y derrumbes | Interacción del jugador con el terreno, recursos, refugio y consecuencias geológicas. | Portar a exploración/superficie con terreno continuo y estética propia, no cubos tipo Minecraft. |
| `ecos_3d.gd`, `cuaderno.gd`, HUD y nacimiento del Eco | Observación, registro, canto, descubrimiento y misterio narrativo. | Integrar sus capacidades en cuaderno/bestiario/diario y sistemas del Eco; diseñar interfaz nueva y accesible. |
| Árbol tecnológico, recetas e industria | Progresión, fabricación, descubrimientos y organización de recursos. | Etapas avanzadas de civilización/tecnología; preservar datos e ideas, revisar ciencia y balance antes de reescribir. |
| Nave, espacio 2D, fondo y prototipos antiguos | Navegación, control, orientación, exploración y feedback. | Portar funciones útiles a navegación espacial 3D; no conservar la presentación 2D si no corresponde al producto final. |

## 6. Referencias externas y capacidades que inspiran

- **Spore:** habilidades con requisitos/costes, montaje celular/anatómico, anclajes, simetría, músculos, remapeo de animación, rutinas, objetivos, grupos, ecología, VFX, recetas de terreno, misiones y herramientas de editor. Se reimplementarán como contratos y comportamientos originales; no se copian ni redistribuyen modelos, texturas, sonidos, animaciones, shaders ni código protegido.
- **Thrive/N1:** patrones de serialización versionada, validación, utilidades de desarrollo, tests y herramientas. Adaptar lo que falte en Ecos; la biblioteca N1 identificada usa .NET 11/C# 15 y no puede conectarse directamente al runtime Godot 4.7 basado en .NET 8 sin una evaluación específica.
- **I, Voyager:** conceptos de proximidad, streaming, jerarquía de cuerpos, LOD y activación/sueño por distancia. Portar la capacidad a las entidades y cámaras de Ecos, no importar su árbol de dependencias completo.
- **Voxel/terreno destructible:** conservar algoritmos y herramientas para estudiar persistencia, generación de mallas, instancing y edición. La experiencia del juego debe usar terreno orgánico continuo y materiales propios, salvo decisión creativa posterior del PO.

## 7. Orden de trabajo por fases

| Fase | Integración funcional | Dependencias principales |
|---|---|---|
| **A. Consolidar 010A** | Conservar menú, ajustes, localización, entrada, guardado, carga, cinemática, transición y primera división; revisar cualquier mejora valiosa de PR #62/#65/#67 sin sobrescribir main. | Puerta A, CI, capturas y pruebas del PO. |
| **B. Planetas y sistemas (ORIGIN 002)** | Mejorar formación, composición, biomas, materiales, atmósferas, LOD, órbitas, catástrofes, impactos y destino de material; sistemas multi-cuerpo según hoja de ruta. | FormasPlaneta, PlanetaProc, catálogos, referencias Planet LOD, perfiles visuales y recursos con licencia. |
| **C. Mundo celular y evolución** | Capacidades celulares data-driven, alimentación, percepción, defensa, movilidad, división con hijas autónomas, herencia, selección y comportamiento ecológico. | SimCelula, Genoma, Microbios, referencias conceptuales y pruebas de hábitat. |
| **D. Superficie y ecología** | Superficies continuas, ciclos ambientales, agua/clima, biomas, criaturas, IA, locomoción, IK, materiales, vegetación, recolección, refugios y terreno editable. | Perfiles HDRI/sol, biblioteca de materiales, props autorizados, LOD, audio ambiental y física. |
| **E. Criaturas y herramientas creativas** | Editor modular de organismos, anatomía, capacidades, animación procedural, IK contextual, cuaderno/bestiario y personalización. | Genoma, sockets/anclajes, límites biomecánicos y assets originales. |
| **F. Civilización y exploración avanzada** | Tecnología, recetas, industria, construcción, comercio, diplomacia, misiones, nave y eventos espaciales. | Datos recuperados de GENESIS, referencias de Spore/Thrive/I, Voyager y sistema persistente. |

El orden es una guía funcional, no autorización para saltarse las puertas oficiales: **010B/Entrada 011 continúan bloqueadas hasta la aceptación expresa de 010A**. Las capacidades de ORIGIN 002 u otras etapas pueden investigarse y documentarse en paralelo, pero no se presentarán como parte de 010A si no lo son.

## 8. Requisitos para declarar una capacidad integrada

Cada elemento debe tener una ficha o fila de matriz con:

1. **Identidad y procedencia:** ruta, autor/fuente, versión y licencia/permiso.
2. **Contrato funcional:** qué debe hacer, con qué datos entra y qué resultado entrega.
3. **Etapa destino:** dónde participa en la experiencia y por qué.
4. **Adaptación:** conservar, mejorar, portar o rehacer; consumidores reales en escena/datos.
5. **Calidad adaptable:** versión de baja/media/alta, fallback y límites de CPU/GPU/RAM/almacenamiento.
6. **Verificación:** prueba lógica, integración en escena, revisión visual/auditiva y prueba de hardware cuando aplique.
7. **Trazabilidad:** commit, archivos, CI y limitaciones conocidas.
8. **Aceptación:** no atribuir al PO revisión o aprobación que todavía no haya hecho.

Un recurso no está “incorporado” por estar versionado, por quitarle `.gdignore` o porque la importación pase. Está incorporado cuando tiene consumidor y uso comprobable.

## 9. Política temporal de cuarentena e importación

- Los `.gdignore` actuales pueden permanecer mientras se evalúa cada familia; todos los recursos continúan en Git y deben conservar sus créditos/UID/metadatos.
- Se revisará cada directorio y se dividirá cuando sea necesario: recursos listos y con licencia a una ruta activa; referencias, prototipos o material pendiente a una ruta separada y documentada.
- No quitar un `.gdignore` global si reactivaría demos, dependencias ajenas y decenas de miles de archivos que no pertenecen al runtime.
- Tampoco mantenerlo como excusa para dejar sin integrar recursos útiles: para cada familia se creará un destino activo, un portado original o una alternativa creada por Ecos.
- No comprimir texturas a ciegas: preservar normales, alpha, mapas ARM, color space y créditos; generar variantes y comparar calidad.
- No reducir RAM eliminando población o historia de entidades silenciosamente. Usar simulación por niveles/LOD, streaming y reglas ecológicas explícitas con persistencia y pruebas.

## 10. Primeras tareas concretas de continuación

1. Ampliar el inventario a todos los archivos de las familias gráficas/audio y sus referencias, sin confundir “no usado por escenas actuales” con “sin valor”.
2. Resolver procedencia de `textures/`, `images/`, `props/` y `sounds/` archivo por archivo; la documentación CC0/PD de `public/` es una excepción ya identificada.
3. Diseñar la biblioteca de materiales por familia planetaria/bioma y los perfiles de entorno HDRI; conectar solo a la fase de superficie adecuada.
4. Diseñar el contrato de Planeta/PlanetaProc para LOD, materiales y capas, preservando el generador procedural existente.
5. Revisar la evolución y autonomía de microbios/hijas; incorporar capacidades y necesidades, no solo la apariencia.
6. Portar los sistemas de supervivencia, registro, recolección y terreno cuando llegue su etapa, con estética no voxel.
7. Revisar y adaptar audio sin licencias dudosas, con escucha real.
8. Mantener matriz, Colmena, PR, CI y Trello sincronizados. No cerrar PR ni marcar 010A como aceptada.

---
## Referencia de verificación vigente

- `main` al inicio de este registro: `36aa5e45192f24526bc6e7274a8fd1cf609362e1`.
- Respaldo creado: `respaldo/main-antes-integracion-total-recursos-20261227`.
- Workflow actual verificado: [52188459937](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52188459937), success en SHA `2e50d151acc3e67e8356696ce3f21790be4b070a`; render de software Linux, no prueba física en PC/Radeon/Moto G54.


## 11. Primer portado real de recurso licenciado — Blue Marble NASA

El mapa terrestre fue reubicado desde `juego/public/space/earth.webp` a `juego/recursos_planetarios/blue_marble_nasa.webp`. Se conserva el mismo blob, atribución e historial Git de la ruta anterior; se elimina la segunda ruta física para evitar duplicación en el árbol de trabajo.

- Crédito y procedencia: NASA Visible Earth / NASA Earth Observatory, Blue Marble Next Generation (diciembre de 2004), con topografía y batimetría; crédito de fuente Reto Stöckli. La fuente del proyecto lo identifica como dominio público.
- `PlanetaProc` admite ahora el campo opcional `textura_superficie`. Si no se proporciona, el planeta conserva exactamente el material procedural por vértices. Si se proporciona y la textura existe, se crea una proyección equirectangular UV y se usa la textura solo para ese planeta.
- `PlanetaLab` incluye un preset de referencia Terra para observar la capacidad sin aplicar el mapa a los mundos aleatorios.
- `prueba_planeta.gd` valida disponibilidad del recurso, creación del material, cobertura UV y límites de coordenadas. La ejecución CI de este nuevo SHA todavía debe confirmar el resultado.

Esta es una primera integración real, no el cierre de la biblioteca visual. No se ha activado toda la carpeta `public/` ni se han importado las demos de terceros. Las HDRI y texturas PBR CC0 mantienen sus destinos de superficie/estructuras definidos arriba.


## 12. Integración de perfiles HDRI solares en superficie — 27-dic-2026

Los siete HDRI Qwantani, su `index.json` y sus créditos fueron reubicados desde `juego/public/hdri/` a `juego/recursos_planetarios/hdri/`. Se conserva exactamente cada blob e historial Git; se elimina la segunda ruta física, sin modificar panoramas ni metadatos.

- Nuevo `PerfilEntornoPlanetario.gd`: consume el catálogo a través de `Datos.catalogo("perfiles_hdri")`, elige mañana/mediodía/tarde/atardecer/noche a partir de la elevación local y de si el sol asciende o desciende; aplica el panorama, el color de luz y la irradiancia del perfil. Mantiene referenciado un único panorama activo por instancia y usa caché ignorada al cargarlo para no retener deliberadamente todos los horarios. El esquema HDRI queda validado por `Datos.validar_todo()`; se elimina el acceso a JSON desde el controlador ambiental.
- La radiancia se limita a 64 para equipos modestos y se procesa incrementalmente. El HDRI se carga bajo demanda, nunca desde el menú espacial ni para todos los planetas al iniciar.
- `mundo_jugable.gd` utiliza el sistema solo en mundos de atmósfera nitrógeno-oxígeno y temperatura entre 250 y 330 K. Otros planetas conservan el cielo procedural que ya existía. La dirección del sol y la rotación diaria siguen procediendo del modelo orbital del mundo; el catálogo aporta perfil de cielo, tono de luz e irradiancia.
- Nuevo test automatizado valida los siete ficheros/metadata, selección de fases y cambio real de panorama/iluminación.
- Estado de integración: conectado al prototipo 3D de superficie existente; el prototipo todavía no está conectado al flujo oficial de progresión de 010A. La primera CI detectó que el controlador leía el JSON fuera de `Datos`; se corrigió usando el catálogo central y su esquema. La nueva CI de este commit debe confirmar el arreglo. La función queda preservada y mejorada para la fase de superficie, sin alterar etapas anteriores.

La documentación de Godot 4.7 confirma que `PanoramaSkyMaterial` admite panoramas HDR Radiance; `Sky` permite limitar tamaño de radiancia y elegir procesado incremental; y el Environment de Godot 4.7 usa el Sky tanto para fondo como para la iluminación ambiental/reflejada. Verificaremos esta combinación en CI Compatibility y en hardware real antes de elevar su estado.


## 13. Mapa detallado de recuperación funcional GENESIS 023

El inventario de capacidades que debe portarse a la arquitectura actual está desglosado por fuente, métodos, datos, destino y pruebas en [MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md](MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md). No debe confundirse prototipo 2D/voxel antiguo con descarte de su función.


## Verificación de perfiles HDRI

CI 52192783604: success. La validación de arquitectura detectó y evitó lecturas JSON directas desde el controlador; el reintento tras centralizar el catálogo en Datos completó todos los pasos y la captura visual.

## Integración de cinco escenarios GENESIS — 28-dic-2026

Commit `16e8bebfd078e5da9523588951219b46fab18cac`:
- Catálogo `juego/datos/perfiles_planetarios_genesis.json` conserva los cinco registros y sus campos originales: semillas, gravedad histórica sin unidad declarada, humedad/temperatura normalizadas, océano/relieve de escala de prototipo, gases, cuatro recursos y abundancia elemental.
- `Datos` valida el esquema, semillas únicas, rangos normalizados, cuatro recursos, campos y abundancia, composición de gases (100 %) y abundancias elementales.
- `PerfilesPlanetariosGenesis` construye una copia de presentación; no altera ni convierte humedad a una medición física ni temperatura a Kelvin.
- `PlanetaProc` interpreta campos explícitos de visualización para humedad, temperatura relativa, relieve y agua; la malla sigue siendo procedural.
- `PlanetaLab` añade Oryos, Iriion, Velos, Zarion y Oryeth, conserva Terra y los planetas aleatorios, y enseña composición atmosférica, recursos y parámetros históricos. Las abundancias elementales se muestran en el tooltip.
- `Partida.nueva()` conserva el comportamiento de inicio aleatorio. Los escenarios son actualmente presets seleccionables del laboratorio, no una sustitución automática del universo ni del flujo de partida.
- CI `52193771075` terminó en success sobre este commit; importación, pruebas de lógica, arranque y captura de Compatibility. La captura automática de CI es de la apertura del juego; la revisión visual específica del PlanetLab sigue pendiente en PC y móvil.



## 14. Biblioteca PBR de arquitectura y consolidación de rutas — 28-dic-2026

Se integraron cinco conjuntos CC0 de Poly Haven (brick_wall_005, concrete_wall_008, plastered_wall_02, damaged_plaster y asphalt_03), cada uno con diffuse/albedo, normal OpenGL y ARM. Procedencia y autores: `juego/recursos_materiales/arquitectura/CREDITS.md`.

- `BibliotecaMaterialesArquitectura` crea materiales de calidad baja (albedo), media (albedo+normal) y alta (ORM con albedo, normal y ARM), bajo demanda.
- `laboratorio_materiales.tscn` permite inspeccionar una familia a la vez, cambiar calidad y regresar al PlanetLab. Aplica tinte cálido y normal atenuada sin modificar mapas fuente.
- Destino: arquitectura/refugios/caminos/ruinas, no recubrir todo el terreno ni los planetas aleatorios. La conexión a construcción/refugios depende del portado de esas mecánicas históricas.
- CI `52195496972` terminó en SUCCESS sobre SHA `b558ac74b618de89463299f56844a9f7408cacec`: importación, los tres niveles en los cinco conjuntos, instancia de escena, muestra/material, arranque y captura Compatibility. Artefacto `18009073834` (~2,9 MB). Revisión artística específica en PC/móvil pendiente.

### Consolidación física de recursos CC0/PD

Se reubicaron los siete HDRI, sus créditos/índice, los quince mapas PBR y sus créditos, y el mapa Blue Marble a sus rutas activas. Los 27 archivos de origen dejaron de tener una segunda copia bajo `juego/public/`; se conservaron contenidos, créditos y versiones anteriores en Git. Se evitan ~11,85 MiB de duplicación en el árbol de trabajo/paquetes y una segunda ruta de escaneo/importación. No se afirma que el almacén de objetos Git se reduzca en esa cantidad: Git ya reutilizaba blobs idénticos.
