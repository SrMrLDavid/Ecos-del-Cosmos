# ORIGIN 001 — Actualización complementaria 005F
## Especificación procedural integrada, semillas jerárquicas, coherencia de mundos y presupuesto de rendimiento

**Estado:** propuesta documental para revisión del Product Owner (PO) y Claude.  
**Responsable:** ChatGPT (investigación y especificación).  
**Coordinación técnica e implementación:** Claude, según tareas liberadas y autorizadas por el PO.  
**Dependencias:** decisiones científicas de 005B, atlas de hábitats 005C, catálogo de biota/ecología 005D y dirección visual/UX 005E.  
**Alcance de esta entrega:** especificación conceptual, contratos de datos, reglas deterministas, criterios de coherencia, estrategia de simulación, objetivos provisionales de rendimiento y protocolo de pruebas.  
**No es:** implementación en Godot, cambio del generador actual, alteración de partidas guardadas, aprobación automática de nuevas mecánicas ni validación en hardware.

---

## 0. Lectura rápida: qué debe conseguir el sistema

Ecos del Cosmos necesita generar mundos que parezcan distintos, pero no arbitrarios. El sistema debe conectar la historia del cosmos, las estrellas, los planetas, los ambientes, la química, los organismos y sus ecosistemas. La generación debe ser aleatoria para ofrecer variedad, reproducible mediante una semilla para poder compartir o recuperar mundos y eficiente para funcionar en hardware modesto.

La regla central es:

> **La semilla decide entre posibilidades válidas; no convierte en válido cualquier resultado aleatorio.**

La misma semilla y la misma versión de generación deben producir los mismos datos fundamentales del mundo. Las condiciones de un planeta deben influir en sus hábitats; los hábitats deben ofrecer recursos compatibles con ciertos metabolismos; y los organismos deben tener límites, costes y relaciones ecológicas.

Esta entrega consolida una propuesta, no convierte todas sus partes en tareas de implementación aprobadas. Claude debe contrastar cada contrato con la arquitectura actual antes de escribir código y el PO conserva la decisión final.

## 1. Reglas de certeza y estado

Cada contenido conserva las etiquetas de las entregas anteriores:

- **[R] Hecho establecido:** respaldado por evidencia científica, dentro del alcance indicado.
- **[H] Hipótesis/modelo:** explicación plausible que sigue en investigación.
- **[X] Extrapolación:** regla de juego o posibilidad especulativa apoyada parcialmente en mecanismos conocidos.
- **[F] Ficción:** ley, fenómeno o mecanismo inventado para el universo del juego.

Además, toda propuesta de desarrollo tendrá un estado de trabajo independiente:

- **Propuesta:** idea registrada, todavía no decidida.
- **Investigada:** se buscaron fuentes y se anotaron sus límites.
- **Revisada:** se contrastó con arquitectura, ciencia o pruebas disponibles.
- **Decisión del PO:** aprobada, modificada, aplazada o descartada expresamente.
- **En desarrollo:** existe una tarea y responsable concretos.
- **Implementada:** existe código/recursos integrados en una rama identificable.
- **Probada:** existe evidencia de ejecución, con responsable, entorno y resultado.
- **Integrada:** el PO aprobó la incorporación correspondiente.

Una idea documentada no es una función. Una PR abierta no está integrada. Una prueba headless no valida por sí sola el rendimiento real del teléfono.

---

## 2. Compatibilidad con la arquitectura existente

### 2.1 Conservar la cadena de continuidad aprobada

El documento actual `docs/DISENO_CONTINUIDAD_ESCALAS.md` describe una cadena de datos:

```text
Semilla de la partida
  └─► Galaxia/estructura base fija en ORIGIN 001
        └─► Sistema elegido por semilla
              └─► Estrella
                    └─► Planeta
                          └─► Historia de formación
                                └─► Sitio (latitud/longitud o referencia equivalente)
                                      └─► Hábitat
                                            └─► MundoMicro / etapa celular
```

**No se propone cambiar esta decisión en 005F.** La galaxia base descrita para ORIGIN 001 utiliza una constante fija (`UNIVERSO=20261206` en el documento de continuidad), mientras que la semilla de partida selecciona el sistema y condiciona los datos posteriores. La generación procedural de galaxias completas puede pertenecer a una etapa o versión futura si el PO lo decide; no se introduce silenciosamente como requisito de esta entrega.

### 2.2 Separación de responsabilidades

La arquitectura documentada de ORIGIN separa simulación, presentación y datos:

- Los generadores científicos (`Universo`, `Ciencia`) calculan datos; no dibujan escenas.
- Las simulaciones (`SimCelula`, `MundoMicro` y equivalentes) no dependen de nodos visuales ni de entrada.
- Las escenas y la interfaz representan los datos ya calculados.
- Los catálogos JSON son la fuente de parámetros de diseño cuando el sistema actual así lo establece.
- Los guardados mantienen la identidad y el estado de la partida.

005F debe respetar esa separación. No se recomienda introducir aleatoriedad directamente en scripts de dibujo, HUD o efectos decorativos cuando eso pueda cambiar los datos del mundo.

### 2.3 No reconstruir sistemas que ya funcionan

Antes de implementar, Claude debe identificar qué funciones existentes cubren cada contrato. Si un generador, catálogo, semilla, guardado o sistema de escalas ya cumple el objetivo, se conserva y se amplía solo lo necesario. No se crean dos generadores paralelos ni se reemplaza una estructura funcional sin comparar resultados y acordar una migración.

---

## 3. Sistema de semillas jerárquicas

### 3.1 Semilla raíz

Cada partida tiene una semilla raíz. Puede provenir de un valor aleatorio generado al comenzar una partida o ser introducida por el jugador para reproducir un mundo compartido.

La semilla raíz identifica una historia procedural; no significa que todos los elementos deban consumir una única secuencia aleatoria global.

### 3.2 Semillas derivadas por entidad y subsistema

**Propuesta [X]:** derivar subsemillas mediante una ruta estable con nombres de dominio e identificadores persistentes. Cada entidad o subsistema obtiene su propio flujo aleatorio.

