# Planetas vírgenes, nacimiento de jugadores, catástrofes y renovación ecológica

> **Aclaración del Product Owner — 2026-12-18.** Documento complementario para la arquitectura de universo compartido. Define la elegibilidad de los inicios, la excepción de descendencia futura, y cómo distinguir catástrofes ecológicas de la gestión técnica de población y rendimiento.
>
> Relacionado con la especificación del universo canónico compartido propuesta en el PR #42. Este documento es una propuesta de diseño e investigación; no implementa todavía estas funciones.

## 1. Regla absoluta para iniciar una partida nueva

Un jugador que inicia una partida desde cero **solo puede comenzar en un planeta biológicamente virgen**, sin vida previa ni biosfera establecida.

No basta con que el lugar elegido esté deshabitado mientras existan organismos, linajes o ecosistemas en otras regiones del mismo planeta. La condición se aplica al planeta completo.

El planeta sí puede ser antiguo y geológicamente activo. Puede tener océanos, hielo, volcanes, atmósfera primordial, minerales, compuestos orgánicos, fumarolas, charcas y ambientes prebióticos. Lo que no puede tener es vida ya establecida.

Esto permite que cada nueva partida viva el origen de la vida y no llegue a un planeta donde la evolución ya comenzó por otro jugador.

### 1.1 Estados de elegibilidad propuestos

| Estado biológico del planeta | Significado | ¿Elegible para un inicio nuevo? |
|---|---|---|
| ABIOTIC_HABITABLE | No existe vida; hay condiciones y química prebiótica compatibles con el inicio | Sí |
| ABIOTIC_UNSUITABLE | No existe vida, pero el planeta no permite comenzar la etapa inicial | No, hasta que cambie el estado ambiental |
| ORIGIN_RESERVED | Un jugador recibió la asignación de inicio y está comenzando el origen de vida | No, evita asignaciones incompatibles simultáneas |
| BIOSPHERE_ACTIVE | Existe vida, aunque sea microscópica, o una línea evolutiva iniciada por jugadores | No |
| COMPLEX_BIOSPHERE | Existen ecosistemas evolucionados, especies complejas o civilizaciones | No |
| EXTINCT_AFTER_LIFE | Hubo vida, pero una extinción acabó con la biosfera detectable del juego | No por defecto; requiere una regla futura explícita para un nuevo ciclo de origen |

La última distinción es deliberada: un planeta que perdió toda su vida no debe convertirse automáticamente en un planeta virgen a ojos del sistema de inicio. Conserva una historia biológica. Una futura reaparición espontánea de vida, si se diseña, será un acontecimiento del mundo compartido, no una forma de borrar el pasado y asignar una nueva partida sin explicación.

### 1.2 La asignación debe ser atómica en el futuro online

Cuando varios jugadores soliciten una partida nueva, el sistema debe reservar el planeta virgen elegido de manera coherente. No puede entregar el mismo planeta como «origen exclusivo» a dos jugadores independientes y luego simular dos biosferas privadas contradictorias.

La asignación debe guardar al menos:
- universe_id;
- planet_id;
- estado de elegibilidad;
- player_origin_id o identificador del linaje inicial;
- start_context_id;
- fecha o tick del universo;
- versión de las reglas que realizaron la asignación.

Si el jugador crea una partida offline, la reserva pertenece a esa partida local. No se debe asumir que una reserva offline modifica el universo online compartido hasta que exista un sistema explícito de sincronización.

## 2. La excepción futura: nacer como descendiente de un amigo

El PO establece una excepción para el futuro multijugador/crossplay: un jugador puede incorporarse a un planeta que ya tiene vida evolucionada **si aparece como hijo o hija de una criatura de un amigo**.

Eso no equivale a permitir un segundo origen independiente en ese mundo. El nuevo jugador entra como parte de un linaje que ya existe:
- nace mediante el sistema real de reproducción del juego;
- forma parte de la población y cronología compartidas;
- hereda los rasgos que correspondan según las reglas genéticas;
- aparece en el entorno donde la criatura progenitora puede reproducirse;
- no crea una copia paralela del planeta ni reinicia su historia.

La excepción requiere que en el futuro existan reproducción, herencia, descendencia controlable, permisos/privacidad para incorporarse a la familia o grupo de un amigo y sincronización de la biosfera. No se implementa en ORIGIN 001 ni debe simularse con un teletransporte de personaje.

