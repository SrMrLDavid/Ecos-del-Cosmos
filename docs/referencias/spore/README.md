# Archivo central de referencias Spore — Ecos del Cosmos

Este directorio concentra en el repositorio principal los **índices, estudios técnicos y manifiestos de inventario** del archivo Spore, mientras mantiene los archivos originales en el repositorio privado enlazado como submódulo.

## Fuente original preservada

- Repositorio privado: [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos)
- Rama fijada por el submódulo: `carga/referencias-spore-p1-p2`
- Commit fijado: `37da35485aece7c86ed9af4385b83730414a808d`
- Ruta dentro del repositorio principal: `referencias/spore-archivo/`
- El repositorio privado conserva los archivos originales, Git LFS y su estructura. El submódulo no copia esos binarios al repositorio público ni los incorpora al runtime de Godot.

Para obtener también el contenido privado en un clon local (requiere acceso autenticado al repositorio privado):

```bash
git submodule update --init --recursive
```

Al clonar desde cero:

```bash
git clone --recurse-submodules https://github.com/SrMrLDavid/Ecos-del-Cosmos.git
```

## Contenido documental centralizado aquí

- [Auditoría del repositorio privado Spore — 29-dic-2026](../../auditorias/AUDITORIA_REPOSITORIO_SPORE_PRIVADO_2026-12-29.md) — cotejo exacto de los manifiestos Game & Graphics (49.994 rutas) y Audio (29.771), estado de PR #4/#5, submódulo, LFS y límites de verificación.

- [Índice maestro](INDICE_MAESTRO.md)
- [Estudio 001 — animación, anatomía, editor, células y VFX](estudios/2026-12-18_ESTUDIO_001_primera_lectura.md)
- [Estudio 002 — UI, editor de criaturas y mapas de piel](estudios/2026-12-18_ESTUDIO_002_muestras_visuales_UI_editor_y_piel.md)
- [Descripción del inventario remoto](manifiestos/README_INVENTARIO_REMOTO.md)
- Diez CSV de inventario para las 49.994 rutas de `Spore (Game & Graphics)/` y cinco CSV nuevos para las 29.771 rutas de `Spore Audio/`. El inventario combinado suma 79.765 archivos de esas dos familias; `Player Creations/` añade un archivo de configuración.

Los documentos fueron portados desde la rama `study/01-inventario-y-analisis-inicial` del repositorio privado. La PR #5 (`[BORRADOR] Estudios 001–002 e inventario maestro P1/P2`) se mantiene abierta en el repositorio privado; esta centralización documental no la cierra ni la fusiona.

## Alcance exacto del inventario

El índice y los diez CSV describen el árbol `Spore (Game & Graphics)/` con 49.994 archivos. No deben interpretarse como inventario exhaustivo de cada carpeta añadida posteriormente.

En el commit fijado del submódulo también aparecen:
- `Spore Audio/`, con `audio~`, `audio_mouthmap~`, `extra~` y un directorio hexadecimal de recursos.
- `Player Creations/`, que en el árbol consultado contiene `config.properties`.

Estas dos familias quedan localizadas en el archivo central privado, pero requieren manifiestos y estudios propios antes de considerarse auditadas.

## Reglas de conservación, derechos e integración

1. El submódulo privado es el archivo de referencia íntegro; no se modifican sus originales durante el análisis.
2. Este repositorio público contiene documentación, inventarios de rutas y código/reconstrucciones independientes, no copias públicas de modelos, texturas, audio, animaciones, código propietario u otros activos expresivos de Spore.
3. La privacidad del repositorio fuente no equivale a una licencia de redistribución. Cada recurso candidato necesita revisión de derechos y procedencia.
4. Los patrones técnicos generales se pueden estudiar y reconstruir con código y arte originales para Ecos del Cosmos.
5. No se conectará el submódulo a `juego/project.godot`, ni se importará automáticamente desde Godot. Es una biblioteca de consulta fuera del runtime.
6. Los archivos legibles, manifiestos, hashes, observaciones, decisiones y reconstrucciones propias se irán centralizando y actualizando aquí.
7. El inventario remoto refleja blobs Git y punteros LFS según su documentación; no sustituye hashes SHA-256 de cada contenido binario extraído.

## Conteo ampliado verificado al 27-dic-2026

| Familia | Archivos | Estado |
|---|---:|---|
| Spore (Game & Graphics) | 49.994 | 10 CSV + Estudios 001–002 |
| Spore Audio | 29.771 | 5 CSV + Estudio 003 |
| Player Creations | 1 | Configuración localizada; estudio pendiente |
| **Total** | **79.766** | Inventario de rutas Git completo para las tres familias en el commit fijado |

