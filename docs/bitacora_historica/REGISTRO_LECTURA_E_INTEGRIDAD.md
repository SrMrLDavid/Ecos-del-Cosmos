# Registro de lectura, cobertura e integridad de la fuente

## Identificación de la fuente

- Nombre recibido: `Texto pegado(2).txt`.
- Archivo fuente leído desde la ubicación de carga facilitada en esta conversación.
- Tamaño bruto: **856.213 bytes**.
- Codificación: UTF-8 válida.
- Texto decodificado: **838.144 caracteres** con finales de línea CRLF.
- Texto con CRLF normalizados a LF: 836.352 caracteres.
- Líneas: 1.793.
- Terminadores de línea: 1.792 CRLF; no se encontraron LF o CR aislados.
- Bytes nulos: 0.
- SHA-256 bruto: `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`.
- Hash SHA-256 del primer bloque duplicado de C.I.S.P.P.H.: `c796df053c14c92d39464aaf4e4f9128ec24bb100cf122925a16fb6937bb096b`.

## Cobertura de lectura

El archivo se recorrió secuencialmente desde el primer carácter hasta el último. Se inspeccionaron los seis consolidados, se recuperaron las ventanas que se habían truncado en vistas intermedias y se comprobó el final del último bloque. No se ha inferido la lectura de adjuntos externos solo por su mención.

Distribución estructural confirmada:

| Rango de líneas | Contenido |
|---|---|
| 1–201 | Contexto y cronología del proyecto C.I.S.P.P.H.; las secciones iniciales de contexto de líneas 3 y 6 son duplicadas |
| 203–1105 | Visión histórica de Ecos del Cosmos y ampliación conceptual fechada el 14-oct-2026 |
| 1106–1787 | Documento maestro histórico de Ecos, versión 1.0, con corte 11-oct-2026; incluye 25 secciones, Entradas 001–010 y estado de entregas |
| 1788 | Consolidación independiente de conversación 1 |
| 1789 | Consolidación independiente de conversación 2 |
| 1790 | Consolidación independiente de conversación 3 |
| 1791 | Consolidación independiente de conversación 4 |
| 1792 | Consolidación independiente de conversación 5 |
| 1793 | Consolidación independiente de conversación 6 |

Extensión de las seis consolidaciones (caracteres decodificados por línea, con CRLF normalizado):

| Parte | Línea | Caracteres |
|---|---:|---:|
| 1 | 1788 | 125.755 |
| 2 | 1789 | 103.548 |
| 3 | 1790 | 108.537 |
| 4 | 1791 | 57.184 |
| 5 | 1792 | 96.051 |
| 6 | 1793 | 87.786 |

Las dos secciones iniciales de C.I.S.P.P.H. en líneas 3 y 6 son idénticas carácter por carácter y tienen 28.350 caracteres cada una. Se conserva la duplicación como dato de origen; para índices y conteos semánticos se cuenta una vez.

## Qué significa «lectura íntegra»

Se ha leído todo el texto del archivo suministrado. Esto no significa que se hayan leído de manera automática todos los archivos externos que el texto cita. El propio documento declara que sus consolidaciones no sustituyen scripts, ZIP ni bitácoras originales. Los recursos mencionados se registran como recuperados, recuperables o sin verificar según la evidencia disponible.

## Transferencia a GitHub

Este expediente y sus documentos derivados se preparan en una rama independiente. El archivo bruto no se ha vuelto a serializar desde la lectura documental porque el lector de archivos puede insertar anotaciones de referencia que no pertenecen a los bytes originales. Para cumplir la regla de conservación, no se publicará una versión modificada como si fuera el original. Se conserva aquí el checksum del archivo entregado y se registra la transferencia bruta a GitHub como pendiente.

## Criterio de cierre

La recuperación de la fuente solo podrá marcarse como archivada en GitHub cuando el blob recuperado tenga:
- los mismos 856.213 bytes;
- el mismo SHA-256;
- 1.793 líneas;
- el mismo número de terminadores CRLF;
- verificación de descarga posterior desde el commit en GitHub.


## Verificación adicional de bytes y decisión de custodia — 28-dic-2026

La fuente original volvió a materializarse desde la Biblioteca del usuario como archivo binario sin conversión: `Texto pegado(2).txt`. Se verificó en el contenedor:
- Tamaño exacto: 856.213 bytes.
- SHA-256: `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`.
- Codificación detectada: UTF-8; 1.792 separadores CRLF, cero LF aislados, cero CR aislados y cero bytes NUL.
- 1.793 líneas; los bytes iniciales/finales corresponden a la fuente descrita en el registro.

**Decisión de custodia:** no subir el archivo bruto mixto al repositorio Ecos del Cosmos. Las líneas 1–201 pertenecen a C.I.S.P.P.H.; la fuente también contiene consolidaciones que mencionan ambos proyectos. Subirlo íntegro al repo del videojuego rompería la separación documental exigida por el PO; subirlo íntegro al repo académico mezclaría la información del videojuego. La fuente exacta se mantiene en la Biblioteca del usuario y en la copia descargable entregada, mientras el repositorio Ecos conserva transcripciones, snapshots, extractos derivados y procedencia. Si el PO desea archivar el bruto en GitHub, primero debe aprobar un repositorio privado neutral o un procedimiento de separación que preserve los bytes originales fuera de los dos proyectos.

No se creó una copia reconstruida ni se alteró el archivo fuente. La verificación SHA-256 confirma la identidad de los bytes materializados en esta sesión.


## Revalidación independiente de la fuente montada en la conversación — 28-dic-2026

En esta sesión se comprobó directamente el archivo binario montado por la conversación. El nombre de montaje visible en el entorno de trabajo fue distinto del nombre de carga consignado arriba, pero el contenido binario coincide exactamente con el checksum registrado: **856.213 bytes**, SHA-256 **`3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`**. La verificación se hizo sobre los bytes del archivo, no sobre texto devuelto por el lector documental.

Se consultaron además las tarjetas Trello AUD-056, AUD-058 y BIT-001: las tres no tienen adjuntos de Trello. Por tanto, no se debe afirmar que los ZIP 009/010 o el HTML editable estén adjuntos a esas tarjetas. La búsqueda de tarjetas sí recupera referencias y descripciones históricas, pero no sustituye los binarios.

La transferencia a GitHub sigue pendiente y no se intentó crear un sustituto textual. Dado que la fuente combina C.I.S.P.P.H. y Ecos del Cosmos, no se incorporará íntegra al repositorio del videojuego ni al académico sin una decisión explícita de custodia del PO. El expediente de Ecos conserva únicamente los derivados y la procedencia, manteniendo la frontera entre proyectos.


## Revalidación de la carga recibida el 29-dic-2026

Se volvió a leer íntegramente el archivo adjunto `Texto pegado.txt` en esta conversación y se verificaron sus bytes directamente. Coincide exactamente con la fuente ya registrada: 856.213 bytes, 838.144 caracteres UTF-8, 1.793 líneas, 1.792 terminadores CRLF y SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`. No constituye una séptima consolidación ni una fuente distinta: contiene las mismas seis consolidaciones y los bloques históricos ya inventariados.

La lectura confirma que el archivo mezcla un bloque académico C.I.S.P.P.H. con material de Ecos del Cosmos. Se mantiene la decisión de custodia: conservar el original bruto en la fuente del usuario y no subirlo íntegro al repositorio del videojuego ni al repositorio académico. El expediente de Ecos contiene únicamente reconstrucciones, extractos pertinentes y trazabilidad. No se crea una copia textual que pretenda sustituir el original.
