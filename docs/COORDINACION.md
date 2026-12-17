# Coordinación entre IA (G)

PO: David (decide). Colaboradores: Claude, ChatGPT. Ver rutinas de inicio y fin en `00_INICIO.md`.

## Relevo más reciente — 2026-12-17 · ChatGPT · análisis de archivos Spore P1/P2 (PR #33)

- **Solicitud del PO:** revisar dos ZIP grandes que contienen imágenes, datos, modelos, animaciones y scripts; identificar qué puede servir para Ecos del Cosmos y planificar versiones originales/mejoradas.
- **Inventario:** P1 = 15.413 archivos / 1.094.948.714 bytes descomprimidos / SHA-256 `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb`. P2 = 34.581 archivos / 742.233.044 bytes / SHA-256 `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa`.
- **Riesgo de derechos:** los ZIP parecen contener un paquete de datos de Spore. La EULA de EA reserva los derechos sobre activos y componentes y limita copiar, modificar, distribuir y crear obras derivadas. El repositorio es público: **no subir los ZIP ni los recursos originales**. No editar imágenes para ocultar su procedencia ni portar directamente los scripts. Se registran solo metadatos, conteos, categorías, hashes y conceptos generales.
- **Scripts identificados en P2:** `printWiki.py` (indexado de definiciones), `replace.py` (reemplazo textual en ficheros de propiedades) y `ConvertMuscle.py` (perfiles de curvas e interpolación). No se ejecutaron ni tradujeron; el concepto matemático general de perfiles curvos puede inspirar un generador anatómico independiente.
- **PR #33:** https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/33 — borrador abierto, solo documentación. Seis archivos cambiados (dos documentos nuevos y cuatro actualizaciones). Sin integración.
- **Rama:** `chatgpt/spore-archive-analysis-20261217`; base `chatgpt/revision-integral-pre-E010v2-20261217` en SHA `d2c60a3d1c83ac8efd504c48e51316be0e7ea6c9`.
- **Respaldo verificado:** `backup/2026-12-17-before-spore-reference-docs`; idéntico a la base, 0 commits ahead/behind.
- **Entregables:** inventario P1/P2, arquitectura independiente de editor/anatomía/animación/efectos, actualización de Ideas, Recursos externos y Tareas.
- **Ideas registradas:** I-025 a I-028 (editor anatómico con restricciones, perfiles anatómicos por curvas, recetas de efectos, catálogo de descubrimientos). Son propuestas, no implementaciones ni nuevas decisiones del PO.
- **Estado de ejecución:** no se extrajo ni subió ningún activo binario, no se ejecutó ni copió código de los scripts, no se generó imagen derivada, no se ejecutó Godot y no se modificó `juego/`.
- **Coordinación:** Claude está preparando ORIGIN 001 E010 v2. ChatGPT continúa solo documentación/investigación; T-ARCH-01 y cualquier modificación de código/recursos esperan una declaración expresa del PO después de que Claude entregue E010 v2.


## Relevo más reciente — 2026-12-17 · ChatGPT · documentación previa a E010 v2 (PR #32)

- **Base documental exacta:** rama `claude/e008-evaluacion-y-guion-v1`, commit `bdeea3e1931c0a4266419c3017eec166ce799d2a`.
- **Respaldo creado:** `backup/2026-12-17-before-chatgpt-pre-E010v2-docs`; comparación contra la rama base: `identical`, 0 commits ahead/behind, SHA idéntico `bdeea3e1931c0a4266419c3017eec166ce799d2a`.
- **Rama ChatGPT:** `chatgpt/revision-integral-pre-E010v2-20261217`.
- **PR #32:** https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/32 — borrador, solo documentación, 5 archivos nuevos; base `claude/e008-evaluacion-y-guion-v1`. No integrar automáticamente.
- **Documentos entregados:**
  1. `reportes/2026-12-17_revision_chatgpt_microbio-protocelula-habitats-y-herencia.md`.
  2. `propuestas/2026-12-17_R0-R6_v2_muerte-descendencia-linaje.md`.
  3. `propuestas/2026-12-17_E008_guion_v2_propuesta.md`.
  4. `propuestas/2026-12-17_direccion-sonora-original.md`.
  5. `propuestas/2026-12-17_direccion-artistica-cosmic-handcrafted.md`.
- **Revisión E010p:** se examinó estáticamente el código del ZIP del PO (SHA-256 `ba2bf33b13bb719385b94fe08a1892779093c89ad9d09a75facf45f6cd2a9c46`) y la captura. Hallazgo importante: la propuesta describe deriva con la corriente, pero `Microbios.paso()` no recibe/aplica `flujo_actual`; el movimiento actual es deriva pseudoaleatoria. Además, el comportamiento completo depende de la secuencia de `delta` de `_process`; la semilla garantiza la inicialización y la repetición con la misma secuencia de pasos, no necesariamente trayectorias idénticas a distintas tasas de cuadro. Ver informe para más observaciones.
- **Estado de validación según Claude:** pruebas headless en 0 fallos y coste aproximado ~10 µs en el PC de pruebas; ChatGPT no repitió esos tests. Claude reportó que la importación/caché de clase estaba pendiente de regeneración. Moto G54, PC real y validación manual por el PO siguen pendientes.
- **Audio de referencia del PO:** `Sonidos.zip` (SHA-256 `bc9dad1238413c501bfb8b23543ed210f2f069da64951195c7fbe0a5d051f785`) no se incorpora ni se sube al repo. El PO autorizó usarlo solo para orientación general; no copiar, cortar, samplear, editar ni recrear directamente. El informe de dirección sonora registra solo metadatos técnicos, no una escucha subjetiva.
- **Captura del PO:** examinada visualmente, SHA-256 `eeb43fe43fb943225b3fc9b769b6d9f39bdda7e2b3cf5aba2ee7652eccc47b0c`; no se subió al repositorio.
- **No se hizo:** no se modificó `juego/`, no se ejecutó Godot, no se cambió el PR #31, no se hizo prueba en el Moto G54, no se aprobó el audio, guion o reglas de muerte.
- **Secuencia obligatoria indicada por el PO:** ChatGPT completa documentación → el PO indica a Claude preparar ORIGIN 001 E010 v2 basándose en ella → después de esa entrega, el PO declara expresamente el turno de código de ChatGPT. ChatGPT no modifica código/recursos antes de ese turno.


