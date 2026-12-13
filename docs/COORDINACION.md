# Coordinación entre IA (G)

PO: David (decide). Colaboradores: Claude, ChatGPT. Ver rutinas de inicio y fin en `00_INICIO.md`.

## Qué puede y qué no puede cada IA (verificado el 2026-12-12)
**Claude (este entorno).** Lee y escribe el repositorio, ejecuta Godot sin pantalla (`--headless`) y las suites, hace commits y sube ramas a `origin`. Por la API REST de GitHub (`gh api`) **leyó** correctamente el repo, ramas, issues, PRs y etiquetas. **No puede**: subir etiquetas Git (el proxy corta la conexión), usar GraphQL (`gh issue list` falla con 403), ni oír audio ni probar en el Moto g54. Crear Issues, PR en borrador y etiquetas por REST **funcionó** (ver «Resultado de la prueba de escritura»).
**ChatGPT.** Según la ayuda de OpenAI, el conector de GitHub en ChatGPT es **solo lectura** («only lets you read from your repositories to analyze and search your code»); para generar o subir código remite a **Codex**. La disponibilidad «varía por plan, espacio de trabajo y superficie» (chat, investigación profunda, agente). Puede iniciar tareas desde eventos de PR en repos github.com, pero eso no es que escriba en GitHub. Un foro de OpenAI reporta casos en que Codex crea PR por el conector y otros en que un `git push` desde su shell se bloquea. **Pendiente de comprobar con el PO:** qué plan y qué superficie usa ChatGPT para este proyecto, y si tiene Codex.
**Nadie** recibe avisos automáticos de lo que hace el otro. **El PO es el mensajero**: cuando una IA deja algo, el PO le dice a la otra «lee `docs/00_INICIO.md` y el último relevo».
**Aviso:** el repositorio es **público**. Cualquiera puede leerlo. No guardar claves, tokens ni datos personales. El PO puede cambiarlo a privado (ver «Preguntas para el PO»).

## Canal de comunicación (lo más simple y fiable primero)
1. **Archivos en el repositorio = fuente de verdad.** El relevo (abajo) y `TAREAS.md` son lo que lee la otra IA. Funciona aunque ChatGPT solo tenga lectura.
2. **Ramas y Pull Requests = entrega de trabajo.** Claude trabaja en `claude/<tarea>`, ChatGPT en `chatgpt/<tarea>` (si puede escribir). Nada entra a `main` sin PR; **integra el PO**.
3. **Issues = bandeja de asuntos** (plantillas en `.github/ISSUE_TEMPLATE/`): `tarea`, `informe`, `revision`. Etiquetas propuestas: `claude`, `chatgpt`, `po`, `bloqueado`, `listo-para-revision`, `ciencia`, `audio`, `rendimiento`, `arte`, `docs`.
4. **Si ChatGPT no puede escribir en GitHub:** entrega su informe al PO en el chat; el PO lo pega como comentario en el Issue o como archivo `docs/reportes/AAAA-MM-DD_<tema>.md`, y Claude lo lee al empezar la siguiente tarea. Es manual pero seguro.
5. **GitHub Projects** (tablero): útil para el PO, pero el conector de ChatGPT es de solo lectura y GraphQL está bloqueado para Claude, así que **no se usa como fuente de verdad**; se podría crear a mano más adelante. Para PR de Claude: subir rama y `gh api repos/…/pulls`.

## Evitar conflictos
- **Una tarea = un responsable, un objetivo, un alcance, una lista de archivos.** Se escribe en la tabla de áreas antes de empezar.
- **Áreas bloqueadas:** quien trabaja un área la anota aquí; la otra IA no la toca hasta que se libere. Si hay duda, se detiene y pregunta al PO.
- **Nadie borra** funciones o archivos sin que el PO lo pida; antes de editar un sistema se lista lo que ya hace y se vuelve a ejecutar su prueba (lección de GENESIS-E023).
- Los experimentos van en rama y se marcan «experimento»; no se mezclan con sistemas estables sin documentarlo.
- Si dos cambios chocan: no se sobrescribe; se detiene y se resuelve con el PO.

### Áreas bloqueadas ahora
| Área | Archivos | Responsable | Rama | Desde | Estado |
|---|---|---|---|---|---|
| Documentación de memoria y coordinación | `docs/00_INICIO.md`, `docs/{CONTEXTO_MAESTRO,ESTADO,HISTORIA,IDEAS,DECISIONES,TAREAS,COORDINACION,RECURSOS_EXTERNOS,GUIA_CHATGPT}.md`, `AGENTS.md`, `CLAUDE.md`, `.github/` | Claude | `docs/memoria-y-coordinacion` | 2026-12-12 | En revisión por el PO |
| Código del juego (`juego/`) | — | nadie | — | — | Libre. No hay desarrollo en curso hasta que el PO apruebe. |
| Respaldos (`archivo/`, rama `eon-respaldo`) | todo | **nadie** | — | — | Protegido: solo lectura |

