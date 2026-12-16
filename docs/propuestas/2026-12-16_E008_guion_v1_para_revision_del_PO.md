# E008 — Evaluación del contenido narrativo heredado y guion v1 (PARA REVISIÓN DEL PO)

**Fecha:** 2026-12-16 · **Autor:** Claude · **Estado:** **propuesta. NO implementada.** Nada de esto entra en el juego hasta que el PO lo apruebe (instrucción del 16-dic: «No implementes todavía la nueva narrativa»).
**Base:** `reportes/2026-12-16_comparacion-profunda-eon-origen-experiencia.md`; decisiones del PO del 15 y 16-dic; PR #22/#23/#24 (dossier de experiencia, directriz de criaturas y comunicación); `DISENO_Origen_Eco.md`.

## 1. Qué se evalúa del contenido heredado (cinemática de EON, 99 % intacta)
| Elemento | Qué es | Veredicto propuesto | Razón |
|---|---|---|---|
| Idea del **Eco** (la vida nace de una vibración; ¿quién la emitió?) | Concepto propio, anterior a EON en la documentación de origen | **CONSERVAR** | Da identidad: sonido como eje; encaja con comunicación por ecos (PR #23). |
| Cadena de escalas (galaxia → sistema → planeta → agua → célula) | Recurso técnico + narrativo | **CONSERVAR, acortar y reordenar** | Es la «semilla causal» de E009: el lugar visto desde arriba debe ser el hábitat donde terminas. |
| Texto narrado en 7 frases | Declarativo, distante, «cuenta de dónde viene todo» | **REESCRIBIR** | Explica; no despierta curiosidad ni pregunta; no hay emoción ni personaje. |
| Choque de mundos / formación lunar | Explicación planetaria | **REDUCIR a una imagen**, no a una lección | La luna puede importar (marea) pero solo como imagen. |
| Final de cinemática → empieza célula | Corte seco | **REDISEÑAR (empalme)** | Hoy el jugador no sabe por qué nada ni qué escucha. |
| Pantalla de texto largo | Resumen escrito | **DESCARTAR como pantalla**; su contenido pasa al **cuaderno** | La experiencia principal usa etiquetas simples; el detalle va a fichas. |
| Mensaje de final «Hay vida… próximas entradas» | Texto de desarrollo en el juego | **DESCARTAR** | Lenguaje de producción dentro del producto. |
| Textos de hábitat (`entorno_origen`) | Mezclan hecho, hipótesis y ficción sin etiqueta | **REESCRIBIR** con etiquetas en la ficha ([R]/[H]/[X]/[F]) y frase corta en la experiencia | Directriz del PO sobre separar hecho / hipótesis / licencia de diseño. |
| Música `tema_cinematica.ogg` | Provisional de EON, nunca evaluada | **PROVISIONAL**; sustituir cuando haya criterio sonoro aprobado | Pendiente del oído del PO. |

## 2. Restricciones que respeta el guion v1
1. **No afirma** cómo fue la primera vida ni «el» origen: la protocélula es **estilizada, inspirada en escenarios plausibles** (decisión 16-dic §1).
2. **El Eco es [F] (ficción)** y no se mezcla con comunicación biológica [R]. El jugador no lo ve explicado: lo **experimenta** (pulsos que no entiende).
3. **Sin lenguaje técnico** ni «entradas»; etiquetas simples (decisión §5).
4. **Saltable** siempre, sin perder la partida; **continuidad cinemática → control**.
5. **Ligero**: la cinemática reutiliza la escena existente; presupuesto de rendimiento igual al actual.
6. **No depende del hábitat concreto** hasta que E009 fije la semilla causal; el guion v1 trata el hábitat como variable (se rellena con el sitio real).

## 3. Guion v1 (propuesta)
**Duración objetivo:** 45–60 s, con barra de «mantén para saltar». **Texto en pantalla:** máximo 6 líneas cortas. **Sin narrador de voz.**
**Principio de tono:** curiosidad y escucha, no clase de astronomía. El jugador **no es observador de una explicación**: es *lo que escucha*.

| # | Beat | Imagen | Sonido (con `Sonido`/`Sintesis`) | Texto |
|---|---|---|---|---|
| 1 | **Silencio** | Oscuridad, un punto de luz lejano que respira | Casi silencio; un tono grave único que sube muy lento | *«Antes de ti, un silencio.»* |
| 2 | **La señal** | Una onda anular recorre campos de estrellas; pasa por delante de la cámara | La onda **suena**: un pulso con eco que se aleja y vuelve (el mismo motivo que sentirá la célula) | *«Algo llama. Nadie sabe quién.»* |
| 3 | **Un lugar** | La onda alcanza un sistema; la cámara sigue **un** planeta (el real de la partida) | El pulso se afina al llegar; el tono se hace más cálido | *(sin texto)* |
| 4 | **Descenso** | Atmósfera → superficie del agua / roca / hielo **del hábitat real** (semilla causal) | Mezcla de ambiente del hábitat (`Sonido.ambiente`) entrando en fundido | *(sin texto)* |
| 5 | **Lo diminuto** | Zoom continuo a una gota/poza/chimenea → agua; aparece un cúmulo de partículas que **vibra** al recibir el pulso | El pulso llega amortiguado, desde lejos; el jugador lo siente en la membrana | *«Y en el agua, algo diminuto lo siente.»* |
| 6 | **Entrega de control** | La cámara se detiene detrás de la célula; el HUD aparece de golpe, sin pantalla de texto | El ambiente del hábitat queda; un único pulso le dice «escucha» | *«Escucha.»* (texto breve, 2 s, desaparece al moverte) |

**Intención:** los beats 2 y 5 usan **el mismo sonido** (pulso), para que el jugador asocie desde el segundo 10 que *el pulso es el hilo del juego* (comunicación por ecos, PR #23). El beat 6 acaba con **una acción mínima**: moverse.

## 4. Lo que cambia en la primera hora de juego (dependiente del guion, para decidir)
- **Primer minuto:** que el pulso **responda** a algo del jugador (primer indicio de «el mundo responde»; conecta con el microbio sensorial, propuesta aparte).
- **Final de etapa:** sustituir «Hay vida… próximas entradas» por una **imagen y un sonido** (la hija responde al pulso), sin texto de producción.
- **Cuaderno (nuevo, pequeño):** registra la primera vez que ocurre algo (pulso sentido, división, hábitat visto) con la etiqueta simple y, al abrirse, la ficha científica con [R]/[H]/[X]/[F]. **Es propuesta; no existe.**

## 5. Preguntas para el PO (solo las que cambian el guion)
1. **Tono:** ¿te parece bien «escucha y curiosidad» (casi sin texto) o prefieres más narración escrita?
2. **Duración:** ¿45–60 s con salto, o aún más corto (≈30 s)?
3. **Misterio del Eco:** ¿sigue sin explicarse en ORIGIN 001 (solo *«Nadie sabe quién»*)?
4. **¿Texto «Escucha.» al entregar el control**, o el pulso solo?
5. **¿El cuaderno entra** (aunque sea mínimo) o espera a otra entrada?
6. ¿**Qué recuerdas tú de EON que quieras conservar** de la cinemática actual (una imagen, una frase)?

## 6. Qué haría tras tu aprobación (no antes)
- Reescribir `cinematica_inicio.gd` **por tramos** (conservando cámara y transición), con captura por beat y comprobación de que se salta.
- Prueba: la cinemática se salta sin dejar la partida a medias; el hábitat mostrado coincide con el de la partida; ninguna pantalla de texto con más de 6 líneas.
- Moto g54: coste medido igual o menor que el actual.
- Revisión de ChatGPT del texto (ciencia/tono) antes de integrar.
