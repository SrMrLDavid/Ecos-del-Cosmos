# Nota prioritaria del Product Owner para Claude — Reorientación de experiencia y oportunidades en E007–E010

**Fecha:** 2026-12-15  
**Destinatario:** Claude (responsable de implementación de ORIGIN 001)  
**Procedencia:** comentarios explícitos del PO en conversación; síntesis y propuestas de ChatGPT.  
**Estado:** orientación de diseño y revisión. No es una orden de detener entradas en curso, reescribirlas ni ampliar automáticamente el alcance.  
**Lectura solicitada:** leer antes de cerrar el diseño de E008–E010 y tener presente durante E007–E010. El PO quiere que esta nota llame la atención mientras Claude avanza, no que se interrumpa el trabajo sin coordinación.

---

## 0. Mensaje principal del PO

El PO aprecia el esfuerzo y entiende que ORIGIN 001-PROTOTYPE todavía es una versión temprana, pero al probar lo que existe le está resultando demasiado técnico, estático y parecido a un simulador. No está sintiendo todavía la emoción, curiosidad, personalidad ni fantasía de videojuego que imaginaba para **Ecos del Cosmos**.

No es una crítica a una sola función. La insatisfacción incluye:
- el juego y su bucle principal;
- la historia y la lógica actuales;
- menús, HUD, transiciones y cinemáticas;
- la falta de criaturas/NPC que vivan e interactúen más allá del jugador;
- bots que no parecen organismos o animales competentes;
- la evolución y las partes que parecen aparecer por decisiones arbitrarias;
- la identidad de ORIGIN, porque el PO siente que se trasladó demasiado literalmente contenido de EON cuando pidió comenzar ORIGIN desde cero y reutilizar únicamente lo que, tras evaluarlo, realmente sirviera.

**Lo que el PO quiere:** un universo vivo, inmersivo, curioso y memorable. La ciencia y la simulación deben producir experiencias visibles y jugables, no quedarse en variables, barras, números y menús.

El PO no está pidiendo meter todas las ideas en E007–E010. Pide que se entienda la dirección, se detecten oportunidades razonables y se conserve lo que debe esperar a etapas posteriores.

## 1. Qué debe hacer Claude con esta nota

1. Leerla y reconocer los puntos que afectan al diseño de E007–E010.
2. No detener ni descartar trabajo ya realizado sin auditarlo.
3. Para cada punto, indicar: **aplicable ahora**, **ajuste pequeño**, **preparar interfaz/datos para futuro**, **posponer**, o **no compatible**, con razón.
4. Proteger el alcance de cada entrada, las dependencias, los criterios de ORIGIN 001 y el presupuesto del Moto G54/PC antiguo.
5. Cuando un ajuste cambie la visión, historia, ciencia, contratos o alcance, pedir decisión al PO; no asumir aprobación.
6. No implementar cambios de esta nota por encima del turno y la autorización vigentes. Claude sigue siendo responsable de E007–E014 según el reparto actual; ChatGPT investiga/documenta y solo interviene en la entrada complementaria 010 cuando el PO declare ese turno. La futura 015 también requiere E014 completada, auditoría y autorización expresa.
7. Registrar en GitHub qué se consideró, qué se aceptó, qué se pospuso y qué se rechazó. No declarar una idea como implementada/probada por estar documentada.

## 2. Identidad buscada: que la simulación se convierta en juego

La experiencia debe dar al jugador razones para:
- explorar un lugar porque no sabe qué encontrará;
- observar criaturas que tienen sus propias necesidades y rutinas;
- experimentar con el cuerpo y descubrir consecuencias;
- reconocer sonidos, señales y comportamientos;
- encontrar relaciones ecológicas y genealógicas;
- tomar decisiones con consecuencias, riesgos y recompensas;
- recordar encuentros y momentos, no solo completar barras.

La fantasía no es «ser una bolita que llena recursos». Es comenzar en una biosfera desconocida, sobrevivir, descubrir cómo funciona la vida y llegar a formar parte de una historia evolutiva que no gira exclusivamente alrededor del jugador.

