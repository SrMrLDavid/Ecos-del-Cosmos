# Revisión de ChatGPT: E010p, protocélula, herencia, hábitats y coherencia de diseño

**Fecha:** 2026-12-17  
**Responsable:** ChatGPT — revisión científica, documental y de diseño.  
**Estado:** entregada para revisión del PO y Claude. No modifica código ni autoriza integración.  
**Base documental:** PR #29 y PR #30; informes R-01 y R-02; `DISENO_PROTOCELULA.md`, `NECESIDADES_CELULARES.md`, `DISENO_Origen_Vida.md`, `DISENO_Origen_Eco.md`, `ORIGIN_001.md`, `HOJA_DE_RUTA.md`, `IDEAS.md`.  
**Base técnica examinada:** PR #31, commit `216f4467c0df382766847aefe45e2d74dc1f70a4`; ZIP aportado por el PO `ecos_e010p.zip`, cuyo SHA-256 es `ba2bf33b13bb719385b94fe08a1892779093c89ad9d09a75facf45f6cd2a9c46`. Se realizó inspección estática de archivos seleccionados, no ejecución de Godot.  
**Alcance de evidencia:** la descripción de pruebas headless, cero fallos y coste aproximado de 10 µs procede del informe de Claude. ChatGPT no reprodujo esas pruebas ni midió el coste.

## 1. Resumen ejecutivo

La ampliación del microbio sensorial es pequeña y tiene un propósito claro: hacer visible que el mundo responde al pulso sin introducir rivales ni IA avanzada. La idea puede encajar en ORIGIN 001 como primer comportamiento ambiental.

La revisión encuentra cuatro asuntos que deben resolverse o registrarse antes de usar E010p como base cerrada:

1. **La descripción y el código no coinciden completamente:** la propuesta describe deriva con la corriente, pero `Microbios.paso()` solo calcula un movimiento aleatorio propio; no recibe ni aplica `flujo_actual`.
2. **La reproducibilidad completa está condicionada al paso temporal:** la simulación se actualiza desde `_process(delta)`. La misma semilla reproduce la inicialización y el comportamiento con la misma secuencia de pasos; no garantiza idéntica trayectoria si dos dispositivos usan secuencias distintas de `delta`.
3. **La detección del frente del pulso puede depender del tamaño del paso:** la condición se evalúa en cada actualización, por lo que una actualización muy lenta puede saltarse un intervalo estrecho de detección.
4. **El comportamiento direccional es una licencia de diseño [X]:** la mecanosensibilidad microbiana está documentada, pero no se debe afirmar que un microorganismo genérico identifica la fuente de una onda y se aleja deliberadamente de ella.

Además, las reglas de muerte y continuidad deben separar herencia biológica, recursos de juego y dormancia; los cinco hábitats necesitan etiquetas de evidencia consistentes; y la documentación de la protocélula debe armonizarse para no presentar maquinaria moderna como rasgo inicial universal.

## 2. Revisión de E010p: microbio sensorial

### 2.1 Qué se encontró en el código aportado

El módulo `juego/scripts/etapas/celula/microbios.gd`:

- Crea entre 3 y 8 individuos a partir de un generador pseudoaleatorio inicializado con la semilla recibida.
- Asigna posiciones, sensibilidad, rumbo y estado inicial.
- Usa tres estados: `DERIVA`, `SOBRESALTO` y `ALEJAMIENTO`.
- Cambia al sobresalto al detectar que el radio de la onda se aproxima a la distancia del individuo respecto del origen del pulso.
- Después establece una dirección de alejamiento y vuelve a deriva al terminar el intervalo.
- No implementa alimentación, reproducción, ataque, persecución ni un sonido propio.
- No incorpora su estado al guardado principal, según la intención documentada.

La integración en `SimCelula` crea el módulo a partir de la semilla de partida y lo actualiza durante `paso(delta, mov)`. La representación usa un `MultiMeshInstance3D`, lo que evita crear un nodo de dibujo por microbio.

### 2.2 Diferencias entre diseño y comportamiento implementado

**A. Deriva y corriente**

