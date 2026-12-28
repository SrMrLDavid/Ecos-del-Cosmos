<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/Ecos_del_Cosmos_concepto_completo.txt @ docs/documento-colmena-auditoria-20261220. Blob SHA: 9b7def87e18e21f13df43121a73fea71d75bca92. Copia preservada sin cambiar su estado de autoridad. -->

ECOS DEL COSMOS — DOCUMENTO MAESTRO DE CONCEPTO Y REGISTRO HISTÓRICO
Versión consolidada: 1.0
Corte del registro: 11 de octubre de 2026, 10:32 p. m. (hora anotada por el desarrollador)
Motor de los prototipos actuales: Godot 4.7.2 · Windows · renderizador Compatibility
Archivo base revisado: Ecos_del_Cosmos_concepto_completo(5).txt

======================================================================
GUÍA DE LECTURA Y REGLAS DEL REGISTRO
======================================================================
Este archivo reúne la visión de diseño, las ideas añadidas durante la conversación, los borradores externos analizados, las decisiones técnicas, las pruebas que el desarrollador confirmó y el estado real de las Entradas 001–010. El contenido está reorganizado por temas para facilitar su consulta. Se eliminaron menciones nominales a videojuegos concretos usados como referencias, pero se conservaron las mecánicas, sensaciones y categorías de experiencia deseadas.

Convenciones importantes:
- CONFIRMADO POR PRUEBA DEL DESARROLLADOR: el usuario informó que lo ejecutó y describió el resultado o compartió una consola coherente con la prueba.
- PREPARADO / PENDIENTE DE PRUEBA: se entregó código o un proyecto, pero todavía no se informó una ejecución en Godot que lo confirme.
- IDEA / OBJETIVO FUTURO: diseño deseado, no una función implementada.
- PROTOTIPO AISLADO: escena de experimento que no sustituye al proyecto 2D principal.

Principio de veracidad: no se considerará terminada una mecánica porque exista código para ella. El estado del documento debe cambiar solo cuando se pruebe la función en el equipo de desarrollo. La revisión estática de un archivo no es lo mismo que ejecutar Godot.

ÍNDICE GENERAL
1. Identidad, alcance y estructura del universo
2. Inicio de la vida, crecimiento y muerte
3. Los Ecos, frecuencias, música reactiva y la Estática
4. Supervivencia, evolución, inteligencia artificial y reproducción
5. Construcción, agricultura, crianza y fabricación
6. Ciencia, ingeniería, química, biología y sistemas de conocimiento
7. Paleontología, arqueología, historia y epidemiología
8. Cataclismos, continuidad de los ecosistemas y control de poblaciones
9. Civilizaciones, colonización, terraformación, dimensiones y descubrimientos
10. Multijugador, convivencia y sociedad
11. Accesibilidad, filtros, bienestar y anomalías visuales controladas
12. Coherencia del mundo, economía, exploración científica y progresión
13. Identidad original: síntesis de las experiencias buscadas
14. Orden de desarrollo y visión global a largo plazo
15. Dirección artística ampliada: retro, dreamcore, liminal y surreal
16. Física, excavación y construcción inmersivas: metas y límites realistas
17. Criterios de ciencia y materiales
18. Arquitectura técnica y rendimiento
19. Análisis del prototipo HTML y de los tres fragmentos de código
20. Bitácora cronológica del desarrollo: Entradas 001–010
21. Pruebas técnicas y registros de consola destacados
22. Estado actual de los archivos y conservación de copias
23. Próxima sesión y hoja de ruta inmediata
24. Lista de principios que no deben perderse
25. Registro de cierre de la jornada

======================================================================
VISIÓN DE DISEÑO CONSOLIDADA
======================================================================
Los apartados siguientes reorganizan las ideas del documento conceptual recibido, conservando sus subtemas y sus límites cuando están expresados como aspiraciones y no como hechos técnicos ya realizados.


----------------------------------------------------------------------
1. IDENTIDAD, ALCANCE Y ESTRUCTURA DEL UNIVERSO
----------------------------------------------------------------------
«Ecos del Cosmos» es una propuesta de supervivencia, simulación de vida, evolución biológica, exploración espacial, construcción, investigación científica, colonización y multijugador persistente. Busca reunir en un universo original la creatividad de construcción, la vida cotidiana, el cuidado de criaturas, la evolución desde organismos simples, la supervivencia animal, la exploración de mundos procedurales, la domesticación, la investigación de enfermedades, la exploración oceánica y el misterio de ruinas, criaturas extraordinarias, jefes y dimensiones anómalas. Todos los nombres, diseños, criaturas, historias, reglas y sistemas deberán desarrollar identidad propia, sin copiar directamente contenido protegido;
La intención no será crear simplemente otro simulador de animales, otro juego de granjas o una aventura espacial convencional, sino un cosmos persistente y dinámico en el que cada jugador pueda comenzar siendo una forma de vida diminuta, sobrevivir, evolucionar, reproducirse, investigar, construir, crear tecnología, descubrir civilizaciones, levantar asentamientos, explorar planetas, viajar entre estrellas, terraformar mundos y llegar, si consigue los conocimientos y recursos necesarios, a transformar regiones enteras del universo, mientras se enfrenta a una naturaleza que no está diseñada exclusivamente para ayudarlo y que puede cambiar, extinguir especies, destruir hábitats y alterar el curso de sus planes;
Pese a la escala gigantesca de la idea, la base técnica del proyecto será un videojuego principalmente en dos dimensiones, con perspectiva aérea o top-down, movimiento libre por mapas amplios, arte de píxeles cuidadosamente diseñado, sprites expresivos, iluminación bidimensional, efectos de partículas y contrastes entre colores neón, tonos pastel, ambientes oscuros y paisajes cósmicos, de modo que la identidad visual no dependa de modelos tridimensionales pesados, sino de una dirección artística reconocible y de la combinación de luz, oscuridad, animaciones, sonido y comportamiento de las criaturas;
El diseño tendrá como objetivo funcionar en computadoras muy modestas, tomando como referencia un equipo con apenas 2 GB de memoria RAM, por lo que se priorizarán los sistemas modulares, la carga por segmentos o chunks, la generación procedimental, la reutilización inteligente de recursos, la simulación selectiva de entidades lejanas, el guardado eficiente, la reducción de efectos costosos y la generación de audio mediante síntesis cuando resulte conveniente, con la aspiración de mantener una instalación ligera que incluso pudiera rondar menos de 500 MB si el alcance final, los recursos y la implementación lo permiten, aunque ese tamaño y el rendimiento no se considerarán garantías automáticas, sino objetivos que deberán comprobarse mediante prototipos y pruebas reales;
El mundo estará organizado como un universo de galaxias, sistemas solares, estrellas, órbitas, planetas, lunas, regiones, continentes, biomas y ecosistemas, generados procedimentalmente mediante reglas que determinen su geografía, clima, gravedad, composición atmosférica, química, recursos, especies, historia y peligros, de modo que explorar un nuevo lugar no consista únicamente en cambiar el color del suelo, sino en encontrar un entorno que pueda alterar la forma de sobrevivir, la evolución de los organismos, el funcionamiento de las máquinas y las posibilidades de establecer una colonia;
Cada planeta podrá representarse como un mapa bidimensional enorme o como una colección conectada de regiones que se cargan según la posición del jugador, mientras los lugares lejanos se resumirán mediante simulaciones simplificadas para no consumir memoria innecesariamente, y el universo se sentirá mucho mayor que el área que la computadora mantiene activa;
Los viajes entre planetas y sistemas se realizarán mediante naves espaciales bidimensionales con libertad de movimiento, inspiradas en la sencillez de los juegos clásicos de naves, pero con navegación, combustible, masa, propulsión, órbitas, carga, comercio, reparaciones, exploración y riesgos propios, y al principio el jugador podría disponer únicamente de medios muy rudimentarios o carecer de una nave funcional, por lo que alcanzar otros mundos será una meta de progresión y no una ventaja gratuita;
El jugador podrá comerciar materiales, tecnología y frecuencias musicales puras, descubrir rutas, estudiar sistemas desconocidos y encontrar planetas habitables, inhabitables, oceánicos, desérticos, helados, volcánicos, tóxicos, radiactivos, gaseosos o afectados por anomalías, y cada lugar tendrá una combinación distinta de oportunidades y amenazas;
El universo no será completamente seguro ni estará obligado a conservar eternamente los lugares conocidos, pues habrá sucesos astronómicos capaces de transformar o destruir sistemas enteros, aunque la frecuencia de estos acontecimientos deberá equilibrarse para que el peligro genere historias memorables sin convertir la experiencia en una sucesión arbitraria de pérdidas inevitables;
El origen de la vida y de la música será uno de los grandes misterios narrativos, y el modo Historia conducirá al jugador a investigar qué relación existe entre los organismos luminosos, las frecuencias armónicas, la Estática, las antiguas civilizaciones, las ruinas repartidas por el cosmos y las fuerzas que parecen conectar la materia, la energía y la vida;
El protagonista podría ser una anomalía biológica o cósmica, una forma de vida recién surgida, un organismo que despierta en un lugar desconocido o un ser relacionado con un acontecimiento antiguo, pero la explicación definitiva se descubrirá progresivamente a través de hallazgos, experimentos, fósiles, registros, artefactos, señales, ruinas y relatos dispersos, sin entregar toda la verdad en una única introducción;
Además del modo Historia, existirá un modo de supervivencia libre o sandbox en el que el jugador podrá crear su propia trayectoria sin seguir obligatoriamente una misión principal, y el universo podrá ofrecer diferentes configuraciones de dificultad, duración del crecimiento, frecuencia de cataclismos, intensidad de la supervivencia, nivel de violencia, reglas de muerte y opciones de accesibilidad, procurando que las opciones elegidas definan claramente las condiciones de la partida;
Al comenzar, el lugar de aparición no estará necesariamente bajo el control del jugador, ya que el sistema podrá asignarle aleatoriamente una galaxia, un sistema, un planeta y un bioma, con la posibilidad de despertar en un paraíso rico en alimento o en un ambiente extremadamente hostil, como una región helada, un desierto, una zona volcánica, un océano profundo o un territorio contaminado por radiación, aunque podrán contemplarse opciones de configuración o servidores con reglas diferentes para quienes prefieran elegir su punto de inicio;
Esta aleatoriedad hará que cada comienzo sea una historia diferente y obligará a observar el entorno antes de actuar, porque una estrategia que funciona en un planeta podría ser inútil o mortal en otro;

----------------------------------------------------------------------
2. INICIO DE LA VIDA, CRECIMIENTO Y MUERTE
----------------------------------------------------------------------
El ciclo vital podrá comenzar de varias formas según la biología de la especie, la configuración de la partida y el linaje del organismo: una especie ovípara podrá comenzar dentro de un huevo colocado en un nido, siguiendo una mecánica de incubación en la que la temperatura, la humedad, la protección y los recursos influyan en la eclosión;
Una especie vivípara o equivalente podrá nacer mediante un saco vital, un progenitor o una estructura orgánica de gestación, con necesidades nutricionales y térmicas acordes con su fisiología;
Y el comienzo más elemental permitirá controlar una célula, partícula de luz u organismo microscópico dentro de fluidos primigenios, donde será necesario buscar compuestos básicos, aminoácidos, energía y frecuencias compatibles para formar tejidos y desarrollar las primeras estructuras;
En cualquiera de estas fases, el jugador podrá encontrarse indefenso, y deberá aprender a alimentarse, ocultarse, detectar peligros, conservar energía y sobrevivir hasta alcanzar una etapa más avanzada;
La experiencia de crecimiento abarcará el ciclo de nacer, buscar alimento, evitar depredadores, madurar y formar una familia o manada, ampliándolo para incluir organismos microscópicos, criaturas extraterrestres, especies inteligentes y formas de vida capaces de viajar por el espacio;
El crecimiento podrá transcurrir en tiempo real dentro de la partida y estará condicionado por la alimentación, el descanso, el ambiente, las heridas, las enfermedades, la genética y la seguridad, de manera que alcanzar la adultez sea un proceso que implique decisiones y riesgos;
La muerte podrá tener consecuencias muy severas en los modos de supervivencia extrema, incluso una modalidad de muerte permanente o permadeath en la que perder al organismo signifique perder su progreso individual y reaparecer en una galaxia distante, con un nuevo comienzo y sin una vía sencilla para regresar al planeta original, especialmente si el jugador no posee combustible, tecnología de navegación o información sobre la ruta;
Para evitar que las reglas sean confusas, la muerte permanente deberá distinguirse de las opciones de reaparición, herencia, recuperación o continuidad que cada servidor decida permitir, y las reglas se comunicarán claramente antes de iniciar una partida;

