# INV-01 — Tercera lectura: árbol astronómico, órbitas y UI de I, Voyager

> Fecha de revisión: 2026-12-30
> Rama documental: `auditoria/inventario-integracion-recursos-2026-12-29`
> Commit de referencia de los archivos: `6f76ba750ffca6522e00f5cd313b038df286d425`
> Alcance: lectura de cabeceras, clases, documentación y referencias entre clases de 31 archivos GDScript. No equivale a ejecutar el proyecto ni a certificar compatibilidad.

## 1. Resultado de procedencia

Los 31 archivos examinados en esta tanda contienen la cabecera de I, Voyager, el copyright 2019–2026 de Charlie Whitfield y la referencia a Apache License 2.0. La atribución se limita a esos archivos concretos. No se extiende automáticamente a carpetas completas, recursos binarios, addons vecinos ni a todo el repositorio.

Se trata de código de un simulador/visor astronómico con arquitectura propia, no de componentes aislados que puedan copiarse sin su ecosistema. Los nombres de clase `IV*`, los managers globales y las referencias cruzadas muestran dependencias internas considerables.

## 2. Familia de árbol y visualización astronómica

| Archivo | Clase / base | Función observada | Dependencias destacadas / riesgo |
|---|---|---|---|
| `tree/body.gd` | `IVBody : Node3D` | Objeto astronómico que orbita o es orbitado; pieza central del árbol de cuerpos. | Orquesta órbitas, visuales, anillos, luz dinámica, trayectorias, composición, selección, HUD, unidades y estado global. 2.196 líneas; alta dependencia. |
| `tree/body_position_visual.gd` | `IVBodyPositionVisual : Sprite3D` | Símbolo y nombre 3D billboard para cuerpos, con tamaño fijo en pantalla y rectángulos de selección. | AssetPreloader, BodyHUDsState, WorldController, ThemeManager, cámara y estado global. |
| `tree/camera.gd` | `IVCamera : Camera3D` | Cámara principal del sistema I, Voyager. | View/ViewManager, FarwarpManager, SelectionManager, CameraHandler, Body, Settings y State managers. |
| `tree/dynamic_light.gd` | `IVDynamicLight : DirectionalLight3D` | Iluminación dinámica y sombras a escalas astronómicas. | SunOcclusionManager, ExposureManager, BodyVisual, GraphicsManager, Photometry, Units y FarwarpManager. |
| `tree/path_visual.gd` | `IVPathVisual : MeshInstance3D` | Representación visual de órbitas o trayectorias. | Body, Trajectory, Orbit, FragmentIdentifier, HUD state, Math64 y estado global. |
| `tree/rings.gd` | `IVRings : MeshInstance3D` | Anillos planetarios visuales. | Body, SunOcclusionManager, BodyFinisher, BodyPSF, AssetPreloader, tablas, GraphicsManager y ScreenshotManager. |
| `tree/sbg_orbits_visual.gd` | `IVSBGOrbitsVisual : MultiMeshInstance3D` | Visualización de órbitas de grupos de cuerpos pequeños. | SmallBodiesGroup, FragmentIdentifier y estados HUD/globales. |
| `tree/shells_model.gd` | `IVShellsModel : MeshInstance3D` | Modelo de superficie y coordinador de capas concéntricas (shells). | BodyVisual, BodyPSF, StarsVisual, AssetPreloader, ResourceInitializer, ExposureManager, GraphicsManager y Photometry. 993 líneas; integración profunda. |
| `tree/small_bodies_group.gd` | `IVSmallBodiesGroup : Node` | Representa grandes cantidades de cuerpos pequeños en órbita. | Multimesh de órbitas/posiciones, finisher, Body, Orbit, FragmentIdentifier y estado global. |
| `tree/stars_visual.gd` | `IVStarsVisual : MeshInstance3D` | Campo de estrellas de catálogo mediante point sprites y transformación de distancias. | Camera, Farwarp, Graphics, Photometry, Exposure, PSF, Units, Settings y estado global. |
| `tree/universe_template.gd` | `IVUniverseTemplate : Node3D` | Escena raíz de plantilla y documentación de composición del plugin. | Declara/organiza cuerpos, ambiente, estrellas, UI, control de mundo, cámara, tiempo, input y múltiples diálogos. No es por sí sola una escena de Ecos lista para usar. |

**Lectura funcional:** esta familia cubre una parte importante del problema de representar un universo navegable: jerarquía de cuerpos, órbitas, campo estelar, cámara, selección, HUD y escalas enormes. También contiene sistemas especializados (farwarp, PSF, exposición, ocultación solar y unidades) que pueden ser demasiado costosos o innecesarios para el objetivo de Ecos.

