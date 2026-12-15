# ORIGIN 001 — Actualización complementaria 005B
## Criterios científicos para protocélulas, nutrición, evolución, atmósferas y catástrofes

**Estado:** propuesta científica y de diseño para revisión del Product Owner (PO) y Claude.  
**Origen de decisiones:** respuestas del PO posteriores al PR #9.  
**Clasificación:** [R] hecho establecido; [H] hipótesis/modelo científico; [X] extrapolación plausible o regla de diseño apoyada parcialmente en ciencia; [F] ficción deliberada.  
**Regla:** una mecánica de juego no se convierte en hecho científico por aparecer en este documento. Las decisiones del PO autorizan desarrollar propuestas; no equivalen a implementación ni a prueba.

---

## 1. Decisiones del PO incorporadas

1. Se acepta separar los cilios eucariotas de los sistemas de locomoción procariotas.
2. El diseño puede incluir fagocitosis y seudópodos, pero su aparición debe respetar la historia evolutiva y la organización celular. No se exige que una protocélula terrestre ya posea el sistema eucariota moderno.
3. La atmósfera anóxica se acepta como referencia inicial para mundos prebióticos inspirados en la Tierra, no como condición universal de todos los planetas.
4. Se permite experimentar con cambios atmosféricos/ecológicos y catástrofes durante la evolución, sin convertirlos todavía en implementación aprobada.
5. El juego podrá tener estrategias carnívoras, herbívoras, omnívoras y combinaciones, distinguiendo la terminología ecológica real de las categorías simplificadas de interfaz.
6. Se contempla que algunos planetas tengan física y química extraordinarias. La ficción debe declarar sus reglas y mantener coherencia interna.

## 2. R-01 — Locomoción, seudópodos y fagocitosis

### 2.1 Sistemas que deben mantenerse separados

| Sistema | Contexto biológico | Clasificación |
|---|---|---|
| Flagelo bacteriano rotatorio | Bacterias | [R] |
| Archaellum/archaella | Arqueas; mecanismo distinto del flagelo bacteriano | [R] |
| Cilios eucariotas | Eucariotas; movimiento mediante batido coordinado y maquinaria molecular propia | [R] |
| Seudópodos | Protrusiones celulares dependientes del citoesqueleto, típicas de células eucariotas ameboides | [R] |
| Pili y motilidad por pili | Bacterias y algunas arqueas; adhesión, retracción y otras funciones según el sistema | [R] |
| Deslizamiento y otras motilidades sin apéndices clásicos | Diversos procariotas y algunos eucariotas | [R] |

No se deben representar como variantes intercambiables de una misma pieza. Los flagelos bacterianos, las archaella y los cilios eucariotas tienen arquitecturas, motores y mecanismos diferentes. La similitud funcional (mover una célula) no significa que sean la misma estructura ni que formen una secuencia evolutiva lineal.

### 2.2 ¿Puede existir fagocitosis antes de una célula eucariota plenamente moderna?

La respuesta debe expresarse con matices:

- [R] La fagocitosis moderna es un proceso celular complejo asociado a la organización eucariota: remodelación del citoesqueleto de actina, membrana y maquinaria de tráfico intracelular.
- [R] Las arqueas poseen proteínas relacionadas con actina y otros componentes celulares que ayudan a investigar posibles antecedentes evolutivos.
- [H] Se ha propuesto que un hospedador arqueano ancestral pudo formar protrusiones o realizar formas primitivas de envoltura/engullimiento que facilitaran interacciones con bacterias durante la eucariogénesis. No equivale a demostrar que las protocélulas terrestres primitivas practicaran fagocitosis moderna.
- [H] El origen y la secuencia de aparición de la fagocitosis y de la célula eucariota siguen siendo temas de investigación.

**Recomendación de diseño:** dividir la capacidad en etapas, sin prohibir la experimentación del jugador:

1. **Captura superficial [R/X]:** adhesión de partículas, moléculas o presas pequeñas a la membrana. No se etiqueta como fagocitosis.
2. **Protrusión deformable [X]:** extensión local de membrana/cuerpo para explorar, rodear o sujetarse. Se presenta como precursor ficticio inspirado en procesos celulares, no como seudópodo eucariota plenamente funcional.
3. **Englobamiento rudimentario [H/X]:** una célula avanzada puede envolver material en una vesícula simple. En la historia terrestre se presenta como hipótesis de transición, no como hecho demostrado para las primeras protocélulas.
4. **Fagocitosis eucariota [R]:** capacidad avanzada cuando el linaje ya dispone de organización eucariota compatible.
5. **Variantes alienígenas [F]:** engullimiento por mecanismos no terrestres, con reglas bioquímicas explícitas.