## Qué puede y qué no puede cada IA (verificado el 2026-12-12)
**Claude (este entorno).** Lee y escribe el repositorio, ejecuta Godot sin pantalla (`--headless`) y las suites, hace commits y sube ramas a `origin`. Por la API REST de GitHub (`gh api`) **leyó** correctamente el repo, ramas, issues, PRs y etiquetas. **No puede**: subir etiquetas Git (el proxy corta la conexión), usar GraphQL (`gh issue list` falla con 403), ni oír audio ni probar en el Moto g54. Crear Issues, PR en borrador y etiquetas por REST **funcionó** (ver «Resultado de la prueba de escritura»).
**ChatGPT** (informado por el PO el 2026-12-12; yo no puedo verificarlo desde aquí). El PO usa **ChatGPT Free desde el navegador, en un chat normal**; no usa Codex ni un entorno de Codex.
| Capacidad | Estado |
|---|---|
| App estándar de GitHub en ChatGPT | La documentación oficial de OpenAI dice que es **solo lectura** («only lets you read from your repositories to analyze and search your code») y remite a Codex para generar o subir código. |
| Lectura del repositorio, de la rama `docs/memoria-y-coordinacion` y del PR #1 | **Comprobada** (el PO la hizo en su sesión). |
| Herramientas adicionales con escritura (crear ramas, archivos, Issues y PR) | **Declaradas por el PO como disponibles en su sesión actual. Escritura todavía no validada contra este repositorio.** |
| Escritura en todas las sesiones, o disponibilidad de Codex | **No se presupone.** La disponibilidad y los permisos dependen de la integración y del entorno, y pueden cambiar de una sesión a otra. |
Por eso el procedimiento funciona **aunque ChatGPT solo pueda leer**, y se aprovecha la escritura solo cuando la prueba controlada (abajo) la confirme. La documentación de OpenAI también dice que la disponibilidad varía por plan, espacio de trabajo y superficie.
**Nadie** recibe avisos automáticos de lo que hace el otro. **El PO es el mensajero**: cuando una IA deja algo, el PO le dice a la otra «lee `docs/00_INICIO.md` y el último relevo».
**Aviso:** el repositorio es **público**. Cualquiera puede leerlo. No guardar claves, tokens ni datos personales. El PO puede cambiarlo a privado (ver «Preguntas para el PO»).

## Canal de comunicación (lo más simple y fiable primero)
1. **Archivos en el repositorio = fuente de verdad.** El relevo (abajo) y `TAREAS.md` son lo que lee la otra IA. Funciona aunque ChatGPT solo tenga lectura.
2. **Ramas y Pull Requests = entrega de trabajo.** Claude trabaja en `claude/<tarea>`, ChatGPT en `chatgpt/<tarea>` (si puede escribir). Nada entra a `main` sin PR; **integra el PO**.
3. **Issues = bandeja de asuntos** (plantillas en `.github/ISSUE_TEMPLATE/`): `tarea`, `informe`, `revision`. Etiquetas propuestas: `claude`, `chatgpt`, `po`, `bloqueado`, `listo-para-revision`, `ciencia`, `audio`, `rendimiento`, `arte`, `docs`.
4. **Si ChatGPT no puede escribir en GitHub:** entrega su informe al PO en el chat; el PO lo pega como comentario en el Issue o como archivo `docs/reportes/AAAA-MM-DD_<tema>.md`, y Claude lo lee al empezar la siguiente tarea. Es manual pero seguro.
5. **GitHub Projects** (tablero): útil para el PO, pero el conector de ChatGPT es de solo lectura y GraphQL está bloqueado para Claude, así que **no se usa como fuente de verdad**; se podría crear a mano más adelante. Para PR de Claude: subir rama y `gh api repos/…/pulls`.

## Reglas aprobadas por el PO (2026-12-12)
Se aprobó el procedimiento: **ramas independientes para Claude y ChatGPT, Pull Requests para presentar cambios y revisión del PO antes de integrar en `main`**, y las etiquetas propuestas. Reglas que se mantienen:
1. Cada tarea tiene un responsable. 2. Cada tarea tiene alcance y archivos identificados. 3. Nadie modifica las áreas reservadas al otro. 4. **Ninguna IA integra directamente en `main`.** 5. Los cambios se revisan antes de incorporarse. 6. Los conflictos se resuelven antes de continuar. 7. Las generaciones y los respaldos anteriores permanecen protegidos.
Además: **no se usa GitHub Projects por ahora** (primero deben bastar `TAREAS.md` y este archivo; se reevaluará), **no se añade otra aplicación de mensajería**, y mientras no haya una automatización comprobada **el PO sigue llevando los informes y resultados de una IA a la otra**. Ninguna IA cambia la configuración del repositorio ni hace pruebas de escritura sin autorización expresa del PO. Ambas IA pueden aportar ideas y cuestionar las propuestas de la otra; ninguna tiene autoridad para cambiar unilateralmente la visión del proyecto.

