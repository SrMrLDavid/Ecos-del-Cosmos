# Hallazgos históricos recuperados y huecos de documentación

Este anexo identifica información concreta que estaba dispersa en el documento recibido, en el árbol histórico y en conversaciones consolidadas. Los estados describen lo que la fuente afirma; no sustituyen verificación del código ni aceptación del PO.

## 1. Semillas, configuraciones y ambientes iniciales

La historia conserva identificadores que ayudan a relacionar prototipos y pruebas:
- Oryos — semilla 731.
- Iriion — semilla 2048.
- Velos — aparecen las semillas 1883 y 3107 en cortes diferentes; discrepancia a mantener hasta asociarla a su archivo/prototipo.
- Zarion — semilla 4201.
- Oryeth — semilla 5932.
- Prototipos iniciales de fondo estelar: canvas/área 2000×1400, 350 estrellas y semilla 12345 en uno de los cortes.

No reutilizar una semilla solo por el nombre del planeta; comprobar el corte de código y archivo de datos. Las semillas actuales del juego pueden diferir de los prototipos históricos.

## 2. Entradas y capacidades que merecen anclaje individual

### Entradas 001–010 del registro GENESIS/EON

La versión 1.0 del documento maestro de 11-oct-2026 registra:
- 001 primera célula funcional;
- 002 descubrimiento en superficie;
- 003 primera forma de vida;
- 004 cuaderno científico;
- 005 memoria persistente del juego 2D;
- 006 prototipo planetario 3D aislado;
- 007 excavación voxel 3D;
- 008 persistencia de excavación 3D;
- 009 soportes/estabilidad experimental;
- 010 construcción modular 3D preparada y pendiente de prueba.

La bitácora posterior incluye ZIP y variantes de estas entregas. Las capacidades de cada versión deben cotejarse con el contenido real de su paquete; no asumir que el número de entrada más alto incluye todos los archivos o funciones anteriores.

### Entrada 016 — agrupación de sistemas de supervivencia y creación

El historial de desarrollo recuerda una versión con:
- guardados `user://ecos_del_cosmos_excavacion_entrada016.json` y `...progreso_entrada016.json`;
- audio a 22.050 Hz;
- módulos de audio/notas, industria, cuaderno, ciclo de supervivencia, ecos 3D, fantasma de construcción, recolección, refugios y derrumbes;
- recetas/tecnologías, partes recolectables y varios niveles de refugio.
Se debe consultar el script/paquete de esa Entrada antes de declarar que esos sistemas siguen presentes, se portaron o están completos. Son evidencia de capacidades históricas y reutilizables, no prueba de que pertenezcan al runtime actual.

### Entradas 017–023 y archivo GENESIS

La fuente enlaza progresión de estabilidad, terreno, soporte, construcción, órbitas/escala y una entrega 023 que queda en `archivo/GENESIS/entregas/`. En el repositorio actual hay archivos de GENESIS/EON y entregas ZIP; debe completarse una matriz de contenido por ZIP (escenas, scripts, datos, recursos, Markdown, checksum) antes de declarar equivalencia con main.

## 3. Prototipo HTML/JavaScript y fragmentos GDScript

El Documento Maestro 1.0 conserva en su sección 19 (líneas 420–545) la descripción funcional del prototipo HTML y el análisis textual de `PlanetaProcedural`, `CriaturaJugador` y `GestorFrecuenciasEcos`; véase la actualización de `reconstrucciones/31_INVENTARIO_Y_RECUPERACION_PROTOTIPOS_HTML.md`.

Lo pendiente no es recuperar esa descripción, sino localizar los binarios/fuentes originales del ZIP/HTML editable y los tres scripts independientes, si aún existen en respaldos, ramas o equipo local. El código no debe reconstruirse desde la descripción como si fuera original.