| Nivel / subsistema | Identidad estable de ejemplo | Qué puede determinar |
|---|---|---|
| Universo base | `universe/base/<version>` | Estructura fija de ORIGIN 001, según el diseño vigente |
| Selección de sistema | `system/selection/<partida>` | Sistema elegido para una partida |
| Estrella | `star/<system_id>/<star_id>` | Parámetros estelares y variaciones permitidas |
| Órbita/planeta | `planet/<system_id>/<planet_id>` | Parámetros orbitales y propiedades planetarias |
| Formación | `formation/<planet_id>` | Historia procedural resumida de impactos y acreción |
| Sitio | `site/<planet_id>/<site_id>` | Ubicación y condiciones locales |
| Hábitat | `habitat/<site_id>/<habitat_id>` | Tipo, gradientes, fuentes y refugios |
| Especie | `species/<habitat_id>/<lineage_id>` | Arquetipo, rasgos iniciales y variaciones |
| Ecosistema | `ecology/<habitat_id>/<community_id>` | Poblaciones, relaciones y distribución inicial |
| Evento | `event/<world_id>/<event_id>` | Suceso ambiental o geológico reproducible |
| Presentación | `presentation/<entity_id>/<profile>` | Nombre, detalle decorativo, distribución visual |

Los nombres son ejemplos de rutas conceptuales; no son IDs ni recursos existentes.

### 3.3 Independencia entre subsistemas

Una modificación en la decoración, en el orden de carga o en la cantidad de organismos no debería regenerar datos planetarios que no dependen de ella.

Ejemplos esperados:

- Añadir una especie a un catálogo no debe cambiar la masa, órbita o atmósfera de un planeta ya generado.
- Cambiar el nombre visual de una criatura no debe cambiar sus necesidades metabólicas.
- Cambiar el perfil gráfico no debe alterar la geografía, la química, la semilla ni la composición ecológica.
- Generar primero el HUD y después el hábitat debe dar los mismos datos que hacerlo en el orden inverso.

Para lograrlo, no se debe depender de una única secuencia global de llamadas aleatorias. Cada subsistema debe obtener un flujo independiente a partir de su ruta e identificador estables. Las colecciones deben recorrerse por identificadores estables y orden explícito antes de generar resultados.

### 3.4 Derivación estable y calidad de semilla

**Propuesta técnica para revisión de Claude:**

1. Definir una función de derivación de semillas propia del proyecto, con versión explícita.
2. Combinar semilla raíz, versión del generador, nombre de dominio e identificador estable de entidad.
3. Usar un mezclador/hash determinista documentado y con pruebas de valores conocidos.
4. Inicializar un generador independiente para cada dominio que necesite aleatoriedad.
5. Mantener separados los flujos de datos físicos, biología, historia y decoración.

No debe asumirse que cualquier función hash o cualquier generador de una biblioteca conservará la misma secuencia para siempre. La documentación de Godot 4.7 indica que `RandomNumberGenerator` produce secuencias reproducibles para una semilla, pero también describe el algoritmo interno como detalle de implementación. Por eso, una actualización del motor puede requerir pruebas de compatibilidad o conservar resultados/versiones anteriores. La semilla no sustituye a una versión del algoritmo.

Tampoco conviene tomar una semilla externa directamente sin normalizarla: la documentación de Godot advierte que semillas parecidas pueden producir flujos parecidos en su generador y recomienda mezclar/hash cuando proceden de fuentes externas.

### 3.5 Reglas que garantizan reproducibilidad

- Semillas, entidades y rutas deben tener representación canónica.
- Un mismo identificador no puede significar dos entidades diferentes dentro de una misma versión del generador.
- Las decisiones probabilísticas deben tener pesos y orden estables.
- Las condiciones de rechazo o reparación deben tener un número máximo de intentos.
- Los valores de respaldo deben ser explícitos y deterministas.
- No utilizar hora del dispositivo, orden de carga, estado visual ni número de fotograma para determinar el contenido físico del mundo.
- El perfil de calidad, resolución, FPS y cámara no debe intervenir en los datos de generación.
- Las listas de datos deben ordenarse antes de cualquier operación cuyo resultado dependa del orden.
- Los eventos históricos deben tener IDs y orden temporal/espacial persistentes.

### 3.6 Qué significa «la misma semilla»

La promesa debe formularse por niveles:

| Caso | Garantía propuesta |
|---|---|
| Misma semilla + misma versión de generación + mismos catálogos/reglas | Mismos datos generados y mismas identidades |
| Misma semilla + perfil gráfico distinto | Mismo mundo y ecología; cambia solo la representación visual |
| Misma semilla + otro orden de carga | Mismos resultados, gracias a subsemillas independientes |
| Misma semilla + versión nueva del generador | No se promete igualdad automática; se declara migración o versión nueva |
| Misma semilla + otro dispositivo | Los datos estáticos deben coincidir; la simulación física exacta entre plataformas necesita contrato y pruebas específicos |
| Partida guardada con modificaciones del jugador | Se conservan las modificaciones persistidas, no se reconstruye todo como si fuera una partida nueva |

La reproducibilidad de la generación inicial es una meta razonable. La simulación idéntica bit a bit en CPU, GPU, sistema operativo y versiones distintas es un problema separado; no debe prometerse sin pruebas específicas.

### 3.7 Versiones que deben acompañar a una semilla

**Contrato de datos propuesto [X], no cambio del guardado actual:**

- `world_seed`: semilla raíz de la partida.
- `generator_version`: versión del algoritmo de generación procedural.
- `ruleset_version`: versión de reglas físicas/químicas usadas.
- `catalog_version`: versión de los catálogos que definieron recursos, hábitats y organismos.
- `world_id`: identidad persistente del mundo.
- `simulation_version`: versión de las reglas de evolución y simulación, si cambia el estado a lo largo del tiempo.
- `save_version`: versión del formato de partida, independiente de las anteriores.

