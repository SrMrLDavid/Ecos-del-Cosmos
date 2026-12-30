# Recuperación pendiente y grafo documental

## Modelo de red y navegación

El inventario de este documento se interpreta mediante el [Grafo micelial documental](GRAFO_MICELIAL_DOCUMENTAL.md): un modelo de múltiples raíces y conexiones cruzadas entre fuentes, snapshots, temas, decisiones, repositorios, runtime, evidencia y tareas. Para localizar una materia concreta, usar también la [Reconstrucción 53 — índice granular](reconstrucciones/53_INDICE_GRANULAR_COBERTURA_TEMAS_FUENTE_Y_DESTINOS.md); para evaluar autoridad, contradicciones y pendientes, consultar la [Reconstrucción 52 — matriz transversal](reconstrucciones/52_MATRIZ_TRANSVERSAL_COBERTURA_AUTORIDAD_CONTRADICCIONES_Y_PENDIENTES.md).

## Fuentes ya localizadas

| Fuente | Ubicación / identificador | Estado en la revisión |
|---|---|---|
| Fuente primaria aportada el 28-dic | Adjunto original; SHA-256 registrado en el registro de lectura | Leída completa; copia bruta exacta aún no replicada a GitHub |
| Registro maestro 001–023, versión 1.6 | `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt` | Existe en main; debe compararse semánticamente con versiones 1.0 y seis consolidaciones |
| Concepto completo histórico | `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt` y `Ecos_del_Cosmos_concepto_completo.txt` | Variantes históricas; verificar hashes, anexos y cambios entre versiones |
| Ideas I-001–I-020 | Rama docs/memoria-y-coordinacion, docs/IDEAS.md | Snapshot preservado; PR #1 abierta/draft |
| Ideas I-021–I-024 | Rama chatgpt/005f-procedural-trazabilidad, docs/IDEAS.md | Filas recuperadas; PR #14 abierta/draft |
| Ideas I-025–I-028 | Rama chatgpt/spore-archive-analysis-20261217, docs/IDEAS.md | Filas recuperadas; PR #33 abierta/draft |
| Ideas I-029–I-032 | Fichas docs/ideas/ en PR #63 | Snapshots recuperados; PR #63 abierta/draft |
| Matriz I-001–I-032 | docs/bitacora_historica/reconstrucciones/10_MATRIZ_Y_COBERTURA_IDEAS_I001_I032.md | Índice de cobertura y procedencia; no canon consolidado |
| Contenido científico CC-01–CC-55 | PR #1, docs/CONTENIDO_CIENTIFICO.md; snapshot en fuentes_cientificas/ | 55 filas originales recuperadas como snapshot; contenido inicialmente preliminar |
| Matriz científica CC-01–CC-55 | PR #63, docs/auditorias/MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md | 55 filas con estado R1/R2/R3/P, anchors, claves S01–S56 y pendientes; snapshot archivado |
| Puntos de control científicos | PR #63, docs/auditorias/PUNTO_CONTROL_CIENTIFICO_*.md | Cuatro revisiones dirigidas + addendum S46/CC-48 preservados; no validan todo el catálogo |
| Colmena extensa histórica | Rama `docs/documento-colmena-auditoria-20261220`, PR #63 | Abierta/draft, 128 archivos, 14.843 adiciones, no fusionable en el corte consultado |
| Colmena actual | `docs/COLMENA.md` en main y en la rama de esta PR | Main conserva SHA 1876f6a; la Colmena de la rama de archivo añade navegación al expediente y a las reconstrucciones |
| Progreso actual | `PROGRESO.md` (raíz) y `docs/PROGRESO.md` | Ambos existen; no son duplicados demostrados |
| Plan de integración total | `docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md` | Aprobado por el PO como regla de conservación y mejora; aplicación por fases en curso |
| Protocolo de agentes | `AGENTS.md`, `CLAUDE.md`, `docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md` | En main; contiene autorización de trabajo directo en main del 27-dic y salvaguardas |
| Referencias privadas Spore | `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`, submódulo `referencias/spore-archivo/` | Privado; main conserva índices/estudios, no todos los binarios |
| C.I.S.P.P.H. | `SrMrLDavid/CISPPH`, OneDrive y Trello académico | Proyecto separado; no inspeccionado como un todo en esta tarea |