La fuente deja claro que el prototipo y los fragmentos son referencias históricas, no un proyecto Godot completo ni necesariamente parte del runtime vigente. También falta comparar sus algoritmos con equivalentes actuales en `juego/` cuando se recuperen los archivos originales.

## 4. Evidencia científica y etiquetas

Las consolidaciones usan distinciones como evidencia respaldada, hipótesis, simplificación jugable y ficción. También recuperan matrices científicas CC-01 a CC-55 y requisitos de investigación. La cifra 55 es identificador de cobertura, no 55 funciones implementadas.

Puntos concretos:
- la mecanosensibilidad microbiana tiene base biológica; identificar deliberadamente el origen de una onda y alejarse de él se describe como simplificación jugable;
- adaptación metabólica, orgánulos, flagelos/cilios, fagocitosis, endosimbiosis y etapas procariota/eucariota requieren precisión científica por etapa;
- transferencia horizontal de genes no es lo mismo que una filogenia estrictamente ramificada;
- selección, mutación y herencia deben distinguirse de la edición voluntaria de rasgos por el jugador;
- la biología extraterrestre y los Ecos pueden usar reglas ficticias, pero deben etiquetarse como ficción interna y no afirmarse como biología terrestre comprobada;
- Poincaré: recurrencia en condiciones matemáticas determinadas no equivale a reconstrucción exacta en tiempo finito ni demuestra un mecanismo cosmológico de reinicio universal.

**Recuperación documental nueva:** se localizaron y archivaron snapshots del documento original CC-01–CC-55 de PR #1, la matriz de trazabilidad CC-01–CC-55 de PR #63, cuatro puntos de control científicos y la actualización S46/CC-48. Véase `fuentes_cientificas/README.md`. Por tanto, las 55 filas y el mapa de trazabilidad están preservados como texto, aunque las referencias individuales todavía requieran verificación.

**Pendiente científico real:** cruzar cada subclaim, cifra, fecha, proxy y ejemplo con la fuente exacta y comprobar que esta lo respalde. No inferir que una referencia externa fue leída solo porque aparece en una tabla. R1/R2/R3 indican revisión documentada y no ciencia cerrada ni aprobación del PO.

## 5. Pruebas y criterios de aceptación recuperados

La bitácora recuerda resultados muy distintos:
- pruebas headless y unitarias en escritorio;
- CI de importación, JSON, escenas, audio, empaquetado y capturas;
- revisión de imágenes y paquetes fuente;
- ejecución real por el PO en su ordenador;
- pruebas todavía pendientes en móvil, mando, bajo consumo o hardware antiguo;
- aceptación formal del PO.

La observación del PO de que dos hijas quedaban pegadas al jugador es una prueba de experiencia que corrige la interpretación de la CI. Debe conservarse como un hallazgo de comportamiento: instanciar dos mallas `Criatura` no demuestra vida autónoma, metabolismo, conducta, reproducción o población.

Cada referencia a un resultado debe ligarse a SHA/commit, run ID, seed, dispositivo, procedimiento y resultado exacto. Si falta un elemento, el resultado queda como parcial o sin verificar.

## 6. Dirección artística, audio y experiencia

La fuente conserva exigencias que no deben reducirse a «poner un tema visual»:
- estética artesanal: plastilina, papel, cartón, madera, materiales orgánicos, miniaturas/dioramas y movimiento stop-motion;
- UI con materialidad física y jerarquía legible, sin paneles planos ni neón genérico como sustituto de diseño;
- universo vivo y navegación entre escalas como propuesta I-029, aún sujeta a diseño/decisión y presupuesto;
- ecos/ondas más sutiles, con interacción física con el entorno y cuidado de fatiga auditiva;
- sonido orgánico y contextual, no beeps genéricos repetitivos;
- separar música/síntesis, sonido de efectos, eventos semánticos, animación y presentación; no duplicar gestores existentes.

La propuesta de un menú multiescala no se debe confundir con el menú 3D de célula existente: una auditoría histórica describía que este último aún no ejecutaba un viaje real por universo/galaxia/sistema/planeta.

