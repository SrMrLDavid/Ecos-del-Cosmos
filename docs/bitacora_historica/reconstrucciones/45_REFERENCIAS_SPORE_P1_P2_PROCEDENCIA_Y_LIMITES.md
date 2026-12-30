# Reconstrucción 45 — referencias Spore P1/P2: procedencia, inventario y límites

**Fuente:** Texto pegado.txt, cuarta consolidación (línea 1791), contrastada con el contexto de repositorios conservado en el expediente.  
**Fecha de cotejo:** 29-dic-2026.  
**Naturaleza:** resumen de custodia y trazabilidad histórica; no es una auditoría semántica completa del repositorio privado.  
**Rama:** `archivo/bitacora-maestra-2026-12-28`.

## 1. Separación de repositorios y derechos

La decisión fue mantener dos responsabilidades:

- Repositorio público `SrMrLDavid/Ecos-del-Cosmos`: código original del juego, documentación, investigaciones, decisiones, avances y PR.
- Repositorio privado `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`: archivos de referencia, inventarios, manifiestos, índices y estudios para consulta.

La privacidad del repositorio no elimina derechos de autor. Los archivos originales se conservan como material de referencia privado; no se redistribuyen como contenido propio del juego. Toda reconstrucción para Ecos del Cosmos debe ser independiente, con procedencia y licencia documentadas. No copiar directamente código, modelos, texturas, animaciones, música, sonidos, voces o elementos distintivos protegidos.

## 2. Inventario histórico de P1/P2

| Medida histórica | P1 | P2 | Total / nota |
|---|---:|---:|---|
| Tamaño de ZIP | 492 MB | 343 MB | 835 MB |
| Archivos regulares | 15.413 | 34.581 | 49.994 |
| Entradas ZIP (archivos + directorios) | — | — | 50.562 |
| Directorios | — | — | 568 |
| Bytes descomprimidos | — | — | 1.837.181.758 |

La consolidación indica que ambos ZIP pasaron comprobaciones de integridad y que se calculó SHA-256 individual para cada archivo regular. Se generaron los manifiestos `manifiesto_completo_P1.csv` y `manifiesto_completo_P2.csv`, con rutas, tamaños, CRC32 y SHA-256; sus tamaños indicados eran aproximadamente 2,2 MB y 5,0 MB. El texto aclara que en el momento descrito esos CSV completos y los ZIP contenedores originales todavía no estaban incorporados a GitHub.

## 3. Transferencia posterior al repositorio privado

El historial registra después una carga de los 49.994 archivos extraídos a `ArchivosUtilesDeSporeParaEcosDelCosmos`, no de los dos ZIP contenedores:

- 1,7 GB transferidos mediante Git LFS.
- 21.366 objetos LFS transferidos.
- 50.565 entradas observadas en el árbol remoto en aquel corte, contando carpetas y documentación.
- PR #4 del repositorio privado, «Archivo Spore P1/P2», quedó fusionada tras confirmación del usuario.
- Se abrió un archivo `.rw4.dds` y se confirmó que apuntaba a Git LFS; también se pudo leer el texto de `fire_dance.prop.prop_t`.

La fuente distingue expresamente **22.820 archivos preparados para LFS** de **21.366 objetos LFS transferidos**. Son conteos de fases/conceptos distintos y no deben intercambiarse. Del mismo modo, 50.562 entradas ZIP, 49.994 archivos extraídos y 50.565 entradas del árbol remoto no son cifras contradictorias: miden conjuntos y cortes distintos.

La consolidación también menciona un PR #37 de manifiestos verificables, descrito como borrador/no integrado en el momento de aquella revisión. No se debe confundir con PR #4, que posteriormente integró la carga de archivos extraídos al repositorio privado.

## 4. Qué demuestra y qué no demuestra el inventario

**Demuestra como registro histórico:** que se planificó una biblioteca privada separada, que se informaron verificaciones de ZIP/manifiestos y que se transfirieron archivos extraídos mediante LFS.

**No demuestra por sí solo:**
- que cada uno de los 49.994 archivos haya sido leído o comprendido;
- que todos los recursos binarios puedan descargarse desde la integración actual;
- que cada manifiesto siga presente o tenga el mismo contenido hoy;
- que todos los archivos estén correctamente clasificados por utilidad, licencia y procedencia;
- que una técnica observada en Spore pueda copiarse o trasladarse directamente;
- que los recursos de Spore estén integrados en Ecos del Cosmos.

La auditoría semántica y técnica del repositorio privado sigue siendo una tarea independiente: inventariar por familia, abrir muestras representativas, registrar formato/función, identificar dependencias, separar capacidades generales de contenido protegido, revisar licencia/procedencia y diseñar alternativas originales.

## 5. Relación con la preparación de capacidades de Ecos

La preparación de PR #68 usa el estudio como referencia de problemas y categorías —anatomía, clips, materiales, conectores, simetría, presentación y presupuestos—, pero declara contratos propios y adaptadores hacia sistemas existentes de Ecos. No importa activos ni código propietario de Spore.

La comparación debe seguir el flujo: estudiar una capacidad → identificar el problema técnico → formular requisitos neutrales → crear diseño original → revisar dependencias/licencias → probar de forma aislada → decidir integración. No reproducir formatos o recursos solo porque aparezcan en el archivo privado.

## 6. Pendientes