Un jugador que nace de una criatura amiga no comienza la historia evolutiva del planeta: se incorpora a ella como descendiente.

## 3. El planeta compartido conserva su historia cuando empieza la vida

Cuando un jugador recibe un planeta elegible y comienza allí la vida:
1. el planeta pasa de ABIOTIC_HABITABLE a ORIGIN_RESERVED;
2. cuando el origen se confirma, pasa a BIOSPHERE_ACTIVE;
3. su identidad, geografía basal e historia geológica no cambian por la partida;
4. la biosfera empieza a formar parte del estado mutable compartido;
5. ese planeta deja de ser elegible para nuevos orígenes independientes.

La cinemática, la simulación prebiótica y la etapa jugable deben consumir el mismo estado. No debe haber un vídeo que describa un planeta virgen mientras la escena jugable contiene una biosfera ya evolucionada.

## 4. Catástrofes: acontecimientos del mundo, no castigos arbitrarios

El PO quiere que los acontecimientos naturales y cósmicos puedan causar pérdidas, extinciones, transformaciones y, en casos extremos, la destrucción de un planeta o sistema. La supervivencia depende de la adaptación, la preparación, el refugio, la movilidad y la posibilidad de escapar.

La regla de diseño propuesta es:

**Una catástrofe debe surgir de la historia y las condiciones del universo, tener consecuencias coherentes y ofrecer oportunidades de respuesta cuando la física y la escala del evento lo permitan. No debe aparecer únicamente para castigar al jugador o liberar memoria del ordenador.**

Se propone distinguir cuatro escalas.

### 4.1 Catástrofes locales

Afectan un microhábitat o una región:
- corrientes y mareas anómalas;
- cambios bruscos de temperatura o salinidad;
- tormentas, inundaciones o desecación;
- caída de material volcánico;
- derrumbes, sedimentación y pérdida de refugios;
- cambios de pH, toxicidad o disponibilidad de nutrientes.

Pueden dañar o matar organismos no adaptados, pero también abrir nuevos nichos, transportar nutrientes y permitir que otros linajes prosperen.

### 4.2 Catástrofes regionales del planeta

Afectan grandes áreas o sistemas ambientales:
- erupciones volcánicas extensas;
- episodios de calentamiento o enfriamiento;
- impactos grandes y sus efectos secundarios;
- acidificación, anoxia o pérdida de hábitats;
- cambios en océanos, atmósfera, hielo o corteza;
- desplazamiento de costas y destrucción de regiones.

La supervivencia puede depender de refugios, profundidad, tolerancia térmica/química, latencia, migración y adaptación previa.

### 4.3 Catástrofes planetarias o de biosfera

Pueden alterar gran parte del planeta y provocar extinciones masivas o la pérdida completa de una biosfera:
- impactos gigantes;
- colisiones planetarias;
- cambios extremos en la estrella anfitriona;
- pérdida prolongada de atmósfera u océanos;
- efectos acumulados de procesos geológicos y climáticos.

No toda catástrofe planetaria debe destruir el planeta físicamente. Hay que separar la extinción de una biosfera de la destrucción del cuerpo celeste.

### 4.4 Acontecimientos estelares y cósmicos

Son más raros y pueden afectar a planetas, lunas o sistemas enteros:
- evolución de la estrella anfitriona;
- supernovas y radiación de alta energía;
- estallidos de rayos gamma, si la distancia y orientación del haz son desfavorables;
- encuentros cercanos con otras estrellas u objetos masivos;
- perturbaciones orbitales;
- paso cercano de un agujero negro;
- impactos de asteroides o cometas procedentes de otros cuerpos;
- fusiones de estrellas de neutrones y otros eventos astrofísicos.

No todos los eventos ocurren con la misma frecuencia, intensidad o alcance. La probabilidad debe estar vinculada a la población y evolución de objetos del universo, no a una tirada arbitraria por jugador.

## 5. Qué sabemos de los agujeros negros, gusanos y otros objetos extremos

### 5.1 Agujeros negros: peligrosos, pero no aspiradoras cósmicas

Un agujero negro no succiona automáticamente todo lo que existe a su alrededor. Desde una distancia suficiente, su gravedad se comporta como la de cualquier otro objeto con la misma masa. NASA explica que, si el Sol fuera reemplazado instantáneamente por un agujero negro con la misma masa, los planetas mantendrían esencialmente sus órbitas; perderían la luz y el calor del Sol, pero no caerían automáticamente hacia el agujero negro.

