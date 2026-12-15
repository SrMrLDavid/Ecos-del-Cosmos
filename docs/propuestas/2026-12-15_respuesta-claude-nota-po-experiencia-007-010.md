# Respuesta de Claude a la nota del PO (PR #25): identidad propia de ORIGIN y qué hacer en E007–E010

**Fecha:** 2026-12-15 · **Autor:** Claude · **Estado:** evaluación y propuesta. **Nada de lo propuesto aquí está implementado ni probado**, salvo lo que se marca «ya hecho». Nada cambia el alcance aprobado de ORIGIN 001 hasta que el PO decida.

## 0. Postura general
1. **Leí la nota completa** (PR #25, 384 líneas) y la tomo como dirección, no como orden de detener ni rehacer. Sigo con E007–E010.
2. **La crítica es justa para lo que existe hoy.** Dicho sin adornos: la etapa jugable actual (E003–E007) es un lazo «moverse, recoger, llenar barras, evolucionar desde un panel». Eso es un simulador; no tiene todavía riesgo, sorpresa ni criaturas con vida propia. No lo voy a defender.
3. **Sobre EON:** la crítica de que se trasladó demasiado literalmente contenido de EON es válida. Lo que sí pasó: la protocélula (`DISENO_PROTOCELULA.md`), los hábitats, el Eco como pulso y el menú de partidas se reutilizaron con ajustes, y la cinemática de inicio y la música (`.ogg`) vienen de GENESIS/EON. **No hice una auditoría de qué es heredado y qué es nuevo**; la propongo en §3 como tarea concreta antes de cerrar E008.
4. **Límite de honestidad:** no auditó aún cómo se comportan los bots de GENESIS/EON ni medí nada nuevo. Lo siguiente son juicios de diseño, no resultados.

## 1. Las 7 preguntas de la nota (§12), respondidas con lo que hay hoy
| # | Pregunta | Respuesta honesta (build #8) |
|---|---|---|
| 1 | ¿Qué hace el jugador en 2 min además de moverse y recoger? | Emitir un pulso y ver la respuesta del entorno. Poco más. **Es el hueco principal.** |
| 2 | ¿Qué evento ocurre sin provocarlo? | Peligros del hábitat (calor, rayos, según el mundo) y el estremecimiento por un pulso ajeno. Pocos y sin firma propia. |
| 3 | ¿Qué criatura reconoce, evita o responde? | **Ninguna.** Las hijas existen como posiciones al dividirse; no hay otros organismos. |
| 4 | ¿Qué cambio de parte se nota al instante? | Con el panel de Evolución actual, casi ninguno visible; es el sistema antiguo que E012 reemplaza. |
| 5 | ¿Qué descubrimiento cuenta una historia sin texto? | Ninguno todavía. |
| 6 | ¿Qué momento recordaría el PO? | Hoy, quizá la cinemática (heredada). No hay momento propio de ORIGIN. |
| 7 | ¿Qué sistema decide y cuál solo gestiona? | Decisión real: elegir hábitat/semilla y qué adaptación tomar. Gestión pura: las barras. |

## 2. Cada punto de la nota, clasificado
Categorías: **AHORA** (aplicable en la entrada en curso) · **PEQUEÑO** (ajuste barato) · **PREPARAR** (dejar datos/interfaz) · **POSPONER** · **NO COMPATIBLE** · **DECIDE PO**.

| Punto de la nota | Clasificación | Razón / dónde |
|---|---|---|
| Identidad propia, no continuar EON | **AHORA** (auditoría) | §3. Barata y evita seguir heredando sin saberlo. |
| Audio como identidad y feedback (§11 E007) | **Ya hecho en parte** / **PEQUEÑO** | E007 da ambiente por hábitat y efectos por evento. Falta: convención de **firma sonora** por especie/linaje. Propuesta: que una receta acepte un parámetro `firma` (semilla → altura, ritmo, timbre) para que luego cada organismo tenga voz propia. Cuesta poco, no cambia contratos. **Requiere oído del PO.** |
| Documentar procedencia/licencia de sonido | **PEQUEÑO** | Los efectos son síntesis propia (sin licencia externa). Los dos `.ogg` de música vienen de GENESIS: **procedencia sin verificar**; anotarlo en `INVENTARIO_RECURSOS.md`. |
| Eco como identidad (señales, firmas, respuesta del mundo) | **PREPARAR** | Ya existe `Sonido.efecto("pulso"/"eco"/"membrana")`. Dejar una tabla de «señales» en datos (id, tipo, canal sensorial) sin lenguaje complejo. El Eco sobrenatural [F] no se mezcla con comunicación biológica [R]. |
| Criaturas/NPC autónomos acordes al estadio (§3) | **PEQUEÑO + DECIDE PO** | ORIGIN_001 reserva rivales con IA y población para ORIGIN 003. **Propuesta mínima dentro del límite:** que las hijas tengan necesidad de energía, deriven por quimiotaxis simple y no sigan siempre al jugador (E011 ya lo pide: «hija con comportamiento simple»). Un organismo de ambiente inerte pero reactivo (p. ej. un microbio que huye de un pulso) sería lo mínimo para responder la pregunta 3. **El PO decide si eso rompe el límite.** |
| Arquitectura de agentes (FSM + Utility AI, sin aprendizaje profundo) | **PREPARAR** | Coincido: FSM + utilidad simple, determinista por semilla, depurable. En E010 dejo la estructura «N organismos» con una interfaz `decidir(estado, entorno)`; sin implementar IA avanzada. |
| Hábitats distintos por mecánica, no por color (§11 E010) | **AHORA (E010)** | Ya es criterio de E010 (anillo de energía, ciclo húmedo-seco, mareas…). Lo reafirmo: cada hábitat tendrá al menos **una decisión propia** (ruta, momento o riesgo). Criterio de aceptación §14. |
| Premiar observación/experimentación | **AHORA (E010)** | Ejemplo barato: gradientes visibles y rastros (estela química) que el jugador puede seguir; un «hallazgo» registrable la primera vez que ocurre algo. |
| Transición de escala memorable, semilla causal (§11 E009) | **AHORA (E009)** | Ya es el criterio de E009 (el sitio visto desde órbita = hábitat donde termina). Añado: sonido de descenso que cambia con la escala (usa `Sonido`). |
| Narrativa: explicar qué es el Eco sin exposición técnica (§11 E008) | **AHORA (E008) + DECIDE PO** | Escribir la historia v1 desde cero (fluida, emocional), y **auditar el guion heredado** antes de reutilizarlo. Texto del guion se somete al PO antes de implementarlo. |
| Saltar/revisar cinemática sin romper la partida | **AHORA (E008)** | Ya es criterio de E008. |
| Comer = energía y materia, no órganos (§5) | **AHORA (diseño) / E011-E012** | Coincide con `DISENO_PROTOCELULA.md` (dieta por partes y presiones). Lo que debe cuidarse: que el panel de Evolución **no** sugiera «comí X → obtuve la parte Y». Se resuelve realmente con el editor (E012). En E010 solo evitar textos que digan lo contrario. |
| Variación heredable, desarrollo, selección (§5.2-5.4) | **PREPARAR** | Guardar en la partida un id de linaje y la lista de rasgos heredados (barato). El editor con costes es E012. |
| Parasitismo, bacteriófagos, ciclos lítico/lisogénico, HGT (§6) | **POSPONER + DECIDE PO** | Correcto científicamente y excelente idea, pero pertenece a una etapa microbiana posterior. **No** meterlo en protocélula (cronología). Decisión del PO: ¿se juega como virus, como parásito celular o solo como interacción ecológica? Queda en `IDEAS`. |
| Reproducción según linaje, editor adaptado (§7) | **POSPONER** | Excede E010. Para E011 basta la división con fases visibles (la protocélula es asexual). El editor adaptado al estadio es E012. |
| Filogenia por planeta (§8) | **PREPARAR / POSPONER** | Ahora: ids de linaje y rasgos heredados. El árbol completo y el generador por ancestro: más adelante (propongo ORIGIN 002/003, **DECIDE PO**). |
| Biosfera con memoria, rastros, narrativa ambiental, ecosistema emergente (§10) | **POSPONER** (salvo rastros simples) | Rastros químicos simples sí caben en E010; memoria del mundo y ecosistema emergente requieren población (ORIGIN 003). |
| Audio procedural por especie (§10.11) | **PREPARAR** | Es la `firma` de arriba. |
| Referencias de videojuegos (§9) | **Principios, sin copiar** | Ver §4. |
| Aprendizaje profundo en tiempo real | **NO COMPATIBLE** | Con Moto g54 y PC antiguo, y por depuración. Coincido con la nota. |
| Construcción, granjas, civilizaciones, crianza | **POSPONER** | Etapas con organismos capaces de ello. |

## 3. Qué propongo hacer **ahora**, ordenado y acotado (sin rehacer nada)
Todo esto requiere que el PO diga «sí» a cada punto; lo ordeno por costo/beneficio.
1. **Auditoría de herencia de EON** (docs, ~1 sesión): lista de lo reutilizado (cinemática, música, textos, parámetros) y de lo propio, con decisión por elemento: conservar / reescribir / retirar. Antes de cerrar E008. *Sin cambios de código.*
2. **E008:** historia v1 y guion escritos de nuevo desde la nueva dirección (curiosidad, escala, misterio del Eco), presentados al PO **antes** de implementar la cinemática. Continuidad cinemática → control del jugador.
3. **E007 (ajuste pequeño, tras tu escucha):** parámetro `firma` en las recetas y tabla de señales; anotar procedencia de los `.ogg`.
4. **E010:** una decisión o comportamiento distintivo por hábitat; rastros químicos legibles; «primer hallazgo» registrable; interfaz `decidir()` para N organismos; ids de linaje/rasgos en la partida.
5. **Mínimo viviente (DECIDE PO):** un organismo de ambiente simple que reaccione a pulsos y a la hija con necesidad de energía. Es lo único que respondería «qué criatura me responde» sin esperar a ORIGIN 003.

## 4. Principios extraídos de las referencias (sin copiar nada)
- **Subnautica / No Man's Sky:** misterio por señales y exploración guiada por curiosidad → rastros, audio direccional y hallazgos registrables en E009/E010.
- **Spore / Maneater:** crear y crecer con consecuencias → E012, con la corrección de la nota (dieta ≠ órganos).
- **Slime Rancher / Monomi Park:** criaturas con necesidades y comportamientos simples que producen situaciones → el «mínimo viviente».
- **Monster Hunter:** ecología legible, nichos → ORIGIN 003.
- **Rockstar / The Forest:** reacción y memoria de NPC → etapas con sistema nervioso.
No se copiaron assets, criaturas ni diseños; no se probó nada de esto en Godot.

## 5. Decisiones que necesito del PO (no las asumo)
1. ¿Autoriza la **auditoría de herencia de EON** (§3.1) y que E008 reescriba la historia desde cero?
2. ¿El «mínimo viviente» (§3.5) cabe en ORIGIN 001 o espera a ORIGIN 003?
3. ¿Quiere el parámetro de `firma` sonora en E007 (§3.3), una vez escuche las muestras?
4. Parasitismo/bacteriófagos: ¿virus jugable, parásito celular o solo interacción ecológica, y en qué versión?
5. Filogenia: ¿ids de linaje ahora y árbol completo en qué versión?

## 6. Lo que NO hice
No detuve nada, no cambié alcance, no implementé ideas de la nota, no toqué `main`, no integré PR alguno, y no verifiqué los bots de EON. Las clasificaciones son mi criterio; el PO decide.
