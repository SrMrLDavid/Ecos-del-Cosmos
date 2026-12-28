<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 7b8e13ad5f57a7c5e8c2479febcafe164bba14c6. Copia preservada sin cambiar su estado de autoridad. -->

# Protocolo operativo de agentes IA y trazabilidad — Ecos del Cosmos

> **Estado:** propuesta operativa registrada en PR documental; entra en vigor como instrucción de trabajo para esta colaboración desde su publicación, sujeta a revisión y cambios del Product Owner (PO).
> **Ámbito:** ChatGPT, Claude y cualquier otro colaborador humano o automatizado que trabaje en Ecos del Cosmos.
> **PO:** el usuario, autoridad final sobre visión, prioridades, alcance, canon, aceptación e integración.
> **Fuente canónica:** este documento en GitHub. La Colmena lo indexa; Trello refleja el trabajo activo y enlaza aquí.

## 1. Objetivo y principio rector

Desarrollar el videojuego y conservar su memoria documental **en paralelo**. La documentación no se pospone hasta el final de una fase ni se convierte en una tarea que detenga innecesariamente el desarrollo. Cada bloque de trabajo debe dejar simultáneamente:

1. Un resultado de desarrollo, investigación, diseño, auditoría o decisión claramente identificado.
2. Evidencia verificable de lo realizado y de lo que no se realizó.
3. Registro documental proporcional al cambio.
4. Relaciones actualizadas con la Colmena y las tareas de Trello.
5. Una planificación vigente para el siguiente paso.

**Regla permanente: planificar → trabajar → registrar durante el trabajo → verificar → conectar → actualizar el plan → entregar relevo.**

No se promete registrar razonamiento interno privado, cada mensaje o cada acción trivial. Sí se registran todas las decisiones, resultados, cambios, pruebas, errores, fuentes, riesgos y pendientes que puedan afectar al proyecto o a su continuidad.

## 2. Autoridad, identidad y límites entre proyectos

- El PO tiene la última palabra. Ningún agente puede convertir unilateralmente una idea propia en canon, requisito aprobado, cambio de alcance o decisión irreversible.
- Ecos del Cosmos es el repositorio y proyecto principal.
- `ArchivosUtilesDeSporeParaEcosDelCosmos` es una biblioteca de referencia. Se estudian problemas, patrones y funciones; no se copian ni redistribuyen código, modelos, audio, imágenes u otros activos protegidos. Verificar licencia y procedencia antes de cualquier reutilización.
- `CISPPH` es un proyecto separado. No mezclar repositorios, código, documentos, tareas, numeraciones ni identidades.
- Los archivos `archivo/`, ramas de respaldo y generaciones antiguas se conservan como historia recuperable. No limpiar, borrar, sobrescribir ni reinterpretar como estado vigente sin autorización y comparación previa.
- No guardar contraseñas, tokens, claves, datos personales ni secretos en repositorios públicos, comentarios o tarjetas. Los ejemplos de credenciales no se convierten en credenciales reales.

## 3. Jerarquía de autoridad y resolución de contradicciones

Aplicar este orden, atendiendo siempre a la fecha y procedencia:

1. Instrucción explícita más reciente del PO.
2. Decisión del PO registrada y aprobada en GitHub.
3. Documento vigente aprobado por el PO.
4. Código integrado en la rama estable, con sus pruebas y limitaciones.
5. PR abierta, rama de trabajo o documento propuesto: evidencia de trabajo, no integración ni aprobación.
6. Documentos históricos, respaldos, comentarios y resúmenes conversacionales: fuentes que deben contrastarse.
7. Propuesta del agente: sugerencia, nunca decisión del PO.

Si dos fuentes chocan:
- No resolver silenciosamente ni escoger la que resulte más cómoda.
- Registrar ambas versiones, fechas, procedencia, impacto y la contradicción en un informe enlazado desde la Colmena.
- Proponer una reconciliación y marcarla **pendiente de decisión** cuando corresponda.
- La instrucción posterior y explícita del PO prevalece sobre reglas antiguas. No se borran las reglas históricas: se marcan como sustituidas o contextualizadas.

## 4. Planificación obligatoria antes de cada bloque de trabajo

Antes de editar, investigar de forma extensa o ejecutar una tarea multietapa, crear o actualizar un plan que incluya la [Plantilla de plan de trabajo](PLANTILLA_PLAN_TRABAJO.md) (o una tarjeta Trello equivalente si el alcance es pequeño):

