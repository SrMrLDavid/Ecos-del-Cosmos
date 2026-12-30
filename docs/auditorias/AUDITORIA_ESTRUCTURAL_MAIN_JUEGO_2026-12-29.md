# Auditoría estructural de main/juego — 29-dic-2026

**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`  
**Rama auditada:** `main`  
**Commit auditado:** `a09e6102446679c040c282407b2ab6171a47163c`  
**Tipo:** primera pasada estática de estructura, flujo de arranque, recursos de escena, datos, cuarentena y CI.  
**Estado:** parcial; no equivale a una auditoría línea por línea de los 596 GDScript, los 592 TSCN ni a una prueba física del PO.

## 1. Resumen ejecutivo

El proyecto Godot activo está correctamente identificado por `juego/project.godot`: Ecos del Cosmos, Godot 4.7 Compatibility, resolución de diseño 1280×720 y escena inicial `res://escenas/aviso.tscn`. El flujo principal observado es:

```mermaid
flowchart LR
  A["aviso.tscn"] --> B["menu.tscn"]
  B -->|Nueva partida| C["inicio.tscn"]
  C --> D["origen.tscn"]
  B -->|Continuar| D
  D --> E["Protocélula jugable"]
  F["juego.tscn / mundo_jugable.gd"] -. "escena existente, fuera de Etapas.LISTA" .-> G["Superficie / Entrada 003"]
```

La configuración principal y el recorrido básico son coherentes con ORIGIN 001. Sin embargo, `juego/` no es una carpeta homogénea del juego: contiene el proyecto activo junto con carpetas de proyectos externos, demos, librerías y prototipos heredados. Los `.gdignore` reducen el escaneo del proyecto Godot, pero no eliminan esos contenidos del repositorio ni garantizan que queden fuera de todos los paquetes fuente.

## 2. Inventario estructural del árbol

El árbol recursivo de GitHub para main fue completo y no truncado:

| Métrica | Resultado |
|---|---:|
| Entradas totales del repositorio | 14.417 |
| Entradas bajo `juego/` | 14.205 |
| Archivos (blobs) bajo `juego/` | 13.357 |
| Scripts GDScript | 596 |
| Escenas TSCN | 592 |
| JSON | 66 |
| Marcadores `.gdignore` | 44 |

Los conteos incluyen proyectos externos, pruebas, recursos, código y documentación. No deben interpretarse como cantidad de funciones activas de Ecos.

### Directorios de mayor volumen

| Directorio | Archivos |
|---|---:|
| `src/` | 4.013 |
| `assets/` | 3.174 |
| `third_party/` | 1.462 |
| `addons/` | 595 |
| `doc/` | 330 |
| `shaders/` | 257 |
| `EquipoSinNombre/` | 248 |
| `godot-cpp/` | 186 |
| `ui_widgets/` | 161 |
| `editor/` | 137 |
| `samples/` | 131 |
| `thirdparty/` | 100 |

Estas carpetas necesitan tratamiento por procedencia, licencia, dependencia y destino; el volumen por sí solo no justifica eliminarlas.

### Distribución de GDScript por ubicación y cuarentena

El árbol tiene 596 archivos GDScript. Aplicando las 44 carpetas .gdignore a sus subárboles:

| Ubicación / estado | GDScript | Lectura |
|---|---:|---|
| Bajo carpetas con .gdignore | 403 | Material en cuarentena; no se borra ni activa por este conteo. |
| juego/scripts/ | 56 | Carpeta canónica del código propio del proyecto; requiere auditoría módulo a módulo. |
| juego/pruebas/ | 44 | Suite, capturadores, envoltorio, exportador y demos; ver matriz de pruebas actualizada. |
| Fuera de scripts/ y pruebas/, y fuera de cuarentena | 93 | Código elegible que todavía requiere clasificación por procedencia, consumidor, clase global, UID y fase destino. |