Los seudópodos auténticos y los cilios eucariotas no deben ser simples mejoras cosméticas de una célula procariota. Pueden ser desbloqueos de una rama evolutiva posterior o capacidades de organismos alienígenas [F].

**Impacto en código:** cuando Claude/PO autoricen una tarea concreta, revisar únicamente los archivos que se liberen de `juego/scripts/etapas/celula/**` y `juego/datos/locomocion.json`, `partes.json`. Esos archivos permanecen reservados según el relevo de Claude. No se modifican en esta entrega.

## 3. Alimentación y diversidad metabólica

### 3.1 No reducir toda la nutrición a carnívoro/herbívoro

Las palabras carnívoro, herbívoro y omnívoro son intuitivas y útiles para el jugador, pero la microbiología también clasifica organismos por la fuente de energía, electrones y carbono. Estas categorías no son equivalentes.

| Estrategia de juego | Base biológica | Clasificación |
|---|---|---|
| Carnívora / depredadora | Obtiene nutrientes de otros organismos o células | [R] |
| Herbívora / consumidora de productores | Consume biomasa de algas, organismos fotosintéticos o equivalentes; «herbívoro» no es adecuado para toda etapa microscópica | [R/X] |
| Omnívora | Consume distintos tipos de alimento orgánico | [R] |
| Detritívora / saprótrofa | Aprovecha materia orgánica muerta o compuestos liberados al ambiente; absorción externa y digestión varían entre grupos | [R] |
| Parásita | Obtiene recursos de un hospedador y perjudica su aptitud | [R] |
| Fotótrofa | Usa luz como fuente de energía | [R] |
| Quimiolitótrofa | Obtiene energía/electrones de sustancias inorgánicas | [R] |
| Autótrofa | Fija carbono inorgánico, por ejemplo CO₂, para fabricar materia orgánica | [R] |
| Heterótrofa | Obtiene carbono de compuestos orgánicos | [R] |
| Mixótrofa | Combina estrategias, por ejemplo fotosíntesis y consumo de materia orgánica | [R] |

**Importante:** «carnívoro + herbívoro + fotótrofo» no es una sola categoría científica. Puede describirse como un organismo mixótrofo con alimentación heterótrofa flexible y fototrofía, si su bioquímica lo permite.

### 3.2 Híbridos de estrategias

La idea del PO sí tiene un equivalente real parcial: la **mixotrofía**. Hay microorganismos que combinan fotosíntesis con ingestión/consumo de otros organismos o materia orgánica. Por tanto, no es necesario etiquetar toda combinación como ciencia ficción.

Propuesta:

- [R] Mixotrofía: combinación de estrategias nutricionales que existe en microorganismos actuales.
- [X] Organismos de juego que cambian entre varias fuentes de energía/carbono dependiendo del hábitat.
- [X] Linajes con depredación, absorción de nutrientes disueltos y fototrofía, sujetos a costes y límites metabólicos.
- [F] Un organismo que integre de forma casi universal todas las estrategias, use fuentes incompatibles en la biología terrestre o cambie instantáneamente de metabolismo.

Un organismo generalista no debe ser automáticamente superior. La especialización puede ser más eficiente en un nicho; la flexibilidad puede requerir más maquinaria, regulación, espacio celular o energía de mantenimiento. Es una oportunidad para crear decisiones reales, no una escala donde «más habilidades = mejor organismo».

### 3.3 Etapas y organismos productores

En el origen de la vida no debe haber plantas terrestres ni bosques. Para las etapas tempranas se proponen:

- [R] comunidades microbianas, bacterias y arqueas en etapas posteriores;
- [R] organismos fotótrofos microbianos y, mucho más adelante en la historia terrestre, cianobacterias oxigénicas;
- [H] redes metabólicas y comunidades prebióticas anteriores a las células modernas;
- [X] tapetes microbianos y biopelículas como ecosistemas jugables cuando la etapa y el contexto lo permitan;
- [F] plantas alienígenas tempranas si el planeta posee una bioquímica y una historia evolutiva ficticias que lo justifiquen.

