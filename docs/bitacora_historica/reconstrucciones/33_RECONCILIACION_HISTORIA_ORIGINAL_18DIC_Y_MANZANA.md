# Reconciliación 33 — historia original del 18-dic y relación con el misterio de la manzana

**Estado:** recuperación de contexto previo completada; estructura general de apertura confirmada por el PO, storyboard de 14 planos aún preliminar y sin guion final.  
**Rama:** `archivo/bitacora-maestra-2026-12-28`.  
**No modifica:** canon, cinemática, escenas ni código.

## 1. Hallazgo de continuidad

Se recuperó contexto de conversaciones del 18-dic-2026 que no estaba incluido como documento autónomo en la bitácora de octubre. La dirección original aceptada por el PO es **«Del universo a una pequeña vida»**:
- inicio tipo Big Bang;
- expansión y enfriamiento del universo;
- primeras estrellas y galaxias;
- discos de gas y polvo, acumulación, planetesimales y colisiones;
- planeta y hábitat generados;
- química prebiótica plausible, membranas, vesículas y protocélulas;
- una vida diminuta experimenta el entorno;
- el jugador toma control directamente al terminar la introducción.

El PO aceptó explícitamente comenzar como el Big Bang y continuar directamente al modo jugable, con la continuidad de cámara/juego como referencia de experiencia (no como copia de Spore).

## 2. Storyboard 001 — lo que se sabe y lo que no

El 18-dic se preparó una propuesta preliminar de 14 planos y aproximadamente 85–95 segundos. Su estructura general es la anterior: cosmología, formación estelar/galáctica, discos planetarios/acreción/colisiones, planeta/hábitat, química prebiótica, protocélula y entrega de control.

**Límite de la recuperación:** las fuentes recuperadas no detallan cada uno de los 14 planos por separado. No hay datos fiables para asignar a cada plano duración exacta, movimiento de cámara, narración, texto, sonido o transición. No inventar una tabla de 14 tomas ni declarar que el guion esté escrito.

La transición final por *match cut* (mismo encuadre, posición/orientación de protocélula y cámara entre cinemática y escena jugable, oculto por destello/disolución breve) fue una propuesta del asistente, no una aceptación explícita del PO. Sí consta que el flujo debe continuar directamente a control jugable y conservar semilla/genoma reproducibles.

## 3. Relación con las otras fuentes narrativas

| Fuente | Enfoque | Relación con la historia del 18-dic |
|---|---|---|
| Anexo 08 (oct-2026), reconstrucción 20 | «Primer despertar»: oscuridad, señales, acontecimiento incompleto, microhábitat y percepción celular | Idea anterior y alternativa de apertura íntima. Sus recursos sensoriales pueden conservarse como transición al tramo celular, pero no reemplazan por sí solos el prólogo cósmico aceptado en diciembre. |
| Historia original aceptada (18-dic) | Big Bang → universo/galaxias → mundos → química prebiótica → protocélula → control | Dirección principal recuperada. No afirma un origen mágico ni una explicación científica definitiva de la abiogénesis. |
| Propuesta de manzana/recipiente (25-dic) | Anomalía: descomposición/transición y una forma final que recuerda al comienzo; hipótesis ciclo/memoria/observador | Misterio posterior que puede superponerse como pista o marco narrativo; no hay evidencia de que haya sustituido la estructura de apertura del 18-dic. |
| Replanteamiento cósmico (25-dic) | Formación de sistemas/planetas, impactos, enfriamiento y habitabilidad | Desarrollo visual/técnico del tramo cosmológico de la historia original. Sigue siendo propuesta de diseño, no canon completo. |
| Diseño del PO (27-dic) | Colisiones visibles, destinos de materia, reacreción y consecuencias distintas para biosfera superviviente o mundo estéril | Requisitos de legibilidad y resultado físico para el evento cósmico; no redefine por sí solo el misterio de la manzana. |
| ORIGIN 001/002 | Apertura cosmos→célula en ORIGIN 001; formación planetaria multicuerpo completa en ORIGIN 002 | El prólogo puede anticipar visualmente el impacto; el modelo completo de acreción y formación planetaria sigue fuera del cierre de ORIGIN 001. |

## 4. El misterio de la manzana no debe borrar el arco de origen de vida

La propuesta del 25-dic plantea una anomalía narrativa, no una teoría científica. No explica el Big Bang, no sustituye la evolución cósmica y no prueba que la materia reconstruya espontáneamente una manzana idéntica.

