# Inventario de componentes externos y experimentales dentro de juego/

**Corte:** 26-dic-2026. Este inventario separa el runtime de Ecos del Cosmos de carpetas externas y experimentos. No implica borrado ni rechazo; cada componente requiere revisión de licencia, API y utilidad.

| Ruta o grupo | Identidad observada | Estado frente al juego | Tratamiento |
|---|---|---|---|
| `juego/project.godot` | Antes decía Destructible terrain y ejecutaba `Main.tscn` | Restaurado al proyecto Ecos del Cosmos, Godot 4.7.2 Compatibility | Configuración activa |
| `juego/README.md` | README de `godot-destructible-terrain` | No describía Ecos | Original conservado en `referencias_externas/destructible-terrain/`; README activo reemplazado |
| `juego/Main.tscn`, `Main.gd`, demos/terreno | Ejemplo de terreno destructible | No forma parte del arranque de Ecos | Conservar como referencia; evaluar mecánica solo con licencia/benchmark |
| `juego/Cargo.toml` raíz | Crate OpenSpore/Bevy 0.20, paquete `openspore` 0.75.0, GPL-3.0-or-later; descripción dice que requiere assets originales de Spore | No es un módulo de Godot ni parte del runtime Ecos | Aislar. No copiar assets de Spore ni integrar Bevy como motor |
| `juego/Rust/voxel_native/` | Rust + godot-rust 0.5.4; API 4.7; utilidades de voxel/AABB y grupos | Demo de extensión de voxels, no conectada al proyecto principal | Conservar; no activar sin necesidad medida, fallback y builds |
| `juego/Rust/voxel_native.txt` | GDExtension con rutas bajo `addons/VoxelDestruction/Rust/...` | Rutas no coinciden con la ubicación actual del crate | No cargar desde el juego principal |
| `juego/.gitmodules` y `godot-cpp` | Submódulo godot-cpp rama 4.3 | No corresponde a la configuración principal 4.7.2 | Conservar separado hasta revisar actualización/licencia |
| `juego/EquipoSinNombre/` | Bibliotecas C# añadidas en el commit N1: ScriptsBase, SharedBase, DevCenterCommunication, FeedParser y tests. LICENSE MIT, copyright Revolutionary Games Studio | No demostrada su conexión con la escena principal. Requiere .NET editor y dependencias | Conservar y auditar antes de referenciar |
| `juego/AGENTS.md` original | Instrucciones de Thrive: ECS, C#, C++ nativo, reglas de master y rutas de doc Thrive | No era normativa de Ecos del Cosmos | Original conservado en `referencias_externas/thrive/AGENTS_THRIVE_ORIGINAL.md`; sustituido por reglas Ecos |
| `juego/src`, `juego/engine`, `juego/lib` | Código y extensión con nombres/rutas de Thrive | No conectados al proyecto principal | Conservar sin cargarlos |
| `juego/locale/*.po` | 53 archivos PO externos | No son las traducciones originales de Ecos | No reutilizar. Traducciones propias en `juego/localizacion/` |
| `juego/init/language_manager.gd` | Script de manager de idiomas de otro proyecto con cabecera Apache 2.0/I, Voyager | No forma parte de Ecos | No integrar; usar `Localizacion` propia |
| `juego/project/project.godot` | Proyecto anidado Voxel Extension Project, Godot 4.4 Forward Plus | Proyecto separado | No confundir con el project.godot activo |
| `juego/ProjectSettings/` | Ajustes Unity, producto Ten-temp | Proyecto separado | Conservar hasta decidir limpieza |

## Política de integración
La presencia en el repo no demuestra pertenencia al runtime. Antes de integrar un módulo hay que establecer autoría, licencia, mantenimiento, dependencias, tamaño, compatibilidad Godot 4.7.2, Windows/Android, pruebas y mejora real. No borrar, reescribir ni activar dependencias importadas sin autorización y verificación.


## Segundo barrido de procedencia y exclusión del escaneo — 26-dic-2026

