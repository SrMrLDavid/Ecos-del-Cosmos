# Dossier de diseño e investigación — Reproducción, desarrollo y evolución filogenética coherente

**Fecha:** 2026-12-15  
**Procedencia:** nueva propuesta del Product Owner.  
**Estado:** investigación y propuesta; pendiente de revisión de Claude y aprobación del PO.  
**Alcance:** documentar el ciclo reproductivo jugable, la transición al editor/creador, los tipos de desarrollo y un sistema de parentesco evolutivo coherente para cada biosfera planetaria. No modifica código, escenas, datos ni recursos.

## 1. Visión del PO

El PO propone que la evolución del organismo no sea un botón abstracto. El jugador debe experimentar una transición biológica según el sistema reproductivo de su especie:

1. El juego identifica cómo se reproduce el organismo.
2. Si necesita un compañero compatible, debe encontrarlo o participar en el proceso de encuentro/reproducción.
3. Si se reproduce sin pareja, la animación representa el mecanismo correspondiente.
4. Se muestra una secuencia de reproducción y desarrollo coherente con el linaje.
5. En un momento apropiado, se abre el creador/editor de criaturas para representar variaciones heredables y cambios del organismo.
6. Al confirmar, una transición muestra el nacimiento, eclosión, división, brotación, liberación o emergencia del nuevo individuo.
7. El nuevo organismo debe reflejar el parentesco, desarrollo y variaciones elegidas/seleccionadas; no debe aparecer como una criatura arbitrariamente distinta.

El PO quiere que los procesos sean diferentes entre especies y que la evolución de la vida de cada planeta tenga una historia natural propia, no una colección de criaturas desconectadas.

## 2. Correcciones científicas esenciales

### 2.1 Hermafroditismo no equivale a autofecundación

Hay que distinguir:
- **Hermafroditismo simultáneo:** un individuo produce ambos tipos de gametos al mismo tiempo. En algunas especies puede autofecundarse; en otras necesita intercambiar gametos con otro individuo.
- **Hermafroditismo secuencial:** el individuo cambia la función sexual a lo largo de su vida (por ejemplo, protandria o protoginia). No implica que pueda autofecundarse.
- **Gonocoria / sexos separados:** distintos individuos producen tipos distintos de gametos.
- **Sistemas mixtos y variaciones:** la biología real contiene más diversidad que una selección binaria macho/hembra.

**Consecuencia para el juego:** al ser hermafrodita no se debe asumir automáticamente que el jugador puede reproducirse solo. La ficha de especie debe especificar si necesita pareja, si intercambia gametos, si puede autofecundarse y bajo qué condiciones.

### 2.2 Reproducción sexual y fecundación son conceptos distintos

La reproducción sexual implica combinación/reorganización de material genético mediante un ciclo sexual; la fecundación es la fusión de gametos cuando ese ciclo la requiere. La fecundación puede ser externa o interna. En especies con fecundación externa, el encuentro puede consistir en liberar gametos sincronizadamente en el agua, no en una animación de cópula.

No todos los organismos tienen sexos separados, y no todas las especies necesitan una pareja con anatomía complementaria en el sentido humano. La mecánica debe seguir el sistema de compatibilidad gamética que tenga la especie.

### 2.3 Reproducción asexual no es una sola animación

Mecanismos posibles, solo cuando sean coherentes con el grupo biológico:
- **Fisión binaria:** una célula crece y se divide en dos células hijas.
- **Fisión múltiple:** se producen varias células descendientes en un mismo episodio.
- **Gemación:** aparece una yema o brote que crece y se separa, o permanece unido formando colonia.
- **Fragmentación y regeneración:** una parte viable origina otro individuo.
- **Esporulación:** se producen y liberan esporas; puede haber ciclos sexuales y asexuales según el organismo, por lo que no debe clasificarse toda espora automáticamente como asexual.
- **Partenogénesis:** desarrollo a partir de un óvulo no fecundado en ciertos linajes animales; no es sinónimo universal de clonación exacta.
- **Propagación vegetativa:** en plantas y organismos modulares, nuevos individuos o módulos surgen de estructuras vegetativas.

La animación debe representar anatomía y mecánica reales del organismo. No todas las criaturas deben producir huevos ni salir de huevos.

### 2.4 Microbios y transferencia genética

