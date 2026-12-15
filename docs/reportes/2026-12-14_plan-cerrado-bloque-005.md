# ORIGIN 001 — Plan cerrado del bloque de actualizaciones complementarias 005A–005F

- Responsable documental: ChatGPT.
- Autoridad de decisión: Product Owner (PO).
- Coordinación técnica e implementación de ORIGIN: Claude.
- Estado: **propuesta cerrada de planificación; no es aprobación automática de contenido ni autorización para modificar código**.
- Base de revisión: contexto maestro entregado por el PO, documentación de la rama `docs/memoria-y-coordinacion`, PR #7 y #8, e inspección del ZIP `ecos_e005.zip` que identifica la E005 Build #5 corregida.
- Alcance de esta entrega: crear este documento nuevo. No se modifica `juego/`, documentación principal compartida, respaldos, `main` ni ramas de Claude.

## 1. Decisión de alcance: seis actualizaciones en total

El bloque queda cerrado en **seis entregas: 005A, 005B, 005C, 005D, 005E y 005F**. No se añadirán más letras a este bloque salvo que el PO amplíe expresamente el alcance. Si aparecen ideas nuevas que no caben en estos objetivos, se registran para 010A o una versión futura; no se alarga 005 indefinidamente.

| Actualización | Objetivo central | Tamaño | Orden |
|---|---|---:|---:|
| **005A** | Auditoría E005, hallazgos visuales V-01…V-05, protocolo de revisión y coordinación | Media | 1 — ya iniciada |
| **005B** | Cerrar la base científica R-01/R-02 y las decisiones del PO sobre protocélula y atmósfera | Media | 2 |
| **005C** | Atlas visual, ambiental y jugable de los cinco hábitats | Grande | 3 |
| **005D** | Catálogo de organismos, productores microbianos, plantas en las etapas pertinentes, alimentos/recursos y redes ecológicas | Grande | 4 |
| **005E** | Dirección de arte de menús, HUD, navegación visual, animaciones y presentación del editor | Media | 5 |
| **005F** | Especificación procedural integrada, semillas jerárquicas, coherencia planeta–hábitat–organismo y presupuesto de rendimiento | Grande | 6 |

**Por qué este orden:** primero se corrigen los fundamentos científicos que condicionan el diseño; después se define dónde vive cada forma de vida; luego qué organismos y relaciones pueden existir allí; después cómo se presenta todo al jugador; y al final se consolida la especificación procedural que conecta esos catálogos y sistemas. La documentación visual de 005E puede estudiarse en paralelo, pero su entrega se ordena después de definir hábitats y biota para evitar diseñar interfaces sin contenido estable.

## 2. Estado de 005A: qué ya existe y qué no se repetirá

005A ya está iniciada en el PR #8. Sus documentos existentes son:

- `docs/PLAN_REVISION_CHATGPT_CICLICA.md`: protocolo de revisiones complementarias por hitos.
- `docs/reportes/2026-12-13_revision-visual-procedural-E005A.md`: auditoría visual/procedural de E005 y observaciones V-01…V-05.

La inspección inicial se hizo sobre el ZIP de E005. La nueva copia entregada por el PO identifica **Build #5 corregida**, con los riesgos P1 de persistencia/importación, el contador de pulsos y los detalles menores ya corregidos por Claude. El archivo LEEME del ZIP declara 11 suites automáticas sin fallos, arranque/migración comprobados por Claude en PC sin pantalla y cinco capturas sin errores de script. También declara expresamente pendientes el Moto G54, PC real, mando, audio, segundo plano Android, disco lleno y cierre real de ventana.

**No reabrir como defectos actuales:** los dos riesgos P1 de persistencia señalados en la auditoría, el contador «Pulsos 4/3» y los detalles menores que Claude ya corrigió en Build #5. Solo se reabren si aparece evidencia nueva de regresión.

**Pendiente del PO:** probar Build #5 en Moto G54 y PC real, sin usar una partida importante como único ensayo. La prueba visual y de rendimiento real es responsabilidad del PO; las pruebas de Godot y automatizadas corresponden a Claude. ChatGPT no ejecutó Godot.

### V-01…V-05: cómo quedan en el plan

