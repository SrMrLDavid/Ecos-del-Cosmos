# Recuperación pendiente y grafo documental

## Fuentes ya localizadas

| Fuente | Ubicación / identificador | Estado en la revisión |
|---|---|---|
| Fuente primaria aportada el 28-dic | Adjunto original; SHA-256 registrado en el registro de lectura | Leída completa; copia bruta exacta aún no replicada a GitHub |
| Registro maestro 001–023, versión 1.6 | `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt` | Existe en main; debe compararse semánticamente con versiones 1.0 y seis consolidaciones |
| Concepto completo histórico | `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt` y `Ecos_del_Cosmos_concepto_completo.txt` | Variantes históricas; verificar hashes, anexos y cambios entre versiones |
| Ideas I-001–I-019 | Rama `docs/memoria-y-coordinacion`, `docs/IDEAS.md` | Recuperable; rama no fusionada, PR #1 abierto/draft |
| Ideas I-029–I-032 | `docs/ideas/` en la documentación reciente/PR #63 | Recuperables en ramas/documentos; revisar estado exacto de cada ficha |
| Colmena extensa histórica | Rama `docs/documento-colmena-auditoria-20261220`, PR #63 | Abierta/draft, 128 archivos, 14.843 adiciones, no fusionable en el corte consultado |
| Colmena actual | `docs/COLMENA.md` en main | Existe; enlaza auditorías y preparación hasta Lote 009; aún no enlaza este expediente |
| Progreso actual | `PROGRESO.md` (raíz) y `docs/PROGRESO.md` | Ambos existen; no son duplicados demostrados |
| Plan de integración total | `docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md` | Aprobado por el PO como regla de conservación y mejora; aplicación por fases en curso |
| Protocolo de agentes | `AGENTS.md`, `CLAUDE.md`, `docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md` | En main; contiene autorización de trabajo directo en main del 27-dic y salvaguardas |
| Referencias privadas Spore | `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`, submódulo `referencias/spore-archivo/` | Privado; main conserva índices/estudios, no todos los binarios |
| C.I.S.P.P.H. | `SrMrLDavid/CISPPH`, OneDrive y Trello académico | Proyecto separado; no inspeccionado como un todo en esta tarea |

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