La fisión bacteriana produce nuevas células, pero no es «apareamiento». La conjugación, transformación y transducción son mecanismos de transferencia horizontal de genes; no son por sí mismos reproducción ni equivalen a fecundación animal. Pueden introducir material genético y cambiar la evolución de poblaciones microbianas, por lo que pueden inspirar mecánicas de intercambio genético en etapas microbianas sin mostrar dos bacterias copulando.

## 3. Ciclo de juego propuesto: del organismo parental al descendiente

No recomiendo que todos los nacimientos sigan un flujo de menú idéntico. Propuesta de flujo general:

1. **Preparación biológica:** comprobar madurez, reservas energéticas, salud, estación/ambiente y condiciones reproductivas.
2. **Condición reproductiva:** comprobar pareja compatible, densidad de población, señales, sincronización de gametos o condiciones de reproducción asexual.
3. **Encuentro o preparación:** búsqueda/selección de pareja cuando aplique; rituales o señales específicos en organismos complejos; liberación de gametos, intercambio o división en microorganismos.
4. **Animación reproductiva:** escena corta, interactiva y contextual, con posibilidad de omitir/reducir repetición.
5. **Desarrollo:** huevo, embrión, larva, espora, yema, célula hija, colonia u otra fase, según la historia de vida.
6. **Editor/creador:** mostrar la variación heredada y permitir decisiones de diseño únicamente dentro de las reglas del sistema genético/evolutivo establecido.
7. **Nacimiento o emergencia:** transición animada desde huevo, quiste, espora, brote, división celular, metamorfosis o desarrollo directo.
8. **Control del descendiente:** el jugador controla al nuevo organismo, o continúa con el linaje si el juego usa generaciones sucesivas.
9. **Registro del linaje:** guardar parentesco, rasgos heredados, variaciones, éxito reproductivo y cambios de población.

### Advertencia importante: reproducción no equivale a evolución instantánea

Una reproducción crea descendientes; la evolución ocurre a través de cambios heredables en poblaciones durante generaciones. No sería científicamente correcto que cada reproducción otorgue al jugador una mutación voluntaria y compleja. El editor puede representar una de estas opciones:
- **Editor de expresión/selección:** elegir entre variaciones heredables que ya aparecieron o que están disponibles en el linaje.
- **Editor de crianza/selección artificial:** en especies sapientes o domesticadas, permitir selección deliberada, con costes y consecuencias.
- **Editor de diseño de especie [X]:** conservar la fantasía de personalización libre, pero declarar que el juego abstrae generaciones, variación y selección en una transición jugable.
- **Editor de forma para el jugador:** separar la personalización estética de los cambios funcionales heredables; cambiar color no necesariamente equivale a mutación adaptativa.

Para la etapa microbiana, el creador puede ser una interfaz abstracta de membrana, metabolismo y forma; no una mesa de anatomía con órganos que todavía no existen.

## 4. Variantes visuales del nacimiento y del desarrollo

| Sistema / historia de vida | Transición visual posible | Precaución |
|---|---|---|
| Fisión binaria | La célula se alarga, replica contenido, forma un septo y se separa en dos. | No mostrar gametos ni huevo. |
| Fisión múltiple | Núcleo/contenido se replica y se forman varias unidades hijas antes de liberarse. | Solo en linajes con ese ciclo. |
| Gemación | Se forma un brote que crece y se separa o queda unido. | Algunas yemas forman colonias. |
| Esporulación | Se forman estructuras resistentes y se liberan esporas; luego germinan si las condiciones son adecuadas. | El ciclo puede incluir fases sexuales o asexuales. |
| Hermafrodita simultáneo con intercambio | Dos individuos se aproximan, intercambian gametos y luego cada uno puede desarrollar descendencia. | No asumir autofecundación. |
| Hermafrodita con autofecundación | Un individuo produce y une sus propios gametos. | Solo si el sistema biológico lo permite; no es universal. |
| Sexos separados, fecundación externa | Señales/encuentro, liberación coordinada de gametos al medio y fecundación. | El ambiente y sincronización son parte de la mecánica. |
| Fecundación interna, oviparidad | Transferencia de gametos, desarrollo del huevo y puesta. | La anatomía debe justificarla. |
| Ovoviviparidad / viviparidad | Desarrollo retenido en el progenitor y nacimiento/emergencia. | No todos los grupos comparten la misma fisiología. |
| Desarrollo indirecto | Huevo/larva/juvenil, alimentación y metamorfosis. | La larva puede ocupar otro nicho. |
| Desarrollo directo | El juvenil emerge parecido al adulto, con cambios de tamaño/proporción. | No requiere fase larvaria. |
| Fragmentación/regeneración | Parte viable se separa y regenera estructuras faltantes. | Solo especies con capacidad de regeneración adecuada. |