**Regla de diseño:** por cada sistema técnico importante, preguntar qué ve, oye, entiende, decide o siente el jugador gracias a él.

## 3. Criaturas y agentes: no todos deben comportarse como el jugador

El PO quiere organismos distintos del jugador que tengan autonomía y compitan o interactúen con él, pero su inteligencia debe corresponder al estadio evolutivo.

### 3.1 Conducta por capacidades biológicas

- **Vesículas/protocélulas:** movimiento pasivo, respuestas fisicoquímicas simples, crecimiento/división, adhesión o ruptura. No atribuirles intención consciente.
- **Procariotas:** quimiotaxis, respuestas a gradientes, formación de biofilm/colonias, quorum sensing en organismos adecuados, intercambio genético, evasión/defensa molecular representada de forma abstracta.
- **Eucariotas unicelulares:** percepción y movimiento más complejos, captura de presas, evasión, ciclos de vida y asociaciones.
- **Multicelulares sin sistema nervioso complejo:** coordinación fisiológica, respuestas locales, crecimiento modular, reproducción y estrategias de alimentación.
- **Organismos con sistema nervioso:** percepción integrada, memoria, aprendizaje limitado, exploración, caza/huida, territorialidad, cortejo, cooperación y comunicación.
- **Especies sapientes:** lenguaje, cultura, grupos, fabricación de herramientas, construcción, tecnología, exploración espacial y sociedades; no tienen que ser humanoides.

No todos los organismos deben tener IA de alto coste. La competencia percibida puede surgir de reglas simples bien conectadas con el entorno.

### 3.2 Arquitectura de agentes que merece investigación

Evaluar sistemas híbridos:
- máquinas de estados para ciclos de vida y estados discretos;
- Utility AI para escoger entre necesidades/objetivos;
- árboles de comportamiento para secuencias legibles;
- percepción local y memoria limitada;
- necesidades internas (energía, integridad, reproducción, refugio);
- adaptación conductual solo cuando la biología lo justifique.

No se recomienda aprendizaje profundo en tiempo real como requisito del prototipo. Primero se necesita una conducta consistente, observable, depurable y barata.

### 3.3 Alcance ORIGIN 001 vs futuro

El documento ORIGIN_001.md actual declara que rivales con IA y poblaciones grandes se reservan para ORIGIN 003; ORIGIN 001 debe dejar soporte estructural para N organismos y comportamiento básico de hijas. No romper ese límite sin aprobación del PO.

Oportunidad inmediata razonable: que las hijas y organismos de prueba no parezcan copias inmóviles, que tengan necesidades básicas, reaccionen al entorno y puedan actuar sin seguir siempre al jugador. La ecología multiagente avanzada puede esperar.

## 4. Comunicación: el Eco como identidad, no como simple efecto

El PO se inspiró parcialmente en Sky: Children of the Light: comunicación no verbal con gestos y resonancias audiovisuales. No quiere copiar sus gestos o estética; quiere una identidad propia basada en ecos, pulsos, firmas sonoras y señales.

Ideas a estudiar:
- firma acústica/visual por individuo o linaje;
- pulsos que indiquen alarma, reconocimiento, cortejo, agregación o coordinación cuando corresponda;
- señales químicas en microorganismos y quorum sensing en grupos adecuados;
- vibraciones, bioluminiscencia, señales eléctricas, acústicas o táctiles según el organismo y el medio;
- respuesta del mundo: una señal puede atraer, ahuyentar, revelar una criatura o producir una respuesta de otra;
- el jugador aprende a interpretar patrones por observación, no solo mediante texto/tutorial.

Distinguir señales biológicas [R], hipótesis de etapas antiguas [H], abstracciones jugables [X] y el Eco sobrenatural/cósmico [F]. El Eco puede ser el misterio narrativo central, pero no debe confundirse con toda comunicación natural.

## 5. Evolución y partes: de dónde salen realmente

El PO pregunta si las partes evolutivas se obtienen comiendo otras criaturas, matándolas y consumiéndolas, encontrándolas o porque al organismo «le nace» la necesidad de producirlas.

