# Observaciones del PO: evolución, división, colisión planetaria y órbitas

**Fecha:** 2026-12-20  
**Rama:** `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`  
**PR de trabajo:** #62 (borrador; no fusionar)  
**Estado:** diagnóstico y planificación; no declara resueltas las observaciones.

## 1. Observaciones nuevas del PO

1. El modo Evolución se percibe igual que la versión anterior de Claude.
2. La acción/modo «Dividir» crea organismos similares al jugador que permanecen agrupados, sin autonomía ni contribución visible.
3. No existe todavía un editor de criaturas integrado como experiencia real. El PO quiere una evolución con identidad propia, no una copia del editor de Spore ni de Sproyt.
4. En la apertura, el impacto planetario no comunica una colisión/acreación convincente: se ve un destello y el planeta queda rojo, pero no se aprecia la transformación del cuerpo, la incorporación de material ni el resultado geológico.
5. El sistema joven muestra varios protoplanetas con órbitas que el PO percibe superpuestas o incorrectas; cada planeta debe ocupar una órbita diferenciada y tener historia/estado propio aunque el jugador no esté explorándolo.

## 2. Auditoría estática de la implementación actual

### 2.1 Evolución y división celular
En `juego/scripts/etapas/celula/sim_celula.gd`:
- `dividir()` cambia la fase a `dividida`, incrementa el contador y genera dos posiciones en `hijas`.
- No se ve en esta clase un estado persistente/individual para cada hija, metabolismo propio, necesidades, objetivo, percepción, decisión o contribución al linaje.
- `evolucionar(m)` solo comprueba ADN/coste y añade el identificador a `mejoras`.
- `Genoma.con_parte()` permite anexar partes al genoma, pero esta ruta no constituye por sí sola un editor visual/interactivo ni un ciclo de evolución con selección, consecuencias y gestión de organismos.
- Esto es consistente con la observación del PO de que las hijas aparecen junto al jugador y no hacen nada útil. Se requiere seguir la integración de UI/escena antes de atribuir todos los síntomas a una sola clase.

### 2.2 Impactos en la apertura
En `juego/scripts/vista/cinematica_inicio.gd`:
- `_impacto()` incrementa el contador, dispara una luz, escala el cuerpo central un 9% en función del radio, oculta el impactor, crea una onda naranja y emite partículas.
- `_animar_colision()` hace aparecer una capa fundida y luego reduce su alfa.
- No hay una fase explícita de fragmentación, acreción visible de los escombros al cuerpo, remodelación de silueta/corteza, ni transición geológica que haga evidente qué cambió después de cada impacto.
- Por ello la queja del PO es válida: el código actual tiene señal de impacto, pero no representa suficientemente la transformación física del planeta.

### 2.3 Órbitas del sistema joven
En `_crear_sistema_joven()` cada cuerpo recibe un radio inicial distinto `22 + i * 2.6`, ángulo y velocidad angular diferenciados. Sin embargo, `_animar_sistema()` reduce cada distancia hacia el 80% de su propio valor durante la fase:
`d = lerpf(d, d * 0.8, ...)`.
No se ha demostrado que todos compartan literalmente la misma órbita, pero el movimiento y la composición actual no establecen con claridad carriles orbitales estables, separación, inclinaciones, excentricidades ni identidad visual/temporal de cada planeta. Se necesita una escena de sistema físicamente coherente y legible, no una fila de esferas que convergen al mismo centro visual.

## 3. Organización recomendada de las entregas antes del relevo

No existe en el acuerdo vigente una Entrada oficial «010C». No inventar una nueva entrada numerada ni alterar el plan maestro. Mantener:
- Entrada oficial 010 = Mundo celular.
- Entrada oficial 011 = Célula y etapa.
- 010A y 010B son subentregas internas de ChatGPT, no entradas oficiales.

### 010A — cerrar la experiencia global (sigue siendo prioridad inmediata)
Completar la aceptación real de la candidata: continuidad cinematográfica, paquete íntegro, guía, audio con identidad propia y validación honesta. Incorporar aquí la corrección de la apertura:
- 010A.5/6: corregir el sistema orbital de la cinemática y mostrar la acreción/transformación del planeta.
- No declarar la colisión lista por una CI verde: revisar secuencia de capturas y resultado visual para semillas/cuerpos diferentes.
- La corrección de raíces futuras ocultas sigue pendiente de inspección renderizada secuencial aunque la suite headless pase.