El peligro aparece si un objeto se aproxima lo suficiente:
- las fuerzas de marea pueden deformar y despedazar cuerpos;
- una aproximación cercana puede alterar órbitas y desestabilizar sistemas;
- gas y polvo que caen hacia el agujero negro pueden formar un disco de acreción muy caliente y emitir radiación intensa;
- algunos sistemas pueden producir chorros de partículas de alta energía.

Por ello, un sistema solar podría ser destruido o desorganizado por una interacción suficientemente cercana con un agujero negro, pero no porque un agujero negro situado en cualquier parte de la galaxia «aspire» el sistema desde lejos. El evento debe depender de la masa, trayectoria, distancia, velocidad, estructura orbital y actividad del agujero negro.

Fuentes:
- NASA, Black Holes: https://science.nasa.gov/universe/black-holes/
- NASA, What Happens When Something Gets Too Close to a Black Hole?: https://science.nasa.gov/universe/black-holes/what-happens-when-something-gets-too-close-to-a-black-hole/
- NASA, 10 Questions You Might Have About Black Holes: https://science.nasa.gov/solar-system/10-questions-you-might-have-about-black-holes/

### 5.2 Supernovas y estallidos de rayos gamma

Una supernova cercana y, especialmente, un estallido de rayos gamma orientado hacia un planeta pueden alterar la química atmosférica y aumentar la exposición de la superficie a radiación ultravioleta dañina.

Sin embargo, no es correcto afirmar que toda supernova cercana esteriliza automáticamente un planeta. Importan la distancia, el tipo de evento, la dirección de la radiación, la atmósfera, el campo magnético, el océano y los refugios disponibles. Un estudio reciente sobre el efecto de supernovas cercanas concluye que la atmósfera terrestre ofrece una protección considerable en escenarios modelados; otros modelos investigan escenarios más dañinos. El juego debe representar la incertidumbre y no convertir cada evento en exterminio total garantizado.

Fuentes:
- NASA Astrobiology, How Deadly Would a Nearby Gamma Ray Burst Be?: https://astrobiology.nasa.gov/news/how-deadly-would-a-nearby-gamma-ray-burst-be/
- NASA Astrobiology, Could Recent Supernovae be Responsible for Mass Extinctions?: https://astrobiology.nasa.gov/news/could-recent-supernovae-be-responsible-for-mass-extinctions/
- Nature Communications (2024), Earth’s atmosphere protects the biosphere from nearby supernovae: https://www.nature.com/articles/s43247-024-01490-9

### 5.3 Agujeros de gusano

Los agujeros de gusano aparecen como soluciones posibles en ciertos tratamientos matemáticos de la relatividad general, pero no se han observado y no sabemos cómo producirlos o mantenerlos abiertos. No son agujeros negros ni un tipo confirmado de catástrofe astronómica.

Para Ecos del Cosmos:
- no deben incluirse como peligro científico confirmado;
- podrían reservarse como fenómeno hipotético o licencia de ciencia ficción muy avanzada;
- no deben funcionar como sistema ordinario de limpieza de planetas;
- si se incorporan, la interfaz y la narrativa deben dejar claro que el juego está especulando.

Fuente: NASA Goddard, Wormholes, Time Travel, and Faster-Than-Light Theories: https://science.gsfc.nasa.gov/attic/cosmicopia.gsfc.nasa.gov/qa_sp_sl.html

### 5.4 Agujeros blancos y otros fenómenos

Los agujeros blancos aparecen en soluciones matemáticas idealizadas, pero no existe una identificación observacional confirmada de un objeto astronómico de ese tipo. No deben tratarse como parte habitual del catálogo de objetos reales.

En cambio, estrellas de neutrones, púlsares y magnetares sí son objetos astrofísicos distintos de los agujeros negros. Pueden ser fuentes de radiación y fenómenos energéticos extremos, pero no son «agujeros» ni deben compartir automáticamente su comportamiento.

## 6. Fragmentos planetarios que viajan a otros mundos

La idea del PO de que los restos de un planeta destruido puedan viajar por el espacio y caer en otro planeta es científicamente plausible como escenario, con matices importantes.

Los impactos de gran energía pueden expulsar material de la superficie de un planeta. Se han identificado meteoritos en la Tierra cuyo origen es Marte. Los fragmentos pueden entrar en órbita, escapar del planeta de origen, viajar durante largos periodos, ser desviados por la gravedad y, en algunos casos, impactar otro cuerpo.