Los 93 archivos se concentran principalmente en tree/ (15), ui_components/ (12), raíz (11), static_utils/ (10), ui/ (10), Utilities/ (6), singletons/ (6), program_components/ (5), init/ (4), tree_components/ (4), Nodes/ (3), character/ (3), waypoints/ (2), double_clip/ (1) y util/ (1). Esta distribución no identifica automáticamente al propietario de cada archivo. El documento 3RD_PARTY.md confirma procedencia I, Voyager para parte del contenido, y los archivos Main/Nodes/Utilities incluyen material de prototipos Voxel; los demás deben cotejarse individualmente.

**Hallazgo de ARQ-001:** antes de mover scripts a juego/scripts/, primero se necesita un mapa archivo→procedencia/licencia→class_name/UID→consumidor→destino de fase. Mover los 93 de forma masiva podría romper proyectos de referencia o integrar accidentalmente material ajeno. El objetivo no es que todo el código de terceros termine en scripts/, sino que todo código propio útil tenga una ubicación y contrato claros, mientras las referencias continúan aisladas.


## 3. Alcance de los 44 .gdignore

Aplicando cada marcador a su subárbol, el conteo actual es:

- **11.593 archivos bajo carpetas ignoradas**.
- **1.764 archivos fuera de esas carpetas**.

El corte histórico anterior registraba 11.620 excluidos y 1.722 elegibles. La diferencia actual es de 27 archivos menos en cuarentena y 42 más elegibles. Debe reconciliarse qué archivos/cambios explican esa variación antes de hacer nuevas limpiezas.

Las carpetas activas `scripts/`, `escenas/`, `pruebas/`, `datos/` y `localizacion/` no están debajo de los marcadores examinados.

**Límite:** estos conteos miden estructura del árbol y alcance de los marcadores. No miden tamaño de descarga, RAM, VRAM, CPU, FPS ni coste de importación.

El recálculo sumando tamaños de blobs de ese mismo árbol arroja:
- Bajo carpetas ignoradas: 254.661.547 bytes = 254,66 MB decimales = 242,86 MiB.
- Fuera de esas carpetas: 59.432.333 bytes = 59,43 MB decimales = 56,68 MiB.
- Total bajo juego/: 314.093.880 bytes = 314,09 MB decimales = 299,54 MiB.

La suma de tamaños de blobs no es el tamaño del clon, de la descarga Git ni de una importación Godot. Frente al corte histórico 11.620/1.722, el total actual suma 15 archivos más; 27 menos quedan dentro de carpetas ignoradas y 42 más fuera. No se ha realizado todavía un diff path-by-path de todos los archivos que explican esa variación.

Se inspeccionaron ocho marcadores representativos: los de src, assets, addons, EquipoSinNombre y editor declaran explícitamente que su contenido se conserva como referencia, no pertenece al runtime activo y no debe borrarse sin revisar procedencia/licencia/dependencias. El de sounds documenta que esa biblioteca de demos no tiene referencias en scripts/escenas/datos de sonido del runtime y también debe conservarse para estudio/adaptación. Los marcadores vacíos de third_party y godot-cpp no aportan esa explicación textual, por lo que su clasificación depende del inventario de procedencia.

## 4. Configuración y escenas del proyecto activo

`juego/project.godot` (blob `7c031118830867d2192503148fdb5b93d2113bc0`) establece:

- Nombre: Ecos del Cosmos; versión `origin-001-prototype`.
- Motor objetivo Godot 4.7 / GL Compatibility.
- Escena inicial `res://escenas/aviso.tscn`.
- Autoloads: `Cargador`, `DetectorEntrada`, `ConsolaAdmin`.
- Fallback de idioma español; traducciones español, inglés y chino simplificado. La carpeta versionada solo contiene la fuente `localizacion/ecos_del_cosmos.csv`; los recursos `.translation` configurados se generan mediante la importación de Godot y no aparecen como archivos binarios sueltos en el árbol Git. El run 52376352157 completó el paso de importación y `prueba_localizacion.gd` verificó es/en/zh_CN sin fallos; por tanto, esas rutas no se clasifican como archivos perdidos.
- Viewport de diseño 1280×720 y renderer Compatibility.

