# R-01 — Revisión científica de la protocélula y su potencial jugable

**Fecha:** 2026-12-15  
**Responsable:** ChatGPT  
**Estado:** investigación documental entregada; pendiente de revisión de Claude y del PO.  
**Alcance:** revisión de `docs/DISENO_PROTOCELULA.md`, especialmente §13, contrastada con §§1–12 para detectar consecuencias jugables. No modifica código, escenas, datos ni recursos.

## 1. Resumen ejecutivo

El diseño tiene una base jugable prometedora: el jugador es una vesícula que percibe gradientes, obtiene energía, cambia su forma y metabolismo, crece, se divide y continúa como parte de un linaje. Sin embargo, §13 mezcla tres niveles que conviene separar: (a) procesos observados en organismos actuales, (b) mecanismos plausibles o modelos experimentales de protocélulas y (c) innovaciones celulares posteriores cuya aparición exacta sigue debatida.

La corrección más importante no es eliminar mecánicas interesantes, sino **no presentar como equipo biológico de la primera protocélula lo que pertenece a células modernas o a etapas evolutivas posteriores**. La libertad creativa puede conservarse si el juego etiqueta la concesión como [X] o [F] y si la cronología evolutiva se hace visible.

Hallazgos prioritarios:
1. La fagocitosis moderna es una función eucariota asociada a remodelación de membrana y citoesqueleto; no debe describirse como capacidad establecida de una protocélula prebiótica.
2. Cilios eucariotas, flagelos bacterianos y prolongaciones ameboides no son el mismo órgano ni una única tecnología evolutiva. Son soluciones distintas que no deben agruparse como si todas fueran locomoción ancestral de la primera célula.
3. La quimiotaxis bacteriana moderna es real y ecológicamente compleja, pero trasladarla a una vesícula pregenética requiere una concesión [X]/[H].
4. Los modelos experimentales de vesículas de ácidos grasos sí permiten diseñar crecimiento, competencia por lípidos y división mediante física/química simple, sin atribuirles organelos modernos.
5. La sección §13 debe calificar la incertidumbre de las rutas de origen de la vida; no existe consenso sobre un único hábitat, metabolismo inicial o secuencia universal.

## 2. Revisión de las afirmaciones actuales de §13

| Afirmación / concepto | Evaluación | Tratamiento recomendado |
|---|---|---|
| Primeras células acuáticas, heterótrofas o quimiolitótrofas | La vida conocida es acuática en su origen terrestre, pero la nutrición y el metabolismo de los primeros sistemas vivos no están resueltos. «Heterótrofo o quimiolitótrofo» no debe convertirse en dicotomía cerrada. | [H] para escenarios de metabolismo temprano; ofrecer diversidad de escenarios sin afirmar una dieta ancestral conocida. |
| Flagelo, cilios y prolongaciones ameboides como mecanismos reales | Correcto como inventario de mecanismos en organismos actuales, pero engañoso si se interpreta como equipo de la primera protocélula. El flagelo bacteriano es una nanomáquina rotatoria con ensamblaje propio; cilios/flagelos eucariotas se basan en microtúbulos; el movimiento ameboide depende de remodelación del citoesqueleto. | Separar «mecanismos existentes hoy» de «momento en que aparecieron». Para ORIGIN 001, la deriva, deformación pasiva y adhesión simple son más prudentes; motilidad especializada puede aparecer como [X] si el PO desea una licencia jugable. |
| Bajo número de Reynolds | Establecido para organismos microscópicos en fluidos viscosos a esas escalas; el deslizamiento de juego es una concesión declarada. | Mantener, con parámetros de escala explícitos y sin fingir que el agua microscópica se comporta como el movimiento de una nave. |
| Ciclos húmedo-seco concentran y unen moléculas | Hay experimentos y modelos que apoyan rutas de concentración y polimerización bajo condiciones particulares; no prueban que esa fuera la ruta histórica única. | [H]. Convertirlos en ciclos ambientales con riesgos y oportunidades, no en una receta universal de origen de vida. |
| Chimeneas hidrotermales alcalinas como cuna | Hipótesis importante, con argumentos geoquímicos y energéticos, pero discutida; no está probada. | [H]. Diferenciar chimeneas alcalinas de fumarolas negras/ácidas; no reducir todas a un único anillo de energía. |
| Pozas de marea y océanos bajo hielo como cuna | Hipótesis plausibles en escenarios distintos; no equivalen a ambientes demostrados de abiogénesis. | [H]. Mantener como escenarios alternativos con limitaciones específicas. |
| Gotas de aerosol tormentoso | Existen propuestas de aerosoles como microreactores químicos, pero no evidencia de que fueran el origen de la vida terrestre. La formulación actual ya las reconoce como variante ficticia. | [H] para la idea general de microreactor aerosol; [F]/[X] para el hábitat concreto y su papel en la etapa. |
| Protocélulas que crecen, se dividen y sufren variación/selección | Hay modelos experimentales y teóricos de vesículas con crecimiento/división, encapsulación y competencia; no se ha observado una transición histórica completa desde química prebiótica a vida. | [H] como modelo de diseño. La selección puede surgir de diferencias físicas/químicas, no necesita un «menú de mutaciones». |
| El Eco | Ficción explícita. | [F]. Mantenerlo como misterio, evitando explicarlo demasiado pronto. |