No se afirma que estos campos existan hoy en `Partida v2`. La implementación debe revisar el formato actual y mantener compatibilidad con guardados anteriores. No modificar partidas ni el sistema de persistencia en esta entrega.

### 3.8 Generación frente a estado guardado

La semilla permite reconstruir la configuración inicial. No reemplaza la necesidad de guardar cambios que el jugador produjo después.

Deben persistirse cuando correspondan:

- Rasgos y modificaciones del linaje elegidos por el jugador.
- Poblaciones y cambios ecológicos que sean parte del estado persistente.
- Lugares descubiertos, eventos registrados y objetivos completados.
- Recursos acumulados o gastados si son persistentes.
- Versión del generador y reglas utilizadas al crear el mundo.

La regeneración debe reconstruir el mundo base correcto y después aplicar el estado guardado. No debe borrar la historia de la partida ni regenerar el mundo con una versión nueva sin una migración explícita.

---

## 4. Cadena causal de generación planetaria

### 4.1 No es una colección de modificadores independientes

Las características planetarias deben condicionarse entre sí. Por ejemplo, la energía recibida de una estrella, la órbita, la atmósfera, la rotación, el interior geológico y el albedo interactúan en el clima. La existencia de una zona orbital templada no garantiza por sí sola habitabilidad; la atmósfera, el interior, el agua, la química y la evolución del sistema importan.

La investigación contemporánea de habitabilidad planetaria se enfoca en condiciones dinámicas: energía, materiales, agua líquida, atmósfera e interior cambian a lo largo de la historia del mundo. Esto encaja con la continuidad que el PO desea entre universo, planeta, hábitat y evolución.

### 4.2 Orden lógico de generación

**Etapa A — Estrella y sistema [R/X]**
- Clase espectral y temperatura efectiva.
- Luminosidad y distribución de energía emitida.
- Edad y actividad estelar, según el nivel de detalle aprobado.
- Arquitectura del sistema, cantidad de cuerpos y parámetros orbitales.

**Etapa B — Órbita y planeta [R/X]**
- Semieje mayor, excentricidad y periodo orbital.
- Masa, radio, densidad y gravedad superficial aproximada.
- Rotación, inclinación axial y mareas cuando el modelo las incluya.
- Composición general, fracción de volátiles y estructura interna simplificada.
- Lunas y efectos gravitatorios/térmicos pertinentes.

**Etapa C — Atmósfera y clima [R/X]**
- Presión superficial.
- Composición de gases y proporciones.
- Efecto invernadero simplificado según composición y presión.
- Nubes, brumas, albedo y transporte de calor como aproximaciones.
- Exposición a radiación estelar y protección atmosférica disponible.
- Rango térmico y variaciones temporales, no solo una temperatura media.

**Etapa D — Geología e hidrosfera [R/X]**
- Calor interno y actividad geológica.
- Rocas, minerales y posibles interacciones roca-agua.
- Agua superficial, hielo, océanos internos, salmueras y disponibilidad de solvente.
- Presión y temperatura a distintas profundidades.
- Ciclos de congelación, evaporación, precipitación y renovación según el modelo.

**Etapa E — Sitios y microhábitats [R/X]**
- Localizaciones candidatas determinadas por la geología y el clima.
- Gradientes térmicos, químicos, de presión, salinidad, luz y flujo.
- Fuentes y sumideros de recursos.
- Refugios, superficies de adhesión y vías de dispersión.
- Tipo de hábitat compatible con el lugar.

**Etapa F — Biota y ecosistemas [R/X]**
- Comprobar la disponibilidad de fuente de energía, carbono, donadores y aceptores de electrones.
- Comprobar materia prima, solvente, pH, temperatura, presión y salinidad.
- Seleccionar organismos compatibles con la etapa evolutiva y el nicho.
- Crear relaciones entre productores, consumidores, descomponedores, competidores, parásitos y simbiontes.
- Aplicar costes y límites; no dar acceso gratuito a todos los recursos.

**Etapa G — Historia del mundo [X]**
- Registrar procesos y eventos que explican las condiciones actuales.
- Asociar rastros, estratos, fósiles, depósitos o cambios ambientales cuando correspondan a la etapa.
- Mantener separadas las explicaciones reales, hipotéticas y ficticias.
- Construir una historia que pueda reconstruirse desde la semilla y las versiones guardadas.

### 4.3 No usar un único «índice de habitabilidad» como verdad universal

La habitabilidad no es un número mágico que decida si todo un planeta tiene o no tiene vida. Se propone evaluar cada sitio mediante requisitos y restricciones:

- ¿Existe un solvente adecuado para esa bioquímica?
- ¿Hay energía utilizable?
- ¿Existen los materiales y nutrientes necesarios?
- ¿Las condiciones físico-químicas permiten actividad o supervivencia?
- ¿Se mantienen durante suficiente tiempo o aparecen ciclos aprovechables?
- ¿Hay refugios y fuentes renovables de recursos?

Un planeta globalmente hostil puede contener un microhábitat favorable. Un planeta con agua líquida puede carecer de energía o nutrientes suficientes. La selección debe ocurrir a escala del sitio y del hábitat, no únicamente desde una etiqueta planetaria.

---

## 5. Coherencia física y reglas extraordinarias

### 5.1 Tres niveles de mundos

| Clase de mundo | Regla | Etiqueta |
|---|---|---|
| Condiciones diversas bajo física conocida | Cambian masa, radio, órbita, atmósfera, presión, océanos, gravedad, química y geología; las leyes físicas siguen siendo las conocidas | [R]/[X] |
| Mundo especulativo | Química alternativa, solventes no acuosos, mezclas exóticas o mecanismos no observados pero formulados con restricciones | [X] |
| Mundo con ley inventada | Una regla física o química fundamental del universo del juego se comporta de forma distinta y afecta a los sistemas dependientes | [F] |

No se debe confundir un planeta raro con un planeta que tenga leyes físicas diferentes. Una supertierra, un océano bajo hielo o una atmósfera muy densa no necesitan cambiar las constantes fundamentales.

### 5.2 Contrato de una regla ficticia