- **V-01 — HUD/pulsos:** corrección ya declarada en Build #5. No se programa otra corrección en 005. Se conserva como criterio de regresión: el progreso de etapa no debe mostrar una fracción incoherente; si se conserva telemetría total, se etiqueta por separado.
- **V-02 — Identidad de hábitats:** se desarrolla en 005C.
- **V-03 — Edición/evolución de criatura:** 005E documenta dirección de experiencia y criterios. No crea un segundo editor ni reemplaza el diseño aprobado de E012. El panel antiguo se conserva como referencia hasta que Claude entregue el editor previsto.
- **V-04 — Menú vivo:** 005E propone cómo reforzar la identidad narrativa/ecológica sin sustituir el menú 3D que ya existe. La implementación queda bloqueada mientras Claude trabaje E006.
- **V-05 — Evidencia visual incompleta:** 005C y 005E incluirán una lista de capturas requeridas para que Claude/PO archiven evidencia de los cinco hábitats, menú, HUD, transiciones y editor. Las capturas no se inventan ni se sustituyen por renders conceptuales.

## 3. Reglas científicas y de diseño que rigen las seis entregas

Cada afirmación y cada propuesta de contenido debe llevar una etiqueta:

- **[R] Hecho establecido:** evidencia científica robusta y reproducible; aun así, indicar el alcance exacto de lo que se sabe.
- **[H] Hipótesis:** explicación plausible activa en investigación, no demostrada como historia real.
- **[X] Extrapolación:** diseño especulativo que parte de restricciones científicas conocidas, pero proyecta una posibilidad no observada.
- **[F] Ficción:** fenómeno inventado para la identidad narrativa, la magia o el misterio del juego.

Cuando una idea mezcla niveles, se etiqueta por partes: por ejemplo, «existen gradientes hidrotermales [R]; que fueran el lugar concreto del origen terrestre de la vida [H]; el Eco que responde desde la chimenea [F]». No presentar un escenario hipotético como un hecho histórico.

Reglas transversales:

1. No afirmar que se conoce el lugar único donde nació la vida terrestre.
2. No presentar una protocélula experimental como una reconstrucción probada de la primera célula.
3. No convertir una adaptación de jugabilidad en una afirmación paleobiológica.
4. La aleatoriedad debe respetar restricciones físico-químicas, ecológicas y evolutivas; una semilla debe reproducir el mismo resultado.
5. Las referencias artísticas sirven para estudiar métodos, construcción de mundos, anatomía funcional, ecología, narración documental y evolución especulativa; no se copian criaturas, diseños, nombres, textos ni recursos.
6. «Planta» se usará con precisión temporal: no habrá plantas terrestres modernas en la etapa de protocélula. En el origen temprano se diseñarán películas microbianas, tapetes, productores microbianos y organismos fotosintéticos o quimiosintéticos según la etapa y la hipótesis; algas y plantas aparecerán cuando corresponda en la historia evolutiva.

## 4. Plan individual y lista exacta de archivos

### 005A — Auditoría visual/procedural y protocolo

**Objetivo:** conservar el diagnóstico de E005, registrar V-01…V-05 y fijar el método de colaboración.

**Archivos ya asociados a 005A (no se duplican en esta entrega):**
- `docs/PLAN_REVISION_CHATGPT_CICLICA.md`
- `docs/reportes/2026-12-13_revision-visual-procedural-E005A.md`

**Estado:** iniciada en PR #8. Tamaño medio. No incluye cambios de juego.

### 005B — Fundamento científico de la protocélula y atmósfera primordial

**Objetivo:** cerrar la investigación R-01 y R-02, convertir sus resultados en decisiones explícitas para el PO y dejar reglas científicas utilizables por Claude antes de E009/E010/E011.

**Archivo nuevo exacto:**
- `docs/propuestas/005B-ciencia-protocelula-y-atmosfera-primordial.md`

**Contenido:**

1. **R-01 — Fagocitosis. [R]** La fagocitosis entendida como ingestión de partículas/células mediante remodelación e invaginación de membrana es un proceso característico de eucariotas; su origen y relación temporal con la mitocondria siguen siendo objeto de debate. No se debe asignar como capacidad demostrada a una protocélula prebiótica.
   - Recomendación: reservar «fagocitosis» y «vacuola digestiva» para una fase eucariota posterior. Para la protocélula, si el PO quiere conservar alimentación de partículas, usar una mecánica separada y nombrada con honestidad, como adhesión/adsorción, captura superficial o encapsulación de agregados; sería [X] si no representa un proceso demostrado de protocélulas naturales.