Eso no significa que todos los restos de un planeta destruido lleguen a otros mundos ni que el material conserve intactos organismos vivos. Los impactos, el tránsito espacial, la radiación y la entrada atmosférica son condiciones severas. La transferencia de vida protegida dentro de rocas (litopanspermia) se estudia como posibilidad, pero no está demostrada como explicación del origen de la vida terrestre.

Fuentes:
- National Academies, Planetary Protection Classification of Sample Return Missions from the Martian Moons: https://www.nationalacademies.org/read/25357/chapter/3
- National Academies, Mars Sample Return: Issues and Recommendations: https://www.nationalacademies.org/read/5563/chapter/5
- Astrobiology, Resolving the History of Life on Earth by Seeking Life As We Know It on Mars: https://journals.sagepub.com/doi/full/10.1089/ast.2021.0043
- PubMed, Transfer of Rocks Between Planetary Systems: Panspermia Revisited: https://pubmed.ncbi.nlm.nih.gov/36475961/

### 6.1 Cómo podría verse y funcionar en el juego

Un acontecimiento de destrucción planetaria podría generar:
1. eyección de fragmentos de tamaños y composiciones diferentes;
2. anillos, familias de escombros o trayectorias orbitales, según la energía y la geometría;
3. meteoros y meteoritos que alcanzan otros cuerpos con el tiempo;
4. depósitos minerales, volátiles o compuestos orgánicos en el mundo receptor;
5. una posibilidad excepcional, no garantizada, de que algún material protegido transporte estructuras biológicas viables.

En etapas avanzadas, un jugador sobre la superficie de un planeta cercano podría ver el destello, la expansión de escombros, lluvias de meteoros posteriores y cambios en el cielo. El acontecimiento se registra en la historia compartida del universo.

No hace falta simular cada fragmento de forma física hasta el detalle absoluto. Puede utilizarse una simulación orbital simplificada y determinista, con unos pocos fragmentos representativos visibles y un inventario estadístico del resto.

## 7. La limpieza técnica de criaturas y planetas no debe depender de catástrofes

Esta es la distinción técnica más importante del documento:

**La optimización y la eliminación de entidades temporales no deben confundirse con la extinción biológica.**

No sería justo destruir una población, matar a un jugador o provocar una catástrofe planetaria solo porque el ordenador se está quedando sin memoria. Las catástrofes son acontecimientos del universo y del juego, no un recolector de basura.

Se proponen mecanismos técnicos independientes:

### 7.1 Simulación por proximidad y nivel de detalle

- Cerca del jugador: organismos individuales, animación, física, comportamiento y colisiones completas según presupuesto.
- A media distancia: comportamiento simplificado y menor frecuencia de actualización.
- Lejos del jugador: poblaciones agregadas por especie/linaje, con cantidades, energía, reproducción, mortalidad y migración aproximadas.
- Planeta sin jugadores activos: simulación dormida o resumida; al volver a visitarlo se recupera su estado usando el tiempo transcurrido y reglas deterministas.

### 7.2 Liberación de representación, no borrado de historia

Cuando un organismo está lejos:
- se puede retirar su nodo visual y físico de memoria;
- se conserva su identidad o se agrega a un grupo estadístico si no necesita identidad individual;
- sus efectos ecológicos relevantes siguen registrados;
- se reconstruyen agentes visibles cuando vuelven a ser necesarios.

Los organismos temporales, partículas, efectos y restos sin valor persistente sí pueden liberarse cuando terminan su función.

### 7.3 Gestión de poblaciones y presupuestos

Cada microhábitat, región y planeta debe tener presupuestos configurables:
- máximo de organismos individuales activos;
- máximo de agentes con IA completa;
- frecuencia de simulación por distancia;
- límite de partículas, restos y objetos temporales;
- tamaño de los grupos estadísticos;
- frecuencia de persistencia y recuperación.

Si una población crece demasiado, se regula primero mediante las reglas ecológicas: alimento, competencia, depredación, enfermedad, reproducción, migración y capacidad del hábitat. La reducción de detalle o la agregación estadística debe ocurrir antes de recurrir a una catástrofe.

### 7.4 Planetas con jugadores y planetas sin jugadores

Un planeta con jugadores no debe eliminarse ni reiniciarse para ahorrar recursos. Se simulan en detalle las zonas activas y se simplifican las lejanas. Su identidad, historia y estado persistente se conservan.