La respuesta de diseño debe separar cinco procesos:

### 5.1 Alimentación: materia y energía, no piezas anatómicas automáticas

Comer aporta energía y materia prima (moléculas, nutrientes, minerales, bloques de construcción). No hace que el organismo herede automáticamente la boca, los flagelos, las espinas o los órganos de su presa.

Una dieta puede hacer posible sintetizar componentes que antes faltaban o sostener una estructura costosa. El tipo de alimentación también impone presiones selectivas. Pero la parte heredable necesita un mecanismo genético/desarrollativo y persistencia a través de generaciones.

### 5.2 Variación heredable

Las fuentes de variación pueden incluir:
- mutaciones;
- duplicación, modificación o pérdida de genes;
- cambios de regulación y expresión genética;
- recombinación en ciclos sexuales;
- transferencia horizontal de genes en ciertos microorganismos;
- simbiosis y, en casos excepcionales, endosimbiosis que transforma profundamente un linaje.

No cada mutación crea una parte nueva. Muchas no tienen efecto visible, algunas son perjudiciales y otras pueden ser beneficiosas según el ambiente.

### 5.3 Desarrollo: cómo aparece una estructura en el organismo

Las estructuras se construyen mediante procesos celulares y de desarrollo. No aparecen por una «necesidad consciente». La presión ambiental favorece variantes heredables que ya pueden producir una función, y la selección cambia su frecuencia a lo largo de generaciones.

Para el juego, el organismo puede «necesitar» una capacidad como motivación del sistema, pero debe traducirse en presión selectiva, variación disponible, desarrollo y herencia; no en generación mágica instantánea [X].

### 5.4 Desbloqueos y editor: propuesta híbrida

- El entorno, la dieta y las interacciones generan **presiones** y oportunidades.
- El organismo obtiene nutrientes para sostener crecimiento y sintetizar estructuras.
- La población/linaje genera o contiene variaciones heredables.
- El editor muestra variantes disponibles, rasgos heredados y sus costes/compromisos.
- El jugador elige entre posibilidades biológicamente disponibles o el juego declara explícitamente la abstracción [X].
- El aspecto cosmético puede editarse separadamente de la anatomía funcional.
- El árbol de linaje registra qué rasgos se heredaron, modificaron, duplicaron o perdieron.

Esto permite conservar el placer de crear criaturas de Spore sin que el jugador coloque cualquier órgano en cualquier estadio sin explicación.

### 5.5 Comer a otros organismos: recompensa jugable sin robar anatomía

Al consumir una presa, el jugador podría:
- recuperar energía;
- obtener aminoácidos, lípidos, nucleótidos, minerales u otros recursos;
- adquirir metabolitos o moléculas que habilitan rutas metabólicas;
- obtener temporalmente compuestos defensivos o pigmentos, si el organismo puede incorporarlos;
- incorporar simbiontes o material genético solo en mecanismos específicos y justificados.

La presa no debería soltar una «pieza de flagelo» que el jugador equipa automáticamente. La recompensa debe conectar dieta, fisiología, genoma y presiones evolutivas.

## 6. Parasitismo, bacteriófagos y transferencia genética

El ejemplo del PO es muy bueno, pero hay que precisar que un bacteriófago es un virus que infecta bacterias, no una bacteria pequeña ni un microorganismo celular que se reproduce por división.

### 6.1 Ciclos de bacteriófagos

- **Ciclo lítico:** el fago reconoce/une un hospedador compatible, introduce su genoma, usa la maquinaria celular para fabricar nuevos viriones y normalmente rompe la célula para liberarlos.
- **Ciclo lisogénico:** ciertos fagos templados integran o mantienen su genoma en el hospedador como profago y pueden replicarse con él; bajo determinadas condiciones pueden activarse y entrar en ciclo lítico.
- Hay otros ciclos y estrategias, por ejemplo producción crónica/extrusión en ciertos fagos filamentosos.

