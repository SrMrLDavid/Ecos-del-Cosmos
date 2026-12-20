# Universo canónico compartido, generación determinista y selección del origen de partida

> **Aclaración del Product Owner — 2026-12-18.** Especificación documental para ORIGIN 001-PROTOTYPE y para la futura arquitectura online/crossplay. No modifica ni declara validado el código.

## 1. Requisito central confirmado

**Ecos del Cosmos tendrá un único universo canónico compartido por todos los jugadores.** No se crea un universo, galaxia, sistema estelar ni planeta nuevo cada vez que alguien inicia una partida.

Todos comparten la misma estructura:
- el mismo conjunto lógico de galaxias;
- las mismas galaxias, con identidad, posición y contenido estables;
- los mismos sistemas estelares y cuerpos celestes;
- los mismos planetas, con las mismas características y el mismo pasado;
- los mismos identificadores para cualquier lugar visitado desde cualquier plataforma.

Lo que puede variar entre partidas es **el lugar asignado para comenzar**: galaxia, sistema estelar, planeta, región, sitio y microhábitat. Una partida nueva selecciona una ubicación dentro del universo existente; no vuelve a generar el universo.

Si dos jugadores llegan al mismo planeta, deben encontrar el mismo planeta y su misma historia. En el futuro online, sus acciones podrían modificar un estado ecológico compartido, de acuerdo con reglas de persistencia todavía por diseñar.

## 2. Las capas del mundo

| Capa | Significado | ¿Varía por partida? |
|---|---|---|
| Universo canónico | Identidad y estructura cósmica completa | No |
| Galaxia | Objeto concreto dentro de ese universo | No se regenera; puede cambiar cuál se elige como inicio |
| Sistema estelar | Estrella, órbitas y cuerpos del sistema | No se regenera; puede cambiar cuál se elige |
| Planeta | Cuerpo con identidad, propiedades y geografía basal | No se regenera; puede cambiar cuál se elige |
| Historia planetaria | Formación, impactos, enfriamiento, océanos, geología y contexto prebiótico | No se vuelve a sortear por jugador |
| Sitio inicial | Coordenadas y entorno de aparición | Sí, según selección y habitabilidad |
| Estado vivo persistente | Ecosistemas, linajes, poblaciones, descubrimientos y cambios de jugadores | Puede cambiar con el tiempo |

**Ejemplo:** si un planeta es oceánico y su historia incluye impactos y actividad hidrotermal, seguirá siendo ese mismo planeta para todos. Una partida puede comenzar en una fumarola y otra en una región costera si las reglas lo permiten; el planeta no se transforma en uno helado para el segundo jugador ni recibe un pasado distinto.

## 3. Semillas e identificadores: separar universo de punto de inicio

El documento existente DISENO_CONTINUIDAD_ESCALAS.md describe una galaxia fija (UNIVERSO=20261206) y una semilla de partida que puede elegir sistema y planeta. Esa descripción pertenece a una etapa anterior del diseño. La aclaración del PO amplía el alcance del universo fijo: debe contener múltiples galaxias, no una sola.

Se propone separar:

### 3.1 Identidad global

- **universe_id:** identificador estable del universo oficial.
- **universe_master_seed:** semilla maestra fija y común a todos los clientes.
- **generator_version:** versión del algoritmo que permite reconstruir los objetos.
- **universe_schema_version:** versión de los datos persistidos.

Estos valores no se vuelven a sortear al pulsar «Nueva partida».

### 3.2 Identidades de objetos

Cada objeto tendrá una identidad estable dentro del universo: galaxy_id, star_system_id, star_id, planet_id, moon_id, site_id y habitat_id.

La generación de cada objeto dependerá de la identidad del universo, la versión del generador y la identidad/ruta del objeto. El planeta se deriva de su sistema y su propio ID; no del azar temporal del jugador que lo visite.

