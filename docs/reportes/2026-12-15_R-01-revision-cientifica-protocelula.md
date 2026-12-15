# R-01 — Revisión científica de la etapa Protocélula (§13) y sus implicaciones de diseño

**Fecha:** 2026-12-15  
**Responsable:** ChatGPT — investigación/documentación  
**Estado:** revisión entregada; pendiente de Claude y del PO.  
**Alcance:** revisión de `docs/DISENO_PROTOCELULA.md` (en particular §13 y afirmaciones conectadas en §§4–8), contrastada con `docs/DISENO_EDITOR_CRIATURA.md`, `docs/ORIGIN_001.md` y `docs/TAREAS.md`. No modifica código ni sustituye decisiones del PO.

## 1. Resumen ejecutivo

La etapa tiene una dirección jugable prometedora: una protocélula que percibe gradientes, administra membrana y energía, crece, se divide y deja descendencia. Sin embargo, §13 mezcla hechos observados en organismos actuales, inferencias sobre la vida temprana, modelos experimentales de protocélulas y ficción del juego. La revisión recomienda etiquetarlos de forma explícita y evitar presentar mecanismos modernos como si estuvieran demostrados en los primeros seres vivos.

Cinco correcciones importantes:

1. **No conocemos la identidad, metabolismo ni locomoción de las primeras formas de vida.** No es correcto afirmar sin matiz que las primeras células fueron heterótrofas o quimiolitótrofas, ni que usaban flagelos, cilios o seudópodos. Son mecanismos biológicos reales en organismos actuales, pero su presencia en las primeras células no está demostrada.
2. **Una protocélula experimental no equivale a una célula ancestral histórica.** Los modelos de laboratorio muestran rutas plausibles para compartimentos, encapsulación, crecimiento y división; no prueban que la vida terrestre surgiera exactamente así.
3. **La selección requiere variación heredable y diferencias reproductivas.** Una vesícula que crece y se divide no evoluciona darwinianamente por ese solo hecho. Debe existir una relación suficientemente estable entre características heredables y éxito diferencial.
4. **La herencia y la evolución no deberían confundirse con comprar partes.** El editor aprobado puede conservar libertad creativa, pero su justificación biológica debe distinguir mutación, regulación, variación, selección, desarrollo y abstracción de videojuego.
5. **LUCA no fue la primera vida.** Es el último ancestro común de toda la vida celular actual; pudo vivir en una comunidad microbiana y ya ser relativamente complejo. La evolución previa a LUCA sigue siendo una reconstrucción incierta.

Recomendación global: conservar la fantasía de juego y sus verbos, pero actualizar las etiquetas y explicaciones de ciencia. No propongo ampliar ORIGIN 001 ni añadir una simulación de abiogénesis molecular completa.

## 2. Auditoría de afirmaciones de §13

| Afirmación actual | Evaluación | Corrección recomendada |
|---|---|---|
| «Las primeras células fueron acuáticas y heterótrofas o quimiolitótrofas» | **[H]**; demasiado categórica. El ambiente acuático es una inferencia fuerte para la vida conocida, pero la fuente energética y el modo nutricional de los primeros sistemas vivos no se conocen. | «Los primeros sistemas celulares conocidos probablemente dependían de agua líquida; sus metabolismos exactos son desconocidos. La quimiolitotrofia y otras rutas son escenarios plausibles, no hechos demostrados». |
| «El flagelo, los cilios y las prolongaciones ameboides son mecanismos de locomoción reales» | **[R]** para organismos actuales; no demuestra que fueran mecanismos de las primeras células. | Separar la existencia actual de esos mecanismos de su uso en la vida temprana. En el juego, asignarlos a linajes/estadios adecuados, no a una protocélula primordial por defecto. |
| «A escala microscópica el agua frena el movimiento casi sin inercia» | **[R]** como aproximación para microorganismos en régimen de bajo Reynolds. | Conservar. Aclarar que no todos los tamaños, velocidades y fluidos están en el mismo régimen; el modelo de juego es una simplificación. |
| «Los ciclos húmedo-seco concentran y unen moléculas orgánicas» | **[H]** con apoyo experimental en escenarios concretos. | Mantener como hipótesis respaldada por experimentos; no universalizar a todos los hábitats o planetas. |
| «Chimeneas hidrotermales alcalinas y gradientes como cuna de la vida» | **[H]** destacada, no demostrada. | Mantener como una hipótesis de origen, junto a otras alternativas; no convertirla en canon científico. |
| «Pozas de marea, océano interior bajo hielo como cuna» | **[H]**. | Conservar como escenarios hipotéticos diferenciados. Un océano bajo hielo requiere fuente de energía y química; no implica automáticamente abiogénesis. |
| «Gotas de aerosol en atmósfera tormentosa» | **[H]/[X]** según el detalle. | Presentar como propuesta minoritaria de microambientes químicos, no como ambiente establecido de origen de vida. |
| «Protocélulas crecen, se dividen y sufren variación y selección antes de ADN complejo» | **[H]** apoyada por modelos y experimentos parciales; no observada históricamente. | Explicar qué demuestra el modelo y qué sigue sin resolverse: replicación, herencia, acoplamiento genotipo-fenotipo y estabilidad de generaciones. |
| «El Eco y sus pulsos» | **[F]**. | Mantener como ficción propia y separar del vocabulario científico. |