Si un planeta usa una regla [F], documentar:

1. Nombre interno y descripción natural.
2. Qué propiedad o ley cambia.
3. Dónde y cuándo se aplica.
4. Qué fenómenos permite.
5. Qué fenómenos impide.
6. Consecuencias en química, materiales, atmósfera y geología.
7. Consecuencias en metabolismo, reproducción y evolución.
8. Señales observables para el jugador.
9. Límites para evitar contradicciones.
10. Versión del ruleset que la contiene.

Una regla inventada debe propagarse por la cadena de generación. No basta con añadir un multiplicador de gravedad o una paleta de color y afirmar que la física cambió.

### 5.3 Restricciones como validadores

**Propuesta [X]:** cada mundo y hábitat pasa por validaciones deterministas:

- Rangos numéricos válidos y unidades conocidas.
- Masa, radio y gravedad compatibles dentro de la aproximación elegida.
- Energía estelar y órbita compatibles con el clima calculado.
- Presión y temperatura coherentes con la fase del solvente.
- Gases y química compatibles con la historia atmosférica definida.
- Recursos metabólicos existentes donde se coloca una especie.
- Peligros y tolerancias coherentes con el organismo.
- Reglas [F] declaradas cuando se rompa deliberadamente una expectativa de física conocida.

Cuando un candidato no pase validación, el sistema debe rechazarlo o corregirlo usando reglas explícitas y deterministas. Evitar reintentos ilimitados o arreglos silenciosos que oculten un dato imposible.

### 5.4 Parámetros que deben permanecer diferenciados

- Temperatura media global, temperatura local y temperatura a profundidad.
- Presión atmosférica superficial y presión en el océano/profundidad.
- Salinidad media y concentración local en salmueras o microambientes.
- Composición atmosférica y composición del agua.
- Fuente energética total y energía realmente aprovechable por un metabolismo.
- Presencia de agua y disponibilidad de agua líquida en un nicho.
- Supervivencia, actividad metabólica y reproducción.

---

## 6. Compatibilidad entre hábitat, recursos y biota

### 6.1 Los cinco hábitats deben mantener su identidad

005F hereda los cinco escenarios de 005C, no añade ni reemplaza ninguno:

1. Fumarola hidrotermal.
2. Poza termal.
3. Océano bajo el hielo.
4. Poza de marea.
5. Gotas atmosféricas.

Cada uno conserva sus gradientes, fuentes de energía, peligros, refugios y posibles comunidades. Los cinco no necesitan aparecer en todos los planetas ni contener los mismos organismos.

### 6.2 La especie requiere una ficha funcional

Cada linaje debe tener, cuando corresponda:

- Fuente de energía.
- Fuente de carbono.
- Donadores y aceptores de electrones.
- Recursos minerales y elementos traza.
- Solvente y condiciones de membrana/cubierta.
- Rangos tolerables y óptimos.
- Coste energético de metabolismo y mantenimiento.
- Recursos necesarios para crecer y reproducirse.
- Método de locomoción, adhesión o dispersión.
- Relaciones ecológicas y competidores.
- Respuesta a condiciones adversas.
- Estrategia de supervivencia, latencia o refugio.
- Requisitos evolutivos para sus capacidades.

No todos estos campos aplican a una estructura prebiótica o protocélula hipotética. Se marca «no aplica» en lugar de inventar funciones.

### 6.3 Compatibilidad metabólica

El generador no debe asignar un organismo solo porque su paleta o forma encaja con el hábitat. Debe comprobar si sus necesidades tienen soporte:

- Un quimiolitótrofo requiere donadores y aceptores compatibles.
- Un fotótrofo necesita luz en intensidad/espectro suficiente y pigmentos compatibles.
- Un autótrofo necesita una fuente de carbono inorgánico y energía para fijarlo.
- Un heterótrofo requiere materia orgánica disponible.
- Un depredador necesita presas compatibles y una forma viable de capturarlas.
- Un parásito necesita hospedador y ruta de transmisión.
- Un descomponedor requiere biomasa muerta o compuestos de degradación.

Un ecosistema no es una lista decorativa de especies: es un conjunto de flujos de recursos y relaciones.

### 6.4 No todas las mezclas son mejores

La mixotrofía y otras estrategias combinadas son válidas en algunos organismos, pero no hacen que una especie sea superior automáticamente. La versatilidad puede tener costes de síntesis, regulación, energía, mantenimiento, tiempo y especialización. Este criterio conserva las decisiones de 005B y 005D.

### 6.5 Recursos como flujos renovables

Cada recurso debe registrar, según la escala simulada:

- Origen: geología, atmósfera, luz, agua, biomasa o proceso abiótico.
- Concentración/abundancia local.
- Tasa de reposición o renovación.
- Consumo y subproductos.
- Competidores.
- Distribución espacial y variación temporal.

Evitar recursos infinitos sin explicación. Una fumarola puede suministrar compuestos, pero su flujo puede cambiar; la luz puede variar con el día, profundidad, hielo o atmósfera; la biomasa depende de la producción y mortalidad.

---

## 7. Ecosistema y evolución reproducibles

### 7.1 Generación inicial no equivale a evolución completa

La semilla puede generar:

- Condiciones iniciales.
- Variantes fundadoras.
- Distribución inicial de recursos.
- Poblaciones iniciales.
- Redes ecológicas plausibles.
- Historia ambiental de partida.

La evolución posterior ocurre a lo largo del tiempo y requiere guardar el estado de la partida. No debe regenerarse como si fuera nueva cada vez que el jugador entra y sale de una región.

### 7.2 Poblaciones y relaciones

**Propuesta [X]:** mantener flujos simples en lugar de simular cada organismo del planeta todo el tiempo:

- Productores incorporan materia y energía.
- Consumidores obtienen biomasa o recursos de otros organismos.
- Descomponedores reciclan biomasa muerta y residuos.
- Competidores comparten recursos limitados.
- Simbiontes modifican el rendimiento o tolerancia de otros.
- Ingenieros del ecosistema cambian superficies, flujos o refugios.

