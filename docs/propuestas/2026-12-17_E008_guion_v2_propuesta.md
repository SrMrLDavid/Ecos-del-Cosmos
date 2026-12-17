# E008 — Guion v2 del prólogo: «La señal» (propuesta para el PO)

**Fecha:** 2026-12-17  
**Autor:** ChatGPT, a partir del guion v1 de Claude y de la dirección del PO.  
**Estado:** propuesta de revisión. No aprobada ni implementada.  
**Base:** `propuestas/2026-12-16_E008_guion_v1_para_revision_del_PO.md`, `DISENO_Origen_Eco.md`, decisiones de la protocélula del 16-dic, dirección artesanal del PO del 14–17 dic.

## 1. Objetivo narrativo

La introducción no explica el origen científico de la vida ni revela quién produce el Eco. Presenta una señal misteriosa y conecta visualmente tres escalas: universo, mundo de la partida y organismo controlado.

El Eco es ficción [F]. No afirma que una vibración real haya originado la vida terrestre. El jugador debe experimentar una relación entre pulsos antes de entenderla.

**Sensación buscada:** silencio, curiosidad, escala, inmersión y una transición íntima hacia una experiencia microscópica. No convertir la cinemática en una clase de astronomía.

## 2. Parámetros recomendados

- Duración objetivo: aproximadamente 40–55 segundos, ajustable al ritmo de la edición; no alargar por alcanzar una cifra.
- Saltable desde el primer momento mediante mantener un control; el salto debe llevar al estado de juego correcto.
- Sin narrador explicativo ni diálogos.
- Texto en pantalla: 0–3 frases cortas, cada una con una función emocional concreta. No presentar nombres científicos ni términos de producción.
- Sonido: un motivo original del Eco, reconocible pero no estridente; mezcla a nivel seguro y con espacio para el ambiente del hábitat.
- La cinemática utiliza el planeta y el hábitat de la semilla de esa partida. No debe mostrar un planeta genérico que contradiga el destino jugable.

## 3. Storyboard propuesto

| Beat | Tiempo orientativo | Imagen | Sonido | Texto |
|---|---:|---|---|---|
| 1. Silencio | 0–6 s | Oscuridad casi total. Un pequeño objeto luminoso aparece como una pieza artesanal suspendida en un espacio profundo. No mostrar de inmediato una galaxia completa. | Casi silencio; un fondo muy tenue. | Ninguno. |
| 2. La señal | 6–14 s | Un pulso concéntrico atraviesa la escena. Las estrellas y el polvo responden apenas; el espectador no sabe si la onda los mueve o si es una ilusión. | Motivo original del Eco: breve, de identidad clara y cola espacial controlada. | «Algo llama.» |
| 3. Un mundo | 14–23 s | El pulso encuentra el sistema de la partida. La cámara elige el planeta que se usará realmente y se aproxima; no explicar científicamente su formación. | El motivo se transforma sutilmente, conservando una relación reconocible con el original. Entra un matiz del ambiente planetario. | Ninguno. |
| 4. Descenso | 23–34 s | Transición continua hacia el hábitat real: fumarola, poza termal, océano bajo hielo, poza de marea o gotas atmosféricas. El escenario tiene identidad y materiales propios. | El ambiente del hábitat emerge. No tapar el motivo del Eco. | Ninguno. |
| 5. Lo diminuto | 34–45 s | La cámara llega al nivel microscópico. Se ve una membrana/protocélula y una perturbación tenue. Una partícula o microbio ambiental responde de forma ambigua al pulso. No mostrar una explicación literal del Eco. | El mismo motivo aparece amortiguado por el medio; se siente cercano al organismo, no como un efecto fuerte. | «Y algo responde.» (opcional; se puede eliminar si la imagen basta). |
| 6. Entrega de control | 45–55 s | La cámara se detiene a distancia jugable. El organismo ocupa una posición legible; la interfaz aparece gradualmente y no tapa la escena. | El ambiente permanece. El pulso se extingue de forma natural. | «Escucha.» (opción recomendada, breve; pendiente de aprobación del PO). |

## 4. Cambios con respecto al guion v1

1. La señal no debe explicarse con «Nadie sabe quién» si la imagen ya deja clara la pregunta; evitar verbalizar cada misterio.
2. Reducir la cantidad de textos. Las frases deben ser evocadoras, no informativas.
3. No afirmar «la vida nace de una vibración». El Eco es un hilo narrativo ficticio que acompaña al jugador.
4. El descenso debe terminar en el hábitat de la partida, no en una ubicación de ejemplo.
5. La escena microscópica debe mostrar reacción sin convertir el microbio sensorial en requisito para que la cinemática funcione.
6. El HUD debe entrar sin un corte visual brusco; el jugador debe saber inmediatamente que ya puede moverse.
7. El estilo artesanal debe orientar composición, materiales y luz, no exigir efectos pesados.

## 5. Dirección visual aplicada al prólogo

Propuesta de lenguaje visual:
- Universo como maqueta oscura y profunda, no como un render astronómico fotorrealista.
- Planeta y hábitat como diorama con profundidad por capas.
- Formas orgánicas con acabado artesanal discreto; sin textura de papel aplicada de forma idéntica a todo.
- Iluminación puntual y sombras controladas, priorizando Compatibility.
- Transición de escala limpia, con cámara estable y pocas partículas de alta densidad.
- El Eco puede alterar ligeramente el brillo, el polvo o la respuesta de elementos físicos, sin un efecto de onda costoso.

La dirección artesanal se detalla por separado en `2026-12-17_direccion-artistica-cosmic-handcrafted.md`.

## 6. Requisitos de accesibilidad y robustez

- Mantener la opción de saltar durante toda la secuencia.
- Respetar los ajustes de volumen; no reproducir el sting ni la música de la cinemática a 0 dB.
- Evitar destellos intensos, flashes rápidos o vibración visual continua.
- El movimiento de cámara debe permitir saltar o reducir movimientos fuertes cuando exista opción de accesibilidad.
- No bloquear controles ni dejar el juego suspendido si la cinemática se interrumpe.
- La pantalla, el HUD y el texto deben ser legibles en el Moto G54 y en resoluciones bajas.
- Si el hábitat no está disponible por una limitación de la entrada, usar una toma abstracta que no contradiga la partida; no inventar un hábitat distinto.

## 7. Pendiente de aprobación del PO

1. ¿Aprueba el tono de curiosidad y misterio con 0–3 frases?
2. ¿Prefiere mantener «Algo llama» y «Escucha», o eliminar uno de ellos?
3. ¿La duración objetivo 40–55 s le parece adecuada?
4. ¿Aprueba que el origen del Eco siga sin explicarse durante ORIGIN 001?
5. ¿La escena microscópica debe mostrar al microbio sensorial, una perturbación del medio o solo la protocélula?
6. ¿El cuaderno se limita a una mención visual o no aparece en el prólogo?

Hasta la respuesta del PO, el guion v2 es una propuesta. No autoriza a Claude a modificar `cinematica_inicio.gd` ni recursos narrativos.