## 3. Hallazgo clave: crecer y dividirse no basta para evolucionar

El documento actual describe que la hija recibe una variación heredable pequeña y que se ofrecen adaptaciones a partir de presiones. Como mecánica es entendible, pero hay que distinguir tres niveles:

- **Variación física no heredable:** una hija puede salir más grande o pequeña por reparto desigual de membrana/materiales. Eso no equivale necesariamente a mutación genética.
- **Variación heredable:** una diferencia en información o mecanismo que se transmite de forma suficientemente estable a la descendencia.
- **Selección:** variantes que, en un ambiente concreto, dejan más descendientes viables aumentan su representación en generaciones posteriores.

Un modelo de protocélula puede representar una transición gradual. No hace falta simular una molécula de ARN real en cada frame, pero sí conviene que el diseño explique qué variable abstracta se hereda y por qué.

**Propuesta jugable [X]:** usar un «conjunto de rasgos heredables» simplificado con valores discretos/continuos y una pequeña probabilidad de variación por división. El ambiente impone presiones; la descendencia que tolera mejor esas condiciones tiene mayor probabilidad de persistir/dividirse. El editor inmersivo puede permitir intervención del jugador, pero sus opciones deben marcarse como abstracción creativa y no como mutación instantánea literal.

El artículo de Palmeira et al. (2026) presenta un modelo teórico en el que el crecimiento autotrófico de protocélulas puede favorecer la aparición de secuencias con funciones de codificación; el resultado depende de supuestos del modelo y no prueba un episodio histórico real. Es relevante porque sugiere que el crecimiento y el mantenimiento de funciones pueden estar ligados al surgimiento de la herencia, no porque resuelva el origen de la vida.

## 4. Nutrición: la etapa no debe imponer un metabolismo ancestral único

La tabla de alimentación mezcla mecanismos actuales con rutas hipotéticas de vida temprana:

- **Osmotrofia:** absorción de moléculas disueltas; mecanismo real en organismos actuales. Como modo basal jugable es una abstracción razonable.
- **Fagocitosis:** ingestión de partículas mediante envoltura celular; mecanismo real en ciertos eucariotas y células especializadas. No debe atribuirse sin matices a protocélulas prebióticas ni a bacterias típicas.
- **Fototrofia:** uso de energía luminosa; existen múltiples sistemas y pigmentos fotosensibles. Distinguir captar luz/sensarla de obtener energía de ella: un fotorreceptor no equivale a un fotopigmento metabólico.
- **Quimiolitotrofia:** obtención de energía a partir de compuestos inorgánicos reducidos en organismos actuales; su posible antigüedad y relevancia para el origen de la vida se investigan, pero no se conoce el metabolismo de las primeras células.

**Recomendación de diseño:** que cada modo nutricional dependa de una combinación de maquinaria, ambiente y coste. El jugador no debe poder activar «fototrofia» solo por colocar un sensor de luz. La percepción detecta el gradiente; la maquinaria metabólica permite aprovecharlo.

## 5. Locomoción: separar biología real y licencias del juego

- **Flagelos bacterianos y arqueales** no son estructuras equivalentes en su arquitectura y funcionamiento. «Flagelo» es un término usado para sistemas distintos.
- **Cilios eucariotas** son estructuras complejas basadas en microtúbulos; no son una versión temprana demostrada de locomoción primordial.
- **Seudópodos** son extensiones celulares dinámicas de ciertos eucariotas; no deben ser una parte universal de cualquier microorganismo.
- **Pili** pueden participar en adhesión, motilidad por twitching, conjugación u otras funciones según el tipo; no son simplemente un «órgano de anclaje» universal.
- **Run-and-tumble** es una estrategia de navegación de algunas bacterias flageladas, especialmente estudiada en quimiotaxis; no debe tratarse como propiedad de todo flagelo.

