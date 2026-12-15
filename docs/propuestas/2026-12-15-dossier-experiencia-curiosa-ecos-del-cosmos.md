# Dossier de diseño — Hacer que Ecos del Cosmos despierte curiosidad

**Fecha:** 2026-12-15  
**Estado:** propuestas exploratorias; ninguna aprobada ni implementada.  
**Propósito:** investigar por qué un prototipo procedural puede sentirse como simulador técnico y proponer experiencias que conviertan sus sistemas en descubrimiento, sorpresa y expresión del jugador.

## 1. Diagnóstico de diseño

El problema que describe el PO no se resuelve necesariamente añadiendo más variables, planetas, barras o algoritmos. Un sistema puede ser técnicamente complejo y seguir siendo aburrido si el jugador:
- no tiene una intención clara;
- no puede leer qué está ocurriendo;
- no percibe una relación entre su acción y el resultado;
- no descubre nada que cambie su comprensión del mundo;
- no ve consecuencias persistentes;
- no puede expresarse mediante sus decisiones.

La documentación de la protocélula ya contiene verbos y sistemas (moverse, absorber, percibir gradientes, gestionar energía, crecer, dividirse, elegir descendencia y adaptación), pero todavía describe una etapa futura en la que gran parte de las mecánicas no existe. El estado de la rama documental consultada también es antiguo: `docs/ESTADO.md` dice que solo está terminada la Entrada 002 y que la siguiente es E006, mientras que el relevo de `docs/COORDINACION.md` y los PR actuales registran E006, 006A y E007. Por tanto, ese archivo de estado necesita reconciliación por su responsable; no se debe usar como descripción actual de lo que el jugador puede probar.

## 2. Qué aporta la investigación de experiencia de juego

### Curiosidad
El trabajo “Exploring Curiosity in Games” (2024) propone tratar la curiosidad como un conjunto de dimensiones relacionadas con novedad, complejidad, ambigüedad, reto e incertidumbre, y advierte contra reducirla simplemente a «poner cosas ocultas». Una incógnita solo funciona cuando el jugador tiene pistas y puede hacer algo para reducirla.

### Exploración legible
El estudio de Gómez-Maureira et al. (2021), publicado en *Proceedings of the ACM on Human-Computer Interaction*, estudia patrones de diseño de niveles asociados a exploración impulsada por curiosidad. Sus resultados indican que algunos patrones elevan la exploración, aunque el efecto depende de las condiciones y motivaciones del jugador. No hay un truco universal que garantice interés.

### Agencia y significado
Fabricatore, Gyaurov y Lopez (2019) describen el juego como ciclos iterativos: el jugador define o acepta un objetivo, evalúa el entorno, planea, actúa y evalúa el resultado. El mundo debe comunicar información útil antes y después de la acción. El propio estudio advierte que la relación entre significado percibido y calidad del juego es metodológicamente compleja; no afirma que una sola característica garantice diversión.

Bodi y Thon (2020) distinguen dimensiones de agencia, entre ellas la espacial-exploratoria: la capacidad de recorrer y atravesar el espacio. Para Ecos del Cosmos, esto respalda que la escala y la navegación sean parte de la fantasía, no solo una transición técnica.

**Conclusión de diseño:** no basta con simular. El juego debe convertir variables en señales perceptibles, señales en preguntas y preguntas en acciones que produzcan consecuencias reconocibles.

## 3. Bucle de curiosidad propuesto

**Notar → sospechar → acercarse → experimentar → interpretar → cambiar → recordar.**

1. **Notar:** algo llama la atención a distancia (una columna, un patrón de color, una vibración, una forma que no encaja).
2. **Sospechar:** el jugador puede formular una hipótesis sencilla («¿será energía?», «¿por qué se mueve hacia arriba?»).
3. **Acercarse:** el espacio permite elegir ruta, distancia o momento.
4. **Experimentar:** el jugador cambia su orientación, toca, absorbe, se ancla, espera o modifica su forma.
5. **Interpretar:** sonido, movimiento, color, deformación o comportamiento del entorno comunican una respuesta.
6. **Cambiar:** el jugador altera su cuerpo o estrategia.
7. **Recordar:** el mundo conserva una consecuencia, una descendencia, una cicatriz, un patrón o un descubrimiento.

