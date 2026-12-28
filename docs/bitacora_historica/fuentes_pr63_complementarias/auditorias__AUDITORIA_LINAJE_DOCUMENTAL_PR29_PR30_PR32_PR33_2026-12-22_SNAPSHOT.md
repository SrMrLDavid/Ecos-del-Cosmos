<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_LINAJE_DOCUMENTAL_PR29_PR30_PR32_PR33_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: da341b71c6ff8fb851e5dd3402dd56f0dd1cfffc. Copia preservada sin cambiar su estado de autoridad. -->

# Linaje documental de PR #29, #30, #32 y #33 — 22-dic-2026

**Proyecto:** Ecos del Cosmos  
**Rama de trabajo:** `docs/documento-colmena-auditoria-20261220`  
**Método:** comparación de base/head, metadatos de PR y lista paginada de archivos cambiados. Se distingue el árbol acumulado de una rama de los archivos que modifica una PR concreta. No se fusionó ninguna PR.

## 1. Estado y cadena

Las cuatro PR están abiertas y en borrador; ninguna está fusionada. La cadena documental consultada es:

`docs/memoria-y-coordinacion` → PR #29 → PR #30 → PR #32 → PR #33.

| PR | Base | Head | Commits | Archivos cambiados | Estado |
|---|---|---|---:|---:|---|
| #29 | `docs/memoria-y-coordinacion` | `claude/auditoria-herencia-eon-20261216` | 2 | 2 | abierta/borrador |
| #30 | `claude/auditoria-herencia-eon-20261216` | `claude/e008-evaluacion-y-guion-v1` | 1 | 7 | abierta/borrador |
| #32 | `claude/e008-evaluacion-y-guion-v1` | `chatgpt/revision-integral-pre-E010v2-20261217` | 8 | 8 | abierta/borrador |
| #33 | `chatgpt/revision-integral-pre-E010v2-20261217` | `chatgpt/spore-archive-analysis-20261217` | 16 | 7 | abierta/borrador |

## 2. Aportaciones exactas por PR

### PR #29 — 2 archivos
- `docs/COORDINACION.md`
- `docs/reportes/2026-12-16_auditoria-herencia-eon-y-revision-de-propuestas.md`

### PR #30 — 7 archivos
- `docs/COORDINACION.md`
- `docs/DECISIONES_DEL_PO.md`
- `docs/TAREAS.md`
- Propuestas:
  - `2026-12-16_E008_guion_v1_para_revision_del_PO.md`
  - `2026-12-16_microbio_sensorial_y_hija_con_energia_propuesta.md`
  - `2026-12-16_reglas_muerte_linaje_y_herencia_propuesta.md`
- Informe:
  - `2026-12-16_comparacion-profunda-eon-origen-experiencia.md`

### PR #32 — 8 archivos
- `docs/COORDINACION.md`
- `docs/DECISIONES_DEL_PO.md` (actualiza el registro de decisiones)
- `docs/TAREAS.md`
- Propuestas:
  - `2026-12-17_E008_guion_v2_propuesta.md`
  - `2026-12-17_R0-R6_v2_muerte-descendencia-linaje.md`
  - `2026-12-17_direccion-artistica-cosmic-handcrafted.md`
  - `2026-12-17_direccion-sonora-original.md`
- Informe:
  - `2026-12-17_revision_chatgpt_microbio-protocelula-habitats-y-herencia.md`

### PR #33 — 7 archivos
- `docs/COORDINACION.md`
- `docs/IDEAS.md` (incorpora I-025–I-028)
- `docs/RECURSOS_EXTERNOS.md`
- `docs/TAREAS.md`
- Propuestas:
  - `2026-12-17_arquitectura-clean-room_editor-anatomia-animacion-efectos.md`
  - `2026-12-17_protocolo-uso-referencias-Spore-y-reconstruccion-original.md`