Las 11 escenas bajo `juego/escenas/` se inspeccionaron para sus referencias de script principales. **11/11 rutas de script existen** en el mismo árbol main: aviso, carga, inicio, juego, laboratorio de rendimiento, laboratorio de materiales, menú, origen, planeta-lab y vitrinas. Esto es una verificación de las referencias directas de script de esas escenas, no de todos los recursos anidados que pueden cargarse durante ejecución.

### Tabla de etapas

`juego/scripts/nucleo/etapas.gd` registra seis escalones:

| Etapa | Estado actual en la tabla |
|---|---|
| Protocélula | Jugable — `res://escenas/origen.tscn` |
| Procariota | Planeada |
| Eucariota | Planeada |
| Colonia multicelular | Planeada |
| Animal pequeño | Planeada |
| Criatura | Planeada |

La escena `juego/escenas/juego.tscn` y `scripts/etapas/superficie/mundo_jugable.gd` existen; el script se describe como Entrada 003. Pero la superficie no aparece como etapa de `Etapas.LISTA`, y el menú/Continuar consultan ese registro. **Conclusión provisional:** la escena de superficie existe en el árbol, pero no forma parte del recorrido estándar de etapas definido por la tabla actual. No se marca como perdida ni se propone borrarla; requiere reconciliar su destino con el plan vigente.

## 5. Datos y contratos JSON

Hay diez catálogos en `juego/datos/`:

`calidad.json`, `controles.json`, `escalas.json`, `habitats.json`, `locomocion.json`, `microbios.json`, `partes.json`, `perfiles_hdri.json`, `perfiles_planetarios_genesis.json`, `sonidos.json`.

La clase `Datos` declara ocho esquemas para el validador genérico. Los otros dos no están declarados ahí, pero **sí tienen consumidores**:

- `microbios.json`: `SimCelula` entrega `Datos.catalogo("microbios")` al autómata `Microbios`.
- `sonidos.json`: `Sonido` carga secciones mediante `Datos.seccion("sonidos", sec)`.

Por tanto, no están huérfanos ni sin usar. La brecha es que sus contratos no pasan por `Datos.validar_todo()` como los otros ocho. Debe evaluarse un esquema/validador dedicado con pruebas, sin asumir que basta con añadirlos a ciegas al esquema actual.

## 6. Carpetas y archivos externos o históricos dentro de juego/

La documentación de procedencia existente está en [INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md](../INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md), [juego/3RD_PARTY.md](../../juego/3RD_PARTY.md) y `juego/AGENTS.md`.

Este pase confirmó ejemplos concretos de raíces que no forman parte del arranque activo:

- `juego/Cargo.toml`: OpenSpore/Bevy 0.20, paquete `openspore`, GPL-3.0-or-later y descripción que requiere assets originales de Spore.
- `juego/Main.gd` + `juego/Main.tscn`: prototipo de terreno destructible en sintaxis de Godot 3; no es la escena principal seleccionada por `project.godot`.
- `juego/package.json`: proyecto Three.js `three-voxel-destruction`.
- `juego/README.txt` y `plugin.cfg`: documentación y descriptor del addon Voxel Destruction de Terabase Studios.
- `juego/3RD_PARTY.md`: reconoce expresamente que procede de I, Voyager, no de Ecos.

Los archivos anteriores están en la raíz y no bajo un directorio con `.gdignore`. No se ha demostrado que se carguen desde el flujo principal; su presencia debe tratarse como material de referencia/proyecto separado. No borrarlos sin revisión y autorización.

### Otras pilas de proyecto coexistentes

La raíz de juego/ también tiene otros manifiestos de construcción que no corresponden a la entrada principal configurada por project.godot:

- **Thrive/.NET:** ECOS.sln incluye proyectos llamados Thrive, ThirdParty, ScriptsBase, SharedBase, DevCenterCommunication, ThriveTest y otros. ECOS.csproj usa Godot.NET.Sdk 4.8.0 y target net11.0. Esto no forma parte del arranque GDScript/Compatibility 4.7.2 y requiere clasificar su procedencia/fase antes de usarlo.
- **OpenSpore/Bevy:** Cargo.toml describe openspore 0.75.0, Bevy 0.20, licencia GPL-3.0-or-later y requisito de assets originales de Spore.
- **Three/Vite/WebGPU:** package.json se identifica como three-voxel-destruction, con Three.js, Vite y WebGPU; vite.config.ts construye index.html, sky-lab.html y particles-lab.html.
- **C/C++/GDExtension:** CMakeLists.txt declara project(box3d); también existen CMakePresets.json, SConstruct, SCsub, register_types.cpp/h y el submódulo godot-cpp. juego/.gitmodules fija godot-cpp a la rama 4.3, mientras el proyecto activo es Godot 4.7.2; el directorio godot-cpp está bajo .gdignore. Si se retoma una extensión nativa, debe revisarse esa versión de binding antes.
- **Prototipos Python/HTML y otras herramientas:** SPH-3D.py, scripts web, demos y archivos de build coexisten en el mismo directorio.

El archivo juego/README.md presenta la carpeta como proyecto Godot activo, lo cual es correcto para project.godot, pero no documenta por completo estas otras pilas. Hace falta un manifiesto raíz que indique qué proyecto es activo, cuáles son referencias/experimentos, su licencia, sus comandos y si el empaquetador 010A debe incluirlos. No se cambia ni borra ninguno en esta auditoría.

### Scripts GDScript fuera de la estructura canónica

De los 596 scripts, 403 están bajo carpetas .gdignore, 56 en juego/scripts/, 44 en juego/pruebas/ y 93 en otras ubicaciones elegibles. Estos últimos incluyen archivos en tree/, ui_components/, static_utils/, ui/, Utilities/, singletons/, program_components/, init/, tree_components/, Nodes/, character/, waypoints/ y archivos de raíz. Algunos están relacionados con proyectos externos/prototipos; no se ha demostrado todavía la procedencia y el consumidor de cada uno. Deben clasificarse antes de moverlos o declararlos huérfanos.

## 7. Workflow y pruebas automatizadas

El workflow raíz `.github/workflows/ecos-godot-validation.yml` (Godot 4.7.2) se inspeccionó y su última ejecución principal consultada fue:

- Run: [52376352157](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52376352157)
- SHA: `a09e6102446679c040c282407b2ab6171a47163c`
- Resultado: **success**.

Los pasos completados incluyeron importación de recursos y traducciones, pruebas de cinemática/idioma/entrada, smoke test, capturas Compatibility, revisión visual automatizada de 50 imágenes, empaquetado fuente, validación ZIP/SHA, reimportación del paquete y pruebas adicionales de arquitectura, supervivencia, recursos, Admin, jugabilidad y cinemática.

### Límites de ese resultado

- La prueba de audio usa `--audio-driver Dummy`. Acredita el arnés y mediciones automatizadas, no que una persona haya escuchado y aprobado la mezcla.
- Capturas en renderer software/CI no acreditan FPS, RAM ni comportamiento en el PC Radeon del PO o el Moto G54.
- CI valida ese SHA y ese entorno; no prueba todos los dispositivos/plataformas ni constituye aceptación del PO.
- La aceptación física/auditiva de 010A sigue pendiente.

### Cruce con la matriz de pruebas y la matriz funcional

La [Matriz de cobertura de pruebas de main](../MATRIZ_COBERTURA_PRUEBAS_MAIN.md) se actualizó al corte `a09e610`: en `juego/pruebas/` hay 32 pruebas `prueba_*.gd` (28 ejecutadas directamente como `SceneTree` y cuatro `Node` mediante el envoltorio), ocho capturadores, un exportador, dos demos de vitrina y un envoltorio; 44 GDScript en total. La [Matriz de integración funcional](../MATRIZ_INTEGRACION_FUNCIONAL_MAIN_010A_REFERENCIAS.md) aclara que `prueba_jugable.gd` está en CI como regresión del prototipo, aunque la etapa de superficie sigue fuera de `Etapas.LISTA`.

## 8. Riesgo de alcance en el ZIP fuente 010A

El workflow construye el ZIP caminando por todo `juego/`, omitiendo directorios con `.gdignore`, `.godot`, `capturas`, archivos `.gdignore` y MP3 excluidos. No usa una lista positiva de rutas del proyecto activo.