**Recomendación:** el diseño puede conservarlos como módulos jugables de linajes/etapas distintas, pero la taxonomía interna debería distinguir «mecanismo de locomoción» de «parte anatómica» y «sensor». No presentar una célula primordial como capaz de equipar libremente todos los mecanismos.

## 6. LUCA y el árbol de la vida: implicación para la progresión planetaria

LUCA (Last Universal Common Ancestor) significa último ancestro común universal de la vida celular actual. No significa primera célula ni necesariamente una única célula aislada. El trabajo de Moody et al. (2024) reconstruye un LUCA con metabolismo anaerobio y acetogénico, sistema inmunitario temprano y una ecología microbiana asociada; esas conclusiones son inferencias filogenómicas/modeladas y dependen de métodos y supuestos.

Implicaciones:
- No diseñar la evolución como una escalera «protocélula → bacteria simple → pez → mamífero».
- La diversidad actual procede de ramificaciones, extinciones, transferencias horizontales y transiciones evolutivas.
- Eucariogénesis implica una historia de asociación entre un hospedador arqueano y un socio bacteriano relacionado con el origen de la mitocondria; detalles y cronología siguen debatidos.
- No todos los linajes deben converger hacia inteligencia ni hacia cuerpos humanoides.
- La filogenia debe ser un grafo/árbol con eventos reticulados cuando se modelen transferencias horizontales y simbiosis, no una única línea de progreso.

Vosseberg et al. (2024) resume que la eucariogénesis probablemente ocurrió entre 1.8 y 2.7 mil millones de años atrás, con una asociación simbiótica con un socio bacteriano proto-mitocondrial como evento clave, pero reconoce grandes incertidumbres sobre los intermediarios y los motores de la transición.

## 7. Consecuencias para la mecánica y la experiencia

### 7.1 Lo que sí conviene mantener en ORIGIN 001
- Gradientes ambientales legibles (química, temperatura, luz, salinidad, corrientes).
- Costes y contrapartidas de las partes.
- Diferenciación de hábitats mediante condiciones y mecánicas.
- División animada y descendencia observable.
- Variación heredable abstracta, si se define como tal.
- El Eco como ficción narrativa/sensorial, no como hecho biológico.

### 7.2 Lo que conviene ajustar en documentación antes de E010/E011
- Etiquetar las afirmaciones de §13 con [R]/[H]/[X]/[F] en vez de una columna genérica «establecido».
- Separar «mecanismo observado hoy» de «inferencia sobre vida temprana».
- Definir la diferencia entre cambio fenotípico por reparto de materiales y cambio heredable.
- Diferenciar fotorrecepción de fototrofia.
- No afirmar que una protocélula prebiótica tenía fagocitosis, flagelos, cilios o seudópodos.
- Aclarar que «ADN sube con cada molécula procesada» y «ADN se gasta en adaptaciones» son abstracciones de economía de juego, no una descripción molecular literal.
- Definir qué significa «variación heredable» en el sistema de descendencia.

### 7.3 Lo que debe esperar
- Simulación química prebiótica detallada.
- Genomas moleculares, replicación de ARN y evolución de código genético.
- Filogenia completa por planeta.
- Transferencia horizontal, fagos y endosimbiosis como mecánicas profundas.
- IA ecológica de poblaciones y coevolución extensa.

## 8. Una idea de diseño derivada: «memoria de linaje»

Cada organismo podría llevar un registro pequeño y determinista de:
- identificador de especie/linaje;
- rasgos heredados de su progenitor;
- variaciones propias;
- condiciones ambientales experimentadas;
- asociaciones simbióticas/parasitarias relevantes;
- evento de nacimiento y modo reproductivo.

Esto no requiere guardar la historia de cada molécula. Puede servir más adelante para que los fósiles, especies hermanas y encuentros tengan coherencia. Para ORIGIN 001 bastaría preservar un ID de linaje y una lista pequeña de rasgos heredados si Claude confirma que cabe en los contratos ya aprobados. No se propone cambiar código ahora.

## 9. Decisiones que requieren al PO