Un planeta sin jugadores puede descargarse de memoria y dejar de ejecutar procesos costosos a máxima frecuencia. No por ello deja de existir ni se borra. Al volver a visitarlo, su evolución se reconstruye o actualiza mediante una simulación resumida.

Una destrucción real del planeta puede ocurrir si el universo y sus condiciones la justifican, pero no debe ser una política de gestión de memoria.

## 8. Cómo hacer que una catástrofe sea peligrosa sin hacer imposible el juego

La supervivencia no debe depender de un simple sorteo desconectado de las capacidades del organismo. La probabilidad de daño o muerte debe derivarse de:
- intensidad y duración del evento;
- temperatura, presión, radiación, composición química u otro estrés;
- adaptación actual del organismo;
- ubicación y profundidad;
- refugios y barreras ambientales;
- tiempo de aviso y capacidad de desplazamiento;
- comportamiento y decisiones del jugador.

Las posibles respuestas incluyen:
- resistir gracias a una adaptación;
- refugiarse o adherirse a una superficie protegida;
- desplazarse lentamente fuera de la zona;
- entrar en una forma de latencia si esa especie puede hacerlo;
- migrar mediante corrientes u otros mecanismos físicos;
- escapar del planeta cuando la etapa y las capacidades lo permitan.

Una catástrofe local puede ser mortal para un organismo no adaptado sin matar a toda la biosfera. Un evento global extremo puede dejar muy pocas posibilidades. El juego no debe prometer que siempre habrá una salida.

### 8.1 Avisos y lectura del peligro

Cuando sea físicamente posible, el juego debe dar señales:
- cambios de corriente, temperatura, química, luz o presión;
- sonidos y vibraciones del entorno;
- comportamiento de organismos cercanos;
- señales astronómicas observables;
- cambios en el cielo y en la estrella;
- registros, sensores o conocimientos adquiridos en etapas posteriores.

No toda amenaza debe tener un aviso largo: un impacto inesperado puede sorprender. Pero una catástrofe catastrófica recurrente no debe aparecer como una muerte arbitraria que el jugador no podía anticipar ni comprender.

### 8.2 Muerte, continuidad y pérdida de progreso

Se debe distinguir la muerte del individuo de la extinción del linaje y de la destrucción de la biosfera. La continuidad mediante descendientes, parientes o miembros de la población puede convertirse en una opción de diseño, pero requiere las reglas de reproducción y herencia. No se declara implementada aquí.

La excepción de aparecer como hijo/a de un amigo y la posible continuidad del propio linaje después de perder un organismo son sistemas relacionados, pero no idénticos. Deben diseñarse por separado.

## 9. Catástrofes como memoria del universo y renovación ecológica

Una catástrofe puede transformar una biosfera sin borrar todo:
- extinguir algunos linajes y permitir que otros se expandan;
- abrir nuevos ambientes y nichos;
- transportar minerales y compuestos;
- cambiar la química, temperatura y disponibilidad de energía;
- cubrir o exponer hábitats;
- iniciar una sucesión ecológica.

Si una biosfera desaparece, el planeta conserva un registro de que existió. Fósiles, capas geológicas, restos químicos, estructuras y señales orbitales pueden ser parte de su historia futura.

La limpieza ecológica natural ocurre por procesos del mundo. La limpieza técnica ocurre mediante LOD, agregación, descarga y presupuestos. No deben mezclarse.

## 10. Consistencia del futuro universo online

En un universo compartido, un evento global no puede ocurrir de forma independiente en la copia de cada jugador.

Se propone que los acontecimientos relevantes tengan:
- un event_id persistente;
- un objeto o región afectados;
- instante lógico del universo;
- causas y parámetros;
- semilla o parámetros deterministas;
- cambios de estado resultantes;
- registro de poblaciones/linajes afectados cuando corresponda.

La autoridad del mundo decide el evento y sus resultados. Los clientes reciben y representan el mismo suceso. Los servidores pueden distribuir las regiones, pero el estado lógico del planeta debe ser coherente.

En modo offline la simulación puede usar el mismo modelo determinista local. No debe confundirse una catástrofe de una partida aislada con un acontecimiento del universo online compartido.

## 11. Requisitos de aceptación para una futura implementación