## 7. Spore, P1/P2 y recursos externos: cifras con significado diferente

El archivo histórico conserva extracción y carga de P1/P2, subárboles, manifests, archivos LFS, estudios y PR de referencia. No combinar:
- entradas de ZIP (archivo + directorio),
- archivos extraídos,
- blobs Git,
- objetos transferidos por Git LFS,
- rutas inmediatas/familias,
- archivos cuyo contenido fue inspeccionado,
- archivos binarios que solo se inventariaron.

El estado actual del índice Spore en main dice que hay 49.994 archivos de Game & Graphics y 29.771 de Audio, y que no todos se inspeccionaron individualmente. La fuente privada permanece como referencia; no copiar código, modelos, sonidos, voces, animaciones o texturas propietarias. Las capacidades abstractas pueden inspirar una implementación nueva.

## 8. Arquitectura actual y trabajos que no se deben duplicar

Los hallazgos históricos deben conectarse al runtime existente antes de abrir sistemas paralelos. Puntos actuales a mapear:
- `Genoma`, `Criatura`, `SimCelula`, `Microbios`, `MundoMicro`, `MicrocinematicaDivision`;
- `Partida`, `Etapas`, `Eventos`, `Sintesis`, `Sonido`;
- `BibliotecaMaterialesArquitectura`, `TemaArtesanal`, perfiles de locomoción, datos de partes/hábitat;
- `CatalogoEventosCosmicos`, `ModeloColisionCosmica`, `CinematicaInicio`, formas/generación planetaria.
La preparación PR #68 lotes 001–009 ya introduce contratos de anatomía, presentación, locomoción, materiales, clips, conectores, simetría, percepción, conducta, reproducción, linaje, poblaciones y LOD fuera del runtime. Esas propuestas no pueden darse por compiladas ni integradas hasta validación Godot 4.7.2.

- **Cotejo literal 1.0 vs 1.6 (29-dic):** Reconstrucción 38 registra que las secciones 1–24 coinciden exactamente; la 25 conserva el mismo texto con un separador añadido, y el Registro 1.6 incorpora después las secciones 26–56. Esto es igualdad de secciones del Documento Maestro, no comparación completa del Concepto temprano ni extracción semántica exhaustiva. Las 31 secciones añadidas deben seguir interpretándose como historia, no como canon o implementación vigente automática.

- **Cotejo del concepto temprano vs 1.0:** Reconstrucción 38 registra 214/243 unidades de oración idénticas tras normalización; las otras 29 se clasificaron provisionalmente por reformulación, distribución temática o retirada deliberada de nombres comerciales. La cobertura de tokens (95,56 % en subsecuencia común) es una métrica textual, no equivalencia semántica. Se añadió una revisión dirigida de las dos diferencias finas: el «mapa compartido con otros animales» queda como ambigüedad de intención social/avatar/fauna; el ciclo de cuidado y producción de recursos sí está preservado en el diseño de 1.0, pero faltan rendimientos, costes y métodos concretos. La revisión semántica integral de las 29 unidades aún no se declara cerrada.

- **Clasificación preliminar de 29 unidades no idénticas:** Reconstrucción 38 no encuentra una mecánica principal demostrablemente perdida. «Mapa compartido con otros animales» se conserva como ambigüedad sobre el sentido de la experiencia comunitaria; el cuidado de Ecos y la obtención de recursos se preservan en la sección 5 de 1.0, aunque su modelo cuantitativo y sus contratos siguen pendientes.

- **Anexo 01 vs concepto temprano:** el cuerpo del Anexo 01 (sin cabecera) está contenido en el concepto temprano de main: 8.716 tokens en el mismo orden y 242/243 oraciones idénticas tras normalización; la última se amplía en el concepto temprano. No es prueba de identidad binaria ni recuperación del archivo independiente con su hash histórico.