----------------------------------------------------------------------
3. LOS ECOS, FRECUENCIAS, MÚSICA REACTIVA Y LA ESTÁTICA
----------------------------------------------------------------------
El mundo estará habitado por organismos convencionales, criaturas extraterrestres y los llamados Ecos, seres compuestos de luz, vibración, sonido y estructuras energéticas cuya biología se relacionará con frecuencias armónicas, resonancia y condiciones ambientales;
Estos seres no serán únicamente objetos coleccionables, sino organismos con necesidades, conductas, etapas de desarrollo, preferencias, relaciones ecológicas, compatibilidades genéticas y posibles funciones dentro de los ecosistemas;
Algunos podrán alimentarse de luz ambiental, otros de minerales, compuestos químicos, plantas bioluminiscentes, energía sonora, materia orgánica o de otros organismos, y sus relaciones formarán cadenas alimenticias que el jugador podrá estudiar y alterar con consecuencias reales para el equilibrio del entorno;
Las frecuencias musicales actuarán como una parte central de la ecología: determinadas especies responderán a tonos específicos, otras se comunicarán mediante patrones rítmicos, algunas buscarán frecuencias compatibles para reproducirse y otras podrían utilizar sonidos para defender su territorio, localizar alimento, atraer compañeros o advertir sobre amenazas;
El jugador podrá producir, registrar, combinar y modificar sonidos con herramientas, instrumentos, órganos biológicos o dispositivos de resonancia para atraer Ecos salvajes, comunicarse con ciertas criaturas, abrir mecanismos antiguos, detectar anomalías y resolver problemas ambientales;
En lugar de limitar la captura a atacar o lanzar un objeto, la interacción principal con muchas especies consistirá en descubrir qué frecuencia las atrae, qué ritmo les resulta seguro, qué recursos necesitan y cómo aproximarse sin asustarlas, aunque algunas criaturas hostiles exigirán preparación, contención o combate;
La música no será un simple acompañamiento colocado encima del mundo, sino un sistema reactivo que cambie con la región, las especies cercanas, los Ecos criados en la base, las condiciones ambientales, las acciones del jugador, el estado del ecosistema y la presencia de la Estática;
Cada criatura podrá aportar una capa sonora, como percusión, bajo, melodía, textura ambiental, armonía o efectos, y una colección de especies en una granja o santuario podrá producir una composición dinámica que evolucione con la actividad del lugar;
Al reunir diferentes especies, el jugador no solo observará crecer su colección, sino que escuchará cómo su propio entorno adquiere una identidad musical;
Los sonidos podrán sintetizarse mediante sistemas de audio ligeros para disminuir el tamaño de los archivos y permitir combinaciones variables, pero la síntesis deberá diseñarse para que las mezclas sean agradables y legibles, evitando que demasiadas fuentes simultáneas produzcan ruido incontrolable;
Las frecuencias puras y otros recursos obtenidos de los Ecos servirán como materiales para elaborar herramientas, instrumentos, componentes electrónicos, defensas, motores, trajes, dispositivos de exploración, tecnologías médicas y naves, de modo que la música tenga utilidad económica, científica, biológica y narrativa;
El juego combinará una atmósfera de calma, belleza y descubrimiento con momentos de terror, violencia y supervivencia extrema, y ese contraste será intencional: cuando el jugador esté en una base segura, cuidando criaturas, cultivando plantas luminosas, investigando o escuchando las melodías del ecosistema, el ambiente podrá sentirse acogedor, colorido, tranquilo y casi contemplativo, con tonos pastel, luces suaves y composiciones relajantes;
Sin embargo, si un depredador alfa irrumpe en el asentamiento, una enfermedad se propaga, una criatura resulta gravemente herida o la Estática invade el lugar, la música se desafinará, se volverá industrial, pesada, disonante o incluso desaparecerá, mientras la iluminación, las animaciones y los colores expresarán la pérdida de armonía;
En las configuraciones que permitan violencia gráfica, los enfrentamientos podrán representarse con criaturas dañadas, fluidos bioluminiscentes, heridas visibles y consecuencias físicas grotescas, con un nivel de crudeza ajustable, pero la violencia tendrá una función dentro de la supervivencia y no será solamente un espectáculo;
Las criaturas podrán resultar heridas, huir, quedar debilitadas o morir, y los daños afectarán la relación entre el jugador, el ecosistema y la banda sonora;
La Estática será una de las principales amenazas y una fuerza central de la historia: una anomalía que interfiere con la música, consume o distorsiona la energía de los Ecos, altera hábitats, corrompe organismos, apaga fuentes luminosas y puede propagarse por determinadas regiones;
Las zonas afectadas serán peligrosas porque podrán debilitar estructuras, alterar el comportamiento de las criaturas, impedir ciertas comunicaciones, dañar dispositivos y volver inestables los recursos que dependen de frecuencias armónicas;
Durante la noche, en ciertas estaciones o bajo condiciones cósmicas particulares, la Estática podrá intensificarse y atacar las bases, obligando al jugador a construir muros de resonancia, refugios, barreras, generadores, sistemas de alarma y mecanismos de protección;
La Estática ejercerá una presión de supervivencia mediante incursiones, criaturas nocturnas y biomas corruptos, pero su identidad propia será sonora y biológica;
Defenderse exigirá recolectar notas musicales puras, investigar nuevas frecuencias, reparar dispositivos, alimentar a las criaturas protectoras y aprender qué formas de Estática afectan a cada especie;
No todas las anomalías tendrán que resolverse mediante combate, pues algunas podrán contenerse, estudiarse, neutralizarse o evitarse, y comprenderlas será parte del progreso científico;

----------------------------------------------------------------------
4. SUPERVIVENCIA, EVOLUCIÓN, INTELIGENCIA ARTIFICIAL Y REPRODUCCIÓN
----------------------------------------------------------------------
La supervivencia dependerá de variables que el jugador tendrá que aprender a manejar, como hambre, sed, energía, temperatura, descanso, lesiones, toxicidad, presión, exposición a radiación, oxígeno, composición de la atmósfera y compatibilidad del organismo con el entorno;
Los indicadores se adaptarán a la especie, ya que no todos los seres necesitarán respirar oxígeno, beber agua líquida, conservar la misma temperatura o alimentarse de materia orgánica;
Una criatura acuática podría necesitar branquias y presión apropiada, una especie adaptada al vacío podría tolerar condiciones que matarían a otras, y un organismo de un planeta tóxico podría depender de compuestos que resulten dañinos para un visitante;
El diseño deberá permitir que el jugador descubra estas necesidades mediante observación, herramientas científicas, experimentos y registros, en lugar de obligarlo a memorizar una única receta universal;
Las especies podrán evolucionar por selección, mutación y herencia, y el jugador podrá modificar su propio organismo mediante un sistema modular de evolución por partes, adaptado a una simulación bidimensional y ampliable a otras perspectivas;
Al principio se podrán desarrollar estructuras simples y, a medida que se obtengan recursos y conocimientos, se podrán incorporar o modificar órganos, patas, alas, aletas, branquias, receptores sensoriales, caparazones, estructuras de almacenamiento, órganos de resonancia, sistemas respiratorios y adaptaciones para distintas presiones, temperaturas, atmósferas y niveles de gravedad;
Cada modificación tendrá ventajas, limitaciones y costes biológicos, energéticos o genéticos, por lo que no habrá una criatura perfecta para todos los ambientes;
Unas alas podrán permitir planear o volar si la gravedad, la atmósfera, la masa y la musculatura lo hacen viable, unas patas podrán aumentar la velocidad terrestre a costa de otros recursos, las branquias permitirán aprovechar entornos acuáticos, y determinados receptores podrán detectar sonidos, vibraciones, campos electromagnéticos, calor, rastros químicos o movimiento;
También podrán existir mutaciones extraordinarias, como exoesqueletos reforzados o estructuras de origen mineral o tecnológico, pero sus posibilidades deberán responder a las reglas del universo y a los materiales disponibles;
El sistema de evolución podrá representar visualmente los cambios del organismo y mantener un registro de su historia, de modo que la forma actual sea consecuencia de su linaje, sus adaptaciones y las decisiones tomadas;
Las criaturas salvajes y los Ecos no controlados por jugadores tendrán una inteligencia artificial autónoma, con rutinas de alimentación, huida, caza, descanso, migración, defensa territorial, búsqueda de pareja, construcción de nidos, crianza y adaptación al ambiente;
No estarán inmóviles esperando a que el jugador llegue, sino que el ecosistema continuará funcionando de forma simplificada incluso cuando el jugador se encuentre lejos, dentro de los límites que permita el rendimiento;
Algunas especies formarán manadas, colonias, enjambres, familias o tribus, y las especies más inteligentes podrán recolectar recursos, fabricar herramientas rudimentarias, construir refugios, defender sus territorios, establecer rutas, comerciar y recordar interacciones anteriores;
Si el jugador ayuda a una tribu, podrá conseguir confianza, aliados, intercambios o acceso a conocimientos, mientras que si la ataca podrá generar hostilidad y provocar persecuciones o represalias;
La memoria social no tendrá que almacenar cada acción para siempre, sino registrar de manera eficiente sucesos relevantes, como agresiones, rescates, intercambios, invasiones o señales de confianza;
La inteligencia artificial podrá buscar parejas compatibles mediante señales, genética y frecuencias, reproducirse y mantener poblaciones sin intervención directa del jugador, lo que dará la sensación de un mundo vivo;
Sin embargo, para que la simulación no se vuelva inmanejable, las entidades lejanas tendrán comportamientos resumidos y solo las criaturas cercanas o importantes para la partida ejecutarán la simulación completa;
La reproducción permitirá formar familias, manadas, parejas y colonias con otros jugadores o con personajes controlados por la inteligencia artificial, siempre de acuerdo con la biología de cada especie;
Los descendientes heredarán una combinación de características de sus progenitores, con rasgos dominantes, recesivos, variables y mutaciones posibles, y su aspecto, necesidades, habilidades y tolerancias dependerán de la genética y del entorno;
Los sistemas de reproducción se representarán sin contenido sexual explícito y se centrarán en la compatibilidad, la gestación, la incubación, el cuidado, la herencia y la supervivencia de las crías;
El jugador podrá proteger huevos, sacos vitales, nidos o estructuras de gestación, proporcionar alimento, controlar temperatura y humedad cuando corresponda y ayudar a los jóvenes a superar sus primeras etapas;
En ciertas partidas, las crías podrán ser personajes controlados por la inteligencia artificial, miembros de una familia persistente, nuevos organismos disponibles para el jugador o puntos de continuidad permitidos por las reglas del servidor;
También podrán existir vínculos entre familias de distintos jugadores, colonias compartidas y redes de parentesco, con controles claros sobre la propiedad, el consentimiento para compartir recursos y la privacidad de la información social;
La reproducción no se limitará a producir más criaturas, porque afectará a la genética, el equilibrio ecológico, la herencia de habilidades, la música del asentamiento y la continuidad de las comunidades;

----------------------------------------------------------------------
5. CONSTRUCCIÓN, AGRICULTURA, CRIANZA Y FABRICACIÓN
----------------------------------------------------------------------
Al alcanzar un grado suficiente de desarrollo, el jugador podrá reclamar territorio y construir una base mediante un sistema de colocación libre sobre una cuadrícula o una combinación de piezas, con muros, suelos, techos, puertas, plataformas, trampas, defensas, iluminación, almacenamiento, estaciones de trabajo, laboratorios, generadores, corrales acústicos, refugios, granjas, talleres y hangares;
Las estructuras estarán sujetas a las reglas del material, el peso, el soporte, la gravedad, la presión y las condiciones ambientales, por lo que una construcción en un planeta con gravedad elevada o atmósfera corrosiva exigirá diseños distintos de los empleados en un mundo templado;
Los jugadores podrán comenzar con herramientas y refugios primitivos, aprender a procesar recursos, construir máquinas y pasar progresivamente de una vida elemental a asentamientos complejos, instalaciones industriales, ciudades, estaciones orbitales y colonias planetarias;
El sistema de construcción combinará planos prediseñados y diseño libre: los planos serán guías didácticas que permitirán fabricar estructuras, herramientas, armas, vehículos y máquinas funcionales sin exigir que el jugador conozca desde el principio toda la ingeniería, y podrán mostrar qué materiales se necesitan, qué función cumple cada pieza y qué limitaciones tiene el diseño;
Una vez comprendidos los principios, el jugador podrá modificar el plano o crear una solución propia, y el sistema comprobará si el resultado es viable mediante reglas físicas y químicas;
Las armas, herramientas y máquinas encontradas en distintas regiones podrán tener diseños, materiales, colores y acabados distintos según la cultura, el planeta o la época en que fueron creadas, y cada variante podrá incluir información histórica que contribuya al lore del mundo;
Por ejemplo, una herramienta básica podrá parecer orgánica y bioluminiscente en un planeta dominado por los Ecos, mientras que un objeto funcionalmente equivalente podrá verse oxidado, industrial o rudimentario en un asentamiento abandonado;
Estas variaciones visuales deberán acompañarse de diferencias justificadas por los materiales o la historia, y no serán únicamente cambios superficiales;
La agricultura y la crianza se centrarán en plantas bioluminiscentes, cultivos adaptados a los distintos planetas y corrales diseñados para criaturas sonoras, aunque también podrán existir plantas convencionales o recursos alimenticios adecuados para otras especies;
El jugador podrá sembrar, regar, fertilizar, cosechar, estudiar las necesidades de cada planta, construir invernaderos y desarrollar cultivos que produzcan alimento, compuestos químicos, fibras, pigmentos, energía, medicinas o materiales de construcción;
Las plantas y los Ecos interactuarán entre sí, de manera que algunas especies puedan mejorar el entorno, atraer polinizadores, generar frecuencias beneficiosas o proteger el suelo, mientras que otras compitan por luz, agua, nutrientes o espacio;
Los corrales acústicos permitirán mantener criaturas en condiciones adecuadas, pero deberán contar con alimento, espacio, seguridad, compatibilidad y enriquecimiento ambiental para evitar que la crianza sea una tarea puramente mecánica;
Al cuidar Ecos, el jugador podrá obtener notas musicales puras u otros recursos mediante métodos compatibles con la biología de cada especie, sin que todas las criaturas tengan que producir el mismo material ni funcionar como máquinas idénticas;
El objetivo será crear una relación entre producción, investigación, bienestar de los organismos, diseño del asentamiento y defensa contra la Estática;
Los recursos servirán para fabricar instrumentos, dispositivos de resonancia, ropa, trajes de protección térmica, herramientas, armas, componentes electrónicos, vehículos, motores, estructuras, equipos médicos, laboratorios y piezas para naves espaciales;
El avance tecnológico abarcará desde técnicas primitivas y herramientas simples hasta metalurgia, química, electricidad, mecánica, electrónica, biotecnología, genética, medicina avanzada, robótica, exploración orbital, propulsión espacial, colonización y terraformación;
No será obligatorio seguir una única ruta lineal, porque una civilización o un jugador podrá especializarse en agricultura, ingeniería, investigación biológica, comercio, exploración, combate, arqueología, música, medicina o construcción, y combinar sus conocimientos con los de otros;