1. El selector de partida nueva solo acepta planetas ABIOTIC_HABITABLE.
2. Un planeta con vida microbiana, vida introducida por jugador o biosfera evolucionada nunca se ofrece como origen independiente.
3. La excepción de incorporación a un planeta habitado requiere una criatura progenitora de un amigo y un nacimiento real mediante reproducción; queda pendiente de multijugador.
4. Una vez iniciado el origen de vida, el planeta deja de ser elegible para nuevos inicios independientes.
5. El estado EXTINCT_AFTER_LIFE conserva el historial y no se convierte automáticamente en planeta virgen.
6. La gestión de memoria no destruye jugadores, linajes o planetas como método de limpieza.
7. Los agentes lejanos pueden agregarse o descargarse visualmente sin borrar el estado ecológico persistente.
8. Una población excesiva se gestiona con presupuestos y procesos ecológicos antes de considerar eventos extremos.
9. Las catástrofes proceden de condiciones y eventos del universo, con causas, escala y consecuencias coherentes.
10. Los eventos compartidos tienen un único registro canónico, no una tirada aleatoria diferente para cada cliente.
11. La supervivencia considera exposición, adaptación, refugio, aviso y escape; no una probabilidad arbitraria aislada.
12. Los restos de impactos pueden alcanzar otros planetas cuando la dinámica orbital lo permita; la transferencia de vida viable es rara e incierta, no garantizada.
13. La descarga de un planeta inactivo conserva su estado y permite reconstruirlo al regresar.
14. Los efectos y restos temporales se eliminan al expirar sin borrar historia o descubrimientos relevantes.

## 12. Relación con las entradas y estado del trabajo

Esta especificación afecta principalmente a:
- **Entrada 005 — Persistencia:** estado del planeta, elegibilidad, identidad, linaje y eventos.
- **Entrada 008 — Narrativa/cinemáticas:** representación de historias planetarias y catástrofes observables.
- **Entrada 009 — Escalas:** streaming entre sistema, planeta, región y microhábitat.
- **Entrada 010 — Mundo celular:** poblaciones, hábitats, presupuestos y simulación agregada.
- **Entrada 011 — Célula y etapa:** supervivencia, adaptación, latencia y continuidad individual.
- **Entradas posteriores:** reproducción avanzada, ecosistemas complejos, catástrofes espaciales, exploración, civilizaciones y multijugador/crossplay.

No cambia la numeración oficial de ORIGIN 001-PROTOTYPE ni amplía automáticamente el alcance de Entrada 010 v2. Estos son contratos y requisitos para ordenar el trabajo futuro.

## 13. Decisiones y pendientes

### Confirmado por el PO
- Una partida nueva comienza solo en un planeta sin vida previa.
- La excepción futura es incorporarse a un planeta evolucionado como hijo/a de una criatura de un amigo.
- Las catástrofes naturales y espaciales pueden extinguir poblaciones, destruir mundos y matar jugadores si no sobreviven o escapan.
- La supervivencia depende de adaptación, capacidad de huida y circunstancias; no se busca hacer imposible el juego.
- Los restos de un planeta destruido pueden viajar y alcanzar otros cuerpos, creando acontecimientos observables en etapas avanzadas.
- Se desea controlar el coste de criaturas y planetas mediante limpieza/gestión automática.

### Decisiones técnicas propuestas
- Separar elegibilidad biológica del planeta y su estado de carga en memoria.
- Reservar/consumir de forma coherente un planeta virgen al asignar un origen.
- Agregar poblaciones lejanas y descargar nodos sin borrar sus datos.
- Hacer que las catástrofes sean eventos físicos/biológicos del universo, nunca un recolector de basura.
- Guardar un registro persistente de eventos globales y regionales.

### Pendiente de investigación y diseño
- Reglas y frecuencias de catástrofes en función de tipos de estrella y sistema.
- Modelo simplificado de impactos, eyección, órbitas y llegada de fragmentos.
- Cómo simular ecosistemas cuando un planeta no tiene jugadores activos.
- Cómo continuar después de la muerte del organismo controlado sin violar la regla del inicio virgen.
- Qué eventos pueden afectar planetas con jugadores y bajo qué reglas de protección/aviso.
- Cómo se distribuyen los eventos entre servidores y regiones en el futuro online.

**Estado:** documento de investigación y diseño complementario. No modifica código, no declara implementado el multijugador, la reproducción, las catástrofes ni la gestión LOD. Pendiente de revisión del PO y de integración ordenada con la arquitectura del universo compartido.