Las escenas deberían ser breves, memorables y variadas. Para evitar fatiga, el jugador podría ver una primera animación completa, y después usar una versión abreviada o saltarla. El proceso no debe convertir cada generación en una espera larga.

## 5. Sistema de parentesco: cada planeta necesita una historia evolutiva, no un catálogo

### 5.1 Árbol filogenético y ancestros comunes

Las especies deben generarse desde poblaciones ancestrales y ramificaciones. Si dos especies comparten un ancestro reciente, deben conservar un conjunto reconocible de rasgos heredados, aunque puedan divergir mucho. Si dos especies pertenecen a linajes separados desde hace muchísimo tiempo, no deben parecer parientes cercanos solo porque el generador reutilizó piezas visuales.

Un sistema útil es un árbol de linajes con:
- identificador de ancestro;
- linaje y sublinaje;
- fecha/generación de divergencia;
- rasgos heredados;
- innovaciones evolutivas;
- pérdidas secundarias de rasgos;
- cambios ecológicos y geográficos;
- extinciones;
- eventos de hibridación o transferencia genética cuando corresponda.

En microbios, la historia puede no representarse como un árbol perfecto: la transferencia horizontal de genes hace que algunas partes del genoma tengan historias distintas. Una red o árbol con conexiones laterales puede ser una abstracción posterior; no hace falta simular toda la filogenómica para el prototipo.

### 5.2 Homología y convergencia

- **Homología:** estructuras o rasgos compartidos por herencia de un ancestro común. Pueden cambiar de función y apariencia.
- **Convergencia evolutiva:** linajes distintos evolucionan soluciones parecidas ante presiones ambientales parecidas. La similitud funcional no demuestra parentesco cercano.
- **Evolución divergente:** parientes se especializan en nichos distintos y adquieren diferencias.
- **Pérdida secundaria:** un linaje puede perder estructuras que sus ancestros tenían; el generador debe registrar ese evento y su plausibilidad.
- **Exaptación:** una estructura que surgió para una función puede reutilizarse para otra.

El juego debe permitir convergencia sin confundirla con parentesco. Por ejemplo, dos linajes no emparentados pueden evolucionar cuerpos hidrodinámicos; uno puede usar aletas y otro una membrana ondulante. No necesitan compartir un ancestro con esa forma.

### 5.3 Rasgos heredados y restricciones del desarrollo

La anatomía no debe generarse escogiendo extremidades al azar. Debe derivarse de un plan corporal, desarrollo y arquitectura ancestral. Los rasgos pueden cambiar, duplicarse, fusionarse, reducirse o desaparecer, pero los cambios complejos necesitan una ruta intermedia viable o una explicación [X]/[F].

Una regla útil para el generador:
**la nueva especie hereda una arquitectura de su ancestro y la modifica; no vuelve a diseñarse desde cero en cada generación.**

El árbol filogenético debe ser la fuente de verdad del parentesco; el parecido visual es una consecuencia imperfecta, no la regla que determina el parentesco.

## 6. Corrección de los ejemplos terrestres del PO

### 6.1 Peces pulmonados, tetrápodos y mamíferos

El PO recuerda correctamente que los peces pulmonados son parientes vivos muy cercanos de los tetrápodos, pero no son nuestros antepasados directos actuales. Los tetrápodos surgieron de una rama de peces sarcopterigios (peces de aletas lobuladas) y comparten con los peces pulmonados un ancestro común antiguo. Los peces pulmonados actuales son nuestros parientes vivos, no nuestros abuelos evolutivos.

La secuencia simplificada relevante para el origen de mamíferos es:
- antiguos vertebrados acuáticos;
- sarcopterigios y linaje de tetrápodos;
- primeros tetrápodos y vertebrados terrestres;
- amniotas;
- separación de grandes ramas sinápsida y saurópsida;
- sinápsidos y sucesivos grupos del linaje mamaliano;
- mamíferos.

Los reptiles actuales no son ancestros directos de los mamíferos; ambos linajes descienden de amniotas ancestrales. Además, en la clasificación moderna las aves están dentro de Sauropsida y son dinosaurios avianos; «reptiles» en sentido tradicional puede ser un grupo parafilético si excluye aves.