Audio tiene 20.411 archivos `.snr`, 8.848 `.prop_t`, 289 `.pd`, 79 `.pdr`, 65 `.instrument`, entre otros. Los CSV registran tamaño/hash del blob Git; no equivalen a decodificación de los contenidos ni a hashes de los datos de audio subyacentes.

## Próximas áreas de estudio

- Animación, locomoción, gait y eventos sincronizados.
- Anatomía modular, conectores, restricciones, rig, LOD y capacidades biológicas.
- Materiales, mapas de piel, shaders y técnicas de variación.
- VFX, partículas, audio y sincronización contextual.
- UI, navegación, bibliotecas, filtros y editores.
- Audio de Spore: estructura, metadatos y relación entre voz/boca/eventos; sin reutilizar grabaciones protegidas.
- Player Creations: estructura, formatos y metadatos, con revisión de privacidad/derechos antes de incorporar ejemplos.
- Comparación de cada capacidad con el código actual de Ecos para decidir conservar, adaptar, fusionar o crear una implementación independiente.

- [Estudio 004 — correspondencia entre referencias Spore y sistemas actuales de Ecos](estudios/2026-12-27_ESTUDIO_004_correspondencia_con_sistemas_ecos.md): mapa de capacidades ya presentes, brechas probables y prioridades de integración sin duplicar módulos.


## Estudio comparativo ampliado — 27-dic-2026

- [Estudio 005 — animación, anatomía, VFX, materiales y correspondencia con main](estudios/2026-12-27_ESTUDIO_005_animacion_anatomia_vfx_materiales_y_main.md): inspección directa de muestras legibles y árboles completos por subfamilia; compara canales/eventos/gait, rigblocks/conectores, efectos, shaders/materiales y sistemas existentes de Ecos. Distingue evidencia, brechas probables y trabajo pendiente. No modifica el runtime ni implica que los 79.766 archivos hayan sido inspeccionados individualmente.


Inventario de navegación por familias: [Game & Graphics — resumen de 509 familias](manifiestos/RESUMEN_FAMILIAS_GAME_GRAPHICS_2026-12-27.csv) y [Spore Audio — resumen de familias](manifiestos/RESUMEN_FAMILIAS_AUDIO_2026-12-27.csv). Son agregados de rutas/extensiones/tamaño de blob Git, no análisis del contenido binario.


## Reconciliación con la cuarta y sexta consolidación histórica — 29-dic-2026

El archivo de binarios se conserva en el repositorio privado enlazado por submódulo; los manifiestos e informes están centralizados en este repositorio público. No se debe buscar la carpeta de manifiestos necesariamente en la raíz privada.

Inventario central disponible:
- Diez CSV de Game & Graphics: 49.994 rutas.
- Cinco CSV de Spore Audio: 29.771 rutas.
- Un archivo de configuración de Player Creations.
- Estudios 001–005, índice maestro, README y resúmenes de familia.

Los CSV identifican rutas y blobs Git; para LFS el blob es un puntero y no acredita SHA/integridad del contenido binario. Los estudios revisan muestras y familias; no afirman lectura semántica individual de los 79.766 elementos. Véanse Reconstrucciones 45, 49 y 51 del historial.


## Aclaración de rama y árbol del submódulo — 29-dic-2026

No confundir el estado de main del repositorio privado con el snapshot fijado por el submódulo. En la rama main del archivo privado se había verificado Game & Graphics (49.994 archivos). El submódulo del juego fija el commit 37da35485aece7c86ed9af4385b83730414a808d de la rama carga/referencias-spore-p1-p2, cuyo árbol contiene tres subárboles consultados por separado y sin truncamiento:

| Subárbol del commit fijado | Archivos | Directorios |
|---|---:|---:|
| Spore (Game & Graphics) | 49.994 | 568 |
| Spore Audio | 29.771 | 4 |
| Player Creations | 1 | 0 |
| **Total** | **79.766** | **572** |

El árbol recursivo de raíz excede el límite y puede truncarse; para los conteos se consultaron los tres subárboles por SHA individualmente. Los CSV centralizados aquí permiten navegar por rutas y blobs Git; no representan hashes del contenido LFS ni revisión semántica individual. La PR privada #5 de estudios/inventario estaba abierta/draft/no fusionada en el corte, aun cuando la documentación derivada ya se hubiera portado a este repositorio público.