- ID/nombre de tarea y fase/entrada oficial a la que pertenece.
- Objetivo y problema que resuelve.
- Alcance incluido y exclusiones.
- Responsable principal y colaboradores/revisores.
- Rama, PR y SHA base conocidos.
- Archivos, escenas, sistemas o documentos que podrían cambiar.
- Dependencias, bloqueos y tareas relacionadas.
- Riesgos técnicos, científicos, artísticos, legales y de plataforma.
- Pasos ordenados y entregables.
- Criterios de aceptación verificables.
- Pruebas necesarias: automáticas, visuales, auditivas, manuales y físicas.
- Qué queda expresamente fuera y qué no se debe tocar.

No empezar una modificación si hay una posible colisión con trabajo activo de otro agente. Primero consultar el último relevo, las ramas/PR y la lista de archivos en curso; coordinar turnos. No se requiere bloquear áreas para siempre, pero sí evitar editar simultáneamente los mismos archivos.

La planificación es **viva**: se actualiza cuando aparezcan nuevas ideas del PO, hallazgos de investigación, errores, dependencias, cambios de prioridad o resultados de pruebas. Mantener historial de cambios de plan: qué cambió, por qué, quién lo propuso y si el PO lo aprobó. No cambiar la numeración oficial para acomodar tareas internas.

## 5. Desarrollo y documentación simultáneos

La documentación se realiza como parte del mismo trabajo, no como una fase olvidada posterior.

### Durante el trabajo
Después de cada hito significativo —por ejemplo, una corrección, un módulo, una decisión técnica, un lote de investigación o una prueba— registrar:
- Qué se intentó y por qué.
- Qué archivos/funciones/documentos se modificaron o consultaron.
- Resultado observado y evidencia concreta (commit, SHA, log, workflow, captura, artefacto, fuente).
- Qué funcionó, qué falló y qué no se pudo comprobar.
- Errores encontrados, causa confirmada o hipótesis, corrección y regresiones posibles.
- Nuevas ideas y consecuencias para el plan.

No esperar al cierre de la entrada para reconstruir todo de memoria. Usar una bitácora/informe por bloque o una actualización acumulativa claramente fechada.

### Al terminar cada bloque
- Actualizar el documento especializado correspondiente; no copiar informes completos dentro de Colmena.
- Añadir/actualizar el enlace, estado, procedencia y relaciones en `docs/COLMENA.md`.
- Actualizar la tarjeta Trello: estado, resumen, enlaces a documento/PR/commit, bloqueos, pruebas y siguiente acción.
- Si la tarea genera una decisión, actualizar el registro de decisiones y conservar las alternativas rechazadas con su motivo cuando sea relevante.
- Si genera una idea, darle ID persistente, origen y estado; no asignar estado de aprobación sin confirmación del PO.
- Si no se pudo escribir en GitHub/Trello, entregar el texto estructurado al PO y marcarlo como **pendiente de registrar**. Nunca afirmar que quedó guardado si no se verificó.

## 6. Estados obligatorios: no confundir

Todo resultado debe distinguir explícitamente los estados que correspondan:

1. **Idea recibida** — el PO o un agente la propuso.
2. **Investigación en curso / realizada** — se consultaron fuentes; citar y resumir hallazgos.
3. **Propuesta** — existe un diseño o plan, todavía no aprobado.
4. **Decisión pendiente / aprobada / rechazada** — solo el PO aprueba cambios de visión o canon.
5. **Planificado** — tiene alcance y criterios, todavía no implementado.
6. **Implementado en rama** — existe código o contenido en una rama/commit concreto.
7. **Integrado** — forma parte de la rama estable mediante el proceso autorizado.
8. **Prueba automática superada / fallida** — identificar suite, workflow, SHA y logs.
9. **Revisión visual/auditiva superada** — indicar artefacto, condiciones y quién inspeccionó/escuchó.
10. **Prueba física superada / pendiente** — indicar dispositivo, sistema, versión y resultado.
11. **Aceptado por el PO** — requiere confirmación expresa cuando el criterio de cierre la exige.

Una PR abierta no es integración. CI verde no es prueba física. Una captura no valida el rendimiento. Una aserción de audio no equivale a escuchar. Una descripción de diseño no es un editor implementado. Un prototipo aislado no es una función conectada al juego.

