<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_MANIFIESTOS_P1_P2_Y_LFS_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: de0ebd42b290a272330a98539a9b613e9b2b1548. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de manifiestos P1/P2 y Git LFS — repositorio privado Spore

**Fecha:** 2026-12-21  
**Repositorio:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`  
**Rama:** `study/01-inventario-y-analisis-inicial`  
**Head:** `c91aa604ddc97ad4c1378fac1a20650d7c8a7e38`  
**Árbol:** `823aa3adbf33c2c300b26115530c1af1ef7ea130`, `truncated=false`.  
**Método:** lectura de los 10 CSV completos, validación de rutas/SHA/tamaño contra el árbol GitHub, lectura de README/índice/.gitattributes y muestra de un puntero LFS. No se descargaron los 1.8 GB de recursos binarios.

## 1. Verificación de los diez CSV

Los diez manifiestos están presentes en la rama:
`manifiestos/INVENTARIO_REMOTO_parte_01.csv` a `parte_10.csv`.

| Parte | Registros de archivo |
|---|---:|
| 01–09 | 5.000 cada una |
| 10 | 4.994 |
| **Total** | **49.994** |

Validación cruzada de cada fila contra el árbol GitHub completo:
- 49.994 registros;
- 49.994 rutas únicas;
- 0 rutas duplicadas;
- 0 rutas ausentes del árbol;
- 0 discrepancias de Git blob SHA;
- 0 discrepancias de tamaño del blob Git.

El campo `git_blob_sha` de cada fila coincide con el SHA del objeto blob en el árbol y `tamano_blob_git_bytes` coincide con el tamaño informado por GitHub. El inventario es completo para los archivos bajo `Spore (Game & Graphics)/` en el head indicado.

## 2. Diferencia entre main y la rama de estudio

- `main`: `654c775177044faa5a523bb6a4bef4caeb1b66f2`.
- `study/01-inventario-y-analisis-inicial`: `c91aa604ddc97ad4c1378fac1a20650d7c8a7e38`.
- Compare: rama study está 16 commits por delante, 0 detrás; 14 archivos añadidos.
- Los 14 archivos son el índice maestro, dos estudios, diez CSV y su README.
- No hay modificaciones de los recursos originales en la comparación.

Por tanto, la rama study añade documentación/manifiestos sin cambiar los assets del repositorio base. El inventario está versionado en la rama privada study, no en el repositorio público de Ecos del Cosmos ni en main del archivo privado.

## 3. Qué significa la columna LFS

El README define las columnas con precisión:
- ruta;
- extensión;
- tamaño del blob Git;
- Git blob SHA;
- `regla_lfs_por_extension`: si la extensión coincide con una regla de `.gitattributes`.

La comprobación reproduce la regla de `.gitattributes` exactamente:
- 22.820 rutas tienen extensión que coincide con regla LFS;
- 27.174 no coinciden;
- no se encontraron falsos positivos ni falsos negativos frente a la lista de extensiones configuradas.

El campo «sí» **no afirma que se haya verificado individualmente el objeto LFS**; indica regla por extensión.

### Conteo de objetos y duplicados

Entre las 22.820 rutas marcadas LFS:
- hay 21.366 Git blob SHA únicos;
- 1.112 grupos de blobs repetidos;
- 1.454 rutas adicionales reutilizan un blob ya presente.

El índice maestro reporta 21.366 objetos LFS transferidos. El conteo de 21.366 blobs de puntero únicos es consistente con ese número de objetos únicos; no demuestra por sí solo que todos los binarios se descarguen correctamente.

### Muestra directa de puntero

Un archivo `.dds` con tamaño Git de 130 bytes contiene un puntero Git LFS:
- `version https://git-lfs.github.com/spec/v1`;
- `oid sha256:22e7b7fa0627c84b261e8fdd8e29b12b2c469cc121e26433c473b2c2939e9392`;
- `size 21973`.

Esto demuestra por qué el tamaño/blob SHA del CSV no es el tamaño ni SHA-256 del recurso binario original. El SHA-256 original se encuentra dentro del puntero LFS, no en las columnas del CSV.

## 4. Lo que el manifiesto no contiene

- No incluye SHA-256 de cada contenido original.
- Para LFS, el tamaño del CSV es el del puntero Git, no el binario.
- No incluye CRC32 del archivo dentro del ZIP P1/P2.
- No tiene columna de procedencia por paquete (P1 o P2); las 49.994 rutas se enumeran bajo una carpeta común.
- No es manifiesto de la carpeta `Spore Audio`; cubre solo `Spore (Game & Graphics)/`.
- La regla LFS se infiere por extensión y no sustituye la verificación de cada objeto.
- El índice reporta 21.366 objetos LFS transferidos y una validación aleatoria de 10.000 por GitHub cuando se supera 20.000; esto se registra como información del índice, no como verificación independiente de cada descarga.

El índice maestro también conserva los conteos de origen P1/P2: P1 15.413 archivos, P2 34.581; total 49.994. Los ZIP originales no se guardaron como contenedores en el repo privado; se subió su contenido extraído.

## 5. Conclusión y tareas restantes

**Completado:** recuperación y verificación estructural de los 10 CSV en la rama study; las 49.994 filas concuerdan con el árbol GitHub en ruta, blob SHA y tamaño. La rama añade solo 14 documentos/manifiestos, sin cambiar assets.

**Pendiente para una trazabilidad de contenido binario más fuerte:**
1. decidir si conservar manifiestos separados P1/P2 con CRC32/SHA-256 de cada entrada original, para mantener procedencia individual;
2. verificar objetos LFS individualmente solo si una futura necesidad de producción lo exige; no descargar masivamente sin autorización;
3. mantener separado el inventario de audio (AUD-024), que no está cubierto por estos CSV;
4. no mover los CSV al repositorio público del juego ni publicar recursos Spore.

**Estado:** inventario remoto 49.994 rutas validado contra Git tree; integridad individual de todos los binarios LFS no validada.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.93. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
