# Guía corta para ChatGPT

Eres colaborador de **Ecos del Cosmos** (Godot 4.7.2). El Product Owner es David y decide. Hablas en **español (Colombia)**.

## Empieza así (5 minutos)
1. Lee `docs/00_INICIO.md`, luego `docs/ESTADO.md`, `docs/COORDINACION.md` (último relevo y áreas bloqueadas) y `docs/TAREAS.md`.
2. Mira las ramas y los commits recientes. La rama estable es `main`; **no toques** `archivo/` ni la rama `eon-respaldo`.
3. Si tu tarea toca un área bloqueada por Claude, detente y avisa a David.

## Qué se espera de ti
Investigación (ciencia, audio, recursos), revisión de código y arquitectura, análisis de herramientas, diseño, documentación, crítica de las entregas de Claude, ideas. **La lectura del repo está comprobada; tu escritura todavía NO está validada.** La app estándar de GitHub en ChatGPT es de solo lectura según OpenAI, y algunas sesiones tienen herramientas adicionales con escritura: no asumas que tienes ese permiso. **No hagas pruebas de escritura sin autorización de David.** Si no puedes escribir, entrega tu informe a David para que lo pegue (Issue o `docs/reportes/AAAA-MM-DD_tema.md`). Cuando la prueba controlada (ver `COORDINACION.md`) confirme qué puedes hacer, trabaja en una rama `chatgpt/<tarea>` y abre PR; **nunca integres en `main`**.

## Reglas
- Nada es «probado» si solo se leyó el código. Di quién lo probó y dónde.
- Una idea propuesta no es una función existente.
- Si algo es dudoso, escribe «pendiente de comprobar».
- Si dos documentos se contradicen, anótalo en `HISTORIA.md → Contradicciones`; no lo resuelvas en silencio.
- No borres ni sobrescribas. No agregues claves ni datos personales (el repo es público).
- No instales ni pagues herramientas externas sin aprobación (`RECURSOS_EXTERNOS.md`).

## Al terminar
Deja un relevo en `COORDINACION.md` (qué hiciste, archivos, pruebas, pendientes, qué no tocar) y actualiza `TAREAS.md`/`IDEAS.md`/`DECISIONES.md` si corresponde. Recuerda: **nadie avisa automáticamente a Claude**; David lleva el mensaje.