La propuesta de Claude describe «movimiento con la corriente + pequeña agitación». El código de `Microbios.paso()` modifica `vel` mediante una dirección pseudoaleatoria y una velocidad de deriva, pero no recibe `flujo_actual` ni suma el movimiento del fluido.

Por tanto, el estado actual se describe mejor como **deriva aleatoria local**, no como advección por la corriente del hábitat. Recomendación: o bien pasar un vector de corriente local y aplicarlo, o bien corregir el texto de diseño y aceptar explícitamente una deriva aleatoria [X] para esta primera versión. No se debe declarar que sigue la corriente mientras el código no lo haga.

**B. Semilla y determinismo**

La posición y sensibilidad iniciales son reproducibles por semilla. La trayectoria posterior depende también del orden y tamaño de los pasos: el temporizador `rumbo_t` consume nuevas direcciones aleatorias cuando cruza cero, y la simulación usa el `delta` variable de `_process(delta)`.

Así que la afirmación rigurosa es:

- **Sí:** misma semilla + misma secuencia de `delta` + mismas llamadas produce la misma secuencia pseudoaleatoria en condiciones equivalentes.
- **No garantizado todavía:** misma semilla + mismo tiempo real en dos dispositivos con diferentes frecuencias de cuadro produce exactamente las mismas trayectorias.

Recomendación para la versión futura: si se exige reproducibilidad de comportamiento entre máquinas, utilizar un paso fijo de simulación o temporizadores/eventos basados en ticks deterministas. Si solo se exige que la distribución inicial sea igual y que la conducta sea coherente, documentar ese nivel de garantía y no prometer igualdad de trayectorias.

**C. Detección del frente**

El código comprueba en cada paso si `abs(radio_pulso - distancia)` está dentro del ancho de detección individual. Como el frente avanza, una actualización grande puede saltar de un lado al otro de una banda estrecha sin observar ningún estado dentro de ella.

Recomendación: evaluar el cruce del frente entre el radio anterior y el nuevo radio (detección de intervalo barrido), o limitar el paso de simulación con un valor fijo suficientemente pequeño. Añadir una prueba con pasos deliberadamente grandes para confirmar que el microbio no deja de reaccionar.

**D. Parámetro no utilizado**

La firma de `Microbios.paso()` recibe `velocidad_pulso`, pero el código examinado no utiliza ese argumento. Como el radio ya se actualiza en `SimCelula`, puede ser innecesario; debe eliminarse de la interfaz o usarse para la detección barrida. Es una observación de limpieza, no una afirmación de fallo funcional.

**E. Límites periódicos**

El parche usa posiciones periódicas y `MundoMicro.delta()` para encontrar la imagen más cercana a la célula. La dirección de alejamiento se calcula con una resta directa entre la posición visual y el origen del pulso. Recomiendo probar explícitamente pulsos y microbios cerca de los límites del parche para comprobar que el vector de alejamiento no toma la imagen equivocada.

**F. Estado no guardado**

Es aceptable que el estado sea efímero si estos microbios son observadores ambientales sin consecuencias persistentes. Debe quedar claro que al cargar una partida podrían regenerarse desde su semilla y no reanudar exactamente su estado visual anterior. Si en el futuro su conducta afecta recursos, descendencia, descubrimientos o supervivencia, esa decisión debe revisarse.

### 2.3 Revisión de las pruebas reportadas

Claude informa que `prueba_microbios.gd` termina con cero fallos, incluye pruebas de determinismo, cantidad 3–8, reacción al frente, límites del parche, alejamiento extremo a extremo, estado no guardado y mutación intencional de la dirección.

La prueba de mutación que invierte la dirección de escape es valiosa: comprueba que una regresión relevante sea detectada y no solo que la clase se ejecute.

Limitaciones que deben permanecer visibles:

- Las pruebas citadas son PC headless con renderizado por software y audio simulado.
- El coste de ~10 µs es una medición del entorno de pruebas de Claude, no del Moto G54 ni del PC del PO.
- El registro de clase/importación de Godot estaba pendiente de regenerarse en el mensaje de Claude; después de regenerar la caché debe repetirse la importación y las pruebas.
- No hay prueba manual de lectura visual, percepción del jugador o claridad del comportamiento.
- ChatGPT no ejecutó las pruebas, no abrió Godot y no midió rendimiento.

