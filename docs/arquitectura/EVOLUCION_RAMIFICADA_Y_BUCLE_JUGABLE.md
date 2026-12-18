# Evolución ramificada, biodiversidad planetaria y prioridades jugables de ORIGIN 001

> **Especificación de diseño e informe de auditoría — 2026-12-18.**
>
> Propósito: convertir la visión del PO en reglas de evolución coherentes, una experiencia jugable interesante y un plan de implementación por prioridades. Este documento no cambia la numeración oficial de ORIGIN 001-PROTOTYPE ni convierte sistemas futuros en alcance inmediato.

## 1. Principio rector confirmado por el PO

**La evolución de cada planeta debe tener una historia propia. No existe una ruta universal que obligue a todos los linajes a convertirse en primates, humanos o criaturas humanoides.**

Ecos del Cosmos debe simular procesos evolutivos comunes, pero permitir resultados distintos:
- cada planeta tiene condiciones iniciales, geología, química, clima y acontecimientos propios;
- cada biosfera tiene una historia de origen y un conjunto de linajes propio;
- la variación heredable, reproducción, selección, deriva, simbiosis, aislamiento, migración y extinción producen ramificaciones;
- las presiones ambientales favorecen ciertos rasgos, pero no determinan una única forma anatómica;
- algunas líneas pueden permanecer unicelulares o simples durante tiempos muy largos;
- otras pueden desarrollar colonias, multicelularidad, cuerpos grandes, sistemas sensoriales complejos o capacidades cognitivas;
- una inteligencia tecnológica es una posibilidad excepcional, no el destino obligatorio de la vida.

**La simulación debe generar historias evolutivas, no recorrer una escalera preescrita.**

## 2. Base científica: evolución sin finalidad predeterminada

### 2.1 Variación, herencia y reproducción diferencial

Para que haya evolución darwiniana deben existir, como mínimo:
1. variación entre organismos;
2. transmisión heredable de parte de esa variación;
3. diferencias en supervivencia y reproducción que cambien la composición de las generaciones.

La evolución no equivale a llenar una barra, comprar una pieza o transformar instantáneamente un organismo. La disponibilidad de nutrientes puede permitir crecer o reproducirse, pero no entrega automáticamente una mutación favorable.

El entorno afecta qué variantes dejan más descendencia. También intervienen:
- deriva genética y azar reproductivo;
- cuellos de botella y efectos fundadores;
- migración y flujo genético;
- transferencia horizontal de genes en sistemas donde sea pertinente;
- simbiosis y cooperación;
- conflicto, competencia y explotación;
- restricciones del desarrollo y de la historia previa;
- extinciones y oportunidades ecológicas posteriores.

La historia importa: el mismo entorno no garantiza el mismo resultado si los linajes parten de estados distintos. Incluso con estados iniciales parecidos, el azar puede conducir a resultados diferentes.

Referencia: Jablonski, D. (2017), *Approaches to Macroevolution: 1. General Concepts and Origin of Variation*, Evolutionary Biology. https://link.springer.com/article/10.1007/s11692-017-9420-0

### 2.2 Las grandes innovaciones no son una lista de mejoras

La evolución de la célula eucariota es un ejemplo de transición compleja: la evidencia actual apoya un papel central de la simbiosis entre un huésped arqueano y un socio bacteriano relacionado con el origen de las mitocondrias. Los detalles y el orden exacto de los pasos siguen siendo objeto de investigación.

Esto inspira sistemas de simbiosis y cooperación; no significa que todos los organismos de todos los planetas deban evolucionar una célula eucariota equivalente a la terrestre.

Referencia: Vosseberg et al. (2024), *The emerging view on the origin and early evolution of eukaryotic cells*, Nature 633, 295–305. https://www.nature.com/articles/s41586-024-07677-6

### 2.3 La multicelularidad ha surgido en múltiples contextos

