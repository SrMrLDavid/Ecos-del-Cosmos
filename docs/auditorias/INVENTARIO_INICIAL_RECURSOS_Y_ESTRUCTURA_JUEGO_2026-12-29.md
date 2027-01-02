# Inventario inicial de recursos y estructura de juego — 2026-12-29

> Estado: inventario estructural inicial; no es una auditoría completa de contenido, licencia, integridad binaria ni funcionalidad.
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`
> Base examinada: `main` en `a09e6102446679c040c282407b2ab6171a47163c`.
> Alcance: árbol Git completo bajo `juego/`; se preservan los archivos originales y no se cambia runtime.

## 1. Objetivo

Establecer una línea base verificable para ordenar e integrar scripts, escenas, imágenes, modelos, texturas, audio, datos, prototipos y componentes externos. El inventario debe permitir relacionar cada recurso con su procedencia, licencia, dependencias, estado y posible uso en Ecos del Cosmos.

Este documento no autoriza eliminar, mover, sobrescribir ni incorporar recursos protegidos. Los elementos antiguos no se consideran inútiles por su antigüedad; primero se estudian.

## 2. Método y alcance

Se consultó el árbol recursivo completo de GitHub para el SHA indicado. El árbol devolvió 14.417 entradas en el repositorio, sin truncamiento; 14.204 entradas pertenecen a `juego/`. Los conteos de extensiones corresponden a blobs del árbol, no a recursos necesariamente utilizables en runtime.

No se ha descargado ni abierto cada archivo. Por ello, los conteos siguientes son inventario de rutas/extensiones y no certifican que un archivo binario sea válido, completo, no duplicado o legalmente redistribuible.

## 3. Línea base de scripts y escenas

| Grupo | Cantidad | Interpretación inicial |
|---|---:|---|
| GDScript bajo `juego/` | 596 | Total de scripts detectados por extensión. |
| Bajo directorios con `.gdignore` | 403 | Excluidos de importación normal de Godot; no son basura ni deben borrarse. |
| `juego/scripts/` | 56 | Núcleo canónico candidato a revisión funcional. |
| `juego/pruebas/` | 44 | Scripts de pruebas; separar de runtime. |
| Fuera de los tres grupos anteriores | 93 | Requieren clasificación individual de procedencia, consumidor y función. |
| Escenas `.tscn` | 592 | Conteo de blobs; falta identificar escenas activas, prototipos, demos y addons. |

Los 93 scripts no se deben etiquetar en bloque como código propio ni como código externo. El inventario anterior detectó familias que requieren investigación separada:

- `tree/`, `tree_components/`, `ui/`, `ui_components/`, `ui_widgets/`, `static_utils/`, `singletons/`, `program_components/`, `init/`: familias amplias de arquitectura, visualización, UI, utilidades e inicialización; hay indicios de procedencia I Voyager en parte de ellas, pero no se ha demostrado para cada archivo.
- `Nodes/`, `Utilities/`, `voxel_*.gd`, `vox_importer.gd`: familia relacionada con Voxel Destruction; requiere comprobar licencia, dependencias y uso real.
- `character/`, `waypoints/`, `double_clip/`, `binding.gd`, `settings.gd`, `collision_layers.gd`, `editor_settings_description.gd`, `Main.gd`, `Quadrant.gd`, `ColPol.gd`: procedencia y consumidores pendientes de verificar.

La clasificación de estos grupos es una hipótesis de trabajo, no una atribución definitiva.

## 4. Inventario por extensión

Conteos de blobs bajo `juego/` obtenidos del árbol Git:

| Extensión | Cantidad | Extensión | Cantidad |
|---|---:|---|---:|
| `.uid` | 2.033 | `.cs` | 1.709 |
| `.hpp` | 1.657 | `.import` | 1.376 |
| `.png` | 945 | `.h` | 916 |
| `.gd` | 596 | `.tscn` | 592 |
| `.cpp` | 425 | `.rs` | 395 |
| `.svg` | 221 | `.tres` | 159 |
| `.webp` | 132 | `.c` | 113 |
| `.gdshader` | 94 | `.ogg` | 75 |
| `.jpg` | 69 | `.json` | 66 |
| `.mesh` | 64 | `.ttf` | 52 |
| `.po` | 52 | `.gdshaderinc` | 46 |
| `.glb` | 39 | `.wav` | 35 |
| `.py` | 34 | `.mat` | 34 |
| `.obj` | 26 | `.csv` | 19 |
| `.gif` | 11 | `.mp3` | 5 |
| `.jpeg` | 3 | `.fbx` | 1 |
| `.gltf` | 1 | otras extensiones | restantes |

El árbol contiene 1.552 rutas con extensiones de imagen, modelo o audio dentro de la selección inicial (PNG/JPG/JPEG/WEBP/SVG/GLB/GLTF/OBJ/FBX/BLEND/WAV/OGG/MP3/FLAC). Esta cifra incluye iconos, documentación, recursos de addons, ejemplos y posibles punteros LFS; no equivale a 1.552 recursos artísticos propios listos para el juego.

## 5. Riesgo importante: punteros Git LFS

En el inventario aparecen archivos con tamaños de blob cercanos a 130 bytes, especialmente bajo `assets/concept_art/` y `assets/models/`. Esos tamaños son compatibles con punteros Git LFS, no con el tamaño del recurso binario final. Por tanto:

- No evaluar resolución, calidad, geometría, duración o integridad usando el tamaño del puntero.
- Confirmar `.gitattributes`, OID y tamaño declarado de cada objeto LFS.
- Verificar disponibilidad del objeto antes de afirmar que un recurso puede abrirse o integrarse.
- No modificar ni migrar LFS durante esta fase de inventario.

La presencia de punteros es una señal para una auditoría específica, no prueba por sí sola de que los objetos estén ausentes.

## 6. Familias de contenido que requieren inventario propio

1. **Arte y referencias:** `assets/concept_art/`, `images/`, `readmeImages/`, `_media/` y demás imágenes. Separar arte de concepto, capturas de documentación, iconos de addons, texturas y referencias externas.
2. **Modelos y geometría:** `assets/models/`, `meshers/`, `terrain/`, `resources/`, formatos GLB/GLTF/OBJ/FBX/MESH/VOX y sus materiales. Registrar si son modelos propios, demos, pruebas o terceros.
3. **Materiales y shaders:** `materials/`, `recursos_materiales/`, `shaders/`, archivos TRES/MAT/GDSHADER/GLSL/WESL. Revisar compatibilidad con Godot 4.7.2 y renderer Compatibility antes de adoptar.
4. **Audio:** `audio/`, `sounds/` y blobs OGG/WAV/MP3. Distinguir audio de juego, demos, addons, material de referencia y recursos sin licencia confirmada.
5. **Escenas y prototipos:** `escenas/`, `Scenes/`, `demo/`, `samples/`, `test/`, `tests/`, `pruebas/`. Identificar escenas alcanzables desde el flujo inicial y escenas aisladas.
6. **Código multitecnología:** GDScript, C#, C/C++, Rust, Python, JS/TS, CMake/SCons y proyectos auxiliares. No asumir que todos pertenecen al runtime Godot.
7. **Datos y localización:** JSON/CSV/TSV/PO y tablas. Vincular cada conjunto de datos con su consumidor y validador.

## 7. Clasificación que se aplicará a cada recurso

Cada entrada del inventario detallado tendrá, cuando se pueda demostrar:

- Ruta y SHA del blob en el commit de referencia.
- Tipo y formato real.
- Familia y propósito.
- Procedencia: propio, tercero identificado, derivado, desconocido.
- Licencia/permiso y restricciones de redistribución.
- Dependencias, referencias y consumidor(es).
- Estado: activo, prototipo, demo, test, documentación, referencia, duplicado probable, obsoleto o sin clasificar.
- Compatibilidad técnica y limitaciones de rendimiento.
- Decisión: integrar, adaptar, reescribir, conservar como referencia, aislar o retirar tras aprobación.
- Prueba y evidencia de validación.

No se marcará un elemento como duplicado, obsoleto, inutilizable o seguro para redistribución sin evidencia suficiente.

## 8. Siguientes lotes de trabajo

| Lote | Alcance | Criterio de cierre |
|---|---|---|
| INV-01 | Los 93 GDScript fuera de scripts/pruebas/`.gdignore` | Cabecera, clase, dependencias, licencia/procedencia y consumidor revisados por archivo o incertidumbre explícita. |
| INV-02 | 56 scripts canónicos y escenas conectadas | Mapa de llamadas, escenas consumidoras, autoloads, estado de integración y riesgos. |
| INV-03 | Imágenes y concept art | Identidad del recurso, dimensiones reales cuando el binario esté disponible, duplicados, procedencia y destino. |
| INV-04 | Modelos, mallas y materiales | Formato, importación, dependencias, licencia y compatibilidad. |
| INV-05 | Audio y fuentes | Formato, duración, uso, derechos y compatibilidad. |
| INV-06 | Demos, addons y proyectos externos | Procedencia, licencia, aislamiento, dependencias y decisión de conservación. |
| INV-07 | Cruce con bitácora y Spore | Relación fuente → investigación → decisión → implementación original → prueba. |

## 9. Salvaguardas

- No se movieron, borraron ni modificaron recursos de `main/juego`.
- No se modificó el repositorio privado de Spore ni su submódulo.
- No se modificó C.I.S.P.P.H.
- No se modificó el runtime ni los guardados.
- La PR documental #69 permanece independiente y sin fusionar.
- Este inventario no autoriza integrar contenido de Spore protegido ni distribuirlo.
- Las integraciones futuras se harán en ramas aisladas, con pruebas y revisión antes de cualquier merge.

## 10. Estado

Este primer corte confirma que el repositorio contiene varias familias tecnológicas y de contenido coexistiendo bajo `juego/`. La tarea siguiente no es mover carpetas masivamente: es completar la procedencia y el mapa funcional por lotes, empezando por los 93 scripts no ubicados en los directorios canónicos de scripts/pruebas ni dentro de directorios ignorados por Godot.


## Ampliación de INV-01

La primera lectura de 16 scripts fuera de las rutas canónicas está documentada en [INV-01 — primera lectura de scripts](INV-01_PRIMERA_LECTURA_16_SCRIPTS_FUERA_RUTAS_CANONICAS_2026-12-29.md). Es una muestra inicial, no el cierre de la clasificación de los 93 archivos.


## Segunda ampliación de INV-01

Se documentó una segunda muestra de 25 scripts con cabecera explícita de I, Voyager, atribución a Charlie Whitfield y licencia Apache-2.0: [INV-01 — segunda lectura de familias I, Voyager](INV-01_SEGUNDA_LECTURA_FAMILIAS_I_VOYAGER_2026-12-29.md). La atribución se limita a los archivos examinados; no se generaliza a carpetas completas.


## Tercera ampliación de INV-01

Se revisaron 31 archivos de las familias `tree/`, `tree_components/`, `ui/` y `ui_components/`, documentando sus clases, responsabilidades, dependencias y límites de reutilización. Los 31 archivos examinados muestran cabecera de I, Voyager y Apache-2.0; la atribución queda limitada a los archivos enumerados. Véase [INV-01 — tercera lectura: árbol, órbitas y UI](INV-01_TERCERA_LECTURA_ARBOL_ORBITAS_UI_IVoyager_2026-12-30.md). La revisión es estática: no certifica compatibilidad ni rendimiento.


## Primeras lecturas de recursos (INV-03/04/05)

Se incorporó un primer inventario de arte, modelos, materiales y audio: [INV-03/04/05 — primer inventario](INV-03_04_05_PRIMER_INVENTARIO_ARTE_MODELOS_MATERIALES_AUDIO_2026-12-30.md). Hallazgos principales: `assets/` y varias bibliotecas están aisladas por `.gdignore`; los modelos/concept art examinados son punteros LFS y falta verificar disponibilidad binaria; cinco conjuntos PBR de arquitectura tienen créditos CC0 documentados; parte del audio MP3 requiere revisión de derechos. No se importó ni alteró ningún recurso.


## Cuarta ampliación de INV-01

Se revisaron 10 scripts raíz/personaje/utilidades y se documentaron sus responsabilidades, dependencias y procedencia aún incierta: [INV-01 — cuarta lectura: scripts raíz, personaje y utilidades](INV-01_CUARTA_LECTURA_SCRIPTS_RAIZ_PERSONAJE_UTILIDADES_2026-12-30.md). Entre los hallazgos están un prototipo 2D de cuadrantes con sintaxis anterior a Godot 4, un controlador de personaje acoplado a varios módulos/addons y una herramienta de editor atribuida a PiCode. No se modificó ninguno de esos scripts.


## Reconciliación con upstream I, Voyager

A partir del enlace oficial facilitado por el usuario se comparó el árbol de Ecos con los repositorios públicos de la organización `ivoyager`. Resultado principal: 585/588 rutas de `ivoyager_core` ya están presentes bajo `juego/`; los tres faltantes son plantillas de incidencias de GitHub, no runtime. Se identificaron complementos no presentes en sus rutas originales (Tables, Units, Save, Table Importer, Assistant), además de escenas y UI de Planetarium/Project Template y paquetes de assets distribuidos por separado. Véase [INV-IVY-01 — reconciliación con la organización original](INV-IVY-01_RECONCILIACION_ORGANIZACION_ORIGINAL_Y_COMPLEMENTOS_2026-12-30.md). La decisión es completar por capas, comparando con sistemas propios, no importar el conjunto entero.


## Identificación del addon Voxel Destruction (INV-VD-01)

Se encontró el repositorio upstream exacto `Terabase-Studios/Godot-Voxel-Destruction` y se comparó su árbol: 133/133 archivos tienen correspondencia dentro de `juego/` ignorando mayúsculas/minúsculas; 131 tienen SHA idéntico. El problema no es que falte el contenido, sino que la estructura de addon está dispersa, recursos aislados por `.gdignore` y el plugin no aparece habilitado en `project.godot`. Véase [INV-VD-01 — reconstrucción de procedencia y estado](INV-VD-01_RECONSTRUCCION_PROCEDENCIA_Y_ESTADO_VOXEL_DESTRUCTION_2026-12-30.md). Fuente bajo MIT; la integración propuesta requiere laboratorio separado, restaurar rutas, pruebas Godot y perfilado antes de activar.


## Cierre de lectura estática INV-01 (93 scripts)

Se completó la lectura de los tres scripts restantes de visualización astronómica: `IVBodyPSF`, `IVBodyVisual` y `IVSBGPositionsVisual`. Con ello quedan clasificados 93/93 scripts fuera de `.gdignore`, fuera de `juego/scripts/` y fuera de `juego/pruebas/`; no implica que estén activos ni que los 403 scripts aislados se hayan auditado. Véase [INV-01 — quinta lectura: visuales de cuerpos y grupos pequeños](INV-01_QUINTA_LECTURA_VISUALES_CUERPOS_Y_GRUPOS_PEQUENOS_2026-12-30.md). Hallazgo central: I, Voyager separa render de colisiones; su Core no implementa colisión de cuerpos. Los puntos de grandes grupos pueden ayudar con cinturones de asteroides, pero su picking depende de FragmentIdentifier, no disponible en Compatibility.


## Estado de instalación del Core I, Voyager (INV-IVY-02)

La comparación SHA precisa que 579/588 blobs del Core son idénticos; seis rutas de raíz difieren, incluida `plugin.cfg`, que en Ecos corresponde a Voxel Destruction. Aunque los fuentes estén presentes, no existe `addons/ivoyager_core/`, `addons/` está aislado por `.gdignore` y `project.godot` no habilita el plugin. El Core no está funcionalmente instalado. Véase [INV-IVY-02 — estado real de instalación](INV-IVY-02_ESTADO_REAL_INSTALACION_NUCLEO_IVOYAGER_2026-12-30.md).


## Límites de física y rendimiento de I, Voyager (INV-IVY-03)

Se revisaron los documentos oficiales de modelo físico, visual, fotométrico y perfilado gráfico. Conclusión: el Core no implementa colisiones astronómicas; separa estado orbital de representación visual y deja al proyecto construir su propio modelo de colisión. El perfilado upstream advierte costes fuertes de atmósferas y compilación síncrona de shaders en Compatibility. Véase [INV-IVY-03 — límites físicos, renderer y rendimiento](INV-IVY-03_LIMITES_FISICOS_RENDERER_Y_RENDIMIENTO_2026-12-30.md). Para Ecos, no usar el planetario completo como base visual; priorizar prototipos ligeros y un subsistema propio para impactos.


## Complementos Tables, Units y Save (INV-IVY-04)

Se compararon sus APIs principales con `Datos`, `Escala`, `Partida` y `Partidas` de Ecos. Resultado: Units puede aportar parser de unidades compuestas y formato científico; Tables podría servir para catálogos astronómicos TSV grandes, pero no sustituye los JSON actuales; Save puede persistir árboles procedurales, pero no debe reemplazar las ranuras JSON verificadas de partida. Véase [INV-IVY-04 — complementos frente a sistemas de Ecos](INV-IVY-04_COMPLEMENTOS_TABLES_UNITS_SAVE_VS_ECOS_2026-12-30.md). No se instaló ni activó ningún plugin.


## Planetarium y Project Template: patrones de UI/navegación (INV-IVY-05)

Se revisaron escenas y scripts de Planetarium/Project Template: paneles de control/navegación/selección, presets de vistas, ViewCacher, BootScreen, PopupGroup y preinitializer. Son referencias útiles para organizar navegación por escalas y mostrar progreso, pero sus escenas dependen de widgets y autoloads del Core que no están instalados en Ecos. Véase [INV-IVY-05 — patrones de UI y navegación](INV-IVY-05_PLANETARIUM_Y_TEMPLATE_PATRONES_UI_NAVEGACION_2026-12-30.md). Decisión: adaptar patrones, no copiar escenas ni sustituir el flujo actual de Ecos.


## Sexta ampliación INV-IVY: manifiestos y disponibilidad de activos

Se leyeron completos los manifiestos de I, Voyager y se comprobó que describen dos distribuciones distintas; su presencia en el repositorio no acredita que `ivoyager_assets` esté instalado. Se verificaron punteros LFS reales en concept art, modelos y fuentes, pero no se presume que todos los blobs pequeños sean punteros ni que todos los objetos estén disponibles. Véase [INV-IVY-06 — manifiestos, licencias y disponibilidad LFS](INV-IVY-06_MANIFIESTOS_LICENCIAS_Y_DISPONIBILIDAD_LFS_2026-12-30.md). La siguiente prioridad pasa al inventario propio de Ecos: concept art, modelos, audio, materiales y shaders.


## INV-03A — segunda pasada de audio y recursos aislados

Se contrastó el subsistema de audio activo con su catálogo JSON y las pruebas: hay 11 efectos (10 sintetizados, 1 archivo), 6 ambientes procedurales y 2 pistas musicales; el test automatizado usa audio Dummy y no certifica escucha humana. Se corrigió la interpretación del `.gdignore` de `sounds/`: sí hay referencias desde demos/prototipos de personaje y nave, pero no se ha demostrado que integren el flujo jugable principal. `Bach.mp3` y `sound.mp3` son duplicados exactos por SHA; los cinco MP3 permanecen sin autorización de distribución acreditada. Se verificaron además punteros LFS en el conjunto de sonidos externos de Thrive, concept art y modelos. Véase [INV-03A — segunda pasada: rutas reales de audio, aislamiento de demos y recursos LFS](INV-03A_SEGUNDA_PASADA_AUDIO_RUTAS_DEMO_Y_LFS_2026-12-30.md).


## INV-03B — biblioteca PBR y dependencias heredadas

Se identificó una biblioteca PBR de arquitectura realmente conectada al código de Ecos: cinco familias Poly Haven CC0, 15 mapas WebP 1K y tres niveles de calidad cargados bajo demanda, con laboratorio y prueba automatizada definidos. Se distinguió de los materiales del prototipo planetario, cuyas texturas y addons están aislados por `.gdignore` y no deben activarse sin reconstruir dependencias. Véase [INV-03B — biblioteca PBR activa y dependencias de materiales heredados](INV-03B_BIBLIOTECA_PBR_Y_DEPENDENCIAS_MATERIALES_HEREDADOS_2026-12-30.md).


## INV-02A — Grafo del arranque y dependencias visuales (30-dic-2026)

Se siguió estáticamente la ruta declarada por `juego/project.godot`: aviso → carga → menú → nueva partida → cinemática → Protocélula. El registro `Etapas` mantiene seis etapas declaradas, pero solo `protocelula` tiene estado jugable y apunta a `res://escenas/origen.tscn`. La escena `juego.tscn`/superficie está presente, pero no forma parte de esa tabla ni de la ruta inicial; queda pendiente de reconciliación, no se marca como huérfana.