Una señal debe ser sugerente, no engañosa: si parece calor, debe estar relacionada con temperatura; si es el Eco, la ficción debe diferenciarse de las señales naturales.

## 4. Ideas frikis y útiles, derivadas de investigación

### IDEA A — El océano microscópico tiene clima
**Inspiración científica:** tapetes microbianos modernos presentan microgradientes químicos y migraciones verticales sincronizadas con ciclos diarios de luz. Estudios de comunidades de tapetes muestran cambios funcionales asociados a gradientes redox.

**Fantasía:** el jugador no nada en un fondo estático; atraviesa un paisaje que respira. Durante el día, filamentos fotosintéticos migran hacia la luz y forman una capa de color. Al cambiar la luz, otros organismos ocupan el espacio. Una misma región cambia de aspecto y de recursos con el tiempo.

**Mecánica potencial:** ciclo día/noche local, gradientes de oxígeno/sulfuro y capas microbianas que se desplazan. El jugador puede esperar, seguir una capa o aprovechar el momento en que se acumula un recurso.

**Presentación:** ondas de color lentas, filamentos que se elevan como auroras submarinas, sonido ambiental que cambia según la capa dominante.

**Clasificación:** [R] existen tapetes y migraciones diarias modernas; [X] usar un ecosistema concreto como análogo jugable del Precámbrico; no afirmar que reproduce exactamente el pasado.

### IDEA B — Tu protocélula puede ganar una guerra sin atacar
**Inspiración científica:** Chen, Roberts y Szostak (2004) mostraron que vesículas modelo con mayor presión osmótica interna pueden adquirir lípidos de vesículas menos tensas, que se encogen.

**Fantasía:** la competencia entre protocélulas parece una danza de membranas, no un combate convencional. Una célula se hincha y crece mientras otra pierde superficie; el jugador ve que su química interna tiene consecuencias físicas.

**Mecánica potencial:** contenido interno, tensión osmótica, disponibilidad de lípidos y estabilidad de membrana influyen en crecimiento. La célula no recibe puntos abstractos: cambia de volumen y forma. Una división puede producir descendientes de tamaño distinto.

**Presentación:** membranas translúcidas, transferencia visible de partículas lipídicas, tensión con pulsos sonoros suaves.

**Clasificación:** [R] efecto demostrado en vesículas modelo bajo condiciones experimentales; [H] relevancia para escenarios prebióticos; la simulación simplificada es [X].

### IDEA C — Navegación por olores que no se ven
**Inspiración científica:** la quimiotaxis bacteriana tiene papeles ecológicos más amplios que perseguir nutrientes: orientación, expansión de colonias, localización de socios y segregación espacial.

**Fantasía:** el jugador aprende a «oler» el universo antes de tener ojos. No aparece una flecha de misión; el agua se deforma, partículas derivan, la membrana responde y un zumbido cambia de tono cuando se orienta hacia un gradiente.

**Mecánica potencial:** un modo sensorial temporal resalta dirección/intensidad de una variable. La señal puede ser ambigua porque varias sustancias se mezclan. El jugador debe moverse y comparar lecturas.

**Presentación:** estelas de partículas, halos de baja intensidad, vibración localizada y sonido espacial discreto.

**Clasificación:** [R] quimiotaxis bacteriana moderna; [X] su abstracción en el sistema sensorial de una protocélula prebiótica.

### IDEA D — El Eco es el único patrón que no pertenece al ecosistema
**Inspiración:** el documento del juego ya define el Eco como ficción [F]. Los sistemas naturales pueden producir ritmos, sincronías y ciclos; el Eco debe destacar por romper sutilmente las reglas aprendidas.

