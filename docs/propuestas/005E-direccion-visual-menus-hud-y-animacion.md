# ORIGIN 001 — Actualización complementaria 005E
## Dirección visual de menús, HUD, navegación, animación y presentación del editor

**Estado:** propuesta documental para revisión del Product Owner (PO) y Claude.  
**Responsable:** ChatGPT.  
**Dependencias:** auditoría 005A; criterios de hábitats de 005C; catálogo de biota y relaciones ecológicas de 005D.  
**Propósito:** proponer un lenguaje visual y de experiencia coherente para presentar el contenido de Ecos del Cosmos sin perder legibilidad, identidad, accesibilidad ni rendimiento.  
**Límite:** esta entrega no modifica código, escenas, catálogos, controles, pruebas, recursos artísticos ni documentos compartidos. No afirma que una interfaz propuesta esté implementada o probada.

---

## 1. Resumen de la propuesta

Ecos del Cosmos debe sentirse como una exploración de historia natural a través de escalas cada vez mayores: primero se descubre un entorno diminuto, luego organismos y ecosistemas, después mundos completos y, en etapas futuras, especies capaces de construir sociedades, tecnologías y vehículos para explorar el espacio.

La interfaz debe acompañar esa progresión. No debería parecer un menú genérico de ciencia ficción pegado encima del juego, ni convertirse en una pantalla llena de indicadores. La propuesta es combinar cuatro ideas:

1. **Atlas de historia natural:** el jugador consulta descubrimientos, organismos, hábitats, recursos, rastros y acontecimientos como quien estudia un mundo desconocido.
2. **Bitácora de exploración:** la información se presenta según lo que el jugador ha descubierto, sin exigir conocimientos científicos previos.
3. **Cosmos vivo y contemplativo:** los fondos y transiciones transmiten profundidad, escala, silencio, movimiento y misterio, sin depender de efectos costosos permanentes.
4. **Interfaz funcional y adaptable:** menús, HUD y editor comparten reglas de lectura, controles y respuesta, pero cada etapa conserva su identidad.

La dirección visual debe respetar lo que ya existe. La auditoría 005A describió un menú 3D con niebla, luz, criatura animada, partículas, moléculas, destellos, logo con shader y audio. Ese menú es una base funcional que se debe estudiar y preservar, no una invitación a reemplazarlo desde cero. La etapa celular también cuenta con una célula blanda y reconocible y una distribución de HUD ya establecida.

**Decisión de diseño propuesta:** evolucionar lo existente por capas, conservar los comportamientos que ya funcionan y evitar construir sistemas paralelos antes de que Claude confirme qué componentes actuales se mantienen.

## 2. Principios visuales y de experiencia

### 2.1 La interfaz pertenece al mismo universo

- Los paneles pueden inspirarse en instrumentos de exploración, fichas de laboratorio, mapas estelares y cuadernos de campo, pero sin imitar interfaces de franquicias existentes.
- Los materiales visuales deben sugerir el contenido: membranas, estratos, minerales, atmósferas, mapas, señales o registros. No todos los paneles tienen que parecer hologramas.
- Los bordes, iconos, tipografía, sonidos y animaciones deben pertenecer a una misma familia visual.
- Las decoraciones no deben competir con el organismo, el entorno o la información necesaria para jugar.
- La interfaz no debe asumir anatomía humana para las formas de vida futuras. Sus iconos y diagramas deben describir funciones y estructuras, no imponer una silueta humanoide.

### 2.2 Jerarquía antes que decoración

Cada pantalla debe responder rápidamente:

1. ¿Dónde estoy?
2. ¿Qué puedo hacer aquí?
3. ¿Qué información es importante ahora?
4. ¿Qué ocurrirá al activar esta opción?
5. ¿Cómo regreso sin perder mi progreso?

La información crítica debe distinguirse de la contextual y de la enciclopédica. Una lectura breve debe bastar para continuar; los detalles científicos pueden abrirse bajo demanda.

### 2.3 El mundo debe seguir respirando, no distraer

- En pantallas de contemplación puede haber movimientos lentos, luces y profundidad.
- En acciones que requieren precisión, el fondo y la decoración deben reducir su actividad.
- El HUD no debe pulsar, desplazarse o cambiar de tamaño sin una razón informativa.
- Las transiciones deben orientar al jugador: indicar que cambió de pantalla, etapa, escala o contexto.
- Debe existir una opción futura para reducir o desactivar movimiento decorativo, destellos y vibración de cámara.