Hallazgo visual principal: las pantallas activas y la primera etapa crean por código gran parte de sus formas, materiales y texturas. `TemaArtesanal` genera y cachea papel, papel claro, cartón y madera en texturas RGBA8 96×96; `TemaHud` genera gráficos pequeños y carga la fuente DejaVu Sans Bold. La cinemática y Protocélula generan mallas/materiales y shaders desde GDScript, sin depender de la biblioteca PBR para su ruta examinada.

La biblioteca de cinco familias PBR (15 mapas WebP 1K de Poly Haven CC0) se accede desde el laboratorio de materiales en la ruta de depuración; se conserva para construcción y pruebas, no como textura universal del terreno. Blue Marble NASA está conectada a la referencia terrestre del laboratorio planetario y el generador la carga solo cuando recibe el campo `textura_superficie`.

El catálogo de sonido mantiene pendiente la aprobación por oído humano. No se ejecutó Godot ni se certificó compatibilidad/rendimiento. El informe completo, con tabla de hashes, rutas y límites de evidencia, está en [INV-02A — grafo de dependencias de escenas, flujo jugable y recursos visuales](INV-02A_GRAFO_DEPENDENCIAS_ESCENAS_FLUJO_JUGABLE_Y_RECURSOS_VISUALES_2026-12-30.md).