----------------------------------------------------------------------
6. CIENCIA, INGENIERÍA, QUÍMICA, BIOLOGÍA Y SISTEMAS DE CONOCIMIENTO
----------------------------------------------------------------------
El sistema científico será una de las características más importantes del videojuego y convertirá la experimentación en una mecánica práctica, de modo que aprender física, química, biología, genética, ecología, medicina, epidemiología, astronomía, paleontología, arqueología e ingeniería permitirá resolver problemas reales dentro del mundo;
No se pretende que cada ecuación sea una reproducción perfecta de un laboratorio universitario, sino que las reglas sean coherentes, comprensibles y lo bastante fundamentadas para que el jugador pueda formular hipótesis, realizar pruebas, interpretar resultados y mejorar sus diseños;
En ingeniería mecánica, el jugador podrá construir vehículos pieza por pieza, elegir materiales, ubicar motores, ruedas, transmisiones, ejes, suspensiones, baterías, depósitos, alas, hélices y sistemas de control, y el juego evaluará aspectos como masa, centro de gravedad, torque, relación de transmisión, tracción, estabilidad, resistencia, consumo energético y distribución de cargas;
Si un vehículo está mal equilibrado, podrá perder estabilidad o volcar, mientras que un diseño bien calculado podrá desplazarse con mayor eficacia;
Para fabricar aviones, planeadores o vehículos voladores será necesario considerar sustentación, resistencia aerodinámica, densidad del aire, superficie alar, potencia, peso y condiciones atmosféricas, y un diseño viable en un planeta podría no funcionar en otro;
Los submarinos deberán considerar flotabilidad, presión, sellado, reserva de energía y profundidad, y los vehículos terrestres necesitarán adaptarse al terreno, la gravedad y la adherencia;
La construcción de cohetes y naves exigirá investigar propulsión, empuje, masa, combustible, gestión térmica, navegación y resistencia estructural;
La química tendrá una función real en la elaboración de materiales, combustibles, medicamentos, fertilizantes, reactivos, baterías, aleaciones y sistemas de soporte vital;
El jugador podrá estudiar los elementos de la tabla periódica, combinar sustancias y aprender que las proporciones, la temperatura, la presión y la compatibilidad de los materiales determinan el resultado de una reacción;
Los combustibles espaciales, por ejemplo, requerirán mezclas y condiciones adecuadas, y el juego representará los riesgos de los diseños mal planteados mediante fallos, daños, pérdida de eficiencia o accidentes, con reglas claras que permitan aprender de ellos;
Estas interacciones serán simulaciones educativas dentro del videojuego, con una abstracción apropiada para la jugabilidad, no instrucciones para realizar experimentos peligrosos en el mundo real;
La biología y la genética permitirán estudiar la herencia de rasgos, la estructura de los organismos, las adaptaciones y los efectos de mutaciones, mientras que los laboratorios podrán analizar muestras de especies, tejidos, fósiles, microorganismos, sustancias desconocidas y organismos afectados por la Estática;
El jugador podrá diseccionar virtualmente muestras con fines científicos, identificar estructuras, comparar genomas, detectar compatibilidades, investigar resistencias ambientales y diseñar tratamientos o adaptaciones;
Los órganos nuevos no aparecerán por arte de magia, sino que requerirán recursos, conocimientos y una explicación interna basada en la bioquímica o en las tecnologías disponibles;
El árbol tecnológico y científico funcionará como una red de conocimientos interconectados en la que un descubrimiento puede desbloquear varios caminos, de modo que entender una aleación permita mejorar herramientas y naves, estudiar microorganismos facilite la medicina, analizar sonidos ayude a comprender los Ecos y dominar la astronomía permita anticipar cataclismos;
También existirá un sistema de clasificación taxonómica que registre todas las especies conocidas y las ordene de acuerdo con sus características biológicas, bioquímicas y evolutivas, utilizando categorías como dominios, reinos, filos y otros niveles cuando resulten útiles para la clasificación ficticia;
Al descubrir una criatura nueva, el sistema podrá analizar sus rasgos, su composición, su alimentación, su forma de reproducción, sus relaciones ecológicas, sus debilidades, sus adaptaciones y los materiales que produce, y la incorporará al catálogo científico con una ficha que se ampliará a medida que se realicen nuevas investigaciones;
Podrán existir organismos que recuerden a artrópodos, hongos, plantas, animales, formas de vida basadas en minerales o especies que no encajen en categorías conocidas, por lo que el catálogo podrá crear ramas ficticias justificadas por la bioquímica del universo, como artrópodos espaciales o siliciohongos;
El árbol de habilidades representará la llamada «ciencia de lo imposible», es decir, fenómenos que a primera vista parecen magia, pero que en el universo del juego se explican mediante órganos especializados, resonancia, energía, física avanzada o tecnologías que todavía no se comprenden;
Algunas criaturas podrán manipular calor, campos magnéticos, materiales, agua, electricidad, gravedad, luz o sonido mediante estructuras biológicas o dispositivos, y los jugadores podrán investigar cómo funcionan esas capacidades, qué energía consumen, cuáles son sus límites y qué riesgos implican;
El control del fuego podría relacionarse con procesos termoquímicos, calor y combustión;
La manipulación de minerales podría depender de campos magnéticos, fuerzas mecánicas o tecnologías capaces de mover determinados materiales;
Las habilidades sónicas podrían emitir vibraciones para localizar objetos, comunicarse, alterar materiales bajo condiciones específicas o favorecer procesos biológicos;
Y las habilidades relacionadas con agua, electricidad y gravedad requerirán modelos propios, costes y restricciones para que no se conviertan en poderes ilimitados;
La palabra «magia» podrá utilizarse culturalmente por personajes que no comprendan estos fenómenos, pero el jugador podrá descubrir que muchas de esas capacidades son formas de ciencia avanzada, aunque ciertos misterios del universo permanezcan sin resolver hasta etapas posteriores;
El juego tendrá varios árboles explicativos accesibles desde una terminal, dispositivo o interfaz holográfica de la base, evitando saturar la pantalla principal;
El árbol tecnológico mostrará la evolución de herramientas y máquinas desde los recursos básicos hasta los motores espaciales avanzados;
El árbol taxonómico mostrará las relaciones entre las especies;
El árbol de habilidades describirá las capacidades biológicas, tecnológicas y de resonancia;
El árbol familiar mostrará los progenitores, descendientes y rasgos heredados;
El árbol filogenético representará el origen evolutivo del organismo y las ramificaciones producidas por sus mutaciones;
Y el árbol epidemiológico registrará las enfermedades, infecciones, cambios patológicos, respuestas inmunitarias y tratamientos que el jugador haya investigado;
El jugador podrá alternar entre una vista de linaje directo, centrada en padres, hijos y herencia, y una vista evolutiva, centrada en los antepasados biológicos y las transformaciones acumuladas;
Estas herramientas convertirán el conocimiento reunido en una memoria visual del progreso y ayudarán a comprender las consecuencias de las decisiones;

----------------------------------------------------------------------
7. PALEONTOLOGÍA, ARQUEOLOGÍA, HISTORIA Y EPIDEMIOLOGÍA
----------------------------------------------------------------------
La paleontología y la arqueología serán esenciales para descubrir el pasado del universo, ya que bajo la superficie de los planetas podrán encontrarse fósiles, huesos, huellas, restos de organismos extintos, herramientas antiguas, ciudades enterradas, naves abandonadas, laboratorios destruidos, artefactos y registros de civilizaciones desaparecidas;
Al excavar bloques o capas geológicas, el jugador podrá encontrar restos que ayuden a reconstruir ecosistemas antiguos, obtener muestras genéticas o descubrir tecnologías perdidas, y ciertos fósiles podrán permitir estudiar, recrear o clonar especies extintas cuando existan muestras suficientes y las reglas biológicas lo permitan;
No todos los restos tendrán que ser útiles para fabricar objetos, porque algunos servirán principalmente para comprender la historia, completar el catálogo científico o revelar información narrativa;
El lore estará fragmentado deliberadamente entre planetas, galaxias, ruinas y restos arqueológicos, de modo que ningún mundo posea por sí solo la historia completa;
Si un planeta sufre una catástrofe, sus archivos y artefactos importantes no desaparecerán necesariamente sin dejar rastro, sino que determinados fragmentos podrán quedar sepultados, escapar a la órbita, dispersarse como escombros o convertirse en meteoritos que alcancen otros planetas;
De esta forma, un cataclismo podrá transformar un escenario arqueológico y llevar sus pistas a regiones lejanas, obligando a los jugadores a rastrear, excavar, comparar y reconstruir la historia a través de descubrimientos dispersos;
La trama principal será, en parte, una búsqueda de la verdad a escala cósmica, parecida a un gran misterio compuesto por numerosas piezas, en el que las respuestas se encuentren al conectar descubrimientos separados y no únicamente al derrotar al jefe final;
El juego incorporará enfermedades, parásitos, mutaciones patógenas y brotes epidemiológicos con un enfoque de simulación científica;
Las infecciones tendrán formas de transmisión, huéspedes compatibles, periodos de incubación, síntomas, efectos sobre el comportamiento, posibles mutaciones y respuestas inmunitarias, y no todos los organismos serán susceptibles a todos los patógenos;
Una enfermedad adaptada a una especie podría no infectar a otra debido a diferencias genéticas, celulares, bioquímicas, fisiológicas o ambientales, y el jugador deberá estudiar estas diferencias antes de entender cómo se propaga una infección entre planetas;
Los viajes espaciales podrán trasladar patógenos entre comunidades, de modo que una enfermedad adquirida en un mundo pueda representar un riesgo para una colonia distante, pero el contagio dependerá de la compatibilidad biológica y de las condiciones de transmisión;
El jugador podrá construir laboratorios médicos, analizar muestras, identificar agentes causales, investigar tratamientos, desarrollar vacunas o medidas preventivas dentro de las reglas ficticias y gestionar cuarentenas para evitar brotes;
Podrán existir enfermedades extraordinarias inspiradas en leyendas de vampirismo o zombificación, reinterpretadas como fenómenos biológicos ficticios y no como poderes mágicos automáticos;
Un síndrome parecido al vampirismo podría relacionarse, dentro de la ficción, con alteraciones metabólicas, sensibilidad a ciertas longitudes de onda, problemas en el procesamiento de sustancias o necesidades fisiológicas anómalas, mientras que una condición semejante a la zombificación podría deberse a un parásito ficticio que altere el sistema nervioso y el comportamiento;
Estas ideas se presentarán como biología inventada del universo, sin afirmar que enfermedades reales como la rabia, la porfiria o los hongos conocidos conviertan realmente a las personas en vampiros o zombis;
La investigación médica deberá considerar que tratar una enfermedad no siempre significa eliminarla de inmediato, y algunas crisis requerirán recopilar muestras, identificar el modo de transmisión, desarrollar tratamientos, proteger a la población y comprender las condiciones que favorecen la propagación;
Las amenazas biológicas podrán generar misiones, dilemas de gestión y cambios en los ecosistemas, pero deberán existir opciones de accesibilidad y configuraciones para reducir o desactivar ciertos contenidos si el jugador lo prefiere;