2. **R-01 — Seudópodos. [R]** La locomoción ameboide clásica depende de dinámica de membrana y citoesqueleto eucariota. No presentarla como rasgo conocido de una protocélula primitiva.
   - Recomendación: trasladar los seudópodos funcionales a una etapa eucariota. Si se desea una forma temprana de deformación, presentarla como protrusión de membrana experimental [X], sin atribuirle el mecanismo eucariota completo.
3. **R-01 — Cilios. [R]** Los cilios/flagelos eucariotas basados en microtúbulos y dineína no son el mismo sistema que el flagelo bacteriano ni el archaellum arqueal. Las máquinas propulsivas de Bacteria, Archaea y Eukarya representan soluciones evolutivas distintas/convergentes.
   - Recomendación: no poner «cilios» como órgano de la protocélula. En etapas posteriores, distinguir flagelo bacteriano, archaellum y cilios/flagelos eucariotas; no construir una escalera lineal donde uno se transforma en otro.
4. **R-01 — Qué sí puede ser la protocélula. [H]/[X]** Una vesícula de lípidos simples con compartimentación, intercambio de moléculas, crecimiento y división es un modelo de investigación. Hay experimentos que muestran comportamientos parciales, pero no prueban una ruta única de abiogénesis. Mantener el cuerpo blando y la membrana como identidad jugable; modelar permeabilidad, estabilidad, pH, salinidad y compatibilidad iónica como compromisos.
5. **R-02 — Atmósfera primordial. [R]/[H]** La Tierra temprana fue esencialmente anóxica durante gran parte del Arcaico; el perfil atmosférico concreto varió y sigue sujeto a incertidumbres. N₂ y CO₂ son componentes plausibles importantes; vapor de agua y especies de azufre/hidrógeno variaron. CH₄, CO y NH₃ no deben imponerse como concentraciones universales permanentes: pueden depender de procesos y contextos.
   - Recomendación: no usar N₂/O₂ como perfil inicial estándar de un mundo prebiótico. O₂ libre y ozono deben estar ausentes o muy bajos en el perfil inicial por defecto, salvo que la historia del planeta y la semilla representen una etapa posterior o una atmósfera diferente. La atmósfera no sustituye la química local del océano, fumarola o poza.
6. **Evolución planetaria. [R]/[H]/[X]** La oxigenación posterior se vincula a la evolución biológica y geoquímica; la cronología y magnitud de las primeras señales son complejas. El juego puede hacer que el planeta cambie conforme avanza el linaje, pero el cambio específico de cada partida será una extrapolación procedural [X], no una reconstrucción histórica literal.

**Decisiones concretas que debe tomar el PO al revisar 005B:**
- Aceptar, rechazar o modificar la reserva de fagocitosis y seudópodos funcionales para la etapa eucariota.
- Decidir si la protocélula conserva captura de partículas como mecánica ficticia/extrapolada con otro nombre, o si solo absorbe moléculas disueltas en esa fase.
- Aceptar la separación de cilios eucariotas, flagelos bacterianos y archaella arqueales.
- Aprobar el perfil anóxico como valor por defecto de los mundos prebióticos, permitiendo variación planetaria justificada por semilla.
- Decidir si la atmósfera y el océano cambian gradualmente durante la evolución en ORIGIN 001 o si se documenta el cambio como propuesta para una versión posterior.

**Tamaño:** medio. **Dependencias:** ninguna, pero debe preceder a la aprobación final de biota y hábitats.

### 005C — Atlas de los cinco hábitats: identidad visual y ambiental

**Objetivo:** transformar V-02 en cinco identidades que se reconozcan por geometría, materiales, luz, movimiento, química y ecología, no solo por cambiar colores.

**Archivo nuevo exacto:**
- `docs/propuestas/005C-atlas-visual-y-ambiental-cinco-habitats.md`

**Contenido y propuesta por hábitat:**

1. **Fumarola hidrotermal. [R]/[H]/[X]**
   - [R] Existen sistemas hidrotermales con gradientes térmicos y químicos; serpentinizaciones pueden producir H₂.
   - [H] Sistemas hidrotermales, incluidos algunos alcalinos, son escenarios propuestos para química prebiótica y origen de vida; no hay demostración de que fueran el origen único.
   - [X] Identidad: chimenea mineral asimétrica, pluma que asciende y se dispersa, depósitos escalonados, partículas arrastradas por corriente, contraste térmico alrededor de la fuente y gradiente visual de pH/minerales. La zona de energía debe ser legible por el entorno.
