# Auditoría inicial de estructura de scripts y riesgos de apertura Godot

**Fecha:** 27-dic-2026  
**Main auditado:** `416b9bcbf3f4ee3ab12be4a95fc313cb22e68c73`  
**Tipo:** inspección estática de árbol, configuración, escenas y scripts seleccionados.  
**Alcance:** primera pasada; no sustituye una importación limpia ni el log de crash del equipo del PO.

## 1. Recuento verificado

El árbol recursivo contiene 13.508 archivos y 14.378 entradas en total. En todo el repositorio se identifican 626 archivos con extensión final `.gd`; dentro de `juego/` hay 596. El proyecto incluye además 1.709 `.cs`, 395 `.rs`, 599 `.tscn` y 2.042 `.uid`.

Los 596 GDScript bajo `juego/` se distribuyen así en el corte:
- `addons/`: 252
- `scripts/`: 56
- `ui_widgets/`: 54
- `pruebas/`: 44
- `program/`: 34
- `tree/`: 15
- `ui_components/`: 12
- raíz de `juego/`: 11
- `static_utils/`: 10
- `ui/`: 10
- el resto en múltiples carpetas de herramientas, demos, recursos, referencias y módulos.

Una clasificación preliminar por ruta deja 323 scripts como candidatos fuera de addons/demos/referencias/proyectos nativos conocidos; esto **no significa** que los 323 sean código propio activo: incluye módulos de origen externo y herramientas heredadas que requieren atribución individual.

## 2. Scripts dispersos en la raíz

Se encontraron estos 11 GDScript en la raíz de `juego/`:
- `ColPol.gd`
- `Main.gd`
- `Quadrant.gd`
- `binding.gd`
- `collision_layers.gd`
- `editor_settings_description.gd`
- `settings.gd`
- `vox_importer.gd`
- `voxel_debug_info.gd`
- `voxel_destruction.gd`
- `voxel_server.gd`

No deben moverse juntos por compartir ubicación. Sus responsabilidades y dependencias son diferentes: demo de recorte 2D, utilidades de binding, ajustes, plugin/editor, importador voxel, servidor de destrucción y herramientas de depuración. Deben clasificarse por procedencia y destino antes de migrar.

## 3. Hallazgo confirmado: demo antigua de recorte 2D

`Main.tscn`, `Quadrant.tscn` y `ColPol.tscn` usan formato de escena `format=2`, y apuntan a `Main.gd`, `Quadrant.gd` y `ColPol.gd`. Los scripts utilizan sintaxis/API de Godot 3 como `export`, `onready`, `.instance()`, `Geometry.clip_polygons_2d` y `Geometry.intersect_polygons_2d`.

El proyecto activo `juego/project.godot` declara Godot 4.7/GL Compatibility y su escena inicial es `res://escenas/aviso.tscn`; no declara `Main.tscn` como escena de arranque. Por tanto, esta familia debe tratarse como prototipo/demostración heredada, no como sistema activo del juego. Su capacidad de recorte/deformación geométrica puede tener valor para estudiar herramientas de terreno, pero no debe activarse ni moverse al runtime sin portado y pruebas Godot 4.

## 4. Hallazgo de integración de plugin voxel

`juego/plugin.cfg` declara un plugin "Voxel Destruction" 1.3.0-alpha1 con script `voxel_destruction.gd`. El script:
- declara `class_name VoxelDestructionGodot`;
- registra `VoxelObject`, `VoxelDamager`, `VoxelMarker`;
- añade el autoload `VoxelServer`;
- depende de rutas internas como `res://addons/VoxelDestruction/Utilities/progress_window.tscn`;
- usa importador `.vox`, utilidades y recursos de nodos voxel.

La escena de progreso referenciada no se encuentra en la ruta indicada en el árbol consultado; existe una escena de progreso bajo `juego/Utilities/`. Esto es un posible defecto de empaquetado/ruta del plugin, no prueba de que el plugin esté cargado en el proyecto principal. El `project.godot` consultado no contiene una sección `[editor_plugins]` que lo active. Se debe revisar la carpeta de addons y su `.gdignore`, el registro de plugins y la procedencia/licencia antes de integrarlo o retirarlo.

