<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 2d71450c98a23160ec2a8edde4e442fee0117ada. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de M-01–M-04 — mecánicas biológicas frente a la ciencia y main

**Fecha:** 21-dic-2026  
**Código inspeccionado:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Documentos:** `docs/CONTENIDO_CIENTIFICO.md` (PR #1, blob `f6ebc45c0378c48730f808e02d17b04f898f10cd`), `docs/DISENO_PROTOCELULA.md`, `docs/NECESIDADES_CELULARES.md`, `docs/ORIGIN_001.md`.  
**Código:** `sim_celula.gd`, `mundo_micro.gd`, `genoma.gd`, `escena_celula.gd`, `criatura.gd`, `prueba_celula.gd`, `habitats.json`, `partes.json`.  
**Método:** revisión estática de diseño, código y pruebas; fuentes científicas dirigidas. No se ejecutó Godot ni se modificó código.

## 1. Resultado ejecutivo

Las cuatro mecánicas M-01–M-04 se conservan como propuestas de diseño. La documentación de ORIGIN 001 es relativamente honesta al enumerar lo que falta, pero el código de `main` todavía no implementa los ciclos biológicos que justificarían esas mecánicas. El prototipo tiene una simulación jugable de recolección, membrana, movimiento simplificado, división básica, pulsos y compra de partes; esto no equivale a metabolismo energético, endosimbiosis, locomoción biológica diferenciada ni evolución darwiniana.

| Mecánica | Qué plantea el PO | Estado real de main | Dictamen |
|---|---|---|---|
| M-01 Progresión energética | Químicos → fototrofia → respiración con oxígeno, en un árbol de opciones | No existe variable de energía ni conversión energética; se recogen tres bloques y se gana ADN | No implementada; la progresión debe dejar de ser una escalera universal |
| M-02 Endosimbiosis | Asimilar organismos/componentes para adquirir funciones | No existe organismo simbionte, integración celular, transferencia genética ni organelo funcional | No implementada; repetibilidad explícita como [C], no hecho biológico |
| M-03 Locomoción | Corrientes, cilios, flagelos y colonias | Deriva y dos modificadores escalares (cilios/flagelo); sin modelos de cilios, pili o pseudópodos; colonias no son locomoción | Parcial y muy abstracta; separar estructuras, linajes y etapas |
| M-04 Evolución | Cambios anatómicos, metabólicos, conductuales y de supervivencia por evolución | Compra voluntaria de partes con ADN; hijas clonadas sin autonomía; sin variación heredable, selección o elección de descendiente | No implementada como evolución poblacional |

## 2. M-01 — progresión energética: corregir el modelo conceptual antes de implementar

### 2.1 Qué dice la propuesta original
M-01 propone una progresión energética «de químicos (hidrógeno, azufre) a fotosíntesis y respiración con oxígeno». El propio documento original advierte que estos metabolismos existen, pero que el orden histórico exacto está en discusión; permite representarlos como árbol de opciones y declara que la realidad fue gradual y ramificada.

### 2.2 Corrección científica necesaria
No son tres peldaños de una misma escala:
- **Quimiolitotrofia:** obtiene energía de la oxidación de compuestos inorgánicos reducidos (por ejemplo H₂, H₂S/sulfuro, NH₃/NH₄⁺, Fe²⁺ o nitrito). Los electrones entran en rutas de transferencia electrónica y pueden contribuir a generar fuerza protón-motriz y ATP. Puede darse en condiciones aerobias o anaerobias; el aceptor de electrones varía.
- **Fototrofia:** utiliza energía luminosa mediante sistemas de captación y conversión fotoquímica. No equivale a detectar luz. Existen rutas anoxigénicas y oxigénicas; solo la fotosíntesis oxigénica que utiliza agua libera O₂.
- **Respiración aerobia:** utiliza O₂ como aceptor terminal de electrones en una cadena respiratoria. No es lo mismo que la fotosíntesis oxigénica. Existen respiraciones anaerobias con otros aceptores, además de fermentaciones.

Por tanto, un organismo puede ser fotótrofo sin producir oxígeno, y un quimiolitótrofo puede usar oxígeno o aceptores anaerobios según su metabolismo. La aparición de fotosíntesis oxigénica y el aumento global de O₂ atmosférico tampoco fueron el mismo evento (ver CC-47/48).

**Consecuencia para el diseño:** el árbol debe separar al menos tres ejes: fuente de energía/electrones, fuente de carbono y aceptor terminal de electrones. No convertir «químico → luz → oxígeno» en una secuencia obligatoria. El orden de aparición en la Tierra es una reconstrucción histórica con incertidumbres, no un árbol que cada linaje tenga que recorrer.

### 2.3 Código real de main
- `SimCelula` no declara una variable `energia`, ATP, potencial redox, donadores/aceptores de electrones ni tasa metabólica.
- `_moleculas()` detecta contacto/proximidad con tres clases de partícula (lípidos, aminoácidos, nucleótidos). Cada contacto suma una unidad a `carga[k]` y una unidad a `adn`; no hay conversión metabólica o balance energético.
- `MundoMicro.luz()` calcula una intensidad local para la poza de marea, pero la simulación no la utiliza como fuente de energía.
- `MundoMicro.riqueza()` calcula riqueza relativa junto a una fuente o por altura en la poza de marea; se usa para limitar la fracción de moléculas activas, no como gradiente de energía utilizable.
- El peligro/daño se reduce con `fotorreceptor`, pero eso es una defensa frente a UV, no fototrofia.
- `Genoma.dieta()` describe un organismo con `fotorreceptor` como «Mixótrofo (moléculas + luz)», o añade «aprovecha luz» a un fagótrofo con boca. Esa conclusión no está respaldada por las funciones que ejecuta el código: el rasgo detecta luz/reduce daño UV, pero no hay pigmento/metabolismo fotoquímico que convierta fotones en energía. Es una discrepancia funcional y científica real.
- `NECESIDADES_CELULARES.md` enumera fuentes de carbono, nitrógeno, fósforo, azufre, micronutrientes, agua y equilibrio osmótico; en main solo se recogen tres clases abstractas. La tabla es plan, no sistemas implementados.

### 2.4 Estado de diseño y pruebas
`DISENO_PROTOCELULA.md` distingue correctamente la energía de la integridad de membrana y enumera energía desde gradiente químico, luz o alimentación. También indica que actualmente solo hay un «peligro» por posición y que el vector de estrés se construirá después. El código no satisface todavía esa arquitectura energética.
`prueba_celula.gd` prueba recolección, membrana, entornos y finalización por pulsos; no prueba una economía energética, producción de ATP, fototrofia, quimiolitotrofia o respiración aerobia/anaerobia.

**Dictamen M-01:** pendiente de implementación y de una reformulación del árbol conceptual. Antes de construirlo, definir por separado donador de electrones, aceptor, fuente de carbono, fuente de energía, ruta de conservación de energía y productos/limitaciones ambientales. La palabra «fotorreceptor» no debe usarse como sinónimo de «fotopigmento fotosintético».

## 3. M-02 — endosimbiosis: mantener la concesión jugable explícita

### 3.1 Base científica
El origen de las mitocondrias por incorporación/integración de una bacteria en un linaje huésped es un evento profundo del origen de los eucariotas. La evidencia apoya un origen común de las mitocondrias de los eucariotas actuales; la secuencia exacta, la naturaleza del huésped y el proceso de internalización siguen en discusión. Los plastidios primarios tienen otro origen endosimbiótico, de una cianobacteria, y posteriormente hubo endosimbiosis secundaria/terciaria entre eucariotas.

La simbiosis microbiana es común en sentido amplio; lo raro es una transición estable a un orgánulo integrado, con reducción del genoma del simbionte, transferencia de genes al núcleo, importación de proteínas, coordinación de división y dependencia funcional. La endosimbiosis no es simplemente «comerse un organismo y desbloquear su pieza».

### 3.2 Código real de main
No se encontraron clases, datos o pruebas para:
- organismos simbiontes independientes que puedan incorporarse;
- compatibilidad huésped–simbionte o rechazo;
- transferencia de genes o modificación heredable del genoma huésped;
- pérdida de autonomía del simbionte;
- importación/expresión de proteínas o funciones metabólicas compartidas;
- organelos con función propia y efectos sistémicos;
- transición de linajes con registro de origen endosimbiótico.

La clase `Genoma` permite añadir partes morfológicas; `SimCelula` ofrece una lista `mejoras` compradas con ADN. Eso es evolución de partes por menú, no endosimbiosis. No existe una mecánica de asimilación en `escena_celula.gd`.

### 3.3 Concesión de juego y decisión pendiente
La fila M-02 original ya califica como [C] la posibilidad de hacer la asimilación repetible y elegible. Se debe conservar esa etiqueta si el juego permite repetir una transición inspirada en endosimbiosis. La concesión podría pertenecer a linajes alienígenas o a una mecánica de simbiosis general, pero no debe narrarse como reproducción habitual del evento que originó las mitocondrias en la Tierra.

**Decisión necesaria del PO antes de implementación:** aclarar si M-02 representa (a) un evento único de origen organelar en la historia del linaje, (b) simbiosis/ecología recurrente sin integración organelar, o (c) una concesión de juego en la que ciertas integraciones se pueden repetir en ramas alienígenas. Son sistemas distintos y no deberían compartir el mismo botón/etiqueta científica.

**Dictamen M-02:** no implementada; la idea se conserva como propuesta con [C] explícita para su repetibilidad. No crear «asimilación» genérica sin especificar resultado, heredabilidad, coste y relación con la historia del linaje.

## 4. M-03 — locomoción: nombres parecidos no significan máquinas equivalentes

### 4.1 Correcciones científicas
- Los flagelos bacterianos, los archaella arqueales y los cilios/flagelos eucariotas tienen arquitecturas, mecanismos y motores distintos; su similitud funcional es un ejemplo de evolución convergente, no una única pieza heredada sin cambios.
- Los cilios eucariotas suelen mover fluido mediante batido coordinado; no equivalen a una pequeña aleta que simplemente aumenta la velocidad.
- Los pili tipo IV de algunas bacterias median adhesión y motilidad por extensión/retracción («twitching») sobre superficies. No son un ancla universal que cualquier célula pueda usar en cualquier ambiente.
- Los seudópodos ameboides dependen de remodelación de membrana/citoesqueleto y son propios de células eucariotas conocidas; no deben tratarse como un apéndice universal de protocélulas tempranas.
- Una colonia es una organización de múltiples células; no es un mecanismo locomotor. Puede coordinar movimientos o generar movimiento colectivo, pero debe modelarse aparte de los apéndices.

### 4.2 Código real de main
`SimCelula.paso()` tiene un empuje base oscilante; si tiene `cilios`, fija empuje mayor y ajuste distinto; si tiene `flagelo`, fija empuje todavía mayor y otro valor de ajuste. Ambos cambian velocidad/respuesta de un vector de entrada, pero no modelan su mecanismo físico ni su coste energético.
`Genoma.preparar()` crea geometría SDF para flagelo, fotorreceptor, mecanorreceptor, cilios y espinas. El tratamiento de cilios es un pequeño `bump` visual; no hay batido de cilios ni acoplamiento hidrodinámico al fluido. El flagelo se representa con geometría y la velocidad se altera escalarmente en `SimCelula`.
No existen en `partes.json` o el sistema de juego los seudópodos, pili, quimiorreceptor, membrana reforzada o vacuola descritos en el diseño.
`MundoMicro.flujo()` crea corrientes simplificadas en el mapa, pero el modelo no aplica la reacción física de cilios/pili/seudópodos al fluido ni el coste metabólico correspondiente.

### 4.3 Estado de la documentación
`DISENO_PROTOCELULA.md` enumera deriva, seudópodos, cilios, flagelo y pili. Su tabla mezcla estructuras de distintos dominios y momentos evolutivos; es válida como vocabulario de diseño si se etiqueta por linaje/etapa y no se presenta como una progresión universal de una misma protocélula. El diseño debería describir cada locomoción como una solución evolutiva independiente con entorno, sustrato, energía, escala y limitaciones.

**Dictamen M-03:** implementación parcial y abstracta. Deriva, cilios y flagelo son nombres/rasgos presentes, pero no se ha simulado la biomecánica de estas estructuras. Pseudópodos/pili no están implementados. «Colonias» debe salir de la lista de locomoción y tener su propio eje de organización multicelular/social.

## 5. M-04 — evolución: la compra de partes no es selección natural

### 5.1 Criterio científico
La evolución biológica es cambio de rasgos heredables de poblaciones a través de generaciones. La selección natural requiere variación heredable y diferencias en supervivencia/reproducción; la respuesta individual a una necesidad ambiental no crea directamente una mutación adaptativa heredable.

El diseño del juego puede permitir que el jugador seleccione una ruta o elija entre adaptaciones, pero esa interfaz es una concesión de agencia [C]. La mecánica subyacente debería hacer que variantes se hereden, compitan/reproduzcan de modo diferente y cambien de frecuencia en un linaje/población.

### 5.2 Código real de main
- `SimCelula.adn` aumenta con cada partícula recogida; se gasta en `evolucionar()`. En código, ADN funciona como moneda de progreso, no como secuencia genética que codifica características.
- `SimCelula.evolucionar()` permite escoger cualquier parte disponible si hay ADN y la fase lo permite. No calcula las presiones sufridas, ni ofrece tres adaptaciones basadas en las dos presiones principales y una opción aleatoria (que es lo que promete el diseño).
- `SimCelula.dividir()` devuelve dos posiciones, incrementa contador y restablece carga. No crea genomas distintos ni asigna rasgos heredables.
- `escena_celula._hijas()` instancia dos nodos `Criatura` y llama `aplicar(genoma)` con el mismo diccionario genético del progenitor. No existe comportamiento autónomo: en cada cuadro las hijas se sitúan con offsets ondulantes alrededor del jugador; la matriz incluso ignora de forma explícita la posición almacenada en `sim.hijas` mediante una rama `if false`.
- No hay elección de descendiente, identidad individual, estado de salud/reproducción independiente, alimentación autónoma, reacción al peligro, continuidad de linaje ni selección de variantes.
- `SimCelula._romper()` parte los recursos por la mitad, restaura membrana y devuelve la posición al inicio; no cambia el control a una hija viva ni conserva el linaje. Tampoco registra extinción.
- No hay simulación de población con diferencias de éxito reproductivo, deriva, migración, transferencia horizontal o especiación.

### 5.3 Pruebas
`prueba_celula.gd` verifica que la célula reúne química, se divide, siente pulsos, evoluciona una parte y que las partes no se compran dos veces. También prueba efectos funcionales muy acotados (flagelo aumenta velocidad, fotorreceptor disminuye daño UV). No prueba herencia, mutación, supervivencia de descendientes, selección, cambio de frecuencias poblacionales ni elección de descendiente.

**Dictamen M-04:** no implementada como evolución poblacional. En main solo existe compra individual de rasgos con una moneda llamada ADN y dos representaciones hijas clonadas. Se debe conservar la interfaz de elección como [C] si el PO la quiere, pero la documentación no puede afirmar que la mecánica actual represente selección natural.

## 6. Matriz de diferencia entre diseño ORIGIN y main

| Sistema prometido en `DISENO_PROTOCELULA.md` / `ORIGIN_001.md` | Main | Evidencia de límite |
|---|---|---|
| Energía 0–100 y metabolismo | No | No existe variable/flujo de energía en `SimCelula` |
| Donadores/aceptores y fuentes de energía distintas | No | Luz no alimenta metabolismo; no existe química redox |
| Estrés térmico, osmótico, UV, desecación separado | No | Un valor genérico `peligro()`/membrana; no vector |
| Ciclo húmedo-seco | No | No hay nivel de agua o secado temporal |
| Mareas y día/noche acoplados a corriente/salinidad/luz | Parcial | Una componente sinusoidal de corriente y UV; no hay salinidad ni reloj día/noche |
| Metabolismo ralentizado por hielo/frío | Parcial | Reduce velocidad de nado, no tasa metabólica |
| Gotas que se encogen y lluvia molecular tras rayo | No | Solo genera eventos aleatorios de rayo |
| Digestión fagotrófica con vacuola | No | Boca aumenta radio de recogida; animación de ingestión visual, no digestión |
| 5 locomociones con costes | Parcial | Empuje base/cilios/flagelo; sin gasto energético, pseudópodos/pili ausentes |
| Partes con coste de mantenimiento y contrapartidas metabólicas | No | Solo coste de ADN; no mantenimiento por parte |
| Presiones y oferta de 3 adaptaciones | No | Compra manual de cualquier parte |
| División que genera variación heredable | No | Hijas usan el mismo genoma |
| Hijas autónomas | No | Hijas son nodos visuales en órbita |
| Elección de descendiente | No | No existe estado/control de cada hija |
| Lisis con continuidad de linaje | No | Reset a origen y media carga |
| Sintonía del Eco ligada a división/hijas | Parcial | Pulsos y contador, sin resonancia ni empuje al agua |
| Fin de etapa con 3 adaptaciones, sensor y linaje vivo | No | La fase puede completarse por química/división/pulsos, sin esos criterios |

## 7. Riesgo adicional: selector de origen e identidad biológica

La auditoría §14.88 ya detectó que el selector de main exige atmósfera `nitrogeno_oxigeno`. Esta auditoría M-01 añade que el prototipo de célula no distingue donadores, aceptores, rutas metabólicas ni historia atmosférica. La decisión sobre energía debe enlazarse con la selección del hábitat y con CC-36–48; no debe implementarse un menú de «fotosíntesis» que dependa solo de detectar luz.

Además, la actual división en dos nodos no da una base de datos de linajes que después pueda cumplir la regla de planeta virgen/global de §14.88 o las decisiones de muerte/descendencia de PR #30/#32. El registro persistente tendrá que identificar individuos, descendientes, rasgos heredables, linaje, planeta y cronología, pero esto es arquitectura futura, no existente en main.

## 8. Fuentes científicas de contraste

1. National Academies, *Definitions of Evolutionary Terms*: evolución como cambio de rasgos heredables de poblaciones entre generaciones. https://www.nationalacademies.org/evolution-resources
2. National Academies, *Teaching About Evolution and the Nature of Science*, cap. 3: selección, variación genética y errores de atribuir cambios heredables directos a necesidades individuales. https://www.nationalacademies.org/read/5787/chapter/3
3. Oren, *Chemolithotrophy* (2009): oxidación de donadores inorgánicos (H₂, sulfuro, amonio, Fe²⁺, etc.), uso de CO₂ y aceptación de condiciones aerobias/anaerobias. https://doi.org/10.1002/9780470015902.a0021153
4. Cooper, *The Cell: A Molecular Approach*, NCBI Bookshelf, Photosynthesis: pigmentos, centros de reacción, transporte electrónico y síntesis de ATP/NADPH. https://www.ncbi.nlm.nih.gov/books/NBK9861/
5. *Photosystems and photoreceptors in cyanobacterial phototaxis and photophobotaxis* (2023): distinción entre fotosistemas/conversión energética y fotoreceptores/señalización. https://doi.org/10.1002/1873-3468.14968
6. Beeby et al., *Assembly, Functions and Evolution of Archaella, Flagella and Cilia*, Current Biology (2018): máquinas distintas y evolución convergente. https://doi.org/10.1016/j.cub.2018.01.085
7. Wadhwa & Berg, *Bacterial motility: machinery and mechanisms*, Nature Reviews Microbiology (2022): flagelos y pili tipo IV, motilidad superficial/twitching. https://www.nature.com/articles/s41579-021-00626-4
8. Mattick, *Type IV pili and twitching motility*, Annual Review of Microbiology (2002): extensión, anclaje y retracción de pili tipo IV. https://doi.org/10.1146/annurev.micro.56.012302.160938
9. Keeling, *The endosymbiotic origin, diversification and fate of plastids* (2010): origen primario de plastidios y endosimbiosis secundaria/terciaria. https://pmc.ncbi.nlm.nih.gov/articles/PMC2817223/
10. Zachar et al., *Endosymbiosis before eukaryotes: mitochondrial establishment in protoeukaryotes* (2020): carácter singular del origen mitocondrial conocido y límites para generalizar. https://pmc.ncbi.nlm.nih.gov/articles/PMC7452879/
11. Gray, *Origin and Early Evolution of the Eukaryotic Cell* (2021): origen mitocondrial bien establecido; huésped y secuencia siguen en debate. https://doi.org/10.1146/annurev-micro-090817-062213

## 9. Recomendaciones para la próxima fase de diseño (sin implementar)

1. **M-01:** diseñar un grafo de metabolismo con ejes energía/electrones/carbono/aceptor, variantes fotoheterotróficas, fotoautotróficas, quimiolitoautotróficas y heterotróficas, diferenciando fotosíntesis oxigénica y anoxigénica y respiración aerobia/anaerobia. Etiquetar dónde la historia terrestre es [E]/[P]/[H]/[D] y dónde el juego ofrece [C]/[F].
2. **M-02:** elegir si es una transición endosimbiótica singular del linaje, una mecánica de simbiosis recurrente o una concesión ficticia de asimilación. No mezclar las tres.
3. **M-03:** separar estructuras locomotoras por dominio/etapa, medio y sustrato; «colonias» se diseña como organización multicelular. Dar coste/efecto a cada solución solo tras definir el modelo energético.
4. **M-04:** definir organismo/individuo, genoma/herencia, variación, reproducción, supervivencia, descendencia, linaje y selección. La elección del jugador puede orientar decisiones, pero no sustituye la variación heredable ni la reproducción diferencial.
5. Antes de escribir código, relacionar los sistemas con entrada oficial 010/011, criterios de aceptación y presupuesto de hardware.
6. Mantener `CONTENIDO_CIENTIFICO.md`, `DISENO_PROTOCELULA.md` y `ORIGIN_001.md` como fuentes separadas; cualquier corrección de autoridad o aceptación se hará en PR, no silenciosamente.

**Estado:** M-01–M-04 auditadas contra el diseño y `main`; se identifican brechas concretas entre texto y código. No se modifica código ni se aprueba mecánica alguna.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.102. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