## 14. Auditoría del código existente (rama de Claude revisada el 2026-12-18)

Se revisaron los archivos completos juego/scripts/nucleo/partida.gd y juego/scripts/vista/cinematica_inicio.gd en la rama claude/origin001-e010p-microbio-sensorial.

### Lo que ya está parcialmente alineado

- Partida.UNIVERSO fija el valor 20261206.
- Partida.nueva() genera una semilla distinta para la nueva partida.
- Partida.mundo() construye Universo.new(UNIVERSO) y llama a buscar_mundo_inicial(0, 4000, semilla % 100000). Por tanto, la semilla de partida selecciona un mundo inicial a partir de una base de universo fija; no significa que se genere un universo maestro completamente nuevo cada vez.
- Partida.mundo() obtiene también formacion_mundo() y entorno_origen() para ese mundo.
- cinematica_inicio.gd llama a Partida.mundo() en _ready() y utiliza los mismos datos de galaxia, sistema, planeta, formación y entorno para construir las fases cinematográficas.
- En particular, _crear_galaxia() consulta universo.galaxia(mundo["galaxia"]); _crear_sistema_joven(), _crear_colision() y _crear_origen() consumen datos de la partida y/o usan subsemillas derivadas de Partida.semilla.
- La constante SEMILLA de cinematica_inicio.gd inicializa el campo de puntos de fondo construido en _crear_universo(). No es la semilla que selecciona el planeta del jugador.

### Lo que falta para cumplir la nueva regla del PO

- Partida.a_diccionario() persiste actualmente la semilla de partida y el progreso, pero no una identidad global versionada del universo ni un registro compartido de estado biológico de cada planeta.
- Partida.mundo() selecciona mediante buscar_mundo_inicial(); en el código inspeccionado no se observa una consulta a un registro persistente que excluya planetas donde ya comenzó vida.
- Tampoco se observa una reserva atómica compartida que impida que dos jugadores online reciban el mismo planeta como origen independiente.
- El código consultado reconstruye el mundo determinísticamente desde la semilla, pero todavía no constituye por sí solo un sistema de universo online persistente con historial mutable compartido.
- La cinemática ya comparte buena parte de los datos del mundo de la partida. El trabajo futuro consiste en fortalecer la fuente canónica de identidad/historia del planeta, añadir la elegibilidad biológica y hacer que la cinemática represente la historia completa del planeta asignado, no en rehacer sin motivo la conexión que ya existe.

### Consecuencia para el plan

No se debe descartar ni reemplazar Partida.mundo() o la cinemática actual sin una auditoría adicional de Universo, sus pruebas y todos sus consumidores. La evolución preferible es extender el contrato actual de selección para que consulte planetas elegibles y mantenga la compatibilidad con los guardados existentes mediante migraciones versionadas.

**Límite de la auditoría:** se revisaron los dos archivos indicados en la rama de Claude. No se inspeccionó aquí la implementación interna de Universo, ni se ejecutó Godot o sus pruebas. Por tanto, no se afirma que el catálogo actual contenga un número determinado de galaxias ni que el comportamiento esté validado en ejecución.


## 15. Hallazgos ampliados en el generador científico actual

Se inspeccionó también juego/scripts/ciencia/universo.gd en la rama claude/origin001-e010p-microbio-sensorial.

### 15.1 La galaxia de inicio actual está fijada en el índice cero

- Universo.galaxia(i) construye una galaxia determinista para el índice i.
- Sin embargo, Partida.mundo() pasa el valor 0 como argumento de galaxia a buscar_mundo_inicial().
- Por tanto, el inicio actual busca sistemas dentro de la galaxia 0. El índice de sistema se desplaza con la semilla de partida, pero todavía no se selecciona una galaxia entre múltiples galaxias.
- En el archivo inspeccionado no aparece un límite o catálogo global que defina cuántas galaxias forman el universo. La función acepta un índice, pero eso no equivale a haber definido el tamaño total del universo jugable.

### 15.2 El filtro de planeta inicial contradice la atmósfera primordial

buscar_mundo_inicial() exige actualmente que la atmósfera sea nitrogeno_oxigeno y que la temperatura esté entre 230 K y 320 K. El propio diseño DISENO_CONTINUIDAD_ESCALAS.md había identificado que una atmósfera rica en oxígeno libre corresponde a una biosfera que ya ha alterado el planeta, y no es la representación adecuada del comienzo prebiótico terrestre.