Las reglas deben permitir extinciones locales, migración, recolonización, dormancia y cambios de abundancia. La complejidad no es una dirección garantizada: un linaje puede simplificarse, estabilizarse o extinguirse.

### 7.3 Historia emergente

La misma semilla puede determinar una historia inicial distinta en cada mundo. A medida que avanza la partida, se registran cambios relevantes:

- Aparición y desaparición de linajes.
- Cambio en abundancia de poblaciones.
- Alteración de recursos y gradientes.
- Colonización de sitios.
- Cambios atmosféricos o geológicos importantes.
- Eventos y consecuencias.
- Rastros físicos y biológicos.

Los fósiles y registros ambientales ficticios describen la historia de esa partida. No son evidencia de la historia real de la Tierra.

### 7.4 Eventos ambientales y catástrofes

005B y 005D documentan eventos microscópicos y macroscópicos. 005E amplía la visión futura hacia escalas galácticas y cosmológicas en etapas de civilizaciones capaces de explorar el espacio.

**005F solo establece una regla general de generación y registro:**

- Un evento tiene ID estable, causa, alcance espacial, instante/duración, intensidad, consecuencias y señales.
- Su semilla derivada no altera la identidad del mundo.
- El alcance y los efectos deben depender de las condiciones del sistema.
- Los sucesos pasados forman parte del registro histórico.
- Las catástrofes estelares, galácticas o cosmológicas permanecen como dirección futura sin asignación a una entrada oficial.

No se implementan en este documento simulaciones de supernovas, impactos galácticos, eventos cosmológicos ni destrucción universal.

---

## 8. Simulación por niveles de detalle

Hay que distinguir dos conceptos:

- **LOD/HLOD visual:** reduce detalle gráfico con distancia.
- **LOD de simulación:** reduce frecuencia y complejidad de actualización de sistemas fuera del área activa.

Uno no sustituye al otro.

### 8.1 Nivel A — Cerca del jugador

- Organismos relevantes pueden tener comportamiento individual visible.
- Se actualizan interacciones inmediatas: colisiones, locomoción, alimentación, refugio y peligro.
- Solo los objetos que necesitan respuesta inmediata usan actualización frecuente.
- El hábitat conserva geometría y señales ambientales necesarias para jugar.

### 8.2 Nivel B — Región activa

- Poblaciones agregadas con cantidades, biomasa, tasa de crecimiento y recursos.
- Las relaciones tróficas pueden resolverse por intervalos.
- Los eventos ambientales locales afectan a los grupos según exposición y tolerancia.
- No se necesita una entidad completa por cada microorganismo.

### 8.3 Nivel C — Región distante

- Actualización estadística por pasos de tiempo o al volver a la región.
- Se conservan cambios importantes y estados resumidos.
- No hay movimiento individual invisible por fotograma.
- Las semillas de subregión y los IDs permiten reconstrucción estable.

### 8.4 Nivel D — Escalas planetarias y cósmicas

- Los sistemas lejanos se representan como datos agregados y elementos visuales.
- El detalle aumenta al acercar la cámara o seleccionar una región.
- No se simula cada estrella, molécula, organismo y evento del universo simultáneamente.
- Los cambios históricos se registran a la resolución que exige la jugabilidad.

### 8.5 Tiempo y determinismo

**Propuesta [X]:** usar pasos de simulación definidos para cálculos ecológicos que deban reproducirse. No depender de que el dispositivo entregue exactamente el mismo número de fotogramas. Si la simulación debe continuar fuera de cámara, calcular el tiempo transcurrido mediante reglas explícitas y deterministas.

La simulación exacta entre CPU y arquitecturas diferentes requiere pruebas y un contrato más exigente (por ejemplo, aritmética cuantizada o un modelo de estado propio). 005F no promete sincronía bit a bit entre dispositivos.

---

## 9. Rendimiento: objetivos heredados, medición y límites

### 9.1 Objetivo de hardware

El proyecto prioriza:

- Motorola Moto G54 como dispositivo móvil de referencia.
- PC Windows modesto y hardware antiguo.
- Renderer Compatibility en Godot 4.7.2.
- Presupuesto económico: herramientas gratuitas siempre que sea viable.
- Una experiencia 3D real, no una sustitución permanente por 2D o 2.5D.

La meta es conservar una identidad visual reconocible y una simulación coherente con un coste contenido. La documentación no puede afirmar que el juego ya alcanza esos objetivos sin mediciones físicas.

### 9.2 Presupuestos provisionales heredados

El documento existente `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` contiene estos valores como **presupuestos provisionales**, pendientes de calibración:

| Indicador | Teléfono / calidad automática | PC modesto |
|---|---:|---:|
| Fotogramas | ≥ 30 FPS sostenidos; objetivo 45 en menús | ≥ 30 FPS en calidad baja |
| Triángulos visibles | ≤ 150 000 | ≤ 400 000 |
| Llamadas de dibujo | ≤ 150 | ≤ 300 |
| Luces dinámicas | ≤ 3; sin sombras en tiempo real en etapa celular | ≤ 4 |
| Partículas | ≤ 800 | ≤ 2 500 |
| Memoria del juego | Por medir | Por medir |

Estos números no son benchmarks ni resultados confirmados del Moto G54. Se mantienen como hipótesis de planificación hasta que Claude y el PO los contrasten con capturas y mediciones de una build real. Si una medición muestra que los límites no son alcanzables o no son los adecuados, se propone una revisión documentada con evidencia; no se conserva una cifra solo por estar escrita.

No se inventa un presupuesto de memoria por dispositivo. Las metas generales de RAM mencionadas por el PO se deben traducir a límites medibles de memoria del proceso, memoria de texturas y picos de carga antes de declararlas cumplidas.

### 9.3 Qué medir

Cada prueba de rendimiento debe registrar:

- Build, commit y versión de Godot.
- Dispositivo, sistema operativo, renderer y perfil de calidad.
- Semilla, sistema, planeta, hábitat y escena probada.
- Duración y recorrido reproducible.
- FPS promedio y caídas; cuando sea posible, tiempos de fotograma y percentiles.
- Tiempo de CPU y GPU cuando las herramientas disponibles permitan medirlo.
- Triángulos, llamadas de dibujo, luces y partículas.
- Memoria del proceso y picos de carga.
- Tiempo de arranque, generación y cambio de escena.
- Stutters, pausas, cierres o bloqueos.
- Temperatura/estrangulamiento térmico en sesión móvil prolongada cuando sea posible.

Una ejecución headless puede verificar lógica o determinismo, pero no sirve como medición del rendimiento gráfico real del teléfono.

### 9.4 Escenas de prueba representativas

No medir solo una escena vacía. La matriz debe incluir:

1. Menú principal y navegación.
2. Generación/carga de una partida.
3. Vista de galaxia y sistema.
4. Órbita y planeta.
5. Descenso y atmósfera.
6. Los cinco hábitats.
7. Población elevada y relaciones ecológicas.
8. Eventos ambientales y cambios de región.
9. Editor de organismo cuando esté implementado.
10. Regreso de segundo plano y reanudación móvil cuando corresponda.

Cada comparación debe usar semilla, cámara, perfil y condiciones equivalentes.

### 9.5 Degradación visual por perfil

**Principio:** reducir coste sin perder información crítica.

Orden de protección:

1. Mantener legibles HUD, texto, menús y controles.
2. Mantener la silueta del organismo y la firma del hábitat.
3. Mantener las señales de peligro y los efectos necesarios para jugar.
4. Reducir decoración lejana y objetos no interactivos.
5. Reducir cantidad/densidad de partículas y frecuencia de animación secundaria.
6. Simplificar materiales y efectos de pantalla costosos.
7. Reducir luces dinámicas, sombras y transparencias apiladas según mediciones.
8. Aplicar LOD visual y simplificar geometría distante si hace falta.
9. Considerar resolución de render 3D reducida solo si mantiene la legibilidad; el HUD debe seguir claro.

No aplicar un orden a ciegas: medir cada ajuste, porque el cuello de botella puede ser CPU, GPU, memoria, carga o una combinación.

### 9.6 Geometría, instancias y transparencias

- Usar mallas sencillas donde el detalle no aporte lectura.
- Compartir materiales cuando sea posible.
- Evitar gran cantidad de nodos individuales para objetos repetidos.
- Considerar MultiMesh para conjuntos de objetos simples y numerosos, pero no asumir que siempre es mejor: la documentación de Godot advierte que MultiMesh no realiza culling individual por instancia; conviene dividirlo por regiones y medir.
- Usar LOD de malla y rangos de visibilidad/HLOD donde aporten una reducción real.
- Considerar occlusion culling solo en escenas con oportunidades de oclusión; un escenario abierto puede no beneficiarse lo suficiente.
- Limitar transparencias apiladas, especialmente en móvil, y no utilizar refracción/postprocesado caro como requisito básico.
- Evitar actualizaciones de partículas y decorado fuera de cámara si no aportan nada a la simulación.

La documentación de MultiMesh consultada indica además que su página de optimización aparece marcada como trabajo en curso/no actualizada específicamente para 4.7; por eso sus recomendaciones se consideran una referencia para revisar, no una orden técnica cerrada.

### 9.7 Medición antes de optimización

No optimizar un sistema solo por intuición. Primero identificar el cuello de botella con profiler o medidas equivalentes, después cambiar una variable, repetir la prueba y registrar el resultado. La documentación oficial de Godot recomienda medir y perfilar para localizar los cuellos de botella y advierte que la carga puede variar según el hardware.

---

## 10. Validación del generador

### 10.1 Pruebas de identidad procedural

Claude podrá traducir estos criterios a pruebas automatizadas cuando la zona de código esté liberada:

- Misma semilla y misma versión → mismo identificador y resumen de planeta.
- Misma semilla y misma versión → mismos parámetros de hábitat y lista inicial de especies.
- Mismo mundo con distinto perfil gráfico → mismos datos físicos y ecológicos.
- Cambiar la semilla → variedad frecuente, sin exigir que todos los parámetros cambien.
- Añadir una especie o un elemento decorativo → no cambia las semillas/datos de otros dominios.
- Cambiar el orden de generación → no cambia los resultados.
- Cargar la partida → conserva identidad y estado del mundo.
- Cambiar versión de catálogo o generador → activa versión/migración declarada, no un cambio invisible.

### 10.2 Pruebas de coherencia física y ecológica

- No existe agua líquida fuera de los rangos definidos para el solvente y las condiciones aplicables, salvo regla [F].
- La presión no se confunde entre atmósfera y profundidad oceánica.
- Un organismo no depende de un recurso ausente.
- Los metabolismos respetan fuente de energía, carbono, donadores y aceptores.
- Las temperaturas, pH y salinidades locales se distinguen de los promedios planetarios.
- Los eventos afectan a los lugares según alcance e intensidad.
- Los hábitats no se asignan por color o nombre únicamente.
- Un planeta puede tener varios nichos distintos o carecer de un hábitat concreto.
- Los valores fuera de rango generan rechazo, reparación explícita o resultado de respaldo documentado.

### 10.3 Casos límite

- Semilla cero y valores negativos si el tipo de dato lo permite.
- Semillas máximas y mínimas admitidas.
- Catálogos incompletos o con un ID inexistente.
- Hábitat sin recursos renovables.
- Atmósfera ausente o extremadamente tenue.
- Planeta congelado, seco o sin superficie sólida.
- Océano interno sin comunicación con la superficie.
- Recursos agotados.
- Evento que coincida con otro evento local.
- Guardado creado por versión anterior del generador.
- Un mundo [F] con reglas especiales y sus consecuencias.

### 10.4 Huellas de prueba

Para detectar cambios accidentales se propone guardar, en pruebas, un resumen canónico de los datos generados (por ejemplo, campos principales ordenados y un checksum). El checksum sirve para comparar versiones y detectar cambios no previstos; no es una firma de seguridad ni demuestra por sí solo corrección científica.