## INV-03C — Muestreo de concept art, modelos y procedencia LFS/Thrive (30-dic-2026)

`juego/assets/` conserva una biblioteca externa/experimental y está expresamente excluida del importador por `.gdignore`. Se inventariaron 33 piezas de concept art, grupos de terreno microscópico, orgánulos, fondos de menú, espacio, estructuras, 74 imágenes de texturas, fuentes y vídeos. Las escenas inspeccionadas confirman dependencias en cascada entre GLB/mesh, texturas, shaders y scripts de Thrive; no son piezas independientes listas para mover al juego.

Procedencia/licencia: `assets/README.txt` señala CC BY-SA 3.0 como licencia general con excepciones individualizadas. El `.lfsconfig` de `juego/` coincide exactamente con el de `Revolutionary-Games/Thrive`. Se encontró una discrepancia importante: el `.gitattributes` de Ecos no contiene los filtros LFS que sí aparecen en el archivo oficial de Thrive. No se modificó la configuración. Algunos binarios están confirmados como punteros LFS, pero no se descargaron ni visualizaron en esta sesión; la lectura remota LFS se documenta como pública, aunque la verificación de OIDs sigue pendiente.

Informe completo: [INV-03C — muestreo de concept art, modelos, LFS y procedencia Thrive](INV-03C_MUESTREO_CONCEPT_ART_MODELOS_LFS_Y_PROCEDENCIA_THRIVE_2026-12-30.md).