----------------------------------------------------------------------
8. CATACLISMOS, CONTINUIDAD DE LOS ECOSISTEMAS Y CONTROL DE POBLACIONES
----------------------------------------------------------------------
El universo también incluirá desastres naturales y cósmicos capaces de transformar el mapa, alterar poblaciones, destruir asentamientos o modificar rutas;
Entre ellos habrá terremotos que agrieten el terreno bidimensional y dañen estructuras, erupciones volcánicas que destruyan cultivos y corrales, inundaciones y maremotos que afecten continentes costeros, tormentas extremas, incendios, cambios climáticos, impactos de asteroides, radiación, anomalías atmosféricas y fenómenos gravitatorios;
A escala espacial, podrán producirse supernovas que vuelvan inhabitable o destruyan un planeta cercano, colisiones planetarias que modifiquen la geografía, las órbitas o la gravedad, y agujeros negros capaces de alterar o absorber materia de un sistema;
Estos acontecimientos deberán ser raros, anunciados cuando sea razonable mediante señales científicas y narrativas, y gestionados de manera que su peligrosidad resulte comprensible sin perder el elemento de sorpresa;
El jugador podrá estudiar las señales, construir refugios, evacuar poblaciones, almacenar recursos, preparar naves o arriesgarse a permanecer para rescatar organismos y artefactos;
La pérdida de una base o de un planeta podrá ser un acontecimiento dramático que cree una historia memorable, no solo una penalización arbitraria;
En los modos más extremos, un cataclismo podrá destruir el organismo del jugador y activar la muerte permanente, enviándolo a un punto de inicio muy lejano, lo que hará que regresar al lugar anterior resulte casi imposible si no se conservan rutas, naves o recursos adecuados;
Aun así, los objetos narrativos importantes podrán sobrevivir de alguna manera física cuando tenga sentido, por ejemplo dispersos en restos orbitales, ruinas o meteoritos, para que la destrucción del mundo no borre necesariamente todos los rastros de su pasado;
Como el universo incluirá poblaciones de inteligencia artificial que se reproducen, construyen y se desplazan, el diseño tendrá que controlar el crecimiento de entidades y evitar que la simulación se sature en computadoras modestas;
La propuesta contempla que, cuando un planeta alcance una carga excesiva de entidades, el sistema pueda introducir cataclismos o cambios ambientales que reduzcan las poblaciones y liberen recursos de simulación, presentándolos como acontecimientos naturales o cósmicos dentro del mundo;
Sin embargo, estos eventos no deberán activarse como una solución invisible y arbitraria que castigue al jugador por razones técnicas, sino que tendrán que formar parte de un sistema controlado, con límites poblacionales, simulación de baja resolución para criaturas lejanas, migraciones, competencia por recursos, extinciones naturales, ciclos ecológicos y, cuando sea necesario, reglas transparentes para mantener el rendimiento;
Así se podrá conservar la sensación de un ecosistema dinámico sin permitir que la cantidad de organismos crezca indefinidamente;

----------------------------------------------------------------------
9. CIVILIZACIONES, COLONIZACIÓN, TERRAFORMACIÓN, DIMENSIONES Y DESCUBRIMIENTOS
----------------------------------------------------------------------
Cuando el jugador haya avanzado lo suficiente, podrá desarrollar tecnologías de colonización, administrar asentamientos, crear redes comerciales, fundar comunidades, construir estaciones orbitales, establecer alianzas y competir por territorios;
La colonización podrá comenzar con un refugio pequeño y llegar hasta ciudades, regiones o países enteros dentro de un planeta, siempre que el sistema de escala y gestión lo permita;
Los jugadores podrán establecer tributos, intercambiar recursos, negociar acuerdos, defender fronteras y administrar rutas de suministro, aunque la conquista y la dominación deberán convivir con alternativas pacíficas como el comercio, la cooperación científica, la diplomacia, la exploración compartida y la creación de reservas ecológicas;
Las naciones, tribus o facciones controladas por la inteligencia artificial podrán tener culturas, tecnologías, objetivos, recursos, alianzas, territorios y respuestas diferentes ante las acciones del jugador;
Un jugador que domine tecnologías avanzadas podrá usar ejércitos de unidades de inteligencia artificial, sistemas defensivos o armas de resonancia para conquistar o proteger territorios, mientras que otro podrá convertirse en comerciante, investigador, explorador o cuidador de ecosistemas;
La progresión no tendrá que obligar a todos a participar en guerras, y los servidores podrán establecer reglas sobre conflictos, propiedad territorial, protección de principiantes y cooperación;
La terraformación será una de las metas tecnológicas de mayor escala y permitirá transformar gradualmente planetas muertos, congelados, tóxicos o radiactivos para hacerlos más aptos para determinadas formas de vida;
Mediante megamáquinas, plantas industriales, reactores, sistemas de procesamiento y tecnologías químicas, los jugadores podrán alterar parcialmente la composición atmosférica, la presión, la temperatura, la disponibilidad de agua, la distribución de gases, el clima y la superficie;
Podrán sembrar plantas bioluminiscentes, introducir especies cuidadosamente seleccionadas y construir hábitats para atraer o crear ecosistemas de nuevos tipos;
Terraformar no será un botón instantáneo que convierta cualquier mundo en un paraíso, sino un proyecto prolongado que exija energía, materiales, conocimiento, mantenimiento y evaluación de las consecuencias ecológicas;
Una intervención equivocada podrá producir condiciones inestables, desplazar especies autóctonas, provocar desequilibrios o crear nuevos riesgos, por lo que la ecología será tan importante como la ingeniería;
En fases tecnológicas avanzadas, la manipulación de resonancias podrá permitir fenómenos extraordinarios, como alterar ciertas propiedades de materiales, modificar campos o influir en la gravedad, pero cada aplicación tendrá un coste, un alcance y límites definidos;
Los portales y las dimensiones anómalas ampliarán la exploración y permitirán encontrar regiones con leyes físicas inusuales, biomas extraños, jefes de gran tamaño, especies desconocidas y recursos excepcionales;
Estas dimensiones funcionarán como zonas especiales del universo, con diseños originales de criaturas y personajes, anatomías, nombres, historias, patrones de combate y reglas propias;
Una dimensión podrá contener organismos gigantescos que recuerden a depredadores oceánicos o gusanos cósmicos, mientras otra estará dominada por criaturas mutadas por la Estática, máquinas antiguas o seres adaptados a una física extraña;
Algunos jefes serán amenazas de combate, otros exigirán resolver mecanismos, estudiar frecuencias, construir dispositivos o descubrir debilidades antes de enfrentarlos;
Tras derrotar o contener una criatura extraordinaria, el jugador podrá estudiar sus restos, extraer materiales permitidos por la ficción o emplear tecnología avanzada para cristalizarla y convertirla en una estructura conservada;
Esa cristalización podrá crear un trofeo, una estatua gigante o miniatura, una pieza de exhibición, un objeto decorativo o una unidad de contención para investigaciones, siempre que el sistema explique qué ocurre con el organismo y evite que el procedimiento se convierta en una captura automática sin consecuencias;
Las criaturas conservadas podrán exponerse en la base como trofeos de exploración, muestras científicas o recuerdos de encuentros importantes, mientras que algunas podrán requerir instalaciones especializadas para permanecer contenidas de manera segura;
El comercio y la exploración permitirán obtener planos, materiales raros, muestras biológicas, datos astronómicos y registros de civilizaciones;
Los objetos encontrados podrán llevar descripciones y relatos breves que expliquen quién los creó, en qué planeta se usaban, qué función tenían y cómo terminaron abandonados;
El jugador podrá compartir descubrimientos con otros, vender información, intercambiar planos, fundar expediciones y participar en proyectos científicos colectivos;

----------------------------------------------------------------------
10. MULTIJUGADOR, CONVIVENCIA Y SOCIEDAD
----------------------------------------------------------------------
El multijugador masivo será una parte importante de la experiencia y permitirá que miles de historias individuales formen un universo social compartido, aunque el número real de jugadores simultáneos por mundo dependerá de la infraestructura, la arquitectura de servidores y las pruebas de rendimiento;
Los jugadores podrán encontrarse en planetas, colaborar en la construcción de bases, formar familias y colonias, intercambiar recursos, explorar ruinas, estudiar especies, combatir amenazas, viajar juntos, fundar comunidades y participar en conflictos si las reglas del servidor lo permiten;
El sistema social buscará que las relaciones surjan de actividades compartidas en lugar de parecer una aplicación de citas separada de la jugabilidad;
Cada personaje podrá tener una «Frecuencia de Eco» simbólica basada en sus preferencias dentro del juego, las especies que cuida, los sonidos que produce y su estilo de juego, como explorador, científico, constructor, cuidador, comerciante o combatiente;
El sistema podrá sugerir de forma opcional a jugadores que compartan intereses o estilos compatibles, pero no presentará esa afinidad como una medida real de la personalidad ni impondrá relaciones;
Los jugadores podrán decidir si desean recibir sugerencias sociales, formar grupos, conocer compañeros de exploración o mantener una experiencia solitaria;
Los campamentos y colonias compartidas permitirán fusionar recursos, tecnologías y proyectos bajo permisos claros, y los sistemas familiares podrán registrar vínculos genéticos o de parentesco ficticio cuando los participantes lo hayan aceptado;
Las crías podrán ser controladas por inteligencia artificial, convertirse en miembros de una familia o, bajo reglas específicas, servir como puntos de continuidad o espacios de reaparición para un amigo que se incorpore a la comunidad;
Estas funciones deberán diseñarse con controles de consentimiento, propiedad, privacidad y seguridad para evitar que otros jugadores puedan apropiarse de personajes, datos o recursos sin autorización;
El juego contará con un tablón del cosmos o sistema de publicaciones internas donde los usuarios podrán anunciar expediciones, compartir descubrimientos, buscar compañeros para misiones arqueológicas peligrosas, ofrecer intercambios, organizar comunidades, publicar relatos de aventuras o informar de fenómenos astronómicos;
Se podrán crear eventos comunitarios, expediciones de investigación, proyectos de terraformación y retos de supervivencia que conecten a jugadores de distintos planetas;
La infraestructura social incluirá herramientas de moderación, bloqueo, denuncia y control de comunicaciones para que el entorno multijugador resulte más seguro y manejable;

----------------------------------------------------------------------
11. ACCESIBILIDAD, FILTROS, BIENESTAR Y ANOMALÍAS VISUALES CONTROLADAS
----------------------------------------------------------------------
La accesibilidad será un principio central del proyecto y no una función añadida al final;
Durante la configuración inicial, el jugador podrá ajustar contenidos sensibles, intensidad visual, efectos sonoros, controles, tamaño de la interfaz y ayudas de juego;
Un filtro de intimidad hará que las acciones relacionadas con la reproducción se representen mediante siluetas de luz, partículas y transiciones artísticas, sin contenido sexual explícito, manteniendo la función biológica y familiar del sistema;
Un filtro de violencia transformará los fluidos, las heridas y las representaciones grotescas en destellos de luz pixelada, humo de colores, partículas o confeti orgánico, conservando las consecuencias de daño y supervivencia sin exigir que el jugador vea imágenes fuertes;
Las opciones de violencia podrán graduarse entre una presentación suave, intermedia y más intensa, según la clasificación y el público al que se dirija el juego;
Los filtros de fobias podrán modificar en tiempo real los sprites de criaturas que normalmente tengan muchas patas, formas arácnidas, texturas peludas u otros rasgos que puedan resultar desagradables para algunas personas, convirtiéndolos en esferas, cubos, slimes u otras formas alternativas que mantengan su tamaño, función, hitbox, comportamiento y nivel de peligro para que el filtro no altere injustamente las mecánicas;
El filtro de talasofobia podrá iluminar los océanos profundos, reducir la opacidad y la oscuridad del fondo, facilitar la lectura de las distancias y permitir que el jugador vea mejor el terreno submarino;
También habrá opciones de contraste elevado, filtros para distintos tipos de daltonismo, ajustes de brillo, tamaño de texto e interfaz, escalado de iconos, indicadores visuales para señales de audio, subtítulos, controles reasignables, asistencia para acciones repetitivas y ayudas para quienes tengan dificultades motrices;
Un radar de audio podrá convertir amenazas cercanas en señales visuales o patrones accesibles, mientras que los jugadores con baja visión podrán configurar tonos diferenciados para peligros, recursos, criaturas y objetivos;
La automatización opcional de tareas repetitivas, como parte de la recolección o de ciertas rutinas de la base, reducirá la necesidad de realizar acciones constantes sin eliminar las decisiones importantes;
Los santuarios de frecuencia serán zonas virtuales tranquilas dentro del universo, diseñadas con paisajes sonoros relajantes, iluminación suave y espacios de descanso donde el jugador pueda recuperarse de una expedición difícil, organizar sus recursos o simplemente escuchar la música del ecosistema;
Estas áreas podrán ayudar a que el juego ofrezca pausas entre las experiencias intensas, sin presentarse como sustituto de atención psicológica o médica;
El usuario podrá personalizar los efectos de cámara, parpadeos, sacudidas, sonidos repentinos y otros elementos potencialmente molestos, y los filtros de accesibilidad deberán funcionar de forma coherente tanto en el modo Historia como en el multijugador;