~~~text
UNIVERSO CANÓNICO
  universe_id + universe_master_seed + generator_version
    └─ GALAXY_ID
       └─ STAR_SYSTEM_ID
          ├─ STAR_ID
          ├─ PLANET_ID
          │  ├─ historia geológica fija
          │  ├─ perfil de origen prebiótico
          │  ├─ geografía y regiones
          │  └─ sitios y microhábitats
          └─ otros cuerpos
~~~

Se necesita un método determinista y versionado para derivar subsemillas/parámetros. No se debe depender de un generador aleatorio que cambie silenciosamente entre versiones del motor o plataformas. La misma identidad debe reconstruirse igual en momentos y dispositivos distintos.

### 3.3 Semilla de selección del inicio

Cada partida puede tener una semilla independiente de selección, o recibir una asignación del servicio online. Esta semilla **solo elige dónde comienza el jugador** dentro del universo canónico.

Puede seleccionar una galaxia, un sistema, un planeta elegible, una región, un sitio y un microhábitat con condiciones apropiadas para la etapa inicial.

La selección debe comprobar la habitabilidad definida por el juego. No debe asignar normalmente un planeta totalmente fundido o esterilizado a una protocélula, a menos que exista una mecánica deliberada de espera, recuperación o llegada posterior de precursores/vida.

La ubicación asignada queda guardada. Cargar la partida devuelve al mismo lugar. Una partida nueva puede seleccionar otro lugar, pero no altera la identidad ni las características de ningún cuerpo celeste.

## 4. La historia y la ruta prebiótica pertenecen a cada planeta

El acontecimiento o conjunto de procesos que permite la aparición de vida **no debe sortearse otra vez cada vez que un jugador visita ese planeta**.

Cada planeta tendrá un perfil propio, derivado de su historia y condiciones. Planetas distintos pueden presentar rutas o combinaciones diferentes, por ejemplo:
- sistemas hidrotermales y gradientes geoquímicos;
- charcas o ambientes con ciclos húmedo-seco;
- ambientes helados con salmueras o agua subsuperficial;
- poros y superficies minerales;
- aporte de compuestos orgánicos por material extraterrestre, sin asumir que eso demuestra que la vida surgió allí.

La variación entre partidas procede de visitar planetas diferentes, no de reescribir el pasado de un mismo planeta.

**Precisión científica:** un meteorito, una colisión o una erupción no deben convertirse automáticamente en la causa demostrada de la abiogénesis. Pueden modificar ambientes, aportar materiales o crear/destruir condiciones favorables. El origen de la vida sigue siendo una cuestión abierta; las rutas del juego se presentarán como modelos plausibles, no como hechos demostrados.

Se separan tres conceptos:
1. **Origen de vida del planeta:** ruta y región donde la vida pudo surgir, dentro de la historia planetaria.
2. **Inicio del personaje:** punto elegido para el jugador dentro de un sitio/hábitat válido.
3. **Estado actual de la biosfera:** dato persistente que puede evolucionar.

## 5. La cinemática debe usar el mismo mundo y el mismo punto de inicio

La apertura debe representar una sola realidad:
1. Big Bang y expansión inicial: secuencia común.
2. Vista de la estructura general del universo canónico.
3. Viaje narrativo hacia la galaxia asignada a esa partida.
4. Sistema estelar y planeta exactos asignados.
5. Resumen visual de la historia real de ese planeta: impactos, colisiones, enfriamiento, volcanismo, océanos, hielo y atmósfera, según corresponda.
6. Contexto prebiótico y ruta de origen de vida registrados para el planeta.
7. Descenso al sitio y microhábitat concretos donde aparece el personaje.
8. Transición continua al control del jugador.

La cinemática no debe inventar un planeta de atrezo ni escoger eventos distintos de la historia guardada. Debe leer el mismo contexto que consumen el selector de inicio, el mundo y la simulación.

**Contrato propuesto:** un contexto de inicio, llamado provisionalmente StartContext o evolución del registro Sitio, contendrá como mínimo universe_id, generator_version, galaxy_id, star_system_id, star_id, planet_id, planet_history_id, origin_pathway_id, site_id, habitat_id, coordenadas y estado inicial. Los nombres finales deben armonizarse con las clases existentes antes de implementar.