## 3. Hallazgos que cambian el diseño de mecánicas

### 3.1 Fagocitosis y «boca»

La fagocitosis, entendida como internalización de partículas grandes mediante remodelación de membrana, es una característica eucariota. La revisión de Mills (2020) la describe como proceso específico de eucariotas y analiza su aparición en el contexto de la eucariogénesis. El trabajo de Yutin et al. (2009) discute escenarios hipotéticos sobre protrusiones de membrana y el origen de la fagocitosis; no demuestra que una protocélula prebiótica pudiera realizar fagocitosis moderna. Un estudio de duplicaciones génicas publicado en 2025 usa la aparición de componentes de actina ramificada necesarios para la fagocitosis moderna para acotar su posible antigüedad, pero sus fechas y su interpretación evolutiva no equivalen a datar una primera protocélula.

**Recomendación:** conservar la fantasía de capturar partículas si el PO la considera esencial, pero distinguir:
- **Absorción/permeabilidad:** moléculas pequeñas cruzan o se incorporan a la membrana [R como procesos generales de membrana; el modelo concreto es simplificación].
- **Adhesión y atrapamiento superficial:** partículas quedan pegadas a la membrana [X].
- **Engullimiento rudimentario:** deformación de membrana que rodea una partícula, sin presentarlo como fagocitosis eucariota [X].
- **Fagocitosis moderna con vacuola digestiva:** reservarla para una etapa evolutiva posterior o marcarla explícitamente como licencia ficticia [F].

Así se conserva una mecánica visual potente sin falsear la cronología.

### 3.2 Flagelo, cilios, seudópodos y pili no son intercambiables

El flagelo bacteriano es una estructura rotatoria compleja con motor, filamento y maquinaria de exportación/ensamblaje. No es una versión pequeña del flagelo/cilio eucariota. Los cilios eucariotas se construyen sobre microtúbulos y tienen una historia evolutiva distinta. Las prolongaciones ameboides se relacionan con el citoesqueleto y la remodelación celular. Los pili bacterianos incluyen estructuras de adhesión y, en algunos casos, motilidad por retracción (twitching), pero no son «patas» universales.

**Recomendación:** evitar un árbol tecnológico donde una protocélula simplemente desbloquea «cilios → flagelo → seudópodos». Cada mecanismo debería tener origen, coste y contexto propios. El editor libre I-019 puede representar la forma como una hipótesis de diseño, no como una cronología científica literal.

### 3.3 Quimiotaxis y navegación por gradientes

La quimiotaxis bacteriana moderna no es solo «ir hacia la comida». La revisión de Keegstra, Carrara y Stocker (2022) resume funciones ecológicas que incluyen forrajeo, expansión de colonias, localización de hospedadores o socios simbióticos y segregación espacial de comunidades. Esto inspira una mecánica mucho más rica que un indicador que apunta a nutrientes.