- `juego/program/`, `juego/ui_widgets/`, `juego/editor/`, `juego/shaders/` y `juego/samples/` contienen módulos de **I, Voyager**, con cabeceras Apache-2.0 y marca registrada de Charlie Whitfield.
- Ejemplos revisados: `IVBinaryAsteroidsBuilder` usa `IVSmallBodiesGroup`, ficheros `.ivbinary` y utilidades IVUnits; `IVBodyProximityMonitor` depende de `IVBody`, `IVGlobal`, `IVCoreSettings`, HUDs y árboles de cuerpos; `IVFarwarpManager` necesita la cámara/árbol IV y sus shaders globales. No son scripts aislados de gameplay para importar tal cual.
- Conceptos que pueden inspirar adaptaciones: LOD/sleep-wake, hysteresis de visibilidad, monitor de proximidad y compresión de distancias lejanas. Para Ecos hay que implementarlos sobre nuestras propias entidades, cámara y presupuesto móvil; no incorporar la arquitectura IV completa.
- `juego/assets/` contiene material de Thrive/Unity: el README indica licencias CC en general con excepciones de fuentes e iconos. Se conserva, no se redistribuye ni se integra en el runtime sin revisión por recurso/licencia.
- `juego/addons/` incluye lens flare y gdUnit4. No hay evidencia de que estén habilitados o referenciados desde los scripts/escenas principales actuales.
- `juego/solar_system/`, `juego/camera/`, `juego/ship/` y `juego/gui/` son un prototipo orbital separado con sus propias escenas y dependencias. No aparece conectado a `project.godot` ni hay referencias `res://...` desde los scripts activos; puede estudiarse como referencia de órbitas/cámara.
- La presencia de estos archivos no equivale a función integrada. Se excluyen del escaneo/importación del proyecto Godot principal mediante `.gdignore`, pero siguen versionados y disponibles para auditoría.
- Carpetas excluidas en commits `b17bdfb...`, `8443dde...` y `120cd0d...`: `EquipoSinNombre`, `src`, `engine`, `lib`, `locale`, `Rust`, `project`, `ProjectSettings`, `.github`, `assets`, `addons`, `program`, `ui_widgets`, `editor`, `samples`, `shaders`, `thirdparty`, `demo`, `solar_system`, `camera`, `ship`, `gui`. El ejemplo `juego/third_party` ya contiene su propio `.gdignore`.
- No se eliminó ningún archivo importado. La intención es dejar de tratar proyectos ajenos como recursos del juego, no descartar tus referencias ni impedir su portado selectivo.


## Aclaración tras el commit N1 — 27-dic-2026

El commit `ed660b10c9b0a54e4ac6a5457e7e685297f3b273` añadió 246 archivos C# bajo `juego/EquipoSinNombre/` (bibliotecas de Thrive, con LICENSE MIT en el subárbol). La auditoría de su estructura muestra bibliotecas de launcher, comunicación, scripts de mantenimiento y pruebas; no una colección de mecánicas jugables listas para enchufar a Ecos. Se conservan, aisladas, para estudiar patrones concretos. La raíz `juego/Cargo.toml` es OpenSpore/Bevy GPL-3.0-or-later y `juego/Rust/voxel_native` es un experimento GDExtension separado. Ninguno es dependencia activa del runtime Godot.

No integrar ni copiar carpetas enteras. Para cada capacidad que interese (por ejemplo, LOD, consultas espaciales, herramientas de datos o terreno), extraer primero su comportamiento, licencia y dependencias; después diseñar una implementación propia y pequeña para el modelo de Ecos, con pruebas y fallback en Godot. Los directorios externos permanecen versionados, pero fuera del escaneo/importación del proyecto activo.


## Actualización de aislamiento y tamaño — 27-dic-2026

- Se añadieron `.gdignore` en `juego/doc/`, `juego/docs/`, `juego/readmeImages/`, `juego/_media/`, `juego/User/` y `juego/VD Extra Resources/`. Son documentación, capturas de README y recursos guardados de demostraciones externas. El contenido se conserva íntegro en Git.
- Antes del lote actual, 29 directorios ignorados excluían aproximadamente 10.897 archivos / 107,4 MiB; quedaban 2.425 archivos / 192,1 MiB elegibles para escaneo/importación. La cifra exacta posterior se recalculará en CI.
- Todavía requieren auditoría de referencias/licencias antes de ignorar o mover: `textures/`, `sounds/`, `public/`, `images/`, `audio/`, `data/`, `props/` y `terrain/`.
- `juego/audio/` contiene los OGG usados por el juego y MP3 grandes cuya procedencia/uso debe comprobarse. No excluir toda la carpeta ni borrar archivos.
- La exclusión con `.gdignore` reduce el escaneo/importación del editor, no el tamaño del clon Git. Para reducir el clon/paquete se requiere una fase posterior de empaquetado o separación de referencias, con rutas y licencias verificadas.

- Resultado del lote de aislamiento (27-dic): 35 directorios con `.gdignore`, 11.369 archivos / 185,6 MiB excluidos del escaneo; 1.959 archivos / 113,8 MiB elegibles. Workflow `52171461963` success sobre SHA `6b40a702d657d1e5d9425faa984db7e79cf6db70`.