## 6. Universo compartido no significa un único proceso de servidor

Hay que separar el mundo lógico de la infraestructura que lo ejecuta. Un universo puede ser único y persistente aunque se distribuya entre muchos servidores o procesos. Las regiones pueden asignarse a nodos diferentes siempre que todos consulten y actualicen una autoridad común y no creen copias incompatibles del mundo.

«Un universo para todos» significa mismos IDs y generación determinista, un estado canónico por objeto compartido, reglas comunes de persistencia y posibilidad de compartir consecuencias según el diseño. No significa que todo se cargue en memoria, se simule a máxima resolución ni se ejecute en un solo ordenador.

La generación bajo demanda, streaming, niveles de detalle y distribución de carga serán necesarios para la escala y para los equipos modestos.

## 7. Base canónica y estado mutable online

Se propone separar dos clases de información:

### 7.1 Base canónica determinista
Topología del universo, cuerpos celestes, parámetros basales, geografía de referencia e historia planetaria. Se puede reconstruir con semillas e IDs y debe coincidir entre plataformas.

### 7.2 Estado persistente mutable
Poblaciones, linajes, adaptaciones, extinciones, ecosistemas, descubrimientos, construcciones, colonias y cambios causados por jugadores. En el futuro online requiere persistencia con autoridad del servidor; no se debe permitir que dos clientes sobrescriban libremente una historia planetaria con resultados contradictorios.

El modo offline puede reconstruir la misma base canónica, pero sus cambios locales no se convierten automáticamente en cambios del universo online. La sincronización, conflictos y posible transferencia de progreso deben definirse expresamente.

Todavía no se selecciona backend, proveedor, protocolo ni modelo de servidor. En ORIGIN 001 conviene proteger los contratos de datos, IDs estables, semillas versionadas y separación entre simulación y presentación.

## 8. Varios jugadores en la misma etapa evolutiva

Queda una cuestión importante: si dos jugadores empiezan en el mismo planeta y ambos controlan una de las primeras formas de vida, no pueden ser cada uno, en una copia privada, el único origen de la vida de ese planeta si comparten el mismo mundo.

Alternativas para diseñar más adelante:
1. Distribuir jugadores nuevos entre diferentes planetas elegibles; podrán encontrarse después.
2. Permitir varios jugadores en un mismo planeta como organismos/linajes de una biosfera compartida, con cronología y ecología comunes.
3. Usar instancias privadas solo para una experiencia separada; eso ya no representa el mismo estado vivo compartido.

La opción 1, combinada con la 2 cuando coincidan jugadores, parece más alineada con el requisito del PO, pero no se declara decidida hasta diseñar progresión multijugador y cronología global.

## 9. Qué aportan las referencias