2. **Poza termal volcánica. [R]/[H]/[X]**
   - [R] Existen pozas calientes, evaporación, precipitación de minerales y ciclos ambientales.
   - [H] Los ciclos húmedo-seco pueden concentrar reactivos y favorecer algunas reacciones prebióticas; no demuestran por sí solos el origen de la vida.
   - [X] Identidad: cuenca somera, bordes minerales, sedimento, burbujas y vapor localizado; el nivel de agua deja franjas de secado y concentración visibles. El ciclo debe modificar recursos, no ser solo un efecto.
3. **Océano bajo el hielo. [R]/[H]/[X]**
   - [R] Los mundos helados pueden albergar océanos internos; Europa y Encélado son referencias planetarias de interés astrobiológico.
   - [H] Gradientes geoquímicos en un océano interno podrían sostener habitabilidad sin luz solar directa; no es evidencia de origen terrestre de la vida.
   - [X] Identidad: techo de hielo continuo con grietas, luz azul filtrada, partículas lentas, corrientes tenues y puntos de actividad geotérmica escasos. La escasez y el metabolismo lento deben sentirse en la jugabilidad.
4. **Poza de marea. [R]/[H]/[X]**
   - [R] Mareas, evaporación, salinidad variable, ciclos de iluminación y exposición son fenómenos físicos reales.
   - [H] Pozas y ambientes con ciclos de concentración/desecación se estudian como escenarios prebióticos.
   - [X] Identidad: borde litoral, marcas de nivel, lámina de agua que avanza y retrocede, reflejos y sedimento que queda expuesto. Salinidad, temperatura y luz cambian con el ciclo.
5. **Gotas en atmósfera tormentosa. [R]/[X]/[F]**
   - [R] Aerosoles, gotas, condensación, convección y descargas eléctricas existen.
   - [X] Que gotas atmosféricas específicas sostengan una ruta de protocélulas es una extrapolación no establecida.
   - [F] Su condición como hábitat jugable extraordinario y la asociación del Eco con las descargas son ficción.
   - Identidad: gotas suspendidas con tensión superficial visible, condensación, reflejos curvos, turbulencia y ráfagas de moléculas tras descargas. No presentarlo como un escenario terrestre demostrado.

**Criterios visuales comunes:** cada hábitat debe tener silueta de escenario, perfil de luz, material dominante, movimiento ambiental, sonido propuesto, fuente de energía, riesgos y recurso principal. Debe poder reconocerse sin leer su nombre. Los efectos se construyen con técnicas baratas compatibles con Compatibility: geometría sencilla, niebla por capas, colores de vértice, pocas partículas CPU, instancias medidas y animación a frecuencia reducida en distancia.

**Tamaño:** grande. **Dependencias:** decisiones R-02 de 005B para la atmósfera y perfil de sitio.

### 005D — Biota, plantas, alimentos y ecosistemas del origen de la vida

**Objetivo:** convertir el mundo temprano en un ecosistema con relaciones y restricciones, evitando que cada criatura sea una decoración aislada o que organismos modernos aparezcan antes de tiempo.

**Archivo nuevo exacto:**
- `docs/propuestas/005D-catalogo-biota-alimentos-y-ecosistemas-tempranos.md`

**Contenido:**