**Fantasía:** al principio el jugador confunde el Eco con corrientes, pulsos químicos o vibraciones del hábitat. Tras varias generaciones, descubre que el patrón se repite incluso cuando cambian las condiciones locales.

**Mecánica potencial:** señales ambientales naturales varían según hábitat; el Eco conserva una firma reconocible entre ellos. La sintonía se gana por percepción y decisiones, no por recoger tres objetos idénticos.

**Presentación:** un motivo sonoro muy breve y reconocible, deformación de partículas y resonancia de descendientes. Evitar explicar el misterio con texto temprano.

**Clasificación:** [F], usando ritmos naturales [R] como contraste.

### IDEA E — Evolución como editor vivo, no como árbol de mejoras
**Inspiración:** I-019 ya registra el concepto aprobado de editor libre de criatura, con presupuesto de ADN. La investigación sobre protocélulas permite además representar consecuencias físicas de la composición interna y la membrana.

**Fantasía:** el jugador no selecciona «+10 % de velocidad». Cambia el contorno, la distribución de membrana y la colocación de estructuras; luego sale al entorno y descubre que su diseño funciona en unas condiciones y fracasa en otras.

**Mecánica potencial:** editor de criatura libre con coste de construcción, pero toda modificación afecta arrastre, absorción, resistencia, almacenamiento y gasto energético. Antes de confirmar, una vista previa cualitativa muestra qué variables podrían cambiar; el mundo demuestra el resultado real.

**Presentación:** morphing orgánico, vista 3D de la membrana, piezas integradas físicamente, sin convertirlo en una pantalla de estadísticas.

**Clasificación:** [X] para la libertad de diseño del jugador en etapa protocelular; concepto I-019 ya aprobado por el PO, ubicación estructural aún pendiente.

### IDEA F — El descubrimiento cambia el paisaje
**Inspiración:** la continuidad de escalas es una decisión aprobada. Los tapetes microbianos pueden alterar gradientes y contribuir a cambios ambientales; los procesos biológicos pueden dejar estructuras persistentes.

**Fantasía:** el jugador descubre que no es un visitante de un decorado. Sus linajes y los de otras formas de vida dejan rastros: películas microbianas, depósitos, burbujas, cambios de color, zonas agotadas o enriquecidas.

**Mecánica potencial:** efectos persistentes limitados a pequeñas regiones; las generaciones siguientes encuentran el entorno modificado. En etapas posteriores, el mismo principio escala a arrecifes, bosques, ciudades y terraformación.

**Presentación:** capas que se acumulan, huellas biológicas, zonas que cambian con el paso del tiempo.

**Clasificación:** [R] organismos y tapetes pueden modificar microambientes; [X] persistencia y alcance exactos del sistema del juego.

## 5. Cómo convertir el prototipo en una experiencia sin pedir una superproducción

No recomiendo intentar construir todas las ideas a la vez. Propongo que, cuando el PO y Claude revisen la etapa, evalúen una **microexperiencia vertical de 3–5 minutos**:
1. El jugador aparece en un hábitat visual y sonoro con identidad clara.
2. Ve una anomalía natural legible a distancia.
3. Se aproxima y aprende una relación causa-efecto sin tutorial de texto.
4. Debe elegir entre dos estrategias con ventajas y costes reales.
5. El cuerpo cambia visiblemente.
6. La decisión produce una consecuencia que se conserva o altera el siguiente ciclo.

La prueba de diseño no es «¿cuántas variables tiene?», sino:
- ¿El jugador puede describir qué descubrió?
- ¿Puede explicar por qué su acción funcionó o falló?
- ¿Tuvo que tomar una decisión interesante?
- ¿Su cuerpo o el entorno cambiaron de forma visible?
- ¿Quiere probar una estrategia distinta al repetir?

Si las respuestas son no, añadir más complejidad técnica no arreglará la experiencia.

## 6. Propuesta de lenguaje para comunicarlo a Claude