- Informe:
  - `2026-12-17_inventario-y-riesgos_archivos-Spore-P1-P2.md`

## 3. Por qué el árbol de PR #33 muestra más archivos que su diff

El árbol de documentación de la rama `chatgpt/spore-archive-analysis-20261217` contiene nueve propuestas, cuatro informes y `DECISIONES_DEL_PO.md`. Esas cantidades son acumulativas de la cadena #29 → #30 → #32 → #33, no aportaciones exclusivas de PR #33.

Distribución acumulada:
- PR #29: 1 informe.
- PR #30: 3 propuestas + 1 informe + primera versión/cambios de DECISIONES_DEL_PO.
- PR #32: 4 propuestas + 1 informe + actualización de DECISIONES_DEL_PO.
- PR #33: 2 propuestas + 1 informe y actualización de IDEAS/COORDINACION/RECURSOS_EXTERNOS/TAREAS.

Totales del árbol acumulado de PR #33: **9 propuestas, 4 informes y DECISIONES_DEL_PO.md**. El diff exclusivo de PR #33 es de siete archivos, no los catorce elementos del árbol acumulado.

## 4. Relación con PR #1 y #14

- PR #1 tiene base `main`, head `docs/memoria-y-coordinacion`, 17 commits y 23 archivos cambiados; allí se originan los 13 documentos que no aparecen en main, junto con plantillas, coordinación y documentos de ORIGIN.
- PR #14 tiene base PR #1, head `chatgpt/005f-procedural-trazabilidad`, 4 commits y 3 archivos cambiados: IDEAS.md (I-021–I-024), la propuesta 005F y su bitácora. El resto del árbol heredado viene de PR #1.
- No describir los archivos heredados como si cada PR posterior los hubiera creado.

## 5. Reglas de autoridad

- El árbol de una rama es un snapshot acumulado; la lista de archivos cambiados es la procedencia del diff concreto.
- DECISIONES_DEL_PO.md es un registro de decisiones del PO, pero las propuestas en los mismos directorios siguen siendo propuestas hasta que exista aprobación explícita.
- No convertir una propuesta de E008, R0–R6, dirección artística/sonora o editor en requisito implementado.
- No fusionar PR #29/#30/#32/#33 por el hecho de que formen una cadena; el PO conserva la aprobación de integración.
- No copiar código ni activos expresivos de Spore; las propuestas de arquitectura/editor son reconstrucciones originales.

**Estado al 22-dic-2026:** la procedencia documental de la cadena #29/#30/#32/#33 queda reconstruida por diff. Las PR siguen abiertas/en borrador; no se fusionó ni modificó main.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia §14.113. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene el linaje de aportaciones.


## 6. Versión exacta de DECISIONES_DEL_PO.md y vigencia del turno de código

Se comparó el archivo en las tres ramas relevantes:
- PR #30 head `claude/e008-evaluacion-y-guion-v1`: SHA blob `e4cc3b5f4b6564049e128179044cb96e39ff3b96`, 30 líneas; contiene decisiones 15–16 dic.
- PR #32 head `chatgpt/revision-integral-pre-E010v2-20261217`: SHA blob `df068e0294ca92faaa8c84afa8b4ba9b07eb2fd5`, 45 líneas; añade sección 17-dic y sus instrucciones.
- PR #33 head `chatgpt/spore-archive-analysis-20261217`: conserva el mismo SHA `df068e0294ca92faaa8c84afa8b4ba9b07eb2fd5`; no modifica DECISIONES_DEL_PO.md.

La instrucción 17-dic de no modificar código hasta un turno expreso debe leerse con la instrucción posterior del PO del 18-dic, que pausó a Claude y asignó a ChatGPT las entregas 010A.1–010A.6, con 010B solo tras aceptación de 010A. La decisión del 17-dic es un registro histórico, no la autoridad aislada para el turno actual. Esta actualización documental no ejecuta código ni reabre el turno de implementación.
