# Reconstrucción histórica 26 — Anexo 14 — Arquitectura modular, ruta jugable y relación con C.I.S.P.P.H.

**Tipo:** reconstrucción derivada con transcripción literal del bloque fuente. La sección analítica está separada de la fuente y no modifica su contenido.
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
**Rango:** líneas 3646–3795 (rango de extracción del Registro Maestro v1.6).
**Archivo independiente declarado en el Registro:** se conserva dentro de la transcripción; su existencia independiente no se presume.

## Alcance

Plan de arquitectura modular, primer bucle jugable, pasada visual, audio, portado gradual del HTML, separación académica y plan de hitos.

## Transcripción literal del bloque fuente

> La transcripción se mantiene tal como aparece en el contenedor. Se preservan nombres, fechas, controles, cifras, estados y advertencias históricas.

```text


---------------------------------------------------------------------
ANEXO 14. ARQUITECTURA MODULAR, RUTA JUGABLE Y RELACIÓN CON C.I.S.P.P.H.
Archivo fuente: Ecos_del_Cosmos_Arquitectura_Modular_Ruta_Jugable_y_CISPPH_14-10-2026.txt
SHA-256 de la fuente local al consolidar: 92d118a98e2acc17b0eee7fa0260a9bc683459dbd47ed8882e7c4774b5886e88
---------------------------------------------------------------------

ECOS DEL COSMOS — INFORME DE DECISIONES Y PLAN DE TRABAJO
Versión: 1.0 · Fecha: 14/10/2026
Motor: Godot 4.7.2 · Windows · Compatibility · equipo de referencia AMD Radeon HD 4300/4500

1. RESPUESTAS DIRECTAS

¿Conviene un solo script para todo el juego?
No. Un script principal puede coordinar una escena, pero no debería contener todas las reglas. El anfitrión de la excavación ya es grande y conviene reducir responsabilidades gradualmente. Los módulos existentes son un paso correcto, aunque hay que vigilar que no dependan excesivamente entre sí. No se debe rehacer todo de una sola vez.

¿Hay que crear manualmente cientos de nodos de la lista?
No. La lista enviada es un árbol de clases/tipos de Godot, no un diseño de escena obligatorio. Solo se crean nodos que cumplan una función concreta. Las próximas escenas pueden entregarse completas con sus nodos y scripts en el proyecto. De momento, la tarea manual es abrir el ZIP en una carpeta nueva, probarlo y compartir el resultado.

¿Se puede meter todo el código del HTML en Godot de golpe?
Técnicamente se puede intentar reescribir grandes cantidades, pero no es una estrategia segura ni recomendable. HTML/Canvas, los eventos del navegador y localStorage no son escenas ni nodos Godot. Cada sistema se debe auditar, traducir y probar por separado. Es posible portar gradualmente prácticamente toda la visión que tenga sentido para el alcance y el hardware, pero no declararla toda integrada en una sola entrega.

¿Se pueden crear texturas y modelos?
Sí, y ahora es una prioridad razonable porque la lectura de los bloques está perjudicada. La siguiente actualización visual debería tocar una zona pequeña primero: materiales rugosos, iluminación corregida, colores y patrones distinguibles y bordes discretos. Después se crea un atlas pequeño de texturas, un Eco reconocible y unas pocas piezas de construcción estilizadas. No se debe modelar un catálogo enorme antes de tener una paleta aprobada.

¿Ecos del Cosmos puede ser también C.I.S.P.P.H. para la universidad?
Solo si el profesor acepta explícitamente ese encaje. El contexto compartido define C.I.S.P.P.H. como control de ingreso y salida vehicular de una propiedad horizontal. El juego completo de ciencia ficción no sustituye automáticamente los requisitos, análisis, BPMN, UML, UI/UX, pruebas y presentación de ese sistema. Se puede reutilizar el método de trabajo y, si el docente lo aprueba, diseñar una estación de acceso como mecánica demostrativa; conviene conservar los alcances diferenciados hasta recibir esa aprobación.

2. ARQUITECTURA RECOMENDADA

La organización debe separar escenas de sistemas, y reglas de datos y presentación. Propuesta de alto nivel:

- scenes/main/: entrada del juego y coordinación de modos.
- scenes/space/: nave y navegación espacial 2D.
- scenes/planet_2d/: superficie 2D principal.
- scenes/planet_3d/: planeta 3D experimental.
- scenes/mining/: excavación y construcción 3D experimental.
- scenes/entities/: jugador, Eco, depósito, recurso y pieza de construcción.
- scenes/ui/: HUD, cuaderno, fabricación, ayuda y pausa.
- scripts/core/: señales, estado general y coordinación.
- scripts/world/: generación, perfiles planetarios y datos del terreno.
- scripts/player/: movimiento, cámara e interacción.
- scripts/mining/: minería, malla, suelo granular y derrumbes.
- scripts/building/: vista previa, evaluación de colocación, piezas y soporte.
- scripts/ecos/: conducta y resonancia.
- scripts/audio/: música procedural y efectos de aviso.
- scripts/survival/: oxígeno, energía, salud, ciclo y refugios.
- scripts/progression/: investigación, recetas y tecnologías.
- scripts/persistence/: carga y guardado con versiones/migración.
- data/: JSON para materiales, especies, audio, recetas y tecnologías.
- assets/: texturas, atlas, modelos, sonidos e iconos.
- prototypes/: experimentos que no reemplazan el juego principal.

Principios:
1. No crear un script por cada nodo; crear módulos por responsabilidad coherente.
2. Un solo lugar decide si una construcción es válida; la vista fantasma y la colocación real llaman a la misma evaluación.
3. Mantener perfiles geológicos separados de la malla visual.
4. Usar señales para comunicar eventos como recurso recogido, descubrimiento, Eco vinculado o colapso.
5. Guardados 2D y 3D independientes hasta probar un esquema compartido.
6. Modularizar paso a paso y ejecutar pruebas de regresión tras cada extracción de funciones.

3. PRIMER BUCLE JUGABLE PROPUESTO

El primer objetivo no es contener cada función de la visión completa. Es terminar una experiencia pequeña que se pueda jugar desde el inicio hasta un objetivo:

1. Aparecer en Oryos con ayuda mínima en pantalla.
2. Caminar/explorar y recoger piedra, fibra y ramas.
3. Utilizar F para localizar una veta; la baliza debe indicar qué hay debajo.
4. Excavar un pequeño túnel, con diferencias claras entre tierra, roca cohesiva y arena/grava.
5. Examinar un Eco, escuchar/observar su patrón y responder con C + notas para crear un vínculo básico.
6. Utilizar materiales para fabricar una herramienta u objeto simple y construir un refugio de bajo nivel.
7. Mostrar de forma legible la necesidad de oxígeno/energía cuando aplique.
8. Guardar y salir; al volver, confirmar terreno, inventario, construcción y descubrimientos.
9. Alcanzar una meta clara: estudiar el Resonador, vincular un Eco y registrar el descubrimiento. Después, se puede continuar explorando.

Recortar al principio: evolución genética compleja, grandes árboles científicos, varias civilizaciones, NPC mineros autónomos, multijugador, cataclismos, terraformación y simulación geológica avanzada. Son metas de largo plazo.

4. PASADA VISUAL PARA LOS BLOQUES

Síntomas registrados: suelo subterráneo demasiado oscuro; reflejo/brillo impropio en roca y tierra; tipos de bloque difíciles de distinguir; falta de borde.

Orden de corrección recomendado:
1. Material: para tierra y roca corriente, roughness alta, metallic en 0, clearcoat desactivado y especular bajo.
2. Iluminación: revisar ambiente y luz principal antes de aumentar artificialmente todos los albedos; no acumular luces con sombras en el hardware antiguo.
3. Identidad por capa: albedo, patrón y tono diferenciados para cubierta biológica, suelo orgánico, sedimento, arena/grava, roca común, roca profunda y roca geotérmica.
4. Bordes: probar colores de cara/normal, contorno ligero o líneas únicamente en bordes expuestos. Evitar miles de nodos de borde por bloque.
5. Vetas: patrón mineral visible, contraste controlado y emisión reservada para recursos especiales.
6. Atlas: crear primero un atlas pixel-art pequeño y consistente; validar contraste in-game antes de aumentar su tamaño.
7. Modelos: comenzar con un Eco y unas pocas piezas de refugio/herramienta low-poly o estilizadas.
8. Probar a resolución real en la AMD Radeon HD 4300/4500; medir FPS con las luces, partículas y contornos activos.

El aspecto cúbico puede mantenerse como identidad de ciertos mundos, pero no debe ser el único tratamiento del universo. El terreno suavizado o low-poly debe probarse como escena separada y no mezclarse con el cambio visual inicial.

5. AUDIO DE CRUJIDO Y LAG

Entrada 018 tuvo un resultado positivo general según el creador, pero no quedó claro si se oyó el crujido previo a un derrumbe. No concluir que el origen sea el FPS sin medirlo.

Repetición controlada: usar F12, probar en una zona con pocos efectos, observar los FPS y confirmar si la señal de advertencia aparece en texto/log antes del colapso. Si el mensaje lógico sucede pero el sonido no se escucha, separar el efecto de aviso de la mezcla musical procedural: disparar un sonido corto pre-cargado con un reproductor independiente y añadir aviso visual. Así se podrá distinguir un problema de mezcla/búfer de un problema de lógica del derrumbe.

6. PORTABILIDAD DEL HTML A GODOT

No importar todo de una vez. Preparar una tabla con columnas: función del HTML, estado real, equivalente de Godot, dependencias, prioridad y prueba de aceptación.

Orden recomendado:
A. Datos base comunes: planeta/semilla, materiales, recursos, inventario, registro de descubrimientos y guardado.
B. Bucle de explorar → recolectar → escanear → descubrir → registrar → guardar.
C. Ecos: patrones sonoros, respuesta, vínculo y catálogo.
D. Fabricación y herramientas básicas.
E. Refugio/supervivencia/Estática.
F. Más biomas y especies tras verificar rendimiento.
G. Evolución compleja, IA social avanzada, cataclismos, civilizaciones y multijugador solamente cuando la base lo permita.

La base 2D funcional debe seguir intacta. La escena 3D no se debe declarar como reemplazo del juego 2D hasta que se acuerde una arquitectura y se valide un recorrido completo.

7. C.I.S.P.P.H. Y LA ENTREGA UNIVERSITARIA

El archivo de contexto de C.I.S.P.P.H. indica que la prioridad formal es demostrar Ingeniería de Software alrededor del control de ingreso/salida vehicular en parqueaderos de una propiedad horizontal. La fecha objetivo registrada es 21/11/2026. No se deben dar por aprobadas funciones que siguen en investigación (por ejemplo, LPR, tarifas, reglas VIS/VIP/NoVIP o barreras físicas).

Recomendación segura:
- Seguir construyendo entregables del curso por su alcance validado: cliente/problema, requisitos, historias, criterios, BPMN, UML, modelo de datos, UI/UX, backlog, pruebas y documentación.
- Mantener un prototipo académico C.I.S.P.P.H. enfocado en su escenario realista.
- Solo si el profesor confirma que un videojuego/simulador es aceptable como formato, integrar una estación de acceso vehicular como escena o actividad dentro de Ecos del Cosmos. En la presentación, separar qué parte satisface C.I.S.P.P.H. y qué parte pertenece al juego.
- No vender el universo imaginario como sustituto de evidencias, requisitos ni validación docente.

8. PLAN INMEDIATO DE LAS PRÓXIMAS ENTRADAS

Hito 019 — Legibilidad de terreno y materiales (propuesta prioritaria): material rugoso, iluminación, color/patrón por capa y borde ligero; una sola región y medición.
Hito 020 — Bucle jugable mínimo: un objetivo, recolección, baliza, excavación, interacción con un Eco, fabricación/refugio básico, guardado/carga.
Hito 021 — Modularización focalizada: extraer un sistema del script anfitrión y probar regresión; comenzar por visualización/materiales o persistencia solo cuando esté claro el límite.
Hito 022 — Auditoría de funciones HTML: mapa de capacidades, dependencias, pruebas y prioridades.
Futuro separado — prueba low-poly/suave por chunks; no reemplaza automáticamente Entrada 018 ni la escena actual.
Futuro — conducta social, lenguaje sonoro con significado, ecosistemas complejos y otras metas de largo plazo.

El número de entrada es un identificador de registro, no una categoría de versión. El objetivo cercano es una experiencia pequeña pero completa; no declarar prealfa hasta que el bucle jugable esté integrado, pueda completarse y tenga guardado, interfaz legible y pruebas básicas de rendimiento.


======================================================================
CIERRE ACTUAL DEL DOCUMENTO MAESTRO — VERSIÓN 1.6
REGISTRO CRONOLÓGICO HASTA ENTRADA 023 + CONFIRMACIÓN DEL CREADOR + PLAN POSTERIOR + FUENTES ÍNTEGRAS
======================================================================

CONTROL DE CONSERVACIÓN DOCUMENTAL
- Archivo fuente de bitácora anterior conservado sin alterar: REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt
- SHA-256 de la versión fuente anterior: ef7785f7d0350763b390dab14630d1a46bec900d4f92f2c7fcd0259bed4237ad
- Actualización: encabezado, guía de lectura e índice actualizados; contenido histórico previo conservado en el cuerpo; secciones 50–55 añadidas para el estado vigente y la continuidad; sección 56 reproduce fuentes conceptuales y técnicas complementarias íntegramente.
- No se ha reemplazado ni borrado el archivo maestro de origen. El archivo nuevo es una copia consolidada distinta, lista para comparación.
- Los anexos incluyen estados históricos; se deben leer junto con la cronología y las marcas de validación, no como si todos sus pendientes siguieran abiertos.
- Las referencias académicas y datos propios de C.I.S.P.P.H. siguen perteneciendo a su documentación separada; este documento conserva únicamente el contexto necesario para mantener los dos proyectos diferenciados.
```