## INV-03D — Shaders activos, Compatibility, MultiMesh y coste CPU (30-dic-2026)

Se localizaron tres shaders inline en el flujo activo: uno `canvas_item` en el logotipo del menú y dos `spatial` para ondas en cinemática y Protocélula. No se encontraron dependencias de shaders externos para esos efectos.

La etapa celular crea 210 moléculas en tres MultiMesh de 70 instancias y 3–8 microbios en un cuarto MultiMesh; actualiza sus transformaciones/colores por fotograma. Se detectó una discrepancia interna: el menú evita MultiMesh por una preocupación de compatibilidad móvil, pero Protocélula sí lo usa. No se considera fallo demostrado: Godot 4.7 documenta MultiMesh como instanciación GPU y describe su precisión de color en Compatibility, pero el controlador móvil/antiguo real debe probarse.

Los perfiles Baja/Media/Alta reducen el factor de partículas a 0,35/0,70/1,00 y la deformación de la malla de criatura a 30/60/60 Hz. Los emisores activos emplean `CPUParticles3D`, cuya simulación ocurre en CPU. Después de la primera división hay hasta tres instancias de criatura con deformación de malla por código. La calidad automática apunta a 30 FPS, con ventanas de 3 s e histéresis; se apoya en nombre de GPU, condición móvil y número de núcleos, no en memoria RAM/VRAM.