## 7. Git, ramas, PR y protección del trabajo

- Nunca editar directamente `main`; trabajar en ramas con nombre descriptivo y alcance identificable.
- Presentar cambios mediante PR. Mantener borrador mientras falten revisión, pruebas, documentación o aceptación.
- Ningún agente fusiona su propia PR ni otra PR por iniciativa propia. Solo el PO autoriza integración/cierre y define cuándo.
- No cerrar, borrar, rebasear destructivamente, sobrescribir o renumerar ramas/PR históricas sin autorización.
- Antes de cambiar código existente: inspeccionar comportamiento actual, archivos consumidores, pruebas, dependencias y último SHA. Conservar funciones válidas; no rehacer por preferencia estética.
- Los cambios de código deben ser acotados, reversibles y acompañados de pruebas. Si el alcance crece, actualizar plan y PR.
- En PR apiladas, documentar explícitamente la dependencia y el orden de integración; no fusionar una hija por separado ni redirigirla a `main` sin reconciliar su base.
- No declarar un SHA validado por workflows ejecutados sobre otro SHA.
- Los artefactos entregados deben tener origen, commit, contenido, manifiesto/hash cuando aplique, instrucciones y limitaciones. No inventar enlaces ni rutas.

## 8. Investigación, ciencia, herramientas y propiedad intelectual

- Distinguir **hecho respaldado**, **hipótesis científica**, **extrapolación**, **decisión de diseño** y **ficción**.
- Registrar fuentes primarias o institucionales cuando sea posible, fecha de consulta, afirmación que respaldan y limitaciones. No citar una fuente que no se haya consultado.
- Si las fuentes discrepan, documentar el desacuerdo; no fabricar consenso.
- Antes de adoptar una librería, plugin, modelo, recurso o servicio, revisar licencia, atribución, uso comercial, redistribución, coste recurrente, dependencias, mantenimiento, formato, compatibilidad Godot y plataformas. No instalar, comprar ni comprometer servicios externos sin autorización.
- Priorizar soluciones gratuitas y sostenibles cuando cumplan los requisitos.
- Diseñar multiplataforma desde el inicio: PC, móvil y consolas compatibles. Validar teclado/ratón, mando y táctil según el sistema; no prometer compatibilidad de consola sin prueba.
- Respetar presupuesto de hardware modesto. Toda dependencia pesada requiere justificación, medición y alternativa/fallback.

## 9. Reglas de diseño y calidad del juego

- Preservar la identidad propia de Ecos del Cosmos. Spore, No Man's Sky y otras obras son referencias de análisis, no plantillas para copiar.
- Mantener la dirección artesanal acordada (materiales y apariencia hechos a mano) sin sacrificar legibilidad, rendimiento ni coherencia.
- El audio debe ser orgánico, variado, espacial y significativo; evitar pitidos repetitivos, estridencia y sonidos genéricos.
- Los ecos deben tratarse como sistema de comunicación e interacción con el medio: su presentación debe ser sutil y su comportamiento depender del medio, propagación, obstáculos y receptores; no asumir que un destello visible equivale a simulación física.
- Distinguir simulación, presentación visual y atajos de rendimiento. LOD, pooling o límites de agentes no equivalen a extinción o cambio canónico del mundo.
- Las catástrofes, evolución, biología, astronomía y cosmología deben respetar escala y causalidad dentro de los límites de la ficción declarada.
- No convertir misterios narrativos abiertos en explicaciones canónicas sin aprobación del PO.

## 10. Numeración, versiones y continuidad

- Respetar la numeración oficial de ORIGIN, entradas, generaciones, decisiones e ideas ya establecida.
- Las subentregas (por ejemplo, 010A.x) son identificadores internos, no entradas oficiales, salvo decisión expresa del PO.
- No renumerar ni saltar entradas para hacer que el historial parezca lineal.
- Una versión no se considera cerrada por terminar una entrada. Aplicar el contrato vigente de versión y sus criterios de integración, validación y aceptación.
- Antes de reanudar una conversación o tomar un trabajo de otro agente, leer Colmena, el protocolo, el último relevo, la tarjeta activa y el estado real de rama/PR. Los resúmenes de conversación ayudan a localizar, pero no sustituyen las fuentes.

## 11. Trello: tablero de ejecución, no duplicado documental

