<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/ESTADO_CONEXION_COLMENA_Y_PLAN_CIERRE_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: c21da40019f36b800cef37db1bd8c3bce5be648a. Copia preservada sin cambiar su estado de autoridad. -->

# Estado de conexión de la Colmena y plan de cierre de la semilla documental

**Fecha:** 2026-12-21  
**Proyecto:** Ecos del Cosmos  
**PR documental:** [#63](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/63)  
**Rama:** `docs/documento-colmena-auditoria-20261220`  
**Estado:** auditoría y conexión documental en curso; NO declarar Colmena 1.0 completa.

## 1. Veredicto honesto

La Colmena ya funciona como índice central parcial: contiene arquitectura documental, repositorios y límites, jerarquía de autoridad, generaciones/versiones, inventario inicial de ramas/PR, procedencia de ideas, contrato de Trello, contradicciones, reglas de cambios y un registro creciente de auditorías (incluidas las secciones 14.61–14.65).

Eso no equivale a una conexión completa. El propio documento define que Colmena 1.0 requiere revisar A-001 a A-009 o dejar cada pendiente con alcance, evidencia y razón explícita de aplazamiento. La documentación nueva de esta sesión se ha conectado mediante informes enlazados y registros de Colmena; aún hay áreas que no han sido recorridas hasta su fuente primaria, otras solo tienen cobertura estructural y otras no tienen prueba física.

**Regla de cierre:** no afirmar «todo está conectado» por el número de páginas o informes. Solo se cierra cuando cada elemento recuperado tiene identidad, fuente, estado, autoridad, relaciones, ubicación y una ruta de continuación verificable; los huecos quedan declarados.

## 2. Qué ya está conectado

### 2.1 Estructura y gobernanza
- GitHub es la fuente de verdad versionada; Colmena es índice/centro; Trello es tablero operativo.
- El repositorio de juego es `SrMrLDavid/Ecos-del-Cosmos`.
- `ArchivosUtilesDeSporeParaEcosDelCosmos` es material de estudio, no fuente para copiar assets/código.
- `CISPPH` es proyecto independiente y debe permanecer separado.
- Se documentaron reglas de autoridad: decisiones explícitas del PO, documentos aprobados, código en `main`, PR abierto, ramas/archivos históricos y resúmenes conversacionales no tienen el mismo peso.
- Se conserva la prohibición de modificar `main`, fusionar PR o cerrar ramas sin autorización expresa.

### 2.2 Memoria y procedencia
- Se registraron las fuentes históricas GENESIS, EON y ORIGIN, sus diferencias y límites.
- Se documentó la memoria histórica de `docs/memoria-y-coordinacion` / PR #1 y la necesidad de reconciliar decisiones y autoridad sin borrar versiones.
- Se detectó que los libros de ideas de PR #1, #14 y #33 tienen coberturas divergentes; I-001–I-029 no se deben aplanar ni tratar como una única lista ya aprobada.
- Se enlazaron informes de ZIP 009/010, prototipo octubre, snapshot E023, hashes y diferencias de código/documentos.
- Se incorporaron observaciones del PO sobre evolución, descendencia autónoma, editor, colisión/acreción y órbitas.
- Se enlazó la auditoría audiovisual Spore, el estudio de AssetBrowser y el contraste con el menú/escenas/scripts actuales.

### 2.3 Código y diseño
- Se registró el inventario de rutas de `main` y la inspección de 42 scripts GDScript, 11 escenas TSCN, 4 JSON y configuración/proyecto.
- Se enlazaron auditorías estáticas del núcleo/célula, planeta/UI/audio, escenas/sistemas/pruebas, archivos históricos, ciencia/diseño/portabilidad y cumplimiento ORIGIN 001.
- Se registraron diferencias entre propuestas de PR y funciones integradas: PR abierta no equivale a implementación en `main`; CI no equivale a aceptación del PO.
- Se conectaron I-029 y las referencias de menú/biblioteca/editores con las tarjetas operativas relevantes.

## 3. Qué no está completo todavía

| Área | Cobertura actual | Trabajo pendiente para cierre |
|---|---|---|
| A-001 Inventario documental | Árboles y documentos clave revisados; main inventariado | Leer/contrastar los documentos restantes por contenido, SHA, fecha, autoridad y relaciones; inspeccionar adjuntos/comentarios donde sean fuente |
| A-002 Reconciliación documental | Varias contradicciones y linajes resueltos o anotados | Comparar por completo los documentos de visión, hoja de ruta, contrato ORIGIN, progresos, decisiones, ideas y registros maestros; conservar variantes |
| A-003 Grafo de ramas y PR | Inventario de 97 ramas/62 PR y varias cadenas examinadas | Revisión semántica de los diffs y comentarios pendientes; clasificar ramas alternativas, duplicidad, supersesión y artefactos sin cerrar ni fusionar |
| A-004 Código y datos | Main inventariado y barrido estático amplio | Revisar cada subsistema contra su contrato y las ramas no fusionadas; rastrear prototipos de editor, biblioteca, creadores, HUD y persistencia antes de rehacer |
| A-005 Archivo Spore | Árbol y muestras de UI/editores estudiados | Continuar por familias; inspeccionar formatos binarios/SPUI, shaders/materiales y metadatos con límites de derechos; no copiar activos |
| A-006 Trello | Tarjetas principales actualizadas; DOC-COLMENA-001 y OPS-001 siguen abiertas | Reconciliar todas las tarjetas con fuentes/PR/commits, dependencias, criterios y estados; inspeccionar comentarios/adjuntos pertinentes |
| A-007 Mapas | Relaciones descritas en texto y tablas | Crear diagramas editables respaldados por el grafo real de versiones, documentos, sistemas y dependencias |
| A-008 Validación | CI y pruebas reportadas clasificadas por SHA | Escucha de audio por el PO, inspección renderizada, PC Radeon antiguo, Moto G54, mandos/tacto y pruebas end-to-end pendientes |
| A-009 Actualización Colmena | Secciones 14.61–14.65 añadidas y enlazadas | Completar metadatos/relaciones para cada hallazgo nuevo, verificar links, consolidar mapa y registrar los pendientes con evidencia |

## 4. Límites que no deben ocultarse

- El inventario de un árbol no significa haber leído cada archivo.
- Un muestreo de fotogramas no es una revisión cuadro a cuadro del vídeo.
- Un inventario de recursos Spore no es una inspección funcional ni autorización de reutilización.
- Los binarios SPUI no se han decodificado internamente; las muestras de locales/configuración no prueban el comportamiento completo del programa original.
- No se han escuchado los siete OGG activos ni se ha realizado la aceptación auditiva del PO.
- No se han ejecutado pruebas físicas nuevas en el PC Radeon antiguo ni en Moto G54 durante esta auditoría.
- Las pruebas CI corresponden a SHAs concretos; no se extrapolan a HEAD posterior, hardware físico ni aceptación.
- El fallo registrado en PR #62 y la no aceptación de 010A siguen bloqueando declarar cerrada la puerta de desarrollo/010B según la coordinación vigente.
- No se ha modificado código de juego, `main` ni se ha fusionado PR #63.

## 5. Protocolo obligatorio para cada nueva idea, investigación o cambio

Toda nueva pieza debe registrarse con:
1. **ID estable** (idea, decisión, requisito, investigación, auditoría, bug o tarea).
2. **Título y resumen breve**, sin sustituir el documento completo.
3. **Procedencia:** conversación/indicación del PO, archivo, repositorio, PR, fuente externa o experimento.
4. **Fecha y versión/SHA** cuando aplique.
5. **Tipo y autoridad:** idea, hipótesis, propuesta, decisión PO, requisito, implementación, prueba o resultado.
6. **Estado:** vigente, histórico, pendiente, en conflicto, recuperable, obsoleto propuesto o sin verificar.
7. **Relaciones:** documentos previos/posteriores, sistemas afectados, ideas relacionadas, decisiones, tarjetas, ramas, PR y commits.
8. **Evidencia y límites:** qué se leyó/probó realmente y qué no.
9. **Próximo paso y criterio de cierre.**
10. **Enlace inverso:** el documento especializado debe enlazar a Colmena/ID y la tarjeta Trello debe apuntar al documento y al PR/commit.

No se debe convertir automáticamente una propuesta en decisión, una rama en canon, una CI en aceptación, ni un resumen en fuente primaria.

## 6. Siguiente orden de trabajo

1. Terminar el grafo semántico de PR/ramas pendientes y cruzarlo con el linaje 010A.
2. Completar reconciliación de documentos y ZIPs históricos restantes sin duplicar ni descartar contenido único.
3. Rastrear prototipos y propuestas no integradas de editor, biblioteca, creadores, HUD y guardado.
4. Completar el mapa de subsistemas y sus fuentes de autoridad.
5. Reconciliar Trello con el inventario real y añadir enlaces bidireccionales.
6. Crear mapas editables y una matriz de cobertura/aceptación.
7. Ejecutar o coordinar las pruebas físicas/auditivas que requieren al PO.
8. Revisar A-001–A-009, publicar un informe de cierre con pendientes residuales y solicitar revisión del PO.

## 7. Condición para declarar «todo conectado»

Solo se podrá decir que la semilla documental está conectada y lista para retomar el desarrollo cuando:
- cada fuente conocida esté inventariada y clasificada, o figure expresamente como pendiente/no accesible;
- cada idea/decisión/requisito importante tenga ID y procedencia;
- cada documento especializado esté enlazado desde Colmena y tenga enlace de retorno;
- las tarjetas Trello reflejen el estado real y enlacen a evidencia;
- ramas/PR estén clasificadas por linaje, estado, diferencias y aceptación;
- las brechas entre diseño, código, pruebas y aceptación estén visibles;
- se haya verificado la integridad de los enlaces y del commit de referencia;
- el PO pueda abrir la Colmena y llegar desde ella a la fuente concreta sin depender de la memoria del asistente.

**Estado al 21-dic-2026: NO COMPLETO.** Esta actualización mejora la trazabilidad y deja el trabajo pendiente explícito; no certifica el cierre de A-001–A-009 ni autoriza volver a modificar el juego.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.66. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