### 6.2 Artrópodos y vertebrados

Los artrópodos y vertebrados no son parientes cercanos, pero ambos son animales bilaterales y comparten un ancestro animal bilateriano muy antiguo. Los artrópodos son ecdisozoos (protóstomos); los vertebrados son cordados (deuteróstomos). Sus planes corporales divergieron profundamente.

Esto es justo el tipo de diferencia que el juego debe mostrar: dos ramas pueden ser parientes lejanos sin compartir un aspecto reconocible, y no por eso carecen de ancestro común.

### 6.3 Pandora / Avatar y el ejemplo de los Na’vi

La crítica del PO tiene fundamento como observación de coherencia evolutiva: la mayoría de la fauna de Pandora se representa con seis extremidades, mientras los Na’vi tienen cuatro. Un sistema filogenético necesitaría explicar si el ancestro común tenía seis extremidades, cuándo se perdió un par en la rama de los Na’vi, qué estructuras vestigiales o transiciones lo respaldan y por qué los planes corporales difieren.

La ficha oficial de Pandora describe al prolemuris como una posible etapa evolutiva entre fauna de seis extremidades y los Na’vi. James Cameron también ha explicado que se diseñó como una forma intermedia con extremidades divididas. Aun así, una explicación narrativa de transición no resuelve automáticamente todos los detalles de homología, desarrollo y anatomía; especialistas citados por CNRS señalan la tensión entre el plan corporal hexápodo de la fauna y el tetrápodo de los Na’vi.

Para Ecos del Cosmos, la lección no es que todas las especies de un planeta deban tener el mismo número de patas. La lección es que si se propone un ancestro común, las diferencias anatómicas deben tener una historia evolutiva comprensible.

## 7. Diversidad de vida sin convertirla en progreso hacia humanos

El árbol no debe tener una meta final. No todos los linajes tienen que desarrollar inteligencia avanzada, extremidades, visión, lenguaje o civilizaciones.

Ejemplos de estrategias exitosas:
- organismos microscópicos que dominan por abundancia y velocidad reproductiva;
- organismos sésiles que filtran recursos y forman estructuras extensas;
- depredadores especializados con ciclos de vida complejos;
- simbiontes que dependen de otras especies;
- parásitos con anatomía reducida;
- organismos coloniales donde muchas unidades funcionan como un conjunto;
- especies longevas con reproducción lenta;
- especies con metamorfosis y nichos distintos por etapa vital;
- organismos que sobreviven a condiciones extremas mediante dormancia o esporas.

La inteligencia compleja es una posibilidad contingente, no el destino de la evolución. La selección natural favorece reproducción diferencial en un contexto; no busca fabricar seres superiores.

## 8. Generación procedural por planeta: propuesta de arquitectura conceptual

Cada planeta debería tener una biosfera reproducible por semilla y versión de reglas. Propuesta de capas:

1. **Origen de vida:** una o varias abiogénesis independientes, o llegada de vida por transferencia/panspermia [H/X según mundo].
2. **Población fundadora:** genoma/arquitectura mínima y rasgos ancestrales.
3. **Árbol o red de linajes:** ancestros, divergencias, innovaciones, pérdidas y extinciones.
4. **Presiones ambientales:** gravedad, atmósfera, química, temperatura, luz, agua/solventes, ciclos, geología, recursos y hábitats.
5. **Ecología:** nichos, competencia, depredación, mutualismo, parasitismo, descomposición y redes tróficas.
6. **Reproducción y desarrollo:** estrategia reproductiva y ciclo de vida heredados por linaje, con cambios plausibles.
7. **Morfología:** cuerpo y órganos/estructuras derivados de la historia de desarrollo.
8. **Conducta:** capacidades sensoriales y motoras permitidas por la anatomía y el estadio evolutivo.
9. **Registro de historia natural:** fósiles, especies extintas, relaciones, migraciones, eventos ambientales y linajes supervivientes.

No es necesario simular millones de años en tiempo real. Se pueden generar eventos históricos discretos con reglas y semillas reproducibles, y simular a mayor detalle solo el ecosistema local relevante para el jugador.

### 8.1 Una o varias raíces de vida

No todos los planetas tienen que compartir una sola biosfera. El generador puede permitir:
- una raíz de vida dominante;
- varias apariciones independientes de vida;
- una biosfera sembrada por transferencia entre cuerpos;
- linajes que se extinguen y dejan una segunda biosfera posterior;
- ecosistemas mixtos por llegada de organismos externos.