El informe completo incluye tablas de cantidades, cálculos por perfil, hashes y pruebas recomendadas. No se ejecutó Godot ni se midió rendimiento: [INV-03D — shaders, Compatibility y coste CPU](INV-03D_SHADERS_COMPATIBILITY_COSTE_CPU_Y_PERFILES_CALIDAD_2026-12-30.md).


## INV-03E — Módulos heredados y dependencias de shaders/materiales aislados (30-dic-2026)

Se comprobó que `gui/`, `solar_system/`, `props/`, `shaders/`, `textures/`, `addons/`, `sounds/` y `camera/` están bajo `.gdignore`. No son piezas sueltas: `solar_system.gd` y `solar_system_setup.gd` conectan HUD, cámara, props, texturas, sonidos, materiales, Voxel Generator Graph y complementos Zylann de atmósfera/voxel. La escena `test_planet_shading.tscn` reúne esa dependencia y permanece fuera del flujo activo.

El shader `planet_ground.gdshader` incluye fragmentos de Zylann para Transvoxel, LOD fade y virtual texturing; los materiales rocoso/vegetal requieren mapas de textura que también están aislados. `props/` conserva mallas OBJ de roca, piedra y césped, y tiene su escena demostrativa. `gui/background_blur.gdshader` usa lectura de textura de pantalla, pero el HUD actual no depende de él.

Conclusión: preservar el módulo como experimento recuperable; no reactivar carpetas enteras ni copiar shaders/materiales como si fueran autónomos. El informe describe rutas, SHA y un plan de recuperación selectiva: [INV-03E — módulos heredados y dependencias aisladas](INV-03E_MODULOS_HEREDADOS_SHADERS_MATERIALES_Y_DEPENDENCIAS_AISLADAS_2026-12-30.md).


## INV-03F — Archivos de audio sin consumidor confirmado (30-dic-2026)

Se rastrearon `juego/audio/burbuja.ogg` y `pulso_eco.ogg`: ambos existen como blobs Git normales con sidecars Ogg Vorbis, pero no están en `datos/sonidos.json` ni se localizaron como cargas explícitas en la puerta activa, cinemática, Protocélula, módulo de superficie ni herramientas de audio revisadas. El antiguo módulo GENESIS 023 genera notas mediante `AudioStreamGenerator` y JSON; tampoco explica estos archivos.