### 2.4 Ciencia, ficción e información de juego

Las etiquetas [R], [H], [X] y [F] pertenecen principalmente al atlas, la enciclopedia y los registros de descubrimiento. No es necesario cubrir el HUD de etiquetas científicas mientras se juega. El jugador debe poder consultar el fundamento de una entrada sin que la interfaz convierta cada acción en una clase obligatoria.

Cuando el juego invente una regla física, una forma de vida o una anomalía, la enciclopedia podrá señalarlo como ficción del universo del juego. La interfaz no debe presentar una hipótesis como un hecho demostrado.

---

## 3. Menú principal: un atlas cósmico vivo

### 3.1 Conservar la escena que ya existe

La revisión 005A identificó que el menú actual ya construye una escena 3D viva con criatura, niebla, iluminación, partículas, moléculas, destellos, logo y audio. Por ello:

- No proponer una segunda escena de menú que duplique la actual.
- No eliminar la criatura, la atmósfera, el logo animado ni los sonidos sin una comparación y aprobación del PO.
- Primero evaluar qué elementos aportan identidad y cuáles se pueden simplificar por perfil de calidad.
- Cualquier cambio futuro debe preservar navegación, accesibilidad, carga, audio y comportamiento de las opciones actuales.

### 3.2 Idea de dirección

El menú podría sentirse como la entrada a un archivo de exploración cósmica: una escena representativa del universo de la partida, no una lista flotante sobre un fondo vacío.

Posibles contenidos de fondo, según el avance del jugador:

- Al principio: una estructura celular o un hábitat temprano.
- Después: una criatura o comunidad representativa.
- En etapas planetarias: un paisaje, atmósfera o fenómeno geológico.
- En etapas tecnológicas: una construcción o vehículo de una civilización descubierta.
- En exploración espacial: un planeta, sistema estelar o región de la galaxia.

Esta evolución del fondo es una **propuesta de presentación futura**, no un requisito de 005E ni una autorización para conectar el menú actual a sistemas de generación que Claude tenga reservados.

### 3.3 Reglas del fondo vivo

- Mostrar una escena protagonista, no una multitud de elementos animados simultáneamente.
- Usar una semilla de menú estable o un conjunto pequeño de escenas representativas para evitar resultados visuales incoherentes o cargas innecesarias.
- No generar un planeta o ecosistema completo solo para decorar el menú.
- Mantener el foco visual detrás o separado de los botones.
- Reducir partículas, luces, transparencias y frecuencia de animación en calidad baja.
- Permitir que el menú permanezca visualmente sereno cuando el jugador no interactúa.
- Si el fondo cambia al cargar una partida, explicar el cambio de contexto y evitar que parezca un salto inesperado.

### 3.4 Navegación propuesta

La organización exacta debe contrastarse con las opciones que ya contiene el menú actual. Como principio, la acción principal debe ser evidente y las opciones deben agruparse por propósito:

- **Entrar a la partida:** continuar, nueva partida o administrar partidas, según las funciones existentes.
- **Preparar la experiencia:** controles, calidad, audio, pantalla y accesibilidad, según disponibilidad.
- **Consultar:** registros, créditos, información o contenidos desbloqueados, solo si existen o se aprueban.
- **Salir:** salida claramente identificada y con el comportamiento actual preservado.

No se ordena añadir botones que no existan ni cambiar el flujo de persistencia de E005. Las opciones de nueva partida, carga, importación, exportación y sobrescritura deben respetar las confirmaciones y protecciones ya corregidas por Claude. Una acción destructiva nunca debe quedar disfrazada como una acción normal.

### 3.5 Presentación de partidas y semillas

Cuando la arquitectura actual lo permita, una ranura puede mostrar información breve que ayude a identificarla: nombre del mundo, etapa, fecha de guardado, semilla o imagen representativa. No se deben mostrar datos que el sistema no guarde de forma fiable.