La transducción permite que algunos fagos transporten ADN bacteriano de un hospedador a otro. Esto puede contribuir a transferencia horizontal de genes. No significa que el virus absorba cualquier parte anatómica de la presa y la convierta en un órgano propio.

### 6.2 Mecánica jugable posible para una etapa microbiana posterior

Un linaje viral o entidad parasítica podría:
- reconocer solo hospedadores con receptores compatibles;
- adherirse e introducir su material genético;
- elegir entre persistencia/latencia y replicación destructiva según el tipo de ciclo y condiciones;
- depender de la abundancia y estado del hospedador;
- sufrir defensas del hospedador y competencia con otros elementos móviles;
- producir transferencia genética en casos específicos, con resultado no garantizado;
- alterar el equilibrio de la población y la evolución de hospedadores.

No introducir automáticamente bacteriófagos en la etapa de protocélula si contradice la cronología o el objetivo del contenido. Puede ser una mecánica excelente para un estadio posterior, un linaje viral o una experiencia de control alternativa. El PO debe decidir si se juega como virus, organismo parasítico celular o si solo se representa como interacción ecológica.

### 6.3 Parasitismo más amplio

Hay organismos celulares parásitos, parásitos intracelulares, parasitoides, simbiontes y asociaciones mutualistas. No todos matan al hospedador; algunos dependen de mantenerlo vivo. La relación puede cambiar con el ambiente.

Ideas de juego: compatibilidad hospedador-parásito, evasión de defensas, coste de parasitismo, dependencia, transmisión, coevolución y resistencia. Distinguir parasitismo, depredación, mutualismo, comensalismo, infección viral y transferencia horizontal.

## 7. Reproducción y ciclo de vida: el nacimiento debe depender del linaje

El PO quiere que la evolución/reproducción tenga una secuencia propia según la biología del organismo:
- si necesita pareja compatible, encontrarla o coordinar el encuentro;
- si es hermafrodita, comprobar si intercambia gametos o puede autofecundarse (no asumirlo);
- si es asexual, mostrar fisión, gemación, fragmentación u otro proceso;
- si usa esporas, huevos, larvas, desarrollo directo, viviparidad u otra estrategia, mostrar la fase correspondiente;
- después, abrir un editor adaptado al estadio y a la herencia;
- finalizar con división, eclosión, brotación, liberación, metamorfosis o nacimiento coherente.

**Importante:** reproducción no es evolución instantánea. El editor debe representar variantes heredables/selección o declarar la abstracción jugable. No todas las criaturas nacen de huevos, no todas necesitan pareja y hermafrodita no significa autofecundación automática.

Este sistema es una dirección de diseño y probablemente excede lo que se debe implementar en E010. Mantenerlo como requisito de arquitectura/documentación futura, no añadirlo a la protocélula sin aprobación.

## 8. Filogenia por planeta: evolución con parentesco y restricciones

El PO no quiere criaturas aleatorias sin taxonomía. Cada biosfera debe tener historia evolutiva coherente:
- ancestros comunes y linajes;
- divergencia, especiación y extinción;
- homologías heredadas;
- convergencia evolutiva (parecidos funcionales sin parentesco cercano);
- pérdidas secundarias de estructuras;
- exaptaciones;
- restricciones del desarrollo y del plan corporal;
- aislamiento geográfico/ecológico;
- posibles orígenes independientes de vida;
- transferencia horizontal en linajes donde corresponda.

El generador no debe crear cada criatura desde cero. Debe partir de un ancestro/arquitectura corporal y modificarlo mediante cambios heredables plausibles. Dos especies hermanas deberían conservar señales de parentesco; dos linajes no emparentados pueden converger en formas parecidas por presiones similares.

No todos los linajes llegan a inteligencia compleja. No existe una meta evolutiva universal ni una escalera obligatoria hacia seres humanoides.

**Alcance:** es una visión para la generación biológica de Ecos del Cosmos y versiones posteriores. No se exige simular millones de años ni construir un árbol filogenético completo en E010. Se puede empezar por datos/IDs de linaje y rasgos heredados si ya encaja en arquitectura; cualquier ampliación requiere decisión y presupuesto.