### 2.4 Captura visual del PO (2026-12-17)

La captura muestra el parche de una chimenea hidrotermal, la célula, los recursos y varios puntos verdosos pequeños que parecen corresponder a los microbios. En esta única imagen:

- Los microbios se distinguen como puntos, pero su tamaño y contraste hacen que no se identifiquen inmediatamente como organismos separados.
- El MultiMesh es una buena decisión para limitar llamadas de dibujo, pero la legibilidad necesita una comprobación en movimiento y en el teléfono.
- La escena conserva una presentación muy de prototipo: formas geométricas, recursos poligonales y HUD funcional. No representa todavía la dirección artesanal de papel, cartón, plastilina y stop motion.

La captura no demuestra rendimiento, reacción correcta ni calidad visual durante el juego; solo sirve como referencia de apariencia en un instante.

### 2.5 Recomendación para E010p

Mantener el microbio como experimento funcional acotado, con estas condiciones de cierre documental:

1. Alinear la palabra «deriva» con lo que hace el código.
2. Definir la garantía de determinismo: inicialización por semilla y, para trayectorias, mismo paso temporal; o proponer paso fijo.
3. Añadir prueba de cruce del pulso con paso grande y en límites periódicos.
4. Resolver el parámetro `velocidad_pulso` no utilizado.
5. Regenerar la caché/importación de clases y repetir las suites.
6. Mantener explícito que Moto G54, PC real y validación visual por el PO están pendientes.
7. No añadir firma sonora por individuo todavía; primero se define la identidad sonora general.

## 3. Ciencia del microbio: qué puede afirmarse

### 3.1 Mecanorrecepción no equivale a «oír y huir»

La revisión de de la Viuda, Buceta y Grobas (2025) sintetiza que las bacterias pueden experimentar estímulos físicos, incluidos fuerzas mecánicas, temperatura, luz, campos y vibraciones acústicas; también describe respuestas mecánicas mediante pili, flagelos, membrana y canales mecanosensibles.

Eso respalda que el ambiente físico pueda influir en un microorganismo. No demuestra que todos los microbios tengan un sentido acústico universal, que calculen la dirección de una fuente, ni que huyan de ella con una regla espacial como la del juego.

Clasificación para Ecos del Cosmos:

- Percepción/respuesta a tensión mecánica o perturbación de membrana: **[R]** en determinados organismos y mecanismos conocidos.
- Un microbio genérico que se contrae al paso de una onda: **[X]** como simplificación de juego inspirada en mecanosensibilidad.
- Que determine la posición de origen y se aleje deliberadamente de ella: **[X]**; no presentarlo como capacidad universal ni como reproducción fiel de un organismo real.
- Que el Eco tenga intencionalidad o sea una señal cósmica que convoca la vida: **[F]**, identidad narrativa del proyecto.

### 3.2 La hija y la quimiotaxis

La quimiotaxis ofrece una inspiración adecuada para la hija de E011. Bacterias nadadoras pueden detectar cambios temporales en concentración; bacterias adheridas a superficies pueden usar estrategias espaciales distintas, como el trabajo de Wheeler, Foster y Durham (2024) sobre *Pseudomonas aeruginosa* y motilidad por pili.

Para una primera abstracción jugable:
- Buscar gradientes locales de nutrientes dentro de un radio acotado.
- Alejarse de gradientes de peligro cuando el organismo tenga capacidad sensorial para detectarlos.
- Tener costes y límites de percepción; no conocer todo el mapa.
- Actualizar la decisión a una frecuencia reducida, no necesariamente cada fotograma.
- Mantener determinismo por semilla y estado de organismo.

No es necesario usar aprendizaje automático ni una instancia de IA por célula. Una regla local y limitada es suficiente para esta etapa.

## 4. Protocélula: reconciliación con R-01 y las decisiones del PO

La decisión registrada el 16-dic es una **protocélula estilizada, inspirada en escenarios plausibles**, no una reconstrucción afirmativa de la primera célula terrestre.