## Auditoría de referencias y aislamiento de carpetas — 27-dic-2026

Informe: `docs/auditorias/AUDITORIA_RECURSOS_PESADOS_Y_REFERENCIAS_2026-12-27.md`.

- Scripts activos inspeccionados: 56; escenas principales: 10; catálogos JSON: 8.
- Se identificaron los cinco OGG que deben permanecer disponibles y la fuente DejaVuSans usada por HUD.
- Se pusieron siete directorios no conectados al flujo activo bajo `.gdignore`: `public/`, `images/`, `sounds/`, `textures/`, `materials/`, `props/`, `resources/`.
- El módulo Planet LOD (Planet, PlanetCamera, Quad, Chunk, TerrainNoise y sus UIDs) se conserva en `referencias_externas/planet_lod/` con README y `.gdignore`.
- Audio MP3 y OGG no referenciados permanecen en `audio/` sin mover, a la espera de confirmar procedencia/licencia; no incluirlos en el paquete de 010A automáticamente.
- 44 carpetas ignoradas: 11.620 archivos / 254,7 MiB fuera de escaneo; 1.722 archivos / 44,8 MiB elegibles. El clon Git sigue aproximadamente en 305,4 MiB.

## Relectura de cuarentenas: las funciones útiles deben volver por fase — 27-dic-2026

La etiqueta “no conectado al runtime actual” solo describe el estado del árbol en este corte; no es una recomendación de descarte. Las carpetas `.gdignore` se mantienen como cuarentena temporal para no importar accidentalmente demos enteras, pero cada capacidad aprovechable recibe un destino en el plan de integración total.

### Integración prevista
- HDRI/PBR con crédito CC0 de Poly Haven: portar a entornos de superficie y materiales de construcción/roca, con variantes para equipos de gama baja.
- Blue Marble de NASA Visible Earth: preset terrestre/referencia específica con crédito y alternativa procedural.
- Texturas, mapas de planetas, rocas, hierba y guijarros sin crédito aún visible: rastrear procedencia por archivo; si no puede usarse su contenido, reconstruir recursos originales que conserven su función visual.
- Planet LOD y shaders/materiales acoplados: preservar sus ideas de quadtree, presupuesto de actualización, pooling, culling, origin shifting y sincronización del relieve; reimplementar bajo el contrato del planeta de Ecos si la licencia no permite copiar.
- Sonidos de nave, vuelo, superficie, excavación y ambiente: evaluar por archivo, licencia y escucha; crear sonido original si no es reutilizable.
- Terrain/voxel: aprovechar persistencia, edición, instancing, streaming y deformación, adaptados a terreno orgánico continuo y no cúbico.
- Thrive/N1, I, Voyager y Spore: extraer patrones específicos con dependencias y licencias comprobadas. No activar el paquete entero.

La lista de tareas y aceptación está en [Plan de integración total](PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md). No se ha eliminado contenido ni se ha declarado terminada su integración.


## Recursos CC0/PD portados a rutas activas — 28-dic-2026

- Blue Marble NASA y siete HDRI Qwantani Poly Haven ya se consumen por los sistemas planetarios/superficie, con CI verde.
- Cinco conjuntos PBR Poly Haven (15 mapas) están en una biblioteca de arquitectura con tres niveles de calidad y laboratorio; CI 52195496972 success.
- Las segundas rutas bajo `public/` se consolidan a destinos activos; autores, créditos y mismos blobs se mantienen, y los commits previos conservan las rutas históricas.


## Addendum — recálculo del árbol main y cuarentenas — 29-dic-2026

Recuento recursivo del árbol main SHA a09e6102446679c040c282407b2ab6171a47163c, con 13.357 archivos (blobs) bajo juego/ y 44 marcadores .gdignore:

- Bajo los 44 directorios ignorados: **11.593 archivos**, 254.661.547 bytes (254,66 MB decimales / 242,86 MiB).
- Fuera de esos directorios: **1.764 archivos**, 59.432.333 bytes (59,43 MB decimales / 56,68 MiB).
- Total sumado desde tamaños de blobs: 314.093.880 bytes (314,09 MB / 299,54 MiB).

Frente al corte del 27-dic descrito arriba (11.620/1.722), este árbol contiene 15 blobs más en total; el conteo bajo carpetas ignoradas baja 27 y el elegible sube 42. No se ha hecho en esta pasada un diff path-by-path de los 69 movimientos netos de clasificación para atribuir cada cambio. Las cifras de bytes son sumas de tamaños de blobs, no tamaño del clon comprimido, descarga Git, caché .godot, tiempo de importación ni consumo de RAM/FPS.