Sus nombres son candidatos semánticos para los ambientes de burbujas y el pulso del Eco, pero no hay relación confirmada. Se conservan sin mover ni borrar. Queda pendiente decodificar metadatos, escuchar comparativamente con las recetas actuales, verificar procedencia/licencia y buscar la historia de incorporación.

Informe completo: [INV-03F — archivos sin consumidor confirmado: burbuja y pulso del Eco](INV-03F_AUDIO_ARCHIVOS_SIN_CONSUMIDOR_CONFIRMADO_BURBUJA_PULSO_ECO_2026-12-30.md).


## INV-04A — Verificación estática de rutas del flujo inicial (30-dic-2026)

Se inspeccionaron 30 archivos clave (configuración, escenas, autoloads, scripts del arranque, HUD, Protocélula y laboratorio) y se contrastaron las referencias literales `res://` con el árbol Git de la rama. No se detectó una referencia literal a un archivo fuente ausente. Los tres `.translation` de Español, English y Chino simplificado son salidas generadas por el importador CSV, con fuente presente `localizacion/ecos_del_cosmos.csv` y encabezado `keys,es,en,zh_CN`; no son archivos perdidos. La carpeta `res://datos/` se resuelve dinámicamente y contiene los diez JSON del catálogo.

Esto no sustituye una importación limpia, el análisis de UID, la ejecución ni una exportación en Godot 4.7.2. Informe: [INV-04A — verificación estática de rutas de recursos del flujo inicial](INV-04A_VERIFICACION_ESTATICA_RUTAS_RECURSOS_FLUJO_INICIAL_2026-12-30.md).


## INV-04B — Mapa de procedencia, licencias y subproyectos mezclados (30-dic-2026)