## 9. Referencias de videojuegos: estudiar principios, no copiar sistemas

El PO señala que Spore y No Man’s Sky son inspiraciones centrales, y también Maneater, Slime Rancher 1/2, juegos de Rockstar, Subnautica, Subnautica: Below Zero, Subnautica 2, The Forest, Sons of the Forest, Monster Hunter y juegos de Monomi Park.

No se deben copiar assets, código, criaturas, interfaces, narrativas o diseños protegidos. Se estudian principios de diseño y se traducen a una identidad original.

| Referencia | Principio que interesa estudiar | Traducción potencial a Ecos del Cosmos |
|---|---|---|
| **Spore** | Editor creativo, evolución visual y progresión por etapas | Editor libre sujeto a linaje, genética, costes, estadio y consecuencias funcionales. |
| **No Man’s Sky** | Descubrimiento, semillas, variedad procedural, escaneo, recursos y fauna | Mundos reproducibles, criaturas con funciones ecológicas, exploración guiada por curiosidad y hallazgos registrables. |
| **Maneater** | Crecimiento del depredador, alimentación y progresión de capacidades | Dieta y nicho modifican fisiología/energía y abren presiones/variantes; no absorber partes arbitrariamente. |
| **Slime Rancher 1/2** | Criaturas con necesidades, dieta, productos, combinaciones y gestión de hábitat | Ecosistemas con organismos reconocibles, necesidades, interacciones y recursos; evitar mezclas que rompan filogenia salvo hibridación justificada [X]. |
| **Rockstar (GTA/Red Dead)** | Mundo reactivo, rutinas, NPC con respuestas, encuentros emergentes y consecuencias | En etapas complejas: criaturas/personajes que recuerdan, reaccionan y tienen rutinas; no es prioridad microbiana. |
| **Subnautica / Below Zero / Subnautica 2** | Exploración por capas, biomas, tensión, misterio, señales, descubrimiento y recursos | Biomas que cuentan historias, audio direccional, señales del Eco, criaturas que hacen que el entorno parezca vivo. |
| **The Forest / Sons of the Forest** | IA de criaturas/enemigos, memoria de encuentros, exploración, construcción y supervivencia | En etapas posteriores: agentes con percepción, necesidades, tácticas y construcción contextual; no forzar a E010. |
| **Monster Hunter** | Ecología legible, nichos, alimentación, territorialidad, comportamiento y encuentros entre especies | Criaturas con anatomía y conducta ligadas al hábitat; cadenas tróficas, disputas y adaptaciones coherentes. |
| **Monomi Park** | Personalidad de criaturas, comportamientos simples que producen situaciones emergentes, crianza/gestión | Identidad conductual por especie, ciclos de recursos, interacciones ecológicas que generan historias. |

### 9.1 Principios de diseño a extraer

- El mundo no debe depender de misiones constantes: la curiosidad puede guiar al jugador.
- Las criaturas deben comunicar su estado mediante animación, sonido y comportamiento.
- Un ecosistema es más interesante cuando las especies se afectan entre sí.
- Los recursos deben tener contexto ecológico y utilidad.
- La exploración necesita señales, misterio, landmarks, descubrimientos y recompensas.
- La construcción/granjas/crianza pertenecen a etapas posteriores donde existan organismos y tecnologías capaces de ello.
- Las rutinas y reacciones de NPC deben ser consistentes y legibles, no aleatorias sin causa.

## 10. Ideas integradas/procedurales que pueden crecer con el proyecto

