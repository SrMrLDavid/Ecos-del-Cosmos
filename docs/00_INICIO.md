# Ecos del Cosmos — punto de entrada (leer primero)

Este es el mapa de la memoria del proyecto. Lo leen Claude, ChatGPT y el Product Owner (PO, David). **La memoria vive en este repositorio**; ninguna IA recuerda nada entre sesiones por sí sola.

| Memoria | Archivo | Para qué sirve |
|---|---|---|
| A. Contexto maestro | `CONTEXTO_MAESTRO.md` | Visión, pilares, límites técnicos. Cambia poco. |
| B. Estado actual | `ESTADO.md` | Qué existe de verdad hoy, qué falla, qué sigue. |
| C. Historia y bitácora | `HISTORIA.md` (resumen y contradicciones), `REGISTRO_DE_VERSIONES.md` (ORIGIN), `../PROGRESO.md` (bitácora EON), `../archivo/GENESIS/documentos/` (bitácora GENESIS) | Qué pasó, cuándo, con qué evidencia. |
| D. Ideas | `IDEAS.md` | Propuestas con su estado y procedencia. Una idea no es una función. |
| E. Decisiones | `DECISIONES.md` | Por qué se eligió algo, alternativas, consecuencias. |
| F. Tareas y problemas | `TAREAS.md` | Prioridades, dependencias, riesgos. |
| G. Coordinación entre IA | `COORDINACION.md` | Relevo, bloqueos de áreas, canal GitHub, roles. |
| Contenido científico | `CONTENIDO_CIENTIFICO.md` | Material de diseño con clasificación científica y estado de validación. |
| Recursos externos | `RECURSOS_EXTERNOS.md` | Herramientas y flujos de producción evaluados; procedencia de cada recurso. |
| Guía corta para ChatGPT | `GUIA_CHATGPT.md` | Lo mínimo para empezar sin leer todo. |

Documentos de diseño que ya existían y se reutilizan sin duplicarlos: `ORIGIN_001.md` (plan de la versión), `HOJA_DE_RUTA.md`, `DISENO_PROTOCELULA.md`, `DISENO_EDITOR_CRIATURA.md` (concepto aprobado), `INVENTARIO_ARCHIVOS_ANTIGUOS.md` (ZIP de entradas antiguas), `PLAN_REVISION_CHATGPT_CICLICA.md` (PR #8, sin integrar), `DISENO_CONTINUIDAD_ESCALAS.md`, `CALIDAD_VISUAL_Y_RENDIMIENTO.md`, `ARQUITECTURA.md`, `AUDITORIA.md`, `INVENTARIO_RECURSOS.md`.

## Reglas de veracidad (valen para toda IA y toda generación)
1. Nada se marca «probado» si solo se revisó el código. Se escribe **quién lo probó, dónde y cómo** (PC headless / PC real / Moto g54).
2. Una idea propuesta no aparece como función existente.
3. Lo que no se pudo verificar se escribe «pendiente de comprobar».
4. Si dos documentos se contradicen, se registra en `HISTORIA.md → Contradicciones`, con fuentes. No se resuelve en silencio.
5. Nada se borra ni se sobrescribe sin que el PO lo pida. GENESIS y EON se conservan.
6. El PO tiene la última palabra. Nada queda «asignado definitivamente» sin su revisión.

## Rutina al empezar una tarea
1. `git fetch` y mira ramas y commits recientes (`git log --oneline -15`, `git branch -a`).
2. Lee `ESTADO.md`, `COORDINACION.md` (último relevo y **áreas bloqueadas**) y `TAREAS.md`.
3. Si tu tarea toca un área bloqueada por la otra IA, **detente** y avisa al PO. No fuerces.
4. Reserva tu área en `COORDINACION.md` y trabaja en tu rama (`claude/<tarea>` o `chatgpt/<tarea>`).

## Rutina al terminar
1. Registra en `COORDINACION.md` (relevo): qué hiciste, archivos, pruebas (quién y dónde), pendientes, qué no tocar.
2. Actualiza `ESTADO.md`, `TAREAS.md`, y si aplica `IDEAS.md`, `DECISIONES.md`, `REGISTRO_DE_VERSIONES.md`.
3. Libera tu área. Abre PR a `main` (el PO decide la integración).

**No se afirma vigilancia continua del repositorio.** Cada IA solo ve el repositorio cuando se le pide trabajar. Ver `COORDINACION.md → Qué puede y qué no puede cada IA`.