Se demostró mediante hashes exactos que varios componentes dentro de `juego/` vienen de distintos proyectos: OpenSpore (Rust/Bevy, GPL-3.0-or-later), Thrive (C#/Godot, GPL-3.0-or-later con excepción especial), I, Voyager (Core Apache 2.0 y activos con licencias individuales), RevolutionaryGamesCommon (MIT), matterda (MIT) y Terabase Voxel Destruction (MIT). La raíz también contiene avisos locales separados, incluidos assets CC BY-SA 3.0 y licencias propias de complementos/terceros.

La evidencia importante es que `juego/src/` contiene archivos exactos de OpenSpore y Thrive en distintos lenguajes; no es una sola biblioteca. `ECOS.csproj` coincide exactamente con `Thrive.csproj` original y conserva referencias a `RevolutionaryGamesCommon/`, pero la carpeta local se llama `EquipoSinNombre/`. Sus rutas no coinciden. Además, el proyecto C# apunta a Godot.NET 4.8.0/.NET 11, mientras el juego activo usa Godot 4.7.2 GDScript. No se intentó compilar.

Se detectó una brecha documental: `juego/gpl.txt` contiene el texto genérico GPLv3 de Thrive, pero el aviso de proyecto `Thrive/LICENSE.txt` con titular, GPL-3.0-or-later y excepción no está presente bajo ese nombre; el `juego/LICENSE.txt` local es Apache 2.0 de I, Voyager, no una licencia global. No se hicieron cambios de licencias ni se trasladó código.

Informe completo: [INV-04B — mapa de procedencia, licencias y subproyectos mezclados](INV-04B_MAPA_PROCEDENCIA_LICENCIAS_Y_SUBPROYECTOS_MEZCLADOS_2026-12-30.md).


## INV-04C — Referencias C# heredadas y submódulos ausentes (30-dic-2026)

La lectura de `ECOS.csproj` y `ThriveScriptsShared.csproj` confirma rutas heredadas sin destino literal: piden `RevolutionaryGamesCommon/` aunque la copia local se llama `EquipoSinNombre/`, y referencias a `third_party/Arch`, `Arch.Extended` y `GodotPckTool` que no aparecen en el listado de `juego/third_party/`. El `.gitmodules` local declara únicamente `godot-cpp`, mientras Thrive upstream declara más submódulos.

Esto no afecta el flujo GDScript activo, pero significa que `ECOS.csproj` no debe tratarse como proyecto C# listo para compilar. No se descargaron dependencias ni se cambió ninguna ruta. Informe: [INV-04C — referencias C# heredadas y submódulos ausentes](INV-04C_REFERENCIAS_DE_PROYECTO_CSHARP_Y_SUBMODULOS_FALTANTES_2026-12-30.md).


## INV-04D — Esquemas de los catálogos de microbios y sonido (30-dic-2026)

`Datos.ESQUEMAS` define validación genérica para ocho de los diez catálogos; `microbios.json` y `sonidos.json` no tienen esquemas dedicados. El análisis estático confirma que los valores actuales pasan comprobaciones básicas: los 13 campos microbianos existen y son números finitos con rangos ordenados; las 19 entradas de sonido (11 efectos, 6 ambientes, 2 pistas) usan tipos de capa reconocidos y parámetros numéricos coherentes.

Las pruebas existentes cubren comportamiento del autómata microbiano y propiedades numéricas de audio, pero no validan el contrato del JSON antes de que lo consuman. `Datos.validar_todo()` recorre solo los ocho esquemas; no se encontró una llamada automática confirmada en los puntos de entrada/pruebas revisados. El tipo `v3` comprueba longitud tres, no que sus elementos sean numéricos.

Recomendación documentada, no implementada: añadir validadores específicos para microbios/sonido, fortalecer `v3`, probar rutas y enums, crear prueba de datos y lanzarla desde CI. No se tocaron los JSON ni el runtime.

Informe: [INV-04D — validación de esquemas para microbios y sonido](INV-04D_VALIDACION_ESQUEMAS_CATALOGOS_MICROBIOS_Y_SONIDOS_2026-12-30.md).


## INV-04E — HDRI Qwantani y gestor de entorno del módulo de superficie (30-dic-2026)

Se confirmó que los siete panoramas Qwantani 1K Radiance HDR existen completos como blobs Git normales (8,026,962 bytes en total), con crédito CC0 a Poly Haven. `PerfilEntornoPlanetario` carga el catálogo `perfiles_hdri`, mantiene un único panorama activo con `CACHE_MODE_IGNORE`, usa radiancia 64 e incremental y ofrece fallback procedural. `mundo_jugable.gd` instancia el gestor y selecciona perfil según altura y dirección del Sol cuando la atmósfera es nitrógeno/oxígeno y el planeta está entre 250–330 K.

La clase y su prueba dedicada existen; la prueba comprueba las siete rutas, metadatos, selección por ciclo solar y aplicación del cielo, pero no se ejecutó en esta sesión. El módulo de superficie sigue fuera del registro actual de etapas jugables, por lo que el HDRI es capacidad implementada del módulo, no una dependencia del arranque a Protocélula.

Se encontró duplicación: `datos/perfiles_hdri.json` y `recursos_planetarios/hdri/index.json` contienen las mismas siete entradas. El generador `scripts/hdri-sun.ts` conserva destino histórico `public/hdri/index.json`; se debe definir cuál fuente es canónica antes de regenerar. Los siete HDRI y Blue Marble no tienen sidecars `.import` versionados; falta comprobar importación limpia en Godot.

Informe: [INV-04E — HDRI Qwantani, carga bajo demanda y módulo de superficie](INV-04E_HDRI_QWANTANI_CARGA_BAJO_DEMANDA_Y_ESTADO_DEL_MODULO_SUPERFICIE_2026-12-30.md).


## INV-04F — Cobertura efectiva del workflow Godot 4.7.2 (30-dic-2026)

El workflow `.github/workflows/ecos-godot-validation.yml` se activa para PR/push con cambios en `juego/**`, `docs/**`, README o workflow. Importa el proyecto, ejecuta 32 scripts de prueba raíz (28 directos y 4 mediante adaptador de nodos), hace smoke test, captura pantallas con Compatibility/software GL y construye e importa de nuevo un ZIP de proyecto fuente para pruebas seleccionadas.

Esto incluye `prueba_perfil_entorno_planetario.gd`, `prueba_microbios.gd` y `prueba_biblioteca_materiales_arquitectura.gd`; `prueba_audio.gd` se ejecuta por adaptador con Audio Dummy. El hueco de INV-04D sigue siendo real: no existe una prueba dedicada de esquema JSON ni un validador de los diez catálogos.

Para el SHA `fde6bbc77cf5a0c4630e0c2e47d8f5f78846a48e`, el Run `52790320156` completó con éxito importación, pruebas, smoke test y capturas; al momento de la consulta, la verificación del paquete fuente seguía en progreso. Por eso no se declara aprobado el run completo hasta que termine.

Informe: [INV-04F — cobertura real de CI, pruebas, importación y paquete fuente](INV-04F_COBERTURA_REAL_CI_PRUEBAS_IMPORTACION_Y_PAQUETE_FUENTE_2026-12-30.md).



## INV-02B — Reconciliación del módulo de superficie y progresión (31-dic-2026)

Se revisó `juego/escenas/juego.tscn` y su controlador `mundo_jugable.gd`. El módulo contiene exploración sobre planeta esférico, relieve procedural, gravedad radial, salto, ciclo día/noche, lunas y tres balizas de Eco con señal acústica espacial. Reutiliza sistemas propios como `Partida`, `Universo`, `Entrada` y `PerfilEntornoPlanetario`, además de clases locales `Terreno` y `Jugador`.

No está conectado a `Etapas.LISTA`, al menú de inicio ni a la ruta de nueva partida. El mensaje final anuncia «Entrada 004», pero el controlador examinado no ejecuta una transición ni registra el cierre de etapa. El módulo se conserva como prototipo implementado recuperable, sin declararlo huérfano definitivo ni integrarlo todavía. Se recomienda definir su lugar narrativo y de progresión, persistencia de balizas/posición y contrato con `Partida` antes de conectarlo.

Informe: [INV-02B — reconciliación del módulo de superficie y progresión](INV-02B_RECONCILIACION_MODULO_SUPERFICIE_Y_PROGRESION_2026-12-31.md).


## INV-03E — Inventario selectivo de concept art, modelos y dependencias LFS (01-ene-2027)

El árbol contiene 66 entradas en `juego/assets/concept_art/` (33 fuentes de imagen y 33 metadatos `.import`) y 377 entradas en `juego/assets/models/`. Los modelos mezclan 39 GLB, 64 mallas `.mesh`, 124 escenas `.tscn`, 86 formas `.shape`, 14 materiales y otros formatos. Se verificaron cinco punteros LFS de concept art y se inspeccionaron escenas representativas de hielo, árbol y fosfato. Varias escenas dependen de shaders/texturas y scripts C# de otras partes del árbol; no son activos autosuficientes. No se ha demostrado que estas familias estén conectadas a las escenas jugables actuales y la procedencia/licencia por archivo sigue sin verificar.

Informe: [INV-03E — inventario selectivo de concept art, modelos y dependencias LFS](INV-03E_INVENTARIO_SELECTIVO_CONCEPT_ART_MODELOS_Y_DEPENDENCIAS_LFS_2027-01-01.md).


## INV-04B — Contraste de apertura con el misterio de la manzana (01-ene-2027)

La cinemática actual sigue siendo una apertura cósmica genérica de 40,5 s y seis fases (expansión, galaxia, sistema joven, evento, mundo y origen celular). El propio script declara que historia, diálogos y motivo narrativo siguen abiertos. No implementa la manzana en recipiente cerrado, la formación del universo mientras permanece oculta ni la revelación posterior de la manzana restaurada. El flujo de salida sí está confirmado: terminar o saltar conduce a la primera etapa jugable, Protocélula. Se documentó la brecha con la dirección narrativa comunicada y la necesidad de reconciliarla con el Eco antes de tocar runtime.

Informe: [INV-04B — Contraste de apertura con el misterio de la manzana](INV-04B_CONTRASTE_APERTURA_CINEMATICA_MISTERIO_MANZANA_2027-01-01.md).


## INV-04C — Cobertura de pruebas de cinemática e impactos (01-ene-2027)

Se revisaron las pruebas `prueba_cinematica_fases.gd`, `prueba_modelo_colision_cosmica.gd`, `prueba_traspaso_cinematica.gd` y `prueba_microcinematica.gd`. Existe cobertura determinista de fases, geometría/penetración, fractura, reparto de masa, limpieza de fragmentos y traspaso a Protocélula. El límite es que la cobertura visual de la cinemática usa un caso de impacto seleccionado y las pruebas estructurales no certifican legibilidad en render real ni variedad multi-semilla. No se ejecutaron pruebas en esta sesión; el último SHA de PR #70 no tenía checks combinados ni runs devueltos.

Informe: [INV-04C — Cobertura de pruebas de cinemática, impactos y límites visuales](INV-04C_COBERTURA_PRUEBAS_CINEMATICA_IMPACTOS_Y_LIMITES_VISUALES_2027-01-01.md).


## INV-04G — Relación entre el Eco, la respuesta biológica y la capa audiovisual (01-ene-2027)

Se cruzaron la simulación de pulsos, el autómata de microbios, el render de Protocélula y las rutas de audio. La onda ya provoca detección espacial, estremecimiento de la célula y reacciones individuales de microorganismos (sobresalto/alejamiento, contracción y modulación visual). La capa audiovisual añade sonido de pulso, membrana, eco, aviso, destello y movimiento de cámara en ventanas próximas; el mismo efecto «pulso» también se usa en el aviso inicial. No se ha escuchado el audio ni ejecutado el juego. Se propone conservar la simulación determinista y desacoplar la intensidad audiovisual, añadiendo respuestas ambientales sutiles y evaluables en Compatibility. Informe: [INV-04G — Relación entre el Eco, la respuesta biológica y la capa audiovisual](INV-04G_RELACION_ECO_RESPUESTA_BIOLOGICA_Y_CAPA_AUDIOVISUAL_2027-01-01.md).


## INV-04H — Revisión visual de CI y candidato fuente 010A (01-ene-2027)

El workflow 283 terminó `success` sobre el merge ref temporal `9557de3676f7a028e66f7b0d6169fce30854d669` (head de PR #70: `ef6c3bbcd8b2b8c21414726f16e89fdd4fe0c93a`). Se generaron y verificaron 50 capturas 1280×720 con Godot 4.7.2 Compatibility/Mesa llvmpipe. La revisión visual detectó que el panel de instrucciones inferior izquierdo de Protocélula queda recortado tanto en teclado como en táctil, la célula sigue viéndose como una esfera azul lisa y la secuencia de impacto no comunica claramente contacto/eyección/reacreción; algunos fragmentos parecen superpuestos o incrustados en la superficie. Son observaciones visuales, no prueba concluyente de clipping geométrico. El log contiene errores esperados de pruebas negativas/traducciones y avisos de recursos sin liberar; por eso se documenta que CI pasó, pero no que el log esté libre de errores. El candidato fuente 010A se extrajo, importó y pasó smoke test/pruebas seleccionadas; no es ejecutable/APK y excluye 45 carpetas con `.gdignore`, cinco MP3 sin derechos confirmados y caché. No se modificó runtime ni main, ni se acepta 010A. Informe: [INV-04H — revisión visual de CI y candidato fuente 010A](INV-04H_REVISION_VISUAL_CI_Y_CANDIDATO_FUENTE_010A_2027-01-01.md).

## INV-04I — Revisión del registro CI #288 y limpieza de recursos (02-ene-2027)

El run #288 (`53236374844`) terminó correctamente sobre el head `9868f24e6154a92b4891f9b9e3ef8460fe06e980`; el job `validate` también concluyó `success`. Se completaron importación, pruebas, smoke test, 50 capturas Compatibility y paquete fuente verificado. La lectura del log distingue los errores intencionales de persistencia (descompresión y ruta no escribible) de los intentos iniciales de carga de traducciones que luego se cargan correctamente. También localiza mensajes de ObjectDB/RID/recursos aún en uso al cerrar la prueba HDRI y dos procesos de captura. No se identifica aún el objeto responsable; queda pendiente repetir esos procesos con diagnóstico `--verbose`. El aviso de V-Sync corresponde al renderer software. No se modificó runtime ni workflow.

Informe: [INV-04I — revisión del registro CI #288 y seguimiento de limpieza](INV-04I_REVISION_LOG_CI_288_LIMPIEZA_RECURSOS_2027-01-02.md).