## 5. Configuración de proyecto activo

`juego/project.godot` declara:
- Godot 4.7, Compatibility / GL Compatibility.
- Escena inicial `res://escenas/aviso.tscn`.
- Autoloads explícitos: `Cargador`, `DetectorEntrada`, `ConsolaAdmin`.
- Localización propia es/en/zh_CN.

`Cargador` orquesta escenas, calidad, localización, sonido, registro, partidas, entrada y guardado. Algunas de esas referencias corresponden a clases globales/sistemas del proyecto; no deben confundirse con autoloads duplicados. Para resolver errores hay que comprobar las declaraciones reales `class_name`, scripts registrados y errores del parser en contexto, no inferir duplicación solo por el uso de nombres globales.

## 6. Duplicados y errores de Godot: criterio de diagnóstico

El inventario por basename encuentra coincidencias como `Main.gd`, `camera.gd`, `plugin.gd`, `project.godot`, `README.md`, `LICENSE` y muchos `CMakeLists.txt`. En bibliotecas y demos independientes estas coincidencias son normales. No son evidencia suficiente de colisión de clases o errores del editor.

Causas que sí deben comprobarse:
1. `class_name` duplicado entre scripts escaneados por el mismo proyecto.
2. Autoload con nombre duplicado o script que no existe.
3. Ruta `res://` rota o referencia de escena a script movido.
4. UID duplicado/obsoleto o archivo `.uid` que no acompaña a su script.
5. Plugin activado que referencia recursos ausentes o API incompatible.
6. Código de Godot 3 mezclado en el proyecto 4.7.
7. Scripts C#/Rust o GDExtension sin binarios/configuración para plataforma actual.
8. Errores iniciales que generan cascadas de mensajes secundarios.
9. Pruebas que alteran guardados reales o cargan escenas de demo por error.

## 7. Decisiones de esta pasada

- No se movieron scripts ni escenas.
- No se borró ningún archivo, recurso, addon, proyecto externo ni `.gdignore`.
- No se cambió `project.godot`.
- No se considera que los 11 scripts de raíz sean inútiles; se separaron por familias para estudio.
- La demo de recorte 2D se conserva como referencia recuperable, pendiente de decidir si se porta a una herramienta propia de terreno.
- El plugin voxel queda como candidato de estudio, no como dependencia activa confirmada.
- Los scripts de addons, plugins y proyectos externos conservan su estructura y licencias; no se centralizan dentro de `scripts/`.

## 8. Próximas comprobaciones necesarias

1. Obtener el log completo del cierre de Godot del equipo del PO (Editor/Output, error inicial, stack trace y versión exacta).
2. Ejecutar importación limpia del SHA auditado en un clon/copia aislada; no reutilizar caché anterior.
3. Enumerar todos los `class_name` y autoloads del proyecto activo y sus addons realmente habilitados.
4. Construir el grafo de referencias desde `project.godot`, escena inicial, escenas cargadas dinámicamente, `preload/load`, UID, señales y recursos.
5. Revisar los 56 scripts de `juego/scripts/` como base actual y reconciliarlos con los scripts propios dispersos.
6. Auditar los 54 `ui_widgets/`, 34 `program/`, 15 `tree/`, 12 `ui_components/`, 10 `static_utils/` y otras familias para determinar si son código del juego, módulo externo o herramienta.
7. Preparar un manifiesto por migración: origen, destino, motivo, consumidores, rutas afectadas, funciones preservadas, pruebas y rollback.
8. Migrar un módulo pequeño por vez y ejecutar importación, pruebas y capturas tras cada lote.

**Regla de cierre:** ningún archivo se elimina por estar en la raíz, tener nombre repetido, no estar en la escena inicial o no tener una referencia estática obvia. La eliminación requiere prueba de inutilidad real, procedencia conocida, revisión de dependencias y respaldo recuperable.