- Diferenciar ranura vacía, ranura válida, archivo dañado y formato no compatible.
- Evitar que una miniatura o etiqueta sustituya la confirmación de sobrescritura.
- No mostrar una semilla como si garantizara compatibilidad entre versiones distintas del generador.
- La misma partida debe conservar su identidad visual al volver al menú, en la medida en que el guardado actual permita reconstruirla.

---

## 4. HUD: lectura inmediata sin saturación

### 4.1 Base que se conserva

La auditoría 005A describió esta distribución en las capturas de E005:

- Hábitat y objetivo en la zona izquierda.
- ADN, pulsos y dieta en la zona derecha.
- Pausa en la parte superior.
- Recursos en la franja inferior.

Esta es una referencia observada, no una orden de congelar cada posición. La distribución actual se debe preservar hasta compararla con el diseño y con los tamaños de pantalla de destino.

El problema anterior del contador de pulsos que podía superar la meta fue reportado como corregido en Build #5. En 005E se conserva como criterio de regresión: el HUD debe comunicar el progreso de etapa de forma coherente y no reabrir el defecto sin evidencia nueva.

### 4.2 Tres niveles de información

**Nivel 1 — lectura de un vistazo**
- Estado inmediato que pueda exigir una decisión.
- Objetivo activo o siguiente acción.
- Recurso o condición que esté en riesgo.
- Indicador de pausa o interacción disponible.

**Nivel 2 — contexto del entorno**
- Nombre o identidad del hábitat.
- Gradiente, peligro o evento que afecte al organismo.
- Señales de zonas próximas, refugios o fuentes relevantes cuando sean útiles.

**Nivel 3 — información de consulta**
- Descripción detallada del recurso.
- Explicación de un metabolismo o rasgo.
- Datos de población, linaje o historia ambiental.
- Explicación científica o ficticia de un descubrimiento.

No todos los niveles deben permanecer abiertos al mismo tiempo. El HUD puede mostrar el primer nivel y permitir consultar el resto.

### 4.3 Diferenciar organismo y entorno

El jugador debe distinguir visualmente:

- **Estado propio:** membrana, recursos internos, capacidades y progreso del organismo.
- **Estado ambiental:** temperatura, química, presión, salinidad, corriente, luz, agua u otros parámetros relevantes.
- **Objetivo:** tarea actual, condición de avance o descubrimiento.
- **Registro:** información persistente que no requiere atención inmediata.

No introducir una barra o icono solo porque existe espacio libre. Cada indicador necesita una función concreta y una explicación accesible.

### 4.4 Señales redundantes

No comunicar un peligro únicamente mediante el color. Combinar, según corresponda:

- Forma o icono.
- Texto breve o etiqueta.
- Movimiento ambiental reconocible.
- Cambio de intensidad o patrón.
- Sonido o vibración opcional.

La fumarola, por ejemplo, puede anticipar un pulso mediante actividad en la salida y cambios en la pluma, no solo poniendo una barra en rojo. En los cinco hábitats de 005C, la señal debe corresponder al fenómeno concreto.

### 4.5 Complejidad progresiva

Al comienzo el jugador necesita pocas palabras y símbolos claros. Cuando descubra conceptos nuevos, el HUD podrá ampliar su vocabulario. No se debe mostrar una pantalla llena de términos técnicos antes de que el jugador tenga contexto.

Los términos científicos pueden aparecer en fichas de consulta, con una explicación sencilla primero y el detalle técnico después. La precisión no exige que todo se muestre al mismo tiempo.

---

## 5. Navegación, entradas y adaptación de pantalla

### 5.1 Orden consistente

Las pantallas deben compartir reglas:

- Título en una ubicación reconocible.
- Acción principal claramente distinguible.
- Acciones secundarias agrupadas.
- Botón de volver o cerrar en posición predecible.
- Confirmaciones y mensajes de error con el mismo lenguaje visual.
- Foco del teclado o mando visible y con un orden lógico.

El jugador no debe tener que aprender una navegación nueva cada vez que entra en pausa, ajustes, inventario, archivo o editor.

### 5.2 PC, mando y pantalla táctil

La propuesta debe contemplar los tres tipos de entrada sin imponer aquí asignaciones concretas:

- **PC:** navegación con teclado y ratón; las acciones deben tener indicaciones visibles.
- **Mando:** navegación por foco, confirmación y retroceso; evitar que un panel requiera el cursor del ratón para poder cerrarse.
- **Táctil:** controles separados de los bordes donde el sistema operativo suele colocar gestos; botones suficientemente grandes y espaciados; evitar acciones críticas basadas en toques diminutos.

Las asignaciones concretas deben leerse de los controles vigentes y coordinarse con Claude. Este documento no cambia el archivo de controles.

### 5.3 Escala y relación de aspecto

La interfaz debe probarse en resoluciones, proporciones y escalas de texto diferentes. No ubicar información crítica mediante coordenadas rígidas que solo funcionen en una resolución.

- Mantener márgenes seguros y evitar que el HUD quede debajo de recortes, barras o bordes.
- Reordenar o agrupar paneles si el ancho disponible disminuye.
- Permitir aumentar el texto sin cortar instrucciones o botones.
- Evitar scroll horizontal para leer información básica.
- Revisar tanto una pantalla grande como la pantalla móvil objetivo.
- Comprobar legibilidad durante el movimiento y sobre fondos claros y oscuros.

La documentación de Godot 4.7 describe anclas y desplazamientos para adaptar los controles a diferentes tamaños y proporciones de pantalla. Es una referencia técnica para Claude, no una prescripción de implementación desde esta PR.

---

## 6. Animación y respuesta de interacción

La animación debe explicar estados y dar vida al universo. No debe ser movimiento decorativo constante.

### 6.1 Gramática de estados

| Situación | Respuesta visual propuesta | Límite |
|---|---|---|
| Elemento inactivo | Estado estable y legible | Sin pulso continuo obligatorio |
| Elemento enfocado | Cambio claro de borde, brillo o escala leve | No depender solo del color |
| Elemento presionado | Respuesta breve de presión o confirmación | No retrasar la acción |
| Acción completada | Señal breve y reconocible | No tapar información |
| Acción no disponible | Explicación del motivo | No usar solo un icono apagado |
| Panel que aparece | Entrada breve con continuidad espacial | No marear ni bloquear el control |
| Cambio de etapa/escala | Transición que ayude a comprender el cambio | La cámara no debe girar o acelerar sin necesidad |
| Peligro ambiental | Señal gradual y coherente con el fenómeno | Evitar flashes repentinos como aviso único |

### 6.2 Movimiento del mundo y movimiento de la interfaz

Separar ambos sistemas conceptualmente:

- El entorno puede tener corrientes, partículas, criaturas y luces.
- La interfaz debe conservar su posición y lectura durante esos movimientos.
- El movimiento de cámara no debe desplazar el HUD de forma que oculte datos.
- En una transición importante, la interfaz puede atenuarse temporalmente, pero debe recuperarse de forma clara.
- Los elementos animados cercanos al foco deben tener prioridad sobre los adornos lejanos.

### 6.3 Ajustes recomendados

Proponer para una futura configuración:

- Movimiento decorativo: completo / reducido.
- Destellos y efectos intensos: normal / reducido.
- Vibración de cámara: normal / reducida / desactivada.
- Intensidad o volumen de audio ambiental.
- Subtítulos y señales visuales equivalentes cuando exista información sonora relevante.

No se establece que estas opciones ya existan. Su incorporación requiere revisar el sistema de ajustes vigente y la reserva de Claude.

### 6.4 Seguridad visual

Evitar destellos intensos repetidos, cambios abruptos de luminosidad y patrones visuales que puedan resultar molestos o peligrosos para personas fotosensibles. No utilizar parpadeos rápidos como única señal de éxito, daño o peligro. Los efectos de pantalla deben poder reducirse y la jugabilidad debe seguir siendo comprensible con ellos desactivados.

---

## 7. Presentación del editor de criatura

### 7.1 No crear un segundo editor

La auditoría 005A identifica un panel de evolución antiguo y un diseño de editor inmersivo previsto para E012. 005E debe documentar dirección visual y criterios de experiencia, no implementar otro editor ni anticipar E012.

El panel antiguo se conserva como referencia hasta que el responsable técnico determine la transición. No se elimina ni reemplaza solo por esta propuesta.

### 7.2 Experiencia objetivo

Cuando llegue el editor aprobado:

- Mantener el organismo visible y en el centro de atención.
- Conservar el hábitat como contexto visual; atenuarlo, no hacerlo desaparecer por completo.
- Permitir rotar la cámara alrededor del organismo.
- Separar selección de parte, posición, orientación y confirmación.
- Ofrecer colocación libre y ajustes de precisión cuando el sistema lo permita.
- Mostrar una vista previa del efecto funcional de la modificación sin simular todo el ecosistema a máxima calidad.
- Dar acceso claro a deshacer y rehacer.
- Permitir cancelar sin aplicar cambios al genoma.
- Diferenciar una parte seleccionada, una parte colocada y una modificación confirmada.
- Evitar que una parte tape el organismo o la zona donde se está trabajando.

### 7.3 Información funcional de cada parte

Cada parte puede tener una ficha breve que explique:

1. Qué función ofrece.
2. Qué condición o recurso necesita.
3. Qué coste de construcción y mantenimiento implica.
4. Qué ventaja proporciona.
5. Qué limitación o compromiso añade.
6. Qué etapa o capacidad previa necesita, si corresponde.

No presentar las partes solo como adornos cosméticos cuando tengan consecuencias de locomoción, nutrición, defensa, percepción o supervivencia.

### 7.4 Uso táctil y precisión

- Objetivos táctiles grandes para seleccionar partes y confirmar.
- Controles de cámara separados de los controles de edición.
- Modo de precisión para ajustes pequeños.
- Indicador visual de qué objeto o eje está seleccionado.
- Alternativa a arrastrar con precisión milimétrica.
- Deshacer/rehacer accesible sin depender de gestos complejos.

Estos son criterios para revisar con Claude al llegar a E012; no significan que el editor ya exista ni que sus archivos estén liberados.

---

## 8. Un sistema visual que pueda crecer con las etapas

La interfaz no debe quedar atrapada en la estética microscópica. El mismo lenguaje de exploración puede adaptarse al paso desde células hasta organismos grandes, sociedades, tecnología y exploración espacial.

### 8.1 Continuidad entre escalas

- **Química y protocélulas:** fichas de moléculas, membranas, gradientes y descubrimientos.
- **Biota microbiana:** registros de metabolismo, colonias, competencia y ecosistemas.
- **Organismos macroscópicos:** anatomía funcional, conducta, ciclo vital, hábitats y relaciones.
- **Sociedades y civilizaciones:** mapas de asentamientos, estructuras, herramientas, recursos, costumbres y redes sociales, cuando esos sistemas lleguen a existir.
- **Tecnología y exploración espacial:** inventos, construcciones, vehículos, mapas de sistemas, rutas y registros de exploración.

La continuidad se mantiene con tipografía, jerarquía, navegación, iconografía y reglas de interacción. La apariencia de los paneles, los materiales y la información contextual pueden evolucionar con cada etapa.

### 8.2 Cómo nombrar a las criaturas inteligentes futuras

No conviene llamar «humanoides» a todas las especies avanzadas. Una criatura inteligente no tiene que parecer humana ni caminar sobre dos piernas.

Como vocabulario provisional para futuras propuestas:

- **Especie inteligente o sapiente:** organismo con capacidades avanzadas de aprendizaje, razonamiento y resolución de problemas.
- **Especie social:** mantiene grupos y relaciones sociales estables; no implica por sí sola tecnología.
- **Especie usuaria de herramientas:** fabrica o utiliza objetos para modificar su entorno.
- **Especie constructora:** construye refugios, estructuras o asentamientos.
- **Civilización tecnológica:** desarrolla y transmite tecnologías complejas.
- **Civilización espacial:** alcanza la capacidad de construir y utilizar vehículos para explorar el espacio.

Son categorías funcionales propuestas para describir capacidades, no una clasificación científica cerrada ni una obligación de progresión lineal. Una civilización puede ser social y constructora sin ser espacial; una especie puede desarrollar tecnología mediante anatomías muy distintas a la humana.

### 8.3 Catástrofes y acontecimientos a escala creciente

Se registra la aceptación del PO a una escala de representación progresiva de catástrofes. La idea inicial puede crecer más allá de los eventos visibles para organismos macroscópicos:

| Escala de representación | Ejemplos de cómo podría percibirse |
|---|---|
| Microbiana | Cambios locales de temperatura, presión, química, flujo, salinidad, turbidez, recursos o refugios |
| Organismo macroscópico | Tormentas, inundaciones, incendios si el bioma lo permite, sequías, derrumbes, terremotos y tsunamis |
| Regional/planetaria | Erupciones, impactos, grandes cambios climáticos, alteración de continentes, océanos o atmósferas |
| Estelar/sistema | Flares, cambios de actividad estelar, impactos a escala planetaria, eventos de radiación o transformaciones del sistema |
| Galáctica | Interacciones entre galaxias, regiones de formación estelar, eventos de alta energía y cambios del entorno galáctico |
| Cosmológica/universal | Fenómenos hipotéticos o de ficción que afecten escalas cosmológicas o al destino del universo |

**Estado de esta idea:** dirección futura aceptada por el PO para conservarla en la memoria de diseño; no forma parte de la implementación 005E ni añade requisitos al estadio celular actual.

Las categorías más lejanas necesitan investigación específica cuando se llegue a ellas. Algunos fenómenos estelares y galácticos son fenómenos astrofísicos reales, pero su impacto no equivale automáticamente a una catástrofe para toda una galaxia. Los escenarios universales requieren separar modelos físicos e hipótesis de ficción narrativa. No se fijan eventos, fechas, mecánicas, nombres de etapas ni número oficial de ORIGIN. No se crea una 005G ni se decide ahora si esas ideas pertenecen a ORIGIN 003, 005 u otra etapa.

### 8.4 La interfaz como registro histórico

Cuando el juego incluya estos sistemas, el atlas podrá documentar:

- Qué ocurrió.
- En qué región o escala.
- Qué evidencias quedaron.
- Qué especies, ecosistemas o sociedades fueron afectados.
- Qué sobrevivió, se desplazó, se adaptó o desapareció.
- Qué parte se conoce, cuál es incierta y cuál pertenece a la ficción del universo.

La catástrofe no debe ser solamente una animación espectacular. Debe tener contexto y consecuencias comprensibles en el mundo.

---

## 9. Accesibilidad y claridad

Los criterios siguientes se proponen como objetivos de diseño y prueba. Las Xbox Accessibility Guidelines son una referencia de buenas prácticas de la industria, no una certificación ni una obligación de plataforma para este proyecto.

- Mantener contraste suficiente entre texto, iconos, HUD y fondo.
- No comunicar estados únicamente mediante color.
- Proporcionar texto legible y una opción de tipografía sencilla.
- Mantener navegación consistente entre pantallas.
- Hacer predecible el foco de teclado y mando.
- Explicar el contexto de cada pantalla y el efecto de las acciones.
- Mostrar los errores con una explicación y una ruta de recuperación.
- Evitar que una opción cambie de significado según la pantalla sin indicarlo.
- Ofrecer subtítulos o señales visuales equivalentes cuando el audio transmita información necesaria.
- Permitir reducir movimiento, destellos y vibración de cámara.
- Mantener las instrucciones esenciales en lenguaje claro; los términos científicos pueden ampliarse en fichas de detalle.

Referencias de diseño: Xbox Accessibility Guidelines 101 (texto), 102 (contraste), 103 (canales adicionales de señales), 112 (navegación), 114 (contexto de interfaz), 117 (distracciones y ajustes de movimiento) y 118 (fotosensibilidad).

---

## 10. Rendimiento y degradación visual

La dirección visual debe funcionar con el renderer Compatibility y hardware modesto. La calidad no debe depender de tener muchos efectos simultáneos.

### 10.1 Orden de prioridades

1. Lectura de los botones, texto, HUD y objetivos.
2. Silueta del organismo y del entorno.
3. Firma visual principal del hábitat.
4. Señales de peligro y cambios importantes.
5. Iluminación y profundidad ambiental.
6. Partículas y detalles secundarios.
7. Decoración no interactiva.

Si hay que reducir coste, se recorta desde el final de la lista. No se debe sacrificar la lectura del peligro para conservar partículas decorativas.

### 10.2 Perfil ligero

Propuesta de degradación visual, sujeta a medición real:

- Reducir partículas y objetos decorativos.
- Reducir luces dinámicas y transparencias apiladas.
- Detener o simplificar animaciones de elementos fuera de foco.
- Usar menos variaciones simultáneas de materiales.
- Reducir frecuencia de actualización de fondos animados.
- Limitar elementos 3D secundarios visibles en el menú.
- Mantener texto, botones, navegación, silueta, contraste y señales importantes.

No se fija un número de partículas, luces, FPS o memoria en esta entrega. Los límites cuantitativos corresponden a 005F y a pruebas de Claude/PO. Las recomendaciones no son mediciones de rendimiento.

### 10.3 Prueba de calidad visual

Cada pantalla importante debería revisarse en perfiles bajo y alto. La comparación debe responder:

- ¿Sigue siendo clara la acción principal?
- ¿Se distingue el organismo del fondo?
- ¿Se lee el HUD?
- ¿Se entiende el peligro?
- ¿Se puede navegar con la entrada prevista?
- ¿La reducción de efectos conserva la identidad del hábitat?

Una escena ligera bien dirigida es preferible a una escena recargada que no puede mantenerse en el equipo mínimo.

---

## 11. Evidencia visual solicitada para futuras builds

Para completar V-05 de 005A, se propone archivar capturas reales de una build ejecutándose. Las referencias conceptuales no sustituyen evidencia del juego.

1. Menú principal en calidad alta y baja.
2. Menú de pausa y opciones.
3. Pantallas de partidas y confirmaciones importantes.
4. HUD completo en cada uno de los cinco hábitats.
5. HUD en una situación de peligro y después de resolverla.
6. Una transición real entre pantallas o escalas disponible en la build.
7. Panel de evolución/editor vigente, identificado como sistema antiguo o nuevo.
8. Configuración de controles y accesibilidad si ya están disponibles.
9. Interfaz en la pantalla del Motorola Moto G54 y en PC real, con resolución y perfil indicados.
10. Misma semilla y versión del generador comparadas entre dos ejecuciones cuando aplique.

Cada captura debe registrar versión/build, dispositivo, resolución, perfil gráfico, semilla si corresponde y qué se está comprobando. No presentar renders de concepto como capturas de juego.

---

## 12. Impacto en código y coordinación

**Impacto en código de esta entrega: ninguno.** El único archivo nuevo propuesto en 005E es este documento.

Áreas que podrían requerir revisión futura, solo con liberación escrita de Claude y autorización del PO:

- **juego/scripts/vista/menu.gd:** conservar y evaluar el menú vivo actual; no reemplazarlo por duplicado.
- **juego/scripts/ui/**: componentes de menús, HUD, navegación y ajustes, únicamente los archivos concretos que Claude libere.
- **juego/escenas/**: escenas concretas de menús, HUD o editor, bajo liberación individual.
- **juego/datos/controles.json** y **juego/datos/calidad.json:** solo si la propuesta aprobada requiere opciones nuevas y Claude libera esos archivos.
- **juego/pruebas/**: pruebas de navegación, presentación y opciones, creadas o ejecutadas por Claude cuando corresponda.

Estas rutas son candidatas de análisis, no autorización para editarlas. Se respetan los bloqueos vigentes durante E006–E009, los archivos reservados para entradas posteriores, los documentos compartidos bloqueados por Claude, main, archivo/ y eon-respaldo. No se modifica ningún sistema funcional ni se crea una rama de integración.

---

## 13. Criterios de revisión y aceptación propuestos

- [ ] La propuesta conserva la escena 3D actual del menú como base y no plantea un reemplazo innecesario.
- [ ] La navegación conserva el comportamiento de las funciones actuales de partida y persistencia.
- [ ] La jerarquía del HUD distingue información inmediata, contextual y de consulta.
- [ ] Se conserva como criterio de regresión la corrección del contador de pulsos de Build #5.
- [ ] La interfaz diferencia estado del organismo y estado del entorno.
- [ ] Las señales importantes no dependen solo del color.
- [ ] Menús y pantallas mantienen una navegación consistente.
- [ ] Se contemplan PC, mando y pantalla táctil sin inventar asignaciones de control.
- [ ] Los paneles pueden adaptarse a distintas resoluciones y proporciones.
- [ ] Las animaciones tienen función y pueden reducirse.
- [ ] No se usan destellos rápidos como única señal de información.
- [ ] El editor no se duplica ni reemplaza el diseño aprobado de E012.
- [ ] La dirección visual puede crecer hacia organismos macroscópicos, civilizaciones y exploración espacial sin imponer una anatomía humanoide.
- [ ] La escala futura de catástrofes queda registrada, no implementada ni asignada a una entrada oficial.
- [ ] La calidad baja conserva legibilidad, silueta y señales principales.
- [ ] La evidencia futura procede de builds reales y registra dispositivo y configuración.
- [ ] No se modifican código, escenas, catálogos, pruebas ni archivos bloqueados.

---

## 14. Fuentes y referencias de diseño

Estas fuentes respaldan criterios de interfaz, accesibilidad y capacidades de Godot. No validan el diseño visual como decisión artística ni sustituyen pruebas con jugadores.

### Godot 4.7

- Godot Engine 4.7 Documentation. **List of features** — incluye información sobre renderers y controles de interfaz.  
  https://docs.godotengine.org/en/4.7/about/list_of_features.html
- Godot Engine 4.7 Documentation. **Size and anchors** — explica cómo adaptar controles a resoluciones, proporciones y escalas diferentes.  
  https://docs.godotengine.org/en/4.7/tutorials/ui/size_and_anchors.html
- Godot Engine 4.7 Documentation. **Using the theme editor** — referencia para mantener un tema visual común en controles.  
  https://docs.godotengine.org/en/4.7/tutorials/ui/gui_using_theme_editor.html

### Accesibilidad de videojuegos

- Microsoft. **Xbox Accessibility Guidelines** — conjunto de buenas prácticas elaboradas con expertos y miembros de la comunidad de jugadores con discapacidad; no es una certificación de cumplimiento.  
  https://learn.microsoft.com/en-us/xbox/accessibility/guidelines
- Microsoft. **XAG 101: Text display**.  
  https://learn.microsoft.com/en-us/gaming/accessibility/xbox-accessibility-guidelines/101
- Microsoft. **XAG 102: Contrast**.  
  https://learn.microsoft.com/en-us/xbox/accessibility/xbox-accessibility-guidelines/102
- Microsoft. **XAG 112: UI navigation**.  
  https://learn.microsoft.com/en-us/xbox/accessibility/xbox-accessibility-guidelines/112
- Microsoft. **XAG 114: UI context**.  
  https://learn.microsoft.com/en-us/xbox/accessibility/xbox-accessibility-guidelines/114

### Fuentes de continuidad del proyecto

- ORIGIN 001 — Actualización complementaria 005A: auditoría visual y procedural de E005.
- ORIGIN 001 — Actualización complementaria 005C: atlas visual, ambiental y jugable de los cinco hábitats.
- ORIGIN 001 — Actualización complementaria 005D: catálogo de biota, alimentos, recursos y ecosistemas tempranos.
- ORIGIN 001 — Plan cerrado del bloque de actualizaciones complementarias 005A–005F.

---

## 15. Estado de verificación

- **Revisado:** plan cerrado 005A–005F, auditoría 005A, atlas 005C y catálogo 005D.
- **Confirmado en documentación:** menú 3D vivo y estructura de HUD descritos en 005A; identidades de hábitats de 005C; progresión ecológica y dirección futura de catástrofes registradas en 005D.
- **Investigado:** documentación oficial de Godot 4.7 y guías de accesibilidad de videojuegos de Microsoft.
- **Creado en esta entrega:** propuesta documental 005E en una rama propia.
- **No realizado:** no se modificó código, escenas, catálogos ni pruebas; no se ejecutó Godot; no se midió rendimiento; no se probó Moto G54 ni PC físico.
- **Pendiente:** revisión del PO y Claude. Toda implementación posterior necesita liberación escrita, tarea concreta, lista exacta de archivos y aprobación del PO.

**Relación con el bloque cerrado:** 005E desarrolla la dirección visual, menús, HUD, navegación, animación y presentación del editor. Registra además la visión a largo plazo de interfaz para civilizaciones sapientes y catástrofes galácticas/cosmológicas, sin ampliar el alcance implementable de ORIGIN 001 ni alterar la numeración oficial. La siguiente y última actualización prevista en este bloque es 005F: sistema procedural integrado, semillas jerárquicas, coherencia planeta–hábitat–organismo y presupuesto de rendimiento.