1. Volver a comprobar el árbol actual del repositorio privado, ramas, PR y disponibilidad de LFS.
2. Verificar si los manifiestos completos P1/P2 están conservados y comparar sus hashes con los ZIP/archivos cuando se disponga de las fuentes.
3. Revisar familias de recursos de forma semántica, no solo por nombre/extensión.
4. Mantener una matriz por familia: utilidad, formato, licencia, procedencia, dependencia, estado de lectura y alternativa original para Ecos.
5. No copiar binarios ni cambiar el repositorio privado sin autorización específica.



## Addendum de verificación viva del repositorio privado — 29-dic-2026

Se consultó el estado actual de `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` mediante sus metadatos, ramas y árbol Git recursivo:

- Repositorio privado, rama principal `main`; tamaño informado por GitHub: 1.811.449 KB.
- `main` contiene 50.565 entradas en el árbol total; bajo `Spore (Game & Graphics)/` hay 50.562 rutas: 49.994 blobs y 568 directorios.
- La PR privada #4 está cerrada/fusionada a `main` desde 18-dic-2026, con 49.994 archivos cambiados.
- La raíz del repositorio tiene `.gitattributes`, `README.md` y `Spore (Game & Graphics)/`. No se observaron las carpetas separadas `originales/`, `manifiestos/`, `estudios/`, `reconstrucciones_independientes/` y `docs/` descritas en el README como estructura prevista; tampoco se localizaron CSV de manifiestos en el árbol actual.
- La PR #37 del repositorio público Ecos del Cosmos es independiente: abierta/draft/sin merge, 2 archivos/2 commits/+154 en el corte; no es el archivo privado ni transporta los 49.994 recursos.

**Alcance:** esta consulta verifica presencia de rutas/blob en el árbol Git y el estado de la PR. No descarga ni decodifica los 49.994 objetos, no revalida CRC32/SHA-256 individual, no certifica todos los objetos LFS ni analiza semánticamente todos los recursos. Las cifras históricas LFS de 22.820 preparados y 21.366 transferidos no se recalcularon.

**Próximo trabajo:** recuperar/regenerar manifiestos a partir de fuentes disponibles, verificar muestras y objetos LFS, y crear un índice de estudios que no altere ni redistribuya activos de terceros.


## Addendum — centralización documental pública y estado del submódulo (29-dic-2026)

La reconstrucción 49 verificó el árbol privado y no encontró allí CSV separados. La consulta posterior de la sexta consolidación muestra dónde quedaron centralizados: el repositorio público Ecos, en docs/referencias/spore/. Su árbol contiene índice y README, estudios 001–005, diez CSV de inventario Game & Graphics (49.994 rutas), cinco CSV de audio (29.771 rutas), README de inventario y dos resúmenes de familias. La ruta referencias/spore-archivo es un submódulo al repositorio privado y no copia los binarios al runtime.

El estado privado sigue siendo: originales bajo Spore (Game & Graphics), PR #4 fusionada; PR #5 de estudios/inventario abierta/draft/no fusionada en el corte consultado (14 archivos, 16 commits, +50.390). Esta PR #5 es una línea adicional y no contradice que el repo público ya tenga estudios/CSV 001–005. Los inventarios son índices de rutas y blobs Git; no equivalen a CRC/SHA verificado de cada objeto LFS ni a lectura semántica individual de los 79.766 elementos referenciados.


## Aclaración precisa de ramas y árbol fijado por el submódulo — 29-dic-2026

La consulta anterior de esta reconstrucción miró la rama main del repositorio privado, donde la carpeta Game & Graphics contiene 49.994 archivos (y 568 directorios). Eso no es el snapshot completo que el repositorio principal del juego fija como submódulo.

El submódulo apunta al commit 37da35485aece7c86ed9af4385b83730414a808d de la rama carga/referencias-spore-p1-p2. Se consultó ese SHA y luego los tres subárboles por separado para evitar el límite de truncamiento del árbol recursivo raíz:

| Carpeta dentro del snapshot fijado | Archivos | Directorios |
|---|---:|---:|
| Spore (Game & Graphics) | 49.994 | 568 |
| Spore Audio | 29.771 | 4 |
| Player Creations | 1 | 0 |
| **Total de archivos** | **79.766** | **572** |

La suma corresponde a blobs/rutas del árbol fijado; no certifica descarga de cada objeto LFS ni hashes CRC/SHA de los bytes finales. El tree recursivo raíz se truncó por tamaño; las consultas separadas de cada subtree sí devolvieron resultados completos y sin truncamiento.

Por tanto, la descripción exacta es:
- Repo privado main/PR #4 fusionada: 49.994 archivos Game & Graphics.
- Rama privada carga/referencias-spore-p1-p2, commit fijado por el submódulo: 49.994 Game & Graphics +29.771 Spore Audio +1 Player Creations.
- Repo público Ecos: manifiestos CSV y estudios 001–005, centralizados bajo docs/referencias/spore/.
- PR privada #5: documentación adicional de estudios/inventario, abierta/draft/no fusionada en el corte; la copia pública centralizada no significa que esa PR privada se fusionara.

El corte inicial de Reconstrucción 49 sigue siendo correcto para main del repositorio privado, pero incompleto si se interpreta como el total del snapshot de referencia. Esta aclaración sustituye cualquier ambigüedad sobre dónde están Audio y Player Creations.