1. **Biosfera con memoria:** registrar qué especies visitó, consumió, observó o alteró el jugador; que el mundo refleje cambios locales.
2. **Ecosistema emergente:** recursos, productores, consumidores, depredadores, descomponedores, parásitos y simbiontes conectados por relaciones.
3. **Criaturas con firma sensorial:** patrones de sonido/luz/olor ficticio/gestos para reconocer especies e individuos.
4. **Descubrimiento por rastros:** mucosidad, huellas, nidos, biofilms, restos, mudas, esporas, señales acústicas o cambios químicos.
5. **Hábitats procedurales dentro del mismo planeta:** gradientes y microhábitats que hacen que una misma especie se comporte de manera diferente.
6. **Linajes procedurales:** especies hermanas, fósiles, formas ancestrales, convergencias y extinciones reproducibles por semilla.
7. **Ciclo de vida completo:** estados juvenil/adulto/larva/espora/colonia, con nichos y conductas diferentes.
8. **Relaciones coevolutivas:** depredador-presa, hospedador-parásito, polinizador/planta (si existe esa biología), mutualistas y competencia.
9. **Personalidad emergente:** no un atributo aleatorio «agresividad 80» aislado; una combinación de necesidades, historia, percepción, temperamento y entorno.
10. **Narrativa ambiental:** restos y señales permiten reconstruir eventos ecológicos sin largos textos.
11. **Procedural audio:** cada especie/linaje/hábitat puede tener una firma construida desde parámetros y semillas, con reglas de mezcla y accesibilidad.
12. **Editor con consecuencias:** probar forma y partes en una simulación local antes de gastar recursos; mostrar trade-offs en vez de solo estadísticas.
13. **Historia planetaria:** cambios climáticos, impactos, erupciones, aislamiento, migraciones y extinciones cambian qué linajes sobreviven.
14. **Civilizaciones futuras:** grupos, refugios, herramientas, arquitectura, agricultura, domesticación y exploración espacial, cuando la evolución y el alcance lleguen a esos estadios.

## 11. Recomendaciones concretas por entrada (sin ampliar automáticamente el alcance)

### E007 — Audio
- El audio debe ser identidad y feedback, no solo música de fondo.
- Diferenciar ambientes por hábitat y eventos de juego.
- Preparar una convención de firmas sonoras para Eco/organismos sin prometer todavía un lenguaje complejo.
- Mantener control de volumen, mezcla y silencio; la aceptación auditiva corresponde al PO.
- Documentar procedencia/licencia de sonidos y síntesis.

### E008 — Narrativa y cinemáticas
- La historia debe explicar por qué el jugador comienza como una protocélula y qué es el Eco sin convertir el prólogo en exposición técnica.
- Evitar que la cinemática sea solo una secuencia de datos cósmicos. Debe crear escala, misterio, emoción y transición hacia la experiencia jugable.
- Mantener continuidad visual/sonora entre cinemática y control del jugador.
- Permitir saltar y revisar información sin romper la partida.
- Reexaminar la narrativa heredada de EON; conservar solo lo que encaje con la nueva identidad y registrar la decisión.

### E009 — Escalas y transición
- El descenso de escala debe ser una experiencia memorable, no un mero cambio de cámara.
- La semilla y la causalidad deben conservarse: el sitio que se ve desde órbita debe corresponder al hábitat donde termina el jugador.
- Usar señales visuales y sonoras para anticipar el hábitat y conectar escalas.
- No exigir simulación planetaria avanzada si basta una transición convincente y coherente con los datos.

### E010 — Mundo celular
- Diferenciar hábitats por mecánicas y condiciones, no solo por color.
- Los recursos deben tener distribución y comportamiento espacial legibles.
- Las corrientes, gradientes, luz, química y ciclos deben producir decisiones y rutas.
- Mantener arquitectura para N organismos, pero respetar el límite actual de ORIGIN 001; no introducir una población masiva de rivales IA sin aprobación.
- La experiencia debe premiar observación y experimentación, no solo llenar barras.
- Preparar contratos de datos que no bloqueen ciclos de vida, rasgos heredados, identidad de especie o agentes posteriores, solo si es barato y no desestabiliza.

### E011–E012 (referencia futura, no intervenir ahora)
- E011: organismo, locomoción, dieta, división y descendencia deben sentirse conectados; evitar presentar partes sin causa.
- E012: el editor debe conservar libertad creativa pero con ADN, costes de mantenimiento, desbloqueos, herencia, restricciones de estadio y consecuencias funcionales.
- La reproducción avanzada, filogenia completa, parasitismo jugable y ecosistemas de muchos agentes son propuestas de evolución del proyecto; no exigirlas dentro de E010.