## Prueba controlada de escritura de ChatGPT (**autorizada por el PO el 2026-12-13**; **hecha**: PR #6 `chatgpt/prueba-escritura`, solo añade un informe; evidencia de que ChatGPT puede crear ramas y PR de documentos. **Pendiente de comprobar:** que pueda subir código a una rama)
Cada IA comprueba **sus propias** capacidades, sin ejecutar acciones simultáneas con la otra. La de Claude ya está documentada abajo; la de ChatGPT es una actividad **separada y aislada**:
1. Rama exclusiva `chatgpt/prueba-escritura` creada desde `main`. **Nunca escribir en `main`.**
2. Crear un archivo pequeño de prueba (nuevo, p. ej. `docs/reportes/2026-12-13_prueba_escritura_chatgpt.md`) con la fecha y las operaciones intentadas. No modificar código del juego ni los documentos principales.
3. Abrir un PR **en borrador** (etiqueta `chatgpt`).
4. Intentar comentar en el Issue #2.
5. Registrar en ese archivo y en el PR una tabla: operación → funcionó / falló / error, y **qué permisos o herramientas fueron necesarios**.
6. Claude no toca esa rama ni hace nada en paralelo; el PO decide si el PR se descarta o se integra.
Hasta que se ejecute, la escritura de ChatGPT sigue **no validada**.

## Visibilidad del repositorio (decisión pendiente del PO; hoy es público y no se cambia)
El PO quiere proteger trabajo, ideas, código y documentación mientras el juego está en desarrollo, y **no ha decidido que sea de código abierto**. Estado medido el 2026-12-12 por lectura: 0 forks, 0 estrellas, 0 observadores. Nadie debe cambiar la visibilidad ni la configuración del repositorio sin autorización expresa del PO.
| | Público (hoy) | Privado |
|---|---|---|
| Quién puede ver el código y los documentos | Cualquiera, y los buscadores; también puede copiarse o hacer fork | Solo quienes el PO invite |
| Forks | Cualquiera puede hacer fork; los forks públicos existentes **permanecen públicos** aunque el original pase a privado (quedan en una red separada) | Los forks privados (permisos: conocimiento general, **verificar**) **siguen privados** si el repo pasa a público (según la documentación de GitHub, consultada 2026-12-12) |
| Si pasa de público a privado | Lo ya copiado o forkeado por terceros **no se puede recuperar**; las estrellas, observadores y algunas funciones de seguridad (gráfico de dependencias, alertas) pueden verse afectadas, según GitHub | — |
| Integración con ChatGPT | La ayuda de OpenAI describe lectura de «sus repositorios»; el acceso a repos privados exige autorizar la integración. **Pendiente de comprobar** con el PO si su sesión puede leer un repo privado | Igual; riesgo: si la autorización no cubre el repo privado, ChatGPT dejaría de leerlo |
| Integración con Claude | Funciona hoy (lectura y escritura por REST con el permiso de esta sesión) | **Pendiente de comprobar** que el permiso de esta sesión se mantiene al cambiar la visibilidad |
| Límites de cuenta y funciones | Gratuito | Los repos privados existen en cuentas gratuitas, pero con límites en funciones y minutos de automatización: **pendiente de comprobar en la documentación oficial de GitHub** antes de decidir |
| Protección de ideas y código | Ninguna técnica (el repositorio **no tiene archivo de licencia**, comprobado por la API; el efecto legal de eso es **pendiente de comprobar**, y un abogado puede aclararlo si importa) | Alta mientras el PO controle los accesos |
Recomendación para decidir (no es decisión): mientras el juego no esté listo y no se haya decidido su licencia, **privado es la opción coherente con proteger el trabajo**. Antes de cambiarlo hay que (1) confirmar que ChatGPT y Claude mantienen el acceso, (2) revisar que no haya claves en el historial, y (3) recordar que lo ya publicado puede estar copiado. Se haría solo con instrucción expresa del PO.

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
| Núcleo de ORIGIN001-E003 (`juego/scripts/nucleo/`, `juego/pruebas/` asociadas, y los consumidores que se adapten) | PR #3 | Claude | `claude/origin001-e003` | 2026-12-13 | **Hecha, en PR #3 (borrador), NO integrada. Nadie más toca `juego/`.** |
| Prueba de escritura de ChatGPT | `docs/reportes/2026-12-13_prueba_escritura_chatgpt.md` (nuevo) | ChatGPT | `chatgpt/prueba-escritura` | autorizada | Por ejecutar; aislada |
| Investigación de ChatGPT (tareas R) | `docs/reportes/*` (archivos nuevos) | ChatGPT | `chatgpt/<tarea>` si puede escribir; si no, entrega por el PO | — | Sin conflicto con `juego/` |
| Respaldos (`archivo/`, rama `eon-respaldo`) | todo | **nadie** | — | — | Protegido: solo lectura |