----------------------------------------------------------------------
12. COHERENCIA DEL MUNDO, ECONOMÍA, EXPLORACIÓN CIENTÍFICA Y PROGRESIÓN
----------------------------------------------------------------------
El juego perseguirá una alta estabilidad técnica, porque las anomalías y los errores inesperados no deben confundirse con fallos de programación;
La regla general será que los errores reales se corrijan mediante pruebas, depuración y actualizaciones, mientras que ciertos efectos visuales que parezcan glitches solo aparecerán de forma deliberada en zonas que los justifiquen dentro de la ficción;
Por ejemplo, en un planeta cercano a un agujero negro, una región con campos electromagnéticos extremos o una dimensión de distorsión cuántica, la interfaz podría parpadear, las imágenes de las criaturas podrían mostrar desfases temporales y el mapa podría parecer fragmentarse como señal de interferencia física;
El jugador podrá investigar la anomalía y descubrir que se debe a efectos simulados de dilatación temporal, radiación o interferencia electromagnética, y al abandonar la región la interfaz volverá a la normalidad;
De igual forma, una nave que se deforme o falle en un entorno extremo deberá hacerlo por una regla reconocible, como presión, temperatura, radiación, tensión estructural o daño, no porque el juego haya sufrido un error sin explicación;
Estas anomalías serán excepciones controladas, tendrán indicadores que permitan distinguirlas de problemas técnicos reales y nunca se usarán como excusa para ocultar fallos de rendimiento;
El universo tendrá que equilibrar la libertad con reglas comprensibles: cada objeto, criatura, máquina, enfermedad, fenómeno astronómico y sistema de construcción deberá responder a un conjunto de propiedades que puedan investigarse y anticiparse, aunque no toda la información se entregue desde el comienzo;
Los planos y tutoriales servirán como guías para los jugadores nuevos, mientras que la experimentación, los registros científicos y las herramientas avanzadas permitirán a quienes quieran profundizar en los sistemas crear diseños propios;
La dificultad deberá surgir de la complejidad del mundo y de las consecuencias de las decisiones, no de una interfaz innecesariamente confusa;
El progreso podrá guardarse en registros del personaje, del linaje, de la base, de la colonia y de los descubrimientos, con reglas específicas para el modo de muerte permanente;
Los servidores deberán decidir qué datos son personales, qué recursos pertenecen a una comunidad, qué descubrimientos son compartidos y qué elementos persisten después de la muerte o de una catástrofe;
La economía tendrá que evitar que los recursos más raros sean infinitamente duplicables y deberá permitir que distintas actividades aporten valor, desde recolectar materiales y criar Ecos hasta investigar enfermedades, explorar ruinas, diseñar vehículos o comerciar información;
Los jugadores podrán especializarse y depender unos de otros, pero deberán existir caminos viables para quienes prefieran jugar en solitario;
Los planetas tendrán ciclos y cambios ecológicos, y las especies podrán migrar, adaptarse, competir, reproducirse o desaparecer según las condiciones, aunque la simulación deberá usar simplificaciones para mantener el rendimiento;
Los acontecimientos de gran escala se coordinarán con la persistencia del mundo, la protección de datos y la continuidad de las misiones, para que un cambio astronómico no produzca estados imposibles o pérdidas inexplicables;
Los jugadores podrán descubrir zonas que nadie ha visitado, cartografiar territorios, poner nombres a lugares cuando el servidor lo permita, publicar mapas, registrar especies y aportar información a un catálogo compartido;
Las expediciones científicas podrán requerir instrumentos para medir gravedad, presión, temperatura, composición atmosférica, radiación, frecuencias, minerales y señales biológicas;
Las naves podrán incorporar laboratorios, almacenamiento, módulos habitables, sensores, defensas, motores y equipos de terraformación, y cada modificación afectará su masa, consumo, autonomía y comportamiento;
Los trajes de protección se adaptarán a condiciones concretas, por lo que explorar un planeta helado, tóxico, volcánico, submarino o de gravedad elevada exigirá planificar equipo y suministros;
Los viajes podrán fracasar por falta de combustible, fallos mecánicos, navegación deficiente o condiciones desconocidas, pero la información reunida permitirá mejorar los siguientes intentos;
Los recursos raros y las notas musicales puras podrán utilizarse para desarrollar motores, barreras, herramientas de resonancia, tecnologías de curvatura o dispositivos capaces de explorar dimensiones anómalas, mientras que las tecnologías más avanzadas exigirán cadenas de fabricación complejas y colaboración entre disciplinas;
El jugador podrá avanzar desde una existencia microscópica y vulnerable hasta convertirse en un organismo adaptado, un constructor de refugios, un criador de Ecos, un investigador, un ingeniero, un capitán de nave, un arqueólogo, un líder de una comunidad o un colonizador de sistemas, sin que todos tengan que seguir el mismo camino;
El universo será un lugar donde las decisiones científicas y ecológicas tendrán efectos en la vida cotidiana, pues criar demasiados depredadores podrá alterar la fauna, introducir una especie extraña podrá desequilibrar un hábitat, explotar recursos sin control podrá destruir una zona, liberar un patógeno podrá provocar una crisis y construir una máquina sin considerar la física podrá causar daños;
A la vez, las buenas decisiones permitirán restaurar ecosistemas, recuperar especies, curar enfermedades, proteger colonias, descubrir conocimientos y convertir planetas hostiles en lugares habitables;
El modo Historia dará contexto a estas mecánicas mediante personajes, civilizaciones, documentos, misiones y descubrimientos que conecten la música, la Estática, la vida y los cataclismos, pero el modo sandbox permitirá ignorar la trama principal y concentrarse en sobrevivir, criar, construir, explorar o investigar;

----------------------------------------------------------------------
13. IDENTIDAD ORIGINAL: SÍNTESIS DE LAS EXPERIENCIAS BUSCADAS
----------------------------------------------------------------------
La identidad de «Ecos del Cosmos» debe construirse a partir de categorías de experiencia y relaciones entre sistemas, no de una lista de franquicias: ciclo vital y ecología; comunidades y familias; evolución por etapas; construcción, recolección, fabricación y defensa; agricultura y vida cotidiana; cuidado y crianza de criaturas; supervivencia y domesticación; viajes y exploración espacial; enfermedades y propagación; ruinas, jefes, dimensiones y misterio. Cada combinación debe convertirse en mecánicas y contenido originales;
La visión también incluye estudiar cómo integrar 2D, 2.5D y 3D, así como ideas de evolución especulativa, novelas, documentales y obras que exploran futuros biológicos extraños; el objetivo es convertir esa amplitud en una experiencia interactiva original, sin depender de referencias nominales a otras franquicias.

----------------------------------------------------------------------
14. ORDEN DE DESARROLLO Y VISIÓN GLOBAL A LARGO PLAZO
----------------------------------------------------------------------
El desarrollo deberá comenzar por prototipos pequeños y no intentar construir de inmediato todo el universo, aunque la visión final abarque todas estas capas: primero se probará el movimiento en un mapa 2D, el ciclo básico de hambre, exploración y supervivencia, una célula que evoluciona, una criatura con necesidades simples, un sistema de sonido que reaccione al entorno y una primera forma de atraer un Eco;
Después se añadirá un pequeño corral, la recolección de notas musicales, la construcción de un refugio, una amenaza de Estática y una forma sencilla de defenderse;
A continuación se podrán desarrollar el crecimiento, la reproducción, la herencia, la inteligencia artificial de las especies, el catálogo científico, las enfermedades, las herramientas de ingeniería, los vehículos, las naves, la generación de planetas y los sistemas multijugador;
La escala galáctica, las civilizaciones autónomas, los cataclismos extremos, la terraformación y las dimensiones especiales se incorporarán de forma gradual cuando los sistemas esenciales sean estables;
La arquitectura técnica deberá separar los módulos de biología, física, química, audio, construcción, inteligencia artificial, exploración, historia, interfaz y multijugador para que cada sistema pueda desarrollarse, probarse y optimizarse sin obligar a rehacer el resto;
La generación procedimental deberá apoyarse en reglas y semillas reproducibles para que los planetas puedan crearse de forma consistente y los servidores puedan recuperar sus datos sin almacenar mapas enteros innecesariamente;
La simulación de entidades distantes se simplificará, las criaturas cercanas tendrán comportamientos más completos y los sucesos importantes se registrarán de manera eficiente;
El sonido se generará o combinará de forma modular, los gráficos se basarán en recursos ligeros y la iluminación bidimensional se limitará a lo necesario;
El objetivo de 2 GB de RAM deberá tratarse como una restricción real que guíe las decisiones desde el principio, y no como algo que quede garantizado por el hecho de utilizar gráficos 2D, ya que una inteligencia artificial masiva, un mundo persistente y un multijugador amplio también pueden consumir muchos recursos;
Por ello, el proyecto deberá medir el uso de memoria, el tiempo de procesamiento, el almacenamiento y el ancho de banda desde sus primeras versiones, priorizar las mecánicas centrales y decidir qué partes pueden ejecutarse en el dispositivo, cuáles deben calcularse en el servidor y cuáles pueden resumirse cuando están lejos del jugador;
El juego aspira a ser visualmente sencillo pero sistémicamente profundo, capaz de ofrecer un universo enorme sin exigir gráficos hiperrealistas, y la calidad surgirá de las relaciones entre los sistemas, las consecuencias de las decisiones, la variedad de criaturas, las melodías emergentes, los descubrimientos científicos y las historias impredecibles de los jugadores;
En definitiva, «Ecos del Cosmos» será un universo de supervivencia y creación en el que la vida comienza como una pequeña forma vulnerable, evoluciona mediante alimento, adaptación y genética, aprende a interpretar las frecuencias que sostienen a los Ecos, construye refugios y comunidades, desarrolla ciencia y tecnología, atraviesa océanos y continentes, abandona su planeta, viaja entre estrellas, descubre civilizaciones desaparecidas, investiga enfermedades, crea vehículos y máquinas mediante principios físicos y químicos, transforma mundos, afronta la Estática y los desastres cósmicos, establece relaciones con otros jugadores y reconstruye una historia repartida por todo el universo;
Será al mismo tiempo una experiencia de calma y tensión, de belleza y horror ajustable, de crianza y supervivencia, de ciencia y misterio, de libertad creativa y consecuencias, en la que la música será una forma de energía, comunicación, ecología y memoria, y donde cada planeta, criatura, objeto, cataclismo, mutación y descubrimiento podrá contribuir a una historia distinta, haciendo que el jugador no solo recorra un mundo creado por el juego, sino que participe en la evolución de un cosmos que cambia, recuerda y responde a sus acciones.

----------------------------------------------------------------------
15. DIRECCIÓN ARTÍSTICA AMPLIADA: RETRO, DREAMCORE, LIMINAL Y SURREAL
----------------------------------------------------------------------
NUEVA DIRECCIÓN INDICADA POR EL DESARROLLADOR DURANTE ESTA CONVERSACIÓN
La dirección artística deseada debe combinar gráficos de apariencia antigua y nostalgia de baja resolución con técnicas modernas selectivas. La intención no es elegir entre retro y moderno: se busca un contraste de época y tecnología, con una identidad visual expresiva, memorable y eficiente.

Palabras clave de la dirección artística:
- Nostalgia visual de la era de juegos antiguos y creepypasta: baja resolución intencional, texturas discretas, geometría sencilla, interfaces antiguas, renderizado que parezca limitado por la época, colores apagados en algunos entornos y silencios largos.
- Dreamcore y Weirdcore: lugares conocidos que se sienten ligeramente incorrectos; pasillos o espacios vacíos; proporciones imposibles; objetos cotidianos colocados fuera de contexto; señales ambiguas; habitaciones que parecen recuerdos; incongruencia deliberada sin convertir el juego en un conjunto de imágenes aleatorias.
- Espacios liminales: corredores, estaciones, salas, edificios, jardines, pasillos y estructuras de escala extraña. La composición, la distancia, la iluminación y el sonido deben provocar la sensación de estar entre dos lugares o etapas.
- Onirismo, surrealismo y realismo mágico: el mundo puede obedecer reglas extrañas, pero estas deben ser consistentes dentro de su contexto, especialmente cuando el jugador aprende a estudiarlas.
- Contraste cute/inquietante: criaturas, flora y espacios pueden ser tiernos, suaves o encantadores en un momento y extraños, amenazantes o tristes en otro. El contraste debe formar parte de la narrativa y no depender solo de sobresaltos.
- Paleta: neones y bioluminiscencia, tonos pastel, oscuridad, niebla, sombras, iluminación localizada y cielos extraños. No es necesario usar todos esos recursos en cada escena.
- Retro-futurismo: equipos, terminales, dispositivos y estructuras que parezcan tecnología de otra época, pero que realicen funciones avanzadas de forma creíble dentro del universo.
- Profundidad falsa o de bajo coste: sprites escalados, capas 2D, parallax, perspectiva simulada, raycasting o técnicas 2.5D cuando sean útiles. La sensación de profundidad no obliga a construir todo el escenario como geometría 3D completa.
- 3D estilizado: geometría modular, texturas simples, luces limitadas y materiales bien controlados. No se busca hiperrealismo por defecto; se busca coherencia, atmósfera y respuesta sistémica.