La historia del 18-dic sigue siendo la columna vertebral de la apertura. La manzana puede ser:
- una pista visual/sonora que aparece dentro del prólogo;
- un misterio que el jugador encuentra después de empezar a jugar;
- una interpretación de la continuidad entre escalas;
- o una revelación posterior.

Ninguna posición se declara canon hasta decisión del PO. El Eco puede actuar como huella/señal/memoria ambigua, pero no se debe afirmar que crea la vida ni que el recipiente crea literalmente el universo.

La conversación posterior también registra la intención del PO de que, una vez decidido el misterio de la manzana encerrada, se pueda generar un nuevo universo. La relación exacta entre el misterio y la generación (causa literal, transición de menú, reinicio procedural o conexión simbólica) no está especificada en una fuente formal y debe seguir abierta.

## 5. Influencias y originalidad

La conversación del 18-dic comparó referencias de experiencia, no pidió copiar su estructura literal:
- Spore: amplitud evolutiva y transición desde escala cósmica hasta control.
- ARK: tensión, descubrimiento y supervivencia.
- I Am Fish: vulnerabilidad y personalidad de una criatura pequeña.
- I Am Bread: claridad de objetivo, sorpresa y humor situacional.

La síntesis debe mantener identidad propia: biología plausible, ciencia diferenciada de concesiones [C], Ecos/resonancia, ecosistemas y materialidad artesanal. Las referencias no son fuentes para copiar código, diseño de interfaz ni escenas.

## 6. Reconciliación con el estado técnico actual

- `CinematicaInicio` ya contiene seis fases y una selección determinista entre impacto, encuentro cercano y ausencia de gran colisión.
- La semilla 741 de CI #94 muestra el evento de impacto con contacto/fractura/reacreción; otras semillas pueden seleccionar un encuentro cercano o ningún gran impacto.
- La secuencia actual es una puesta en escena técnica, no un guion final aprobado.
- El modelo de colisión es determinista y simplificado, no simulación hidrodinámica ni N-body completa.
- La cámara termina en el hábitat/Protocélula y transfiere control; no se debe confundir el código actual con la aceptación del guion de 14 planos.
- La apertura actual no contiene la manzana/recipiente como causa explícita del universo; ese misterio sigue sin integración canónica.
- La escena celular inicial debe conservar la vulnerabilidad, percepción progresiva y respuesta al entorno del Anexo 08, aunque el prólogo cósmico del 18-dic sea la columna vertebral.

## 7. Decisiones que faltan

1. Aprobar el guion definitivo de la apertura y escribir los 14 planos reales con duración, cámara, acción, audio y transición.
2. Decidir dónde aparece por primera vez la manzana/recipiente y si el jugador puede verla antes de la primera célula.
3. Definir si el misterio se conecta simbólicamente con la generación de un nuevo universo o si tiene una causalidad interna.
4. Definir el papel del Eco: señal, huella, memoria, observador o combinación ambigua.
5. Aprobar cómo se representan los impactos sin convertir todos los encuentros cercanos en colisiones.
6. Acordar el *match cut* final o una alternativa de continuidad cámara/control.
7. Recuperar cualquier versión escrita/visual antigua que el PO recuerde antes de producir un guion nuevo.

## 8. Procedencia y nivel de certeza

- Conversación previa del 18-dic-2026, 19:20–19:36: concepto «Del universo a una pequeña vida», aceptación del inicio tipo Big Bang y continuidad directa al modo jugable; storyboard preliminar de 14 planos/85–95 s.
- Conversación del 20-dic-2026: dirección de evolución más allá de especie/civilización y secuencia microscópica.
- Reconstrucción 20 / Anexo 08, Registro Maestro v1.6, líneas 2978–3030.
- Snapshots PR #63 del 25-dic: propuesta del recipiente/manzana y replanteamiento de origen cósmico/acreción.
- Main: `docs/DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md`, `docs/ORIGIN_001.md` y `docs/HOJA_DE_RUTA.md`.

**Conclusión:** la apertura original aceptada es un viaje del Big Bang a una protocélula jugable. El primer despertar íntimo es una idea anterior que puede enriquecer el tramo celular. La manzana/recipiente es un misterio posterior aún no canónico; no debe borrar ni reemplazar el arco cósmico-biológico.