Las plantas, algas complejas, hongos y animales deben incorporarse en escalas evolutivas compatibles, no como vecinos de una protocélula terrestre.

**Impacto en código:** propuesta futura para datos de especies, metabolismo y alimento. No editar `juego/datos/**` ni `juego/scripts/etapas/celula/**` mientras estén reservados.

## 4. Cómo se produce la adaptación y qué recursos debería costar

### 4.1 La evolución real no es una compra individual de ADN

[R] La evolución poblacional requiere variación heredable y cambios en la frecuencia de variantes a través de generaciones. Entre sus mecanismos están mutación, selección natural, deriva genética y flujo génico. En microbios también es importante la transferencia horizontal de genes.

Una célula no desarrolla una adaptación compleja simplemente porque la necesita. La presión ambiental favorece variantes heredables que ya aparecen por procesos de variación; las poblaciones cambian a través de generaciones.

### 4.2 Traducción jugable recomendada

Para conservar el control y la progresión tipo *Spore*, propongo separar cuatro conceptos:

1. **Información heredable (ADN o equivalente) [R/X]:** representa el repertorio de instrucciones heredables y permite desbloquear/seleccionar rasgos en la interfaz. En etapas anteriores a ADN moderno, la interfaz puede llamarlo «información heredable» o «código primitivo».
2. **Energía metabólica [R]:** necesaria para construir, mantener y operar estructuras. Una adaptación no debería ser gratuita en mantenimiento.
3. **Materia prima [R]:** carbono, hidrógeno, oxígeno, nitrógeno, fósforo y azufre (CHNOPS), además de elementos traza como hierro, níquel, molibdeno u otros según la bioquímica. No todos los organismos necesitan todos en la misma proporción.
4. **Tiempo y generaciones [R/X]:** la adaptación poblacional requiere reproducción, herencia y selección. El juego puede comprimir el tiempo, pero debe declararlo como concesión.

**Propuesta de coste de adaptación:**

- ADN/información heredable: desbloqueo y complejidad del rasgo.
- Energía: coste de síntesis y mantenimiento.
- Materia prima: componentes necesarios para fabricar membranas, proteínas, pigmentos, estructuras y reservas.
- Tiempo/linaje: maduración, división y fijación de la adaptación.
- Coste ecológico: una mejora puede reducir velocidad, absorción, reproducción o eficiencia en otro ambiente.

No recomiendo que cada adaptación cueste únicamente ADN. El ADN no es combustible ni materia universal para construir la célula. Una interfaz simplificada puede convertir recursos en puntos de diseño, pero el modelo subyacente debería mantener esas distinciones.

### 4.3 Variación, selección y transferencia

- [R] Mutaciones: fuente de variantes nuevas; pueden ser beneficiosas, neutras o perjudiciales.
- [R] Selección natural: cambia la frecuencia de rasgos heredables según supervivencia y reproducción.
- [R] Deriva genética: cambios aleatorios, especialmente importantes en poblaciones pequeñas.
- [R] Flujo génico: movimiento de variantes entre poblaciones.
- [R] Transferencia horizontal de genes: intercambio genético entre microorganismos; puede facilitar adaptación, pero no todo intercambio es beneficioso.
- [X] Menú de evolución del jugador: elegir entre opciones surgidas del historial de presiones y de variaciones disponibles.
- [F] Comprar instantáneamente una estructura sin proceso, coste o herencia, si se decide conservarlo como concesión de jugabilidad.

**Recomendación:** mantener la selección directa del jugador como una capa de agencia inspirada en *Spore*, pero narrarla como selección de una variante del linaje, no como una célula que decide mutar a voluntad.

## 5. Catástrofes y cambios ambientales durante la evolución

El PO propone sucesos que puedan matar a la célula si no tiene tolerancia o adaptación. Recomiendo incorporarlos como sistema experimental por fases, no como daño aleatorio sin explicación.

### 5.1 Variables ambientales que pueden cambiar

- temperatura y velocidad de cambio térmico;
- presión;
- salinidad y estrés osmótico;
- pH;
- disponibilidad de agua y desecación;
- radiación UV e ionizante;
- composición atmosférica y gases disueltos;
- disponibilidad de nutrientes y aceptores/donadores de electrones;
- corrientes, turbulencia y sedimentación;
- toxicidad por metales o compuestos reactivos;
- ciclos de luz/oscuridad y mareas;
- impactos, vulcanismo, cambios orbitales o actividad estelar, si el planeta los admite.