Si existen dos orígenes independientes, no se deben conectar artificialmente en un árbol común reciente. Pueden compartir química básica por condiciones universales sin compartir una genealogía biológica directa.

## 9. Editor/creador: cómo unir fantasía y ciencia

Propuesta de dos modos coordinados:

### A. Editor de linaje (decisiones heredables)
- muestra qué rasgos proceden del ancestro;
- separa variaciones nuevas de rasgos antiguos;
- muestra coste energético, estabilidad y consecuencias posibles;
- permite elegir entre variantes disponibles si el juego abstrae selección;
- registra la decisión y su efecto en generaciones futuras.

### B. Editor de apariencia/expresión
- color, patrones, ornamentación y proporciones;
- opciones estéticas sin alterar necesariamente el genotipo funcional;
- advertencia cuando una modificación visual implicaría un cambio anatómico o fisiológico real.

El editor debe adaptarse al estadio: una protocélula no tiene extremidades; un procariota no tiene órganos eucariotas; un animal con desarrollo indirecto puede tener larva y adulto muy diferentes.

## 10. Ideas frikis adicionales

1. **Árbol genealógico explorable:** una visualización viva donde el jugador puede recorrer ancestros, ramas hermanas y especies extintas. Al tocar un nodo, se reconstruye cómo era el ancestro y qué cambió.
2. **Encuentro con un pariente lejano:** descubrir una criatura extraña que comparte un ancestro remoto; al comparar sus estructuras se revela una homología inesperada.
3. **Falsos parecidos:** dos organismos visualmente similares resultan de convergencia, no de parentesco cercano. El jugador puede descubrirlo por rasgos internos, desarrollo o análisis.
4. **Evolución de pérdida:** una especie cavernícola pierde ojos funcionales; una parásita reduce órganos; un linaje acuático pierde extremidades. La pérdida debe tener causa y herencia.
5. **Especies hermanas separadas:** una población queda aislada por una cordillera, corriente, océano o cambio climático y diverge con el tiempo.
6. **Ciclo de vida multihábitat:** larvas acuáticas y adultos terrestres, o fases que viven en distintos niveles del océano/atmósfera.
7. **Reproducción estacional sincronizada:** organismos que solo se reproducen tras lluvia, cambios de temperatura, fases de luz o señales químicas.
8. **Linaje de colonias:** el individuo no es una unidad aislada; brotes y módulos conectados pueden formar un organismo colonial.
9. **Herencia con memoria ecológica:** no heredar recuerdos conscientes, sino marcas, microbiomas asociados, simbiontes o cambios epigenéticos cuando el modelo los justifique.
10. **Museo de extinciones:** fósiles, huevos, esporas, caparazones y rastros permiten reconstruir especies que el jugador nunca conoció vivas.

## 11. Propuesta de primera microexperiencia

En vez de intentar implementar todos los sistemas de reproducción:
- crear dos linajes de ejemplo: uno asexual por fisión binaria y otro sexual con gametos compatibles;
- permitir observar ambos procesos en organismos NPC;
- dejar que el jugador reproduzca el proceso correspondiente a su especie;
- mostrar una transición de desarrollo/nacimiento;
- presentar dos variaciones heredables pequeñas, con trade-offs claros;
- registrar el nuevo descendiente en un árbol de parentesco;
- permitir encontrar en el entorno una especie hermana y otra de convergencia visual.

Criterios de aceptación:
- el jugador entiende por qué necesita o no pareja;
- la animación corresponde al mecanismo;
- el descendiente se parece a su linaje y no aparece desconectado;
- las diferencias nuevas tienen una causa registrada;
- el editor no concede órganos/capacidades imposibles para ese estadio;
- la semilla reproduce la misma historia evolutiva;
- el rendimiento se mide en los dispositivos objetivo cuando se implemente.

## 12. Fuentes consultadas

