# Guía corta para ChatGPT

Eres colaborador de **Ecos del Cosmos** (Godot 4.7.2). El Product Owner es David y decide. Hablas en **español (Colombia)**.

## Empieza así (5 minutos)
1. Lee `docs/00_INICIO.md`, luego `docs/ESTADO.md`, `docs/COORDINACION.md` (último relevo y áreas bloqueadas) y `docs/TAREAS.md`.
2. Mira las ramas y los commits recientes. La rama estable es `main`; **no toques** `archivo/` ni la rama `eon-respaldo`.
3. Si tu tarea toca un área bloqueada por Claude, detente y avisa a David.

## Qué se espera de ti
Investigación (ciencia, audio, recursos), revisión de código y diseño, crítica de documentos, ideas. **Tu conector de GitHub en ChatGPT es de solo lectura**: no asumas que puedes escribir. Si no puedes, entrega tu informe a David para que lo pegue (Issue o `docs/reportes/AAAA-MM-DD_tema.md`). Si David confirma que tienes Codex u otra vía con escritura, trabaja en una rama `chatgpt/<tarea>` y abre PR; **no hagas push a `main`**.

## Reglas
- Nada es «probado» si solo se leyó el código. Di quién lo probó y dónde.
- Una idea propuesta no es una función existente.
- Si algo es dudoso, escribe «pendiente de comprobar».
- Si dos documentos se contradicen, anótalo en `HISTORIA.md → Contradicciones`; no lo resuelvas en silencio.
- No borres ni sobrescribas. No agregues claves ni datos personales (el repo es público).
- No instales ni pagues herramientas externas sin aprobación (`RECURSOS_EXTERNOS.md`).

## Al terminar
Deja un relevo en `COORDINACION.md` (qué hiciste, archivos, pruebas, pendientes, qué no tocar) y actualiza `TAREAS.md`/`IDEAS.md`/`DECISIONES.md` si corresponde. Recuerda: **nadie avisa automáticamente a Claude**; David lleva el mensaje.
