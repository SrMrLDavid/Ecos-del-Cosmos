<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/AUDITORIA_RAMA_AUDIO_SPORE_INVENTARIO_Y_LIMITES_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 7c875c3f44fcbfc12a1caf49296c1551089ced2a. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de la rama Spore Audio — inventario y límites de referencia

**Fecha:** 2026-12-21  
**Repositorio privado:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`  
**Rama:** `carga/referencias-spore-p1-p2`  
**Head:** `37da35485aece7c86ed9af4385b83730414a808d`  
**Subárbol Spore Audio:** `50cc00dba111d97ffc0f0badb444edbc00d181ea`, `truncated=false`.  
**Método:** inventario Git de rutas, extensiones, tamaños y hashes de blob; lectura de metadatos de voz `.prop_t`. No se reprodujo ni extrajo audio.

## 1. Verificación del subárbol

El subárbol `Spore Audio/` contiene:
- 29.771 archivos;
- 4 directorios;
- 2.160.711.559 bytes sumados (≈2,06 GiB);
- 29.063 Git blob SHA únicos;
- 708 rutas adicionales que reutilizan blobs ya presentes.

Extensiones:
| Extensión | Archivos |
|---|---:|
| .snr | 20.411 |
| .prop_t | 8.848 |
| .pd | 289 |
| .pdr | 79 |
| .instrument | 65 |
| .sns | 41 |
| .eapdpixie | 10 |
| .mp3 | 8 |
| .voice | 7 |
| .snd | 6 |
| .mrk | 3 |
| .log | 1 |
| .properties | 1 |
| .wav | 1 |
| .0x05bad11c | 1 |

El inventario coincide con el recuento 29.771 que aparece en AUD-024.

## 2. Relación con main y la rama study

- `main` privado: `654c775177044faa5a523bb6a4bef4caeb1b66f2`.
- `carga/referencias-spore-p1-p2`: `37da35485aece7c86ed9af4385b83730414a808d`.
- Ambas ramas tienen el mismo SHA de árbol para `Spore (Game & Graphics)/`: `eadca021a78940b852ce83cca74d03bcb2a82c76`.
- La rama `carga` añade `Spore Audio/` y `Player Creations/`; conserva el mismo `.gitattributes` y README de main.
- La rama `study/01-inventario-y-analisis-inicial` añade los 10 manifiestos/estudios de Game & Graphics, pero no contiene el subárbol Audio.

El README raíz es idéntico al de main y no documenta la presencia del subárbol `Spore Audio` ni `Player Creations`. El audio está archivado en la rama, pero no está indexado por el README raíz.

## 3. Metadatos de voz y límites del contenido

Un archivo `.prop_t` de ejemplo contiene una curva `lipSyncAmplitudes` de 16 muestras con valores temporales/amplitud. Es metadato de sincronización labial, no el audio en sí.

Los archivos `.snr` son los principales contenedores de audio; esta auditoría solo los inventarió por ruta, tamaño y Git blob SHA. No se decodificaron ni escucharon. `.gitattributes` no muestra regla LFS para `.snr`; el contenido se almacena como blob Git normal en esta rama.

Los 29.771 archivos no equivalen a 29.771 sonidos únicos: 708 rutas reutilizan Git blobs, y los `.prop_t`/instrumentos/voice metadata no son grabaciones independientes.

## 4. Qué no se puede concluir

- No se puede evaluar calidad, timbre, naturalidad, variedad, loops, volumen, mezcla ni espacialización sin escuchar los archivos.
- No se pueden copiar, samplear, editar, clonar ni redistribuir los sonidos de Spore en Ecos del Cosmos.
- El inventario no prueba que todos los archivos sean legibles/reproducibles por Spore o herramientas externas.
- El README raíz no informa del audio; se necesita índice documental separado si se requiere investigación.
- No hay manifiesto CSV de Audio en la rama study revisada; el inventario actual se deriva del árbol GitHub.

## 5. Relación con el diseño sonoro original de Ecos

El aprendizaje permitido es funcional/conceptual:
- variedad de vocalizaciones y estados expresivos;
- relación entre eventos de animación y curvas de sincronización labial;
- capas instrumentales, ambientes, transiciones y estados;
- estructura de metadatos para organizar bancos y variantes.

No copiar los nombres internos, bancos, muestras, voces, efectos, composiciones ni curvas exactas. La dirección sonora de Ecos debe ser original, orgánica, contextual y variada; el PO ha pedido evitar pitidos sintéticos repetitivos y sonidos genéricos.

Los siete OGG de Ecos del Cosmos requieren escucha independiente del PO. La auditoría estática de la rama Spore no los valida ni sustituye esa escucha.

## 6. Recomendaciones

1. Mantener esta rama privada y separada del repositorio del juego.
2. Añadir, si el PO lo aprueba, un índice de inventario de audio con rutas/extensiones/tamaños/hashes, sin subir los archivos a Ecos.
3. Mantener por separado metadatos `.prop_t` y audio binario `.snr`.
4. No inferir sonido audible a partir del nombre o de una curva de lip-sync.
5. Documentar las consultas/funciones estudiadas y convertirlas en especificaciones de sonido originales.
6. Escuchar y aprobar los OGG propios de Ecos en un flujo aparte; no usar audio Spore como sustituto ni como sample.

**Estado:** recuento y estructura de Spore Audio confirmados; análisis auditivo y de reproducción no realizado. Ningún recurso fue copiado ni modificado.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.94. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
