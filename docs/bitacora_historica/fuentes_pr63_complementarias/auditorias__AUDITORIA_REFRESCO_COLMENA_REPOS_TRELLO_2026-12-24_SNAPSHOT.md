<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_REFRESCO_COLMENA_REPOS_TRELLO_2026-12-24.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e78047ab9255add045feeddabe0118567608e063. Copia preservada sin cambiar su estado de autoridad. -->

# Refresco de Colmena, repositorios y tablero — 24-dic-2026

**Fecha de corte:** 24-dic-2026.  
**Rama documental:** `docs/documento-colmena-auditoria-20261220`.  
**PR:** [#63 — Documento Colmena](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/63).  
**Alcance:** refresco de metadatos, integridad del índice y comprobación estructural de los tres repositorios relacionados y Trello. No equivale a lectura semántica de cada archivo binario ni a validación funcional.

[Documento Colmena](../COLMENA.md) — §14.126.

## 1. Repositorios y límites

| Repositorio / referencia | Resultado del árbol consultado | Interpretación |
|---|---:|---|
| `SrMrLDavid/Ecos-del-Cosmos`, `main` | 273 entradas: 240 archivos y 33 carpetas | Árbol completo, no truncado. |
| `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`, `main` | 50.565 entradas: 49.996 archivos y 569 carpetas | Árbol completo, no truncado. Biblioteca privada de consulta. |
| Repositorio Spore, `study/01-inventario-y-analisis-inicial` | 50.581 entradas: 50.010 archivos y 571 carpetas | Árbol completo, no truncado; rama de estudios. |
| Repositorio Spore, `carga/referencias-spore-p1-p2` | Respuesta de árbol truncada por GitHub: 56.517 entradas visibles, 55.943 archivos y 574 carpetas | No tratar el conteo visible como inventario completo. El límite de truncamiento impide certificar el total de esa rama. |
| `SrMrLDavid/CISPPH`, `main` | 155 entradas: 137 archivos y 18 carpetas | Árbol completo, proyecto independiente; no importar su contenido a Ecos. |

Los conteos son estructurales. No significan que todos los archivos hayan sido abiertos, decodificados, escuchados, ejecutados o validados. Los formatos binarios y activos propietarios del archivo Spore siguen sujetos al protocolo de estudio y derechos; no se copian al videojuego por el hecho de estar inventariados.

## 2. Repositorio principal: ramas, PR y Colmena

- `Ecos-del-Cosmos` conserva 97 ramas visibles en el censo consultado.
- Hay 62 PR: 61 abiertas y una cerrada/fusionada (#47); #47 fue fusionada a una rama de trabajo, no a `main`.
- PR #63 sigue abierta y en borrador, con base `main` y head `docs/documento-colmena-auditoria-20261220`.
- Antes de añadir este informe, PR #63 tenía 103 archivos modificados, 11.859 adiciones y cero eliminaciones; todos estaban bajo `docs/`. Tras esta actualización, PR #63 tiene 104 archivos modificados, 11.971 adiciones y cero eliminaciones; todos siguen bajo `docs/`.
- `main` permanece intacta. No se fusionó PR alguna, no se cerraron ramas y no se modificó código, escena, dato ni recurso del juego.

## 3. Hallazgo de integridad del grafo

La revisión directa del árbol de la rama encontró **81 archivos** bajo `docs/auditorias/`, mientras que la Colmena enlazaba 80. El archivo ausente del índice era:

- `AUDITORIA_TABLERO_TRELLO_METADATOS_RELACIONES_2026-12-23.md`.

El propio informe ya contenía un enlace de retorno a `../COLMENA.md` y declaraba su ubicación en §14.125, pero esa subsección no existía todavía en el documento central. Por tanto, el informe no estaba huérfano en sentido de retorno, pero sí faltaba el enlace desde el índice y su resumen en la Colmena.

Se corrige esta omisión añadiendo §14.125 y se incorpora este informe como §14.126. El objetivo de la actualización es que los **82/82 informes** queden enlazados desde la Colmena y que cada uno conserve su retorno al índice.

## 4. Revalidación de enlaces

La Colmena contiene enlaces relativos a partir de `docs/COLMENA.md`; la resolución debe tratar `COLMENA.md` como `docs/COLMENA.md`, no como una ruta ausente.

Al cierre de esta actualización se debe comprobar en el árbol de la rama:
- cada enlace local del documento central;
- los 82 destinos bajo `docs/auditorias/`;
- el enlace de retorno de los 82 informes;
- los backlinks de los 20 documentos históricos principales de `main/docs`;
- los enlaces a README y PROGRESO raíz;
- que no haya destinos locales inexistentes.

La comprobación es de rutas Git; no certifica que las fuentes externas sigan disponibles ni que el significado de cada documento sea vigente.

## 5. Trello: corte estructural y estado operativo

El tablero «Ecos del Cosmos» devuelve 66 tarjetas:
- 56 abiertas y 10 archivadas;
- listas: Bandeja de entrada 1, Por investigar 42, Por decidir 8, En progreso 2, En revisión 3 y Archivado 10;
- ninguna tarjeta abierta aparece marcada como completada;
- las 10 archivadas son plantillas históricas, no entregas completadas del videojuego.

La auditoría específica del tablero (informe §14.125) registra además:
- 56/56 tarjetas abiertas con etiqueta; ninguna con miembro asignado ni fecha límite;
- cero campos personalizados;
- una checklist en OPS-001, con 5/8 criterios completos;
- cero adjuntos en 66/66 tarjetas;
- dos comentarios, ambos en DOC-COLMENA-001;
- 40 tarjetas recibieron enlaces directos a fuentes durante esa revisión;
- persisten tres criterios pendientes en OPS-001: completar prioridad/dependencias/aceptación, enlazar PR/rama/commit/archivo cuando exista y revisar duplicados/históricos sin perder información.

No se deben inventar responsables, fechas ni prioridades. La autoridad para asignarlos sigue siendo del PO.

## 6. Pendientes que permanecen abiertos

1. Lectura semántica completa de los diffs de las 62 PR; el inventario y los análisis selectivos no equivalen a revisar cada línea de cada diff.
2. Reconciliación completa de las 97 ramas, respaldos y alternativas, conservando historia y sin borrar referencias por coincidencia de SHA.
3. Estudio Spore por familias y formatos: los árboles no decodifican por sí solos SPUI, shaders, animaciones ni recursos binarios; el árbol de la rama de carga está truncado.
4. Validación científica fila por fila de CC-01–CC-55 y actualización de fuentes cuando proceda.
5. Escucha y aceptación auditiva del PO, pruebas en PC físico con Radeon antigua y Moto G54, mandos/táctil y recorridos end-to-end.
6. Sincronización completa de Trello con evidencia, criterios y decisiones del PO; OPS-001 sigue incompleta.
7. Reconciliación de contradicciones de autoridad/numeración y aprobación del PO; no reescribir snapshots históricos por inferencia.
8. Puerta 010A: PR #62 continúa abierta y su historial de auditoría registra un fallo de pruebas/render relacionado con `TorusMesh.radial_segments` y registro orbital. La revisión debe repetirse sobre el head vigente antes de considerar la puerta superada. 010A no está aceptada y 010B sigue bloqueada.

## 7. Veredicto

La omisión de índice detectada para el informe de Trello queda corregida en esta rama documental. La Colmena mejora su cobertura de navegación, pero **no se declara Colmena 1.0 completa ni el proyecto listo para reanudar desarrollo**: continúan pendientes las revisiones semánticas, validaciones físicas/auditivas, sincronización operativa y aceptación expresa del PO.

No se cambia `main`, no se fusiona PR #63 y no se autoriza por este informe ningún cambio de código.