Regla de diseño: el aspecto retro no debe traducirse en controles malos, errores reales, mala lectura del entorno o interfaz confusa. Los glitches visuales solo se usarán de forma intencional en contextos ficticios concretos; el usuario siempre debe poder distinguir un efecto narrativo de un fallo del programa.

Compatibilidad gráfica: ofrecer ajustes para resolución interna, escalado, tamaño de interfaz, contraste, brillo, partículas, niebla, sacudida de cámara, parpadeo y efectos visuales intensos. En equipos modestos, los efectos se deben poder reducir sin perder la información jugable.

Mezcla dimensional deseada:
- 2D: mapas estelares, interfaz, cuaderno científico, inventarios, terminales, administración, navegación espacial y modos de exploración donde una representación plana sea más clara y eficiente.
- 2.5D: interiores, instalaciones, corredores, edificios, segmentos narrativos, raycasting y escenas donde se quiera sentir profundidad con coste limitado.
- 3D: exploración terrestre inmersiva, cuevas, excavación, construcción modular, cuerpos de agua y espacios donde orientación espacial y profundidad aporten algo tangible.
- Las vistas deben compartir datos de mundo cuando corresponda: semilla, planeta, inventario, descubrimientos, cambios del terreno, estructuras, estado científico y guardado. Cambiar de perspectiva no debería crear versiones distintas del mundo.
- La cámara puede cambiar entre primera persona, tercera persona, diagonal o vista superior según la escena y los sistemas desbloqueados. La forma de percepción debe tener sentido para el organismo controlado; una célula puede percibir campos, vibraciones o señales sin fingir que tiene ojos humanos.

La cinematografía inicial sigue siendo una propuesta: oscuridad, una señal incomprensible, un acontecimiento apenas insinuado, despertar como forma de vida mínima y un aprendizaje gradual por percepción e interacción. La historia no debe explicar todos los misterios en la primera escena.

----------------------------------------------------------------------
16. FÍSICA, EXCAVACIÓN Y CONSTRUCCIÓN INMERSIVAS: METAS Y LÍMITES REALISTAS
----------------------------------------------------------------------
IDEAS NUEVAS REGISTRADAS EN ESTA CONVERSACIÓN
El desarrollador quiere que las acciones físicas produzcan consecuencias visibles: excavar con pala, abrir agujeros y túneles; construir viviendas de manera tangible; ver cómo el agua sigue el relieve; dejar huellas en nieve o terreno blando; y necesitar soportes cuando se abran minas extensas. La ambición es una simulación coherente que abarque terreno, herramientas, materiales, estructuras y ambiente.

Sistema previsto de excavación:
- Herramientas distintas para distintos materiales. La pala debe ser eficaz en suelos blandos, pero no romper roca profunda con la misma facilidad.
- El material, dureza, compactación, humedad, herramienta, potencia y profundidad pueden determinar esfuerzo y velocidad de excavación.
- El terreno editable debe persistir después de salir de una región y cerrar el juego.
- Las capas geológicas deben tener propiedades, profundidad, abundancia y depósitos coherentes con el perfil del planeta.
- El agua, el magma y otros fluidos no deben confundirse con bloques estáticos; cualquier sistema de fluidos se incorporará por etapas y con límites de simulación.
- Para mundos grandes, guardar datos por chunks y registrar las diferencias respecto al terreno original en vez de reconstruir y almacenar siempre todo el mapa.

Sistema previsto de estabilidad y soportes:
- Evaluar tramos abiertos, material del techo, tamaño del vano, profundidad, gravedad y presencia/ausencia de soportes.
- Comunicar el peligro antes de un colapso mediante avisos visuales o científicos legibles.
- Los soportes deben colocarse de forma comprensible y aportar apoyo según reglas verificables.
- Un posible derrumbe debe afectar el área apropiada, producir un resultado legible y no simular física detallada en todo el planeta.
- Las reglas actuales de Entrada 009 son heurísticas experimentales, no un modelo estructural ni una predicción geomecánica real.

Sistema previsto de construcción:
- Cimientos, columnas, vigas, paredes, techos, suelos, puertas, plataformas, defensas, almacenamiento, estaciones de trabajo, laboratorios, generadores, invernaderos, corrales, hangares y estructuras avanzadas.
- Colocación precisa mediante cuadrícula, encaje (snap), orientación y, cuando sea posible, una vista previa fantasma que permita distinguir una ubicación válida de una inválida antes de gastar recursos.
- Materiales con masa, resistencia, durabilidad y tolerancias ambientales diferentes. La resistencia y las cargas se añadirán después de que la colocación, las colisiones, el guardado y la recuperación de recursos estén verificados.
- Reglas de apoyo progresivas: un componente necesita una base o conexiones válidas; una estructura mal apoyada puede volverse inestable en una fase posterior.
- Planos prediseñados para aprender y construcción libre para quienes quieran experimentar. El juego puede explicar qué materiales se requieren y por qué un diseño falla.
- Desmontar piezas puede devolver una parte de los materiales, pero no necesariamente el 100 %, para evitar duplicación infinita de recursos.
- Los efectos realistas deben priorizar el área activa del jugador y estructuras importantes; el mundo lejano usa simulación simplificada.

Agua, nieve y entorno físico:
- Agua que reacciona al relieve, encuentra rutas, se acumula o se drena según un modelo sencillo.
- Huellas visibles en nieve, barro, ceniza o arena según el material, la masa y las condiciones.
- Polvo, partículas, deformación superficial o cambios visuales al caminar, excavar y construir.
- Respuesta de los objetos y estructuras a gravedad y condiciones planetarias cuando ese sistema esté construido.
- Todo efecto tendrá presupuestos de actualización, distancia máxima y calidad ajustable para no simular el mismo nivel de detalle en cada rincón del planeta.

Principio técnico: perseguir la sensación de realidad, no una simulación perfecta de cada partícula. La estrategia propuesta es una física híbrida: reglas simples y rápidas para el mundo en general, simulación detallada cerca del jugador y tratamiento especial para elementos relevantes. La viabilidad se medirá en el equipo real antes de aumentar la complejidad.

----------------------------------------------------------------------
17. CRITERIOS DE CIENCIA Y MATERIALES
----------------------------------------------------------------------
La identidad química de los elementos conocidos es universal. Los planetas pueden variar en abundancia, isótopos, compuestos, minerales, estructura geológica, atmósferas, impurezas, temperatura, presión, color de muestra, distribución y nombres locales. No se debe crear una tabla periódica independiente para cada planeta. Sí puede cambiar qué sustancias se encuentran con frecuencia y cómo aparecen.

Cada recurso o material importante debería registrar, según corresponda: ID estable, nombre común, alias local, nombre científico, fórmula, origen real o ficticio, densidad, dureza, conductividad, magnetismo, propiedades térmicas, punto de fusión, profundidad, abundancia, método de formación, riesgos, usos, tecnología necesaria y procesamiento disponible. Las propiedades desconocidas deben mostrarse como no identificadas, no inventarse como hechos reales.

Ejemplos del prototipo:
- «Ferrita solar» es un nombre local provisional asociado en el registro de prueba a hematita (Fe2O3).
- «Yeso salino» aparece relacionado con yeso (CaSO4·2H2O).
- «Resonita», incluida «Resonita vitrificada» o «Resonita de ceniza», está marcada como material ficticio de fórmula desconocida; necesita reglas internas consistentes.
- Los materiales reales y ficticios deben distinguirse explícitamente en el catálogo científico.

La generación debe usar perfiles planetarios reproducibles por semilla. El perfil reúne gravedad, temperatura, presión, atmósfera, humedad, geología, abundancia de elementos, biomas posibles, depósitos, especies, riesgos e historia. El estado modificado por el jugador se guarda separado del resultado original de generación para que una misma semilla no implique que las excavaciones se regeneren como nuevas.

La ciencia será jugable, no un manual universitario. Las reglas deben tener fundamento y coherencia, pero simplificarse de forma explícita, ser aprendibles y dar retroalimentación. Las ecuaciones exactas no son un requisito para cada detalle; la consistencia y la capacidad de experimentar sí lo son.

----------------------------------------------------------------------
18. ARQUITECTURA TÉCNICA Y RENDIMIENTO
----------------------------------------------------------------------
Entorno comprobado de desarrollo: Windows, Godot Engine 4.7.2 stable, renderizador Compatibility; la consola reportada identifica OpenGL ES 3.0 mediante ANGLE/Direct3D 11 y una AMD/ATI Radeon HD 4300/4500. El objetivo de diseño incluye equipos modestos, tomando 2 GB de RAM como referencia aspiracional. No se han medido formalmente FPS, picos de memoria, tiempos de carga ni pruebas largas; por tanto, el objetivo no es una garantía todavía.

Reglas propuestas:
- Mantener una versión 2D principal funcional y desarrollar sistemas 3D en copias/proyectos experimentales independientes hasta que su integración sea explícita.
- Modularizar biología, física, química, audio, construcción, IA, exploración, historia, UI y multijugador.
- Usar semillas reproducibles para mundos y perfiles, datos serializables y versionado de los guardados.
- Cargar chunks cercanos, descargar o resumir zonas lejanas, y limitar la cantidad de entidades activas y partículas.
- Simular con detalle criaturas y objetos cercanos; representar criaturas lejanas mediante estadísticas o rutinas simplificadas.
- Usar instanciación múltiple y recursos compartidos en vegetación o objetos repetidos cuando convenga.
- Sintetizar o combinar audio cuando sea útil para reducir el tamaño de archivos y crear música variable, evitando demasiadas voces simultáneas.
- Reducir efectos, luces, partículas y resolución interna en dispositivos modestos. Implementar opciones de accesibilidad desde la arquitectura de UI.
- Guardar cambios diferenciales por planeta/chunk y proteger archivos ilegibles o versiones desconocidas de guardado.
- Probar cada entrada en el equipo de destino y conservar copias de seguridad antes de integrar cambios.

El tamaño deseado de instalación de menos de 500 MB es una aspiración condicionada por el alcance y los recursos definitivos; no está verificado. El multijugador masivo y miles de jugadores no están implementados: requerirían servidores, sincronización, persistencia, seguridad, moderación y pruebas de escala. No deben prometerse como una consecuencia automática de usar Godot o de disponer de gráficos 2D.

La tecnología elegida por ahora es Godot 4.7.2 y GDScript, porque el proyecto ya tiene prototipos que funcionan en ese entorno. No hay una decisión de cambiar a otro motor; solo se reconsideraría ante una limitación específica demostrada, no por anticipación.

----------------------------------------------------------------------
19. ANÁLISIS DEL PROTOTIPO HTML Y DE LOS TRES FRAGMENTOS DE CÓDIGO
----------------------------------------------------------------------
A. PROTOTIPO EDITABLE HTML/JavaScript
Se recibió `index.html` y el paquete `ecos-del-cosmos-editable.zip`. Es un prototipo de navegador 2D sobre Canvas, con renderizado de resolución baja escalada, UI web y audio sintetizado. No se puede importar directamente a Godot como una escena; puede usarse como referencia funcional y visual, migrando cada sistema por separado.

Sistemas e ideas detectables en el HTML:
- Generación determinista con semillas, funciones de hash, ruido interpolado y capas de ruido para mapas.
- Perfiles planetarios y biomas como templado, oceánico, desértico, helado, volcánico y tóxico; paletas, temperatura, gravedad, atmósfera y música cambian según el perfil.
- Mapas por chunks, edición del terreno y expulsión de chunks lejanos cuando exceden un umbral.
- Especies procedurales con nombres, forma, tono/frecuencia, dieta, producción, tamaño, color y temperamento.
- Fase celular con movimiento, energía, nutrientes, depredadores, zonas y selección de rasgos evolutivos.
- Fase de superficie con supervivencia, salud, temperatura, hábitats, plantas, Ecos salvajes, depredadores y crecimiento.
- Ecos vinculados, hambre, edad, crianza, huevos, producción y música que suma capas según los individuos.
- Estática con deterioro de la música/entorno, efectos y peligros; investigación, materiales y tecnologías como respuestas.
- Sistema de bloques 2D para base: núcleo, suelo, muro, muro de resonancia, lámpara bioluminosa, cultivo, comedero, laboratorio, hangar y terraformador.
- Costes de recursos, árbol tecnológico, fabricación de traje térmico, traje sellado y nave; costes de investigación con requisitos.
- Interacciones para recoger, escanear, comer, cantar, descubrir frecuencias y registrar lore.
- Cataclismos y sucesos de mundo.
- Modo de espacio con nave, sistemas estelares, órbitas, planetas, mapa, saltos y aterrizaje.
- Menús de inicio, configuración, ayuda, pausa, evolución, metaprogresión y terminal con pestañas.
- Guardado local mediante localStorage y memoria alternativa para sesiones en que el almacenamiento no está disponible.
- Audio sintetizado con osciladores, capas rítmicas, filtros, tonos, ruido, efectos y mezcla reactiva al estado del mundo.
- Accesibilidad y configuración: volumen, música, efectos, intensidad de violencia, intensidad de la Estática y cataclismos, filtros de fobias y océano profundo, filtros de visión cromática, ausencia de flashes, sacudida de cámara, contraste, escala de interfaz, radar, automatización y texto grande.
- Historia fragmentada mediante registros, terminal, catálogo, tecnologías, organismos, evolución, familia y pistas del misterio del Acorde Primero.