1. “Sex change in plants and animals: a unified perspective” (2014), *Journal of Evolutionary Biology*. https://doi.org/10.1111/jeb.12333 — hermafroditismo simultáneo y secuencial.
2. “The Tree of Sex consortium: a global initiative for studying the evolution of reproduction in eukaryotes” (2025), *Journal of Evolutionary Biology*. https://doi.org/10.1093/jeb/8126803 — vocabulario y diversidad de sistemas sexuales.
3. OpenStax, *Biology 2e*, “43.1 Reproduction Methods”. https://openstax.org/books/biology-2e/pages/43-1-reproduction-methods — fisión, gemación, fragmentación y reproducción asexual.
4. OpenStax, *Concepts of Biology*, “18.1 How Animals Reproduce”. https://openstax.org/books/concepts-biology/pages/18-1-how-animals-reproduce — fecundación externa/interna y desarrollo.
5. OpenStax, *Biology 2e*, “43.2 Fertilization”. https://openstax.org/books/biology/pages/43-2-fertilization — fecundación y reproducción animal.
6. Arnold, B. J., Huang, I.-T. & Hanage, W. P. (2022). “Horizontal gene transfer and adaptive evolution in bacteria”. *Nature Reviews Microbiology*, 20, 206–218. https://doi.org/10.1038/s41579-021-00650-4 — transferencia horizontal y adaptación bacteriana.
7. Hernández-Hernández, T. et al. (2021). “Speciation across the Tree of Life”. *Biological Reviews*, 96, 1205–1242. https://doi.org/10.1111/brv.12698 — especiación comparada en grupos de la vida.
8. OpenStax, *Biology 2e*, “27.3 Animal Phylogeny”. https://openstax.org/books/biology-2e/pages/27-3-animal-phylogeny — Bilateria, protóstomos, deuteróstomos y artrópodos.
9. “Giant lungfish genome elucidates the conquest of land by vertebrates” (2021), *Nature*. https://doi.org/10.1038/s41586-021-03198-8 — relaciones entre peces pulmonados y tetrápodos.
10. “The genomes of all lungfish inform on genome expansion and tetrapod evolution” (2024), *Nature*. https://pmc.ncbi.nlm.nih.gov/articles/PMC11514621/ — posición de peces pulmonados y evolución de tetrápodos.
11. CNRS News (2026), “Avatar vs science”. https://news.cnrs.fr/articles/avatar-vs-science — comentario de especialistas sobre plausibilidad evolutiva de fauna de Pandora y número de extremidades.
12. Avatar.com, Pandorapedia, “Prolemuris”. https://www.avatar.com/pandorapedia/prolemuris — descripción oficial ficticia del prolemuris como posible forma intermedia.
13. “The origins of phagocytosis and eukaryogenesis” (2009), *Biology Direct*. https://doi.org/10.1186/1745-6150-4-9 — referencia de evolución de innovaciones celulares, útil como ejemplo de no inferir mecanismos sin historia.

## 13. Consultas exactas registradas

- `evolutionary relationships humans lungfish tetrapods amniotes reptiles mammals common ancestor phylogeny authoritative`
- `arthropods vertebrates common ancestor bilateria phylogeny protostomes deuterostomes authoritative`
- `hermaphroditism sequential simultaneous self fertilization reproduction biology animals plants review`
- `asexual reproduction binary fission budding fragmentation spores parthenogenesis biology overview`
- `evolutionary developmental biology homology convergent evolution body plans phylogeny constraints evo devo review`
- `Avatar Pandora Na'vi Prolemuris four forearms taxonomy biology James Cameron interview`
- `Monster Hunter creature ecology evolutionary biology taxonomy design official ecology documentary`
- `bacterial horizontal gene transfer evolution phylogeny tree of life network review`
- `speciation reproductive isolation phylogenetic tree common descent convergent evolution review biology`
- `animal reproduction fertilization internal external spawning brooding eggs live birth metamorphosis life cycle biology`

## 14. Límites y decisiones pendientes

- Esta es una propuesta de diseño y revisión científica; no se ha implementado.
- No se ha definido todavía si el jugador controla un individuo, una línea genética, una especie o alterna entre generaciones en todas las etapas.
- No se debe obligar a cada organismo a buscar pareja ni a tener huevo/nacimiento vivíparo.
- El editor libre debe reconciliarse con la genética, la herencia, la selección y la escala temporal; si se abstrae, marcarlo [X].
- La filogenia microbiana puede requerir una red por transferencia horizontal, mientras que muchos linajes eucariotas pueden representarse como árboles con eventos adicionales.
- No se modificó `juego/`, escenas, JSON, audio ni recursos; no se ejecutó Godot ni se midió rendimiento.
- Claude y el PO deben decidir el alcance y la prioridad antes de convertir este dossier en una entrada ORIGIN.
