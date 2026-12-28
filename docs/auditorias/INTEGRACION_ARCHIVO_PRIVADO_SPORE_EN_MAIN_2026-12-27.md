# Integración documental y enlace del archivo privado Spore en Ecos del Cosmos

**Fecha:** 27-dic-2026  
**Repositorio destino:** `SrMrLDavid/Ecos-del-Cosmos`, rama `main`.  
**Repositorio fuente:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` (privado).  
**Fuente de archivos documentales:** rama `study/01-inventario-y-analisis-inicial`, commit `c91aa604ddc97ad4c1378fac1a20650d7c8a7e38`.  
**Snapshot privado enlazado:** rama `carga/referencias-spore-p1-p2`, commit `37da35485aece7c86ed9af4385b83730414a808d`.

## 1. Resultado

Se centralizaron en el repositorio principal los documentos y metadatos de inventario disponibles en la PR privada #5, y se añadió un submódulo que apunta al archivo privado completo. De esta forma el repositorio principal ofrece el índice, estudios y manifiestos; el submódulo mantiene los originales y sus objetos Git LFS sin exponerlos como archivos públicos del juego.

## 2. Archivos documentales portados

Destino: `docs/referencias/spore/`

- `README.md`: explica la arquitectura del archivo central, cómo obtener el submódulo y los límites de derechos/inventario.
- `INDICE_MAESTRO.md`: índice y mapa de categorías; actualizado para apuntar al archivo central.
- `estudios/2026-12-18_ESTUDIO_001_primera_lectura.md`.
- `estudios/2026-12-18_ESTUDIO_002_muestras_visuales_UI_editor_y_piel.md`.
- `manifiestos/README_INVENTARIO_REMOTO.md`.
- `manifiestos/INVENTARIO_REMOTO_parte_01.csv` a `INVENTARIO_REMOTO_parte_10.csv`.

Los CSV se transfirieron como texto de inventario (rutas, extensiones, tamaños de blobs Git, hashes de blobs y clasificación por regla LFS); no son copias de los binarios de Spore. Su alcance declarado son 49.994 rutas de `Spore (Game & Graphics)/` en el snapshot histórico del índice.

## 3. Enlace del archivo original privado

Se añadió `.gitmodules` y un gitlink:

- Ruta: `referencias/spore-archivo/`.
- URL: `https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos.git`.
- Rama de seguimiento: `carga/referencias-spore-p1-p2`.
- Commit fijado: `37da35485aece7c86ed9af4385b83730414a808d`.

El commit fijado contiene las familias `Spore (Game & Graphics)/`, `Spore Audio/` y `Player Creations/`. La inspección de raíz confirma que `Spore Audio/` incluye `audio~`, `audio_mouthmap~`, `extra~` y un directorio hexadecimal; `Player Creations/` muestra `config.properties` en la raíz consultada. Estas dos familias no forman parte de los diez CSV de inventario actuales y quedan pendientes de inventario/estudio específico.

Para recuperar el contenido privado en un clon local se requiere permiso de lectura al repositorio privado y ejecutar:

```bash
git submodule update --init --recursive
```

O clonar el principal con `--recurse-submodules`.

## 4. Límites de derechos y arquitectura

El repositorio principal es público. Por ello no se copiaron al principal modelos, texturas, audio, animaciones, código propietario ni otros activos expresivos de Spore. La privacidad del archivo original no constituye permiso de redistribución pública. El archivo completo permanece privado y consultable por el propietario mediante submódulo autenticado.

La carpeta `referencias/` está fuera de `juego/`; no se configura como recurso del proyecto Godot ni se importa en el runtime. Las capacidades se estudiarán y se reconstruirán con implementaciones y arte originales de Ecos del Cosmos. La revisión de derechos se realizará por recurso antes de cualquier posible uso.

## 5. PR privada #5

La PR #5 `[BORRADOR] Estudios 001–002 e inventario maestro P1/P2` sigue abierta en el repositorio privado. Se portó su contenido documental a `main` del juego, pero no se fusionó ni cerró la PR original, para conservar la trazabilidad y permitir continuar allí el trabajo de estudio.

## 6. Qué falta para considerar integrado el conocimiento

- Revisar los diez CSV como inventario de navegación y agrupar rutas por función.
- Añadir inventario separado de `Spore Audio/` y `Player Creations/`.
- Recuperar y revisar los manifiestos fuente P1/P2 con hashes SHA-256 y tamaños reales, distinguiéndolos del inventario de blobs Git/LFS.
- Ampliar estudios por animación, anatomía/conectores, rig/LOD, materiales, VFX, audio, UI y metadatos.
- Para cada patrón, documentar: archivo/ruta fuente, evidencia inspeccionada, limitaciones, capacidad equivalente en Ecos, brecha, propuesta independiente, licencia/derechos, pruebas y decisión (conservar, adaptar, fusionar o descartar con evidencia).
- Comparar con los scripts y recursos propios antes de crear nuevos módulos, para evitar duplicar capacidades ya existentes.
- No tratar la copia documental ni el submódulo como aceptación de 010A o permiso para iniciar 010B.

## 7. Verificación

Se verificó en GitHub que `main` contiene los diez CSV, los dos estudios, el índice y README bajo `docs/referencias/spore/`, y que `referencias/spore-archivo/` aparece como submódulo apuntando al commit privado fijado. No se descargó ni se verificó localmente cada uno de los 21.366 objetos LFS durante esta operación.

## 8. Ampliación posterior: inventario completo de Spore Audio

La revisión recursiva del árbol del submódulo fijado encontró que `Spore Audio/` contiene 29.771 archivos (29.775 entradas contando 4 directorios), no solo las carpetas raíz visibles en el primer listado. Sus familias principales son `audio~/` (29.485 archivos), `0x061AD433/` (275), `extra~/` (9) y `audio_mouthmap~/` (1), más `config.properties`.

Se generaron cinco CSV de inventario:
- `docs/referencias/spore/manifiestos/INVENTARIO_SPORE_AUDIO_parte_01.csv` a `parte_05.csv`.
- Se registran rutas, extensión, tamaño de blob Git y SHA del blob; no se decodifican archivos de sonido.
- Extensiones principales: 20.411 `.snr`, 8.848 `.prop_t`, 289 `.pd`, 79 `.pdr`, 65 `.instrument`, 41 `.sns`, además de otros formatos.

Se creó [Estudio 003 — inventario y arquitectura de Spore Audio](../referencias/spore/estudios/2026-12-27_ESTUDIO_003_audio_inventario_y_arquitectura.md). Se leyeron muestras de configuración, metadatos de lip-sync, definición de instrumento y patch Pure Data. Esto permite estudiar separación de muestra/instrumento/evento, sincronización expresiva y patrones rítmicos, sin reutilizar audio original.

El árbol `Player Creations/` tiene una entrada: `config.properties`; no se encontró contenido adicional en ese directorio dentro del snapshot fijado.

**Conteo corregido del archivo central:** 49.994 Game & Graphics + 29.771 Spore Audio + 1 Player Creations = **79.766 archivos**. Los diez primeros CSV cubren solo Game & Graphics; los cinco nuevos cubren Spore Audio. El inventario total de tres familias no equivale a inspección individual de cada archivo.


## 9. Segunda ronda comparativa y mapa de familias — 27-dic-2026

Se amplió la comparación con [Estudio 005](../referencias/spore/estudios/2026-12-27_ESTUDIO_005_animacion_anatomia_vfx_materiales_y_main.md), que registra muestras con hash de clips/canales/eventos, gait, rigblocks de criatura y célula, PFX, shader builders, metadatos de comportamiento y terreno, y los módulos actuales equivalentes de Ecos. Se añadieron muestras cruzadas de grasper, helmet, boca celular con referencia de upgrade, segundo gait, caminar y un segundo PFX. El informe distingue datos observados de hipótesis; no interpreta todos los binarios ni declara inspección individual de los 79.766 archivos.

Se generaron dos manifiestos agregados de navegación en `docs/referencias/spore/manifiestos/`:
- `RESUMEN_FAMILIAS_GAME_GRAPHICS_2026-12-27.csv`: 509 familias inmediatas, 49.994 archivos.
- `RESUMEN_FAMILIAS_AUDIO_2026-12-27.csv`: 29.771 archivos distribuidos en cinco grupos inmediatos.

También se verificó la documentación de procedencia de I, Voyager en `juego/3RD_PARTY.md` y `juego/IVOYAGER_ASSETS.md`, y los `.gdignore` que mantienen `src/`, `assets/`, `ui_widgets/` y `program/` como material externo/experimental fuera del runtime activo. Esos contenidos se conservan y requieren revisión de licencia, consumidor y utilidad antes de portarlos.

**Resultado:** el archivo privado y el main tienen un mapa de navegación más detallado y una primera comparación técnica más amplia. No se modificó runtime, no se trasladaron recursos, no se borró contenido y no se fusionaron PR.