Las referencias no son idénticas; cada una aporta una pieza:
- **EVE Online:** mundo persistente de una sola comunidad/shard, con historia afectada por jugadores; también muestra que los puntos iniciales pueden distribuirse o acercarse mediante zonas de inicio. Fuentes: [FAQ oficial de EVE](https://web.ccpgamescdn.com/communityassets/pdf/EVE-Online-New-Pilot-FAQ.pdf), [Introducing Exordium](https://www.eveonline.com/es/news/view/introducing-exordium).
- **Elite Dangerous:** galaxia común y simulación galáctica compartida entre modos, aunque las sesiones/instancias no significan que todos estén físicamente juntos. Fuente: [comunicado oficial sobre compatibilidad y simulación galáctica](https://store.steampowered.com/news/posts/?appids=359320&enddate=1621449791&feed=steam_community_announcements).
- **No Man's Sky:** generación procedural determinista; Hello Games explicó que la semilla de un planeta permite reconstruir sus elementos y comunicó que los descubrimientos se comparten entre plataformas. Fuentes: [Sean Murray sobre semillas planetarias](https://www.nomanssky.com/2014/08/no-mans-sky-at-gamescom/), [Expeditions Update](https://www.nomanssky.com/expeditions-update/).
- **Star Citizen:** separación entre universo persistente, shards, instancias y distribución dinámica de servidores. Un mundo compartido no exige un solo servidor físico. Fuente: [Letter From The Chairman — Roberts Space Industries](https://robertsspaceindustries.com/en/comm-link/transmission/21301-Letter-From-The-Chairman).

La combinación buscada para Ecos del Cosmos es identidad cósmica común y persistente, generación determinista de cada lugar, selección de inicio variable, descubrimientos compartidos y, cuando exista la infraestructura, cambios persistentes del mundo.

## 10. Relación con los documentos y entradas existentes

Leer junto con:
- docs/ORIGIN_001.md;
- docs/DISENO_CONTINUIDAD_ESCALAS.md;
- docs/DISENO_PROTOCELULA.md;
- docs/REGISTRO_DE_VERSIONES.md.

La sección 2 de DISENO_CONTINUIDAD_ESCALAS.md presenta actualmente una sola galaxia fija y una semilla de partida que puede seleccionar sistema y planeta. Esa interpretación queda **superada por esta aclaración del PO**: la semilla de partida seleccionará el comienzo dentro del universo común. El documento antiguo se debe reconciliar en una actualización posterior; aquí no se ha editado ni reemplazado silenciosamente.

ORIGIN_001.md puede conservar que «Nueva partida» fija el planeta y hábitat siempre que se entienda como **asignación de inicio**, no como generación de un planeta exclusivo.

La formación avanzada por acreción/colisiones, los niveles de detalle planetarios y la simulación ecológica a gran escala siguen sujetos al alcance de las entradas oficiales. Esta aclaración no adelanta su implementación ni cambia la numeración oficial.

## 11. Requisitos de aceptación para una implementación futura

1. Dos instalaciones con el mismo universe_id y generator_version obtienen los mismos IDs, propiedades y apariencia basal para cualquier galaxia, sistema y planeta.
2. Iniciar una partida no modifica la semilla maestra ni regenera objetos del universo.
3. Dos partidas que seleccionan el mismo planet_id ven la misma historia, geografía y parámetros basales.
4. Dos partidas pueden comenzar en planetas, regiones y microhábitats distintos sin crear universos separados.
5. Cinemática, selector de inicio, guardado y mundo jugable consumen el mismo StartContext/Sitio.
6. Guardar y cargar conserva IDs, versión del generador y ubicación asignada.
7. Una nueva versión del generador no altera silenciosamente partidas existentes; requiere migración explícita o conservación del generador anterior.
8. La capa online distingue datos canónicos regenerables del estado mutable que requiere persistencia compartida.
9. Las pruebas cruzadas entre plataformas verifican que una identidad procedural produce el mismo resultado.
10. La generación bajo demanda respeta los presupuestos de memoria y rendimiento del proyecto.

## 12. Decisiones y pendientes

### Confirmado por el PO
- Hay un solo universo jugable compartido.
- Galaxias, sistemas estelares y planetas pertenecen a ese mismo universo.
- Una partida nueva puede comenzar en otra ubicación dentro de él.
- El mismo planeta conserva su identidad y pasado para todos.
- Las rutas/acontecimientos de origen de vida pueden variar entre planetas.
- La visión debe ser compatible con el futuro online y multiplataforma.

### Propuesta técnica para revisión
- Semilla maestra y versión de generador globales.
- IDs estables por galaxia, sistema, estrella, planeta y sitio.
- Semilla separada para seleccionar el inicio.
- Separación entre base canónica y estado mutable.
- Cinemática alimentada por el mismo contexto del juego.

### Pendiente de especificar
- Número, distribución, límites y escala del universo.
- Política exacta de asignación de nuevos jugadores.
- Si el tiempo y la evolución de cada planeta avanzan globalmente, por regiones o con otra regla.
- Cómo conviven varias líneas/jugadores en una misma biosfera.
- Sincronización del modo offline con el universo online.
- Backend, red, shards, persistencia y arquitectura de servidores.

**Estado:** especificación documental complementaria para revisión. No modifica código, no altera main, no declara implementado el modo online y no equivale a una aceptación técnica de las entradas de ORIGIN 001.