[R] Los cambios de temperatura pueden alterar membranas, proteínas, enzimas, metabolismo y relaciones ecológicas. [R] La tolerancia depende del organismo: no existe una sola «resistencia al calor» universal.

### 5.2 Eventos propuestos

| Evento | Descripción | Consecuencias posibles | Clasificación |
|---|---|---|---|
| Pulso hidrotermal | Flujo local más caliente y químicamente distinto | Estrés térmico, cambio de pH, alteración de gradientes | [R/X] |
| Enfriamiento brusco | Entrada de agua fría, sombra, cambio climático local | Metabolismo lento, membrana menos funcional o congelación según condiciones | [R/X] |
| Cambio de salinidad | Evaporación, lluvia o mezcla de masas de agua | Entrada/salida de agua, cambio de volumen e integridad | [R] |
| Desecación | El hábitat pierde agua | Concentración de solutos y daño por pérdida de agua | [R] |
| Acidificación/alcalinización | Cambio de pH por geología o química ambiental | Estrés de membrana y enzimas | [R/X] |
| Radiación intensa | Aumento de UV o radiación de la estrella | Daño molecular; selección de protección/reparación | [R/X] |
| Anoxia/oxigenación local | Cambia el estado redox del entorno | Algunas rutas metabólicas se vuelven posibles y otras peligrosas | [R] |
| Erupción o colapso geológico | Alteración física del hábitat | Enterramiento, calor, sustancias nuevas, destrucción del nicho | [R/X] |
| Impacto de objeto | Evento raro de escala regional o planetaria | Onda, calor, polvo, oscuridad temporal y cambio ecológico | [R/X] |
| Tormenta eléctrica extraordinaria | Descargas y química atmosférica intensa | Daño local y pulsos de compuestos | [R/X] |
| Catástrofe del Eco | Fenómeno propio del universo del juego | Cambios físicos o biológicos no terrestres | [F] |

### 5.3 El agua que hierve

La idea es válida como peligro, pero no debe tratarse como «el agua siempre hierve a 100 °C». [R] El punto de ebullición depende de la presión. A mayor presión, el agua líquida puede mantenerse a temperaturas superiores; a menor presión, puede hervir a temperaturas inferiores. En ambientes hidrotermales profundos, la presión modifica mucho el comportamiento del agua.

Propuesta jugable:

- El agua puede calentarse hasta un rango peligroso antes de hervir.
- El evento afecta primero una región, pluma o grieta, no necesariamente todo el océano.
- La célula recibe avisos sensoriales o ambientales si tiene sensores adecuados.
- Una membrana tolerante al calor, proteínas estables, reparación y mecanismos de protección aumentan la supervivencia, pero tienen costes.
- Si el límite se supera, la célula puede perder integridad y morir; las poblaciones cercanas pueden sobrevivir y recolonizar.

No todas las catástrofes deben poder superarse con una adaptación. Algunas deben ser letales para cualquier organismo de ese linaje, lo que hace que la ubicación, la migración, la latencia o la reproducción sean estrategias válidas.

### 5.4 Reglas de justicia y legibilidad

[X] Para que el peligro sea desafiante y no arbitrario:

1. La mayoría de eventos deben mostrar señales previas: cambios de color, corrientes, temperatura, química, sonido o comportamiento de partículas.
2. El jugador debe poder escapar, buscar refugio, entrar en latencia o prepararse si su organismo lo permite.
3. La severidad depende de la distancia al epicentro y de la duración.
4. Los eventos raros pueden sorprender, pero no deben borrar una partida sin una causa entendible.
5. La adaptación protege dentro de límites; no concede inmunidad universal.
6. La muerte puede dejar descendientes, esporas, quistes o linajes supervivientes si la biología del organismo lo permite.

**Impacto en código:** una futura propuesta de eventos requeriría datos ambientales y sistemas de simulación celular. Los archivos `juego/scripts/etapas/celula/**`, `juego/datos/habitats.json` y `partes.json` siguen reservados. Esta entrega no los modifica.

## 6. Planetas con física y química extraordinarias