1. ¿Desea que la etapa inicial sea estrictamente una protocélula hipotética prebiótica, o acepta que el jugador controle una «célula temprana» estilizada con mecanismos inspirados en organismos modernos? Esta decisión afecta la presencia de fagocitosis, cilios, flagelos y seudópodos.
2. ¿El editor de criatura debe ser una abstracción creativa explícita que permite al jugador diseñar rasgos, o quiere una simulación más estricta de variación heredable y selección? El concepto aprobado actualmente permite edición libre con ADN, pero la ubicación y el alcance siguen sujetos a la estructura de ORIGIN 001.
3. ¿La descendencia debe heredar rasgos con pequeñas variaciones automáticas y el jugador seleccionar entre hijas, o el jugador debe intervenir en cada generación mediante el editor? El diseño actual contiene ambas ideas en documentos distintos; necesitan armonización.

No se necesita responder ahora para que Claude siga trabajando con las decisiones actuales; estas preguntas deben quedar registradas para revisión.

## 10. Consultas exactas realizadas

1. `protocell evolution origin of life membrane growth division genetic heredity review 2024 2025`
2. `LUCA last universal common ancestor tree of life bacteria archaea eukaryotes horizontal gene transfer review`
3. `early evolution microbial ecology chemotaxis biofilms quorum sensing predation endosymbiosis review`
4. `origin of eukaryotes endosymbiosis mitochondria evolutionary transitions review 2024`

## 11. Fuentes seleccionadas

1. **Deamer, D. (2024).** “Perspective: Protocells and the Path to Minimal Life.” *Journal of Molecular Evolution* 92, 530–538. DOI: https://doi.org/10.1007/s00239-024-10197-6. Revisión sobre autoensamblaje de membranas, encapsulación de polímeros, crecimiento/división y selección de poblaciones de protocélulas. Los modelos no demuestran la ruta histórica exacta.
2. **Palmeira, R. N. et al. (2026).** “Selection for growth drives the emergence of genetic heredity in protocells.” *PLOS Biology* 24(3): e3003544. DOI: https://doi.org/10.1371/journal.pbio.3003544. Modelo matemático que explora cómo funciones de crecimiento y copia pueden favorecer secuencias codificantes; es una propuesta teórica, no observación de la Tierra primitiva.
3. **Moody, E. R. R. et al. (2024).** “The nature of the last universal common ancestor and its impact on the early Earth system.” *Nature Ecology & Evolution*. DOI: https://doi.org/10.1038/s41559-024-02461-1. Reconstrucción filogenómica de LUCA; inferencias sobre genoma, metabolismo y ecología, no observación directa.
4. **Vosseberg, J. et al. (2024).** “The emerging view on the origin and early evolution of eukaryotic cells.” *Nature* 633, 295–305. DOI: https://doi.org/10.1038/s41586-024-07677-6. Revisión de eucariogénesis, hospedador arqueano, socio proto-mitocondrial e incertidumbres.
5. **“Major Biological Innovations in the History of Life on Earth” (2023).** Capítulo de revisión disponible en PMC: https://pmc.ncbi.nlm.nih.gov/articles/PMC11071111/. Síntesis sobre transición química-vida, LUCA e innovaciones biológicas. Es una revisión secundaria; sus estimaciones deben contrastarse con literatura primaria.

## 12. Limitaciones y estado de trabajo

- La revisión documental se hizo sobre los cuatro archivos listados al inicio, en la rama `docs/memoria-y-coordinacion`, commit `cce7b07e60b0ab397f04d849dda87ff69e55a15a`.
- La investigación web se realizó el 2026-12-15. Se registran las consultas exactas y las fuentes seleccionadas; no se afirma que sean todas las consultas exploratorias posibles.
- No se ejecutó Godot, no se modificó `juego/`, no se cambiaron escenas, scripts, JSON, audio ni recursos.
- No se hicieron pruebas en PC ni Moto G54.
- Las recomendaciones no están aprobadas ni implementadas.
- Esta entrega no cambia el reparto: Claude implementa ORIGIN; ChatGPT investiga/documenta y solo modifica código/recursos cuando el PO declara expresamente su turno.

**Conclusión:** la etapa puede ser científicamente más honesta sin perder diversión. La clave es presentar la protocélula como una fantasía jugable inspirada en modelos plausibles, no como una reconstrucción segura de la primera vida terrestre. El juego puede conservar su libertad creativa si distingue claramente lo observado, lo hipotético y lo ficticio.
