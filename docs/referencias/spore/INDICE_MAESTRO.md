# Índice maestro — Archivo privado de referencias Spore para Ecos del Cosmos

**Repositorio:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`  
**Rama base consultada:** `main`  
**Commit consultado:** `654c775177044faa5a523bb6a4bef4caeb1b66f2`  
**Fecha de corte:** 2026-12-18

## Propósito

Este repositorio conserva el contenido extraído de los paquetes P1 y P2 como material privado de referencia técnica y creativa para Ecos del Cosmos. El material original no se modifica. Las notas de estudio distinguen observaciones verificadas de inferencias y propuestas; el código y los recursos finales del juego serán desarrollados de forma independiente.

## Estado del archivo

- Archivos de referencia presentes en `Spore (Game & Graphics)/`: **49.994**.
- Árbol remoto completo: **no truncado**.
- Blobs adicionales del repositorio: `.gitattributes` y `README.md`.
- Carga local reportada por el PO: **21.366 objetos LFS**, aproximadamente **1,7 GB**, transferidos al 100%.
- Se verificó remotamente un puntero LFS de textura y se leyó un archivo `.prop_t` como texto.
- GitHub indicó que, al superar 20.000 objetos LFS, validó una muestra aleatoria de 10.000. Por ello el registro de carga no equivale a una lectura/verificación individual de todos los objetos.

## Paquetes fuente

| Paquete | Entradas ZIP | Archivos regulares | Bytes descomprimidos | SHA-256 del ZIP |
|---|---:|---:|---:|---|
| P1 | 15.641 | 15.413 | 1.094.948.714 | `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb` |
| P2 | 34.921 | 34.581 | 742.233.044 | `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa` |
| **Total** | **50.562** | **49.994** | **1.837.181.758** | — |

Los ZIP originales no se guardaron como contenedores dentro de este repositorio; se subió su contenido extraído bajo una carpeta común. Los manifiestos fuente separados por P1/P2 deben preservarse como registro de procedencia. El CSV de inventario remoto que acompaña este índice describe la estructura presente en GitHub: su tamaño es el del blob Git (en objetos LFS puede ser el tamaño del puntero), no necesariamente el tamaño del archivo binario original.

## Inventario por extensión

| Extensión | Archivos |
|---|---:|
| `.prop_t` | 11.989 |
| `.pfx` | 9.016 |
| `.png` | 8.851 |
| `.dds` | 5.130 |
| `.rw4` | 4.295 |
| `.gmsh` | 2.422 |
| `.anim_t` | 2.223 |
| `.locale` | 1.955 |
| `.blockdata` | 1.549 |
| `.smt_t` | 429 |
| `.spui` | 397 |
| `.shader` | 230 |
| `.cell_t` | 223 |
| `.vertex_fragment` | 171 |
| `.structure_t` | 169 |
| `.pixel_fragment` | 153 |
| `.shader_builder` | 138 |
| `.cur` | 137 |
| `.cnv_t` | 56 |
| `.loottable_t` | 53 |
| `.trigger` | 52 |
| `.arth_t` | 48 |
| `.crt` | 47 |
| `.mcl` | 43 |
| `.0xf2b924b3` | 26 |

## Carpetas principales por número de archivos

| Carpeta inmediata | Archivos |
|---|---:|
| `animations~` | 10.613 |
| `gameEffects_3~` | 8.896 |
| `editor_rigblock~` | 3.705 |
| `skinPaint_texture~` | 1.574 |
| `part_models_lod1~` | 1.190 |
| `vehicle_rigblock~` | 1.080 |
| `creature_rigblock~` | 985 |
| `skinPaint_script~` | 916 |
| `common~` | 634 |
| `layouts_atlas~` | 603 |
| `graphics_misc_2~` | 578 |
| `graphics_atlas~` | 563 |
| `AssetBrowserGraphics` | 530 |
| `building_rigblock~` | 448 |
| `materials_compiled_states_link~` | 432 |
| `editors_creature~` | 388 |
| `spg_badges~` | 374 |
| `materials_shaders~` | 373 |
| `spacetools~` | 363 |
| `global_ui~` | 348 |
| `materials_shader_fragments~` | 327 |
| `ufoparticons~` | 325 |
| `vehicleparticons~` | 305 |
| `buildingpainticons~` | 290 |
| `ufopainticons~` | 290 |
| `vehicle_editorModel~` | 290 |
| `spacetrading~` | 278 |
| `tool_rigblock~` | 276 |
| `flora_rigblock~` | 247 |
| `vehiclepainticons~` | 236 |
| `achievementImages` | 235 |
| `CreaturePartIcons~` | 229 |
| `buildingparticons~` | 221 |
| `trading~` | 217 |
| `editor_muscles~` | 207 |

## Mapa de estudio

| Área | Rutas de referencia | Objetivo de investigación |
|---|---|---|
| Animación y locomoción | `animations~/` | Ciclos, pistas, eventos, gait, transiciones, deformación por canales. |
| Criaturas y partes modulares | `creature_rigblock~/` | Plantillas, capacidades, simetría, escalas, huesos, LOD y materiales. |
| Editor y rigblocks | `editor_rigblock~/`, `editors_creature~/` | Conectores, geometría de edición, controles, plantillas, selección y previsualización. |
| Pintura y piel | `skinPaint_script~/`, `skinPaint_texture~/` | Capas/mapas, tintes, difusión, relieve y máscaras. |
| Efectos | `gameEffects_3~/` | Emisores, curvas, ciclos de vida, eventos, modos y LOD. |
| Shaders/materiales | `materials_shaders~/`, `materials_shader_fragments~/`, `materials_compiled_states_link~/` | Composición de materiales, iluminación, fragmentos y coste. |
| Interfaz | `layouts_atlas~`, `global_ui~/`, `AssetBrowserGraphics/` | Layouts, atlas, navegación, estados y feedback. |
| Escenarios/objetos | `building_rigblock~/`, `flora_rigblock~/`, `part_models_lod1~/`, `StarterWorlds/` | Piezas modulares, composición, variantes y niveles de detalle. |

## Informes

- [Auditoría del repositorio privado Spore — 29-dic-2026](../../auditorias/AUDITORIA_REPOSITORIO_SPORE_PRIVADO_2026-12-29.md) — cotejo exacto de los manifiestos Game & Graphics (49.994 rutas) y Audio (29.771), estado de PR #4/#5, submódulo, LFS y límites de verificación.

- [Estudio 001 — primera lectura de animación, anatomía, editor, VFX e interfaz](estudios/2026-12-18_ESTUDIO_001_primera_lectura.md)
- [Estudio 002 — muestras visuales de UI, editor de criaturas y mapas de piel](estudios/2026-12-18_ESTUDIO_002_muestras_visuales_UI_editor_y_piel.md)
- [Inventario remoto completo (10 partes, 49.994 rutas)](manifiestos/README_INVENTARIO_REMOTO.md)

## Reglas de estudio y procedencia

1. Registrar la ruta y el hash del objeto consultado cuando sea posible.
2. Diferenciar contenido inspeccionado directamente, patrones observados, hipótesis y propuesta propia.
3. No inferir que un formato binario se entiende por su extensión o nombre.
4. No copiar código ni arte expresivo de Spore al juego. Transferir principios técnicos generales y diseñar soluciones nuevas.
5. Priorizar lotes pequeños y representativos; documentar también lo que no pudo inspeccionarse.
6. No declarar terminadas 010A/010B hasta que exista implementación independiente, revisión, pruebas y aceptación del PO.

## Próximas etapas

1. Completar inventario y procedencia de P1/P2.
2. Profundizar en editor/anatomía y animación.
3. Profundizar en VFX, materiales y UI.
4. Consolidar una especificación visual global 010A y desarrollarla de forma independiente.
5. Una vez aceptada 010A, abordar 010B (organismos, anatomía y editor).

---

## Centralización en el repositorio principal

Este índice y los estudios asociados también se conservan en `docs/referencias/spore/` del repositorio principal. La copia íntegra de originales permanece en el submódulo privado `referencias/spore-archivo/`, fijado al commit `37da35485aece7c86ed9af4385b83730414a808d` de la rama `carga/referencias-spore-p1-p2`.

Consulta primero [README del archivo central](README.md) para las instrucciones de acceso, límites del inventario, procedencia y reglas de derechos. El inventario de diez partes cubre 49.994 rutas de `Spore (Game & Graphics)/`; no cubre por sí solo la familia añadida `Spore Audio/` ni `Player Creations/`, que requieren estudios separados.

## Ampliación de inventario: Spore Audio y Player Creations

El snapshot privado fijado en el submódulo contiene 29.771 archivos en `Spore Audio/` y 1 archivo en `Player Creations/`, además de los 49.994 de `Spore (Game & Graphics)/`. Se generaron cinco manifiestos CSV de audio y [Estudio 003 — inventario y arquitectura de Spore Audio](estudios/2026-12-27_ESTUDIO_003_audio_inventario_y_arquitectura.md). El total de archivos localizado en las tres familias es 79.766. Los primeros diez CSV siguen describiendo únicamente Game & Graphics.

Consulta [README del archivo central](README.md) para el conteo actualizado y las reglas de conservación.

## Correspondencia con la arquitectura actual de Ecos

Se añadió [Estudio 004 — correspondencia entre referencias Spore y sistemas actuales de Ecos](estudios/2026-12-27_ESTUDIO_004_correspondencia_con_sistemas_ecos.md). Identifica sistemas propios ya existentes para genoma, criatura procedural, simulación celular, locomoción y audio; separa las brechas probables (conectores anatómicos tipados, canales/eventos de animación, lip-sync y locomoción contextual avanzada) de capacidades ya implementadas. La regla es ampliar y conectar los módulos existentes antes de crear reemplazos.


## Estudio 005 — comparación ampliada con main

[Estudio 005 — animación, anatomía, VFX, materiales y correspondencia con main](estudios/2026-12-27_ESTUDIO_005_animacion_anatomia_vfx_materiales_y_main.md). Incluye hashes de muestras, recuentos verificados por subárbol, comparación con módulos existentes de Ecos y un protocolo previo a cualquier traducción/fusión. La consulta global de la raíz privada quedó truncada; los árboles separados de Game & Graphics y Audio sí se consultaron completos. El estudio no afirma inspección individual de cada archivo.


[Resumen por familias de Game & Graphics](manifiestos/RESUMEN_FAMILIAS_GAME_GRAPHICS_2026-12-27.csv) — 509 familias inmediatas, 49.994 archivos. [Resumen por familias de Spore Audio](manifiestos/RESUMEN_FAMILIAS_AUDIO_2026-12-27.csv) — 29.771 archivos en cinco grupos inmediatos. Son instrumentos de navegación del inventario; no equivalen a inspección individual.
