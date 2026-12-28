<!-- Snapshot histórico. Fuente exacta: docs/ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 568bc5eb3731f1bc30c63b801f5a6b973a1fea22. Se conserva como copia referencial dentro del expediente; su presencia aquí no cambia el estado de ideas ni integra automáticamente la propuesta al canon. -->

# I-029 — Ventana viva al universo: menú, carga y transiciones a escala procedural

**Estado:** propuesta registrada; pendiente de investigación, diseño y decisión del PO.  
**Origen:** aportación del PO, 20-dic-2026.  
**Ámbito:** menú principal, pantallas de carga y, a largo plazo, transiciones/cinemáticas.

## Idea central

En vez de mantener una cámara fija que solo presenta una galaxia, el menú podría funcionar como una ventana viva al universo de *Ecos del Cosmos*. Una cámara observadora recorrería el cosmos y cambiaría de escala de manera fluida, mostrando sucesos procedurales que ocurren en distintos lugares y momentos. La inspiración general en la sensación de contemplar el universo desde el menú de Spore no implica copiar su composición, cámara, interfaz, escenas, identidad visual, audio ni recursos. La solución debe tener lenguaje visual, ritmo, gramática de cámara y sistemas propios.

## Posibles escenas que puede descubrir la cámara

- Vista amplia del universo observable ficticio del juego: filamentos, cúmulos, galaxias y vacíos.
- Aproximación a una galaxia, su estructura y brazos.
- Viaje dentro de una galaxia hasta un sistema estelar y sus cuerpos orbitales.
- Encuentro con un agujero negro u otro objeto/acontecimiento astronómico.
- Fenómenos temporales: explosión estelar, colisión, impacto, destrucción de un planeta o alteración de un sistema, siempre con escalas y causas coherentes con el tipo de evento.
- Descenso desde un planeta hasta paisajes, plantas y animales.
- Macro/microzoom desde un ecosistema a microorganismos y estructuras celulares.
- Descubrimientos inesperados y fenómenos de menor escala que rompan la repetición de panorámicas cósmicas.

La cámara podría alejarse de nuevo y escoger otro destino, o continuar el viaje enlazando escalas. Los ejemplos son posibilidades, no un catálogo obligatorio.

## Proceduralidad y sensación de mundo vivo

- Selección ponderada de eventos por semilla y contexto; no todo debe ser completamente aleatorio ni ocurrir en cada visita.
- Reglas de plausibilidad: no mostrar una destrucción sin causa, ni fenómenos incompatibles con el objeto/escala.
- Mezcla de sucesos raros y escenas tranquilas; evitar que cada ciclo sea espectacular o caótico.
- Variación de trayectorias, encuadres, duración, velocidad, iluminación, composición, densidad y transición.
- Evitar repetición perceptible de secuencias; memoria temporal o historial de eventos recientes para espaciar repeticiones.
- La cámara no tiene que mostrar siempre el mismo orden de escalas; puede saltar, detenerse, observar y volver a alejarse.
- Los acontecimientos podrían pertenecer a la simulación/canon procedural del universo, o ser viñetas visuales no persistentes. Esta distinción queda por decidir: no fingir que una catástrofe afecta al universo guardado si solo era una escena de menú.

## Pantallas de carga

Se propone explorar una versión más pequeña de esta misma idea: microescenas procedurales relacionadas con el destino al que se está entrando, la etapa, el hábitat o el evento de transición. Por ejemplo, una aproximación orbital, una célula moviéndose en un fluido o una criatura en su ecosistema. Deben ser breves, ligeras, informativas y no bloquear la carga real.

## Cinemáticas

La cinemática de inicio actual no es definitiva. En una etapa posterior se debe replantear su narrativa, ritmo, encuadres, sonido y propósito; presentar alternativas sustancialmente diferentes y esperar selección expresa del PO. No fijar el guion actual como canon ni asumir que el menú procedural debe convertirse automáticamente en la cinemática de apertura.

## Principios técnicos y de producción

1. Construir el sistema como director de escenas/eventos y cámara por datos, no como una secuencia monolítica de vídeo.
2. Reutilizar sistemas visuales del juego cuando sea apropiado, pero disponer de presupuestos de calidad y versiones simplificadas.
3. Permitir LOD, impostores, partículas limitadas y cortes de escala cuando el zoom continuo sea demasiado costoso.
4. Poder funcionar en hardware modesto y en móvil; la espectacularidad no debe exigir renderizar simultáneamente todo el universo.
5. Cargar/precalentar la siguiente escena sin congelar el menú y ofrecer fallback estático o secuencia simple.
6. Separar el contenido visual del sistema de navegación para añadir nuevos tipos de sucesos sin reescribir la cámara.
7. Crear recursos, modelos, efectos, audio y animaciones originales; las referencias de Spore se estudian solo como experiencia de usuario, nunca como fuente de assets para copiar.