R-01 sigue siendo la referencia científica principal:
- No conocemos con seguridad la identidad, metabolismo ni locomoción de los primeros sistemas vivos.
- Los modelos experimentales de protocélulas no demuestran el camino histórico exacto.
- Crecimiento y división no bastan para evolución darwiniana: se necesita variación heredable y éxito reproductivo diferencial.
- LUCA no significa primera vida.
- Fagocitosis, cilios, flagelos y seudópodos son mecanismos reales de determinados organismos actuales, pero no rasgos demostrados de una protocélula primordial.

### 4.1 Inconsistencias que se deben armonizar antes de cerrar E010/E011

En `DISENO_PROTOCELULA.md` aún aparecen contenidos que chocan con la decisión del PO:

- §4 presenta la fagocitosis como sistema existente y la vincula a una boca.
- §5 dice que hoy existen cilios y flagelo, y los presenta como mecanismos del cuerpo base.
- §7 marca flagelo, cilios y boca como partes disponibles y presenta un «fotorreceptor» que detecta luz y obtiene energía.
- §8 mantiene el sistema de «3 adaptaciones» compradas con ADN.
- §13 mezcla «primeras células fueron acuáticas y heterótrofas o quimiolitótrofas» con «establecido», aunque R-01 explica que los metabolismos de las primeras formas de vida son desconocidos.

La decisión del PO posterior prevalece para el diseño futuro: esos mecanismos no están disponibles automáticamente al inicio. Deben aparecer mediante evolución del linaje y cumplir requisitos. No se deben borrar sin revisar qué funciones actuales dependen de ellos.

### 4.2 Propuesta de progresión correcta

Al inicio, el organismo puede tener:
- Compartimento delimitado por membrana.
- Intercambio con el medio y absorción simple.
- Administración abstracta de recursos y energía.
- Respuesta básica a gradientes ambientales.
- Crecimiento, división y variación heredable simplificada.

No debe empezar automáticamente con:
- Fagocitosis e ingestión de partículas grandes.
- Seudópodos.
- Cilios o flagelos.
- Quimiorreceptores complejos.
- Un aparato fotosintético funcional por detectar luz.

Distinguir:
- **Percepción de luz**: detectarla o responder a ella.
- **Fototrofia**: aprovechar energía lumínica mediante maquinaria adecuada.
- **Absorción de moléculas disueltas**: mecanismo de entrada; por sí solo no demuestra qué fuente de carbono o energía utiliza.

### 4.3 HUD y lenguaje

La captura del PO muestra «Heterótrofo (absorbe moléculas del medio)». La decisión del PO del 16-dic pide etiquetas sencillas en la experiencia y términos científicos en las fichas.

Propuesta:
- En HUD: «Absorbe moléculas disueltas» o la descripción de la acción efectivamente implementada.
- En ficha: explicar «osmotrofia» si el mecanismo y la sustancia absorbida lo justifican.
- No utilizar «heterótrofo» como sinónimo automático de cualquier absorción; el término describe el uso de carbono orgánico, no solo el paso físico de absorción.

## 5. Hábitats: clasificación recomendada para mantener coherencia

Los cinco hábitats pueden conservarse como escenarios jugables distintos. La familia planetaria no debe determinar de forma rígida un único hábitat: R-02 recomienda candidatos basados en las condiciones y selección reproducible mediante semilla.

| Hábitat | Base física | Papel en el origen de la vida | Clasificación de diseño |
|---|---|---|---|
| Fumarola hidrotermal | Sistemas hidrotermales submarinos reales, con gradientes y química variables | Hipótesis importante, debatida y no demostrada | [R] sistema físico; [H] origen de vida |
| Poza termal volcánica | Aguas termales y ciclos de humectación/secado en ciertos entornos | Hipótesis con apoyo experimental en escenarios específicos | [R] entorno; [H] relevancia prebiótica |
| Océano bajo el hielo | Océanos internos plausibles en determinados mundos helados, con fuentes de energía requeridas | Habitabilidad y origen de vida son preguntas abiertas | [R/P] posibilidad física según mundo; [H] origen de vida |
| Poza de marea | Charcas costeras intermareales y ciclos de exposición reales | Papel prebiótico hipotético | [R] fenómeno; [H] origen; luna→marea es [X] si se usa como heurística |
| Gotas atmosféricas | Gotas y aerosoles líquidos suspendidos pueden existir | Aerosoles como reactores químicos prebióticos son una propuesta; origen de la vida allí no está demostrado | [R] fenómeno físico; [H] reactor; [X]/[F] hábitat jugable con vida |