## 3. Componentes orbitales y datos físicos

| Archivo | Clase / base | Función observada | Dependencias / riesgo |
|---|---|---|---|
| `tree_components/composition.gd` | `IVComposition : RefCounted` | Composición de atmósfera, trazas atmosféricas o fotosfera para presentación. | TableCompositionBuilder, SelectionData y estado global. Su semántica de presentación no prueba por sí sola un modelo químico/simulación. |
| `tree_components/real_planet_orbit.gd` | `IVRealPlanetOrbit : IVOrbit` | Extiende órbita con correcciones especificadas por JPL. | TableOrbitBuilder y Math64. Exige verificar tablas, unidades, rango temporal y fuente de efemérides. |
| `tree_components/trajectory.gd` | `IVTrajectory : RefCounted` | Conjunto ordenado de segmentos orbitales de tipo patched-conic. | Orbit, Body, PathVisual, StateManager, Units, TableData, TableOrbitBuilder y Math64. No sustituye un sistema general de colisiones. |

**Distinción importante para Ecos:** calcular o visualizar una órbita no equivale a resolver una colisión física. Para las cinemáticas de impactos de planetas/asteroides de Ecos se necesitarían, además, detección de contacto, resolución temporal, conservación/transferencia de energía y momento según el nivel de fidelidad elegido, fragmentación/expulsión y una representación visual coherente de la explosión. No se debe asumir que `IVRealPlanetOrbit` o `IVTrajectory` arreglan por sí solas los impactos que actualmente se rozan o atraviesan.

## 4. Interfaz de usuario y herramientas de mundo

| Archivo | Clase / base | Función observada | Valor potencial / riesgo |
|---|---|---|---|
| `ui/body_2d_capture_dialog.gd` | `IVBody2DCaptureDialog : AcceptDialog` | Diálogo de desarrollo para capturar iconos 2D de cuerpos simulados. | Herramienta de producción, no interfaz de jugador. Requiere pipeline de capturas y recursos de I Voyager. |
| `ui/confirmation_dialog.gd` | `IVConfirmationDialog : ConfirmationDialog` | Diálogo compartido de confirmación. | Patrón UX reutilizable conceptualmente; acoplado a IVGlobal/StateManager. |
| `ui/hotkeys_popup.gd` | `IVHotkeysPopup : PopupPanel` | Muestra atajos del mapa de entrada. | Puede inspirar ayuda contextual, pero depende de InputMapManager, ViewEdit, plugin y otros widgets. |
| `ui/main_menu_base_popup.gd` | `IVMainMenuBasePopup : PopupPanel` | Base de menú que abre/cierra con cancelación y señales globales. | Patrón de navegación, no menú visual terminado de Ecos. |
| `ui/mouse_target_label.gd` | `IVMouseTargetLabel : Label` | Identifica el objeto bajo el cursor. | Concepto útil para selección/inspección; depende de WorldController y FragmentIdentifier. |
| `ui/screenshot_dialog.gd` | `IVScreenshotDialog : FileDialog` | Selecciona ruta de salida de capturas. | Herramienta de usuario/desarrollo; conectada al ScreenshotManager. |
| `ui/show_hide_ui.gd` | `IVShowHideUI : Control` | Padre de construcción de UI que muestra/oculta elementos. | Patrón para capas de HUD; acoplado a NavButtonsSystem, input y fade. |
| `ui/top_ui.gd` | `IVTopUI : Control` | Raíz superior de UI y agrupación de HUD/selección. | Alta dependencia de ThemeManager, SelectionManager, WikiManager y widgets. |
| `ui/world_controller.gd` | `IVWorldController : Control` | Interfaz entre ratón y mundo 3D; interpreta objetivos y áreas de interacción. | Concepto valioso para inspección/hover; depende de GraphicsManager, StateManager y Global. |

## 5. Componentes reutilizables de UI

