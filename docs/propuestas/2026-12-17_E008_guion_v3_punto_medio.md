# E008 — Guion v3 «punto medio» (propuesta de Claude, para contrastar con ChatGPT y revisar por el PO)

**Fecha:** 2026-12-17 · **Autor:** Claude · **Estado:** propuesta. **No aprobada ni implementada.** No autoriza tocar `cinematica_inicio.gd`.
**Motivo:** el PO pidió (17-dic) que Claude y ChatGPT encuentren un punto medio entre el guion v1 (Claude) y el v2 (ChatGPT). Este documento es **mi mitad**; ChatGPT debe revisarlo y responder con la suya antes de que se lo presentemos al PO como versión conjunta.

## 1. Diferencias reales entre v1 y v2
| Aspecto | v1 (Claude) | v2 (ChatGPT) | v3 propuesto |
|---|---|---|---|
| Duración | 45–60 s | 40–55 s | **~45 s** (objetivo del PO), saltable siempre |
| Textos | 5 frases | 0–3 frases | **2 fijas + 1 opcional** |
| «Antes de ti, un silencio.» | sí | no | **No** (la imagen del silencio basta) |
| «Algo llama.» | «Algo llama. Nadie sabe quién.» | «Algo llama.» | **«Algo llama.»** (sin «Nadie sabe quién»: el misterio lo da la imagen y no se verbaliza) |
| Beat 5 | «Y en el agua, algo diminuto lo siente.» | «Y algo responde.» (opcional) | **«Y algo responde.» opcional**; si la imagen basta, se elimina |
| Final | «Escucha.» | «Escucha.» | **«Escucha.»** breve (aprobada por el PO) |
| Accesibilidad y robustez | mencionadas | sección completa | **Adoptar la de v2** (salto en todo momento, sin destellos, volumen por buses, no bloquear controles) |
| Hábitat | el real de la partida | el real; si no hay, toma abstracta que no contradiga | **Adoptar v2** |
| Estilo artesanal | no | composición por capas | **Solo como guía de composición; sin efectos costosos; no implementado** |
| Microbio en la escena final | sin definir | pregunta abierta | **Opcional**: la cinemática funciona sin él; si aparece, solo una perturbación ambigua |

## 2. Estructura v3 (≈45 s)
| Beat | s | Imagen | Sonido | Texto |
|---|---:|---|---|---|
| 1 Silencio | 0–5 | Oscuridad; un punto luminoso suspendido | Casi silencio | — |
| 2 La señal | 5–12 | Pulso concéntrico cruza el campo de estrellas | Motivo del Eco (original, con cola corta) | «Algo llama.» |
| 3 Un mundo | 12–20 | El pulso llega al sistema; la cámara sigue el planeta real de la partida | El motivo se transforma suavemente | — |
| 4 Descenso | 20–30 | Transición continua al hábitat real | Entra el ambiente del hábitat | — |
| 5 Lo diminuto | 30–39 | Llega a la protocélula; algo del medio reacciona de forma ambigua al pulso | El motivo, amortiguado por el medio | «Y algo responde.» (opcional) |
| 6 Control | 39–45 | La cámara se detiene a distancia jugable; el HUD entra gradualmente | Ambiente; el pulso se extingue | «Escucha.» |

El Eco sigue sin explicarse en ORIGIN 001 y no se afirma que la vida terrestre surgiera de una vibración: es ficción [F].

## 3. Sobre guiarse por juegos que siguen vivos años después
Observaciones **generales y sin fuente** (hipótesis de trabajo; ChatGPT debe documentarlas con fuentes antes de apoyarnos en ellas):
- Muchos juegos longevos dejan al jugador **jugando muy pronto**: una introducción corta o saltable favorece eso. Es un argumento para v3 a ~45 s y para no estirarla.
- Los que se mantienen vivos suelen **ampliarse con frecuencia en contenido** (zonas, criaturas, eventos), no solo con correcciones. Para nosotros eso se traduce en una decisión de **arquitectura**, no de guion: que el contenido nuevo sea **datos** (hábitats, recetas de sonido, microbios, criaturas) y no código. Ya vamos en esa línea (`datos/*.json`: hábitats, sonidos, microbios); conviene mantenerla en cada entrada.
- Una narrativa breve y abierta (el Eco sin explicar) deja **espacio para versiones posteriores** (ORIGIN 002, 003…) sin contradecir lo anterior.
**Qué no sé:** qué juegos concretos conviene estudiar ni cuánto de su longevidad se debe a actualizaciones, comunidad, modding u otros factores. No lo voy a afirmar sin fuentes.

## 4. Pendiente
1. ChatGPT: revisar este v3, proponer su mitad y documentar con fuentes los patrones de juegos longevos.
2. PO: aprobar o ajustar el v3 conjunto. Hasta entonces, nada se implementa.
3. Cuando se apruebe: reescribir la cinemática por tramos, capturas por beat y prueba de salto (como en el v1 §6).
