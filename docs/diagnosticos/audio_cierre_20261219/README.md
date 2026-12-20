# Reproductor mínimo del aborto al cerrar (Godot 4.7.2)

`repro_tareas_sin_esperar.gd.txt` es un script de una escena vacía **sin audio, sin buses y sin código del juego**.
Uso (proyecto vacío con una escena raíz `Node` que tenga ese script):
`godot --headless --audio-driver Dummy --path . res://w6.tscn -- <modo>`

| modo | resultado observado (Godot 4.7.2-stable, Linux, 2026-12-19) |
|---|---|
| `lambda_sin_esperar` | código de salida **134** (SIGABRT/SIGSEGV al cerrar) |
| `lambda_sin_esperar_larga` | **134** |
| `metodo_sin_esperar` | 0 |
| `metodo_bind_sin_esperar` | 0 |
| `metodo_sin_esperar_larga` | 0 |

Conclusión comprobada: una tarea de `WorkerThreadPool` creada con una **lambda de GDScript** y cuyo identificador nunca se espera con
`wait_for_task_completion` provoca el aborto al cerrar el proceso. Con un `Callable` de método no ocurre. No interviene el audio.
Detalle y solución en `docs/reportes/2026-12-19_CLAUDE_A_informe-tecnico-audio-cierre.md`.