Por la regla del empaquetador, archivos de raíz que no estén dentro de una carpeta ignorada —como `Cargo.toml`, `Cargo.lock`, `ECOS.csproj`, `ECOS.sln`, `CMakeLists.txt`, `CMakePresets.json`, `SConstruct`, `SCsub`, `Main.gd`, `Main.tscn`, `package.json`, `pnpm-lock.yaml`, `vite.config.ts`, `index.html`, `README.txt`, `plugin.cfg`, `register_types.cpp` y `register_types.h`— **son candidatos a entrar al ZIP**. El código del workflow los escribiría salvo que otra exclusión los cubra. En esta pasada no se descargó ni abrió el artefacto ZIP para confirmar su contenido binario, por lo que se registra como riesgo de empaquetado derivado del script, no como verificación directa del ZIP publicado.

**Recomendación:** revisar una allowlist/denylist explícita para el paquete 010A, mantener intactos los archivos de referencia en GitHub y volver a importar/probar el paquete resultante. No eliminar ni mover archivos durante esta auditoría.

## 9. Hallazgos, clasificación y siguientes verificaciones

| ID | Hallazgo | Estado | Siguiente comprobación |
|---|---|---|---|
| J-01 | Main project config y escena inicial apuntan a Ecos del Cosmos / Godot 4.7.2 Compatibility. | Confirmado por árbol y config | Mantener en QA de importación. |
| J-02 | Referencias directas a scripts de las 11 escenas de `juego/escenas/` resuelven. | 11/11 verificadas | Revisar cargas dinámicas, recursos y escenas de carpetas auxiliares. |
| J-03 | Solo Protocélula está declarada jugable en Etapas. | Confirmado en Etapas.LISTA | Reconciliar mundo de superficie/Entrada 003 con hoja de ruta actual. |
| J-04 | Diez JSON; microbios y sonidos tienen consumidores, pero no esquema genérico. | Confirmado estáticamente | Definir y probar validadores de catálogo separados. |
| J-05 | 44 `.gdignore`; 11.593 blobs excluidos y 1.764 elegibles; 403 GDScript en cuarentena. | Conteo estructural | Reconciliar el delta con el corte anterior y auditar carpetas por licencia/destino. |
| J-06 | 93 GDScript elegibles están fuera de scripts/ y pruebas/; incluye familias de terceros/prototipos y archivos aún sin clasificación. | Conteo de ruta; procedencia parcial | Asignar propietario, licencia, class_name/UID, consumidor y destino antes de mover. |
| J-07 | CI main run 52376352157 pasó en el SHA auditado. | Confirmado | No sustituye pruebas físicas, auditivas ni aceptación. |
| J-08 | ZIP puede incluir archivos raíz externos por su caminata amplia. | Riesgo inferido del script | Inspeccionar artefacto real y corregir el empaquetador en una tarea autorizada. |
| J-09 | Coexisten Thrive/.NET, OpenSpore/Bevy, Three/Vite, builds C/C++ y prototipos dentro de juego/. | Confirmado por manifiestos/soluciones raíz; pertenencia de cada archivo aún por clasificar | Mantenerlos separados del runtime principal y crear mapa de propiedad/licencia/dependencias; no borrar ni integrar en bloque. |

### Fuera del alcance de esta primera pasada

- Lectura y revisión semántica completa de los 596 GDScript y 592 TSCN.
- Grafo exhaustivo de todos los `preload/load/ResourceLoader`, consumidores y señales.
- Parseo/ejecución de los proyectos externos, addons, C#, C++, Rust y código nativo.
- Auditoría por archivo de licencias, copyrights, procedencia y compatibilidad de los miles de recursos.
- Benchmark reproducible CPU/GPU/RAM/VRAM/FPS y pruebas en dispositivos físicos.
- Validación del ZIP real descargando su artefacto, así como revisión de SHA/manifiestos de recursos LFS.
- Aceptación manual de 010A.