| Archivo | Clase | Función observada | Valor potencial |
|---|---|---|---|
| `ui_components/control_mod_draggable.gd` | `IVControlModDraggable` | Hace arrastrable un Control padre. | Patrón de paneles movibles; comprobar input táctil y accesibilidad. |
| `ui_components/control_mod_fade.gd` | `IVControlModFade` | Atenúa UI al mover la vista o tras inactividad. | Útil para HUD menos intrusivo; ajustar para que no oculte información esencial. |
| `ui_components/control_mod_resizable.gd` | `IVControlModResizable` | Ajusta tamaños/anchors según gui_size. | Puede inspirar UI adaptable, pero no garantiza layout móvil. |
| `ui_components/control_mod_scroll_share.gd` | `IVControlModScrollShare` | Limita altura de ScrollContainer según espacio compartido. | Componente de layout específico de la jerarquía de I Voyager. |
| `ui_components/control_mod_spacing.gd` | `IVControlModSpacing` | Escala constantes de tema según gui_size. | Patrón para escalado de UI; revisar DPI, móvil y resoluciones bajas. |
| `ui_components/control_size_group.gd` | `IVControlSizeGroup` | Comparte tamaño entre Controls. | Patrón de consistencia visual; relativamente acotado, pero ligado a ciclo de estado. |
| `ui_components/edge_container.gd` | `IVEdgeContainer : Container` | Distribuye hijos en bordes/esquinas evitando solapamiento. | Candidato conceptual para resolver solapamientos; requiere pruebas de anchors, mínimos y 1280×720/móvil. |
| `ui_components/framing_composer.gd` | `IVFramingComposer` | Calcula una composición de cámara inversa a Framing. | Puede inspirar encuadres automáticos de cuerpos/escenas; depende de ViewManager, Units, Camera y Math. |
| `ui_components/grid_column_group.gd` | `IVGridColumnGroup` | Comparte anchuras de columna en una cuadrícula. | Patrón de tablas/inspectores; acoplado a ControlSizeGroup. |
| `ui_components/view.gd` | `IVView` | Representación persistible de una vista (objetivo/cámara/HUD/tiempo). | Idea útil para guardar encuadres y modos de observación; no confundir con sistema de guardado de partida completo. |

## 6. Qué se puede aprovechar y qué no se debe asumir

### Candidatos conceptuales de mayor interés

1. **Navegación astronómica:** jerarquía de cuerpos, órbitas, trayectorias y campo estelar pueden servir como referencia para diseñar el mapa dinámico del universo de Ecos.
2. **Selección e inspección:** interacción ratón-mundo, hit-rects de símbolos/nombres y paneles de datos pueden inspirar inspección contextual.
3. **Encuadre de cámara:** composición automática para mostrar cuerpos y sistemas puede apoyar transiciones de zoom entre galaxia, sistema y planeta.
4. **UI adaptable:** componentes de tamaño compartido, separación, fade y distribución en bordes ofrecen patrones que deben probarse con el HUD artesanal de Ecos, sin heredar su estética.
5. **Representación de escala:** el problema de escalas astronómicas está explícitamente tratado por farwarp y precisión numérica; es una referencia técnica, no una solución lista para nuestro renderer Compatibility.

### No adoptar sin una prueba separada

- Copiar la arquitectura completa de I Voyager al proyecto principal.
- Asumir que todo funciona en Godot 4.7.2 Compatibility, ANGLE y GPU de gama muy baja.
- Adoptar sin medir los sistemas de estrellas, shells, luces, sombras, PSF, exposición o farwarp.
- Reutilizar interfaces tal cual: el diseño visual de Ecos busca materiales artesanales y una experiencia distinta.
- Tratar órbitas/efemérides como sistema de colisiones, fragmentación o generación planetaria.
- Integrar archivos sin sus escenas, recursos, tablas, autoloads, plugins y licencia/NOTICE aplicables.

## 7. Próximas verificaciones técnicas

1. Mapear las referencias de escena y los consumidores reales de cada clase en el árbol, incluidos recursos `.tscn`, `.tres`, datos y autoloads.
2. Revisar el archivo de licencia/NOTICE del proyecto fuente y los términos de distribución aplicables antes de cualquier copia o adaptación.
3. Crear una matriz de dependencias por subfamilia: cuerpo/orbitas, render astronómico, cámara/selección, UI/HUD.
4. Probar primero un prototipo mínimo aislado (sin integrar al runtime): una jerarquía estrella-planeta-luna, una órbita, cámara/selección y HUD básico.
5. Medir importación, FPS, memoria y estabilidad en Compatibility y hardware modesto; desactivar o simplificar capas costosas.
6. Comparar el prototipo con los sistemas activos de Ecos antes de decidir si se integra, adapta o reescribe.

## 8. Estado y límites

- Lectura documental/estática: completada para los 31 archivos listados.
- Validación de ejecución, pruebas de rendimiento, compatibilidad real, licencias de recursos binarios y cadena completa de dependencias: pendientes.
- No se modificó ningún script, escena, recurso, configuración ni guardado del runtime.
- No se movió ni borró material.
- No se fusionó ninguna PR.
