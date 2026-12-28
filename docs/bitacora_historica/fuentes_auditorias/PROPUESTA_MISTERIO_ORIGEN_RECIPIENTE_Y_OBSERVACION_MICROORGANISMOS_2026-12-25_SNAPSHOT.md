<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/PROPUESTA_MISTERIO_ORIGEN_RECIPIENTE_Y_OBSERVACION_MICROORGANISMOS_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 3d6df172cf47b9b521ba2078e92bbf5d6976e7f0. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Observación de prueba 010A y propuesta narrativa del recipiente — 25-dic-2026

## 1. Procedencia y estado

Fuente: observación directa del Product Owner tras abrir y recorrer la candidata ORIGIN 001 / 010A en Godot 4.7.2. El PO informa que la apertura y el recorrido general coinciden con lo esperado. No ha comunicado una aceptación formal de 010A.

Esta ficha registra dos aportes nuevos:
1. La división y los microorganismos cercanos no comunican con claridad su propósito; algunos parecen permanecer pegados al organismo controlado y no muestran independencia ni utilidad comprensible.
2. Una idea de misterio para el origen: la analogía de una manzana encerrada en un recipiente, que se descompone durante un tiempo inmenso y que, al abrirse, parece volver a ser una manzana completa.

Estado de ambas ideas: observación y propuesta de diseño; no son canon aprobado ni implementación.

## 2. Aclaración técnica: los microbios visibles no son todavía una población de descendientes

En la revisión de código de PR #62, `juego/scripts/etapas/celula/microbios.gd` define entre 3 y 8 microorganismos sensoriales del parche. Su propósito implementado es reaccionar a los pulsos del Eco mediante tres estados: deriva, sobresalto y alejamiento temporal. El propio código documenta que no comen, no se reproducen, no atacan ni persiguen; tampoco guardan estado persistente, pues se recalculan desde la semilla. Su alejamiento del origen del pulso es una simplificación jugable, no una afirmación científica demostrada.

Por tanto, esos microbios son vida ambiental demostrativa, no descendientes del jugador. La inspección de `escena_celula.gd` confirma por separado que la división sí crea dos objetos `Criatura` como hijas, pero su función `_actualizar_visual_hijas()` recalcula continuamente sus posiciones a partir de `sim.pos` más desplazamientos sinusoidales fijos. Es decir, se mantienen alrededor del jugador por diseño visual; no tienen simulación de movimiento, objetivos, búsqueda de recursos, decisiones ni autonomía propia. La evolución del progenitor también aplica el mismo genoma a ambas hijas. Esto explica la impresión del PO: actualmente son representaciones visuales de descendientes, no agentes biológicos independientes ni ayudantes funcionales.

## 3. Dirección de diseño propuesta para la división y el linaje

La división debe tener un resultado legible y significativo. Propuesta para diseño posterior:
- Las células hijas se separan físicamente y pasan a ser entidades diferenciadas.
- Cada hija recibe un conjunto heredable de rasgos del progenitor, con variación pequeña y reproducible.
- Cada organismo tiene necesidades y prioridades básicas: explorar gradientes, buscar recursos, evitar amenazas, conservar energía y responder a señales.
- La autonomía debe ser visible: cambian de rumbo, buscan recursos, se alejan o regresan según su estado, y no permanecen pegadas por una restricción artificial.
- La cooperación no se presupone: pueden competir, tolerarse, agruparse o intercambiar señales cuando existan sistemas que lo justifiquen.
- La interfaz explica el vínculo: por ejemplo, “linaje”, “descendientes cercanos” o “población”, no “ayudantes” si no existe ayuda funcional.
- Su utilidad inicial es ecológica y evolutiva: permiten observar selección, herencia, diversidad y consecuencias de rasgos, no actuar como bonificación gratuita para el jugador.

Criterios verificables futuros:
1. Tras dividirse, la hija aparece separada y no se superpone de forma persistente con el progenitor.
2. Si el jugador se aleja, la hija no copia automáticamente su posición ni queda unida a él.
3. En un intervalo observable, toma decisiones propias y puede alcanzar un recurso o evitar una amenaza.
4. Dos hijas pueden mostrar diferencias conductuales derivadas de rasgos o estados distintos.
5. Pausa, guardado y recarga no duplican ni pierden miembros del linaje.
6. La interfaz permite entender qué son y por qué están cerca.

Estos criterios no autorizan todavía cambios de código en la candidata 010A. Se proponen para el bloque biológico posterior, sujeto a la puerta de aceptación y planificación vigente.

## 4. Propuesta narrativa: el recipiente que contiene un mundo

### Núcleo de la imagen