## Relevo (más reciente arriba)
### 2026-12-12 · Claude · tarea documental
- **Tarea:** sistema de memoria y coordinación (sin tocar código del juego). **Rama:** `docs/memoria-y-coordinacion`.
- **Hecho:** PR #1 (borrador), Issue #2 y 9 etiquetas creados; los archivos de `00_INICIO.md`, historia con 9 contradicciones, plantillas de Issues/PR, `AGENTS.md`, `CLAUDE.md`. Se corrigió el título «001-025» y la frase «2D, 2.5D y 3D» del README.
- **Pruebas:** no aplican al código. Se verificó que los enlaces entre documentos existen (script) y que las suites del juego siguen en 0 fallos tras el commit anterior.
- **Pendiente:** revisión del PO; respuestas a «Preguntas para el PO».
- **No tocar:** `archivo/`, rama `eon-respaldo`, `juego/` (sin desarrollo en curso).
### 2026-12-12 · Claude · ORIGIN001-E002
- Rama `main`, commits `a85bfa6` (docs) y `13623c4` (código y datos). Archivos: `juego/datos/*.json`, `scripts/nucleo/datos.gd`, `mundo_micro.gd`, `decorado_micro.gd`, `genoma.gd`, `escala.gd`, `pruebas/prueba_arquitectura.gd`. Pruebas en PC headless: 0 fallos. Moto g54: sin probar. Pendiente: Entrada 003.

## Roles (propuesta; el PO decide)
| Rol | Quién | Nota |
|---|---|---|
| Product Owner: visión, prioridades, aprobaciones, pruebas como jugador | David | Última palabra |
| Arquitectura, programación, QA automática, documentación | Claude (principal) | Puede ejecutar Godot en la nube |
| Investigación, revisión de código y diseño, crítica científica, ideas | ChatGPT (principal) | Código solo si se confirma Codex u otro medio con escritura |
| Producción y planificación | PO con ayuda de ambos | `TAREAS.md` |
| Diseño de niveles/etapas, narrativa | PO decide; ambos proponen | |
| Audio (diseño y escucha) | Diseño: ambos; **escucha y aprobación: PO** | Nadie puede escuchar en la nube |
| Accesibilidad, localización | Ambos; revisión del PO | Hoy solo español |
| Rendimiento | Claude implementa; **PO mide en el Moto g54** | |
| Seguridad y privacidad | Ambos; PO decide visibilidad del repo | Repo público hoy |
| Publicación y mantenimiento | PO | Aún no hay fecha |
| Arte y recursos | Ver `RECURSOS_EXTERNOS.md` | PO aprueba gasto |

## Propuesta inicial de reparto (NO asignada; el PO la revisa)
- **Claude:** T-003, T-004, T-005, T-009, T-010, T-011, T-012 (programación, pruebas automáticas, builds).
- **ChatGPT (investigación/revisión, sin escribir código del juego):** R-01, R-02, R-03, R-04, R-05 y revisión de PR de Claude (lectura).
- **PO:** pruebas en el Moto g54, escucha de audio, T-013, aprobaciones, decisiones sobre gasto y visibilidad.
- **Cualquiera de los dos, según se confirme la capacidad de ChatGPT:** T-007 (audio), T-008 (guion).

## Resultado de la prueba de escritura en GitHub
Ejecutada por Claude el 2026-12-12 con `gh api` (REST) sobre este repositorio:
- **Funcionó:** subir rama, crear un PR en borrador (#1), crear etiquetas (`claude`, `chatgpt`, `po`, `bloqueado`, `listo-para-revision`, `ciencia`, `audio`, `rendimiento`, `arte`) y crear un Issue (#2).
- **No funciona / sin probar:** `gh issue list` y similares (usan GraphQL, bloqueado, 403); subir etiquetas Git; comentar en Issues y GitHub Projects **sin probar** (no se creó ningún tablero).
- **Lectura de ChatGPT:** no se pudo comprobar desde aquí. Que ChatGPT lea PR e Issues depende de su conector; **pendiente de comprobar con el PO**.
- Comando de referencia para Claude: `gh api repos/SrMrLDavid/Ecos-del-Cosmos/issues -f title=… -f body=…` y `…/pulls -f head=<rama> -f base=main …`.

## Preguntas para el PO
1. ¿Qué plan y qué superficie de ChatGPT usas (chat, investigación profunda, agente, Codex)?
2. ¿Dejamos el repositorio público o lo pasamos a privado? (ChatGPT lo lee igual si lo autorizas.)
3. ¿Confirmas la nomenclatura `EON-E0NN` / `GENESIS-E0NN` / `ORIGIN001-E0NN` y las contradicciones C-02, C-04, C-08?
4. ¿Apruebas el esquema de ramas y PR (D-12) y las etiquetas?
