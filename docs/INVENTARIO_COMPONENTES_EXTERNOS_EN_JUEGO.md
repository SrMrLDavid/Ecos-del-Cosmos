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


## Addendum — pilas coexistentes, scripts elegibles y alcance del paquete — 29-dic-2026


El árbol recursivo main SHA `a09e6102446679c040c282407b2ab6171a47163c` muestra que `juego/` incluye más que el proyecto Godot principal descrito por `juego/README.md`:

| Familia detectada | Evidencia de raíz | Alcance |
|---|---|---|
| Godot Ecos del Cosmos | `project.godot`, `scripts/`, `escenas/`, `datos/`, `pruebas/`, `localizacion/` | Proyecto principal: Godot 4.7.2 Compatibility, GDScript. |
| Thrive / .NET | `ECOS.sln`, `ECOS.csproj`, `global.json`, `nuget.config` | Solución con proyectos Thrive, ThirdParty, ScriptsBase, SharedBase, tests y otros. No es el flujo de entrada GDScript configurado por project.godot. |
| OpenSpore / Bevy | `Cargo.toml`, `Cargo.lock` | `openspore` 0.75.0, Bevy 0.20, GPL-3.0-or-later y requisito de assets originales de Spore. |
| Three/Vite/WebGPU | `package.json`, `pnpm-lock.yaml`, `vite.config.ts`, HTML | Proyecto `three-voxel-destruction`, con páginas y tests web propios. |
| C/C++/GDExtension | `CMakeLists.txt`, `CMakePresets.json`, `SConstruct`, `SCsub`, `register_types.cpp/h`, submódulo `godot-cpp` | `CMakeLists.txt` declara `project(box3d)`. `godot-cpp` está fijado por .gitmodules a la rama 4.3 y su carpeta está bajo .gdignore; requiere revisar compatibilidad si se retoma con Godot 4.7.2. |
| Prototipos y herramientas | `SPH-3D.py`, demos HTML, otros scripts/build tools | Mantener como referencia/prototipo hasta clasificar autoría, licencia y destino. |

### Clasificación de GDScript elegibles

Los 596 GDScript de juego/ se distribuyen actualmente así:
- 403 están bajo directorios con .gdignore.
- 56 están en la carpeta canónica juego/scripts/.
- 44 están en juego/pruebas/.
- 93 están fuera de scripts/ y pruebas/ y no están bajo .gdignore.

Los 93 se reparten principalmente entre tree/ (15), ui_components/ (12), raíz (11), static_utils/ (10), ui/ (10), Utilities/ (6), singletons/ (6), program_components/ (5), init/ (4), tree_components/ (4), Nodes/ (3), character/ (3), waypoints/ (2), double_clip/ (1) y util/ (1). La lista de rutas y el análisis inicial constan en [Auditoría estructural main/juego](auditorias/AUDITORIA_ESTRUCTURAL_MAIN_JUEGO_2026-12-29.md). No todos estos scripts están demostrados como externos ni como huérfanos; hace falta clasificar archivo→procedencia/licencia→UID/class_name→consumidor→fase antes de moverlos.

### Regla de empaquetado

El workflow fuente 010A recorre todo juego/ y omite carpetas con .gdignore, .godot, capturas y exclusiones específicas. Por ello, los archivos multi-stack de la raíz que no estén bajo .gdignore (por ejemplo ECOS.sln, ECOS.csproj, Cargo.*, CMake*, Main.gd/Main.tscn, package.json, pnpm-lock, vite.config, HTML, plugin.cfg y archivos de registro C++) son candidatos a entrar en el ZIP. El artefacto real no se inspeccionó binariamente; debe comprobarse y conviene reemplazar el recorrido general por una allowlist del proyecto fuente activo. No borrar ni mover referencias para resolver el paquete.




## Addendum — muestreo de procedencia de GDScript fuera de rutas canónicas — 29-dic-2026

El muestreo de 29-dic identificó dos familias externas con evidencia concreta:

**I, Voyager:** muestras en `tree/`, `ui_components/`, `static_utils/`, `ui/`, `singletons/`, `init/` y `program_components/` incluyen cabeceras con la marca I, Voyager, copyright de Charlie Whitfield y Apache-2.0; las clases usan nombres `IV...`. Ejemplos incluyen `IVBody`, `IVCamera`, `IVWorldEnvironment`, `IVFraming`, `IVView`, `IVWorldController`, `IVOptionsPopup`, `IVAstronomy`, `IVCoreInitializer`, `IVAssetPreloader`, `IVLanguageManager`, `IVResourceInitializer`, `IVTableInitializer`, `IVBody2DCapturer`, `IVCacheHandler`, `IVStateAuxiliary`. Esto demuestra procedencia de los archivos muestreados; el chequeo completo de todas las cabeceras y diffs locales sigue pendiente. No integrarlos como código propio sin revisión de licencia/adaptador.

**Voxel Destruction:** `Nodes/voxel_damager.gd`, `voxel_marker.gd`, `voxel_object.gd`, `voxel_destruction.gd`, `vox_importer.gd`, `voxel_debug_info.gd`, `voxel_server.gd` y scripts de `Utilities/` referencian clases y rutas `VoxelDestructionGodot`/`VoxelObject`/`addons/VoxelDestruction`. Mantenerlos como plugin/prototipo separado.

**Pendiente de procedencia individual:** `character/`, `waypoints/`, `double_clip/`, `util/`, `binding.gd`, `settings.gd`, `collision_layers.gd`, `editor_settings_description.gd` y otros scripts de raíz. No asumir que son propios ni externos por el nombre de la carpeta. Revisar propietario, licencia, clase/UID, consumidor, dependencias y commits antes de moverlos.

La [auditoría estructural main/juego](auditorias/AUDITORIA_ESTRUCTURAL_MAIN_JUEGO_2026-12-29.md) registra los archivos de muestra y la decisión de ARQ-001: no migrar hasta cerrar el inventario de procedencia y consumidores.

