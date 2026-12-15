# Revisión científica, de diseño y técnica — ChatGPT

- Fecha: 2026-12-13.
- Responsable: ChatGPT (sesión actual).
- Base documental revisada: rama \`docs/memoria-y-coordinacion\`.
- Código revisado en lectura: ramas \`claude/origin001-e003\`, \`claude/origin001-e004\` y \`claude/origin001-e005\`; PR #3, #4 y #5.
- Rama de este informe: \`chatgpt/revision-ciencia-tecnica\`.
- Alcance: investigación y revisión **de solo lectura**. No se modificó \`juego/\`, ninguna rama de Claude, \`main\`, la configuración del repositorio ni sus respaldos.
- Límite de verificación: ChatGPT leyó los documentos y el código; **no ejecutó Godot**, no ejecutó las suites y no probó hardware. Los resultados de ejecución descritos abajo son los que Claude documentó, no pruebas independientes de ChatGPT.

## 1. Resumen ejecutivo

Esta revisión cubre las tareas de investigación y revisión que puedo realizar sin interferir con la programación de Claude:

- R-01: revisión científica del diseño de la etapa Protocélula.
- R-02: composición de la atmósfera primitiva y coherencia de los cinco hábitats.
- R-03: revisión estática de una muestra del núcleo, plataforma y persistencia de E003–E005.
- R-05: coherencia entre el plan ORIGIN 001, el diseño del editor y el estado documental.

**Hallazgos prioritarios:**

1. **P1 — Riesgo de migración de partidas:** \`Partidas._migrar_legada()\` renombra los archivos antiguos incluso cuando la escritura/verificación de la nueva ranura falla. Los datos parecen conservarse con sufijo \`.migrada\`, pero la aplicación deja de encontrarlos automáticamente. Recomiendo corregir este comportamiento y añadir una prueba de fallo de escritura antes de dar por aceptada la migración.
2. **P1 — Ciencia de la Protocélula:** el diseño presenta fagocitosis, seudópodos y cilios como opciones de una etapa de protocélula/vida temprana. La fagocitosis clásica depende de maquinaria eucariota; los cilios eucariotas, flagelos bacterianos y archaella arqueales son sistemas distintos que evolucionaron independientemente. Hay que separar una concesión de jugabilidad de un proceso biológico demostrado.
3. **P1 — Atmosfera primitiva:** la atmósfera de la Tierra temprana debe ser anóxica; un perfil inicial razonable está dominado por N₂ y CO₂, con vapor de agua y gases reducidos/azufrados variables. No debe usarse N₂/O₂ como atmósfera estándar de un mundo prebiótico.
4. **P1 — Inconsistencias del editor:** el plan ORIGIN ya contiene la Entrada 012, pero el diseño del editor todavía conserva las opciones A/B/C como si la ubicación siguiera pendiente. Además, el plan de E011 y el cierre de Protocélula todavía hablan de «3 adaptaciones», aunque el editor aprobado debe reemplazarlas.
5. **P1 — Numeración de compilaciones:** las entregas E004 y E005 son llamadas «compilación interna #3» y «#4» por Claude, mientras que la tabla DB del plan asigna DB#3 a E006 y DB#4 a E008. Hace falta distinguir paquetes de avance por entrada de los hitos DB oficiales.

Nada de esto requiere modificar ahora el código de Claude. Son observaciones para que el Product Owner decida y Claude las evalúe antes de cerrar los criterios de las entradas afectadas.

## 2. R-01 — Revisión científica del diseño de Protocélula

### 2.1 Qué es una protocélula y qué no sabemos

Una vesícula de ácidos grasos puede formarse espontáneamente bajo determinadas condiciones de laboratorio, encapsular moléculas y mostrar comportamientos como crecimiento al incorporar lípidos y división inducida por manipulaciones físicas. Eso no demuestra que una vesícula concreta de ese tipo haya sido la primera célula terrestre ni que el origen de la vida siguiera una única ruta.

Los modelos de membrana de ácidos grasos tienen restricciones importantes: son más permeables a moléculas pequeñas que las membranas modernas, pero pueden volverse inestables con ciertos niveles de iones divalentes como Mg²⁺ y Ca²⁺. Esto crea una tensión química: el magnesio puede ser útil para reacciones de ARN, pero perjudicial para algunas vesículas simples. Es una oportunidad jugable muy buena, siempre que se presente como modelo de laboratorio y no como reconstrucción probada de la primera célula.

**Recomendación de diseño:** mantener la vesícula como punto de partida jugable, pero describirla como «protocélula hipotética/modelo de protocélula». Convertir estabilidad de membrana, permeabilidad, pH, salinidad y disponibilidad de Mg²⁺/Ca²⁺ en variables con compromisos. Por ejemplo, una membrana más permeable absorbe con facilidad moléculas pequeñas, pero pierde contenido con más facilidad; una membrana reforzada puede aumentar la estabilidad y a la vez reducir intercambio.

Fuentes:
- [Protocell Effects on RNA Folding, Function, and Evolution (2024)](https://pmc.ncbi.nlm.nih.gov/articles/PMC11308369/)
- [Prebiotic Protocell Membranes Retain Encapsulated Contents during Flocculation (2022)](https://pubmed.ncbi.nlm.nih.gov/35026114/)
- [Chapter 4: A Geological and Chemical Context for the Origins of Life on Early Earth (Astrobiology, 2024)](https://journals.sagepub.com/doi/full/10.1089/ast.2021.0139)

### 2.2 Fagocitosis: no asignarla como una función demostrada a una protocélula

En \`DISENO_PROTOCELULA.md\`, la fagocitosis permite envolver partículas grandes con una boca/citostoma y digerirlas en una vacuola. Como mecánica, es clara y atractiva, pero la fagocitosis clásica —internalizar presas grandes mediante remodelación de membrana y citoesqueleto— es característica de células eucariotas. Su origen está ligado a la evolución de la complejidad eucariota y sigue en discusión; incluso se debate si el huésped arqueano que adquirió al ancestro de la mitocondria podía fagocitar.

**Recomendación:** para la etapa Protocélula, considerar nombres y comportamientos como «captura superficial», «adsorción», «incorporación de agregados» o «encapsulación de partículas» si se quiere mantener una mecánica de alimentación de partículas sin afirmar que ya existe fagocitosis eucariota. Reservar la fagocitosis con vacuola para una etapa eucariota posterior, o marcarla explícitamente como concesión de jugabilidad si se decide conservarla antes.

Fuentes:
- [The origin of phagocytosis in Earth history (2020)](https://pmc.ncbi.nlm.nih.gov/articles/PMC7333901/)
- [Chapter 4: A Geological and Chemical Context for the Origins of Life on Early Earth (2024)](https://journals.sagepub.com/doi/full/10.1089/ast.2021.0139)

### 2.3 Locomoción: no es una escalera universal «corriente → cilios → flagelo»

Los sistemas propulsivos de bacterias, arqueas y eucariotas son distintos:

- Los flagelos bacterianos suelen rotar mediante un motor impulsado por fuerza protón-motriz o ion-motriz.
- Las archaella arqueales rotan, pero tienen componentes y ensamblaje diferentes.
- Los cilios/flagelos eucariotas se doblan mediante microtúbulos y dineína.

Se trata de soluciones evolutivas independientes o convergentes, no de un mismo órgano que simplemente se transforma en el siguiente. Los pili pueden contribuir a adhesión y, en algunos tipos, a motilidad superficial; no equivalen a un flagelo. La motilidad ameboide con seudópodos está asociada a mecanismos del citoesqueleto eucariota y no debe atribuirse sin matices a una protocélula prebiótica.

A escala bacteriana, el número de Reynolds es muy bajo: la viscosidad domina y la inercia es casi despreciable. Cuando se detiene la propulsión, el microorganismo deja de avanzar prácticamente de inmediato. Por eso la idea de que el agua frena el cuerpo es correcta; la deriva por corrientes y la propulsión continua son más coherentes que un deslizamiento largo.

**Recomendación:**
- En la protocélula: deriva, corrientes, difusión browniana y, si se desea, movimientos de membrana experimentales claramente hipotéticos.
- En una fase procariota: motilidad por flagelo bacteriano, archaellum y pili específicos, con mecanismos diferenciados.
- En fases eucariotas: cilios, flagelos eucariotas y locomoción ameboide.
- Si ORIGIN 001 necesita incluir variantes antes de su etapa biológica correspondiente, conservarlas como simulaciones evolutivas o concesiones de juego, no como una cronología probada.

Fuentes:
- [Propulsive nanomachines: the convergent evolution of archaella, flagella and cilia (FEMS Microbiology Reviews, 2020)](https://pubmed.ncbi.nlm.nih.gov/32149348/)
- [Microbial Primer: The bacterial flagellum – how bacteria swim (2023)](https://pmc.ncbi.nlm.nih.gov/articles/PMC10866024/)
- [Suspension biomechanics of swimming microbes](https://pmc.ncbi.nlm.nih.gov/articles/PMC2838254/)

### 2.4 Quimiolitotrofia: separar sensor, donador, aceptor y fuente de carbono

El diseño vincula quimiolitotrofia a un quimiorreceptor y a gradientes de H₂/H₂S. Eso simplifica demasiado el proceso:

- Un microorganismo obtiene energía de reacciones redox con donadores inorgánicos reducidos, como H₂ o compuestos de azufre.
- También necesita una reacción complementaria con un aceptor de electrones. En ambientes anóxicos pueden intervenir aceptores distintos del oxígeno; las opciones dependen de la geoquímica local.
- La fuente de carbono es otra variable: algunos organismos fijan CO₂; otros usan carbono orgánico.
- Un quimiorreceptor ayuda a detectar gradientes y orientar el movimiento, pero no es en sí el sistema que obtiene energía.

**Recomendación:** modelar por separado (1) donador disponible, (2) aceptor disponible, (3) fuente de carbono, (4) ruta metabólica y (5) sensor/locomoción para acercarse al gradiente. Esto permite que la química de cada hábitat afecte de verdad al organismo. Para el primer prototipo se puede abstraer como «energía química», dejando la concesión declarada.

Fuente:
- [Life in the Dark: Phylogenetic and Physiological Diversity of Chemosynthetic Symbioses](https://www.annualreviews.org/doi/pdf/10.1146/annurev-micro-051021-123130)

### 2.5 Fototrofia no equivale a fotosíntesis oxigénica

La fototrofia es una categoría amplia: usar luz como fuente de energía no implica necesariamente producir oxígeno. La fotosíntesis oxigénica —que utiliza agua como donador de electrones y libera O₂— está asociada a las cianobacterias y transformó la química global, pero su fecha de origen exacta sigue debatida. La Gran Oxidación atmosférica ocurrió mucho después, alrededor de 2.4 mil millones de años, porque el oxígeno producido también era consumido por sumideros geológicos y químicos.

**Recomendación:** en la etapa temprana, si se mantiene fototrofia, llamarla «fototrofia» o «captación de energía luminosa», sin convertirla automáticamente en producción de oxígeno. Reservar fotosíntesis oxigénica y Gran Oxidación para la progresión de cianobacterias, en una etapa posterior. La respiración aerobia también necesita que haya O₂ disponible; no debe ser una mejora temprana de una protocélula en un mundo anóxico.

Fuentes:
- [An early origin of oxygenic photosynthesis delays the Great Oxidation (2025)](https://pubmed.ncbi.nlm.nih.gov/40770997/)
- [Formation and redox evolution of Earth’s early atmosphere and hydrosphere (Nature Reviews Earth & Environment, 2026)](https://www.nature.com/articles/s43017-026-00803-0)

### 2.6 ARN, protocélulas y LUCA

- El mundo del ARN es una hipótesis importante: el ARN puede almacenar información y algunas moléculas de ARN catalizan reacciones. No se ha demostrado que una molécula de ARN auto-replicante apareciera de forma natural en la Tierra temprana. La literatura también contempla moléculas pre-ARN o sistemas mixtos que coevolucionaron.
- LUCA no es el primer ser vivo. Es el último ancestro común de toda la vida actual. Un estudio de 2024 estima LUCA en torno a 4.2 Ga (intervalo del modelo 4.09–4.33 Ga) y reconstruye un organismo anaerobio relativamente complejo; es una inferencia basada en un método de datación y no una fecha observada directamente ni un consenso único.
- Las primeras evidencias geológicas robustas de vida incluyen microfósiles y estructuras microbianas de unos 3.5 Ga; hay indicios potencialmente más antiguos, pero su interpretación es difícil. Una estimación molecular de LUCA no demuestra que la vida comenzara exactamente en esa fecha.

**Recomendación:** el diario científico debe decir «LUCA: ancestro común reconstruido; no primer organismo». La fase jugable inicial puede anteceder a LUCA, pero debe presentarse como una reconstrucción hipotética de química prebiótica, no como una secuencia histórica conocida.

Fuentes:
- [The nature of the last universal common ancestor and its impact on the early Earth system (Nature Ecology & Evolution, 2024)](https://www.nature.com/articles/s41559-024-02461-1)
- [Metabolism, genome and age of the last universal common ancestor (Nature Ecology & Evolution, 2024)](https://www.nature.com/articles/s41559-024-02474-w)
- [Assessing the Earliest Evidence for Life in the Geologic and Genomic Records (Astrobiology, 2026)](https://journals.sagepub.com/doi/10.1177/15311074261454242)

## 3. R-02 — Atmósfera primitiva y coherencia de los hábitats

### 3.1 Perfil general recomendado

La atmósfera temprana no debe representarse como una mezcla moderna de nitrógeno y oxígeno. Una revisión de 2024 describe una atmósfera secundaria probablemente dominada por N₂ y CO₂, con H₂O (vapor), H₂, H₂S y SO₂; gases más reducidos como CH₄, CO y NH₃ pudieron producirse de forma transitoria en impactos o descargas eléctricas. La atmósfera permaneció esencialmente anóxica durante gran parte del Arcaico.

Una revisión de 2026 sitúa la evidencia más robusta de ambientes subacuáticos aproximadamente en 3.7 Ga; identifica O₂ libre en la hidrosfera alrededor de 3.0 Ga y el aumento atmosférico asociado al Gran Evento de Oxidación alrededor de 2.5–2.3 Ga. La cronología precisa y los sumideros de oxígeno continúan siendo temas de investigación.

**Recomendación para \`buscar_mundo_inicial\` y \`habitats.json\`:**
- Perfil de base prebiótico: N₂ + CO₂ + vapor de agua, en proporciones variables por semilla y contexto geológico.
- Gases secundarios/variables: H₂, H₂S, SO₂, CO, CH₄ y NH₃, sin asumir que todos están presentes en todos los mundos ni que su concentración es fija.
- O₂ libre y ozono: ausentes o extremadamente bajos en el perfil inicial por defecto; no usar N₂/O₂ como atmósfera inicial de una Tierra prebiótica.
- La concentración de gases debe cambiar por volcanismo, impactos, intercambio océano-atmósfera, fotólisis y evolución de los sumideros.
- La atmósfera no debe sustituir la química del océano, fumarola o poza: un hábitat submarino depende de temperatura, presión, pH, salinidad, minerales, donadores/aceptores y gradientes locales.

Fuentes:
- [Chapter 4: A Geological and Chemical Context for the Origins of Life on Early Earth (Astrobiology, 2024), sección 4.1.4](https://journals.sagepub.com/doi/full/10.1089/ast.2021.0139)
- [The Archean atmosphere (2020)](https://pubmed.ncbi.nlm.nih.gov/32133393/)
- [Formation and redox evolution of Earth’s early atmosphere and hydrosphere (2026)](https://www.nature.com/articles/s43017-026-00803-0)

### 3.2 Los cinco hábitats del diseño no son cinco fases históricas confirmadas

Los cinco hábitats son una buena selección de escenarios jugables, pero deben conservarse como entornos de investigación/propuesta, no como cinco lugares demostrados donde nació la vida:

| Hábitat del diseño | Estado científico | Recomendación para el juego |
|---|---|---|
| Fumarola hidrotermal | Hipótesis destacada; existen sistemas actuales y mecanismos geoquímicos interesantes, pero no se ha demostrado que allí surgiera la vida | Mantener gradientes de pH, temperatura, H₂ y minerales; definir donadores y aceptores concretos |
| Poza termal / ciclos húmedo-seco | Hipótesis con apoyo experimental para concentrar reactivos y favorecer reacciones de condensación | Mantener evaporación, concentración, precipitación y rehidratación; la química depende de minerales y pH |
| Océano bajo el hielo | Analogía plausible para habitabilidad en mundos helados, no evidencia de que fuera el escenario de origen de la vida terrestre | Tratarlo como escenario hipotético/planetario alternativo; energía química y gradientes, no luz superficial |
| Poza de marea | Hipótesis para ciclos de concentración, exposición y rehidratación | Conectar mareas con salinidad, concentración, temperatura y radiación; no afirmar que la marea «creó» la vida |
| Gotas en atmósfera tormentosa | Muy especulativo como origen de vida terrestre; el diseño ya lo etiqueta como variante ficticia | Mantenerlo expresamente como escenario hipotético/ficticio del juego, no como hecho paleobiológico |

La idea de que la vida pudo surgir en fuentes hidrotermales profundas no es la única. Se han propuesto sistemas hidrotermales poco profundos, charcas y superficies sometidas a ciclos húmedo-seco. Además, la literatura de 2026 incluye trabajos que vuelven a cuestionar ciertos supuestos de los modelos de ventilación hidrotermal submarina. Eso no descarta las fumarolas; confirma que no hay un lugar de origen demostrado y único.

Fuentes:
- [NASA: Where could life have gotten started on Earth?](https://science.nasa.gov/astrobiology/learning-resources/alp/where-life-got-started/)
- [Diverse geochemical conditions for prebiotic chemistry in shallow-sea alkaline hydrothermal vents (Nature Geoscience, 2022)](https://www.nature.com/articles/s41561-022-01067-1)
- [Rethinking the origin of life at seafloor hydrothermal vents (PNAS, 2026)](https://pubmed.ncbi.nlm.nih.gov/42664031/)
- [Chapter 4: A Geological and Chemical Context for the Origins of Life on Early Earth (2024)](https://journals.sagepub.com/doi/full/10.1089/ast.2021.0139)

### 3.3 Radiación UV, rayos cósmicos y agua

Conviene separar:
- UV solar que llega a la superficie y que puede dañar moléculas, pero también impulsar química prebiótica.
- Radiación ionizante y partículas energéticas (rayos cósmicos/partículas secundarias), con penetración y efectos distintos.
- Protección por agua, minerales, hielo, atmósfera y aerosoles.

No conviene usar «radiación» como una sola barra indistinta. En el juego puede existir un estrés radiativo, pero la dosis recibida debe depender de profundidad, cobertura, turbidez, atmósfera y actividad estelar. La ausencia de una capa de ozono temprana no implica que cualquier molécula o microhábitat recibiera la misma dosis UV.

## 4. Theia, la Luna y el agua: qué conservar y qué corregir

La hipótesis del impacto gigante es la explicación predominante de la formación de la Luna: un objeto quizá del tamaño de Marte impactó la Tierra joven y el material expulsado se acumuló en órbita. NASA advierte que hay variantes y que se han propuesto uno o varios cuerpos impactantes.

Lo que no está demostrado:
- Que ese impacto desencadenara directamente el origen de la vida.
- Que Theia aportara la mayor parte del agua y el carbono de la Tierra.
- Que las mareas producidas por la Luna fueran «el caldo perfecto» que originó la vida.
- Que la Luna garantice por sí sola una inclinación axial estable a lo largo de toda la historia terrestre.

Las mareas y la interacción Tierra-Luna sí son fenómenos físicos reales y pueden ser importantes para costas, mezcla y ciclos ambientales. La contribución precisa a la habitabilidad y a la abiogénesis es más difícil de establecer. Además, un estudio de 2025 propone que parte importante del hidrógeno terrestre ya estaba en los materiales con los que se formó la Tierra, lo que complica una explicación basada solo en agua traída por impactos posteriores.

**Recomendación de narrativa:** mostrar Theia como un evento cósmico enorme que forma la Luna y transforma la Tierra; dejar su efecto sobre agua, inclinación axial y habitabilidad como «influencia posible/modelada», no como causa demostrada de la vida.

Fuentes:
- [NASA: Moon Formation](https://science.nasa.gov/moon/formation/)
- [NASA: What was the Earth like right after it formed?](https://science.nasa.gov/astrobiology/learning-resources/alp/earth-right-after-it-formed/)
- [Oxford University: Scientists find evidence that overturns theories of the origin of water on Earth (16 April 2025)](https://www.ox.ac.uk/news/2025-04-16-scientists-find-evidence-overturns-theories-origin-water-earth)
- [Formation and redox evolution of Earth’s early atmosphere and hydrosphere (2026)](https://www.nature.com/articles/s43017-026-00803-0)

## 5. R-03 — Revisión estática del código de E003–E005

Esta es una revisión por lectura del código de las ramas de Claude, no una ejecución ni un dictamen de que el proyecto esté defectuoso.

### P1 — Migración de partida antigua puede dejar de ser automática si falla la escritura

Archivo: \`juego/scripts/nucleo/partidas.gd\`, función \`_migrar_legada()\`.

Observación:
- La función intenta leer \`user://partida.json\` y \`user://partida.bak\`.
- Si consigue escribir y verificar la ranura 1, sale del bucle.
- Después, renombra los archivos antiguos existentes a \`.migrada\` independientemente de si alguna escritura tuvo éxito.
- Si la escritura/verificación/renombrado a ranura falla por almacenamiento lleno, permisos u otro error, los archivos viejos permanecen en disco con otro nombre, pero la siguiente ejecución ya no los busca en sus rutas originales.
- Además, \`_hay_ficheros(1)\` considera que la ranura 1 está ocupada por el mero hecho de que exista un principal o backup, aunque estén dañados; en ese caso se omite la migración de una partida antigua potencialmente válida.

Riesgo: el contenido viejo no necesariamente se borra, pero puede quedar fuera del camino normal de recuperación y el usuario puede creer que perdió su partida.

Propuesta:
1. Renombrar cada archivo legado solo después de comprobar que sus datos están disponibles en una ranura legible.
2. Si la escritura falla, conservar intacto el archivo legado en su ruta original y registrar el fallo.
3. Si la ranura 1 contiene archivos pero ninguno es legible, considerar la partida antigua y su backup como fuentes de recuperación antes de decidir que la ranura está ocupada.
4. Añadir pruebas con fallo simulado de escritura/renombrado y con ranura 1 corrupta + partida antigua válida.
5. No borrar nunca el original hasta que la copia nueva se haya verificado.

### P1 — Nueva partida cuando las tres ranuras están llenas requiere confirmación clara

Archivos: \`juego/scripts/nucleo/partida.gd\`, \`nueva()\` y \`nueva_pisa()\`; \`juego/scripts/nucleo/partidas.gd\`, \`primera_libre()\`.

La API tiene un mecanismo para detectar que una nueva partida reemplazará una existente (\`nueva_pisa()\`). Pero \`nueva()\`, cuando todas las ranuras están ocupadas, selecciona la ranura activa. La seguridad depende de que el menú de E006 consulte \`nueva_pisa()\` y exija confirmación antes de ejecutar \`nueva()\`.

Criterio para E006:
- Si hay ranuras libres, indicar cuál se utilizará y no reemplazar otra.
- Si están llenas, mostrar claramente cuál se reemplazará y pedir confirmación explícita.
- Cancelar debe conservar las tres ranuras.
- Probar los tres casos: 0, 1–2 y 3 ranuras ocupadas.

### P1 — Importar una partida también necesita confirmación de reemplazo

Archivo: \`juego/scripts/nucleo/partidas.gd\`, función \`importar()\`.

El comentario del código dice expresamente que la función no pide confirmación y que quien la llama debe advertir si la ranura está ocupada. Es correcto para una función de bajo nivel; la futura interfaz debe confirmar la ranura destino antes de importar.

La interfaz de exportar/importar todavía no existe en E005; está prevista para E006. No debe anunciarse como una función ya disponible para el usuario final.

### P2 — La suma SHA-256 detecta corrupción accidental, no protege contra manipulación deliberada

La suma del envoltorio se calcula sobre \`datos\`. Es útil para detectar alteraciones/cortes accidentales, pero no es una firma ni un mecanismo de autenticación: alguien que edite deliberadamente los datos puede recalcular una SHA-256 sin secreto.

Recomendación: describirla como «comprobación de integridad/corrupción accidental» y no como seguridad antimanipulación. No hace falta introducir criptografía adicional para una partida local salvo que el diseño lo requiera.

### P2 — Métrica de llamadas de dibujo del laboratorio

Archivo: \`juego/scripts/vista/lab_rendimiento.gd\`.

La documentación de Godot define \`RENDER_TOTAL_DRAW_CALLS_IN_FRAME\` como las llamadas de dibujo del último fotograma. El laboratorio toma el máximo observado durante la ventana de medición (\`llamadas = maxi(llamadas, ...)\`). Por tanto, el campo guardado como \`llamadas\` representa un máximo observado, no un promedio ni un percentil. Recomiendo renombrarlo a \`dibujos_max\` o describirlo explícitamente como máximo.

El laboratorio también etiqueta el equipo como «GPU real» si el nombre del adaptador no contiene tres palabras conocidas (\`llvmpipe\`, \`swiftshader\`, \`software\`). Eso es una heurística de detección de software, no una prueba universal de que el renderizado sea acelerado por hardware. Mejor usar «software conocido detectado» / «adaptador no clasificado» y guardar el nombre exacto del adaptador y el renderizador.

La prueba de 800 partículas GPU en Compatibility debe tratarse como experimental hasta verla funcionar en el dispositivo objetivo. Godot indica que \`GPUParticles3D.emit_particle()\` no está soportado en Compatibility, aunque eso no significa por sí solo que toda emisión básica de \`GPUParticles3D\` esté prohibida. El laboratorio debe registrar claramente si la prueba se dibujó y si produjo errores.

Fuentes:
- [Godot 4.7: Performance monitors](https://docs.godotengine.org/en/4.7/classes/class_performance.html)
- [Godot: Compatibility renderer feature comparison](https://docs.godotengine.org/en/latest/tutorials/rendering/renderers.html)
- [Godot: GPUParticles3D](https://docs.godotengine.org/en/latest/classes/class_gpuparticles3d.html)

### E004/E005: qué se probó y qué falta

Según el relevo y los PR:
- E003: suites de núcleo, arquitectura, célula, física, universo, criatura, planeta, jugable y pausa en PC headless; defecto provocado detectado. Aún no hay consumidores de gameplay para el bus \`Eventos\`, solo el registro.
- E004: 64 comprobaciones nuevas de plataforma y suites previas; defecto provocado detectado; 5 capturas. El laboratorio se ejecutó con render por software. No valida GPU del Moto G54 ni del PC físico.
- E005: 52 comprobaciones de persistencia y suites previas; pruebas simuladas de datos vacíos, dañados, futuros, importación y bomba de compresión; migración con partida de prueba en el entorno de Claude. No valida un corte eléctrico real, almacenamiento lleno, pausa/segundo plano real en Android ni Moto G54.
- E005 contiene la lógica de ranuras, pero la interfaz de selección/importación/exportación está pendiente de E006.

Son resultados reportados por Claude. ChatGPT no ejecutó estas pruebas ni las reprodujo.

## 6. Revisión del editor de criatura y coherencia del diseño

El concepto general del editor inmersivo está aprobado en la documentación, pero encontré contradicciones que deberían resolverse antes de implementar E012:

1. **Ubicación:** el encabezado de \`DISENO_EDITOR_CRIATURA.md\` dice que la opción A (Entrada 012) fue elegida, mientras que la sección §6 conserva las opciones A/B/C como propuestas y afirma que el cambio solo se hará con autorización. \`ORIGIN_001.md\` ya incluye la Entrada 012 y renumera Integración/Validación a 013/014. Dejar una sola versión de la decisión.
2. **Evolucionar vs. dividirse:** §8 propone que el botón ADN aparece al alcanzar el recurso necesario; §3 dice que el editor se abre en cada división; el texto de la interfaz todavía pregunta si evolucionar y dividirse son acciones separadas. Confirmar si el editor se abre cuando se alcanza el umbral de ADN (independiente de división) o solo en una ventana posterior a dividirse. La frase del PO («cuando junta lo necesario para evolucionar, aparece el botón») favorece un umbral propio, pero la interacción exacta sigue necesitando una frase de aceptación.
3. **Las «3 adaptaciones»:** \`DISENO_PROTOCELULA.md §8/§11\` y el criterio de E011 aún exigen una oferta de 3 adaptaciones. El editor aprobado reemplaza esa oferta. Actualizar criterio de E011 y condición de cierre para que no exijan simultáneamente el sistema antiguo y el editor nuevo.
4. **ADN al morir:** el PO aprobó la idea de que se pierda ADN, pero no hay porcentaje ni una regla final. La propuesta «se pierde parte del ADN no invertido» debe seguir como propuesta hasta fijar cuándo se pierde, qué parte se conserva con una hija y qué ocurre sin descendencia.
5. **ADN como presupuesto:** usar puntos de ADN como moneda de edición es una abstracción jugable, no una explicación literal de que la célula gaste moléculas de ADN para construir un órgano. Mantener el término por claridad del juego, pero documentarlo como presupuesto genético/mutacional ficticio; los costes biológicos reales deben expresarse en materia, energía y mantenimiento.
6. **Morfología celular:** la propuesta de «columna/espina dorsal» de 3–5 nodos no debe convertir una protocélula en un animal vertebrado. Para una célula, considerar controles volumétricos blandos de membrana (deformación de superficie), no una columna anatómica. Las asas por eje y cámara libre de Dark Injection pueden adaptarse a la superficie curva.
7. **Colocación estable de partes:** almacenar cada anclaje en coordenadas locales normalizadas de la superficie (dirección/normal), para que el punto de inserción permanezca pegado a la membrana después de deformar el cuerpo. La simetría debe ser una opción que pueda apagarse para organismos asimétricos.
8. **Previsualización de bajo coste:** durante arrastre usar malla de menor resolución y limitar la frecuencia de reconstrucción; al soltar, reconstruir el resultado final. La prueba de consecuencias físicas puede usar un escenario corto reproducible del hábitat, no simular el mundo completo en cada movimiento.
9. **Modo creativo libre:** está registrado como idea de Claude no aprobada; no incluirlo en ORIGIN 001 ni en la campaña sin autorización futura.

**Criterio sugerido de terminado para E012:** el usuario puede cambiar forma y ubicar partes con control táctil y ratón; ver simetría, orientación, tamaño y coste; deshacer/rehacer; probar una muestra de movimiento/absorción en un entorno limitado; guardar el genoma; cancelar sin alterar el organismo; confirmar y aplicar cambios solo cuando se aprueben. La complejidad se limita según Calidad, y los puntos de ADN, mantenimiento y pérdida por muerte quedan en datos validados.

## 7. Coherencia del plan y secuencia de entregas ORIGIN 001

El plan actual contiene **14 entradas**, no 13:
001–005 se registran como completadas por Claude; 006–014 permanecen por completar, con la reserva de que las entradas 003–005 están en PRs borrador y no integradas en \`main\`.

La secuencia funcional tiene sentido: navegación/persistencia antes de entregar menús; audio antes de cinemáticas completas; escalas antes de los cinco hábitats y la etapa celular; editor después de la etapa celular; integración automatizada y validación física al final.

**Inconsistencia de numeración de builds:**
- El relevo llama a E004 «compilación interna #3» y E005 «compilación interna #4».
- La tabla DB de \`ORIGIN_001.md\` sitúa DB#3 después de E006 y DB#4 después de E008, con DB#5 después de E009, DB#6 después de E011, DB#7 después de E012 y DB#8 después de E013.
- Para que el PO sepa qué está probando, recomiendo reservar la etiqueta **DB#n** para los hitos de entrega de la tabla del plan. Los ZIP intermedios de E004/E005 pueden llamarse «paquete de avance E004/E005» o «compilación de revisión», sin numerarlos como DB oficiales. Alternativamente, si el PO prefiere que cada entrega se llame DB, actualizar el plan completo y los informes para mantener una sola numeración. No dejar dos contadores «DB#3/#4» a la vez.

**Riesgo de alcance:** E012 Editor de criatura es una función grande (modelado de cuerpo, anclaje de partes, interacción táctil, cálculos de física, presupuesto ADN, undo/redo, persistencia, prueba de rendimiento). Mantenerlo como entrada propia fue una decisión de planificación razonable; sus criterios de aceptación deben ser acotados y priorizar un editor funcional mínimo, no todas las capacidades avanzadas de Dark Injection en una sola entrega.

## 8. Qué recomiendo que ocurra antes de continuar

Prioridad propuesta:
1. Claude revisa el riesgo P1 de migración de E005 y añade pruebas específicas. No aconsejo que el PO use una partida importante como único ensayo hasta resolverlo.
2. Claude alinea \`DISENO_PROTOCELULA.md\`, \`ORIGIN_001.md\` y \`DISENO_EDITOR_CRIATURA.md\` en las reglas de fagocitosis, partes, «3 adaptaciones», ubicación E012, abrir Evolucionar y número de DB.
3. Claude corrige la descripción de las métricas del laboratorio para no presentar máximos como promedios ni «adaptador no reconocido» como prueba de GPU real.
4. Después de esos ajustes, el PO prueba E005/paquete actual en una copia separada del proyecto. No intentar todavía la interfaz de ranuras/exportación, porque no existe hasta E006.
5. ChatGPT continúa con la revisión de los bloques R-08 a R-18 (catálogo cósmico, evolución, audio, animación y herramientas gratuitas) en informes separados, sin tocar el área de código de Claude.

## 9. Lista segura para la próxima prueba del PO (cuando decida hacerla)

La revisión de ChatGPT no sustituye la prueba del usuario. Cuando se pruebe la entrega E005:
- Trabajar sobre una copia del proyecto descomprimido y conservar la DB anterior intacta.
- Abrir la DB/paquete E005 correcto y comprobar primero **Continuar** con una partida existente. Anotar si conserva semilla, etapa, posición/estado y progreso.
- Si se prueba «Nueva partida», recordar que la selección visual de ranuras todavía no existe. No hacer tres partidas de prueba esperando una pantalla de elección de ranura; E006 implementa esa interfaz.
- Tras hacer un cambio pequeño, pausar o enviar la aplicación a segundo plano en el teléfono y reanudarla; comprobar luego si el guardado más reciente puede continuar. Esto no sustituye la prueba real de corte eléctrico/almacenamiento lleno.
- No usar «exportar/importar» desde la interfaz: aún no hay botones.
- En caso de mensaje de error, cierre o pérdida de progreso, conservar captura, log y descripción del paso exacto. No repetir una migración fallida sobre la única copia del guardado.

La lectura de este informe no significa que la DB esté validada en el Moto G54. Hasta que el PO ejecute la prueba, el estado sigue siendo «probado por Claude en PC headless; dispositivo real pendiente».

## 10. Tareas de ChatGPT y límites de esta entrega

**Realizado en este informe:** R-01 y R-02 como revisión científica preliminar; R-03 como lectura estática de una muestra de E003–E005; R-05 como revisión de consistencia documental del editor y de ORIGIN 001.

**No realizado todavía:** validación completa de todos los objetos del catálogo CC-01 a CC-55; investigación completa de audio; revisión del resto del código; auditoría de recursos/licencias; prueba real de Canva/Tripo/Mixamo/Blender; ejecución de Godot o de las suites; medición del Moto G54.

No se afirma que estos asuntos estén terminados por estar mencionados aquí. Los siguientes bloques se harán en informes separados para que las fuentes y conclusiones no queden mezcladas.

## 11. Referencias principales

1. [NASA — Where could life have gotten started on Earth?](https://science.nasa.gov/astrobiology/learning-resources/alp/where-life-got-started/)
2. [NASA — Moon Formation](https://science.nasa.gov/moon/formation/)
3. [NASA — What was the Earth like right after it formed?](https://science.nasa.gov/astrobiology/learning-resources/alp/earth-right-after-it-formed/)
4. [Rodriguez et al. — A Geological and Chemical Context for the Origins of Life on Early Earth (2024)](https://journals.sagepub.com/doi/full/10.1089/ast.2021.0139)
5. [Nature Reviews Earth & Environment — Formation and redox evolution of Earth’s early atmosphere and hydrosphere (2026)](https://www.nature.com/articles/s43017-026-00803-0)
6. [Nature Geoscience — Diverse geochemical conditions for prebiotic chemistry in shallow-sea alkaline hydrothermal vents (2022)](https://www.nature.com/articles/s41561-022-01067-1)
7. [PNAS — Rethinking the origin of life at seafloor hydrothermal vents (2026)](https://pubmed.ncbi.nlm.nih.gov/42664031/)
8. [Nature Ecology & Evolution — The nature of LUCA and its impact on the early Earth system (2024)](https://www.nature.com/articles/s41559-024-02461-1)
9. [Nature Ecology & Evolution — Metabolism, genome and age of LUCA (2024)](https://www.nature.com/articles/s41559-024-02474-w)
10. [Astrobiology — Assessing the Earliest Evidence for Life in the Geologic and Genomic Records (2026)](https://journals.sagepub.com/doi/10.1177/15311074261454242)
11. [Nature — The emerging view on the origin and early evolution of eukaryotic cells (2024)](https://www.nature.com/articles/s41586-024-07677-6)
12. [Mills — The origin of phagocytosis in Earth history (2020)](https://pmc.ncbi.nlm.nih.gov/articles/PMC7333901/)
13. [Mitchell — Propulsive nanomachines: the convergent evolution of archaella, flagella and cilia (2020)](https://pubmed.ncbi.nlm.nih.gov/32149348/)
14. [Microbial Primer — The bacterial flagellum (2023)](https://pmc.ncbi.nlm.nih.gov/articles/PMC10866024/)
15. [Oxford University — Evidence on the origin of Earth's water (16 April 2025)](https://www.ox.ac.uk/news/2025-04-16-scientists-find-evidence-overturns-theories-origin-water-earth)
16. [Godot 4.7 — Performance monitors](https://docs.godotengine.org/en/4.7/classes/class_performance.html)
17. [Godot — Renderers and feature comparison](https://docs.godotengine.org/en/latest/tutorials/rendering/renderers.html)
18. [Godot — GPUParticles3D](https://docs.godotengine.org/en/latest/classes/class_gpuparticles3d.html)

**Conclusión:** el informe aporta hallazgos para corregir antes de cerrar persistencia y diseño de Protocélula, pero no autoriza por sí solo cambios de código ni integración. El Product Owner conserva la decisión final.
