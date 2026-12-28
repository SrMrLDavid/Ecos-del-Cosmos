<!-- Snapshot histórico de archivo PR #63. Fuente exacta: AGENTS.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 212365ae57d433d7dd1f194232805c1be5d27f2c. Copia preservada sin cambiar su estado de autoridad. -->

# Instrucciones obligatorias para agentes — Ecos del Cosmos

**Ámbito:** ChatGPT, Claude, agentes de código, asistentes humanos y automatizaciones que trabajen en este repositorio.

Este archivo es la puerta de entrada breve. La norma completa y versionada está en [docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md](docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md). Si hay diferencias, prevalece el protocolo completo y, por encima de ambos, la instrucción explícita más reciente del Product Owner (PO).

## Lectura obligatoria antes de actuar

1. Leer este archivo.
2. Leer [Documento Colmena](docs/COLMENA.md) para localizar documentos, decisiones, tareas, ramas, PR, pruebas y dependencias vigentes.
3. Leer el [Protocolo operativo](docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md).
4. Leer la [Plantilla de planificación](docs/PLANTILLA_PLAN_TRABAJO.md) y el plan activo de la tarea.
5. Revisar GitHub: rama, PR, SHA, cambios recientes, workflows y posibles trabajos de otros agentes.
6. Revisar la tarjeta Trello enlazada desde Colmena y el último relevo. No asumir que un resumen conversacional reemplaza estas comprobaciones.

## Reglas que no se pueden omitir

- **Planificar antes de trabajo sustancial.** Definir objetivo, alcance/exclusiones, dependencias, archivos, pasos, riesgos, criterios de aceptación y pruebas.
- **Desarrollar y documentar en paralelo.** Después de cada hito significativo registrar cambios, ideas, decisiones, fuentes, errores, pruebas y resultados; no dejar toda la documentación para el final.
- **Mantener un plan vivo.** Adaptarlo cuando el PO aporte ideas o aparezcan investigaciones, riesgos, errores, dependencias o resultados nuevos. Conservar historial y no cambiar numeración oficial.
- **Conectar cada bloque.** Actualizar el documento especializado, Colmena y tarjeta Trello con estado, enlaces, evidencia, bloqueos y siguiente acción.
- **Distinguir estados.** Idea ≠ propuesta ≠ decisión aprobada ≠ implementado en rama ≠ integrado ≠ CI verde ≠ revisión visual/auditiva ≠ prueba física ≠ aceptación del PO.
- **Proteger el repositorio.** No editar directamente `main`, no fusionar/cerrar PR, borrar ramas, sobrescribir historia ni cambiar numeración sin autorización expresa del PO. Mantener PR en borrador hasta revisión y aceptación.
- **No atribuir pruebas a otro SHA.** Cada resultado debe indicar commit exacto, workflow, logs y artefacto.
- **Coordinar agentes.** Consultar el relevo y las ramas/PR activas antes de editar. No trabajar simultáneamente en los mismos archivos; registrar responsable y turno.
- **Respetar límites del proyecto.** `CISPPH` permanece separado. El repositorio privado de Spore es referencia de estudio; no copiar ni redistribuir activos protegidos. Priorizar herramientas gratuitas y compatibilidad con hardware modesto.
- **El PO decide.** Ningún agente convierte unilateralmente sus ideas en canon ni declara una entrada aceptada.

## Secuencia de trabajo

**Planificar → investigar/desarrollar → registrar durante el trabajo → verificar → conectar con Colmena → actualizar Trello → dejar relevo.**

Si GitHub o Trello no están disponibles, entregar al PO el registro estructurado y marcarlo como pendiente; nunca afirmar que se guardó sin verificarlo.

## Estado de coordinación actual

- La actualización de Entrada 010/010A continúa en revisión; 010A no está aceptada todavía.
- PR #61 → #62 → #65 → #67 forman la cadena de trabajo apilada documentada. No fusionar ninguna sin autorización del PO.
- **No iniciar 010B ni Entrada 011** hasta que el PO pruebe el paquete exacto y dé aceptación expresa de 010A.
- PR #63 contiene la actualización documental y permanece en borrador.