1. **Química prebiótica y recursos. [R]/[H]** Separar moléculas orgánicas abióticas, minerales, donadores de electrones, aceptores de electrones, fuente de carbono y energía. Los recursos no son «comida» moderna: pueden ser compuestos disueltos, moléculas orgánicas, superficies minerales, gases y gradientes geoquímicos.
2. **Protocélulas. [H]/[X]** Diseñar vesículas simples con variación en estabilidad, permeabilidad, crecimiento, división y tolerancias. Las poblaciones de protocélulas que compiten y evolucionan son modelos hipotéticos; no recreaciones confirmadas de una población fósil.
3. **Microorganismos tempranos. [R]/[H]** Diferenciar metabolismos posibles sin imponer una única primera forma de vida: heterotrofía, quimiolitotrofía y fototrofía anoxigénica son conceptos biológicos reales; cuál apareció primero y en qué orden es objeto de hipótesis.
4. **Tapetes y películas microbianas. [R]/[X]** Los tapetes microbianos y estromatolitos son fenómenos reales; su aspecto y metabolismo concretos en una partida temprana se extrapolan según el hábitat. Usarlos como estructuras ecológicas emergentes, no como plantas terrestres.
5. **Fotosíntesis y oxigenación. [R]/[H]** Distinguir fototrofía anoxigénica de fotosíntesis oxigénica. No toda utilización de luz produce O₂. La fecha exacta de origen de la fotosíntesis oxigénica y la interpretación de señales antiguas siguen discutidas. La acumulación posterior de oxígeno debe tener consecuencias ecológicas y atmosféricas.
6. **Plantas y algas. [R]** No incluir plantas terrestres en el mundo de protocélulas. Introducir productores fotosintéticos microbianos en etapas apropiadas; algas y linajes fotosintéticos eucariotas aparecen después de la evolución eucariota; plantas terrestres mucho más tarde, si la hoja de ruta alcanza esa etapa.
7. **Alimentos/recursos. [R]/[H]/[X]** Diseñar un catálogo por función: moléculas orgánicas pequeñas disueltas, agregados orgánicos, minerales, H₂ y compuestos reducidos de azufre, hierro u otros donadores según contexto, aceptores disponibles y carbono inorgánico. Cada recurso debe tener origen, hábitat, metabolismo que lo utiliza, competencia, tasa de regeneración y efecto ecológico. No asumir que todos los donadores y aceptores coexisten en cualquier mundo.
8. **Redes ecológicas. [R]/[X]** Conectar productores, consumidores, detritívoros/descomponedores y reciclaje de nutrientes cuando corresponda a la etapa. Las redes completas en la primera protocélula son [X]; su evolución progresiva es una mecánica del juego, no una afirmación sobre la historia exacta.
9. **Criaturas de referencia. [X]/[F]** Las especies de Ecos del Cosmos se diseñan desde restricciones de tamaño, gravedad, viscosidad, presión, temperatura, química, energía, reproducción y locomoción. Se permite anatomía extraña, simbiosis, convergencia y fenómenos Eco, siempre identificando qué parte es extrapolación y cuál ficción.

**Plantilla obligatoria por organismo:** nombre provisional; etiqueta científica; etapa; hábitat; tamaño y forma; envoltura/membrana; metabolismo; fuente de carbono; donador y aceptor de electrones (si aplica); dieta/recursos; locomoción; reproducción; tolerancias; papel ecológico; depredadores/competidores/simbiontes; coste de mantenimiento; variación por semilla; comportamiento observable y señales visuales/sonoras.

**Tamaño:** grande. **Dependencias:** 005B para límites científicos y 005C para condiciones de hábitat.

### 005E — Menús, HUD, animaciones y experiencia visual

**Objetivo:** unificar presentación e interacción sin destruir lo que ya funciona y sin competir con E006–E009.

**Archivo nuevo exacto:**
- `docs/propuestas/005E-direccion-visual-menus-hud-y-animacion.md`

**Qué conservar:**

- **Menú:** conservar el fondo 3D vivo ya construido: criatura animada, niebla, iluminación, moléculas, partículas, destellos, logo y audio. No reemplazarlo por una pantalla plana ni rehacer su escena.
- **HUD:** conservar jerarquía actual de hábitat/objetivo, ADN/pulsos/dieta, pausa y recursos; conservar codificación de colores y barras legibles.
- **Célula:** conservar silueta blanda, volumen, translucidez y deformación secundaria; no reemplazar por un modelo rígido genérico.
- **Editor:** conservar el panel actual como referencia hasta la entrega del editor de E012; no mantener dos sistemas de evolución paralelos.
- **Animación ambiental:** conservar fumarola y pulsos como elementos narrativos/funcionales, no convertirlos en partículas sin propósito.

**Qué mejorar como propuesta:**

1. Menú como «atlas vivo de historia natural cósmica»: la escena de fondo debe sugerir un mundo/organismo real del universo de la partida o una semilla de menú reproducible. Transiciones lentas y contemplativas; opción ligera; controles siempre legibles.
2. HUD contextual: mostrar información cuando sirve a la decisión del jugador; distinguir estado actual, objetivo de etapa y telemetría. El arreglo de pulsos de Build #5 se conserva y se añade criterio de no duplicar contadores.
3. Animaciones con función: deriva de partículas siguiendo corrientes; deformación del cuerpo según movimiento/estrés; contracción/expansión por actividad; ciclos de agua y gotas; plumas minerales con flujo; transiciones entre escalas que mantengan orientación y continuidad.
4. Animación procedural por parámetros y semilla: fase, amplitud y velocidad reproducibles; no animar todo a máxima frecuencia si está lejos o fuera de foco.
5. Accesibilidad: objetivos táctiles grandes, texto escalable, contraste, información que no dependa solo del color y opción de reducir movimiento/efectos.
6. Editor de criatura: célula y hábitat visibles detrás del panel, cámara rotatoria, manipulación libre y por ejes, deshacer/rehacer, cancelar sin mutar el genoma y prueba limitada reproducible; coordinarlo con el concepto aprobado de E012, sin duplicarlo.