> Quiero que cuidemos que Ecos del Cosmos no termine siendo solo un simulador científico con variables, barras y sistemas correctos. La simulación es la base interna, pero la experiencia del jugador debe ser descubrimiento, curiosidad, experimentación y expresión. Cada variable importante debería traducirse en algo perceptible y jugable: una señal visual, movimiento del entorno, respuesta del cuerpo, sonido o consecuencia persistente. Quiero que el jugador tenga motivos para explorar, formular hipótesis, probar cosas y sorprenderse. No quiero añadir mecánicas gigantes ni rehacer lo que ya funciona; quiero que revisemos cada etapa preguntándonos qué fantasía vive el jugador, qué decisiones toma, qué descubre y qué cambia por sus acciones. Empecemos con una microexperiencia pequeña y medible, no con una expansión enorme del alcance. Mantengamos la ciencia honesta y marquemos [R]/[H]/[X]/[F], pero no sacrifiquemos la diversión: cuando una concesión sea necesaria, hagámosla explícita y coherente.

## 7. Fuentes

1. “Exploring Curiosity in Games: A Framework and Questionnaire Study of Player Perspectives” (2024). *International Journal of Human–Computer Interaction*. DOI: https://doi.org/10.1080/10447318.2024.2325171. El resumen accesible propone varias dimensiones de curiosidad; el texto completo no fue accesible durante esta consulta.
2. Gómez-Maureira, M. A., Kniestedt, I., Van Duijn, M., Rieffe, C. & Plaat, A. (2021). “Level Design Patterns That Invoke Curiosity-Driven Exploration: An Empirical Study across Multiple Conditions”. *Proceedings of the ACM on Human-Computer Interaction*, 5(CHIPLAY), artículo 271. DOI: https://doi.org/10.1145/3474698.
3. Fabricatore, C., Gyaurov, D. & Lopez, X. (2019). “An exploratory study of the relationship between meaning-making and quality in games”. *Multimedia Tools and Applications*, 78, 13539–13564. DOI: https://doi.org/10.1007/s11042-019-7232-1.
4. Bodi, B. & Thon, J. (2020). “Playing stories?: Narrative-dramatic agency in Disco Elysium (2019) and Astroneer (2019)”. *Frontiers of Narrative Studies*, 6(2), 157–190. DOI: https://doi.org/10.1515/fns-2020-0012.
5. Keegstra, J. M., Carrara, F. & Stocker, R. (2022). “The ecological roles of bacterial chemotaxis”. *Nature Reviews Microbiology*, 20, 491–504. DOI: https://doi.org/10.1038/s41579-022-00709-w.
6. Gutiérrez-Preciado, A. et al. (2018). “Functional shifts in microbial mats recapitulate early Earth metabolic transitions”. *Nature Ecology & Evolution*, 2, 1700–1708. DOI: https://doi.org/10.1038/s41559-018-0683-3.
7. Chen, I. A., Roberts, R. W. & Szostak, J. W. (2004). “The Emergence of Competition Between Model Protocells”. *Science*, 305(5689), 1474–1476. DOI: https://doi.org/10.1126/science.1100757.

## 8. Consultas exactas registradas

- `game design player curiosity exploration meaningful choices feedback loops environmental storytelling player agency research game studies`
- `GDC Spore creature editor procedural animation player creativity design talk`
- `microbial chemotaxis quorum sensing biofilms bacterial predator behaviors magnetotactic bacteria review`
- `microbial ecosystems stromatolites microbial mats gradients day night oxygen photosynthesis early Earth research`
- `origin of life protocells lipid vesicles division competition cooperation wet dry cycles experimental research`

## 9. Estado y límites

- Son propuestas de diseño, no decisiones nuevas del PO.
- No se cambió el alcance de ORIGIN 001 ni se asignaron entradas.
- No se modificó código, escenas, JSON, audio ni recursos.
- No se ejecutó Godot, no se midió rendimiento ni se probó el Moto g54.
- Las ideas A–F pueden alimentar un futuro bloque de diseño o una actualización complementaria, previa revisión del PO y Claude.