## Hallazgo: 14 anexos íntegros ya conservados dentro del Registro Maestro v1.6

El Registro Maestro v1.6 existe en main y contiene 14 anexos integrados desde las líneas 1786–3795. No son solo menciones: el texto completo de esos anexos está incorporado en el contenedor. El índice por anexo, nombre original, SHA histórico declarado y rango de líneas se conserva en [08_INVENTARIO_14_ANEXOS_DEL_REGISTRO_MAESTRO.md](reconstrucciones/08_INVENTARIO_14_ANEXOS_DEL_REGISTRO_MAESTRO.md).

El archivo contenedor tiene SHA-256 2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b. Los SHA atribuidos a los archivos originales individuales son los valores que el Registro Maestro declara al consolidarlos; no se han recalculado sobre binarios independientes.

Los anexos 02–14 contienen, entre otros, análisis de los tres fragmentos de código iniciales, bloques conceptuales de Entradas 011–017, dirección artística/materiales, ciencia/recursos, guía visual, narrativa temprana, referencia HTML y traspasos de Entradas 010–018. Por tanto, el contenido textual de estas fuentes no está completamente perdido: parte ya se preserva dentro de este archivo de main.

**Discrepancia de identidad:** el Anexo 01 declara un Texto pegado.txt con SHA-256 8fc779661576662246032ab467040619d7c86ac778acdfae6e4ad50eca584b22; el adjunto recibido el 28-dic-2026 se verificó con SHA-256 3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c. Los nombres coinciden, los hashes no. No tratarlos como el mismo archivo hasta cotejar bytes.

## Entradas 011–023 ya descritas en fuentes del repositorio

El Registro Maestro v1.6 contiene las secciones 26–51 y anexos de soporte, con historial de las Entradas 011–023. La reconstrucción temática detallada está en [07_ENTRADAS_011_023_Y_MISION_PROTOCOLO_UMBRAL.md](reconstrucciones/07_ENTRADAS_011_023_Y_MISION_PROTOCOLO_UMBRAL.md). El archivo fuente de main conserva esos detalles y no debe reemplazarse.

## Recuperación de investigación científica CC-01–CC-55

La matriz y los documentos de investigación no estaban todos perdidos: se localizaron en PR #1 y PR #63. Se conservaron como snapshots en `docs/bitacora_historica/fuentes_cientificas/` y se indexan en su README.