El filtro de inicio deberá basarse en habitabilidad prebiótica y condiciones ambientales plausibles, no exigir oxígeno libre ni ozono. La composición concreta dependerá del modelo de atmósfera, presión, agua, fuentes de energía, radiación y química del planeta; no se debe sustituir simplemente un requisito de O2 por una única receta atmosférica universal.

### 15.3 Dos de los hábitats descritos no son seleccionables por el filtro actual

buscar_mundo_inicial() solo acepta familias rocoso y oceanico. Sin embargo, entorno_origen() también contiene la rama helado → oceano_bajo_hielo y una salida alternativa gotas_atmosfericas. Esas rutas no pueden seleccionarse a través del filtro actual porque las familias helado y otros mundos compatibles quedan excluidas antes de llegar a entorno_origen().

La corrección debe permitir evaluar mundos helados con océanos internos y otras clases pertinentes, sin forzar que todos sean aptos. La elegibilidad dependerá de sus condiciones reales simuladas y de que el sitio inicial tenga agua líquida, fuentes de energía y química compatible cuando la ruta de origen lo requiera.

### 15.4 La ruta prebiótica está simplificada y vinculada a la familia

El código asigna:
- mundo oceánico → fumarola hidrotermal;
- mundo rocoso con lunas → poza de marea;
- mundo rocoso sin lunas → poza termal;
- otras familias → gotas atmosféricas como alternativa.

Es un primer selector ilustrativo, no una historia prebiótica completa. En el diseño futuro, la ruta de origen debe pertenecer al historial del planeta y considerar varios factores; una luna puede influir en mareas, pero no debería decidir por sí sola que hubo una poza de marea ni que la vida surgió allí. Gotas atmosféricas debe permanecer marcada como hipótesis de juego especulativa, no como mecanismo demostrado.

### 15.5 La historia de impactos ya es determinista, pero todavía es un modelo limitado

formacion_mundo(g, s, k) produce de manera determinista una historia simplificada con entre dos y cinco cuerpos y calcula escombros/lunas potenciales. La cinemática consume esos datos y por eso la cantidad y características del choque pueden variar según el planeta de la partida.

Esto es una base aprovechable: no hay que sustituir a ciegas toda la secuencia. Más adelante se debe ampliar el catálogo de historias de formación: acreción ordinaria, impactos menores múltiples, impactos gigantes, colisiones rasantes, impactos erosivos, sistemas binarios/de contacto y escenarios con escombros que no terminan necesariamente en lunas. También debe separarse el material que queda ligado al planeta, el que forma satélites, el que escapa y el que puede alcanzar otros cuerpos.

### 15.6 La etapa evolutiva de la estrella necesita una auditoría científica

En estrella(g, s), la etapa (secuencia principal, gigante roja, enana blanca, estrella de neutrones o agujero negro) se elige con un sorteo independiente de la masa y sin edad estelar explícita. Aunque algunas ramas reajustan la masa, la selección de etapa no sigue todavía una historia física de evolución estelar.

Antes de usar estos datos para predecir catástrofes, edad de sistemas, supernovas o habitabilidad, hay que vincular masa inicial, metalicidad si se incluye, edad, vida estelar, remanente y condiciones del sistema. No se debe asignar una probabilidad de supernova o agujero negro directamente a una estrella de cualquier masa.

### 15.7 Orden recomendado de corrección

1. Definir el tamaño/identidad del universo y permitir seleccionar un galaxy_id, no solo el índice 0.
2. Crear un StartContext estable y versionado con universo, galaxia, sistema, planeta, historia y sitio.
3. Sustituir el filtro atmosférico actual por criterios de habitabilidad prebiótica; recuperar el acceso válido a los hábitats helados y las demás rutas compatibles.
4. Introducir el estado biológico persistente del planeta y excluir cualquier mundo con vida previa del selector de origen independiente.
5. Guardar la identidad del mundo y la versión del generador sin romper partidas existentes.
6. Ampliar el modelo de historias planetarias y rutas prebióticas.
7. Auditar la evolución estelar antes de conectar sus fases a catástrofes cósmicas.

**Límite de la inspección:** se revisó el contenido de Universo.gd y los fragmentos completos de Partida.gd y cinematica_inicio.gd indicados anteriormente. No se inspeccionaron todos los consumidores de estos datos ni se ejecutaron las suites de Godot. Los hallazgos son una auditoría estática, no una prueba de ejecución.