En la Tierra, la multicelularidad no fue una única transición que todas las formas de vida recorrieron. Existen múltiples orígenes independientes y diferentes grados de integración:
- agregados temporales;
- células que permanecen unidas después de dividirse;
- filamentos y colonias;
- cooperación con división parcial del trabajo;
- organismos con tejidos, desarrollo coordinado y dependencia mutua.

Una revisión de Nature publicada el 7 de octubre de 2026 examina los desafíos que distintos linajes superaron durante transiciones independientes hacia la multicelularidad. Esta evidencia refuerza que la multicelularidad debe ser una familia de rutas posibles, no una etapa obligatoria idéntica para todos.

Referencias:
- Bozdag et al. (2026), *Overcoming key challenges in the evolutionary transition to multicellularity*, Nature. https://www.nature.com/articles/s41586-026-11038-w
- Schubert (2024), *Post-cellular biotic evolution in a nutshell*. https://link.springer.com/article/10.1007/s13237-024-00474-6
- National Academies / Astrobiology (2024), *Early Microbial Life: Our Past, Present, and Future*. https://www.ncbi.nlm.nih.gov/books/NBK621464/

### 2.4 La cognición compleja tampoco pertenece a una sola anatomía

En la Tierra existen capacidades cognitivas complejas en grupos evolutivamente distantes:
- primates: memoria, aprendizaje, planificación y manipulación;
- córvidos: uso y fabricación de herramientas, flexibilidad y cognición social;
- cefalópodos: sistemas nerviosos con organización muy diferente y conductas flexibles.

Esto demuestra que algunas funciones cognitivas pueden evolucionar de forma convergente sin producir cerebros o cuerpos idénticos. No demuestra que una inteligencia tecnológica extraterrestre sea inevitable ni que conozcamos su anatomía.

Referencias:
- Emery & Clayton (2004), *The mentality of crows: convergent evolution of intelligence in corvids and apes*, Science. https://pubmed.ncbi.nlm.nih.gov/15591194/
- Schnell & Clayton (2022), *Evolutionary Origins of Complex Cognition*, Cambridge University Press. https://www.cambridge.org/core/books/abs/evolution-of-learning-and-memory-mechanisms/evolutionary-origins-of-complex-cognition/91CC828BE702A5A0C3EE8395900318F0
- Amodio (2018), *Grow Smart and Die Young: Why Did Cephalopods Evolve Intelligence?* https://pubmed.ncbi.nlm.nih.gov/30446408/

## 3. Cómo representar la evolución de cada planeta

### 3.1 El planeta necesita una historia biológica persistente

Cada planeta virgen que recibe un origen de vida debe crear una historia de biosfera propia, ligada a su identidad canónica:
- universe_id;
- planet_id;
- planet_history_id;
- biosphere_id;
- origin_event_id;
- origin_pathway_id;
- tiempo lógico del planeta;
- estado de la biosfera.

El mismo planeta no debe reconstruir una historia evolutiva distinta para cada jugador. La historia se comparte en el universo online futuro. En modo local, los guardados deben conservar la continuidad de esa partida sin simular que sus cambios se han sincronizado con una autoridad online inexistente.

