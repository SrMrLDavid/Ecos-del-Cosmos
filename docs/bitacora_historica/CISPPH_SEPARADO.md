# Contexto histórico separado — C.I.S.P.P.H.

**Advertencia de frontera:** este documento pertenece al expediente histórico independiente de C.I.S.P.P.H. No forma parte del canon, el código, el runtime, las etapas, la ciencia ni el backlog de Ecos del Cosmos. Su inclusión aquí solo conserva el contexto que el PO adjuntó y facilita reconocer cualquier referencia cruzada sin mezclar los proyectos.

## Identidad y alcance registrados

C.I.S.P.P.H. significa Control de Ingreso y Salida para Parqueaderos de Propiedad Horizontal. La fuente lo identifica como proyecto académico de Diseño de Software I en la Escuela Tecnológica Instituto Técnico Central (ETITC), con el docente José Del Carmen Ortega Castro y tres integrantes: Luis David Caicedo Rodríguez, Edisson David Vargas Castiblanco y Javier Santiago Pérez Tobon. La fecha de inicio registrada es 14/08/2026. Se usó provisionalmente el código `CISPPH_Mark1`. La fecha objetivo de cierre aparece como 21/11/2026 en el contexto inicial, mientras que otras versiones y cronogramas deben revisarse por separado antes de definir cuál fue adoptada finalmente.

El proyecto académico se centra en el control de ingreso y salida vehicular en una propiedad horizontal; no se definió como sistema general de administración de toda la propiedad. No se declara cliente empresarial contratado; el escenario de cliente es una simulación académica que debe validarse mediante levantamiento real o claramente identificado como simulado.

## Cronología recuperada

### 14/08/2026 — inicio y selección

El equipo escogió el control de ingreso y salida vehicular entre varias alternativas académicas de administración de propiedad horizontal. Se inició la investigación del problema, sus actores y la información necesaria. Posibles módulos como usuarios, vehículos, ingreso/salida, lectura de placas, parqueaderos, permanencia y recibos quedaron preliminares; debían salir del análisis y de los requisitos.

### 21/08/2026 — acta de inicio

Se adaptó el Acta al formato docente. En ese momento algunos roles seguían pendientes; la reunión no debía documentarse como realizada si no ocurrió. Se prohibió copiar datos ficticios del ejemplo del profesor y se corrigió el error previo de una tienda de mascotas, que no pertenece a este proyecto.

### 25/08/2026 — requisitos, normas, metodología y apoyos

Se registró investigación preliminar de Ley 675 de 2001, Ley 769 de 2002, Ley 1581 de 2012, Decreto 1377 de 2013 y Ley 527 de 1999, además de propiedad intelectual/software. Se acordó que la normativa no se convierte automáticamente en requisitos técnicos ni determina por sí sola una arquitectura, retención de imágenes o registros inmutables.

Se prepararon estructuras de Ingeniería de Requisitos y Actores, Product Backlog, Sprint Backlog, Burndown, BPMN y mockups. Se identificaron como preliminares administración, guarda, residente/propietario, visitante y posibles sistemas externos LPR. Softr, Bubble y FlutterFlow se estudiaban, no estaban elegidos.

### 26/08/2026 — roles, cliente y levantamiento

El equipo confirmó: Luis David Caicedo Rodríguez — Product Owner; Edisson David Vargas Castiblanco — Scrum Master; Javier Santiago Pérez Tobon — Team Developer/Developer. Se preparó entrevista semiestructurada para el guarda y cuestionario general para entrevistas/encuestas. Se reforzó que las respuestas simuladas no deben presentarse como reales.

El Caso del Cliente avanzó hasta 13/17 puntos; quedaron pendientes asignación de parqueaderos, necesidades de residentes, problema central y causas/consecuencias. VIS/VIP/No VIP quedó sin definición definitiva. No se debían inventar tarifas, minutos de gracia ni cobros.

### 27–28/08/2026 — ruta metodológica

El profesor entregó nueve bloques: descubrimiento, levantamiento de información, Estado del Arte, organización ágil, requisitos, herramientas, modelado, UI/UX y planificación. Se decidió no copiar cada línea como una tarjeta Trello; agrupar bloques de trabajo y usar checklists. El tablero usaba Lista de tareas, En proceso, Validando y Hecho.

### 24–25/09/2026 — modelado y validación docente

Se preparó una presentación UML de diez diapositivas para Gamma AI, no acreditada como aprobada. El profesor indicó que ninguna tarjeta pasa a Hecho sin validación docente; el estado visible de Hecho estaba vacío. Se redistribuyeron responsabilidades entre los tres integrantes y se prepararon las guías:
- `01_Guia_Luis_Product_Owner.txt`
- `02_Guia_Edison_Scrum_Master.txt`
- `03_Guia_Javier_Developer.txt`

Se elaboró el modelo conceptual de Persona, Residente, Visitante, Guarda, Administrador, Vehiculo, Parqueadero, AsignacionParqueadero, RegistroAcceso, AutorizacionVisita y Reporte, siempre como propuesta preliminar.

### 01/10/2026 — diagrama de actividades

La guía de clase exigía casos de uso completos y aprobados antes de diseñar diagramas de actividades. Se distinguió inicio de sesión del portal frente a autorización física de un vehículo. El flujo preliminar contempla credenciales, rol/permisos, navegación, expiración de sesión, error de conexión y cierre de sesión. No debía presentarse LPR como implementado ni ampliar el alcance a finanzas, pagos o administración general de PH SMART.

## Principios de frontera

1. No copiar requisitos, clases, reglas de negocio, tablas, código ni entregables de C.I.S.P.P.H. al videojuego.
2. Las metodologías de trazabilidad, validación, registro de cambios y clasificación de evidencia pueden inspirar el proceso de trabajo, pero deben adoptarse expresamente para Ecos.
3. Los ejemplos de parqueaderos, actores, normativas o cobros no son sistemas ni funcionalidades del juego.
4. Mantener el repositorio `SrMrLDavid/CISPPH` independiente.
5. La fuente adjunta contiene además C.I.S.P.P.H. dentro de algunas consolidaciones de Ecos; cada aparición se conserva y se marca como referencia cruzada, no como mezcla del canon.

## Estado

El contenido se conserva como contexto histórico suministrado por el PO. Los entregables originales de OneDrive, formularios, entrevistas, tablero y archivos académicos no se consideran recuperados íntegramente por el mero hecho de que la bitácora los mencione. Sus ubicaciones y estados deben verificarse en el repositorio independiente o en el almacenamiento académico correspondiente.