El PO establece que no todos los planetas deben ser iguales y que algunos pueden tener leyes físicas/científicas inventadas. Se acepta como pilar de ficción, con una distinción necesaria:

- [R] En nuestro universo, las leyes físicas conocidas y las constantes fundamentales describen el comportamiento observado de la materia y la energía.
- [X] Un planeta puede tener condiciones ambientales radicalmente distintas sin cambiar esas leyes: gravedad, presión, composición, radiación, océanos, solventes, química y energía disponible pueden variar.
- [H] En física se investigan modelos en los que ciertas constantes podrían variar en espacio o tiempo, pero no es una licencia para asumir que cualquier cambio es viable.
- [F] Planetas donde las constantes fundamentales, causalidad, química o propiedades de la materia funcionan de forma distinta.

**Recomendación de diseño:** crear «paquetes de reglas del mundo» con tres niveles:

1. **Mundo físico conocido [R]:** parámetros planetarios diferentes bajo física terrestre.
2. **Mundo especulativo [X]:** química alternativa, solventes no acuosos, bioquímica no conocida, ciclos energéticos exóticos; cada hipótesis debe tener límites.
3. **Mundo extraordinario [F]:** una o varias leyes inventadas, descritas en un documento propio: qué cambia, qué efectos tiene, qué no puede hacer y qué consecuencias produce para la vida.

No conviene generar «leyes aleatorias» sin relación entre sí. Si cambia la gravedad, la presión o el solvente, el generador debe propagar esas condiciones a la atmósfera, geología, organismos y peligros. Si cambia una constante fundamental, puede dejar de existir la química conocida; eso debe ser una decisión deliberada de ciencia ficción, no un simple modificador de dificultad.

## 7. Relación con los cinco hábitats de ORIGIN 001

Los cinco hábitats terrestres de referencia deben conservar sus identidades y funcionar como laboratorios de evolución distintos:

- **Fumarola hidrotermal:** gradientes químicos, temperatura y pH; no toda la zona tiene la misma temperatura.
- **Poza termal volcánica:** ciclos térmicos y, según su geología, cambios químicos.
- **Océano bajo el hielo:** frío, oscuridad, presión y recursos limitados; una fuente hidrotermal local es posible, no obligatoria.
- **Poza de marea:** ciclos de inmersión, evaporación, salinidad, luz y UV.
- **Gotas en atmósfera tormentosa:** [H] hipótesis minoritaria como escenario de origen; para ORIGIN 001 debe etiquetarse además como [F] si se convierte en un hábitat plenamente jugable con rayos que alimentan directamente a protocélulas.

Las condiciones de cada hábitat deben afectar los mismos sistemas generales de membrana, metabolismo, energía, estrés, movimiento y reproducción. No deben convertirse en cinco minijuegos sin relación.

## 8. Recomendación de alcance para ORIGIN 001

**Propuesta, no aprobación de implementación:**

- Mantener la etapa inicial como protocélula sencilla, sin dar por sentadas estructuras eucariotas.
- Incluir diversidad metabólica en forma progresiva: heterotrofía, quimiotrofía y, cuando la historia del linaje lo permita, fototrofía y mixotrofía.
- Introducir presión ambiental, variación heredable, reproducción y selección como núcleo de la evolución.
- Probar catástrofes locales de temperatura, salinidad, pH y desecación antes de eventos planetarios extremos.
- Hacer que el jugador pueda morir por falta de adaptación, pero ofrecer señales, rutas de escape y continuidad del linaje cuando existan descendientes.
- Dejar la eucariogénesis, fagocitosis compleja, cilios eucariotas y seudópodos completos para una etapa evolutiva posterior, salvo que se diseñe explícitamente una rama alienígena [F].
- No introducir plantas terrestres en el origen microbiano terrestre. Usar productores microbianos y comunidades microbianas.

## 9. Decisiones todavía abiertas al PO

Las decisiones de R-01 y R-02 se consideran respondidas por el PO. Quedan por confirmar únicamente estos criterios de diseño:

1. ¿La progresión nutricional se muestra desde el principio con nombres científicos (fotótrofo, quimiolitótrofo, mixótrofo) o se presenta primero con etiquetas sencillas y una ficha científica ampliada?
2. ¿La muerte del organismo debe ser definitiva cuando no hay descendencia, o siempre debe existir una posibilidad limitada de reiniciar el linaje?
3. ¿Los planetas con leyes físicas inventadas deben ser extremadamente raros y narrativamente especiales, o una categoría normal de exploración?

