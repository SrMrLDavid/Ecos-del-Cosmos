<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_REPOSITORIO_SPORE_PR5_ESTUDIOS_Y_LFS_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f4818fc9a146c695516160cc7bc19ded80efe681. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de PR #5, estudios y manifiestos del archivo privado de Spore — 22-dic-2026

**Repositorio examinado:** [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos)  
**PR:** [#5 — Estudios 001–002 e inventario maestro P1/P2](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/pull/5)  
**Rama:** `study/01-inventario-y-analisis-inicial`  
**Base consultada:** `main` en `654c775177044faa5a523bb6a4bef4caeb1b66f2`  
**Método:** lectura de metadatos de PR/ramas, índice maestro, dos estudios y README del manifiesto. No se descargaron ni inspeccionaron los 49.994 recursos uno por uno.

## 1. Estado del repositorio y su historial

El repositorio privado tiene seis ramas:
- `main` — `654c775177044faa5a523bb6a4bef4caeb1b66f2`
- `Spore-(Game-&-Graphics)`
- `carga/referencias-spore-p1-p2`
- `setup/git-lfs-extraidos-p1-p2`
- `setup/git-lfs-referencias-spore`
- `study/01-inventario-y-analisis-inicial`

Se consultaron cinco PR:
- #1: cerrada y fusionada a main; configura Git LFS y README.
- #2: cerrada y fusionada; merge de #1 a main.
- #3: cerrada y fusionada; configura reglas LFS para recursos extraídos.
- #4: cerrada y fusionada a main desde `carga/referencias-spore-p1-p2`; incorpora 49.994 archivos bajo `Spore (Game & Graphics)/`.
- #5: abierta/en borrador, base main, head `study/01-inventario-y-analisis-inicial`, 16 commits y 14 archivos (+50.390/-0). No tiene comentarios ni reviews publicados al corte.

La rama de estudio no está integrada en main. No fusionar PR #5 sin revisión y aprobación del PO.

## 2. Contenido exacto de PR #5

PR #5 contiene:
- `INDICE_MAESTRO.md`: panorama, conteos, mapa de carpetas, reglas y próximas etapas.
- `estudios/2026-12-18_ESTUDIO_001_primera_lectura.md`: muestra técnica de animación, gait, partes anatómicas, rigblocks, plantillas, células, efectos e interfaz.
- `estudios/2026-12-18_ESTUDIO_002_muestras_visuales_UI_editor_y_piel.md`: muestras visuales de AssetBrowserGraphics, editors_creature, CreaturePartIcons, global_ui y nueve mapas DDS de tres piezas.
- `manifiestos/README_INVENTARIO_REMOTO.md` y diez CSV `INVENTARIO_REMOTO_parte_01.csv` a `parte_10.csv`.

El inventario remoto describe 49.994 rutas de GitHub, divididas en diez partes. Las columnas de tamaño y SHA son del blob Git; para LFS pueden describir el puntero, no el contenido binario real.

## 3. Datos de procedencia P1/P2 registrados por el índice

| Paquete | Entradas ZIP | Archivos regulares | Bytes descomprimidos |
|---|---:|---:|---:|
| P1 | 15.641 | 15.413 | 1.094.948.714 |
| P2 | 34.921 | 34.581 | 742.233.044 |
| Total | 50.562 | 49.994 | 1.837.181.758 |

SHA-256 declarados de los ZIP fuente:
- P1: `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb`
- P2: `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa`

El índice dice que los ZIP originales no están guardados como contenedores en el repositorio; se subió el contenido extraído bajo una carpeta común. También registra 21.366 objetos LFS reportados por el PO (~1,7 GB transferidos al 100%), pero GitHub validó una muestra aleatoria de 10.000 por superar 20.000 objetos. Esto no equivale a verificación individual de todos los objetos.

## 4. Resultados de los estudios 001 y 002

### Estudio 001 — lectura técnica por muestras

Se leyeron directamente archivos de animación/gait, propiedades de partes, plantillas de editor, estructuras celulares, efectos y localización. El estudio propone para Ecos separar:
- definición biológica/rasgo;
- geometría, conectores y rig;
- material/pintura;
- animación y locomoción;
- eventos de audio/VFX;
- editor y representación UI.

Señala que la marcha parece configurarse mediante recursos distintos de los clips y que los eventos pueden coordinar sonido/efectos. Son observaciones de muestras, no reconstrucción completa del motor. No se confirmaron unidades de tiempo, todos los campos gait ni la semántica de todos los formatos.

### Estudio 002 — muestras visuales

- AssetBrowserGraphics: 530 PNG; hoja de contacto de 24 muestras.
- editors_creature: 388 PNG; muestra de interfaz.
- CreaturePartIcons: 229 PNG; miniaturas de piezas.
- global_ui: 348 PNG; muestra de botones, paneles, barras e indicadores.
- layouts_atlas_2: 397 archivos SPUI, identificados por nombres, no decodificados por dentro.
- skinPaint_texture: 1.574 DDS; se decodificaron nueve muestras de tres piezas (diffuse/specBump/tintMask).

El estudio visual inspeccionó muestras, no todos los 1.495 PNG de esos cuatro grupos ni todos los DDS/SPUI. No hubo prueba Godot ni de hardware. Las recomendaciones de 010A/010B son propuestas propias; no se reutilizan iconos, texturas, modelos ni código de Spore.

## 5. Diferencia entre estructura prevista y estado real

El README raíz del repositorio describe carpetas previstas `originales/`, `manifiestos/`, `estudios/`, `reconstrucciones_independientes/` y `docs/`. En el corte actual de main solo aparecen `.gitattributes`, `README.md` y `Spore (Game & Graphics)/`. PR #5 añade `INDICE_MAESTRO.md`, `estudios/` y `manifiestos/` en su rama, pero no se ha integrado. No afirmar que `originales/` o `reconstrucciones_independientes/` ya existan.

La rama `carga/referencias-spore-p1-p2` contiene además el árbol Spore Audio; el corte main de la biblioteca no lo incluye. La separación entre main, carga y study debe mantenerse explícita.

## 6. Límites y derechos

- Privacidad no equivale a licencia de reutilización.
- No copiar código, iconos, texturas, modelos, sonidos ni otros activos expresivos de Spore a Ecos.
- Los formatos binarios no se consideran entendidos por su extensión o nombre.
- No declarar los 49.994 recursos inspeccionados individualmente.
- Los manifiestos describen rutas/blob Git; los punteros LFS no son los binarios.
- Los estudios 001/002 son primeras muestras, no un estudio integral ni validación de rendimiento.

**Estado al 22-dic-2026:** PR #5 es una fuente importante de investigación y procedencia, pero permanece abierta/en borrador. Sus estudios/manifiestos están conectados como fuentes pendientes de revisión, no como canon integrado ni autorización para reutilizar activos.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia §14.112. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene el análisis del repositorio privado de referencias.


## 7. Comparación de las seis ramas contra main

Comparación GitHub del árbol actual de cada rama contra main:
- `Spore-(Game-&-Graphics)`: detrás de main por cinco commits; cero commits exclusivos y cero archivos reportados en la comparación. Es una referencia histórica sin contenido único visible en el diff; no borrar automáticamente.
- `setup/git-lfs-extraidos-p1-p2`: detrás de main por tres commits; cero archivos exclusivos en la comparación.
- `setup/git-lfs-referencias-spore`: divergida (un commit adelante y cinco detrás), con cero archivos reportados en el diff. La diferencia parece de historia/merge, no de contenido de archivos en el resultado comparado; conservar hasta reconciliar commits.
- `carga/referencias-spore-p1-p2`: divergida (un commit adelante y uno detrás). La comparación API devuelve 300 archivos, límite de resultados de comparación; no usar ese número como total real. La rama contiene el subárbol Spore Audio (29.771 archivos según inventario previo), que no aparece en main. No declarar audio integrado en main.
- `study/01-inventario-y-analisis-inicial`: 16 commits adelante, cero detrás, 14 archivos exclusivos; corresponde a PR #5 abierta/en borrador.

El resultado refuerza que PR #4 integró Game & Graphics, pero no demuestra que Spore Audio se haya integrado. No eliminar ramas de setup/carga por nombre, por estar detrás o por compartir SHA; preservar hasta completar la reconciliación de historia, árbol y LFS.


## 8. Contenido adicional de la rama carga

El árbol raíz de `carga/referencias-spore-p1-p2` contiene cinco entradas: `.gitattributes`, `Player Creations/`, `README.md`, `Spore (Game & Graphics)/` y `Spore Audio/`. La carpeta `Player Creations/` muestra solo `config.properties` en su nivel inmediato; no inferir que incluya creaciones de jugadores inspeccionadas. `Spore Audio/` muestra cinco subdirectorios en el nivel raíz (`0x061AD433`, `audio_mouthmap~`, `audio~`, `config.properties`, `extra~`). El inventario previo registra 29.771 archivos de audio, pero esta revisión no descargó ni inspeccionó individualmente esos recursos.