Fuentes concretas:
- Documento base `docs/CONTENIDO_CIENTIFICO.md` (PR #1, blob `f6ebc45c0378c48730f808e02d17b04f898f10cd`): 55 filas y propuestas M-01–M-04; el propio archivo dice que la clasificación es preliminar.
- Matriz `MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md` (PR #63, blob `a1afd8b3f305239531f2c177042eeda2a8514176`): cobertura de 55 filas, niveles R1/R2/R3/P, informes y claves S01–S56.
- Puntos de control CC01–03/19/30–31/36–48, CC04–18, CC20–29/33–35 y CC45–55.
- Actualización S46/CC-48 del GOE que separa correctamente S46 de CC-46 estromatolitos.

Los estados R1/R2/R3 describen la existencia de revisión documentada, no ciencia cerrada, no aprobación del PO ni implementación. El cierre pendiente es revisar cada subclaim, dato, fecha, proxy y URL y asegurar que la fuente citada realmente lo respalde. La reconstrucción científica 04 y el índice `fuentes_cientificas/README.md` describen este alcance. No se sobrescriben los documentos originales de PR #1/#63 ni se fusionan.

## Colmena y manifiesto de PR #63

La Colmena histórica de la rama PR #63 se preservó como snapshot en `fuentes_colmena/COLMENA_PR63_SNAPSHOT.md`. Su blob de origen fue `a7f8e03199955bef8a1894ed5fd55d86a4f05ed3` y tenía 263.331 caracteres.

Se generó `MANIFIESTO_PR63_128_ARCHIVOS.md` desde la lista completa de archivos cambiados de PR #63: 128 rutas; **128/128 están preservadas como snapshots**. Se distribuyen entre 38 fuentes priorizadas y 90 complementarias. El encabezado de cada snapshot conserva la ruta original, rama y blob SHA. La copia textual no significa que los 128 documentos hayan sido analizados semánticamente o aceptados por el PO. La existencia de las rutas restantes en la PR no implica que se hayan auditado íntegramente.

## ZIP y entregas que deben preservarse

La bitácora hace referencia, entre otras, a:
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip`
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_010.zip`
- `archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_023_Parqueadero_Integrado_Protocolo_Umbral.zip`
- `archivo/GENESIS/entregas/Ecos_prototipo_temprano_octubre.zip`
- P1/P2 del archivo Spore, conservados en un repositorio privado mediante Git LFS.
- ZIP de 010A y artefactos de CI con checksums y SHA distintos en cada corte.

No se debe asumir que el ZIP más nuevo contiene todas las funciones del anterior ni que un SHA registrado en un informe valida otro paquete. La reconciliación debe ser archivo por archivo y diferenciar código, datos, escenas, recursos, documentación y estado de ejecución.

## Archivos y rutas históricas que merecen recuperación explícita

- Prototipo HTML/JavaScript inicial y sus recursos; conservarlo como referencia histórica, no asumir que es runtime actual.
- Tres fragmentos GDScript citados en el documento maestro v1.0; identificar si siguen presentes en anexos o ZIP.
- Scripts/escenas de entradas 2D, prototipo planetario 3D, excavación voxel, persistencia y soportes.
- Capturas PNG de interfaz, cinemáticas, pruebas y artefactos 010A.6.x.
- Documentos de dirección artística/materiales, arquitectura/ciencia/recursos, narrativa/cinemática y prototipo HTML citados en los ZIP 009/010.
- Guías de pruebas, manifiestos, logs de CI, checksums, archivos de consola y paquetes fuente.
- Documentos y anexos académicos de C.I.S.P.P.H. en su almacenamiento independiente; no moverlos a Ecos.

## Grafo de relaciones recomendado

```text
Fuente original (hash + fecha)
  ├─ C.I.S.P.P.H. separado
  │   ├─ OneDrive / repositorio CISPPH / tablero académico
  │   └─ solo metodologías transferibles como referencia, con decisión expresa
  └─ Ecos del Cosmos
      ├─ Concepto v0.x / Documento maestro v1.0 / Registro 001–023 v1.6
      ├─ Seis conversaciones consolidadas (procedencia individual)
      ├─ Libro de ideas I-001...
      ├─ Decisiones PO / requisitos / estudios CC / referencias
      ├─ Entradas EON / GENESIS / ORIGIN y subentregas
      ├─ ZIP, escenas, scripts, datos, capturas y pruebas
      ├─ GitHub: main + ramas + PR + commits + CI
      ├─ Repositorio privado Spore: solo índices/estudios públicos
      ├─ Colmena: índice de autoridad/estado/relaciones
      └─ Trello: tareas, dependencias, responsables y aceptación
```

## Tareas de recuperación

1. Subir el original bruto sin normalizar y verificar SHA-256 desde GitHub.
2. Comparar documentos maestros 1.0, 1.6 y el texto conceptual con diff semántico, no solo por nombre.
3. Recuperar I-001–I-019 y cotejar con I-020–I-032 y PR #14/#33.
4. Reconciliar ZIP 009/010/023, paquetes fuente de 010A y los scripts/escenas correspondientes.
5. Verificar checks, artefactos y commits exactos de PR #61/#62/#67 antes de afirmar CI.
6. Revisar capturas y pruebas físicas del PO; distinguirlas de las capturas/CI generadas por agentes.
7. Inventariar comentarios/reviews/checks históricos de PR mencionadas, sin afirmar que los números del texto describen su estado actual.
8. Recuperar y documentar los documentos de C.I.S.P.P.H. únicamente dentro de su repositorio/OneDrive propio.
9. Reconciliar la política de main entre los documentos canónicos y GOV-001/Trello.
10. Completar el enlace bidireccional entre este expediente, Colmena, PR y tarjeta Trello.