Límites del prototipo HTML:
- El terreno y construcción son 2D sobre Canvas, no mallas 3D de Godot ni física estructural real.
- Que una función aparezca en el HTML no significa que esté implementada en el proyecto Godot principal.
- El código debe revisarse e integrarse por módulos, con sistemas, archivos, nodos y pruebas propios. No copiar todo de una vez.
- Las frecuencias propuestas en el código son decisiones de diseño/síntesis, no afirmaciones científicas de que frecuencias determinadas atraigan universalmente a seres vivos.

B. LOS TRES FRAGMENTOS DE GDSCRIPT RECIBIDOS
`PlanetaProcedural` (Node2D):
- Aporta una semilla, una lista de biomas y una intención de dividir el terreno en 10 × 10 segmentos.
- En el fragmento compartido, se calcula un valor de ruido pero no se usa para colocar celdas/sprites; por tanto, todavía no genera el terreno visible.
- Conviene separar la selección del bioma, los datos del terreno y el sistema de chunks; usar un generador aleatorio propio para evitar alterar el estado aleatorio global.

`CriaturaJugador` (CharacterBody2D):
- Aporta movimiento con `Input.get_vector`, velocidad base, energía y drenaje adicional al entrar en una zona Estática.
- Cuando la energía llega a cero, el código imprime un mensaje y reinicia la energía; no implementa una muerte permanente ni una reaparición real.
- Debe integrarse en el sistema de estado del organismo, necesidades, muerte, reaparición y guardado cuando esos sistemas se definan.

`GestorFrecuenciasEcos` (Node):
- Propone un diccionario de tipos de frecuencia y una señal `eco_atraido` para comunicar el evento a otros nodos.
- `sintetizar_onda_sonora()` solo imprime un mensaje; `buscar_ecos_cercanos()` emite un nombre fijo sin hacer una búsqueda espacial. No hay audio real ni detección de distancia en este fragmento.
- Puede ser una base conceptual para un sistema de resonancia, pero necesita generador de sonido, detección de Ecos cercanos, reglas de compatibilidad y pruebas de accesibilidad.

Las etiquetas `[cite: 3]` incluidas en los pegados son restos de una plantilla, no sintaxis válida de Godot. Los fragmentos son ideas iniciales y no deben mezclarse indiscriminadamente con las escenas de producción.

----------------------------------------------------------------------
20. BITÁCORA CRONOLÓGICA DEL DESARROLLO: ENTRADAS 001–010
----------------------------------------------------------------------
Regla de numeración: se usa «Entrada 010» para diez; tanto `010` como `0010` podrían entenderse, pero desde aquí se mantiene el formato de tres dígitos (`001`, `002`, ... `010`) para uniformidad. No se debe cambiar el número de las entradas anteriores.

ENTRADA 001 — PRIMERA CÉLULA FUNCIONAL / PROTOTIPO TÉCNICO INICIAL
Estado: base 2D funcional confirmada en los registros de desarrollo. Motor Godot 4.7.2, Windows, Compatibility. Se considera prueba de concepto, no alpha, beta ni versión pública. El recorrido inicial consiste en controlar una nave, aproximarse a planetas, abrir un panel e ingresar a una superficie simple. No valida el juego completo, multijugador, rendimiento global ni la visión a largo plazo.

ENTRADA 002 — PRIMER DESCUBRIMIENTO EN SUPERFICIE
- Conserva escena espacial, nave, cámara, cinco planetas, panel e interacción mediante E.
- La superficie adopta el nombre/color del planeta y terreno generado con semilla reproducible.
- Aparece un Resonador Primario hecho con formas 2D ligeras. Al acercarse, el jugador puede analizarlo con E y registrar el descubrimiento durante la sesión.
- Pausa temporalmente el procesamiento de la escena espacial mientras se explora la superficie.
- Regreso al espacio mediante Esc o botón.
- No tenía audio del resonador ni guardado permanente; el terreno se recreaba al volver, usando la semilla.

ENTRADA 003 — PRIMERA FORMA DE VIDA
- Se añade el Eco Naciente: criatura procedimental bioluminiscente, movimiento lento e independiente y flotación dentro de una zona.
- Al analizar por primera vez el Resonador Primario, el Eco responde visualmente con un pulso luminoso.
- El jugador puede observar el Eco con E y registrarlo por planeta durante la sesión.
- Sigue funcionando el viaje entre los cinco planetas y el regreso al espacio.
- Aún no tenía reproducción, necesidades, salud, genética, inteligencia compleja ni audio de resonancia; la persistencia era solo de sesión.

ENTRADA 004 — CUADERNO CIENTÍFICO
- Se añade una ventana de cuaderno que agrupa por planeta y semilla si el Resonador está analizado y si el Eco está observado.
- Muestra totales de resonadores y Ecos registrados; puede cerrarse con botón o Esc sin abandonar la superficie.
- Se detiene el movimiento del jugador cuando el cuaderno está abierto.
- En el documento previo, esta entrada figuraba inicialmente como preparada y pendiente de prueba, aunque luego los registros globales de la base 2D reportan el cuaderno funcionando.

ENTRADA 005 — MEMORIA PERSISTENTE DEL JUEGO 2D
- Extiende el guardado JSON a superficies por semilla de planeta y al total de fragmentos resonantes.
- Conserva descubrimientos del Resonador y observaciones del Eco, posición del explorador, energía, oxígeno, temperatura, Estática, recursos recogidos y qué índices ya fueron retirados.
- Autoguardado cada cinco segundos y al recoger recursos, registrar descubrimientos o salir de la superficie.
- Conserva compatibilidad básica con guardados antiguos que aún no incluyan los campos nuevos.
- No guarda la posición de la nave en el espacio; no es almacenamiento en nube ni juego multijugador.
- Estado del proyecto 2D en el registro consolidado: el desarrollador indicó que funciona correctamente. La base incluye campo estelar, nave y cámara, cinco planetas procedurales (Oryos, Iriion, Velos, Zarion y Oryeth), acceso a superficie, resonadores, Ecos y cuaderno científico.

Prueba de guardado 2D reportada en el historial: la consola registró cinco resonadores analizados, cinco observaciones de Eco, tres visitas a superficies y 37 fragmentos al cargar el juego; al volver a Oryos se restauraron siete fragmentos de ese planeta, y después se recogieron más recursos, se guardó y se regresó al espacio. Este dato se conserva como resultado de prueba compartido, no como una garantía de que cualquier versión futura mantenga el comportamiento sin regresiones.

ENTRADA 006 — PROTOTIPO PLANETARIO 3D AISLADO
- Se crea una escena 3D separada para probar terreno procedural, agua, vegetación instanciada, movimiento, cámaras y escaneo de depósitos.
- El desarrollador confirmó caminar e interactuar en 3D después de usar la versión corregida de colisiones. No debe interpretarse como validación del universo 3D completo.
- Problemas previos corregidos en esa revisión: movimiento que se quedaba bloqueado, apariencia parcialmente transparente, aparición insegura tras cambiar de planeta.
- Cambios: materiales de doble cara, colisión de superficie con backface, ajustes de CharacterBody3D, punto inicial seguro, recuperación si cae fuera del mundo, reinicio de velocidad/interpolación y agua más opaca.
- Log compartido: Oryos, semilla 731, gravedad de prueba 9.2; Iriion, semilla 2048, gravedad 7.4; Velos, semilla 1883, gravedad 11.4; Zarion, semilla 4201, gravedad 10.7.
- Log de depósitos: Ferrita solar asociada a hematita (Fe2O3), Resonita vitrificada (material ficticio con fórmula desconocida) y Yeso salino asociado a yeso (CaSO4·2H2O). El usuario confirmó escaneo y examen de esos tres depósitos.
- Límites: no excavaba bloques; mostraba depósitos bajo superficie mediante el escáner. No estaba conectado al guardado de la partida principal.

ENTRADA 007 — BAJO LA SUPERFICIE / EXCAVACIÓN VOXEL 3D
- Se crea `res://scenes/prueba_mineria_3d.tscn` en una copia separada del juego 2D.
- Añade capas editables de cubierta biológica, suelo orgánico, sedimentos, roca común, roca profunda/geotérmica, cavidades y bolsas visuales de magma en mundos calientes.
- El jugador puede extraer los bloques apuntados, reconstruir malla/colisión, exponer vetas, examinar materiales y escanear marcadores aproximados.
- Conserva temporalmente las excavaciones en memoria por semilla; aún no tenía guardado en disco.
- Hubo un error de parser de GDScript en `generar_geologia()` por indentación incorrecta del `else` (línea reportada 493 en la copia recibida). Se corrigió la indentación en el script completo y el usuario confirmó que la versión corregida ya funcionaba.
- Después de corregir el parser, el usuario confirmó que podía caminar e interactuar y compartió una consola que mostraba la extracción de doce bloques en varias capas.
- Problema visual subsiguiente: los bloques parecían transparentes o algunas caras desaparecían al acercarse y excavar. Se preparó un ajuste de material opaco, profundidad opaca y caras a doble lado. Entrada 008 heredó ese ajuste.

ENTRADA 008 — PERSISTENCIA DE EXCAVACIÓN 3D
- Añade carga/guardado local en `user://ecos_del_cosmos_excavacion.json`.
- Guarda matrices de bloques modificados y depósitos revelados por semilla planetaria, inventario y contador acumulado de bloques extraídos; autoguardado al minar, revelar vetas, cambiar de planeta y abandonar la escena.
- Usa versión del formato de guardado y protección básica contra un archivo ilegible o de versión desconocida.
- El usuario confirmó expresamente que las texturas/bloques ya se veían bien y que las pruebas de persistencia y acciones propuestas salieron bien.
- Controles de la escena: WASD caminar, ratón mirar, clic izquierdo extraer, E examinar, F escáner, V cámara y P planeta. El guardado es local; todavía no nube o multijugador.
- Log inicial de esa sesión: no existía partida previa y se inició una nueva; Oryos semilla 731, gravedad 9.2. Escaneo reveló 2 vetas aproximadas; se extrajeron bloques de Cubierta biológica en (15,20,23) y (12,18,25).
- Después se probaron Iriion semilla 2048, gravedad 7.4, y Velos semilla 1883, gravedad 11.4. Los escaneos revelaron cantidades variables de vetas aproximadas. Se excavaron capas de Ceniza compactada, Suelo orgánico, Sedimentos y Roca común hasta profundidades considerables.
- La consola llegó a `BLOQUES EXTRAÍDOS: 55` en el contador acumulado al final de la prueba compartida. Mostró varias extracciones de Resonita de ceniza; su fórmula continúa como desconocida y su identidad ficticia se mantiene explícita. Se examinaron también capas de corteza rocosa y roca de fondo.
- Las matrices completas por planeta son aceptables para este prototipo pequeño, pero a mayor escala conviene migrar a chunks y diferencias de terreno.

ENTRADA 009 — ESTABILIDAD EXPERIMENTAL Y SOPORTES DE MINA
- Añade una heurística local que detecta tramos subterráneos horizontales de cuatro o más celdas bajo techo, muestra un indicador y permite colocar un marco visual con R.
- Los soportes se guardan por planeta, son gratuitos para las pruebas y no tienen aún colisión física ni causan derrumbes.
- El usuario probó con éxito el aviso de estabilidad, la colocación de soportes y la actualización de la estimación; los registros de excavación persistente siguieron cargando.
- Inicio del log: `GUARDADO CARGADO: planetas con estado: 1 | bloques extraídos acumulados: 275`. Mundo Oryos, semilla 731, gravedad 9.2.
- En la prueba, una excavación mostró `21 celdas de techo en tramo largo sin soporte | tramo máximo: 6 | soportes próximos: 0`; posteriores excavaciones elevaron los conteos a 24 celdas y tramo máximo 8 en una región.
- La consola registró cuatro mensajes `SOPORTE COLOCADO` en las celdas (11,10,12), (10,10,12), (12,10,13) y (14,10,15). Los contadores mostrados fueron 1, 1, 2 y 3, respectivamente; conviene registrar el detalle tal cual, sin asumir que ese contador sea siempre un total acumulado exacto, hasta revisar cómo se cuenta en el código. Tras colocar soportes, algunos indicadores cercanos bajaron, por ejemplo de 21 a 11 celdas y de 18 a 11; otra excavación mostraba 9 celdas con tres soportes próximos.
- Interpretación correcta: es una estimación heurística útil para el prototipo, no un cálculo real de resistencia del suelo. No hay física estructural avanzada ni colapso automático.