**Inspiración y límites de uso:**

- **Expedition / Alien Planet (Wayne Barlowe):** presentación de expedición y documentación de organismos como si fueran fauna observada; estudiar siluetas y relaciones anatómicas, no copiar especies.
- **All Tomorrows y The Final Inoculation (C. M. Kösemen):** especulación evolutiva a largo plazo, transformación de linajes y consecuencias históricas; no copiar formas ni diseños.
- **Man After Man y After Man (Dougal Dixon):** anatomía condicionada por nicho y función, escenarios evolutivos; no reproducir criaturas.
- **The New Dinosaurs:** variación de planes corporales a partir de presiones ecológicas.
- **The Future Is Wild:** ecosistemas completos y relaciones entre organismos en ambientes futuros.
- **Serina:** historia natural de un mundo con redes ecológicas y cambios a través del tiempo.
- **Snaiad:** coherencia interna de anatomías y ambientes alienígenas.
- **All Yesterdays:** evitar reconstrucciones demasiado conservadoras; separar evidencia de imaginación informada.
  
La regla es estudiar métodos de diseño, anatomía, ecología, narración y evolución especulativa; no reutilizar arte, criaturas, nombres, textos ni identidades protegidas.

**Tamaño:** medio. **Dependencias:** V-02 de 005C y biota de 005D para que el menú y HUD representen contenido real.

### 005F — Especificación procedural y optimización integrada

**Objetivo:** dejar una especificación única para que los catálogos de mundos, hábitats, organismos y efectos sean reproducibles, coherentes y viables en hardware modesto.

**Archivo nuevo exacto:**
- `docs/propuestas/005F-sistema-procedural-y-presupuesto-de-rendimiento.md`

**Contenido:**

1. **Semillas jerárquicas. [X]** Semilla raíz → galaxia/sistema/estrella/planeta/sitio/hábitat/especie/ecosistema. Subsemillas estables por entidad: añadir una criatura o cambiar el orden de generación no debe cambiar el planeta ni los demás resultados.
2. **Causalidad ambiental. [R]/[X]** Clase y actividad estelar, masa, órbita, rotación, gravedad, atmósfera, agua, geología, lunas y calor interno condicionan sitios y hábitats. La cadena de simulación del juego será una simplificación determinista [X].
3. **Coherencia química. [R]/[X]** Validar que donadores, aceptores, pH, temperatura, presión, salinidad, radiación y nutrientes puedan coexistir en el entorno seleccionado. No crear una fumarola con condiciones contradictorias solo porque la semilla lo pidió.
4. **Biología funcional. [R]/[X]** Los organismos responden a metabolismo, tamaño, arrastre, locomoción, energía, reproducción y tolerancias. Cada adaptación tiene coste y contrapartida; evitar bonificaciones mágicas sin mecanismo.
5. **Ecosistemas. [R]/[X]** Productores, consumidores, descomponedores, recursos y competencia se conectan mediante flujos simples. Los sistemas pueden usar simulación agregada cuando el organismo no está cerca.
6. **Historia emergente. [X]** Cambios de atmósfera, fósiles, restos, capas minerales, rastros, colonias y modificaciones ambientales pueden contar historia de la semilla. No confundir el registro ficticio de una partida con evidencia paleontológica real.
7. **Rendimiento. [R]/[X]** Compatibilidad con Godot 4.7.2 y renderer Compatibility; calidad baja debe preservar lectura, luz principal, niebla por capas y silueta. Degradar en orden: resolución, partículas, frecuencia visual, postproceso, alcance de niebla/luces y por último geometría. No proponer compute shaders ni efectos no disponibles en Compatibility.
8. **LOD y distancia. [X]** Mallas e impostores por distancia, actualización menos frecuente de organismos lejanos, simulación simplificada fuera del área activa y límites por perfil de calidad.
9. **Presupuesto. [X]** Usar los presupuestos de `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` como objetivos provisionales, no como resultados medidos: 30 FPS sostenidos como mínimo de referencia, 150k triángulos/150 draw calls/3 luces/800 partículas para móvil automático según la tabla actual, a recalibrar con mediciones reales del Moto G54 y PC modesto.
10. **Validación.** Claude ejecuta pruebas automatizadas y Godot en PC; PO valida presentación, audio, táctil y rendimiento real en Moto G54. ChatGPT solo hace revisión documental/estática, salvo herramientas futuras autorizadas y verificadas.