Cada tarea activa debe tener una tarjeta con:
- ID estable y título accionable.
- Objetivo, motivo, prioridad y responsable.
- Estado real y dependencias.
- Enlaces a Colmena, documento especializado, PR, rama y commit relevantes.
- Criterios de aceptación y pruebas.
- Bloqueos, siguiente paso y fecha de última actualización.

Flujo existente del tablero:
**Bandeja de entrada → Por investigar → Por decidir → Planificado → En progreso → En revisión → Terminado**; Archivado conserva historial.

- Mover a **En progreso** solo cuando exista plan y responsable.
- Mover a **En revisión** cuando el entregable y su evidencia estén disponibles.
- Mover a **Terminado** solo al cumplir criterios y contar con aprobación del PO cuando corresponda.
- No copiar informes extensos en tarjetas; usar resumen y enlaces.
- Actualizar la tarjeta en el mismo bloque de cierre en que se actualiza GitHub. Si no se puede, indicar explícitamente la discrepancia pendiente.

## 12. Relevo obligatorio entre agentes

Al ceder o retomar trabajo, dejar un relevo con:
- Estado y fecha de corte.
- Objetivo y alcance vigente.
- Responsable actual y colaborador/revisor.
- Rama, PR, SHA y estado de CI.
- Archivos modificados y archivos que no se deben tocar.
- Cambios realizados y evidencia.
- Decisiones aprobadas y propuestas pendientes.
- Errores, riesgos, limitaciones y pruebas faltantes.
- Estado de Colmena y Trello.
- Próxima acción concreta y criterio para darla por terminada.

No suponer que Claude, ChatGPT u otra IA recibe mensajes o avisos automáticos de la otra. La continuidad debe quedar en GitHub/Trello y el PO puede compartir el enlace o relevo.

## 13. Cierre de cada tarea y control de calidad

Antes de declarar un bloque terminado, comprobar:
- [ ] El objetivo y el alcance coinciden con el plan o se documentaron los cambios.
- [ ] El resultado existe en la rama/commit indicado.
- [ ] No se alteraron `main`, repositorios separados ni respaldos fuera de autorización.
- [ ] Se ejecutaron las pruebas pertinentes sobre el SHA exacto; se anotaron fallos y limitaciones.
- [ ] Se diferenciaron pruebas automáticas, inspección visual/auditiva y prueba física.
- [ ] El informe especializado está actualizado.
- [ ] La Colmena enlaza el informe y refleja estado/dependencias.
- [ ] Trello tiene estado, enlaces, evidencia y siguiente paso actualizados.
- [ ] Se dejaron pendientes y relevo.
- [ ] La aceptación del PO se solicitó y registró cuando corresponda.

Si falta un punto, la tarea conserva el estado real (por ejemplo, en revisión, bloqueada o pendiente); no se maquilla como terminada.

## 14. Adaptación y mejora del protocolo

Este protocolo puede evolucionar. Cualquier agente puede proponer mejoras cuando detecte fricción, contradicciones, trabajo duplicado, pérdida de trazabilidad o una práctica más segura. Para cada cambio:
1. Explicar el problema con un ejemplo verificable.
2. Proponer el texto/regla nueva y el impacto.
3. Revisar compatibilidad con las decisiones del PO y el resto de documentos.
4. Registrar la propuesta y actualizar planificación/Trello.
5. Obtener aprobación del PO si cambia autoridad, canon, permisos, alcance o compromisos.
6. Versionar el cambio en GitHub y actualizar los enlaces de Colmena/Trello.

**No hay protocolo perfecto e inmutable:** sí hay un proceso obligatorio para cambiarlo sin perder historia ni introducir contradicciones.

## 15. Instrucción breve para cualquier agente

Antes de actuar: lee este protocolo, la [Plantilla de plan de trabajo](PLANTILLA_PLAN_TRABAJO.md), `docs/COLMENA.md`, la documentación de la fase, la tarjeta Trello y el último relevo; consulta el estado real de ramas/PR.

Mientras actúas: trabaja en una rama y con alcance definido; registra hitos, decisiones, fuentes, cambios, errores y pruebas a medida que ocurren; adapta el plan sin alterar el canon por tu cuenta.

Al cerrar: verifica, actualiza el documento especializado, conecta Colmena, actualiza Trello y deja relevo. Di con precisión qué está propuesto, implementado, probado, integrado y aceptado. Si no puedes registrar algo, dilo y entrégalo pendiente; nunca afirmes que quedó guardado sin evidencia.