- **Cobertura de seis consolidaciones:** el mapa de las seis partes se amplió con destinos documentales y huecos concretos. La parte 3 queda complementada por decisiones R-01/R-02 y respuestas del PO en Reconstrucción 02; la relación 005F–PR #68 y lotes 001–009 queda en Reconstrucción 43. Las partes 1–2 y 4–6 siguen requiriendo cotejos puntuales de evidencia, licencias, paquetes y estado vivo.

- **Cuarta consolidación incompleta:** Reconstrucción 44 conserva la pregunta abierta sobre escenarios acuáticos/terrestres, microhábitats, desplazamiento y escala microscópica, y registra que el adjunto histórico original de esa conversación se corta a mitad de una respuesta geológica. No se inventa la continuación ni se cierran esas preguntas por inferencia.

- **Referencias Spore P1/P2:** Reconstrucción 45 preserva los conteos históricos de ZIP, archivos extraídos, directorios y objetos Git LFS sin confundirlos; confirma que la biblioteca privada se mantiene separada y que la auditoría semántica/licencias por familias todavía está pendiente.

- **Anexos 02–04:** el cotejo directo de sus rangos del Registro v1.6 se incorporó a Reconstrucciones 09 y 07; se amplió el detalle de Entradas 011–017, audio, Ecos, industria, refugios, geología, IA social y geometría variable. Los archivos individuales y sus hashes históricos siguen sin verificarse como copias independientes.

- **Cotejo textual de anexos 05–14:** los cuerpos de los diez anexos coinciden exactamente, tras normalizar espacios/saltos, con las transcripciones de Reconstrucciones 17–26. Esto no verifica identidad byte a byte ni los hashes históricos de archivos independientes. Reconstrucción 16 registra la metodología y el límite.

- **Conservación textual de los 14 anexos:** Anexo 01 permanece en el Registro v1.6 y se cotejó con el concepto temprano; Anexo 02 se transcribió en Reconstrucción 09; Anexos 03–04 en Reconstrucción 07; y los cuerpos 05–14 coinciden exactamente con Reconstrucciones 17–26 tras normalización. Los archivos independientes y sus SHA históricos siguen sin verificación.

## 9. Huecos prioritarios

1. Custodia del documento bruto: resuelta para esta fuente. El original mixto se conserva en la fuente del usuario; no se sube íntegro al repositorio Ecos ni al repositorio C.I.S.P.P.H. sin una decisión de custodia neutral expresa. El hash y la revalidación están en `REGISTRO_LECTURA_E_INTEGRIDAD.md`.
2. Comparación de los documentos maestros 1.0, 1.6 y el concepto temprano: Reconstrucción 38 contiene cotejo temático/estructural y jerarquía de consulta; el diff palabra por palabra y la extracción exhaustiva de cambios de sentido siguen pendientes.
3. Ideas I-001–I-032: todas las filas y fichas están preservadas en snapshots; Reconstrucción 42 compara vigencia posterior. Pendiente preparar, solo tras revisión del PO, una tabla canónica sin fusionar ni borrar los snapshots originales.
4. El análisis textual del prototipo HTML y los tres fragmentos GDScript ya está preservado en Documento Maestro 1.0 §19 y Reconstrucción 31; los binarios/códigos originales se consideran obsoletos y no son prioridad de recuperación por instrucción del PO.
5. ZIP 009/010/023 localizados en main; Reconstrucción 40 registra ruta, tamaño y Git blob SHA. Pendiente descargar bytes, verificar CRC/SHA-256, inventariar manifiestos internos y comparar Entrada 023 ZIP con archivo/GENESIS/proyecto_entrada_023.
6. Verificación detallada de subclaims, cifras, proxies y fuentes de CC-01–CC-55; vincular las filas con sistemas solo después de revisar la relevancia y etapa.
7. Verificación de branches, PR, comentarios, reviews, checks y artefactos citados en el documento original.
8. Pruebas manuales/visuales/auditivas de experiencias clave y su vínculo con acceptance gate.
9. Separación y recuperación independiente de archivos OneDrive de C.I.S.P.P.H.
10. Reconciliación de los estados operativos de Trello con AGENTS/CLAUDE/protocolo y PO.