Una manzana queda encerrada en un recipiente opaco. El tiempo pasa hasta volverse inconcebible. La materia se transforma: aparecen humedad, gases, hongos, bacterias, estructuras y ciclos de descomposición. Lo que parecía un objeto simple se convierte en un mundo de procesos y relaciones.

Muchísimo después, alguien abre el recipiente y encuentra una manzana completa —o algo que parece serlo— donde la descomposición debería haber dejado otra cosa.

La pregunta no es “¿cómo se pudrió la manzana?”, sino: **¿qué ocurrió dentro del recipiente para que el final se parezca al principio? ¿La manzana volvió, fue reconstruida, nunca fue lo que creíamos o el recipiente contiene un ciclo que no comprendemos?**

### Uso como misterio, no como explicación científica literal

La analogía no describe un proceso físico conocido: en un recipiente cerrado, la descomposición no revierte espontáneamente para reconstruir una manzana intacta. La materia y la energía siguen transformándose; la imagen de retorno debe presentarse como una anomalía ficticia, una ley desconocida del universo del juego o una interpretación incompleta de quien observa.

No revelar pronto cuál de esas posibilidades es correcta. La historia puede ofrecer indicios incompatibles:
- restos que conservan patrones microscópicos imposibles;
- organismos que parecen recordar formas anteriores;
- capas de materia con edades contradictorias;
- señales o ecos que aparecen antes de su supuesto origen;
- una estructura que reproduce la forma de la manzana sin ser la misma materia.

### Tres lecturas que pueden convivir

1. **Ciclo:** el recipiente no devuelve el objeto original; contiene un ciclo de transformación cuyo resultado vuelve a adoptar una forma reconocible.
2. **Memoria:** algo conserva información de la organización anterior y puede reconstruir patrones, aunque no necesariamente los mismos átomos.
3. **Observador:** la manzana “completa” podría ser una interpretación del observador; lo que existe dentro del recipiente ha cambiado tanto que nuestras categorías ya no sirven.

Ninguna lectura queda establecida como verdad. La historia antigua que el PO encuentre debe estudiarse antes de elegir, combinar o descartar estas rutas.

## 5. Cómo conectarlo con Ecos del Cosmos

La analogía puede funcionar en varias escalas sin revelar que todo el juego ocurre literalmente dentro de una manzana:
- **Escala celular:** los primeros organismos viven entre restos y gradientes químicos de un entorno que no comprenden.
- **Escala planetaria:** las capas geológicas, océanos y atmósferas guardan rastros de ciclos anteriores.
- **Escala cósmica:** ciertas estructuras repiten patrones que parecen anteriores a las estrellas y galaxias que las contienen.
- **Misterio transversal:** el Eco podría ser una señal de memoria, una consecuencia física del ciclo o algo que el jugador interpreta erróneamente como comunicación.

El jugador debe poder descubrir pistas a través de exploración, fósiles, química, anomalías, señales y comparación de mundos. Evitar exposiciones tempranas que expliquen el misterio con un narrador omnisciente.

## 6. Preguntas que quedan abiertas para la historia antigua

Cuando el PO encuentre el documento original, se debe:
- conservarlo intacto y registrar ruta, fecha, autoría y versión;
- compararlo con esta propuesta sin reemplazar frases o conceptos originales;
- extraer ideas compatibles, contradicciones, nombres propios y reglas del mundo;
- marcar cada elemento como fuente histórica, propuesta nueva, decisión aprobada o canon;
- proponer una síntesis, pero no declarar canon sin confirmación del PO.

Preguntas creativas pendientes:
- ¿Quién encerró la manzana y por qué?
- ¿El recipiente es un objeto, un universo, una frontera o una metáfora?
- ¿El tiempo transcurre igual dentro y fuera?
- ¿La forma final es la misma manzana, una copia o una nueva vida?
- ¿Qué papel juega el Eco: causa, huella, testigo o falsa pista?
- ¿Qué descubre el jugador y qué debe permanecer sin respuesta?

## 7. Estado de aceptación y próximos pasos

- La prueba de apertura y recorrido general de 010A fue reportada como satisfactoria por el PO.
- La observación sobre microorganismos/descendientes queda registrada para análisis de diseño y código; no se corrige por inferencia.
- La propuesta del recipiente queda en estado **idea narrativa no canónica**.
- El PO aún no ha comunicado aceptación formal de 010A.
- 010B continúa bloqueada hasta esa aceptación y la revisión de alcance correspondiente.
- La auditoría global de Colmena sigue abierta: esta ficha añade una conexión y no demuestra que todos los archivos de los repositorios hayan sido leídos o reconciliados.