ENTRADA 010 — CONSTRUCCIÓN MODULAR 3D (ENTREGA PREPARADA; PENDIENTE DE PRUEBA)
- Se preparó el ZIP `Ecos_del_Cosmos_Entrada_010_Construccion_Modular.zip`, el script completo de construcción y la documentación correspondiente.
- Parte de Entrada 009: terreno editable, persistencia, geología, inventario, escáner, estimación experimental de estabilidad y soportes visuales.
- Añade modo de construcción con B y selección de cinco piezas: cimiento (1), columna (2), viga (3), panel de pared (4) y panel de techo (5). Q alterna la orientación de la viga.
- Clic izquierdo coloca una pieza en modo construcción; en modo normal sigue minando. Clic derecho desmonta y devuelve parcialmente el material.
- Las piezas usan `StaticBody3D`, `BoxShape3D`, `BoxMesh`, colisiones y selección por raycast; hay reglas preliminares de soporte para impedir ubicaciones claramente inválidas.
- Las construcciones se guardan por planeta. Entrada 010 usa un archivo de guardado separado y se diseñó para migrar una copia del estado de Entrada 009 sin sobrescribir el archivo antiguo.
- Los costes usan un recurso geológico provisional; todavía no hay madera real, refinado industrial ni cadenas completas de fabricación.
- Falta una vista fantasma antes de colocar, alineación/snap mejorada, resistencia estructural real, cargas complejas y derrumbes. La estimación de soportes heredada sigue siendo experimental.
- Estado al cierre de este registro: el paquete se verificó estáticamente, pero el usuario aún no ha comunicado una prueba en Godot. No afirmar que Entrada 010 funciona hasta probarla.

----------------------------------------------------------------------
21. PRUEBAS TÉCNICAS Y REGISTROS DE CONSOLA DESTACADOS
----------------------------------------------------------------------
Entorno mostrado repetidamente en la consola: Godot Engine v4.7.2.stable.official, OpenGL ES 3.0, ANGLE/AMD, Radeon HD 4300/4500 Series, D3D11. Estos registros confirman ejecución en el equipo del desarrollador, no rendimiento certificado en todo el hardware posible.

Entrada 006:
- `MUNDO 3D GENERADO: Oryos | semilla: 731 | gravedad de prueba: 9.2` y `ENTRADA 006: PRUEBA 3D INICIADA` aparecieron en consola. Los perfiles siguientes mostraron Iriion, Velos y Zarion con sus semillas/gravedades. Se revelaron/examinaron Ferrita solar, Resonita vitrificada y Yeso salino.

Entrada 007:
- Después de arreglar el parser, el usuario confirmó que caminaba e interactuaba. Se extrajeron 12 bloques durante una prueba, atravesando Cubierta biológica, Suelo orgánico y Sedimentos. Ese éxito estableció que la malla y la excavación básica funcionaban antes de resolver la visualización cercana.

Entrada 008:
- Confirmación del usuario: los bloques dejaron de verse parcialmente transparentes, y los pasos de prueba indicados salieron bien. En el log se ven cambios entre Oryos, Iriion y Velos, escaneos, examen de geología, extracción de decenas de bloques, extracción de Resonita de ceniza y un examen de roca de fondo.

Entrada 009:
- Guardado previo cargado con un planeta con estado y 275 bloques extraídos acumulados. Se observaron avisos repetidos de estabilidad, tramos máximos de 6–8 celdas, conteos de celdas de techo sin soporte y actualización cuando se colocaron soportes. El usuario confirmó que la funcionalidad de prueba de soportes funcionó.

Entrada 010:
- No existe aún una consola de prueba aportada por el usuario en este corte. La entrada debe clasificarse como lista para probar, no como validada.

No copiar en este archivo una consola como si fuese una prueba independiente: cuando el usuario comparta un nuevo log, registrar fecha, entrada, pasos probados, resultado y errores/advertencias, sin inventar mediciones ausentes.

----------------------------------------------------------------------
22. ESTADO ACTUAL DE LOS ARCHIVOS Y CONSERVACIÓN DE COPIAS
----------------------------------------------------------------------
El desarrollo ha generado proyectos comprimidos separados. No sobrescribir proyectos anteriores al probar una entrada nueva. Usar una carpeta separada para cada ZIP y ejecutar la escena experimental con F6; usar F5 para la escena principal cuando se quiera comprobar el juego 2D.
- Base 2D persistente: `Ecos_del_Cosmos_Entrada_005_Persistencia.zip`.
- Prueba planetaria 3D corregida: `Ecos_del_Cosmos_Entrada_006_Corregida_Colisiones.zip`.
- Excavación voxel: `Ecos_del_Cosmos_Entrada_007_Excavacion_3D_Corregida.zip` y ajuste visual `Ecos_del_Cosmos_Entrada_007_Excavacion_3D_Correccion_Visual.zip`.
- Excavación persistente: `Ecos_del_Cosmos_Entrada_008_Persistencia_Excavacion.zip`.
- Estabilidad y soportes: `Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip`.
- Construcción modular: `Ecos_del_Cosmos_Entrada_010_Construccion_Modular.zip` y `Ecos_del_Cosmos_prueba_mineria_3d_Entrada_010_Construccion.gd` (pendientes de prueba por el usuario).
- Prototipo externo de navegador: `ecos-del-cosmos-editable.zip` y `index.html`; sirve como referencia, no es el proyecto Godot principal.
- Documentos de diseño complementarios: dirección artística y reglas de materiales, ciencia y recursos, propuesta de historia/cinemática, análisis de tres fragmentos de código, guía de dirección visual y registros por entrada.

Los nombres de los archivos de guardado local actuales incluyen `user://ecos_del_cosmos_save.json` para el juego 2D, `user://ecos_del_cosmos_excavacion.json` para la persistencia de excavación de Entrada 008 y `user://ecos_del_cosmos_excavacion_entrada009.json` para Entrada 009. Entrada 010 fue preparada con un archivo separado y migración por copia; consultar sus instrucciones/código exactos antes de manipularlo. No borrar los archivos de usuario para “arreglar” una prueba salvo que se decida explícitamente reiniciar una partida de prueba tras hacer copia.

La estructura del documento distingue: idea, preparada en código, ejecutada por el usuario y validada. La ausencia de un error en un fragmento de log no demuestra que se probaran todas las rutas de la funcionalidad.

----------------------------------------------------------------------
23. PRÓXIMA SESIÓN Y HOJA DE RUTA INMEDIATA
----------------------------------------------------------------------
PUNTO DE REANUDACIÓN: Entrada 010, construcción modular 3D. El usuario anunció que descansaría y retomaría al día siguiente; hora anotada: 11/10/2026, 10:32 p. m.

Primera tarea al continuar: probar Entrada 010 antes de añadir nuevas funciones.
1. Hacer/confirmar copia de seguridad de las versiones 2D, Entrada 008 y Entrada 009.
2. Descomprimir Entrada 010 en carpeta nueva e importar el `project.godot` en Godot 4.7.2.
3. Abrir `res://scenes/prueba_mineria_3d.tscn` y ejecutar con F6.
4. Comprobar que el terreno y las texturas siguen opacos, que caminar y minar siguen funcionando, y que no hay errores de parser/runtime.
5. Pulsar B para activar/desactivar construcción; probar 1–5 para elegir piezas, Q para cambiar orientación de viga, clic izquierdo para colocar y clic derecho para desmontar.
6. Comprobar costes de materiales y si las ubicaciones sin apoyo se rechazan de forma clara.
7. Cambiar de planeta y volver; detener/reabrir la escena y revisar persistencia de excavaciones, vetas, inventario, soportes y piezas construidas.
8. Copiar la consola completa y describir cualquier comportamiento visual incorrecto o pieza que no se coloque/retire. Si hay error, enviar el primer error rojo completo y, si corresponde, una captura de pantalla.

No cambiar líneas sueltas por intuición. Si aparece un error de código, corregir el script completo y preparar un ZIP revisado, conservando la versión que ya funciona. No declarar la entrada validada hasta completar las pruebas reales en Godot.

Hoja de ruta sugerida después de validar Entrada 010:
- Entrada 011 (propuesta, aún no creada): vista previa fantasma de colocación, encaje/alineación a cuadrícula, orientación clara e indicador de pieza válida/no válida. Primero mejorar precisión de construcción sin añadir todavía un modelo físico complejo.
- Entrada 012 (propuesta): conexiones estructurales más claras y sistema de resistencia por material/carga, usando pruebas pequeñas y reproducibles.
- Entrada 013 o posterior (propuesta): derrumbes controlados en áreas afectadas, avisos previos, propagación limitada y posibilidad de reforzar estructuras. Solo tras validar el modelo de soporte.
- Etapa futura: costos de material elaborados, madera y recursos procesados, planos, herramientas, reparación/desgaste y construcción más inmersiva.
- Etapa futura: chunks editables, diferencias de terreno, fluidos sencillos, nieve/huellas, polvo, temperatura y otros efectos ambientales locales.
- Etapa futura: prueba visual con dirección retro-onírica en una región pequeña de Oryos, sin intentar cambiar todo el juego a 3D de golpe.
- Integración futura: conectar descubrimientos, herramientas, inventario, estructuras y terreno entre modos 2D, 2.5D y 3D mediante datos compartidos cuando cada sistema esté probado.

La prioridad no es acumular muchas mecánicas, sino construir una cadena estable de terreno editable, guardado, soporte, piezas construibles, estructuras estables y después efectos dinámicos. La gran visión sigue viva, pero su implementación avanza por hitos pequeños.

----------------------------------------------------------------------
24. LISTA DE PRINCIPIOS QUE NO DEBEN PERDERSE
----------------------------------------------------------------------
- Mantener el juego original y reconocible: Ecos, resonancia, música, biología, Estática, ciencia y misterio deben conectarse entre sí.
- No intentar construir todos los sistemas a la vez.
- El proyecto 2D funcional no se sobrescribe con un prototipo 3D.
- Separar diseño deseado de función demostrada; etiquetar estado y prueba.
- Crear scripts completos y proyectos enteros cuando una corrección importante sea necesaria; evitar instrucciones frágiles de reemplazar líneas aisladas.
- Probar en el equipo real con la versión exacta de Godot.
- Mantener una identidad gráfica que pueda ir de lo cute y acogedor a lo liminal, inquietante y cósmico.
- Usar gráficos retro por intención artística, no como excusa para ocultar fallos o sacrificar accesibilidad.
- Diseñar para equipos modestos mediante chunks, límites, reutilización, guardado eficiente y simulación selectiva; medir en vez de prometer.
- Los elementos químicos reales mantienen su identidad; los nombres de fantasía funcionan como nombres locales, y los materiales ficticios llevan reglas explícitas.
- La física tiene que ser coherente y jugable: máxima simulación cerca del jugador, simplificación lejos.
- Los Ecos son seres con necesidades, conducta y relaciones ecológicas, no meros objetos coleccionables.
- Las frecuencias pueden ser herramienta de comunicación, investigación, producción, música y narrativa.
- La Estática debe tener reglas, señales, posibilidades de investigación y contramedidas; no ser simplemente un enemigo genérico.
- La accesibilidad es parte del diseño base: filtros visuales, controles, audio/subtítulos, intensidad, fobias, visión cromática, tamaño de UI y opciones de movimiento.
- Multijugador masivo, terraformación planetaria a gran escala, civilizaciones autónomas, cataclismos galácticos y física vehicular compleja son objetivos de largo plazo, no funciones ya implementadas.
- Registrar qué funcionó, cómo se probó, qué falta y cuál es el siguiente paso pequeño.

----------------------------------------------------------------------
25. REGISTRO DE CIERRE DE LA JORNADA
----------------------------------------------------------------------
Fecha/hora indicada por el desarrollador: 11/10/2026, 10:32 p. m.
Estado al cerrar: la base 2D sigue siendo el proyecto principal funcional; las entradas 006–009 han sido probadas en distintos alcances según esta bitácora; Entrada 010 está preparada y necesita prueba en Godot antes de confirmar que la construcción modular funciona. Las próximas tareas son verificar Entrada 010 y registrar sus resultados; luego se decidirá la Entrada 011 según la prueba, sin adelantarse a la física estructural avanzada.

Fin del documento maestro consolidado. Añadir cada nueva sesión como una nueva sección cronológica fechada, sin borrar las entradas anteriores. Cambiar el estado de funciones solo cuando haya evidencia de una prueba real.

Índice central (Documento Colmena): COLMENA.md — mapa de autoridad, estado, versiones y relaciones documentales.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