### 010B — biología, linaje y editor de organismos (bloqueada hasta aceptación explícita de 010A)
Usar el alcance ya acordado: anatomía/planes corporales, partes y capacidades con costes/contrapartidas, herencia y desarrollo, materiales biológicos, rig y animación procedural, comportamientos con presupuesto, catálogo y editor con previsualización.
Añadir como requisitos de aceptación explícitos:
- «Dividir» crea hijas diferenciadas y persistentes, no clones decorativos pegados al jugador.
- Las hijas tienen al menos un conjunto mínimo de estados y necesidades; perciben/deciden/actúan dentro de un presupuesto de simulación y distancia/LOD.
- Cada hija puede contribuir al linaje (p. ej. buscar/absorber recursos, explorar, proteger, reproducirse o transmitir rasgos) según capacidades heredadas; no todas deben hacer todo.
- El jugador puede observar relaciones madre/hijas, parentesco, rasgos heredados, variación y consecuencias de selección.
- El editor es una herramienta jugable integrada: seleccionar/colocar partes, ver coste y efectos, previsualizar forma/material/locomoción y validar el organismo antes de aplicarlo. No un menú cosmético aislado.
- La evolución debe conectar cambios de genoma con forma, movimiento, percepción, dieta/obtención de energía, coste y supervivencia. No limitarse a sumar ADN y añadir una parte.

### Correcciones transversales de universo antes del relevo a Claude / Entrada 011
- Sistema planetario: órbitas separadas y estables, parámetros orbitales por planeta, masas/tamaños, inclinación/excentricidad simplificadas cuando proceda; cada planeta mantiene semilla/identidad, historia y evolución fuera de cámara. El jugador no debe tener que visitarlos para que existan en el lore/simulación.
- Colisión y formación planetaria: impactos con transferencia de masa, eyección y reacreción de escombros, cambio progresivo de radio/silueta, corteza fundida y enfriamiento; no limitarse a teñir de rojo el planeta.
- Mantener exactitud científica: no forzar todos los sistemas a repetir una única historia de impactos. El generador decide escenarios coherentes con sus masas, órbitas y composición; el mundo del jugador puede tener una historia distinta a la de otros planetas.
- Determinar qué parte pertenece a la cinemática 010A y qué parte es simulación/lore persistente de la Entrada 010; documentar contrato para que la Entrada 011 no vuelva a implementarlo.

## 4. Secuencia de trabajo y puertas

1. Cerrar la corrección actual de 010A.6.2 con inspección visual secuencial de la apertura.
2. Corregir y validar la cinemática de sistema orbital e impacto/acreción como parte del cierre de 010A, sin empezar un editor completo antes de que el PO acepte la puerta A.
3. Renovar la identidad sonora y completar el paquete/guía de aceptación 010A.
4. Entregar 010A; esperar prueba y aceptación explícita del PO.
5. Solo entonces comenzar 010B con linaje autónomo + evolución real + editor de organismos, siguiendo el alcance anterior.
6. Integrar y documentar los contratos de universo/planetas/linaje que necesita Entrada 011.
7. Preparar el relevo a Claude para las entradas 011–014 solo después de completar las entregas de ChatGPT y recibir autorización expresa del PO. No asumir que Claude está reanudado por el mero hecho de terminar un bloque.

## 5. Restricciones de coordinación
- Claude permanece pausado.
- No modificar `main`, no fusionar PR y no borrar PR históricos.
- Mantener el trabajo en ramas/PR y registrar investigación, decisiones, cambios, pruebas y limitaciones.
- Las CI headless no sustituyen la inspección renderizada, pruebas de juego del PO ni pruebas en PC antiguo/Moto G54.
- No prometer una entrega 010A aceptable mientras falten los puntos de su puerta de aceptación.


## Addendum de continuidad — 28-dic-2026

Estado de la comparación actual: PR #62 conserva una secuencia visual con varios impactores, pero no pasa masas individuales a un cálculo agregado por cuerpo. PR #67 y main seleccionan el impactor principal de mayor masa; el modelo recibe `[masa_impactador]`. Esta decisión deja un impacto de dos cuerpos (objetivo + principal) para la apertura 010A y mantiene el portado multicuerpo con transferencia de masa, composición, eyección, reacreción y posibles lunas/cometas como trabajo futuro de ORIGIN 002. No se pierde la idea: queda registrada para una implementación físicamente coherente.

El sistema de evolución/división sigue con hijas sin autonomía persistente y no existe todavía un editor de organismos jugable; estas brechas pertenecen al alcance bloqueado de 010B, no se declaran resueltas por la consola de pruebas ni por el núcleo de supervivencia.


## Corrección del inventario visual — 28-dic-2026

La apertura produce 16 capturas principales y 16 diagnósticos adicionales; junto con 8 imágenes de revisión, 6 de carga/dioramas y 4 de microcinemática, la cobertura total correcta es **50 PNG 1280×720**. El run `52199669298` completó las cuatro familias y falló solo por el contador esperado de 34. Se corrigió la aserción a 50; no se eliminan ni reducen capturas.


## Reconciliación de la quinta consolidación — Reconstrucción 50

La Reconstrucción 50 conserva el alcance de «El nacimiento de un linaje», la diferencia entre hijas visibles y autonomía persistente, la anatomía/editor como trabajo 010B, y las reglas de aceptación 010A. Se enlaza además el misterio de la manzana y la memoria de biosferas como capas narrativas/ideas (I-030/I-031), no como canon técnico. Los impactos deben distinguir contacto, sobrevuelo y casi-acierto; la revisión de 50 capturas muestra contacto en una semilla, no garantiza todos los seeds ni acreción planetaria completa.
