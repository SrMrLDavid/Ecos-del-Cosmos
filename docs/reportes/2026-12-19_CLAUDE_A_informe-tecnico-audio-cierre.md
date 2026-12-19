# Informe A (Claude) — Aborto al cerrar la prueba de audio (PR #53)

**Fecha:** 2026-12-19 · **Autor:** Claude (revisión independiente solicitada por el PO) · **Base revisada:** rama `chatgpt/ORIGIN001-010A6.1-cierre-audio-20261218`, SHA `4374607a927a2bab643516b066da0f446b842680`.
**Alcance:** diagnóstico y propuesta. **No modifiqué el PR #53 ni ninguna rama de ChatGPT.** Las correcciones probadas se hicieron en una copia temporal local y no se subieron.

## 1. Resumen
- **Causa raíz (comprobada con reproductor independiente):** el aborto no viene del audio, de los buses ni de `AudioServer`. Viene de **tareas de `WorkerThreadPool` creadas con una lambda de GDScript cuyo identificador nunca se espera** (`wait_for_task_completion`). Al cerrar, Godot 4.7.2 aborta (código 134). Con un `Callable` de método en lugar de lambda, la misma tarea no aborta.
- **Cómo se llega a perder el identificador en nuestro código:** `Sonido.preparar()` → `Nodo.precargar_efectos()` hace `_pre_tareas.clear()` antes de lanzar las tareas. El autoload `Cargador._ready()` ya llamó a `Sonido.preparar()` al arrancar; la prueba de audio lo vuelve a llamar. La segunda llamada **borra los identificadores de las tareas de la primera, que aún pueden estar en vuelo**, así que nadie las espera.
- **Dónde está el defecto:** en **nuestro código** (`precargar_efectos` no es idempotente) y, en segundo plano, en que el arnés de pruebas llama dos veces a una función que el juego ya llamó. El juego real no llama dos veces a `preparar()`, y no abortó al cerrar en mis ejecuciones de `aviso` y `menú` (ver §3). El comportamiento de Godot con tareas no esperadas es un riesgo de motor, pero lo disparamos nosotros.
- **Corrección mínima probada:** una línea al inicio de `precargar_efectos()` (`if not _pre_tareas.is_empty(): return`). Con ella la prueba de audio termina con código **0 y `Fallos: 0`** en 3 de 3 ejecuciones, **sin cambiar lambdas, buses ni reproductores**.
- **El defecto es anterior al trabajo de ChatGPT:** también aborta en mi rama E007 (`claude/origin001-e007`, Build #8). La arquitectura de buses/voces/AudioStreamPlayer3D que ChatGPT probó no podía arreglarlo.

## 2. Qué comprobé y cómo (todo ejecutado por mí, Godot 4.7.2-stable Linux, el mismo binario que el de CI)
| # | Comprobación | Resultado |
|---|---|---|
| 1 | Reproducir en el SHA `4374607`: `escenas_prueba_audio.tscn` con `--headless --audio-driver Dummy` | `Fallos: 0` y **rc=134**. Con gdb: SIGSEGV, mismas direcciones que el CI (`0x958700`, global `0x9012a48`, `mutex=0x1c0`). Es el mismo binario. |
| 2 | Misma prueba **con ventana** (xvfb + OpenGL3) | rc=134 ambas veces: no es un problema de modo headless |
| 3 | Mi rama E007 (anterior a los cambios de ChatGPT) | rc=134 en 3 de 3: el defecto ya existía |
| 4 | Aislar: solo `Sonido.preparar()` en una escena | rc=134. Sin `preparar` (escena vacía, solo buses, solo recetas, solo nodo sin precarga): rc=0 |
| 5 | Sustituir la lambda de la tarea por un método (`add_task(_tarea_vacia)`) | rc=0 |
| 6 | **Reproductor mínimo sin audio ni código del juego** (carpeta `docs/diagnosticos/audio_cierre_20261219/`) | lambda sin esperar → **134**; método sin esperar → **0**; método con `bind` sin esperar → 0; lambda esperada → 0 |
| 7 | Tareas con lambda que **sí** se esperan (sondeo con `is_task_completed` + `wait_for_task_completion`, una o muchas) | rc=0 |
| 8 | En el SHA `4374607`, añadir solo `if not _pre_tareas.is_empty(): return` al inicio de `precargar_efectos()` | **rc=0 y `Fallos: 0`, 3 de 3** |
| 9 | En el SHA `4374607`, cambiar las dos lambdas por métodos estáticos con `bind` (sin la guarda) | rc=0 y `Fallos: 0`, 3 de 3 |
| 10 | Control: `aviso.tscn` y `menu.tscn` del juego real, 8 s, xvfb | rc=0 ambos |
| 11 | Las otras 18 suites de script de #53 (arquitectura, célula, núcleo, persistencia, física, jugable, microbios, componentes, carga, cinemática, detector 34/34, microcinemática, traspaso, tema, genoma/dieta, universo, planeta, plataforma, criatura) y las 3 suites de escena (navegación, pausa, pantalla) | todas rc=0 y 0 fallos. Esto reproduce independientemente lo que dice el CI, salvo audio |

## 3. Por qué pasa solo en la prueba de audio
`Cargador._ready()` (autoload) llama `Sonido.preparar()` → `precargar_efectos()` lanza ~10 tareas con lambda. `prueba_audio._ready()` llama otra vez `Sonido.preparar()`. En `precargar_efectos`, `_pre_tareas.clear()` descarta los identificadores de la primera tanda. Esas tareas se ejecutan, pero **nadie hace `wait_for_task_completion` sobre ellas**. `_exit_tree()` solo espera lo que sigue en `_pre_tareas`.
Las demás suites no llaman `preparar()` dos veces. Por eso solo la de audio aborta. En el juego real tampoco hay una segunda llamada (`grep`: solo `cargador.gd` llama a `Sonido.preparar()`).

## 4. Qué es hecho y qué es hipótesis
**Comprobado:** lo de las tablas §2 (rc observados, diferencia lambda/método, efecto de la guarda, existencia en E007).
**Hipótesis (no comprobada, sin símbolos del motor):** *por qué* una lambda no esperada aborta pero un método no. Mi explicación más probable es que, al cerrar, `WorkerThreadPool` libera las tareas pendientes y destruye su `Callable`; el `Callable` de una lambda de GDScript toca un singleton del lenguaje que ya fue destruido, y de ahí el `mutex` en `0x1c0` de un puntero nulo. **No identifiqué el objeto ni el método concretos.** Intenté consultar el código fuente del motor y no tuve acceso. Un aborto por una causa distinta que se manifiesta igual no está descartado, aunque el diferencial lambda/método con un reproductor sin audio hace poco probable que dependa del audio.
**No es #124217:** coincido con ChatGPT: nada de lo que probé usa el hilo de mezcla de audio.
**No comprobado:** si en un Windows real el cierre por el botón de la ventana puede abortar. En mis ejecuciones de `aviso` y `menu` (xvfb, Dummy) no. No probé Android ni PC antiguo.

## 5. ¿Error conceptual en la arquitectura de sonido?
No en la separación de buses ni en tener un nodo propio. Sí hay **tres puntos frágiles** que conviene corregir:
1. `precargar_efectos` no es idempotente y pierde los identificadores de tareas en vuelo.
2. Se usan lambdas dentro de tareas de hilos. Un método estático con `bind` evita la clase de fallo del motor que hemos visto y hace explícito qué datos entran y salen de cada hilo.
3. Hay dos dueños de "preparar el sonido" (autoload y prueba). Debería ser seguro llamar a `preparar()` N veces.

## 6. Qué solución recomiendo (no aplicada; espero tu autorización)
1. **Idempotencia:** `if not _pre_tareas.is_empty(): return` al inicio de `precargar_efectos()`. Es el arreglo de la causa probada.
2. **Defensa en profundidad:** pasar las dos tareas (`efecto` y `ambiente`) de lambda a métodos estáticos `Sonido._tarea_efecto(cont, receta, sem)` y `_tarea_ambiente(...)` con `.bind(...)`. Verificado (fila 9).
3. **Esperar siempre antes de olvidar:** si algún día hace falta relanzar, esperar las tareas en curso antes de `clear()`.
4. **No hacen falta:** bloqueo global del `AudioServer`, cambios de buses, ni eliminar `AudioStreamPlayer3D`. Ninguno interviene en la causa; los cambios de #53 en esa dirección no son dañinos, pero no se justifican por este fallo. Decídelo ChatGPT; yo no los revierto.
5. **No relajar CI.** El CI actual, según `COORDINACION_CHATGPT_010A_010B.md`, trata el código 134 como «advertencia». Eso contradice `PROCESO_ACEPTACION_Y_PAQUETE_010A.md` §2 («Las suites de diagnóstico no pueden convertir abortos o salidas no nulas en un éxito»). Tras la corrección, la prueba de audio debería **exigir código 0**.

## 7. Pruebas adicionales para confirmar sin ocultar nada
- **Regresión directa:** que `prueba_audio` llame `Sonido.preparar()` **dos veces** y verifique al final que no queda ningún identificador de tarea sin esperar (por ejemplo una función `Sonido.tareas_pendientes()` que cuente identificadores sin esperar, o comprobar `_pre_tareas.size()` tras esperar).
- **Mutación:** quitar la guarda debe volver a producir 134 (ya lo observé: es la situación actual).
- **Código de salida:** el workflow debe fallar con cualquier código distinto de 0, también en la prueba de audio.
- **Repetición:** 5 ejecuciones seguidas en CI y localmente (yo hice 3).
- **Cierre real:** abrir el juego en PC (ventana), pasar por menú y cerrar con el botón de la ventana; comprobar el código de salida. Hasta hacerlo, es lo que más falta por verificar.
- **Moto g54 / PC antiguo:** sin probar.

## 8. Sobre mi propio trabajo
En E007 yo entregué la Build #8 con este defecto. En mi sesión anterior arreglé una corrupción de memoria al cerrar y anoté «3 ejecuciones limpias», pero **no tengo registro de haber comprobado el código de salida de la escena de audio**; lo que comprobé fue la ausencia del error `free(): invalid pointer`. Hoy el aborto se reproduce en esa rama. Era mi fallo de verificación.

## 9. Límites de esta revisión
Un solo binario (el de CI) en Linux; software de render; audio Dummy; sin símbolos nativos; sin escuchar nada; sin Windows, Android ni PC antiguo.
