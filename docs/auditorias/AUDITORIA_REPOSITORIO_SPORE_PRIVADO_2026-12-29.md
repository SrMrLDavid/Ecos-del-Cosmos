# Auditoría del repositorio privado de referencias Spore — 29-dic-2026

**Repositorio auditado:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` (privado).  
**Corte de main privado:** `654c775177044faa5a523bb6a4bef4caeb1b66f2`.  
**Commit P1/P2 fijado por el submódulo:** `37da35485aece7c86ed9af4385b83730414a808d`, rama `carga/referencias-spore-p1-p2`.  
**Naturaleza:** auditoría estructural y de manifiestos, con cotejo de todas las rutas del inventario y muestras de objetos LFS/binarios. No es decodificación de todos los formatos, verificación de todos los objetos LFS ni auditoría legal individual de cada activo.

## 1. Resultado ejecutivo

El archivo privado tiene dos niveles que no deben confundirse:

1. **`main` privado** contiene los 49.994 archivos de `Spore (Game & Graphics)/` y los dos archivos de raíz `.gitattributes` y `README.md`.
2. La rama `carga/referencias-spore-p1-p2`, fijada por el submódulo del repositorio público de Ecos, contiene tres familias: **49.994 Game & Graphics + 29.771 Spore Audio + 1 Player Creations = 79.766 archivos**.

La PR privada #4 importó el árbol Game & Graphics y está fusionada. La PR privada #5 sigue abierta, en borrador y sin fusionar; conserva el índice, los diez CSV de Game & Graphics y los estudios 001–002. En el repositorio público de Ecos ya están centralizados los documentos, los diez CSV de Game & Graphics, cinco CSV de Audio y el Estudio 003.

## 2. Identidad del repositorio, ramas y PR

### Ramas consultadas

| Rama | HEAD | Función observada |
|---|---|---|
| `main` | `654c775177044faa5a523bb6a4bef4caeb1b66f2` | Archivo privado principal; contiene Game & Graphics. |
| `carga/referencias-spore-p1-p2` | `37da35485aece7c86ed9af4385b83730414a808d` | Snapshot conjunto P1/P2 con Game & Graphics, Audio y Player Creations. |
| `study/01-inventario-y-analisis-inicial` | `c91aa604ddc97ad4c1378fac1a20650d7c8a7e38` | Inventario, índice y estudios 001–002; HEAD de PR #5. |
| `setup/git-lfs-extraidos-p1-p2` | `1912106ef4a89c53de04ab5a889c24142b35da48` | Rama de preparación LFS. |
| `setup/git-lfs-referencias-spore` | `ae4b7f2f165270b5a8bdcc7d038c9552479f8bfb` | Preparación de referencias LFS. |
| `Spore-(Game-&-Graphics)` | `82d62f17c9bad78e95fdf98168566b0753208529` | Rama de importación del subconjunto Game & Graphics. |

El árbol recursivo de la rama P1/P2 completa supera el límite de respuesta de la API y aparece truncado cuando se solicita de una sola vez. Para no usar ese resultado truncado como inventario, se consultaron por separado sus tres subárboles; los tres árboles descendientes devolvieron `truncated=false`.

### PR privadas

- [PR #4](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/pull/4): **cerrada y fusionada el 18-dic-2026**. Un commit, 49.994 rutas cambiadas, +3.657.410/-0. Su resultado en `main` es Game & Graphics; no añadió Audio ni Player Creations a la raíz de `main`.
- [PR #5](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/pull/5): **abierta, en borrador y sin fusionar**. Rama `study/01-inventario-y-analisis-inicial`, 16 commits, 14 archivos, +50.390/-0; comparación con main: 16 commits por delante y 0 por detrás. Los 14 archivos son el índice, 10 partes CSV, README de inventario y estudios 001–002. Los documentos centrales y manifiestos también están copiados en el repositorio público de Ecos; esto no cambia el estado de PR #5 en el repo privado.

## 3. Conteo exacto de las tres familias en la rama P1/P2

Los subárboles consultados directamente en el commit `37da35485aece7c86ed9af4385b83730414a808d`:

| Familia | SHA del subárbol | Archivos | Directorios |
|---|---|---:|---:|
| `Spore (Game & Graphics)/` | `eadca021a78940b852ce83cca74d03bcb2a82c76` | 49.994 | 568 |
| `Spore Audio/` | `50cc00dba111d97ffc0f0badb444edbc00d181ea` | 29.771 | 4 |
| `Player Creations/` | `93064159318ed466f411d780d742983e2e0e0f8a` | 1 | 0 |
| **Total** | — | **79.766** | **572** |

### Game & Graphics

Las extensiones de mayor volumen son:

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

### Spore Audio

El inventario exacto contiene:

| Extensión | Archivos |
|---|---:|
| `.snr` | 20.411 |
| `.prop_t` | 8.848 |
| `.pd` | 289 |
| `.pdr` | 79 |
| `.instrument` | 65 |
| `.sns` | 41 |
| `.eapdpixie` | 10 |
| `.mp3` | 8 |
| `.voice` | 7 |
| `.snd` | 6 |
| `.mrk` | 3 |
| `.wav` | 1 |
| `.properties` | 1 |
| **Total** | **29.771** |

El subárbol de Audio suma aproximadamente 1.883,2 MiB en los blobs `.snr` (máximo individual observado en el árbol: 4,83 MiB), 29,27 MiB en MP3 y 4,89 MiB en WAV. Son tamaños de blobs Git; no son una medición de audio decodificado ni del tamaño de una exportación.

### Player Creations

El árbol consultado contiene únicamente `config.properties`. No se afirma que exista una galería de creaciones o un conjunto de modelos de usuario recuperado.

## 4. Manifiestos: cotejo completo de rutas, Git blob SHA y tamaño

### Game & Graphics — diez CSV de PR #5 / rama privada de estudio

Se cotejaron las diez partes `INVENTARIO_REMOTO_parte_01.csv` a `parte_10.csv` contra el subárbol completo de 49.994 blobs:

| Comprobación | Resultado |
|---|---:|
| Filas leídas sin error | 49.994 |
| Rutas únicas | 49.994 |
| Rutas duplicadas | 0 |
| Filas con error de parseo | 0 |
| Rutas del manifiesto ausentes en Git | 0 |
| Rutas de Git ausentes en el manifiesto | 0 |
| Git blob SHA distintos | 0 |
| Tamaños de blob distintos | 0 |

**Resultado:** coincidencia exacta de todas las rutas, SHA de blob Git y tamaños registrados. Esto valida la correspondencia del manifiesto con el árbol Git consultado; no recalcula CRC/SHA-256 de los ZIP P1/P2 ni decodifica los objetos binarios subyacentes.

### Spore Audio — cinco CSV en el repositorio público

Se cotejaron `INVENTARIO_SPORE_AUDIO_parte_01.csv` a `parte_05.csv` del repositorio público contra el subárbol completo de 29.771 archivos:

| Comprobación | Resultado |
|---|---:|
| Filas leídas sin error | 29.771 |
| Rutas únicas | 29.771 |
| Rutas duplicadas | 0 |
| Filas con error de parseo | 0 |
| Rutas del manifiesto ausentes en Git | 0 |
| Rutas de Git ausentes en el manifiesto | 0 |
| Git blob SHA distintos | 0 |
| Tamaños de blob distintos | 0 |

**Resultado:** coincidencia exacta de todas las rutas, SHA de blob Git y tamaños. El manifiesto de Audio tiene cuatro columnas: ruta, extensión, tamaño del blob y SHA del blob. No afirma que se haya decodificado cada archivo SNR.

## 5. Git LFS: Game & Graphics y la brecha de Audio

El `.gitattributes` de la rama P1/P2 incluye reglas LFS para ZIP, DDS, PNG, RW4, GMSH, BLOCKDATA, SPUI, CUR, HKX, VP6, TTF, SMT, EFFDIR, PSD y XLS.

En Game & Graphics:

- 22.820 rutas tienen extensiones cubiertas por esas reglas.
- Esas rutas corresponden a 21.366 Git blobs de puntero únicos; 1.454 rutas comparten contenido con otra ruta.
- Los tamaños de los blobs de puntero consultados están entre 127 y 133 bytes.
- Se validaron muestras de PNG y DDS: GitHub devolvió punteros LFS con formato `version`, `oid sha256` y `size`.
- La cuenta de 21.366 punteros Git únicos coincide con el registro de carga del PO (21.366 objetos LFS). El índice privado informa que GitHub validó una muestra aleatoria de 10.000 por superar 20.000 objetos. **No equivale a validación individual de los 21.366 objetos LFS.**

En Audio:

- `.gitattributes` no declara una regla `*.snr`, `*.mp3` ni `*.wav`.
- Los 20.411 archivos `.snr` aparecen como blobs Git con tamaños reales, no como punteros LFS. Se comprobó un ejemplo `audio~/110-aphilofieth.snr`: GitHub lo devuelve en base64 como contenido binario y `git_lfs_pointer=false`; su tamaño Git es 114.552 bytes.
- Esto deja alrededor de 1.883,2 MiB de SNR en el historial Git normal, además de MP3/WAV sin regla LFS.
- El `.prop_t` sí es texto legible y el README declara que los formatos de definición legibles permanecen como Git normal.

**Hallazgo:** la estrategia LFS cubre de forma explícita varios formatos gráficos de Game & Graphics, pero no los binarios de Audio SNR. No se declara automáticamente como error: requiere una decisión del PO sobre almacenamiento, tamaño del repositorio y política de preservación. No convertir ni reescribir la historia a LFS durante esta auditoría; una migración así requiere plan, backup, revisión del impacto y autorización explícita.

## 6. Submódulo público y separación de repositorios

El repositorio público de Ecos fija el submódulo:

- Ruta: `referencias/spore-archivo/`
- URL privada: `https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos.git`
- Rama declarada en `.gitmodules`: `carga/referencias-spore-p1-p2`
- Commit fijado en el árbol de `main`: `37da35485aece7c86ed9af4385b83730414a808d`

El submódulo no incorpora estos binarios al runtime Godot ni los copia al repositorio público. Solo permite obtener el archivo privado a quien tenga permisos y decida inicializar el submódulo.

El repositorio público ya centraliza:
- Índice maestro y README.
- Diez CSV de Game & Graphics.
- Cinco CSV de Audio.
- Estudios 001–005.

La centralización documental no sustituye el repositorio privado ni constituye permiso para redistribuir los assets de Spore.

## 7. P1/P2 y custodia de los ZIP originales

El índice privado declara:

| Paquete | Entradas ZIP | Archivos regulares | Bytes descomprimidos | SHA-256 declarado del ZIP |
|---|---:|---:|---:|---|
| P1 | 15.641 | 15.413 | 1.094.948.714 | `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb` |
| P2 | 34.921 | 34.581 | 742.233.044 | `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa` |

El README privado indica que los ZIP originales no se almacenaron como contenedores dentro del repositorio: se subió el contenido extraído bajo una carpeta común. Por ello, los SHA-256 de la tabla siguen siendo **valores declarados por el índice fuente**, no hashes recalculados en esta pasada. Los manifiestos actuales describen el árbol de Git y no sustituyen manifiestos originales de ZIP con CRC32/SHA-256 por entrada.

## 8. Derechos, alcance de uso y límites

- El repositorio es privado, pero la privacidad no concede licencias de redistribución.
- No copiar modelos, texturas, audio, animaciones, código propietario ni otros activos expresivos de Spore al juego.
- Estudiar principios técnicos generales y realizar implementaciones propias con código y arte originales.
- Las 29.771 rutas de Audio están inventariadas, no decodificadas ni escuchadas una por una.
- Player Creations contiene un único archivo de configuración; no se ha auditado contenido personal adicional.
- No se revisaron licencias individuales de cada archivo ni derechos de voz/música.
- No se recalculó el SHA-256 de cada objeto binario extraído o del ZIP original; tampoco se validaron individualmente todos los objetos LFS.
- La revisión no cambió el repositorio privado, sus ramas, LFS, el submódulo ni el runtime de Ecos.

## 9. Pendientes concretos

1. Decidir si los 20.411 SNR deben permanecer como blobs Git normales o si se planifica una migración LFS controlada; no reescribir historia sin autorización.
2. Verificar de forma individual el conjunto completo de objetos LFS cuando el mecanismo y permisos lo permitan; mantener separado el muestreo de 10.000 de la afirmación de carga de 21.366.
3. Recuperar/validar los ZIP P1/P2 originales si el PO desea comprobar sus SHA-256 y CRC32 de entradas; no fingir que el árbol extraído equivale al ZIP.
4. Completar estudio técnico del Audio y de Player Creations; el inventario no equivale a decodificación o licencia.
5. Continuar la comparación de familias de Game & Graphics con sistemas de Ecos para decidir qué principios pueden reconstruirse de forma original, sin copiar activos.
6. Mantener PR #5 abierta/en borrador hasta revisión; no fusionar ni modificar main privado por inferencia.

**Estado:** censo estructural y dos manifiestos de rutas validados por SHA de blob/tamaño; LFS verificado solo por punteros y muestra limitada; Audio SNR no cubierto por las reglas LFS actuales; revisión de derechos y decodificación exhaustiva pendientes.

La [Matriz de fronteras entre repositorios](MATRIZ_FRONTERAS_REPOSITORIOS_ECOS_SPORE_CISPPH_2026-12-29.md) conecta estos hallazgos con la separación entre Ecos, Spore privado y C.I.S.P.P.H.; no autoriza ninguna transferencia.