**Tamaño:** grande. **Dependencias:** 005B, 005C y 005D; se entrega al final para consolidar las reglas anteriores.

## 5. Qué queda como propuesta escrita y qué no se toca

Durante el trabajo de Claude en E006–E009, las seis actualizaciones se limitan a documentos nuevos. Para 005B–005F se usarán exclusivamente los cinco archivos nuevos enumerados arriba, además de este plan maestro. No se editarán documentos compartidos ya existentes ni código.

**Archivos que NO tocaré durante este período:**

- `juego/scripts/{nucleo,ui,vista}/**`
- `juego/escenas/**`
- `juego/pruebas/**`
- `juego/project.godot`
- `juego/scripts/etapas/celula/**`
- `juego/scripts/ciencia/**`
- `juego/datos/**`
- `docs/ARQUITECTURA.md`, `docs/ESTADO.md`, `docs/REGISTRO_DE_VERSIONES.md`, `docs/COORDINACION.md` y demás documentos compartidos bloqueados por Claude.
- `archivo/**` y rama `eon-respaldo`.

**Código futuro, solo como propuesta escrita:** los documentos podrán incluir pseudocódigo, contratos de datos, diagramas textuales y listas de archivos candidatos. No se crearán ni editarán scripts, escenas, JSON de juego ni pruebas. Cuando Claude libere una zona, se hará una nueva revisión de los archivos actuales y se pedirá al PO autorización de una tarea concreta con responsable, objetivo, alcance y lista exacta de archivos. No se presupone que una liberación de una carpeta autorice toda la carpeta.

## 6. Archivos exactos del bloque 005

| Entrega | Archivos nuevos/ya existentes asociados |
|---|---|
| 005A | Ya existentes: `docs/PLAN_REVISION_CHATGPT_CICLICA.md`; `docs/reportes/2026-12-13_revision-visual-procedural-E005A.md` |
| 005B | `docs/propuestas/005B-ciencia-protocelula-y-atmosfera-primordial.md` |
| 005C | `docs/propuestas/005C-atlas-visual-y-ambiental-cinco-habitats.md` |
| 005D | `docs/propuestas/005D-catalogo-biota-alimentos-y-ecosistemas-tempranos.md` |
| 005E | `docs/propuestas/005E-direccion-visual-menus-hud-y-animacion.md` |
| 005F | `docs/propuestas/005F-sistema-procedural-y-presupuesto-de-rendimiento.md` |
| Plan cerrado | `docs/reportes/2026-12-14_plan-cerrado-bloque-005.md` |

Este PR solo añade el último archivo de la tabla. Los otros cinco documentos nuevos se entregarán en PR/commits posteriores, cada uno con alcance y revisión propios; no se anuncian como si ya existieran.

## 7. Decisiones del PO y liberaciones de Claude necesarias

### Decisiones del PO

1. Resolver R-01: ¿fagocitosis y seudópodos funcionales quedan para la etapa eucariota? ¿La protocélula se limita a absorción y captura superficial claramente etiquetada como [X]?
2. Confirmar que los cilios eucariotas no son una adaptación de protocélula y que se distinguirán de flagelos bacterianos y archaella arqueales.
3. Resolver R-02: ¿se adopta una atmósfera primordial anóxica por defecto para mundos prebióticos, con variación por semilla y contexto?
4. Decidir si el cambio gradual de atmósfera/ecología durante la evolución forma parte de ORIGIN 001 o se reserva para una versión posterior.
5. Confirmar el cuadro de áreas bloqueadas propuesto por Claude. Este plan lo respeta provisionalmente, pero no convierte la propuesta de Claude en una autorización permanente.

### Liberaciones de Claude

Antes de cualquier implementación complementaria en código, Claude debe indicar por escrito:
- qué carpeta/archivos concretos libera;
- qué archivos sigue reservando para E006–E011;
- desde qué rama/commit se debe trabajar;
- qué sistemas y pruebas existentes deben preservarse;
- qué pruebas automatizadas ejecutará Claude y qué validación queda para el PO.

La liberación no autoriza a ChatGPT a integrar ni a modificar `main`. Cualquier cambio futuro será en rama `chatgpt/…`, PR en borrador y sin integración propia.

## 8. Fuentes científicas principales

