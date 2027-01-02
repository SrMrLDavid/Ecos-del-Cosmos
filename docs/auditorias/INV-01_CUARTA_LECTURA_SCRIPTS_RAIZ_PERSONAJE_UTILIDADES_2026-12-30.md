# INV-01 — Cuarta lectura: scripts raíz, personaje y utilidades heredadas

> Fecha: 2026-12-30
> Commit de referencia: `ecb0e80b4043085b382d4efbc3368d587777432c`
> Alcance: lectura estática de 10 GDScript; no se ejecutaron escenas.

## 1. Resumen

Esta tanda confirma que parte de los scripts situados en la raíz de `juego/` no forma un único subsistema moderno. Hay un prototipo 2D de cuadrantes, una familia de personaje/recorrido de mundo asociada a un árbol solar-system, un sistema de audio de pasos/minería, utilidades y un script de configuración de editor atribuido a PiCode.

No deben integrarse en bloque ni clasificarse todos como código original de Ecos. Algunos archivos no incluyen cabecera de licencia o procedencia en el propio archivo.

## 2. Archivos examinados

| Archivo | Función observada | Evaluación inicial |
|---|---|---|
| `ColPol.gd` | Extiende CollisionPolygon2D y sincroniza un Polygon2D hijo. | Componente 2D mínimo del prototipo de cuadrantes; consumidor y escena deben revisarse. |
| `Main.gd` | Controla un mundo Node2D con cuadrícula de cuadrantes, área de tallado y cuerpos rígidos. | Usa sintaxis export/onready anterior a Godot 4; candidato a prototipo histórico, no runtime actual. |
| `Quadrant.gd` | Gestiona cuadrantes 2D, polígonos de colisión y reconstrucción de sus límites. | Complementa Main/ColPol; no confundir con sistemas de terreno 3D/voxel actuales. |
| `binding.gd` | Crea adaptadores de propiedades de objetos a CheckBox, Range y OptionButton. | Patrón de binding UI sencillo; sin licencia/procedencia explícita en la cabecera. |
| `character/character_audio.gd` | Reproduce conjuntos de sonidos de pasos y excavación con variación por distancia. | Concepto útil para audio contextual; depende de `sounds/multisound.gd` y recursos WAV. Audio requiere licencia/escucha y conexión con superficie/animación. |
| `character/character_controller.gd` | Controla personaje, aceleración, salto, orientación y movimiento en relación con cuerpo/vehículo. | Acoplado a StellarBody, Ship, split-chunk, Waypoint y addon `zylann.3d_basics`; no copiar sin revisar el addon y escenas. |
| `character/mouse_look.gd` | Control de yaw/pitch con ratón capturado. | Componente simple, pero solo cubre ratón; necesita entrada táctil/gamepad y límites de cámara si se adapta. |
| `collision_layers.gd` | Constante DEFAULT = 1. | Archivo de configuración muy pequeño; verificar quién lo usa y evitar duplicar capas definidas en ProjectSettings. |
| `editor_settings_description.gd` | Script @tool atribuido a PiCode v1.0 para añadir descripciones a ajustes de editor/proyecto. | Código de herramienta de editor, no lógica de juego. Revisar licencia externa y compatibilidad con API EditorInterface. |
| `settings.gd` | Define enumeraciones/valores de configuración gráfica, volumen y depuración. | Puede ser modelo de settings antiguo; comparar con SettingsManager/CoreSettings actuales antes de reutilizar. |

## 3. Hallazgos técnicos concretos

### 3.1 Prototipo 2D de cuadrantes

`Main.gd`, `Quadrant.gd` y `ColPol.gd` forman una familia coherente de geometría 2D dinámica: tallado de área, cuadrantes y polígonos de colisión. `Main.gd` contiene sintaxis de export/onready anterior a Godot 4 y referencias a escenas `Quadrant.tscn` y `RigidBody.tscn`. No se ha comprobado si esas escenas siguen presentes ni si el prototipo compila.

**Destino propuesto:** conservar como prototipo histórico y estudiar si sus ideas de deformación/colisión 2D aportan algo a la simulación de superficies o destrucción. No fusionarlo con el sistema de terreno voxel sin comparar objetivos y coste.

### 3.2 Personaje y audio

`character_controller.gd` conecta el controlador con cuerpo estelar, nave, utilidades, capas de colisión, addon de personaje, fragmentos y waypoints. Por tanto, no es un controlador autónomo.

`character_audio.gd` mantiene listas de pasos y excavación. Esto puede ayudar a diseñar audio contextual, pero los archivos WAV deben verificarse en el lote de audio y la selección de sonidos debe depender del material, velocidad, acción y entorno. La existencia de una lista aleatoria no garantiza por sí sola variedad perceptual ni evita repetición audible.

`mouse_look.gd` es solo entrada de ratón; no cubre gamepad, táctil, accesibilidad ni reasignación de controles.

### 3.3 Herramientas y configuración

- `binding.gd`: candidato a patrón de interfaz si se demuestra uso actual; revisar tipado y desconexión de señales.
- `editor_settings_description.gd`: atribución visible a PiCode; no quitar la atribución ni reutilizar sin revisar licencia.
- `settings.gd`: comparar con gestores actuales para evitar dos fuentes de verdad.
- `collision_layers.gd`: cotejar con ProjectSettings y scripts de física antes de cambiar IDs.

## 4. Clasificación de procedencia y licencia

| Grupo | Evidencia disponible | Estado |
|---|---|---|
| ColPol/Main/Quadrant | Sin cabecera de autor/licencia en el texto revisado; estructura de prototipo 2D. | Procedencia no confirmada. |
| Character / Waypoints | Sin cabecera de licencia en los archivos examinados; referencias a otros módulos y addon. | Procedencia no confirmada; dependencias pendientes. |
| binding / collision_layers / settings | Sin cabecera de licencia. | Procedencia no confirmada. |
| editor_settings_description | Cabecera visible “By PiCode”, versión 1.0. | Tercero identificado parcialmente; licencia pendiente. |
| util.gd, waypoints y double_clip | Código de utilidades, marcador y doble viewport sin cabecera explícita en la muestra. | Procedencia no confirmada; revisar consumidores y escenas. |

No se atribuye el código a Ecos ni se presume permiso de redistribución por el hecho de estar dentro del repositorio.

## 5. Decisiones y siguiente paso

1. Mantener estos archivos intactos.
2. Encontrar escenas consumidoras, referencias y estado de uso para cada script.
3. Confirmar procedencia/licencia, especialmente PiCode y addon `zylann.3d_basics`.
4. Comparar `settings.gd` con gestores activos y `binding.gd` con UI actual.
5. Evaluar por separado si el prototipo de cuadrantes aporta un algoritmo útil para superficies/destrucción.
6. Para audio, revisar primero derechos y escuchar los WAV antes de diseñar una capa contextual inspirada en pasos/excavación.

## 6. Límites

Esta lectura no certifica que los scripts compilen, que sus escenas existan, que el addon esté presente o que los recursos de audio tengan derechos claros. No se modificó runtime ni recursos.