Las pruebas deben conservar:
- Semilla de entrada.
- Versión del generador y reglas.
- Datos resumidos esperados.
- Versión de catálogos.
- Resultado real.
- Motivo de cualquier actualización intencional del resultado esperado.

---

## 11. Historia del mundo y trazabilidad de datos

Cada resultado procedural importante debe poder explicarse mediante sus entradas:

- ¿Qué semilla y versión lo produjeron?
- ¿Qué regla o catálogo se consultó?
- ¿Qué condiciones de planeta/hábitat lo permitieron?
- ¿Qué validaciones pasó?
- ¿Qué alternativas se rechazaron y por qué, si es relevante?
- ¿Qué cambió durante la partida?
- ¿Qué sistema y commit implementaron esa generación?
- ¿Qué pruebas verifican el resultado?

No es necesario mostrar todos estos datos al jugador. Sí deben estar disponibles para depuración, documentación y revisión del PO.

Los registros del juego no necesitan guardar cada llamada aleatoria o cada movimiento individual. Es suficiente conservar identidades, estados persistentes, eventos relevantes y versiones que permitan explicar y reproducir los resultados importantes.

---

## 12. Protocolo de investigación, decisiones y cambios del proyecto

El PO ha aclarado que toda idea, modificación e investigación relevante debe quedar registrada en GitHub para que PO, Claude y ChatGPT trabajen sobre una fuente común. Esta directriz se incorpora a la trazabilidad del bloque 005F.

### 12.1 Cada idea lleva procedencia

Una propuesta nueva debe indicar:
- ID del registro de ideas, si ya existe.
- Quién la aportó: PO, Claude, ChatGPT o fuente externa.
- Fecha y contexto.
- Descripción fiel de la idea original.
- Análisis, recomendaciones y fuentes que la amplían.
- Estado: propuesta, decisión, aplazada, descartada, implementación, prueba e integración.
- Documentos, tareas y PR relacionados.

No atribuir al PO una recomendación de ChatGPT, ni atribuir a Claude una decisión que no haya tomado.

### 12.2 Cada búsqueda útil deja registro

Registrar:
- Fecha de consulta.
- Consulta o tema exacto investigado.
- Fuente seleccionada y URL.
- Autor/editor y fecha de publicación, si está disponible.
- Qué afirmación respalda.
- Limitaciones, sesgos o puntos que no demuestra.
- Documento o decisión del proyecto donde se utilizó.

No es necesario conservar búsquedas irrelevantes que no aportaron nada, pero sí las fuentes y consultas que justifican decisiones o propuestas. No inventar consultas antiguas que no quedaron almacenadas.

### 12.3 Cada cambio técnico queda trazado

Cada tarea de Claude o ChatGPT debe dejar:
- Responsable y objetivo.
- Rama, commit y lista exacta de archivos.
- Resumen de cambios y motivos.
- Pruebas ejecutadas, entorno y resultado.
- Build generada, si existe.
- Pruebas pendientes y limitaciones.
- PR para revisión del PO.
- Estado de integración.

Una corrección debe señalar qué defecto resuelve y qué sistema existente debe conservarse. Las pruebas fallidas y las regresiones también deben quedar documentadas; no se borran del historial para que una entrega parezca limpia.

### 12.4 Historial acumulativo

Se recomienda mantener registros de cambios por entregas, con anotaciones acumulativas. Corregir un documento no debe borrar la procedencia de una decisión anterior: se agrega una nota de corrección con fecha, causa y referencia al cambio nuevo.

La bitácora complementaria creada junto a 005F reúne la trazabilidad disponible de 005A–005F y el registro de investigación consultado el 14-dic-2026. No sustituye los PR ni los commits individuales.

---

## 13. Impacto en código y archivos candidatos

**Impacto en código de esta entrega: ninguno.** Esta propuesta no modifica scripts, escenas, catálogos de juego, pruebas ni guardados.

Archivos que podrían requerir revisión futura, solo con liberación escrita de Claude y autorización concreta del PO:

- `juego/scripts/ciencia/universo.gd` y `ciencia.gd` — generación y reglas científicas, tras revisar su versión actual.
- `juego/scripts/planeta/**` — parámetros y construcción del planeta.
- `juego/scripts/etapas/celula/**` — recursos, población, metabolismo, hábitat y simulación microbiana.
- `juego/datos/habitats.json` — catálogo de condiciones y sitios.
- `juego/datos/escalas.json` — relaciones entre escalas y sus unidades.
- `juego/datos/partes.json` y `locomocion.json` — requisitos funcionales de organismos.
- `juego/pruebas/**` — casos deterministas, compatibilidad, coherencia y rendimiento.
- Sistema de persistencia vigente — únicamente si una tarea futura autoriza explícitamente revisar y ampliar los metadatos de versión, sin romper partidas existentes.

Los paths son candidatos, no autorización. Se respetan las reservas de Claude, el alcance de E006–E012, los documentos compartidos bloqueados, `main`, `archivo/**` y `eon-respaldo`. No se integra ningún PR.

---

## 14. Criterios de revisión y aceptación de 005F

### Semillas y reproducibilidad
- [ ] La semilla raíz se conserva como identidad de la partida.
- [ ] Se mantienen las decisiones actuales de ORIGIN 001: galaxia base fija, sistema elegido por semilla.
- [ ] Las subsemillas derivan de rutas e IDs estables.
- [ ] Los dominios de generación no consumen una secuencia aleatoria global compartida.
- [ ] El orden de carga/generación no cambia datos.
- [ ] La versión del generador y reglas se registra.
- [ ] Perfil gráfico y resolución no alteran el mundo.
- [ ] Las partidas existentes conservan compatibilidad.

### Coherencia
- [ ] Estrella, órbita, planeta, atmósfera, hidrosfera y geología guardan relaciones causales.
- [ ] Se evalúan sitios y microhábitats, no solo una «zona habitable» genérica.
- [ ] Recursos, metabolismo y biota son compatibles.
- [ ] Existen reglas explícitas para mundos [F].
- [ ] Los candidatos inválidos se rechazan o reparan de forma determinista.
- [ ] La historia emergente queda separada de la historia científica real.

