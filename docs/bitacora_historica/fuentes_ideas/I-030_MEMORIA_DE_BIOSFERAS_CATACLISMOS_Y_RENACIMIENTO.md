<!-- Snapshot histórico. Fuente exacta: docs/ideas/I-030_MEMORIA_DE_BIOSFERAS_CATACLISMOS_Y_RENACIMIENTO.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: b3d8c7efa511f56f685972c466b221c072d2fcdd. Se conserva como copia referencial dentro del expediente; su presencia aquí no cambia el estado de ideas ni integra automáticamente la propuesta al canon. -->

# I-030 — Memoria de biosferas, cataclismos y renacimiento de mundos

**Origen:** propuesta del PO, 26-dic-2026.  
**Estado:** idea en investigación; no aprobada como canon ni implementada.  
**Relaciones:** I-021 catástrofes multiescala; I-022 fenómenos estelares/galácticos; PR #43 planetas vírgenes y renovación ecológica; §14.139 Colmena.

## Idea

Cada mundo puede tener una historia ambiental y biológica generada por semilla. Algunos planetas podrían haber albergado una o varias biosferas antiguas que desaparecieron por catástrofes naturales, cósmicas, biológicas, tecnológicas o anómalas. Tras grandes intervalos geológicos/cósmicos, el planeta podría quedar transformado, enfriarse o recuperar condiciones que permitan un nuevo origen de vida. El jugador no necesariamente conoce esa historia al comenzar: puede descubrirla por fósiles, capas geológicas, firmas químicas, restos orbitales, estructuras artificiales, patrones de ecos o anomalías.

## Familias de sucesos

- **Planetarios:** impactos, volcanismo extremo, cambios atmosféricos/climáticos, glaciación, pérdida de océanos, esterilización o colapso ecológico.
- **Estelares y de sistema:** evolución estelar, radiación intensa, supernova/GRB a distancia adecuada, inestabilidad orbital, planetas errantes y colisiones.
- **Galácticos/cosmológicos:** interacción/merger de galaxias, encuentros con objetos compactos y perturbaciones de gran escala.
- **Biológicos:** epidemias ficticias, invasiones, competencia, cambios de nicho y extinciones.
- **Tecnológicos:** flotas, guerras, armas o extracción de recursos de civilizaciones inteligentes.
- **Anómalos:** eventos únicos de ficción relacionados con el misterio del origen, sin fingir que son ciencia establecida.

## Reglas

1. La selección del evento debe depender de la semilla, edad, masa, composición, estrella, órbita, atmósfera, agua, biosfera y contexto regional.
2. Diferenciar daño local, extinción parcial, colapso, esterilización, destrucción planetaria y pérdida del sistema.
3. Los restos de un planeta pueden formar fragmentos, discos, anillos, lunas, meteoritos o material que se incorpora a otros cuerpos; no forman una galaxia por sí solos.
4. El LOD/pooling/reducción técnica de agentes nunca se registra como extinción ni genera recursos del mundo.
5. Si un mundo tuvo vida antigua, conservar memoria geológica/biológica suficiente para que el jugador pueda inferir su historia.
6. Un planeta puede comenzar sin vida actual y, si el PO lo aprueba, haber tenido vida en un pasado remoto.
7. No todos los mundos deben sufrir catástrofes ni todas las catástrofes deben ser espectaculares o totales.

## Relación con la regla de planeta virgen

La PR #43 documenta la regla anterior de iniciar en un planeta sin vida previa. Esta idea abre una pregunta que debe resolver el PO: ¿“virgen” significa nunca habitado, o sin vida actual aunque una biosfera remota haya sido destruida? Hasta esa decisión, los modos “origen primario” y “renacimiento tras catástrofe” son alternativas de diseño, no dos reglas canónicas ya aprobadas.

## Relación con el recipiente sellado y recurrencia

El recipiente/manzana puede servir como misterio sobre patrones, memoria física, recurrencia o percepción incompleta. La recurrencia de Poincaré no garantiza que una manzana se reconstruya exactamente ni que una caja produzca un universo; los cerebros de Boltzmann son discusiones especulativas de ciertos modelos cosmológicos. Mantener la conexión como ficción/anomalía y no como afirmación científica.

## Criterios para pasar a diseño

- catálogo de eventos con precondiciones, consecuencias y rareza;
- simulación determinista de resultados y contabilidad de masa/energía cuando aplique;
- registro de historia del planeta y evidencias descubribles;
- transición temporal clara entre destrucción, restos y nueva habitabilidad;
- prueba de rendimiento en Godot 4.7.2 Compatibility, PC antiguo y móvil;
- aprobación expresa del PO antes de fijar canon.

**No implementado. No modifica la regla de planeta virgen.**

## Ampliación del PO — reinicio a escala planetaria, estelar y galáctica (26-dic-2026)

La propuesta se amplía: la partida puede comenzar después de un evento que haya destruido o transformado cualquier escala de historia, no solo después de la extinción de una biosfera planetaria. Puede tratarse de un planeta, sistema estelar o región galáctica, y también de una intervención tecnológica o anomalía ficticia. La vida anterior es opcional; si existió, la nueva vida no necesita descender de ella. El “reinicio” significa pérdida de organización y memoria biológica/cultural, no desaparición literal de masa y energía.

Una colisión entre dos planetas debe contemplar varios destinos para la materia: remanente fusionado o parcialmente acrecido, material que queda ligado y puede reacretarse, disco de escombros, lunas/anillos, fragmentos en órbita estelar, meteoritos/asteroides y material que escapa. No todos los fragmentos deben regresar al cuerpo final. El resultado depende de masas, composición, velocidad, ángulo, energía y rotación; puede haber fusión, impacto rasante, erosión, eyección o disrupción. La animación debe mostrar el proceso completo y el planeta nuevo debe surgir del material que realmente quedó ligado.

La historia cósmica se generará por semilla y podrá resumirse sin simular miles de millones de años en tiempo real. Se conservarán huellas descubribles cuando corresponda. Eventos galácticos deben respetar escalas: restos de un planeta no generan galaxias. Catástrofes tecnológicas y anómalas se etiquetan como ficción, no como fenómenos naturales.

El estudio asociado separa recurrencia de Poincaré, flecha del tiempo, mono infinito, cerebros de Boltzmann y escenarios de de Sitter. La recurrencia matemática no garantiza reconstrucción exacta de objetos; la recurrencia cosmológica depende de supuestos debatidos. El misterio del recipiente permanece abierto y ficticio.

**Estado:** ampliación documentada, no aprobada como canon ni implementada. La regla de mundo inicial permanece pendiente de decisión del PO.