Las fuentes respaldan las afirmaciones científicas, no la ficción ni las decisiones de diseño. Se citan por tema para que cada documento 005B–005F pueda ampliar su bibliografía.

### Protocélulas, fagocitosis y locomoción

- Szostak et al., **The Origins of Cellular Life** (2010), *Cold Spring Harbor Perspectives in Biology*: https://pmc.ncbi.nlm.nih.gov/articles/PMC2926753/
- Mills, **The origin of phagocytosis in Earth history** (2020), *Interface Focus*: https://pmc.ncbi.nlm.nih.gov/articles/PMC7333901/
- Beeby et al., **Propulsive nanomachines: the convergent evolution of archaella, flagella and cilia** (2020), *FEMS Microbiology Reviews*: https://academic.oup.com/femsre/article/44/3/253/5800988
- Vosseberg et al., **The emerging view on the origin and early evolution of eukaryotic cells** (2024), *Nature*: https://www.nature.com/articles/s41586-024-07677-6
- **The evolution and diversity of actin-dependent cell migration** (revisión): https://pmc.ncbi.nlm.nih.gov/articles/PMC10846614/

### Atmósfera temprana y escenarios prebióticos

- Vulpius et al., **Formation and redox evolution of Earth’s early atmosphere and hydrosphere** (2026), *Nature Reviews Earth & Environment*: https://www.nature.com/articles/s43017-026-00803-0
- Catling & Zahnle, **The Archean atmosphere** (2020), *Science Advances*: https://pmc.ncbi.nlm.nih.gov/articles/PMC7043912/
- Rodriguez et al., **A Geological and Chemical Context for the Origins of Life on Early Earth** (2024), *Astrobiology*: https://journals.sagepub.com/doi/10.1089/ast.2021.0139
- Barge & Price, **Diverse geochemical conditions for prebiotic chemistry in shallow-sea alkaline hydrothermal vents** (2022), *Nature Geoscience*: https://www.nature.com/articles/s41561-022-01067-1
- **Physical non-equilibria for prebiotic nucleic acid chemistry** (2022), *Nature Reviews Chemistry*: https://www.nature.com/articles/s42254-022-00550-3
- Ostrander et al., **Onset of coupled atmosphere–ocean oxygenation 2.3 billion years ago** (2024), *Nature*: https://www.nature.com/articles/s41586-024-07551-5

### Ecosistemas microbianos y fotosíntesis

- **The paleobiological record of photosynthesis**: https://pmc.ncbi.nlm.nih.gov/articles/PMC3021713/
- NASA, **Where could life have gotten started on Earth?**: https://science.nasa.gov/astrobiology/learning-resources/alp/where-life-got-started/
- NASA, **Are there environments beyond Earth that could be habitable?**: https://science.nasa.gov/astrobiology/learning-resources/alp/environments-beyond-earth-habitable/

### Referentes creativos (referencia metodológica, no fuente científica)

- Wayne Barlowe, *Expedition*: https://waynebarlowe.com/artwork/expedition/
- Wayne Barlowe, biografía y *Alien Planet*: https://waynebarlowe.com/biograph/
- C. M. Kösemen, libros (*All Tomorrows*, *The Final Inoculation*): https://www.cmkosemen.com/books.html
- C. M. Kösemen, *Snaiad* FAQ: https://cmkosemen.com/snaiad_web/sndfaq.html
- Dougal Dixon, biografía y obras: https://www.dougal-dixon.co.uk/biography
- *The New Dinosaurs*: https://www.dougal-dixon.co.uk/the-new-dinosaurs
- *The Future Is Wild*, mundos y documental: https://www.thefutureiswild.com/future-worlds/ ; https://www.thefutureiswild.com/documentary/
- *Serina: A Natural History of the World of Birds*: https://sites.google.com/site/worldofserina/home

## 9. Estado de verificación

- **Leído:** instrucciones iniciales y contexto maestro entregado; documentación de coordinación, ciencia, auditoría visual y protocolo; ZIP E005 Build #5 y su LEEME.
- **Consultado:** fuentes científicas listadas arriba.
- **Creado en esta entrega:** únicamente el documento de plan cerrado, en una rama propia y PR en borrador (si la operación GitHub se completa).
- **No hecho:** no se modificó código, no se ejecutó Godot, no se ejecutaron suites, no se probó Moto G54, no se integró ningún PR.
- **Pendiente:** revisión del PO, decisiones R-01/R-02 y coordinación de liberaciones con Claude.