**Recomendación:** usar gradientes como pistas interpretables: el jugador observa una reacción, formula una hipótesis, se mueve, compara el resultado y aprende. Si se atribuye a una protocélula sin sistema sensorial molecular conocido, marcar el mecanismo como [X], aunque la quimiotaxis de bacterias actuales sea [R].

### 3.4 Crecimiento y competencia entre vesículas

Chen, Roberts y Szostak (2004) mostraron en vesículas modelo de ácidos grasos que el contenido interno cargado puede generar presión osmótica y favorecer la adquisición de membrana a expensas de vesículas menos tensas. Es un resultado experimental en un sistema modelo, no una reconstrucción de lo que ocurrió históricamente. Otros modelos experimentales han mostrado vesículas alargadas que pueden dividirse por fuerzas de cizalla moderadas.

**Recomendación:** convertirlo en una mecánica emergente: una vesícula con química interna más concentrada puede crecer, pero paga el coste de mantener su membrana; una vesícula vecina puede perder lípidos. El jugador no recibe «+10 crecimiento» como bono mágico: ve que su membrana se estira, cambia de forma y compite por materia disponible.

## 4. Cambios sugeridos a la tabla de §13

No propongo editar el documento original en esta entrega; estas son correcciones para que Claude y el PO las evalúen:

- Sustituir «las primeras células fueron heterótrofas o quimiolitótrofas» por «los metabolismos de los primeros sistemas vivos son desconocidos; existen hipótesis heterotróficas, autotróficas y quimiolitotróficas, con incertidumbres importantes» [H].
- Dividir el renglón de locomoción en tres: flagelo bacteriano [R en bacterias actuales], cilios/flagelos eucariotas [R en eucariotas actuales], movimiento ameboide [R en eucariotas actuales]. La presencia de cualquiera de ellos en protocélulas tempranas debe quedar como [X]/[F], no como hecho.
- Añadir fagocitosis moderna como innovación eucariota posterior [R para organismos actuales; cronología de origen en investigación], y «engullimiento rudimentario de partículas» como [X] si se mantiene en ORIGIN 001.
- Separar «quimiotaxis bacteriana actual» [R] de «sensor químico de una protocélula prebiótica» [X].
- Mantener división/crecimiento de vesículas como [H] apoyada por modelos experimentales, nunca como observación de la primera vida.
- Mantener el Eco [F].

## 5. Implicaciones para el ritmo y la fantasía del jugador

La protocélula no debería sentirse como una hoja de cálculo con una esfera. La simulación solo se vuelve juego cuando el jugador puede leer el mundo, tomar decisiones con incertidumbre y observar consecuencias que transforman su cuerpo y su entorno.

Bucle propuesto para evaluación:
**percibir una pista → sospechar qué significa → acercarse o experimentar → obtener una respuesta visible/audible → cambiar de estrategia → ver una consecuencia persistente → contar una pequeña historia emergente.**

Ejemplo: una franja de agua se ilumina con destellos rojizos y el cuerpo del jugador vibra levemente. Al acercarse, la membrana se hincha, aparecen moléculas adheridas y la célula gana volumen; demasiado cerca, el calor daña la membrana. El jugador aprende la forma del gradiente por experiencia, no leyendo una barra con instrucciones. La señal concreta debe corresponder a una variable real del hábitat, y el Eco puede ser una segunda señal anómala [F].

## 6. Fuentes consultadas