## Riesgos y preguntas abiertas

- ¿Qué parte del universo se simula y qué parte es una viñeta decorativa?
- ¿La cámara se mueve continuamente o alterna viajes con pausas contemplativas?
- ¿Qué límites de duración, movimiento y frecuencia evitan mareo y distracción?
- ¿Cómo evitar que eventos destructivos dominen el tono acogedor/exploratorio?
- ¿Cómo relacionar las escenas con la semilla maestra, el mundo canónico y la partida actual sin revelar spoilers?
- ¿Qué elementos se pueden generar en tiempo real y cuáles conviene precalcular?
- ¿Qué presupuesto de memoria, draw calls, partículas y tiempo de arranque se permite en PC antiguo y Moto g54?

## Relación con documentación existente

- I-021: catástrofes naturales multiescala.
- I-022: fenómenos estelares, galácticos y cosmológicos.
- I-024: trazabilidad de ideas y decisiones.
- I-028: catálogo visual de descubrimientos y recursos.
- PR #38: narrativa/cinemáticas actuales no canónicas.
- Auditoría estática de planeta/UI/audio 20-dic-2026: menú, calidad adaptativa, Compatibility y audio.

## Criterio de aceptación para futura investigación

Antes de implementar, elaborar:
- referencias de experiencia y análisis de diferenciación (sin copiar assets ni composición);
- guion de posibles recorridos/estados y reglas de selección;
- arquitectura de cámara/director procedural;
- separación entre eventos decorativos y eventos persistentes del universo;
- plan de LOD/fallback y presupuestos PC/Moto g54;
- prototipo visual original con varias escalas;
- prueba de repetición, legibilidad, carga y rendimiento;
- decisión explícita del PO.

**No aprobado para implementación todavía.** Es una idea de largo alcance que debe conservarse sin convertirla prematuramente en requisito del menú actual.


## Punto de partida real en `main` (revisión estática 20-dic-2026)

- El menú actual no es una galaxia panorámica: es una escena 3D con una célula procedural con flagelo, partículas CPU, moléculas como nodos individuales, destellos, una cámara con pequeño paralaje del ratón y movimiento suave de la célula. No viaja por el universo ni alterna escalas.
- El menú ya construye sus elementos por etapas y tiene un mecanismo de degradación si una etapa gráfica causó un cierre anterior. Esa arquitectura de creación por fases puede servir como antecedente para un director de escenas, pero el director I-029 sería más rico y con selección contextual.
- La pantalla de carga ya alterna cuatro láminas procedurales: mascota celular, planeta, galaxia y microorganismos. Cada lámina se dibuja por código, cambia con fundidos y se acompaña de burbujas, progreso de carga, consejos y una pausa mínima de presentación. Esto es un punto de partida útil: la propuesta no necesita sustituirlo todo, sino evolucionar de láminas independientes a microescenas con movimiento y contexto, si el rendimiento lo permite.
- La cinemática de inicio actual tiene una secuencia fija de unos 40,5 s y cinco transiciones de escala: universo, galaxia, sistema joven, colisión y origen celular. Usa una semilla fija para su universo visual y frases incrustadas en el script. Es una base conceptual de escalas cósmicas, pero el PR #62 revela un error de Godot en el constructor de TorusMesh y una aserción orbital fallida en la revisión de CI. No debe reutilizarse como implementación final sin rediseño y corrección.
- La cámara del menú y la cinemática son dos sistemas distintos. I-029 propone un director procedural propio que puede reutilizar ideas técnicas generales (cámara, escenas, LOD, fundidos) sin convertir la cinemática actual en una secuencia aleatoria ni copiar la composición de Spore.

**Archivos de referencia:** `juego/scripts/vista/menu.gd`, `carga.gd`, `carga_lamina.gd`, `cinematica_inicio.gd`, `juego/scripts/vista/transicion.gd`. Ver también auditorías estáticas y fallo PR #62.


### Relación con la línea visual 010A.1

La rama experimental PR #39 (`chatgpt/ORIGIN001-010A-artesanal-v2`) ya explora una identidad artesanal para el menú: paneles de papel/cartón con borde irregular, botones con espesor, paleta arcilla/terracota, célula decorativa mate y flagelo con crecimiento parametrizado. Su cámara/escena todavía no realiza el viaje multiescala de I-029. La rama sigue abierta/no integrada y sus capturas CI son de Linux/Xvfb, no validación física.

I-029 no reemplaza esa dirección visual ni propone volver a un menú de galaxia genérico. Propone que la composición artesanal se convierta en un observatorio vivo: la materialidad propia de la interfaz convive con un fondo/escena 3D procedural de escala variable. El contraste entre UI táctil hecha a mano y universo dinámico puede convertirse en parte de la identidad original.