Esta especificación se conecta con:
- docs/arquitectura/UNIVERSO_CANONICO_COMPARTIDO_Y_ORIGEN_DE_PARTIDA.md (PR #42);
- docs/arquitectura/PLANETAS_VIRGENES_CATASTROFES_Y_RENOVACION_ECOLOGICA.md (PR #43).

### 3.2 No confundir individuo, linaje, especie y clado

Se deben conservar identificadores distintos:
- organism_id: individuo concreto;
- lineage_id: continuidad genealógica que el jugador puede seguir;
- species_id: agrupación biológica definida por el modelo de especie elegido;
- clade_id: grupo que incluye un ancestro y sus descendientes;
- parent_organism_ids: progenitores, cuando proceda;
- planet_id / biosphere_id: mundo y biosfera donde vive;
- generation: número de generación o cohorte dentro del linaje.

El PO ya decidió que linaje_id no es especie_id y que los IDs de linaje deben prepararse desde ORIGIN 001. El árbol filogenético completo y sus visualizaciones corresponden a una etapa posterior.

### 3.3 El fenotipo debe emerger de rasgos compatibles

No se deben generar órganos o partes sin relación entre sí como si fueran accesorios intercambiables. La forma del organismo debe resultar de:
- herencia y variación;
- reglas de desarrollo del linaje;
- restricciones biomecánicas;
- metabolismo y disponibilidad de energía;
- medio físico (agua, aire, hielo, sedimento, presión, gravedad);
- locomoción y modo de alimentación;
- sentidos y comportamiento;
- reproducción y ciclo de vida.

Ejemplo: una estructura para desplazarse por agua no debe otorgar automáticamente la misma capacidad en aire o en un medio viscoso. Un cuerpo grande tiene costes de soporte, transporte interno y energía. Una membrana protectora puede aumentar resistencia y reducir intercambio. Toda adaptación debe tener costes, límites y contextos donde no sea ventajosa.

### 3.4 Presiones y oportunidades, no elección de órganos desde un menú

El sistema debe registrar presiones que el organismo realmente experimenta:
- calor, frío y variaciones térmicas;
- salinidad, pH, presión y disponibilidad de agua;
- radiación y composición química;
- corrientes, turbulencia, gravedad y viscosidad;
- escasez o abundancia de energía y nutrientes;
- competencia, depredación, cooperación y refugios, cuando existan;
- ciclos diarios, estacionales, mareales y geológicos.

Las presiones no deben convertirse automáticamente en una mutación dirigida. Deben influir en la supervivencia y reproducción de variantes heredables. Para que el jugador conserve agencia, puede orientar su linaje eligiendo entre variantes viables que aparecen en la reproducción, sin comprar cualquier órgano con puntos abstractos.

La selección natural ocurre por diferencias de éxito reproductivo; la variación no aparece porque el organismo «necesite» exactamente una parte.

## 4. Rutas alienígenas posibles: ejemplos de diseño, no predicciones científicas

Los ejemplos siguientes son direcciones creativas [X] apoyadas en funciones biológicas conocidas [R], no predicciones sobre cómo será la vida extraterrestre real.

| Ambiente e historia | Posible ruta evolutiva | Expresión anatómica alternativa |
|---|---|---|
| Océanos densos, corrientes y gran profundidad | Linajes nadadores, filtradores, planeadores o de vida bentónica | Cuerpos flexibles, membranas de dirección, brazos/tentáculos, estructuras de flotación o anclaje |
| Superficie con ciclos húmedo-seco | Organismos adheridos, resistentes a desecación y luego móviles en fases favorables | Tapetes, filamentos, cápsulas, colonias y cuerpos que se contraen o expanden |
| Océano bajo hielo | Metabolismos lentos, dependencia de gradientes químicos y ciclos largos | Organismos de bajo gasto, sensores químicos/vibratorios, cuerpos blandos y apéndices de contacto |
| Atmósfera densa con gotas persistentes | Habitantes suspendidos, flotantes o adheridos a partículas | Vesículas de flotación, filamentos, redes de captura y cuerpos ligeros |
| Tierra firme, gravedad alta o atmósfera espesa | Organismos de soporte, reptación, excavación o colonias inmóviles | Esqueletos internos/externos, estructuras hidráulicas, raíces o anclajes; según el entorno |

No todos estos diseños deben llegar a ser inteligentes. Algunos pueden dominar sus ecosistemas como microorganismos, tapetes, filtradores, arrecifes o redes simbióticas.

### 4.1 La inteligencia será una posibilidad, no un final obligatorio

La inteligencia no debe equivaler automáticamente a:
- postura bípeda;
- dos brazos y dos piernas;
- manos con cinco dedos;
- ojos frontales;
- cráneo y cerebro centralizados;
- reproducción o vida social iguales a las humanas.

Proponemos modelar capacidades cognitivas como un conjunto que puede combinarse:
- percepción y memoria;
- aprendizaje individual;
- resolución de problemas;
- anticipación y planificación;
- comunicación y transferencia social de información;
- cooperación o competencia estratégica;
- manipulación del entorno;
- construcción y uso de herramientas;
- transmisión cultural y, mucho más adelante, pensamiento simbólico.

La anatomía puede variar: apéndices múltiples, tentáculos, trompas, picos, estructuras prensiles, cuerpos modulares o manipulación cooperativa. Estos son ejemplos ficticios de diseño; sus posibilidades reales dependen de biomecánica y ambiente.

**La tecnología no debe desbloquearse solo por llenar una barra de inteligencia.** Harán falta capacidades físicas, fuentes de energía utilizables, materiales, transmisión de conocimientos, cooperación o estrategias equivalentes, y tiempo suficiente.

## 5. Las etapas del juego no deben convertirse en una filogenia universal

El proyecto puede conservar etapas de producción y de experiencia para organizar el desarrollo, pero no debe imponer que todos los linajes sigan la misma genealogía.

La lista actual Etapas.LISTA incluye nombres como Protocélula, Procariota, Eucariota, Colonia multicelular, Animal pequeño y Criatura. Esa estructura puede servir para ordenar prototipos y escalas, pero no debe interpretarse como una ruta universal que cada biosfera tenga que recorrer literalmente.

Recomendación para su evolución futura:
- separar **etapa de juego** (qué escala y conjunto de mecánicas está disponible);
- separar **grupo biológico** (bacteria-like, archaeal-like, eukaryote-like u otro, si corresponde);
- separar **transición evolutiva** (simbiosis, multicelularidad, especialización, nuevo modo de locomoción);
- separar **linaje/especie/clado** (historia genealógica concreta).

No todas las especies serán animales; no todas tendrán tejidos; no todas desarrollarán un sistema nervioso; no todos los planetas alcanzarán complejidad multicelular o inteligencia tecnológica.

## 6. La experiencia debe ser interesante, no una colección de contadores

Se conserva el dossier previo docs/propuestas/2026-12-15-dossier-experiencia-curiosa-ecos-del-cosmos.md y se concreta aquí su aplicación a la etapa actual.

Bucle de experiencia recomendado:

**Percibir → sospechar → investigar → experimentar → interpretar → adaptarse → reproducirse → observar las consecuencias.**

El jugador debe sentir que está aprendiendo a vivir en un mundo extraño:
1. percibe una corriente, una señal, un gradiente, un depósito o una variación del entorno;
2. puede acercarse, alejarse, esperar, orientarse, adherirse o probar una acción;
3. el organismo y el entorno responden de forma visible y comprensible;
4. la respuesta modifica la disponibilidad de recursos, el estrés, el crecimiento o la supervivencia;
5. la reproducción produce descendientes con diferencias heredables;
6. el jugador decide qué descendiente continuar o qué variante orientar, dentro de lo biológicamente posible;
7. el mundo conserva consecuencias reconocibles.

No se debe confundir «muchos sistemas» con «diversión». Una mecánica pequeña con decisión, lectura y consecuencia es preferible a diez barras que el jugador llena sin comprender qué cambian.

### 6.1 Experiencia de 3–5 minutos para probar el bucle

Antes de ampliar el mundo completo, se recomienda probar una microexperiencia vertical:
- un hábitat inicial;
- un fenómeno ambiental legible;
- uno o dos recursos con función real;
- una condición que pueda dañar o limitar al organismo;
- una respuesta sensorial perceptible;
- una acción que cambie la situación;
- crecimiento y primera división;
- una diferencia heredable visible entre descendientes;
- una pequeña consecuencia persistente.

Criterios de prueba:
- ¿El jugador puede explicar qué descubrió?
- ¿Puede reconocer por qué su acción funcionó o falló?
- ¿Tomó una decisión y no solo recogió objetos?
- ¿El organismo o su entorno cambiaron de forma visible?
- ¿Quiere probar otro comportamiento o variante al repetir?

Si no se cumplen, no se añade contenido por volumen: se corrige el bucle.

## 7. Auditoría estática de la protocélula existente

**Base inspeccionada:** rama claude/origin001-e010p-microbio-sensorial, commit 568b9a265df0f1b3872f95f217d1db024fa69956, revisada el 2026-12-18. Se inspeccionaron sim_celula.gd, mundo_micro.gd, genoma.gd, microbios.gd, escena_celula.gd, universo.gd, partida.gd, Etapas, partes.json y las pruebas principales. Auditoría estática; no se ejecutó Godot en esta sesión.

| Sistema | Estado observado en código | Consecuencia / recomendación |
|---|---|---|
| Movimiento inicial | SimCelula.paso() aplica empuje controlable aunque el genoma no tenga flagelo ni cilios. | Revisar si se conserva como abstracción jugable explícita o se cambia por deriva y control muy limitado. No presentar movimiento avanzado como hecho de protocélulas. |
| Recursos | 210 moléculas repartidas en tres tipos; al tocar se incrementan contadores de lípidos/aminoácidos/nucleótidos. | Mantener solo si cada tipo tiene una función metabólica perceptible; evitar la recolección como fin en sí mismo. |
| Objetivo inicial | Reunir ocho unidades de cada uno de los tres contadores. | Es un objetivo claro pero mecánico/repetitivo. Sustituir progresivamente por un proceso de crecimiento y estabilidad química con señales y decisiones. |
| Energía | SimCelula no tiene una reserva energética metabólica general; sí hay membrana, cargas, ADN y daño. | La energía figura en el diseño, pero no está implementada como sistema. No añadir partes cuyo coste energético no pueda cobrarse realmente. |
| ADN | Cada molécula recogida suma adn; las partes se compran con coste de ADN. | Esto convierte nutrición en puntos de mejora y contradice la orientación aprobada de variación heredable y selección en reproducción. Rediseñar en una etapa funcional específica, no ocultar el problema con textos. |
| Evolución | El panel permite comprar partes genéticas por coste. | Cambiar a ofertas de variaciones viables después de división/reproducción; el jugador orienta el linaje en vez de comprar cualquier órgano. |
| Percepción de luz | Genoma.dieta() etiqueta un organismo con fotorreceptor como «Mixótrofo (moléculas + luz)», pero el código no implementa obtención de energía lumínica. | Corregir el texto: detectar luz no significa hacer fototrofia. Si más adelante existe fototrofia, debe ser un metabolismo separado y funcional. |
| Protección UV | fotorreceptor también reduce el daño de luz UV en SimCelula.peligro(). | Separar sensor de luz y pigmento fotoprotector; percepción y protección no son el mismo rasgo. |
| Espinas | partes.json ofrece «Espinas» en la etapa celular y SimCelula.peligro() reduce daño al tenerlas. | El PO ya había decidido retirar espinas de esta etapa porque todavía no existen depredadores/rivales que justifiquen esa función. Reintroducirlas cuando haya amenaza ecológica real. |
| División | Produce dos posiciones hijas y la escena crea dos copias visuales que orbitan/acompañan al jugador. | No son todavía descendientes con energía propia, comportamiento autónomo ni variación heredable efectiva. Mantenerlo como placeholder, no como reproducción completa. |
| Lisis | SimCelula._romper() restaura membrana, pierde parte de las cargas y devuelve al organismo al inicio del hábitat. | No equivale a muerte definitiva ni a continuidad por descendiente. Debe reconciliarse con las reglas de linaje/muerte aprobadas antes de llamarlo sistema de muerte. |
| Microbios del entorno | 3–8 microbios deterministas reaccionan al pulso del Eco mediante DERIVA → SOBRESALTO → ALEJAMIENTO. No comen, no se reproducen ni compiten. | Son una presencia sensorial valiosa y acotada, no una simulación ecológica completa. Conservar su etiqueta [X] para el alejamiento dirigido. |
| Estrés ambiental | MundoMicro.peligro() expone un valor combinado para calor, UV o rayos según el hábitat. | El diseño requiere estreses independientes (térmico, osmótico, UV, desecación, frío, etc.). No ofrecer adaptaciones separadas si el modelo no distingue sus causas. |
| Fin de etapa | El panel final afirma una ruta «de célula primitiva a bacteria, de bacteria a célula compleja». | Cambiar ese texto: el linaje seguirá una ruta propia, ramificada y condicionada por la biosfera. No prometer una evolución bacteriana/eucariota idéntica para todos. |

### 7.1 Qué ya funciona y conviene conservar mientras se mejora

- La simulación principal está desacoplada del dibujo y puede probarse en headless.
- El parche periódico de escala microscópica evita límites artificiales en el espacio local.
- El mapa macro y las corrientes dan una segunda escala al desplazamiento por el hábitat.
- Los perfiles de hábitat son datos y no escenas independientes con reglas duplicadas.
- Los microbios sensoriales tienen comportamiento determinista, paso fijo y detección barrida del frente de onda.
- La cinemática consulta Partida.mundo(); ya existe una conexión útil entre mundo de partida y representación, aunque faltan identidad planetaria persistente y estado biológico compartido.

No se recomienda tirar estos sistemas ni reescribirlos todos. Deben corregirse y ampliarse por bloques pequeños.

## 8. Qué corregir, qué mejorar y qué posponer

### P0 — Correcciones de coherencia que no deben aplazarse

1. Corregir la etiqueta que confunde un fotorreceptor con fototrofia/mixotrofia.
2. Retirar espinas de la oferta de adaptaciones de la protocélula mientras no existan depredadores que justifiquen su función.
3. Reemplazar el texto final que promete una ruta bacteria → célula compleja por una explicación de evolución ramificada.
4. Mantener separados los cambios de texto y los cambios de mecánica: una etiqueta correcta no significa que el metabolismo esté implementado.
5. No marcar energía, metabolismo, reproducción, herencia ni muerte como terminados hasta existir en código y pruebas.

### P1 — Siguiente bloque jugable tras cerrar la corrección acotada de E010 v2

1. Definir qué significa alimentarse: qué molécula se absorbe, qué proceso la transforma y qué producto útil obtiene el organismo.
2. Incorporar una reserva energética que se use de verdad en mantenimiento, movimiento/reacción, reparación y división.
3. Separar los estreses ambientales por causa y vincular cada uno con señales observables y consecuencias.
4. Diseñar el movimiento inicial de la protocélula como una capacidad primitiva o una abstracción explícita, sin regalar flagelo/cilios.
5. Hacer que la primera división produzca descendientes distintos por variación heredable pequeña y reproducible.
6. Ofrecer un número pequeño de variantes compatibles con el linaje y el ambiente; no una tienda universal de órganos.
7. Mantener un único microhábitat con profundidad suficiente antes de expandir todas las rutas.

### P2 — Sistemas que requieren una entrada posterior

- Comportamiento autónomo de descendientes, búsqueda de nutrientes, respuesta a estrés y supervivencia.
- Diversidad de linajes y clados por planeta.
- Simbiosis compleja y transiciones de individualidad.
- Colonias y multicelularidad con desarrollo y especialización.
- Reproducción sexual y diferentes ciclos de vida.
- Evolución de sentidos, comunicación, aprendizaje y cognición.
- Depredación, parásitos, virus y redes ecológicas completas.
- Árbol filogenético interactivo y editor anatómico avanzado.

### P3 — Futuro de gran alcance

- Rutas alienígenas completas por planeta.
- Inteligencia no humanoide y culturas/civilizaciones divergentes.
- Extinciones, radiaciones adaptativas y catástrofes ecológicas a escala planetaria/cósmica.
- Simulación ecológica global, LOD poblacional y mundos sin jugadores activos.
- Reproducción multijugador para aparecer como descendiente de un amigo.
- Persistencia online y evolución compartida entre plataformas.

## 9. Qué dejar de hacer para evitar que el juego se vuelva aburrido o incoherente

- No añadir barras o recursos que no cambien decisiones.
- No convertir cada molécula recogida en ADN/puntos de mejora.
- No hacer que una mutación produzca un órgano sin historia heredable y sin desarrollo.
- No desbloquear locomoción, boca, ojos, espinas o extremidades solo porque el jugador pagó un coste.
- No presentar una detección sensorial como producción de energía.
- No convertir a todos los microbios cercanos en enemigos o seguidores del jugador.
- No obligar a todos los linajes a desarrollar multicelularidad, animales, simetría bilateral o inteligencia.
- No simular todas las poblaciones individualmente cuando están lejos.
- No usar catástrofes para limpiar memoria o limitar población técnica.
- No prometer que cada planeta producirá una especie inteligente.
- No adelantar civilizaciones, online o catástrofes gigantes a la etapa microscópica actual.

## 10. Orden de trabajo recomendado

1. Mantener acotada la corrección de E010 v2 y validar el PR #31/E010p según su alcance; no mezclarlo con la reconstrucción completa del mundo celular.
2. Resolver los defectos de coherencia P0 identificados en esta auditoría.
3. Diseñar y probar una experiencia de 3–5 minutos con un único hábitat, energía, nutrición, estrés y división.
4. Cuando el bucle funcione, extender los mismos contratos a los otros hábitats en vez de crear cinco sistemas inconexos.
5. Añadir linaje, variación heredable y selección antes de ampliar la lista de órganos.
6. Mantener Etapas como estructura de producción/experiencia, pero desacoplarla de la filogenia real cuando se prepare la siguiente arquitectura.
7. Después, expandir fauna, ecosistemas, nuevas escalas y rutas alienígenas.

Este orden conserva lo que ya existe, corrige primero los errores más evidentes y evita construir grandes sistemas sobre un bucle que todavía no resulta interesante.

## 11. Límites y estado de esta auditoría

- Auditoría estática sobre el commit 568b9a265df0f1b3872f95f217d1db024fa69956 de la rama de Claude indicada.
- Se inspeccionaron los archivos citados en la tabla; no todos los scripts, escenas, recursos y consumidores del proyecto.
- No se ejecutó Godot ni se midió el rendimiento en hardware real durante esta revisión.
- No se cambiaron los archivos de juego, las escenas ni los datos del proyecto mediante este documento.
- Las recomendaciones no equivalen automáticamente a decisiones aprobadas o a implementación terminada.
- La secuencia y el alcance oficial de entradas se mantienen; el PO conserva la aprobación final de cada bloque.

## 12. Decisiones ya confirmadas y puntos que siguen abiertos

### Confirmado por el PO en decisiones anteriores y en la conversación actual

- No todas las biosferas seguirán una ruta humana/primatoide.
- Evolución por planeta con historias y resultados diferentes.
- Protocélula inicial estilizada pero científicamente honesta.
- No comenzar con flagelo, cilios, boca, seudópodos u órganos complejos como si fueran universales.
- La variación heredable y la reproducción deben conectar con el editor y el linaje.
- Nutrición, energía, crecimiento y evolución son procesos distintos.
- Percibir luz no significa obtener energía lumínica.
- La evolución debe ser interesante, legible y expresiva, no una suma de contadores.
- Mantener el alcance actual y dejar multijugador/civilizaciones avanzadas para más adelante.

### Propuestas que requieren revisión antes de modificar mecánicas amplias

- Sustituir completamente la compra de partes por ADN por ofertas de variantes tras reproducción.
- Decidir el grado de control voluntario del desplazamiento en la protocélula inicial.
- Separar formalmente fotorreceptor, pigmento fotoprotector y metabolismo fototrófico.
- Definir el comportamiento mínimo de las hijas/descendientes en la siguiente etapa jugable.
- Reemplazar o conservar las etiquetas taxonómicas en Etapas.LISTA como nombres de experiencia, no como secuencia universal.

**Estado:** auditoría y plan de evolución ramificada para revisión. No modifica la numeración oficial ni declara implementados los sistemas futuros.
