# Propuesta concreta: muerte, descendencia, pérdida de ADN y extinción del linaje (PARA DECISIÓN DEL PO)

**Fecha:** 2026-12-16 · **Autor:** Claude · **Estado:** propuesta de reglas. **No implementada.** Los números son **valores iniciales ajustables** que se validarían jugando; no están probados.
**Pedido del PO (16-dic §3):** muerte individual definitiva; si hay descendencia viable se continúa con una; sin descendencia, recuperación limitada con justificación biológica o marcada como concesión de jugabilidad; pérdida parcial de ADN como **consecuencia** de la muerte, no como penalización arbitraria; extinción posible sin perder descubrimientos y registros; que un error temprano no destruya la experiencia.
**Parte de lo que ya dice** `DISENO_PROTOCELULA.md` §6 (continuar como hija; sin hijas, reiniciar desde un fragmento con la mitad de las reservas). La propuesta lo precisa y lo ajusta a lo que el PO dijo.

## 1. Vocabulario (para no confundir)
- **Organismo:** el individuo que controlas. Su muerte es **definitiva**.
- **Linaje (`linaje_id`):** la línea de descendencia; sobrevive mientras quede ≥ 1 descendiente vivo.
- **Especie (`especie_id`):** distinto del linaje; se separa del linaje cuando las variaciones heredadas superan un umbral (no se implementa en ORIGIN 001).
- **ADN de juego:** reserva abstracta que se gana al absorber materia; **no es genoma real** (abstracción de economía, etiquetada [X]).
- **Rasgos heredados:** cambios ya **consolidados** en descendientes (se heredan aunque muera el progenitor).

## 2. Reglas propuestas
**R0 — Periodo de gracia (protege el error temprano).** Hasta la **primera división exitosa** no hay herencia que perder: si el organismo muere, reaparece en el punto de partida **sin extinción ni pérdida de ADN** (solo la penalización física actual: la mitad de la carga). *Justificación:* aún no existe linaje.
**R1 — Muerte individual definitiva.** Al morir, el organismo desaparece; su `linaje_id` sigue si hay descendencia.
**R2 — Continuidad con descendencia.** Si hay ≥ 1 descendiente vivo, el control pasa a uno: el jugador elige entre los vivos durante ≤ 6 s (si no elige, el más cercano). La **identidad del organismo** muere; el **linaje continúa** (`generacion` del controlado = la de su descendiente).
**R3 — Pérdida de ADN como consecuencia.** El ADN **sin gastar** del organismo fallecido se reparte:
- **Con descendencia:** 50 % se **pierde** (se «disuelve»), 50 % pasa al descendiente elegido como **reserva heredada**. El ADN ya **gastado** en rasgos consolidados **no se pierde**.
- **Sin descendencia:** 75 % se pierde; el resto solo se usa si hay recuperación (R4).
*Justificación:* la información que no se transmite se pierde; lo transmitido, no. Se explica en la ficha, no con una penalización opaca.
**R4 — Recuperación sin descendencia (limitada y etiquetada).**
- **Con rasgo biológico** (p. ej. *dormancia*): el linaje tiene una oportunidad de «**recuperar un fragmento**» en el punto de partida con la mitad de las reservas. **Solo si el linaje ha desarrollado ese rasgo** (no es universal) → [X] extrapolación funcional, no afirmación sobre la primera vida.
- **Sin ese rasgo:** concesión de jugabilidad [F], **una sola vez por linaje y partida**, avisada con claridad («tu linaje estaba a punto de extinguirse; esta vez se salva»).
- **Agotada la recuperación:** extinción (R5).
**R5 — Extinción y persistencia.** Si no hay descendientes ni recuperación: el linaje se extingue. **Se conserva siempre:** el *cuaderno* (descubrimientos, fichas desbloqueadas), el registro de linajes (con causa y momento de extinción) y los hábitats vistos. **No se conserva:** ADN, rasgos y estado del organismo. El jugador puede iniciar un nuevo linaje (en el mismo mundo o en otro: decide el PO).
**R6 — Registro.** Cada nacimiento y muerte añade un **hito** al linaje: `{tipo, tiempo, causa, generacion}` (para la futura filogenia y para depurar).

## 3. Qué implica en datos y guardado (no se implementa hoy)
- Estructura de linaje del PR #29 §7-A: `{linaje_id, especie_id, padre_id, generacion, rasgos_heredados[], variaciones[], hitos[]}`.
- `cuaderno` y `registro_linajes` **separados del estado de la partida**, para que sobrevivan a la extinción → **forma nueva del guardado** (Partida v3) + **prueba de migración** (la E005 ya lo permite).
- Ids derivados de la **semilla del mundo + contador de nacimientos**: reproducibles al guardar/cargar.

## 4. Casos que debe cubrir la prueba (cuando se implemente)
1. Muerte antes de dividirse → no extinción, sin pérdida de ADN. 2. Muerte con 1, 2 y 4 hijas. 3. Sin hijas con y sin rasgo de dormancia. 4. Segunda extinción tras agotar la concesión. 5. Guardar en pleno cambio de control y cargar. 6. Misma semilla → mismos ids. 7. Cuaderno intacto tras extinción.

## 5. Riesgos y preguntas para el PO
- **Riesgo de diseño:** la mitad de pérdida (R3) puede sentirse cruel o irrelevante; hay que **jugarla**. Parámetros en datos.
- **Riesgo técnico:** cambia el guardado (v3) → debe ir acompañado de migración y de prueba en el teléfono.
- **¿La extinción** deja partida «terminada» con su historia visible, o la borra? (propongo lo primero.)
- **¿Un linaje nuevo** empieza en el mismo mundo o en uno nuevo?
- **¿Aceptas los valores 50/50/75 %** como punto de partida?
- ChatGPT debe revisar la parte biológica (dormancia, qué linajes pueden tenerla) antes de decidir.