1. Mills, D. B. (2020). “The origin of phagocytosis in Earth history”. *Interface Focus*, 10(4), 20200019. DOI: https://doi.org/10.1098/rsfs.2020.0019 — revisión de fagocitosis y eucariogénesis.
2. Yutin, N., Wolf, M. Y., Wolf, Y. I. & Koonin, E. V. (2009). “The origins of phagocytosis and eukaryogenesis”. *Biology Direct*, 4, 9. DOI: https://doi.org/10.1186/1745-6150-4-9 — escenario hipotético sobre actina/protrusiones y origen de fagocitosis.
3. Vosseberg, J. et al. (2024). “The emerging view on the origin and early evolution of eukaryotic cells”. *Nature*, 633, 295–305. DOI: https://doi.org/10.1038/s41586-024-07677-6 — revisión moderna sobre origen y evolución temprana de eucariotas.
4. Keegstra, J. M., Carrara, F. & Stocker, R. (2022). “The ecological roles of bacterial chemotaxis”. *Nature Reviews Microbiology*, 20, 491–504. DOI: https://doi.org/10.1038/s41579-022-00709-w — funciones ecológicas de quimiotaxis.
5. Macnab, R. M. (2003). “How Bacteria Assemble Flagella”. *Annual Review of Microbiology*, 57, 77–100. DOI: https://doi.org/10.1146/annurev.micro.57.030502.090832 — ensamblaje del flagelo bacteriano.
6. Chen, I. A., Roberts, R. W. & Szostak, J. W. (2004). “The Emergence of Competition Between Model Protocells”. *Science*, 305(5689), 1474–1476. DOI: https://doi.org/10.1126/science.1100757 — competencia por membrana impulsada por presión osmótica en vesículas modelo.
7. Zhu, T. F. & Szostak, J. W. (2009). “Coupled Growth and Division of Model Protocell Membranes”. *Journal of the American Chemical Society*, 131(15), 5705–5713. DOI: https://doi.org/10.1021/ja900919c — crecimiento y división de vesículas modelo.
8. Gutiérrez-Preciado, A. et al. (2018). “Functional shifts in microbial mats recapitulate early Earth metabolic transitions”. *Nature Ecology & Evolution*, 2, 1700–1708. DOI: https://doi.org/10.1038/s41559-018-0683-3 — redes metabólicas y gradientes en tapetes microbianos modernos como análogos, no fósiles vivientes del pasado.
9. “Extant mat microbes synchronize vertical migration to a diel tempo” (2022), *Aquatic Microbial Ecology*. Resultado de búsqueda consultado: migración vertical sincronizada de filamentos microbianos con cambios diarios de luz y gradientes químicos; útil como inspiración visual, no como prueba directa de la primera vida.
10. “Dated gene duplications elucidate the evolutionary assembly of eukaryotes” (2025), *Nature*. DOI: https://doi.org/10.1038/s41586-025-09808-z — duplicaciones de actina/Arp y restricciones temporales para fagocitosis moderna; interpretar como estimación filogenómica, no fecha exacta de invención.

## 7. Consultas exactas realizadas

- `review evolution bacterial flagellum prokaryotic motility type III secretion origin of bacterial flagellum`
- `eukaryotic phagocytosis origin early eukaryotes actin cytoskeleton evolutionary origin review`
- `pseudopodia amoeboid movement eukaryotic actin cytoskeleton review cilia eukaryotic flagella origin`
- `protocell fatty acid vesicle growth division experimental model review origin of life`
- `microbial chemotaxis quorum sensing biofilms bacterial predator behaviors magnetotactic bacteria review`
- `microbial ecosystems stromatolites microbial mats gradients day night oxygen photosynthesis early Earth research`

Consultas de diseño de juego relacionadas, registradas en el informe complementario de experiencia curiosa:
- `game design player curiosity exploration meaningful choices feedback loops environmental storytelling player agency research game studies`
- `GDC Spore creature editor procedural animation player creativity design talk`

## 8. Límites y decisiones pendientes

- Esta revisión se limita a §13 y a las consecuencias más directas en §§1–12; no sustituye una revisión completa de metabolismo, termodinámica, genética prebiótica o cronología de eucariogénesis.
- La evidencia moderna de un proceso no demuestra que existiera en protocélulas.
- No se modificó `juego/`, JSON, escenas ni recursos; no se ejecutó Godot ni se probaron builds.
- Claude y el PO deben decidir si el juego prioriza una protocélula científicamente austera o conserva algunas capacidades como [X]/[F] por razones de jugabilidad.