La asignación «rocoso con lunas = poza de marea» no es una ley. La presencia de una luna no garantiza por sí sola charcas adecuadas; influyen órbita, distancia, masa, rotación, océanos y costas.

Las gotas atmosféricas se conservan por decisión del PO como hábitat infrecuente y diferente. No deben aparecer en todos los planetas ni presentarse como el origen demostrado de la vida.

## 6. Herencia y linaje: separación de datos necesaria

La futura estructura debe distinguir al menos:

- `organismo_id`: identidad única del individuo.
- `linaje_id`: línea genealógica o rama de descendencia.
- `padre_id`: progenitor inmediato.
- `generacion`: profundidad generacional dentro de la línea usada por el juego.
- `rasgos_heredados`: valores o capacidades transmitidas.
- `variaciones`: diferencias registradas en el nacimiento.
- `hitos`: nacimiento, división, muerte, supervivencia, dormancia y otros eventos.
- `especie_id`: clasificación taxonómica que no debe confundirse con el identificador genealógico. Su criterio de asignación puede posponerse.

Para reproducibilidad:
- La misma semilla y versión del generador deben proporcionar la misma configuración inicial.
- Los identificadores de descendencia deberían derivarse de una clave estable (semilla del mundo, identificador del progenitor y contador local de nacimientos, o mecanismo equivalente).
- Los contadores necesarios se guardan; no se debe depender de que el orden accidental de fotogramas o llamadas aleatorias se repita.
- El guardado debe conservar los identificadores una vez asignados y tener migración probada.

No se necesita un árbol filogenético completo en ORIGIN 001. Es suficiente preparar parentesco inmediato, rasgos y acontecimientos para no tener que reconstruirlos más tarde.

## 7. Muerte y dormancia: regla científica antes de la regla de juego

La dormancia es una reducción o reorganización reversible de la actividad biológica en una unidad que sigue siendo viable; no es una resurrección tras la muerte irreversible.

Por tanto:
- Si sobrevive un descendiente o una forma viable que ya estaba en dormancia, el linaje no se ha extinguido.
- Si todas las unidades viables murieron y no quedó descendencia, no debe explicarse el reinicio como dormancia.
- Una protección excepcional para evitar perder una partida puede existir como concesión [F], claramente separada de la biología.
- No se debe atribuir una espora bacteriana o un mecanismo moderno a la protocélula inicial sin justificar su aparición evolutiva.

La propuesta revisada de R0–R6 se registra en un documento independiente y sigue pendiente de aprobación del PO.

## 8. Recomendaciones que bloquean el cierre documental, no necesariamente el prototipo

| Asunto | Recomendación | Estado |
|---|---|---|
| Deriva del microbio | Aplicar corriente o corregir el texto para describir deriva aleatoria | Revisión de Claude |
| Determinismo | Definir garantía por semilla + paso temporal; paso fijo si se exige igualdad entre dispositivos | Por decidir técnicamente |
| Detección de onda | Probar cruce del frente con delta grande | Prueba adicional sugerida |
| Microbio y ciencia | [R] mecanosensibilidad; [X] dirección de escape | Aceptar con etiqueta |
| Protocélula | Aplicar la decisión del PO a los catálogos y al HUD sin quitar dependencias a ciegas | Antes de cerrar E010/E011 |
| Hábitats | Clasificación física/hipótesis/extrapolación/ficción y selección por candidatos | Documentado; pendiente armonizar archivos de diseño |
| Linaje | IDs separados, herencia de rasgos, eventos; no confundir ADN-recurso con genoma | Base conceptual documentada |
| Muerte | Dormancia solo con unidad viable preexistente; recuperación [F] separada | R0–R6 v2 pendiente de PO |

## 9. Consultas y fuentes

Consultas realizadas el 2026-12-17:
1. `bacterial mechanosensing mechanosensitive channels environmental mechanical stimuli review microorganism 2024 2025`
2. `bacterial chemotaxis gradient sensing run and tumble review 2024 microbe`
3. `microbial dormancy spores cyst survival revival distinction cell death review 2024`
4. `hydrothermal vent origin of life hypotheses uncertainty protocell early evolution review`