## Lectura y reconciliación

El anexo recomienda una arquitectura modular por responsabilidades, no un script monolítico ni cientos de nodos manuales. La estructura separa escenas (espacio, superficie 2D, planeta 3D, minería, entidades e interfaz), scripts por dominios (mundo, jugador, minería, construcción, Ecos, audio, supervivencia, progresión y persistencia), datos JSON, assets y prototipos.

El primer bucle jugable es deliberadamente pequeño: aparecer en Oryos, recoger materiales, localizar veta, excavar, interactuar con un Eco, fabricar/construir, gestionar oxígeno/energía y confirmar persistencia. El documento recomienda aplazar evolución compleja, civilizaciones, NPC mineros, multijugador, cataclismos y terraformación hasta que el recorrido básico sea fiable.

La pasada visual prioriza materiales rugosos, iluminación, identidad por estrato, bordes discretos, vetas y un atlas pequeño, con medición real en la Radeon de referencia. Para el audio de derrumbes propone una prueba controlada y separar un SFX corto pre-cargado si el aviso lógico existe pero no se oye.

### Separación C.I.S.P.P.H.
C.I.S.P.P.H. se describe como proyecto académico de control vehicular en propiedad horizontal. El documento insiste en que sus requisitos, BPMN, UML, UI/UX, backlog, pruebas y entrega universitaria no se sustituyen por el videojuego. Cualquier integración como simulador o estación de acceso requeriría aprobación expresa del profesor. Este principio se mantiene: C.I.S.P.P.H. permanece separado de Ecos del Cosmos.

### Estado de la hoja de ruta
Los hitos 019–022 son propuestas históricas del 14-10-2026, no órdenes vigentes ni prueba de que estén pendientes hoy. Deben cotejarse con entradas posteriores, auditorías y decisiones del PO. El número de Entrada es identificador de registro, no una etiqueta de madurez.

## Procedencia y límites

El texto anterior se extrajo del rango indicado del Registro Maestro v1.6. Los hashes que aparecen en el propio anexo son metadatos declarados por aquel documento; no certifican por sí solos que los archivos independientes originales hayan sido recuperados ni se han recalculado aquí. Las afirmaciones de prueba reflejan el reporte histórico del creador y no una ejecución independiente del motor. Las propuestas se conservan como propuestas y no se elevan automáticamente a decisiones vigentes.