## Reparto ampliado (instrucción del PO, 2026-12-13 21:43) — pendiente de su confirmación final
Fuente: mensaje del PO + `docs/PLAN_REVISION_CHATGPT_CICLICA.md` de ChatGPT (PR #8, sin integrar). Claude lo aplicó así:
1. **ChatGPT, responsabilidad principal:** investigación y documentación permanentes (ciencia, historia, cosmología, biología, ecología, química, planetología…), con fuentes y con la distinción hecho / hipótesis / extrapolación / ficción; conservar y desarrollar las ideas del PO (ciencia ficción, magia, fenómenos extraordinarios).
2. **ChatGPT, responsabilidad secundaria:** al cerrar cada **bloque de 5 entradas oficiales (005, 010, 015, 020…)** revisa lo construido y prepara mejoras (menús, HUD, criaturas, procedural, universo, audio, optimización), **también con código**, en sus ramas `chatgpt/…` y con PR propios; **Claude revisa y ejecuta las pruebas de Godot**; el PO valida lo visual y el rendimiento real.
3. **Nombre de esas actualizaciones:** «ORIGIN 001 — Actualización complementaria 005A, 005B…, 010A…». **No son entradas oficiales, no renumeran el plan y no cuentan como DB.** No confundir con las entradas 006-009 ni con «DB #n».
4. **Claude:** sigue siendo el único que implementa las entradas oficiales, mantiene la arquitectura, ejecuta Godot, corrige y construye las compilaciones. **Ninguna IA toca `main`, integra sus PR ni sobrescribe a la otra.** Lo que funciona se conserva y se mejora, no se rehace sin necesidad.
5. **Calendario:** 005A ya empezó (informe en PR #8). Mientras Claude hace 006-009, ChatGPT investiga/documenta y **prepara** mejoras sin tocar lo bloqueado. Al cerrar la 010, ChatGPT hace la revisión **010A** y, coordinando antes las áreas libres, prepara sus cambios en ramas independientes.

**ACLARACIÓN DEL PO (2026-12-14 17:16), que MATIZA y prevalece sobre el párrafo siguiente:** ambas IA están autorizadas en general a modificar cualquier archivo del repo (código, escenas, JSON, recursos, pruebas, docs), **pero por turnos, no a la vez**. Mientras el PO no diga expresamente «ahora es el turno de ChatGPT», **Claude es el único que modifica archivos del juego** y ChatGPT investiga, documenta, revisa y propone (puede estudiar código y proponer cambios, no aplicarlos). **Terminar una entrada o un bloque de cinco NO da turno a ChatGPT; publicar una rama como E006 tampoco.** Al declararse un turno: objetivo y archivos exactos, comprobar que Claude no los toca, fijar el estado del repo, respaldo independiente idéntico (rama y SHA anotados, LFS recuperable), trabajo en `chatgpt/…`, commits y PR, Claude revisa y ejecuta pruebas, el PO decide. Si Claude halla errores en un aporte de ChatGPT, informa rama, PR, commit, archivos, error exacto, logs, pasos para reproducir y esperado vs obtenido. Política detallada en el PR #15 de ChatGPT (sin integrar). No hay fecha prevista de turno ni límite definitivo de entradas de ORIGIN 001: no darlos por supuestos.

**Decisión previa del PO (2026-12-14 12:06): régimen flexible, no bloqueos amplios** (leer con la aclaración de arriba: flexible = sin zonas bloqueadas permanentes y con ayuda mutua en revisión, **no** edición simultánea). Textual: «trata de no bloquear cosas, ya que tanto tú como ChatGPT saben más en programación, historia, ciencia y otras cosas, entonces se pueden ayudar»; cada uno puede detectar errores del otro. Por eso el cuadro de abajo **ya no es una prohibición general**, sino el punto de partida. Reglas que se mantienen: (1) antes de editar un archivo que la otra IA pueda estar tocando, se declara en el relevo con **lista exacta de archivos**; (2) cada IA trabaja en su rama y PR en borrador; (3) nadie toca `main` ni integra PR propios; (4) cambios de ChatGPT en `juego/` los revisa Claude y ejecuta las pruebas de Godot antes de que el PO los vea; (5) ChatGPT puede opinar y proponer sobre todo el código y Claude sobre toda la documentación científica; la corrección se hace por PR o comentario, no pisando el archivo del otro. En la práctica: **Claude reserva solo los archivos de la entrada en curso** (se listan en el relevo), el resto está abierto.

**Qué toca cada uno mientras Claude trabaja 006-009 (propuesta inicial de Claude; sustituida en la práctica por el régimen flexible de arriba):**
| Zona | Claude (bloqueada) | ChatGPT |
|---|---|---|
| `juego/scripts/{nucleo,ui,vista}/**`, `juego/escenas/**`, `juego/pruebas/**`, `juego/project.godot` | 006 navegación, 007 audio, 008 cinemáticas, 009 escalas | **No tocar** |
| `juego/scripts/etapas/celula/**`, `juego/scripts/ciencia/**`, `juego/datos/**` | Claude los modificará en 009-011 | **No tocar hasta que Claude los libere** (hoy: prepararlos solo como propuesta en `docs/`) |
| `docs/ARQUITECTURA.md`, `docs/ESTADO.md`, `docs/REGISTRO_DE_VERSIONES.md`, relevo de `docs/COORDINACION.md` | Claude los actualiza al cerrar cada entrada | Proponer cambios en PR separados; no editar a la vez |
| `docs/reportes/**`, `docs/CONTENIDO_CIENTIFICO.md`, `docs/RECURSOS_EXTERNOS.md`, `docs/IDEAS.md`, nuevas carpetas de ciencia/arte/propuestas | — | **Libre** (ChatGPT) |
| `juego/` desde la 010A | Libera por zonas al cerrar 010 y lo anota en «Áreas bloqueadas» | Solo lo que Claude libere; PR propio con lista de archivos |
**Condiciones para los PR con código de ChatGPT:** lista exacta de archivos, alcance pequeño, nada que rehaga sistemas que funcionan sin comparar antes, y **no se presentan como probados**: ChatGPT no ejecuta Godot. Claude corre las pruebas antes de que el PO lo vea. Sigue sin confirmarse que ChatGPT (plan Free, navegador) pueda subir **código** a una rama; los PR vistos (#6, #7, #8) solo contienen documentos.

## Relevo (más reciente arriba)

### 2026-12-16 (noche) · Claude · Respuestas del PO a las 6 preguntas + E008 preparatoria (PR de docs)
- **Registro:** `docs/DECISIONES_DEL_PO.md` (15 y 16-dic, con estado ✔/◐/⏳).
- **Entregado (solo documentación, nada implementado):** `reportes/2026-12-16_comparacion-profunda-eon-origen-experiencia.md` (comparación línea a línea contra la línea base EON `5f9839d`); `propuestas/2026-12-16_E008_guion_v1_para_revision_del_PO.md`; `propuestas/2026-12-16_reglas_muerte_linaje_y_herencia_propuesta.md`; `propuestas/2026-12-16_microbio_sensorial_y_hija_con_energia_propuesta.md`.
- **Audio (rama E007):** muestras a niveles reales con mediciones separadas (pico dBFS, RMS dBFS, LUFS integrada, dBTP) por `herramientas/audio_muestras_reales.py`. **Hallazgo propio:** la cinemática reproducía música y sting a 0 dB con reproductores propios, así que la mezcla v2 no la cubría; ya usa los niveles del catálogo (-11/-14 dB). **Corrección de una comparación mía:** en el mensaje anterior puse dBFS RMS junto a LUFS como si fueran lo mismo; ya van con sus unidades.
- **Pendiente de ChatGPT (revisión pedida por el PO):** protocélula estilizada, editor, muerte/linaje, hábitats (gotas), herencia: ciencia, coherencia con 005B–F y con `DISENO_PROTOCELULA.md`. Debe registrar su revisión aquí.
- **Pendiente del PO:** aprobar o corregir reglas de muerte, el guion v1 (6 preguntas) y la ampliación del microbio sensorial; escuchar el audio.
- **No se hizo:** implementar narrativa, editor, linaje, microbio, hija; ninguna prueba en Moto g54.

### 2026-12-16 · Claude · Auditoría de herencia y revisión de propuestas (PR #29)
- Informe: `docs/reportes/2026-12-16_auditoria-herencia-eon-y-revision-de-propuestas.md`: herencia por archivo (git), estado de las propuestas de ChatGPT, choques con el código, contradicciones, 8 decisiones del PO (15-dic) y 6 preguntas abiertas. También registrada en el PR #27 la respuesta a la nota (PR #25).
- **Procedimiento permanente (PO, 15-dic):** revisión cruzada de archivos/PR nuevos, cada uno desde su función; hallazgos aquí; propuesta ≠ aprobado ≠ implementado.
- **Decisiones PO:** E008 guion al PO antes de implementar; organismo sensorial simple y hija con energía: presentar antes si amplía alcance; firma sonora tras aprobar muestras; virus/parásitos: diseño ahora, interacciones en ORIGIN 003; ids de linaje desde E010/E011, árbol desde ORIGIN 003; audio y Moto g54 NO validados.
- No se implementó nada. Audio mezcla v2 en la rama E007, sin oír.

### 2026-12-15 · Claude · E007 Audio — Build #8 (PR #20, borrador; base PR #19)
- **Origen:** el PO probó la Build #7 en el teléfono («ahora sí está mejor») y pidió continuar con la 007. Trabajo de Claude (no es turno de ChatGPT).
- **Hecho:** sintetizador puro `Sintesis`; interfaz `Sonido.efecto/ambiente/musica`; 4 buses + limitador; ambiente distinto por hábitat (bucles sin costura, generados en hilo); efectos de membrana, comer, pulso, evolución e interfaz; deslizadores General/Música/Ambiente/Efectos. Recetas en `datos/sonidos.json`. Detalle en `ARQUITECTURA.md` (rama E007).
- **Probado por Claude (PC sin pantalla, audio Dummy):** `prueba_audio` en 0 fallos (buses, dB, picos, RMS, empalme, firmas distintas por hábitat, determinismo, interfaz); 13 suites anteriores en 0 fallos; captura de Opciones. Mutaciones: rebote y segundo plano se detectan; **quitar el cierre de bordes NO se detecta**.
- **Errores hallados y corregidos:** Array compartido entre hilos corrompía la memoria al cerrar; música pedida antes de que el nodo entrara al árbol.
- **NO probado:** **nadie ha oído nada** (el oído del PO decide); volumen real y rendimiento en el Moto g54; el ambiente en la partida completa no se capturó tras el cambio de audio.
- **Pendiente del PO:** escuchar `audio_muestras/*.wav` y el juego; DB#4 sigue siendo tras la E008.
- **Siguiente:** E008 (Narrativa) solo cuando el PO lo indique.

### 2026-12-14 (noche) · Claude · 006A Adaptación a la pantalla — Build #7 (PR #19, borrador; base PR #18)
- **Origen:** el PO probó la Build #6 en su teléfono: los botones funcionan y vuelven al menú, pero «hay botones que se salen del campo de visión»; pidió que menús, escenarios, cinemáticas y juego se adapten a la pantalla y autorizó hacer una «006A» antes de la E007. Es trabajo de Claude (no es turno de ChatGPT, no es entrada oficial).
- **Causa hallada y reproducida con prueba:** con botones de 48 dp (~80 unidades en un Moto g54) la columna del menú medía 748 sobre 720; en vistas más bajas se salían también Partidas, código y pausa; el panel de Evolución ya mostraba «Cerrar» al borde en la captura de la E005.
- **Hecho:** `TemaHud.centrar/encajar/encajar_siempre` (paneles que crecen desde el centro y se reducen ≥0.5 para caber), aplicado a menú, confirmación, pausa, evolución, fin de etapa y cinemática. Prueba nueva en 5 vistas; sin el arreglo falla en 4 de 5. Detalle en `ARQUITECTURA.md` (rama 006A).
- **Probado por Claude (PC sin pantalla, render por software):** 13 suites en 0 fallos; capturas con densidad de teléfono simulada (menú, partidas, evolución). **No probado:** teléfono real, muescas, HUD de juego, laboratorios, cinemática en teléfono.
- **No hecho:** HUD de juego y laboratorios no se reajustaron; aspecto «expand» (usar todo el ancho) no se cambió porque obliga a revisar cinemáticas y HUD uno a uno; sin zona segura de muescas.
- **Editor de criatura:** sigue siendo la entrada 012; el panel «Evolución» actual es el sistema antiguo.
- **Siguiente:** E007 (Audio) según el PO.

### 2026-12-14 (noche) · Claude · E006 Navegación y menús terminada en PC headless — Build #6 / DB#3 (PR #18, borrador)
- **Hecho (rama `claude/origin001-e006`, base E005, commit d8b2d7f):** `Pantallas` (pila pura), «atrás» unificado (Esc/B/Android vía `Entrada.al_atras`), menú reorganizado, selector de 3 ranuras, exportar/importar con confirmación, `Partida.nueva(ranura)`, laboratorios explicados, créditos, 48 dp en menú y pausa. Detalle en `ARQUITECTURA.md` (rama E006).
- **Probado por Claude, PC sin pantalla, render por software:** prueba nueva `prueba_navegacion` (≈85 comprobaciones) y las 11 anteriores, 0 fallos; 3 de 4 mutaciones detectadas; los 5 escenarios principales arrancan sin errores; 6 capturas del menú.
- **Defectos hallados y corregidos en el camino:** el menú principal se salía por abajo en 1280×720 (visto en captura); una prueba de E004 dependía del `ajustes.json` del usuario; un código importado cortado producía error del motor.
- **NO probado:** Moto g54 y PC real, botón atrás real de Android, portapapeles del sistema, toque con dedo, mando, audio. HUD de juego y laboratorios sin ajuste táctil. «Continuar» aún no dice a qué ranura entra.
- **Entregado al PO:** `ecos_e006.zip` con LEEME y capturas. PR #5 y #18 siguen en borrador; nada integrado; `main` intacto.
- **Siguiente:** E007 (Audio), solo cuando el PO lo indique. El turno de código de ChatGPT sigue sin declararse.
- **Archivos que tocó Claude en E006:** `juego/scripts/{nucleo/{pantallas,entrada,cargador,partida,partidas,eventos,version},ui/{tema_hud,pausa},vista/{menu,lab_rendimiento}}.gd`, `juego/datos/controles.json`, `juego/project.godot`, `juego/pruebas/*` (nuevas y 2 ajustadas), `docs/ARQUITECTURA.md`.

### 2026-12-14 · Claude · lectura de PR #9-#14 de ChatGPT y arranque de la E006
- ChatGPT cerró el bloque 005A-005F **solo con documentos**: PR #9 (plan), #10 (005B ciencia), #11 (005C hábitats), #12 (005D biota/alimentos), #13 (005E dirección visual/menús/HUD), #14 (005F procedural y bitácora; añade I-021…I-024 a `IDEAS.md`). Todos en borrador, sin código ni `main`. Claude los leyó (no los verificó fuente por fuente) y **no integró nada**.
- Decisiones del PO recogidas en 005B (R-01/R-02 respondidas): fagocitosis y seudópodos pueden existir si respetan la historia evolutiva (no se exige que la protocélula inicial los tenga); atmósfera anóxica como referencia inicial, no universal; se permiten catástrofes y cambios ambientales; carnívoro/herbívoro/omnívoro y mezclas; mundos con física extraordinaria declarando sus reglas. Quedan 3 preguntas abiertas al PO (ver 005B §9). **No implementado todavía.**
- **E006 en curso** (rama `claude/origin001-e006`, base E005; **publicada** el 14-dic tras señalar ChatGPT que no aparecía; commit inicial WIP, no terminada). Archivos que Claude toca: `juego/scripts/vista/menu.gd`, `juego/scripts/ui/*`, `juego/scripts/nucleo/{entrada,partida,partidas}.gd` si hace falta, `juego/datos/controles.json`, `juego/escenas/menu.tscn`, `juego/pruebas/*` nuevas, `Version`. ChatGPT puede revisar y comentar el PR cuando exista.

### 2026-12-14 · Claude · revisión 005A/PR #7: correcciones en E005 y registro del reparto ampliado
- **Hallazgos de ChatGPT confirmados leyendo mi código y corregidos en la rama `claude/origin001-e005` (Build #5):** (P1) `nueva_pisa()` no pedía confirmación si las 3 ranuras estaban ocupadas pero ninguna legible, y `nueva()` podía pisar la activa; (P1) la migración renombraba los archivos viejos aunque fallara la copia; (P1 de interfaz) `importar()` ahora no reemplaza una ranura ocupada sin `reemplazar = true`; (P2) el laboratorio guarda `dibujos_max` y dice «software conocido detectado» en vez de afirmar «GPU real»; (P2) la suma es «integridad accidental», no firma; el contador de pulsos del HUD se limita a 3/3.
- **Qué se hizo para no fallarlo de nuevo:** 17 comprobaciones nuevas (3 futuras, 3 dañadas, mezclas, disco no escribible, ranura 1 dañada + partida vieja, partida vieja ilegible, 3 ranuras llenas + vieja) y reintroduje cada defecto para ver que la prueba falla. Lo ilegible ya no se destruye: queda como `.danada`.
- **Sin probar:** todo sigue solo en PC headless; el Moto g54 y el pase a segundo plano real siguen pendientes. El PO **no debería usar una partida importante como único ensayo** de la E005 hasta probar esta Build #5.
- **De la revisión de ChatGPT (PR #7) que NO es código y necesita decisión del PO:** (a) la fagocitosis, seudópodos y cilios del diseño de la protocélula son maquinaria eucariota y no se pueden presentar como funciones de una protocélula primitiva sin matices (R-01); (b) la atmósfera primitiva debe ser anóxica (N₂/CO₂, vapor, gases reducidos), no una atmósfera moderna (R-02). Claude los trata como **pendientes de decisión antes de la 009/010/011**; no cambié el diseño. Ver `TAREAS.md` T-CIENCIA.
- **ZIP de entradas antiguas del PO:** inventariado en `docs/INVENTARIO_ARCHIVOS_ANTIGUOS.md` (sin copiar nada al repo ni ejecutar nada; CISPPH queda fuera). Conflicto de numeración nuevo: HISTORIA C-10.
- **Reparto ampliado:** registrado arriba; pendiente de que el PO confirme el cuadro de zonas.
### 2026-12-13 · Claude · docs (tercera pasada) y arranque de ORIGIN001-E003
- **Docs, rama `docs/memoria-y-coordinacion` (PR #1, borrador):** división del trabajo, tareas R-01 a R-18, `CONTENIDO_CIENTIFICO.md` (nuevo), IA 3D abiertas con licencias leídas, flujo gratuito, métodos de animación, revisión de cobertura de las 13 entradas.
- **Código:** E003 en la rama `claude/origin001-e003` (desde `main`; no toca `main`).
- **No tocar:** `juego/` (Claude), `archivo/`, rama `eon-respaldo`, configuración del repositorio.
### 2026-12-12 (noche) · Claude · tarea documental, segunda pasada
- **Tarea:** aplicar las aclaraciones del PO. **Rama:** `docs/memoria-y-coordinacion` (PR #1, borrador, sin integrar).
- **Hecho:** capacidades de ChatGPT corregidas (lectura comprobada, escritura no validada); sección de visibilidad; aclaraciones históricas (nomenclatura, C-04, C-08); `RECURSOS_EXTERNOS.md` ampliado con fuentes oficiales y flujo de producción; reparto marcado provisional.
- **Pruebas:** no aplican al código. No se tocó `juego/`.
- **Pendiente:** revisión del PO. **No tocar:** `juego/`, `archivo/`, rama `eon-respaldo`, configuración del repositorio.
### 2026-12-12 · Claude · tarea documental
- **Tarea:** sistema de memoria y coordinación (sin tocar código del juego). **Rama:** `docs/memoria-y-coordinacion`.
- **Hecho:** PR #1 (borrador), Issue #2 y 9 etiquetas creados; los archivos de `00_INICIO.md`, historia con 9 contradicciones, plantillas de Issues/PR, `AGENTS.md`, `CLAUDE.md`. Se corrigió el título «001-025» y la frase «2D, 2.5D y 3D» del README.
- **Pruebas:** no aplican al código. Se verificó que los enlaces entre documentos existen (script) y que las suites del juego siguen en 0 fallos tras el commit anterior.
- **Pendiente:** revisión del PO; respuestas a «Preguntas para el PO».
- **No tocar:** `archivo/`, rama `eon-respaldo`, `juego/` (sin desarrollo en curso).
### 2026-12-12 · Claude · ORIGIN001-E002
- Rama `main`, commits `a85bfa6` (docs) y `13623c4` (código y datos). Archivos: `juego/datos/*.json`, `scripts/nucleo/datos.gd`, `mundo_micro.gd`, `decorado_micro.gd`, `genoma.gd`, `escala.gd`, `pruebas/prueba_arquitectura.gd`. Pruebas en PC headless: 0 fallos. Moto g54: sin probar. Pendiente: Entrada 003.

## Roles (provisionales; el PO decide)
| Rol | Quién | Nota |
|---|---|---|
| Product Owner: visión, prioridades, aprobaciones, pruebas como jugador | David | Última palabra |
| Arquitectura, programación, QA automática, documentación | Claude (principal) | Puede ejecutar Godot en la nube |
| Investigación, revisión de código y diseño, crítica científica, ideas | ChatGPT (principal) | Escritura en el repo solo si la prueba controlada la valida |
| Producción y planificación | PO con ayuda de ambos | `TAREAS.md` |
| Diseño de niveles/etapas, narrativa | PO decide; ambos proponen | |
| Audio (diseño y escucha) | Diseño: ambos; **escucha y aprobación: PO** | Nadie puede escuchar en la nube |
| Accesibilidad, localización | Ambos; revisión del PO | Hoy solo español |
| Rendimiento | Claude implementa; **PO mide en el Moto g54** | |
| Seguridad y privacidad | Ambos; PO decide visibilidad del repo | Repo público hoy |
| Publicación y mantenimiento | PO | Aún no hay fecha |
| Arte y recursos | Ver `RECURSOS_EXTERNOS.md` | PO aprueba gasto |

## División inicial del trabajo (propuesta del PO del 2026-12-13, punto de partida; las tareas concretas están en `TAREAS.md`)
**Claude:** programación e implementación de las entradas de ORIGIN 001, arquitectura e integración, corrección de código, pruebas automáticas, ejecución de Godot en su entorno, compilaciones internas y entregas.
**ChatGPT:** investigación científica y validación; investigación de universo, galaxias, estrellas, planetas y evolución; revisión de arquitectura y diseño; análisis de código y detección de errores; revisión de los PR y entregas de Claude; investigación de herramientas gratuitas, audio, animación y recursos; propuestas de mecánicas; documentación de resultados.
**PO:** visión y prioridades; aprobar propuestas y decisiones importantes; pruebas reales en Godot y de las compilaciones internas; pruebas en el Moto g54; calidad visual y experiencia de juego; escuchar y aprobar el audio; autorizar la integración final de los PR.
**Entre ambas IA:** intercambiar observaciones, cuestionar decisiones y proponer mejoras; que ninguna trabaje a ciegas ni duplique el trabajo de la otra. Dónde coinciden (p. ej. investigación de audio), se anota en el relevo quién la hace.
**Límites de esta división:** hoy la capacidad de escritura de ChatGPT no está validada, así que sus entregas llegan por el PO hasta que la prueba lo confirme. Claude no oye audio ni puede probar en el teléfono. La división puede ajustarse después de la prueba de ChatGPT y de las primeras revisiones.

### 2026-12-13 · Claude · ORIGIN001-E003 entregada como DB#2
- Rama `claude/origin001-e003`, PR #3 en **borrador**, sin integrar; `main` intacto. Commits `60a3034` (código) y `ad509ed` (ARQUITECTURA.md).
- **Probado (solo PC headless, por Claude):** suites nucleo, arquitectura, célula, física, universo, criatura, planeta, jugable y pausa en 0 fallos; captura de render con llvmpipe sin SCRIPT ERROR (3 capturas: 5, 20 y 45 s; las de 70 y 100 s no se generaron, causa no investigada).
- **No probado:** Moto g54, PC real, audio, cierre limpio con ventana real. Ningún sistema de juego usa aún `Eventos`.
- ZIP + `LEEME_DB_2.md` entregados al PO. Siguiente: E004 solo cuando el PO lo indique.

### 2026-12-13 · Claude · ORIGIN001-E004 hecha (compilación interna #3)
- Rama `claude/origin001-e004`, PR #4 en **borrador**, apilado sobre el PR #3; no integrada, `main` intacto. Commits `9d9329e` (código) y `b559cb9` (ARQUITECTURA.md).
- **Probado (solo PC headless, por Claude):** prueba_plataforma (64 comprobaciones) y las demás suites en 0 fallos; defecto provocado detectado; 5 capturas de render sin SCRIPT ERROR; el laboratorio corrió sus 16 pruebas con llvmpipe (números NO válidos como GPU).
- **No probado:** Moto g54 (el código táctil quedó refactorizado: riesgo de regresión), PC real, mando, audio.
- **Pendiente del PO:** correr el Laboratorio de rendimiento en el Moto g54 y en el PC viejo y enviar el resultado; validar el táctil.
- Siguiente: E005 solo cuando el PO lo indique (DB#3 programada tras la 006).

### 2026-12-13 · Claude · ORIGIN001-E005 hecha (compilación interna #4)
- Rama `claude/origin001-e005`, PR #5 en **borrador**, apilado sobre #4 y #3; no integrada, `main` intacto.
- **Probado (solo PC headless, por Claude):** prueba_persistencia (52 comprobaciones) y las demás suites en 0 fallos; arranque real con partida anterior: migró a la ranura 1; 4 capturas de render sin SCRIPT ERROR (la de 100 s no se generó).
- **No probado:** Moto g54 (segundo plano real, cortes), almacenamiento lleno. Sin interfaz de ranuras ni exportar/importar con botones (es la 006).
- **Pendiente del PO:** probar migración de su partida y el guardado al pasar a segundo plano; enviar el resultado del Laboratorio de rendimiento (E004).
- Siguiente: E006 (Navegación y menús, DB#3) solo cuando el PO lo indique.

## Resultado de la prueba de escritura en GitHub
Ejecutada por Claude el 2026-12-12 con `gh api` (REST) **antes** de la instrucción del PO de no hacer pruebas de escritura sin su autorización (esa instrucción llegó después; no se han hecho más). Lo creado (PR #1 en borrador, Issue #2, 9 etiquetas) queda para que el PO lo conserve o lo pida borrar:
- **Funcionó:** subir rama, crear un PR en borrador (#1), crear etiquetas (`claude`, `chatgpt`, `po`, `bloqueado`, `listo-para-revision`, `ciencia`, `audio`, `rendimiento`, `arte`) y crear un Issue (#2).
- **No funciona / sin probar:** `gh issue list` y similares (usan GraphQL, bloqueado, 403); subir etiquetas Git; comentar en Issues y GitHub Projects **sin probar** (no se creó ningún tablero).
- **Lectura de ChatGPT:** no se pudo comprobar desde aquí. Que ChatGPT lea PR e Issues depende de su conector; **pendiente de comprobar con el PO**.
- Comando de referencia para Claude: `gh api repos/SrMrLDavid/Ecos-del-Cosmos/issues -f title=… -f body=…` y `…/pulls -f head=<rama> -f base=main …`.

## Decisiones y preguntas
**Respondidas por el PO el 2026-12-12:** superficie de ChatGPT (Free, navegador, sin Codex); visibilidad (no cambiar; documentar pros y contras); nomenclatura (confirmada); C-04 y C-08 (ver `HISTORIA.md`); ramas, PR y etiquetas (aprobados); GitHub Projects y mensajería (no por ahora).
**Respondidas el 2026-12-13:** prueba de escritura de ChatGPT autorizada (aislada, en su rama); se **conservan** el PR #1 (borrador), el Issue #2 y las 9 etiquetas, y se reutilizan; repositorio público sin cambios; división inicial del trabajo.
**Siguen abiertas:** visibilidad definitiva (sin urgencia); fin de la revisión documental y autorización de integrar el PR #1; ver `RECURSOS_EXTERNOS.md §9`.

## Aclaración ampliada del PO — archivos de referencia P1/P2 (2026-12-17)

El PO precisa que ChatGPT debe aprovechar activamente los dos ZIP como material de investigación para mejorar el juego: evolución, editor/modo creador, modelos, anatomía, animación, escenas, botones, menús, HUD, cinemáticas, shaders, efectos y futuros sistemas. La instrucción no es «no mirar ni usar como referencia», sino analizar por lotes, entender qué función resuelve cada elemento y desarrollar soluciones distintas y propias.

Proceso: inventario/ruta/hash → inspección local → descripción de función → investigación complementaria → brief independiente → recurso/código nuevo → pruebas → registro en GitHub. Para código sin licencia clara, no traducir línea por línea; documentar el comportamiento y reimplementar de forma independiente. Para imágenes/modelos/animaciones, no limitarse a recolorear o deformar activos de Spore; crear nuevas siluetas, composiciones, geometrías, materiales y animaciones desde briefs propios.

**Almacenamiento:** el aviso de biblioteca llena significa que las nuevas cargas pueden seguir utilizándose en el chat, pero no se guardarán como elementos persistentes nuevos de la biblioteca. GitHub conservará inventarios, metadatos, hashes, briefs, propuestas y los recursos originales propios/permitidos. El repositorio es público; no subir los ZIP ni binarios de Spore sin licencia/permiso demostrado. Los archivos originales quedan bajo custodia local del PO. Un repo privado tampoco concede por sí solo derechos de uso.

**Límite temporal:** Claude está preparando ORIGIN 001 E010 v2. ChatGPT continúa con investigación y documentación; no modifica `juego/` ni recursos del juego hasta que el PO declare expresamente su turno después de revisar E010 v2.