## 12. Qué está haciendo que el prototipo pueda sentirse aburrido: hipótesis para comprobar

No afirmar que estas sean las causas definitivas; son hipótesis de diseño que deben probarse con el PO:
- el jugador tiene pocos verbos y decisiones con consecuencias perceptibles;
- el mundo parece escenario y no sistema autónomo;
- no hay suficiente feedback audiovisual de las acciones;
- las metas se expresan como barras y requisitos abstractos;
- falta sorpresa, riesgo, descubrimiento y recompensa;
- el ritmo se interrumpe entre menús, cinemáticas y juego;
- los sistemas se construyen por separado y todavía no generan situaciones emergentes;
- la criatura del jugador no tiene suficiente identidad y el entorno no le responde de forma memorable.

### Preguntas para Claude al revisar una build

1. ¿Qué puede hacer el jugador en los primeros 2 minutos que no sea moverse y recoger?
2. ¿Qué evento puede ocurrir sin que el jugador lo provoque?
3. ¿Qué criatura puede reconocer, evitar o responder al jugador?
4. ¿Qué cambio de una parte se nota inmediatamente en el movimiento, alimentación o supervivencia?
5. ¿Qué descubrimiento puede contar una historia sin un párrafo de explicación?
6. ¿Qué momento recordaría el PO después de cerrar el juego?
7. ¿Qué sistema produce una decisión interesante y cuál solo añade gestión?

## 13. Prioridad y clasificación de propuestas

- **P0 — preservar identidad y coherencia:** no seguir heredando automáticamente EON; respetar ciencia, semillas, contratos y alcance; no introducir cambios de visión sin PO.
- **P1 — experiencia inmediata:** feedback audiovisual, diferenciación real de hábitats, objetivos claros, agencia, transición y sensación de mundo vivo.
- **P2 — preparar arquitectura:** IDs de especie/linaje, rasgos heredados, señales, necesidades y agentes modulares si no encarece ni rompe el prototipo.
- **P3 — etapas posteriores:** población autónoma avanzada, árboles filogenéticos completos, parasitismo jugable, ciclos reproductivos detallados, crianza, granjas, construcción, civilizaciones y ecosistemas de gran escala.

Esta clasificación es propuesta de ChatGPT para ayudar al PO; no cambia prioridades aprobadas de TAREAS.md.

## 14. Criterios de aceptación de diseño (para revisar, no todos exigibles en E007–E010)

- La experiencia no se reduce a mover una célula y llenar recursos.
- Cada hábitat ofrece al menos una decisión o comportamiento que lo distingue.
- Audio, imagen, animación e interfaz comunican estados y eventos.
- La narrativa genera curiosidad y no contradice la lógica del mundo.
- Los organismos se comportan según sus capacidades, no como humanos miniatura.
- La evolución conserva parentesco y restricciones del linaje.
- Comer aporta materia/energía; no roba órganos como objetos sin mecanismo.
- Los virus/parásitos se distinguen de depredadores y organismos celulares.
- La semilla reproduce la misma historia generada cuando se usa la misma versión de reglas.
- Los límites de rendimiento se miden, no se presuponen.
- Las ideas aplazadas quedan registradas para no perderlas.

## 15. Fuentes de investigación y consultas exactas

### Fuentes biológicas