No se bloquea la documentación posterior por estas preguntas.

## 10. Impacto en código y coordinación

Esta actualización solo añade documentación. No toca código ni documentos compartidos.

Archivos que podrían verse afectados en una futura tarea, **solo después de liberación escrita y lista exacta de archivos**:

- `juego/scripts/etapas/celula/**`
- `juego/datos/habitats.json`
- `juego/datos/locomocion.json`
- `juego/datos/partes.json`
- `juego/datos/escalas.json`
- `juego/scripts/ciencia/**`

**Estado de implementación:** no implementado por esta entrega.  
**Estado de pruebas:** no ejecutadas por ChatGPT; no se afirma que nada esté probado. Claude deberá traducir las decisiones aprobadas a datos, código y pruebas cuando corresponda. El PO mantiene la validación visual y de dispositivo.

---

## 11. Fuentes consultadas

1. Yutin, N. et al. (2009). *The origins of phagocytosis and eukaryogenesis*. [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC2651865/). Discute la maquinaria de actina, posibles protrusiones ancestrales y la evolución de la fagocitosis moderna.
2. *Origins of eukaryotic excitability* (2021). [PMC](https://pmc.ncbi.nlm.nih.gov/articles/PMC7935092/). Revisa cilios, seudópodos y diferencias con flagelos bacterianos y archaella.
3. *Propulsive nanomachines: the convergent evolution of archaella, flagella and cilia* (2020). [FEMS Microbiology Reviews](https://academic.oup.com/femsre/article/44/3/253/5800988). Revisión de los tres sistemas y sus diferencias moleculares.
4. *Methods and Measures for Investigating Microscale Motility* (2023). [Integrative and Comparative Biology](https://academic.oup.com/icb/article/63/6/1485/7202318). Tabla comparativa de motilidad microbiana.
5. OpenStax. *Microbiology, 8.1 Energy, Matter, and Enzymes*. [OpenStax](https://openstax.org/books/microbiology/pages/8-1-energy-matter-and-enzymes). Fuentes de energía, electrones y carbono; categorías metabólicas.
6. Vasse, M. & Velicer, G. J. (2026). *Predation in microbial communities: gradients of nutritive killing*. [Nature Reviews Microbiology](https://www.nature.com/articles/s41579-026-01299-7). Depredación microbiana y su influencia ecológica/evolutiva.
7. OpenStax. *Mechanisms of Evolution*. [OpenStax](https://openstax.org/books/concepts-biology/pages/11-2-mechanisms-of-evolution). Mutación, selección, deriva y flujo génico.
8. Arnold, B. J., Huang, I-T. & Hanage, W. P. (2022). *Horizontal gene transfer and adaptive evolution in bacteria*. [Nature Reviews Microbiology](https://www.nature.com/articles/s41579-021-00650-4). Transferencia horizontal y adaptación.
9. Rodriguez, L. E. et al. (2024). *A Geological and Chemical Context for the Origins of Life on Early Earth*. [Astrobiology / PubMed](https://pubmed.ncbi.nlm.nih.gov/38498817/). Geología, atmósfera, océanos, CHNOPS y escenarios de abiogénesis.
10. Vulpius, S. et al. (2026). *Formation and redox evolution of Earth’s early atmosphere and hydrosphere*. [Nature Reviews Earth & Environment](https://www.nature.com/articles/s43017-026-00803-0). Evolución redox de la atmósfera e hidrosfera terrestre.
11. OpenStax. *Chemistry, 10.4 Phase Diagrams*. [OpenStax](https://openstax.org/books/chemistry/pages/10-4-phase-diagrams). Relación entre temperatura, presión y fase del agua.
12. Peters, J. et al. (2026). *Stability and Adaptation of Proteins, Membranes and Cells to Extreme Temperature and Pressure*. [Journal of Molecular Biology](https://www.sciencedirect.com/science/article/pii/S0022283625005431). Adaptaciones celulares a temperatura y presión extremas.

**Nota de alcance de fuentes:** las revisiones científicas respaldan los principios generales; no demuestran que una protocélula concreta del juego tuviera una estructura o metabolismo determinado. Las hipótesis de origen de vida deben seguir identificadas como hipótesis.