**Resultado:** la estructura activa y sus rutas principales se identificaron, se confirmaron puntos de integración y se detectaron riesgos de empaquetado y de registro de etapas. La auditoría integral de `main/juego` permanece **EN CURSO**. No se modificó main, runtime, guardados ni recursos externos.



## 10. Procedencia de los GDScript elegibles — muestreo dirigido

Se inspeccionaron cabeceras y referencias de archivos representativos de las familias fuera de scripts/ y pruebas/. No se asumió propiedad por el nombre de directorio.

### Evidencia de I, Voyager

Los siguientes archivos contienen una cabecera explícita “This file is part of I, Voyager”, copyright 2019–2026 Charlie Whitfield, marca registrada I, Voyager y licencia Apache-2.0:

- `tree/body.gd`, `tree/universe_template.gd`, `tree/world_environment.gd`, `tree/camera.gd`.
- `ui_components/framing.gd`, `ui_components/view.gd`, `ui_components/grid_column_group.gd`.
- `static_utils/math.gd`, `static_utils/photometry.gd`, `static_utils/tree.gd`.
- `ui/world_controller.gd`, `ui/options_popup.gd`.
- `singletons/astronomy.gd`, `singletons/core_initializer.gd`.
- `init/asset_preloader.gd`, `init/language_manager.gd`, `init/resource_initializer.gd`, `init/table_initializer.gd`.
- `program_components/body_2d_capturer.gd`, `body_2d_icon_saver.gd`, `cache_handler.gd`, `fragment_id_compositor_effect.gd`, `state_auxiliary.gd`.

Estas muestras demuestran la procedencia de esos archivos concretos y hacen muy probable que las carpetas/familias citadas formen parte del código de I, Voyager. La revisión completa de todas las cabeceras y posibles modificaciones locales sigue pendiente. No moverlos a juego/scripts/ ni eliminar sus cabeceras/atribuciones; evaluar la reutilización bajo su licencia, con separación de adaptadores y dependencias.

### Evidencia de Voxel Destruction

- `Nodes/voxel_damager.gd`, `Nodes/voxel_marker.gd`, `Nodes/voxel_object.gd` declaran las clases `VoxelDamager`, `VoxelMarker`, `VoxelObject`.
- `voxel_destruction.gd` es un `EditorPlugin` llamado `VoxelDestructionGodot`; registra el importador, los custom types y `voxel_server.gd`.
- `vox_importer.gd` declara `VoxImporter`; `voxel_server.gd` declara el singleton del plugin; `voxel_debug_info.gd` referencia el collision scanner.
- `Utilities/gdextention_setup.gd`, `progress_window.gd`, `selectable_gizmo.gd` y `vo_utils.gd` referencian explícitamente `VoxelDestructionGodot`, `VoxelObject` o rutas `addons/VoxelDestruction`.

Este bloque es infraestructura de un plugin/prototipo separado. Su código y carpetas relativas no deben mezclarse con la lógica propia de Ecos. Debe conservarse y mantenerse aislado hasta decisión explícita de portado o sustitución original.

### Grupos aún sin procedencia concluyente

`character/`, `waypoints/`, `double_clip/`, `util/`, `binding.gd`, `settings.gd`, `collision_layers.gd`, `editor_settings_description.gd` y algunos scripts de raíz todavía requieren un rastreo de origen/autor/licencia y de consumidores. Por ejemplo, `character_controller.gd` depende de `solar_system/stellar_body.gd`, `ship/ship.gd`, `waypoints/waypoint.gd` y un addon de Zylann; eso demuestra que pertenece a una familia experimental de espacio/jugador, no demuestra que la clase sea runtime activo de Ecos. `Main.gd`, `Quadrant.gd` y `ColPol.gd` son el prototipo de terreno 2D/Godot 3 descrito en la carpeta raíz. No clasificarlos todos como propios o externos sin revisar sus ancestros, commits y documentación.

**Decisión de ARQ-001:** la centralización de GDScript propio no se ejecutará todavía. Primero se cierra el inventario de procedencia y consumo de estos 93 scripts elegibles; los elementos confirmados como terceros/plug-ins permanecen aislados y los de origen dudoso se conservan intactos.