### Rendimiento
- [ ] Se distinguen LOD visual y LOD de simulación.
- [ ] Se simula con detalle solo lo necesario para el área activa.
- [ ] Los presupuestos heredados permanecen provisionales hasta su medición.
- [ ] Se mide en Moto G54 y PC real, no se infiere desde headless.
- [ ] La reducción gráfica preserva HUD, silueta y señales esenciales.
- [ ] Las técnicas como MultiMesh, LOD y occlusion culling se validan en las escenas donde se pretenden usar.

### Trazabilidad
- [ ] Ideas del PO y colaboradores tienen procedencia y estado.
- [ ] Búsquedas útiles y fuentes usadas quedan registradas.
- [ ] Cada cambio tiene rama, commit, archivos y motivo.
- [ ] Cada prueba indica quién la ejecutó, dónde y su resultado.
- [ ] Propuestas, implementación, pruebas e integración no se mezclan.
- [ ] El PO conserva la decisión de aprobar e integrar.

---

## 15. Fuentes y referencias consultadas

Las fuentes científicas respaldan criterios generales de habitabilidad y evolución planetaria; no determinan una receta única para generar planetas ficticios. Las fuentes técnicas describen capacidades y limitaciones de Godot 4.7; sus recomendaciones deben contrastarse con el proyecto y el hardware real.

### Godot 4.7 — semillas y generadores pseudoaleatorios
- Godot Engine 4.7, **Random number generation**. Explica PRNG, semilla fija, instancias independientes de `RandomNumberGenerator` y estado interno.  
  https://docs.godotengine.org/en/4.7/tutorials/math/random_number_generation.html
- Godot Engine 4.7, **RandomNumberGenerator class reference**. Describe reproducibilidad por semilla y advierte que el algoritmo interno es detalle de implementación; recomienda mezclar semillas externas similares.  
  https://docs.godotengine.org/en/4.7/classes/class_randomnumbergenerator.html

### Godot 4.7 — representación y rendimiento
- Godot Engine 4.7, **Performance**. Panorama de compensaciones y técnicas de rendimiento.  
  https://docs.godotengine.org/en/4.7/tutorials/performance/
- Godot Engine 4.7, **Visibility ranges (HLOD)**. Distancias, sustitución de geometría y reducción de draw calls.  
  https://docs.godotengine.org/en/4.7/tutorials/3d/visibility_ranges.html
- Godot Engine 4.7, **Mesh level of detail (LOD)**. Reducción de malla por distancia.  
  https://docs.godotengine.org/en/4.7/tutorials/3d/mesh_lod.html
- Godot Engine 4.7, **Optimization using MultiMeshes**. Uso de instancias masivas y limitación de culling por instancia. La propia página advierte que su contenido puede no estar actualizado para 4.7; se usa como referencia sujeta a verificación, no como garantía.  
  https://docs.godotengine.org/en/4.7/tutorials/performance/using_multimesh.html
- Godot Engine, **CPU optimization** (documentación latest, consultada solo como explicación general de profiling; al ser latest/unstable no se usa para afirmar compatibilidad de una característica concreta con 4.7).  
  https://docs.godotengine.org/en/latest/tutorials/performance/cpu_optimization.html
- Godot Engine 4.7, **Using C++ profilers** (referencia de profiling externo; las opciones dependen del entorno disponible).  
  https://docs.godotengine.org/en/4.7/engine_details/development/profiling/index.html

### Habitabilidad y evolución de mundos
- National Academies of Sciences, Engineering, and Medicine (2023). **Origins, Worlds, and Life: A Decadal Strategy for Planetary Science and Astrobiology 2023–2032**, capítulo «Dynamic Habitability». Describe agua líquida, química orgánica, energía y evolución de condiciones planetarias.  
  https://www.nationalacademies.org/read/26522/chapter/15
- NASA Astrobiology. **What determines if a planet can have life?** Resume la influencia de estrella, órbita y atmósfera sobre temperatura y condiciones de vida.  
  https://science.nasa.gov/astrobiology/learning-resources/alp/if-a-planet-can-have-life/
- NASA. **What Makes an Exoplanet Habitable?** Resume factores de estrella, órbita, atmósfera, agua, superficie e interior planetario.  
  https://science.nasa.gov/svs/what-makes-an-exoplanet-habitable/

### Generación procedural en videojuegos
- Noor Shaker, Julian Togelius y Mark J. Nelson (2016). **Procedural Content Generation in Games**. Springer. Referencia general sobre generación procedural de contenido de juego; no se usa como fuente de una implementación concreta de Godot.  
  https://link.springer.com/book/10.1007/978-3-319-42716-4

---

## 16. Estado de verificación

- **Leído en el repositorio:** plan cerrado 005A–005F; `DISENO_CONTINUIDAD_ESCALAS.md`; `CALIDAD_VISUAL_Y_RENDIMIENTO.md`; `ARQUITECTURA.md`; `IDEAS.md`; propuestas 005B, 005C, 005D y 005E.
- **Investigado en esta actualización:** semillas reproducibles en Godot 4.7, limitaciones de RNG/versionado, LOD/HLOD, MultiMesh, profiling, habitabilidad dinámica y factores planetarios.
- **Especificado:** cadena causal, semillas jerárquicas, reglas de coherencia, simulación por niveles y matriz de medición.
- **No realizado:** no se modificó código, catálogos de juego, escenas, pruebas ni guardados; no se ejecutó Godot; no se midió rendimiento; no se probó Moto G54 ni PC físico.
- **Pendiente:** revisión de Claude y del PO; traducción a tareas concretas solo tras liberar archivos y aprobar un alcance exacto.

**Relación con el bloque cerrado:** 005F completa la sexta y última actualización documental del plan 005A–005F. No crea una nueva entrada oficial ni una Development Build. Los cambios de mundo, biología, civilizaciones y catástrofes que excedan ORIGIN 001 quedan registrados como visión futura, sin alterar la hoja de ruta aprobada.