Fuentes:
1. **de la Viuda, V.; Buceta, J.; Grobas, I. (2025).** “Physical communication pathways in bacteria: an extra layer to quorum sensing.” *Biophysical Reviews* 17, 667–685. DOI: https://doi.org/10.1007/s12551-025-01290-1. Revisión sobre estímulos físicos, mecanosensibilidad y señales; no demuestra el comportamiento exacto del microbio de Ecos del Cosmos.
2. **Wheeler, J. H. R.; Foster, K. R.; Durham, W. M. (2024).** “Individual bacterial cells can use spatial sensing of chemical gradients to direct chemotaxis on surfaces.” *Nature Microbiology* 9, 2308–2322. DOI: https://doi.org/10.1038/s41564-024-01729-3. Estudia un mecanismo de quimiotaxis de bacterias adheridas a superficies; no debe universalizarse a todos los organismos.
3. **McDonald, M. D. et al. (2024).** “What is microbial dormancy?” *Trends in Microbiology* 32(2), 142–150. DOI: https://doi.org/10.1016/j.tim.2023.08.006. Marco conceptual de dormancia microbiana.
4. **Youk, H. (2026).** “Dry versus wet dormancy: suspended lives of Bacillus subtilis versus Saccharomyces cerevisiae spores.” *mSystems* 11(6). DOI: https://doi.org/10.1128/msystems.00494-25. Comparación de estrategias de dormancia en esporas; no equivale a «revivir» una célula muerta.
5. **Cinquemani, S. M.; Lutz, R. A. (2026).** “Deep-Sea Hydrothermal Vent and Impact-Generated Hydrothermal Vent Systems: Insights into the Origin of Life.” *Journal of Marine Science and Engineering* 14(5), 486. DOI: https://doi.org/10.3390/jmse14050486. Revisión de hipótesis hidrotermales; la existencia de sistemas no demuestra que fueran el origen de la vida.
6. **Deamer, D. (2024).** “Perspective: Protocells and the Path to Minimal Life.” *Journal of Molecular Evolution* 92, 530–538. DOI: https://doi.org/10.1007/s00239-024-10197-6. Protocélulas experimentales y límites de la reconstrucción histórica.
7. **Moody, E. R. R. et al. (2024).** “The nature of the last universal common ancestor and its impact on the early Earth system.” *Nature Ecology & Evolution*. DOI: https://doi.org/10.1038/s41559-024-02461-1. Reconstrucción de LUCA; inferencias, no observación directa.
8. **Rodriguez, L. E. et al. (2024).** “Chapter 4: A Geological and Chemical Context for the Origins of Life on Early Earth.” *Astrobiology*. DOI: https://doi.org/10.1089/ast.2021.0139. Contexto geológico y químico de escenarios prebióticos.
9. **Tutolo, B. M. (2026).** “Rethinking the origin of life at seafloor hydrothermal vents.” *PNAS* 123(36), e2613108123. DOI: https://doi.org/10.1073/pnas.2613108123. Revisión crítica reciente de hipótesis de respiraderos alcalinos.

## 10. Limitaciones y estado

- Se leyeron los informes de ChatGPT R-01/R-02 y los documentos de diseño enumerados al inicio.
- Se revisaron estáticamente `microbios.gd`, el uso desde `sim_celula.gd` y el bucle `_process(delta)` de `escena_celula.gd` dentro del ZIP proporcionado.
- Se examinó visualmente una captura proporcionada por el PO.
- No se ejecutó Godot ni la suite de Claude.
- No se probó un PC físico ni el Motorola Moto G54.
- No se escuchó subjetivamente el audio de la Build #8.
- No se modificó ningún archivo de `juego/`.
- No se aprobó la integración del PR #31.

**Conclusión:** E010p aporta una primera respuesta visible del mundo al pulso. Para convertirlo en una base fiable, hay que alinear su descripción con el código, definir el nivel real de determinismo, probar los límites temporales y mantener clara la separación entre mecanosensibilidad conocida y la licencia jugable de huir del origen de la onda.
