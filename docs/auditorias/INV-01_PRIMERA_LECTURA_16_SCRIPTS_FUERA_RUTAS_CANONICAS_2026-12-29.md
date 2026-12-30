# INV-01 — primera lectura de scripts fuera de rutas canónicas (muestra 16) — 2026-12-29

> Complementa `INVENTARIO_INICIAL_RECURSOS_Y_ESTRUCTURA_JUEGO_2026-12-29.md`.
> Base: `main` SHA `a09e6102446679c040c282407b2ab6171a47163c`.
> Método: se recuperó el contenido de 16 blobs concretos por SHA. Para esta primera pasada se examinó la cabecera y una ventana inicial de cada script; no equivale a auditoría completa ni a búsqueda exhaustiva de referencias.

## 1. Resultados observados

| Archivo | Evidencia directa observada | Clasificación provisional | Pendiente |
|---|---|---|---|
| `juego/ColPol.gd` | `extends CollisionPolygon2D`; sincroniza el polígono con un nodo hijo `Polygon2D`. | Prototipo 2D pequeño; sintaxis compatible con una generación anterior de Godot. | Localizar escena consumidora, revisar sintaxis completa y decidir si es histórico o reutilizable. |
| `juego/Main.gd` | Usa `export(...)`, `onready`, `Node2D`, `Quadrant.tscn`, `RigidBody.tscn` y lógica de cuadrantes/carvado. | Prototipo 2D independiente; sintaxis de Godot 3.x. | Identificar escena, recursos y propósito histórico; no integrarlo directamente en Godot 4.7.2. |
| `juego/Quadrant.gd` | Usa `onready`, carga `ColPol.tscn` y gestiona polígonos de colisión. | Parte del prototipo 2D de cuadrantes junto con Main/ColPol. | Verificar escenas y referencias; rescatar el concepto solo si tiene aplicación actual. |
| `juego/Nodes/voxel_damager.gd` | `class_name VoxelDamager`, extiende `Area3D`; documenta daño, grupos, curva y potencia. | Componente del subsistema Voxel Destruction. | Confirmar licencia exacta, versión, dependencias y consumidor en escenas. |
| `juego/Nodes/voxel_marker.gd` | `class_name VoxelMarker`, extiende `Marker3D`; se ajusta a la cuadrícula de `VoxelObject`. | Componente del subsistema Voxel Destruction. | Confirmar licencia, dependencias, señales y referencias. |
| `juego/Nodes/voxel_object.gd` | `class_name VoxelObject`, extiende `MultiMeshInstance3D`; representa `VoxelResource` o `CompactVoxelResource`. | Núcleo del subsistema Voxel Destruction; archivo grande (1.507 líneas). | Leer completo por secciones, mapear recursos/clases y pruebas antes de decidir adopción. |
| `juego/Utilities/gdextention_setup.gd` | `class_name GDextensionSetup`; referencia repositorio/releases de Terabase-Studios y rutas Rust de Voxel Destruction. | Herramienta de instalación/configuración de GDExtension de Voxel Destruction. | Revisar descarga, plataformas, seguridad, versión y si el mecanismo corresponde a la distribución actual. |
| `juego/Utilities/progress_window.gd` | `class_name VoxelProgressWindow`; extiende `PopupPanel`; expone texto/progreso. | UI auxiliar del subsistema Voxel Destruction. | Ver escena, consumidores y licencia. |
| `juego/Utilities/selectable_gizmo.gd` | `class_name VDSelectableGizmo`; extiende `EditorNode3DGizmoPlugin`; comprueba `VoxelObject`. | Herramienta de editor de Voxel Destruction, no gameplay general. | Comprobar registro del plugin y licencia. |
| `juego/Utilities/test.gd` | Script `@tool` con opciones de prueba para popup, caché y GDExtension. | Harness de pruebas/editor del subsistema Voxel Destruction. | Mantener separado del runtime; verificar si sigue siendo útil. |
| `juego/Utilities/vo_utils.gd` | `class_name VoxelObjectUtilities`; opera sobre `VoxelObject`, `VoxelResource` y `VoxelDestructionGodot`. | Utilidades internas de Voxel Destruction. | Leer completo y mapear llamadas/dependencias. |
| `juego/binding.gd` | Crea bindings para `CheckBox`, `Range` y `OptionButton`; contiene clases internas. | Utilidad de vinculación UI; procedencia aún no demostrada. | Buscar consumidores y licencia/cabecera completa. |
| `juego/character/character_audio.gd` | Audio de pasos; carga `sounds/multisound.gd` y diez WAV de pasos. | Subsistema de personaje/locomoción; dependencias de audio. | Comprobar si todos los WAV existen, licencia, uso y relación con el personaje jugable. |
| `juego/character/character_controller.gd` | Carga cuerpos estelares, nave, utilidades, colisiones, waypoints, audio y addon `zylann.3d_basics`. | Controlador de personaje 3D con dependencias cruzadas de varios subsistemas. | Leer completo, mapear escenas y confirmar compatibilidad/licencia del addon. |
| `juego/character/mouse_look.gd` | Control de giro/cámara mediante ratón y nodo `Head`. | Componente de control de cámara de personaje. | Localizar escena consumidora, entradas y accesibilidad para mando/táctil. |

## 2. Conclusiones que sí permite esta muestra

1. Los 93 scripts no constituyen una sola familia. Hay al menos un prototipo 2D antiguo, un subsistema Voxel Destruction, un conjunto de personaje/locomoción y utilidades cuya procedencia aún no está demostrada.
2. La sintaxis `export(...)` y `onready` de `Main.gd` y `Quadrant.gd` es una señal clara de código escrito para Godot 3.x; no debe pegarse sin adaptación en el proyecto Godot 4.7.2.
3. Voxel Destruction tiene nombres de clase, utilidades, editor tooling y configuración de GDExtension que forman un conjunto relacionado. Si se considera conservarlo, debe evaluarse como subsistema completo, no como scripts sueltos.
4. El controlador de personaje tiene dependencias hacia sistemas de nave, cuerpo estelar, waypoints, audio y un addon externo. No se debe mover sin resolver esas dependencias.
5. La muestra no acredita licencias ni autoría de cada archivo. Los nombres de clases y referencias permiten orientar la investigación, no sustituir avisos de licencia.

## 3. Decisiones provisionales

- **No mover ni borrar** estos archivos.
- Mantener el prototipo 2D como material histórico hasta determinar si contiene una mecánica recuperable.
- Auditar Voxel Destruction como unidad: licencia, versión, GDExtension, recursos, escenas, dependencias y pruebas.
- Mantener el controlador de personaje aislado hasta conocer todos sus consumidores.
- No integrar recursos de terceros al paquete distribuible hasta verificar permiso y obligaciones de atribución.

## 4. Próxima muestra de INV-01

Continuar con `init/`, `program_components/`, `static_utils/`, `singletons/`, `tree/`, `tree_components/`, `ui/`, `ui_components/` y `ui_widgets/`. La hipótesis de procedencia I Voyager debe confirmarse por archivo con cabeceras/licencias y comparación de estructura, no extenderse automáticamente a toda una carpeta.