1. Rostøl, J. T. et al. (2026). “Revisiting the life cycle of temperate phages”. Nature Reviews Microbiology 24, 702–714. Publicado 20-may-2026. https://doi.org/10.1038/s41579-026-01318-7 — ciclos lítico/lisogénico, elementos móviles, transducción lateral y ecología de fagos.
2. “Biological foundations of successful bacteriophage therapy” (2022). EMBO Molecular Medicine. https://pmc.ncbi.nlm.nih.gov/articles/PMC9260219/ — ciclo lítico/lisogénico, conversión lisogénica y transducción.
3. NCBI Bookshelf, “Bacteriophages”, StatPearls. https://www.ncbi.nlm.nih.gov/books/NBK493185/ — fagos, especificidad de hospedador, ciclo lítico/lisogénico y transducción.
4. “Origins and evolution of biological novelty” (2023). PubMed PMID 37056155. https://pubmed.ncbi.nlm.nih.gov/37056155/ — innovación biológica, mutación, duplicación génica, intercambio genético, simbiosis e hibridación.
5. “Phages and the Evolution of Bacterial Pathogens: from Genomic Rearrangements to Lysogenic Conversion” (2004). Microbiology and Molecular Biology Reviews. https://journals.asm.org/doi/full/10.1128/mmbr.68.3.560-602.2004 — mecanismos genéticos y evolución bacteriana.
6. “Characteristics of phage-plasmids and their impact on microbial communities” (2024). https://pmc.ncbi.nlm.nih.gov/articles/PMC11652158/ — interacción de elementos móviles, carga parasítica y comunidades.

### Fuentes de diseño de videojuegos

7. GDC 2019, Charlie Cleveland, “The Design of Subnautica”. https://www.gdcvault.com/play/1025745/The-Design-of-Subnauticann — pilares de diseño, exploración, misterio, crafting, señales de radio y estructura de sandbox.
8. No Man’s Sky, “NEXT Update” (Hello Games). https://www.nomanssky.com/next-update/ — ejemplo oficial de fauna procedural, pathfinding, respuesta a alimentación, manadas, recursos por bioma y tecnología procedural.
9. No Man’s Sky, “Worlds Part I Update” (Hello Games). https://www.nomanssky.com/worlds-part-I-update/ — ejemplo de ampliación de variedad de criaturas y ecosistemas generados.
10. Documentos existentes del proyecto: DISENO_PROTOCELULA.md, DISENO_EDITOR_CRIATURA.md, ORIGIN_001.md, TAREAS.md, IDEAS.md, 005E, 005F, PR #23 y PR #24. Son referencias internas; sus propuestas siguen pendientes de aprobación/integración.

### Consultas exactas registradas en esta investigación

- bacteriophage life cycle lytic lysogenic transduction horizontal gene transfer review bacteria evolution
- microbial eukaryote parasitism host manipulation organelle acquisition endosymbiosis horizontal gene transfer review
- evolutionary novelty genetic variation mutation recombination gene duplication horizontal gene transfer developmental constraints review
- Maneater game mechanics evolution parts nutrients prey evolution gameplay official
- Slime Rancher ecology plorts diet largos behavior game mechanics official
- Subnautica creature AI ecosystem behavior design GDC talk
- No Man's Sky procedural generation seed creatures ecology official procedural generation

Las fuentes de fagos e innovación biológica respaldan los principios biológicos, no una mecánica de juego concreta. La charla GDC y las notas oficiales de No Man's Sky respaldan principios de diseño/funciones descritas por sus autores, no prueban que deban copiarse ni que sean viables en Godot/Moto G54.

## 16. Estado y límites

- Esta nota registra la insatisfacción y visión expresadas por el PO y las propuestas investigadas.
- No modifica el alcance aprobado de ORIGIN 001.
- No ordena rehacer E007, E008, E009 ni E010.
- No autoriza cambios de código/escenas/JSON/audio/recursos por ChatGPT antes de que el PO declare su turno.
- No declara implementados ni probados los sistemas propuestos.
- No se ha auditado aún en profundidad el comportamiento real de los bots de GENESIS/EON; se requiere revisar sus archivos e historial antes de atribuir causas concretas.
- No se han probado estas ideas en Godot ni medido en Moto G54.
- El PO conserva autoridad final sobre visión, prioridad, alcance, aceptación e integración.

**Mensaje final para Claude:** no hace falta convertir Ecos del Cosmos en todos estos juegos a la vez. La meta es entender qué emoción, mecánica o principio nos inspira de cada uno y transformarlo en algo propio, coherente con la biología del mundo y viable en el hardware objetivo. El PO quiere un juego que se sienta vivo, no una lista de sistemas técnicos.