## Cotejo semántico de las partes 1 y 2 (29-dic-2026)

La Reconstrucción 46 añade un mapa temático de contenido que no debe quedar reducido a una lista genérica de prototipos:

- **Cosmos:** catálogo de escalas y fenómenos, con separación explícita entre universo potencial y alcance de ORIGIN 001.
- **Biología y prebiótica:** escenarios alternativos, protocélulas, membranas, LUCA, etapas celulares y distinción entre evidencia, hipótesis, extrapolación y ficción.
- **Ecología y comunicación:** conducta contextual, memoria acotada, simulación eficiente, Ecos y señales sonoras/visuales.
- **Procedural:** semilla jerárquica y dependencia causal de las condiciones planetarias; detalle local y simulación lejana de menor resolución.
- **Mundo físico:** profundidad 3D, excavación, geología, suelos y soportes condicionados por estabilidad.
- **Historia técnica:** prototipo HTML como referencia, Entradas 009–023, diferencia entre propuestas y contenido real de paquetes, y discrepancias de paridad 2D/3D.
- **Aceptación:** CI, revisión estática, navegador automatizado y capturas no equivalen a prueba en hardware real ni a validación auditiva humana.

Huecos nuevos/precisados: matriz del catálogo cósmico; definición química y jugable de los cinco hábitats; contrato de Estática; recuperación/cotejo del código HTML original; cotejo binario por ZIP/commit de 009–023; paridad actual de sistemas; versión exacta de Entrada 016; cronología verificable 024–038; fichas de licencias y adaptaciones de referencias; pruebas reales de rendimiento y audio. La matriz histórica de paridad 2D/3D se reconoce expresamente como preliminar, no exhaustiva.

La parte 2 distingue una propuesta para Entrada 016 del ZIP parcial que solo incorporó audio por planeta y Estática reducida. No atribuir a ese paquete materiales naturales, refugios por niveles ni derrumbes sin verificar otro artefacto. Las descripciones del HTML y de Entradas anteriores tampoco prueban presencia en el runtime actual.


## Cronología, versiones y linajes de PR — cotejo adicional (29-dic-2026)

La Reconstrucción 47 aporta una pasada específica de cronología y dependencias para las dos primeras consolidaciones:

- **Generaciones:** GENESIS (1.ª), EON (2.ª, cerrada) y ORIGIN (3.ª, actual) son generaciones diferentes. El material GENESIS/EON se conserva como historia y referencia; no se porta automáticamente al runtime ORIGIN.
- **Progreso:** el historial de `PROGRESO.md` raíz comienza con el reinicio ORIGIN Entrada 001 del 07-dic y recoge Entradas 001–011; `docs/PROGRESO.md` conserva EON Entrada 012 (pausa y reconstrucción de cimientos) y addenda posteriores. Una atribución previa de la línea EON 001–011 al archivo raíz no coincide con el contenido/historial Git consultados.
- **Numeración:** el PO rechazó convertir automáticamente 024–038 en quince hitos; el índice de Registro 1.5 contenía contradicción de fechas/índice en relación con 038 v2. El informe 038 v2 y sus números (78 scripts, 127 comprobaciones, ocho pruebas) quedan atribuidos a la fuente histórica, no certificados. Falta recuperar su paquete exacto y comprobarlo.
- **No confundir números:** PR #38 es un documento de investigación; no representa la Entrada histórica 038 v2. Entrada 100 tampoco cambia de fase de desarrollo por su número.
- **Linajes de PR:** PR #10–#14 comparten base documental y no heredan cambios entre sí; #29→#30; #32→#33 y #34; #53→#54; #56 y #57 son ramas paralelas; #60→#61→#62 es una cadena de bases. #63, #68 y #69 son líneas separadas sobre main.
- **Corte vivo 29-dic:** las PR consultadas (incluida #69) seguían abiertas, draft y no fusionadas. PR #69 tenía 195 archivos, 411 commits, +24.298/−11, y comparación main/branch divergente 411 ahead / 1 behind. Esos números son un snapshot, no una medida del avance funcional.

Persisten huecos: paquete 038 v2, diffs completos y atribución por commit, comentarios/reviews, CI/logs y artefactos de PR antiguas, CRC/SHA/comparación binaria de ZIP, y conciliación con partes 3–6. No convertir este primer mapa de dependencias en una auditoría completa de todas las ramas o PR.


## Reconciliación de la tercera consolidación (29-dic-2026)

La Reconstrucción 48 compara la tercera parte con los documentos especializados ya existentes y evita convertir las ideas en funcionalidades afirmadas. Sus conclusiones principales:

- R-01/R-02 y evolución no reducible a una tienda de ADN están preservadas en Reconstrucción 02. Se mantiene que flagelos bacterianos, archaella arqueanas, cilios eucariotas, seudópodos y fagocitosis no son intercambiables; atmósfera primordial anóxica es referencia, no condición universal.
- Muerte del individuo, continuidad por descendiente viable, posible extinción de linaje y conservación del cuaderno están registradas; porcentajes de pérdida de ADN siguen sin aprobarse. Dormancia no resucita individuos muertos.
- IA ecológica por etapa está documentada como dirección; PR #31 es un microbio sensorial limitado, no un ecosistema autónomo. Las poblaciones complejas se reservan para etapas posteriores.
- Ecos/resonancias se entienden como sistema de comunicación y exploración; la firma sonora por especie requiere sonido original, variedad y escucha real.
- Taxonomía, ancestros, convergencia, pérdidas y transferencia horizontal tienen destino en Reconstrucción 02; falta un modelo concreto de datos que mantenga relaciones de linaje y redes de HGT.
- Reproducción diferenciada, virus/parasitismo y simbiosis están documentados como líneas futuras; comer no equivale a infección, parasitismo, simbiosis ni transferencia genética.
- Catástrofes multiescala e ideas I-021/I-022 están preservadas; I-030/I-031 siguen como teoría/propuesta en Reconstrucción 42. Falta matriz de propagación y consecuencias locales.
- El giro hacia experiencia curiosa está descrito, pero faltan microbucles de juego verificables. La dirección artesanal global ya aparece en Reconstrucción 05.
- PR #35/#36 son las primeras formulaciones 010A/010B en ramas abiertas/borrador/no fusionadas. 010C–010G solo son un plan provisional en la fuente. Posteriores 010A.x no deben asumirse como la misma rama ni como una secuencia aceptada sin diff.

Se verificaron metadatos de PR #15–#17, #21–#24, #26, #28 y #35–#37. La verificación no cubre todos sus diffs, comentarios, workflows, artefactos ni pruebas. Continúan abiertos el cotejo de partes 4–6 y la verificación primaria de fuentes de esta parte.


## Cuarta consolidación — archivo Spore, microhábitats, escala y controles (29-dic-2026)

La Reconstrucción 49 añade una comprobación viva del repositorio privado:

- `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` es privado y su `main` contiene 49.994 archivos versionados y 568 directorios bajo `Spore (Game & Graphics)/`; la PR #4 está fusionada y cerrada.
- La estructura efectiva de raíz es `.gitattributes`, `README.md` y el directorio extraído. El README habla de carpetas `originales/`, `manifiestos/`, `estudios/`, `reconstrucciones_independientes/` y `docs/` como previstas, pero no están presentes como carpetas separadas. No aparecieron los CSV de manifiesto en el árbol actual.
- La PR #37 del repositorio público del juego es independiente, abierta/draft/no fusionada y solo documental. No confundirla con la PR #4 del repositorio privado.
- Los conteos de archivos visibles en GitHub no demuestran CRC/SHA por archivo ni descarga íntegra de LFS; siguen pendientes la verificación de objetos, los manifiestos y la inspección semántica por muestras/lotes.
- Microhábitats, origen de vida acuático/terrestre, desplazamiento microscópico y escala siguen como cuestiones científicas/de diseño abiertas, no como respuestas confirmadas.
- El defecto de controles táctiles en PC se registra como observación histórica; las pruebas de entrada dinámica deben repetirse con teclado/ratón, mando y táctil físico.
- La etiqueta ORIGIN Entrada 004.1 no equivale a Entrada 010v2, 010A.x o número de PR. Ver Reconstrucciones 47 y 49.
- El fragmento «Un planeta que se forma por acumulación de material y colisione» está truncado; no se le atribuye una continuación.


## Quinta consolidación — aceptación 010A, cinemática, Admin y Colmena (29-dic-2026)

La Reconstrucción 50 recoge los elementos de la quinta parte y los vincula con los documentos especializados:

- El alcance 010A es una experiencia completa y recorrible, no solo UI. La puerta interna requiere una candidata exacta/manifestada, importación Godot 4.7.2, pruebas funcionales y visuales, y ZIP; la puerta externa requiere que el PO pruebe y acepte. CI verde/importación/captura no sustituyen aceptación.
- La fuente reportó candidatas de 273 y 274 archivos con distintos SHA. Se preservan como candidatos históricos separados; no se afirma que sus ZIP estén actualmente disponibles ni se reutilizan hashes como prueba de otra iteración.
- La prueba manual del PO observó hijas celulares pegadas y sin propósito/autonomía. La auditoría de código descrita no encontró metabolismo, objetivos, percepción y ciclo de vida independientes. Esto no queda resuelto por la vitrina ni por una prueba de división con hijas preparadas manualmente.
- La apertura debe distinguir contacto real de sobrevuelo; los impactos y los sistemas orbitales necesitan resultados causales, órbitas legibles y persistencia. La revisión de 50 capturas muestra contacto en una semilla, no garantía para todas ni acreción planetaria completa.
- I-030/I-031 se mantienen como propuestas/teorías según Reconstrucción 42; comenzar en un mundo estéril con biosfera antigua es una pregunta sin respuesta aprobada. La manzana y Poincaré se mantienen como metáfora narrativa separada de física demostrada.
- Admin/PR #65 sigue abierta/draft/sin merge; es diagnóstico interno y no autenticación segura. Requiere control táctil, protección de partidas, señal visible y exclusión de builds de distribución.
- I-029 observatorio, galería y lanzador de creadores siguen diferenciados. Una vitrina de criaturas no es editor ni biblioteca universal.
- Los enlaces a proyectos de código abierto/IA/destrucción/gravedad son referencias candidatas; licencias/dependencias deben verificarse por versión antes de usar. La prueba ForgeGUI quedó abandonada y no se considera salida incorporada.
- Colmena: A-001–A-009 no se declaran terminados por cantidad de documentos/enlaces. Cada asunto debe tener fuente, estado, autoridad, evidencia y conexión con tarea/PR/prueba/aceptación.

Al corte vivo 29-dic-2026, PR #61/#62/#63/#65/#67 seguían abiertas/draft/no fusionadas. La sexta consolidación y auditoría final siguen pendientes.


## Sexta consolidación — reconciliación de reinicio cósmico, N1/Thrive, arquitectura y lotes 001–009 (29-dic-2026)

La Reconstrucción 51 añade:
- Ampliación I-030/I-031: historia y reinicio físico/biológico a escalas planetaria, estelar, galáctica y cosmológica, sin convertir materia de un planeta en galaxia ni atribuir un Big Bang a una caja. I-030/I-031 continúan como propuestas/teoría, no canon implementado.
- Distinciones de Poincaré, entropía, flecha del tiempo, mono infinito y cosmología especulativa; la manzana permanece como símbolo narrativo.
- Estado de PR #61/#62/#65/#67 y #63 separada; #66 sustituida; PR abiertas no equivalen a integración.
- Requisitos de cinemática: impacto debe contactar, sobrevuelo declararse y el resultado dejar rastros físicos; evidencia de una semilla/CI no certifica todas.
- N1/Thrive: 248 archivos/11 proyectos, SDK .NET 11/C#15, patrones útiles de test/validación/serialización pero fuera de runtime; GDScript sigue como base y Rust solo por cuello de botella medido.
- .gdignore aísla importación, pero no adelgaza el clon ni prueba ahorro de RAM/FPS; los recursos deben auditarse por procedencia/uso/licencia antes de moverlos.
- Corrige el destino Spore: los CSV/estudios existen en el repo público docs/referencias/spore; el privado mantiene originales/LFS; el submódulo conecta ambos. LFS sigue sin verificación individual completa.
- PR #68 live: 58 archivos, 24 contratos GDScript y 24 JSON (el 12+12 anterior es otro corte); abierta/draft/sin merge y sin integración runtime.
- A-001–A-009 siguen abiertos a cierre por evidencia. No sumar cifras de auditorías/ramas/PR/secciones históricas.


## Matriz transversal — Reconstrucción 52 (29-dic-2026)

La Reconstrucción 52 reúne los resultados de las partes 1–6 y registra quién es la autoridad documental por tema. Los principales conflictos ya reconciliados son: generaciones/Entradas/subentregas/DB/PR; discrepancia entre PROGRESO raíz y docs/PROGRESO; Entry038v2; 004.1 frente a 010; PR de ramas paralelas; ubicación de manifiestos Spore; corte antiguo 12+12 frente a inventario vivo 24+24 en PR #68; N1/Thrive en cuarentena; división visual frente a linaje/autonomía; impacto frente a sobrevuelo; e I-030/I-031 como propuesta.

No se marca la auditoría global como concluida. Persisten artefactos 038 v2, hashes/CRC/objetos LFS, diffs/reviews/CI de PR antiguas, fuentes sin URL, pruebas físicas/auditivas, parseo/integración PR #68, aceptación 010A, cobertura completa de ideas y cierre A-001–A-009.


## Estado posterior a Reconstrucción 52 — corte vivo de PR #69 (29-dic-2026)

Las seis partes cuentan ahora con reconstrucciones 46–51 y una matriz transversal 52. El siguiente trabajo es control de calidad documental: revisar enlaces bidireccionales, que ningún dato relevante quede sin destino, comprobar conflictos no resueltos y verificar los artefactos/hashes disponibles. No equivale a cierre de BIT-001.

PR #69: abierta, draft, no fusionada; HEAD f3e98c1c69699abbf2409cd2b9fc33df09760a18; 206 archivos, 460 commits, +26.212/−11; comparación main/rama divergente, 460 ahead / 1 behind, merge-base 9a8a59ba327ffb78a06f504d5b1e10d73f70b041. Main HEAD consultado: a09e6102446679c040c282407b2ab6171a47163c. La tarea documental no ha escrito en main.


## Anexos y calidad de enlaces — addendum (29-dic-2026)

- Contenido textual anexos 02–14 cotejado exactamente tras normalización y preservado en Reconstrucciones 07/09/17–26; Anexo01 dentro del Registro Maestro v1.6. No se confunde con recuperar archivos adjuntos originales ni verificar SHA individual.
- Los intentos de búsqueda de nombres originales en algunas PR no demuestran ausencia en todas las ramas/respaldos.
- QA Markdown acotado a 15 documentos centrales: cero enlaces locales rotos en ese conjunto. Revisión integral del repo, enlaces de snapshots y URLs externas sigue pendiente.
