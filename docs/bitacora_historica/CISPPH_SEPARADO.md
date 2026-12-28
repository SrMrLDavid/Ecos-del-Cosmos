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


## Métodos que podrían estudiarse como referencia para Ecos del Cosmos

Los siguientes puntos se identifican por su valor metodológico. **No son decisiones adoptadas para el videojuego** y requieren evaluación y aprobación propias del PO de Ecos:

| Método observado en C.I.S.P.P.H. | Posible utilidad como referencia para Ecos | Frontera que debe respetarse |
|---|---|---|
| Separar evidencia externa de evidencia del escenario del cliente | Distinguir bibliografía científica, pruebas de motor, observaciones del mundo simulado y resultados de juego | No trasladar los actores ni el dominio de parqueaderos al juego |
| Trazar problema → necesidad → requisito → historia → caso de uso/modelo → prueba | Evitar que una funcionalidad quede sin justificación ni criterio de validación | La secuencia y artefactos de C.I.S.P.P.H. no se convierten automáticamente en requisitos de Ecos |
| Registrar fecha, cambio, motivo y documento afectado | Mantener la evolución histórica sin perder decisiones sustituidas | Adoptar el mecanismo en Ecos requiere mantener sus propios identificadores y autoridades |
| Distinguir borrador, actividad terminada, revisión y aprobación | Reforzar las puertas de aceptación y evitar confundir CI con aceptación del PO | La regla académica de que el profesor valida las tarjetas no se transfiere; en Ecos la autoridad de aceptación es el PO del juego |
| Agrupar trabajo en tarjetas por bloque y usar checklists para subtareas | Mantener Trello manejable sin crear una tarjeta por cada concepto o microactividad | La estructura de tablero de C.I.S.P.P.H. no se copia ni se sincroniza automáticamente con el tablero de Ecos |
| Definir responsabilidades principales y colaboración entre roles | Aclarar quién prepara, revisa y valida una tarea | Los nombres, personas y roles académicos de C.I.S.P.P.H. no son roles del desarrollo del videojuego |
| Investigar y modelar antes de seleccionar una tecnología | Evitar elegir motor, biblioteca o arquitectura antes de entender necesidades y dependencias | LPR/ANPR, OCR, Softr, Bubble, FlutterFlow, Access y el sistema de parqueaderos no son tecnologías requeridas por Ecos |
| Diferenciar propuesta, evidencia, implementación y validación | Aplicar estados documentales coherentes a ideas, código, pruebas y aceptación | No afirmar que un artefacto de C.I.S.P.P.H. fue aprobado si la fuente solo documenta su preparación |

### Documentos académicos mencionados en la fuente

La bitácora menciona los siguientes materiales de C.I.S.P.P.H. No se debe inferir que sus archivos originales estén adjuntos o recuperados íntegramente por el hecho de aparecer aquí:

- Narrativa del Proyecto; Cronograma de Actividades/Gantt; Acta de Inicio.
- Investigación Normativa y Legal.docx.
- Ingeniería de requisitos y actores.docx.
- Caso del Cliente.docx.
- Definición de Roles.docx.
- 01_Guia_Luis_Product_Owner.txt, 02_Guia_Edison_Scrum_Master.txt y 03_Guia_Javier_Developer.txt.
- Guia_UML_CISPPH_Lucidchart_y_Explicacion.txt.
- Material docente sobre Ruta Metodológica, BPMN, UML, diagrama de actividades e infografía.

La fuente también identifica Trello como tablero académico «Diseño de Software» y OneDrive como repositorio documental de ese proyecto. No se proporcionaron direcciones de OneDrive ni evidencias para auditar desde este expediente todos sus archivos o el historial completo de sus tarjetas.

## Alcance de esta reconstrucción y conservación sin omisiones

Este archivo es un **índice temático separado**, no una transcripción línea por línea del material de C.I.S.P.P.H. La fuente primaria contiene dos bloques iniciales idénticos de 28.350 caracteres cada uno, además de una ampliación cronológica posterior con corte de actualización del 14/10/2026. La duplicación es un dato del original: se debe conservar en el archivo bruto, aunque no se cuente dos veces como información independiente.

La fuente completa también incluye referencias a C.I.S.P.P.H. dentro de las consolidaciones finales de Ecos. Esas apariciones deben seguir marcadas como contexto cruzado, no fusionarse con el canon del videojuego.

**Pendiente de conservación íntegra:** la fuente original completa (856.213 bytes, SHA-256 3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c) todavía no está replicada en GitHub. Hasta que se archive y verifique desde GitHub, este índice no satisface por sí solo el requisito de conservar sin pérdida todo el texto original. Los documentos de OneDrive y el repositorio separado SrMrLDavid/CISPPH tampoco han sido auditados íntegramente en esta tarea.

## Estado

El contenido se conserva como contexto histórico suministrado por el PO. Los entregables originales de OneDrive, formularios, entrevistas, tablero y archivos académicos no se consideran recuperados íntegramente por el mero hecho de que la bitácora los mencione. Sus ubicaciones y estados deben verificarse en el repositorio independiente o en el almacenamiento académico correspondiente.
