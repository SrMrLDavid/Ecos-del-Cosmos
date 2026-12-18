# Apertura cinematográfica — Big Bang → mundo → protocélula → control

**Documento:** dirección y guion técnico preliminar v0.1  
**Entrada relacionada:** ORIGIN 001 / sistema de Narrativa y cinemáticas (Entrada 008); presentación visual relacionada con 010A.5.  
**Fecha:** 2026-12-18  
**Estado:** dirección general confirmada por el PO; secuencia y guion todavía en diseño. No es canon definitivo.

## 1. Decisiones confirmadas por el PO

El PO confirmó que:
- la apertura puede comenzar con el Big Bang y recorrer la formación del universo;
- se pueden combinar principios narrativos y visuales estudiados en Spore, ARK: Survival Evolved, ARK: Survival Ascended, I Am Fish e I Am Bread;
- la cinemática debe terminar pasando **directamente al modo jugable**, como transición de película a control que el jugador experimenta en Spore;
- no debe interponerse el menú, un resumen obligatorio ni una pantalla de carga artificial entre la última imagen y el primer momento jugable;
- se mantiene la dirección artística de miniatura/stop-motion artesanal, con volumen semi-realista y estilización cartoon.

Esto aprueba una dirección, no la historia completa, diálogos, personajes, planos definitivos ni el motivo final del Eco.

## 2. Auditoría del inicio actual

### Lo que ya existe y conviene conservar

La rama de código revisada fue `claude/origin001-e010p-microbio-sensorial`, commit `568b9a265df0f1b3872f95f217d1db024fa69956`.

En `juego/scripts/vista/cinematica_inicio.gd` la secuencia actual:
- dura 40,5 segundos;
- contiene fases de universo, galaxia, sistema joven, colisión, mundo y origen celular;
- consulta `Partida.mundo()` y usa `Partida.semilla`;
- construye una protocélula cinematográfica con `Genoma.inicial(Partida.semilla)`;
- al terminar, llama a `Etapas.escena_de(Etapas.inicial())` mediante la transición y `Cargador.ir_a(..., false)`, sin pasar por el menú ni solicitar una pantalla de carga.

La escena jugable `escena_celula.gd` vuelve a usar la misma semilla, la misma partida y el entorno generado, y crea el genoma inicial con esa semilla. Por eso existe una base para una entrada coherente. **Aún no se ha comprobado que la posición, la orientación, la pose de la criatura y la cámara coincidan visualmente entre ambas escenas**; es una tarea técnica pendiente, no algo que debamos asumir.

### Por qué la versión actual no alcanza todavía el objetivo

1. La fase llamada “universo” es hoy un campo de puntos/partículas y frentes de onda; no representa aún, de manera reconocible, la expansión y evolución del universo temprano.
2. La narración presenta una “señal antigua” que cruza el cosmos antes de que exista un contexto emocional o una causa comprensible. Eso puede sentirse abstracto y distante.
3. Ocho frases distribuidas en unos 40 segundos hacen que el espectador lea explicaciones mientras intenta observar la acción.
4. El salto de escala está, pero los cambios de fase funcionan más como una sucesión de vistas que como una cadena de acontecimientos con causa y consecuencia.
5. El final muestra una célula cinematográfica y luego construye otra célula al cargar la escena jugable. Aunque comparten semilla y genoma inicial, no se ha demostrado continuidad exacta de cámara/transformación/pose.
6. Al saltar, se abre una confirmación y un resumen modal; después se ejecuta un montaje rápido. Es funcional, pero interrumpe la entrada directa que el PO acaba de confirmar.

**Decisión:** conservar la infraestructura útil (semilla, mundo, fases, audio, subtítulos, botón de saltar y cambio automático de escena), pero replantear el ritmo, la causalidad, la presentación visual y el handoff.

## 3. Concepto central recomendado

### «Todo empieza en expansión; todo continúa en una vida»

La apertura parte del origen y la evolución del universo observable, pero no se queda en panorámicas cósmicas. Cada escala lleva a la siguiente por una transformación visual:
**expansión → materia → estrellas → elementos → sistemas planetarios → mundo/hábitat → química → protocélula → jugador**.

La emoción principal no debe venir de un narrador que enumera fechas, sino de la escala, la transformación de la materia, el descubrimiento y finalmente la fragilidad de la primera vida.

La gran escala prepara la promesa del juego; la pequeña vida le da un motivo para importar. El protagonista inicial no necesita ser un héroe humano ni una especie predefinida: es el primer organismo de la línea de partida generada por la semilla.

## 4. Estructura propuesta de la secuencia

Duración de trabajo para el primer animatic: **75–100 segundos**. Es una hipótesis de ritmo que deberá recortarse o ampliarse después de probarlo; no es una duración obligatoria de producción.

| Tiempo aproximado | Movimiento | Qué debería sentir/ver el jugador | Información narrativa |
|---|---|---|---|
| 0–8 s | El universo comienza a expandirse | Una imagen que llena la pantalla y transforma la luz, sin un “objeto bomba” explotando en un espacio vacío. | El Big Bang como expansión del propio universo. |
| 8–18 s | El universo se enfría y se vuelve transparente | La luz primordial se libera; aparecen pequeñas variaciones que más tarde darán estructura. | Materia y radiación evolucionan; se sugiere el fondo cósmico de microondas como rastro observable. |
| 18–30 s | Oscuridad, primeras estrellas y galaxias | Nubes de gas colapsan, puntos de luz nacen y estructuras se agrupan. El montaje gana escala y ritmo. | La gravedad organiza materia; se encienden las primeras estrellas y se forman galaxias. |
| 30–40 s | Las estrellas transforman la materia | Interior estelar abstracto, luz, expulsión de material y polvo enriquecido. | Las generaciones estelares producen y dispersan elementos más pesados que luego participan en nuevos mundos. |
| 40–54 s | Nace el sistema de la semilla | La cámara se acerca al disco de gas y polvo de la estrella de la partida; granos se agrupan, nacen planetesimales y algunos cuerpos chocan. | El sistema planetario concreto de la partida empieza a tomar forma. |
| 54–66 s | Se revela el planeta/hábitat generado | La cámara alcanza el mundo concreto de la semilla: superficie, atmósfera, agua/hielo o entorno que corresponda. Se aprecia su carácter particular. | No mostrar una Tierra genérica si la partida generó otro mundo/hábitat. |
| 66–80 s | Descenso a la química prebiótica | Corrientes, minerales, ciclos y moléculas interactúan; algunas estructuras se concentran y forman compartimentos. | Una representación visual de modelos e hipótesis de química prebiótica; no una solución demostrada del origen de la vida. |
| 80–90/100 s | Una protocélula inicia su primera experiencia | La cámara deja de observar desde fuera y se acerca a la escala de la célula. La membrana responde a una corriente o gradiente del hábitat. | La vida inicial es frágil, local y no consciente del cosmos. |
| Últimos 2–4 s | **Entrega directa del control** | La cámara y la célula terminan en el mismo encuadre que la escena jugable; aparece una indicación breve y el jugador puede moverse. | La cinemática termina; el juego comienza sin volver a un menú. |

No todos los acontecimientos deben aparecer como escenas independientes. Se pueden encadenar por match cuts, transiciones de forma/material y una cámara que viaje de escala. Las duraciones se ajustan al ritmo del animatic.

## 5. Big Bang: tratamiento visual y científico

**[R]** El modelo del Big Bang describe un universo temprano muy caliente y denso que se expande y enfría. No describe una bomba que explota desde un centro hacia un vacío exterior. NASA y el Nobel John Mather explican que el nombre puede inducir a error: no hay un centro espacial identificado desde el que el universo se expanda. [Fuente: NASA, Q&A con John Mather](https://science.nasa.gov/mission/webb/big-bang-q-and-a/).

**[R]** No observamos directamente el Big Bang como una explosión visible. La luz más antigua que observamos directamente es el fondo cósmico de microondas, liberada cuando el universo tenía aproximadamente 380.000 años. [Fuente: NASA — Big Bang and the Evolution of the Universe](https://science.nasa.gov/astrophysics/programs/physics-of-the-cosmos/big-bang-and-the-evolution-of-the-universe/).

**Dirección visual recomendada:**
- empezar con el encuadre lleno de un estado extremadamente brillante/energético, sin un punto central rodeado de vacío;
- representar la expansión mediante cambios de escala, separación de patrones y enfriamiento, no con una bola que viaja a través de una habitación negra;
- pasar a una visualización abstracta del plasma y a un mapa/textura luminosa del fondo cósmico;
- dejar que la gravedad y las diferencias de densidad se conviertan en estructuras, filamentos, estrellas y galaxias;
- usar la imagen del “eco” como motivo de montaje/sonido musical, no como una onda acústica que viaja por el vacío ni como una señal inteligente emitida por el universo.

La secuencia puede ser espectacular y poética sin atribuir al universo un centro, intención o mensaje literal.

## 6. Formación de estrellas y planetas

La etapa de sistema joven debe tener continuidad física:
1. nube de gas y polvo que se contrae;
2. disco en rotación alrededor de una estrella naciente;
3. polvo que se pega y crece en agregados;
4. planetesimales y embriones planetarios;
5. colisiones, acreción y restos orbitales;
6. sistema estabilizado con el planeta elegido por la semilla.

NASA describe la formación planetaria a partir de discos de gas y polvo, con colisiones y acumulación progresiva de granos, guijarros, rocas y planetesimales. [Fuente: NASA — How Do Planets Form?](https://science.nasa.gov/exoplanets/how-do-planets-form/).

No se debe convertir la colisión Theia–Tierra en una regla universal. La cinematografía debe usar los datos de la partida; si la generación produjo varios cuerpos, una luna, un planeta sin luna u otro tipo de mundo, la escena debe reflejar esos datos y no forzar una historia terrestre idéntica en todas las semillas.

## 7. Del mundo a la primera vida

La secuencia no debe hacer aparecer una célula completa de forma mágica después de un destello. Debe mostrar un proceso visual condensado:
- ambiente con fuentes de energía y gradientes;
- moléculas disponibles y ciclos físico-químicos;
- concentración y compartimentalización;
- membranas o vesículas primitivas;
- sistemas protocelulares que muestran interacción con su entorno.

**[H]** Hay varias hipótesis científicas sobre los pasos que llevaron a la vida, pero no tenemos una secuencia única y completa confirmada. NASA Astrobiology presenta, por ejemplo, el mundo de ARN como una hipótesis entre distintas rutas de investigación. [Fuente: NASA Astrobiology — Ask an Astrobiologist](https://astrobiology.nasa.gov/ask-an-astrobiologist/).

La cinemática debe mostrar una ruta plausible para la partida, no afirmar que esa ruta concreta fue la historia demostrada de la Tierra. Cada detalle se marcará [R], [H], [X] o [F] en el diseño científico/narrativo.

## 8. El motivo «Ecos» sin señal mágica obligatoria

La señal que cruza galaxias en el guion actual puede dejar de ser el motor literal de la historia. Se propone conservar la idea de “eco” como lenguaje de diseño:
- repeticiones visuales de patrones y escalas;
- pulsos de luz y movimiento en la música;
- ciclos estelares, orbitarios, geológicos y químicos mostrados como fenómenos distintos;
- vibraciones, corrientes o cambios locales que una protocélula puede percibir realmente en su medio.

Una pulsación local puede ser un evento físico del hábitat o una ficción identificada [F], pero no se presentará como sonido propagándose a través del vacío. El nombre Ecos del Cosmos puede sugerir una resonancia estética entre escalas sin que un único mensaje atraviese todo el universo ni predetermine la evolución.

## 9. Entrega cinematográfica → modo jugable

Este es uno de los criterios más importantes de la apertura.

### Experiencia deseada
- La última acción de la cinemática es el primer instante de la partida.
- La célula que el jugador ve al final se convierte en la célula que controla.
- El jugador no vuelve al menú ni recibe una pantalla de carga o resumen obligatorio.
- La cámara conserva dirección, distancia, encuadre, profundidad y sensación de movimiento.
- El sonido y ambiente hacen una transición coherente del montaje a la escena jugable.
- La semilla, mundo, planeta, hábitat, genoma y posición de inicio corresponden a una misma partida.

### Contrato técnico propuesto
Crear una estructura explícita de traspaso (por ejemplo, `ContextoEntregaCinematica`) para pasar:
- semilla y datos de mundo/hábitat;
- id de escenario jugable;
- posición/orientación de la protocélula;
- genoma aplicado y escala de la criatura;
- pose/estado de animación si se puede transferir sin inconsistencias;
- posición, orientación y FOV de la cámara;
- parámetros de mezcla de audio y estado del motivo musical;
- una marca que indique que la escena destino se debe iniciar sin menú ni carga intermedia.

El sistema de transición debe cubrir la preparación de la escena destino, el traspaso de estado y la liberación de control. Si la escena destino necesita instanciar su propia criatura/cámara, se deben interpolar los valores al mismo estado para evitar que el jugador vea un reemplazo, un salto de posición o un cambio brusco de FOV.

### Lo que hace hoy el código
- `Transicion.salto()` usa un shader de pantalla completa con muestreo de pantalla en 12 pasos y separación RGB, luego invoca el cambio de escena en el pico del efecto.
- `Cargador.ir_a(ruta, false)` no abre `carga.tscn`, pero sí ejecuta un fundido global a opaco, cambia de escena y vuelve a revelar la nueva escena. Por tanto, hoy existe un traspaso automático sin pantalla de carga, pero no se ha demostrado una continuidad visual exacta.
- Como el shader de transición recorre la pantalla y consulta la textura de pantalla varias veces por píxel, debe medirse su coste; no asumir que el efecto es gratis en Compatibility/móvil.

### Alternativas de implementación
**A. Match cut de bajo coste (recomendación inicial):** precargar la escena destino o sus recursos críticos, preparar `ContextoEntregaCinematica`, mantener el mismo encuadre y usar un destello/dissolve corto de bajo coste para ocultar la reconstrucción de la criatura y cámara. Consume menos memoria que mantener dos mundos 3D completos al mismo tiempo.

**B. Dos escenas coexistiendo por unos instantes:** mantener cinemática y escena jugable simultáneamente bajo un coordinador persistente y cruzar su visibilidad/cámaras. Puede producir una continuidad más literal, pero duplica temporalmente parte de los nodos, geometrías y memoria; no es la primera opción para el hardware objetivo.

La opción A debe ser el primer prototipo. La opción B solo se justifica si las pruebas visuales demuestran que el match cut no basta.

### Skip
El botón de saltar debe llevar directamente al modo jugable usando el mismo contexto de entrega. El resumen puede quedar disponible posteriormente en un cuaderno/registro de descubrimientos, pero no debe bloquear la entrada al juego ni obligar a ver un montaje acelerado.

### Cómo encaja con el código existente
- Se conserva `Partida` como fuente de semilla y mundo.
- Se conserva `Etapas.escena_de(Etapas.inicial())` como selección de la primera escena jugable.
- Se conserva el cambio sin pantalla de carga del flujo de inicio.
- Se revisa `Transicion.salto` y el fundido del `Cargador` para usarlos como un solo traspaso visual, no como dos efectos que se superponen.
- Se elimina la duplicación visual de “célula cinematográfica” y “célula jugable” mediante estado de entrega.
- Se habilitan los controles justo cuando la escena jugable confirma que está lista.

**No declarar continuidad lograda** hasta probarla en ejecución; compartir semilla y genoma no demuestra que la cámara/pose se transfieran correctamente.

## 10. Ritmo, narrador, subtítulos y sonido

- No narrar cada acontecimiento; dejar que la imagen, la cámara, el montaje y el audio expliquen.
- Probar una versión con casi ninguna frase y otra con 2–4 intervenciones breves de narración. El PO elegirá por el animatic.
- Reservar silencios y cambios de textura sonora para que los momentos importantes tengan contraste.
- La música puede funcionar como banda sonora subjetiva durante el cosmos; no confundirla con sonido físico propagándose por el vacío.
- Al descender al hábitat, introducir sonidos propios del medio y de los procesos locales.
- Subtítulos configurables, opción de saltar, posibilidad de volver a consultar un resumen y transiciones de audio sin corte.
- El primer objetivo jugable debe aparecer como una invitación discreta y contextual, no como una ventana tutorial enorme.

## 11. Dirección artística y animación

- Universo, galaxia y planetas con sensación de diorama/maqueta volumétrica, materiales y luz que parezcan construidos, no una interfaz plana.
- Materia y polvo con movimiento de masa y partículas; estrellas y galaxias con gran escala sin exceso de ruido visual.
- Cuerpos planetarios con relieve, capas y materiales diferenciados.
- Hábitat y química con superficies y fluidos orgánicos.
- Protocélula con volumen blando, deformación, membrana, inercia y pequeños gestos; nada de una mascota que mire al espectador como personaje consciente si el diseño biológico no lo justifica.
- Timing inspirado en stop-motion: anticipación, contacto, asentamiento, pausas breves e imperfecciones sutiles.
- No reducir FPS de toda la escena ni hacer lentos los controles.

## 12. Pipeline para evitar gastar producción en una historia que no convence

1. Crear un storyboard de 10–14 viñetas con la secuencia anterior.
2. Preparar un animatic con imágenes temporales, duración de plano, música provisional y subtítulos temporales.
3. Comparar el animatic con la versión actual de 40,5 segundos.
4. Probar el handoff con modelos/escenas temporales dentro de Godot antes de modelar arte final.
5. Revisar el animatic con el PO; ajustar ritmo, emoción y cantidad de narración.
6. Crear una cinemática funcional con assets temporales y transición directa.
7. Solo después producir assets originales y cinematografía final.
8. Validar PC antiguo y Moto G54, ofrecer una opción de calidad reducida y permitir saltar.

## 13. Criterios de aceptación

- [ ] La secuencia abre con una representación atractiva y no engañosa del universo temprano.
- [ ] La evolución de cosmos a sistema planetario tiene continuidad visual y causa/efecto.
- [ ] El sistema/planeta/hábitat mostrado corresponde a la semilla de la partida.
- [ ] El tramo de química prebiótica está identificado como modelo/hipótesis cuando corresponde.
- [ ] La protocélula se percibe como una forma de vida frágil y tangible, sin humanizarla prematuramente.
- [ ] El motivo «Ecos» no se representa como un sonido viajando por el vacío ni como un mensaje cósmico literal obligatorio.
- [ ] El jugador puede saltar y llegar directamente al modo jugable.
- [ ] La última imagen y la primera imagen jugable coinciden en célula, pose, posición y cámara, o utilizan un traspaso deliberado que no se percibe como salto.
- [ ] No hay menú ni pantalla de carga entre cinemática y juego.
- [ ] Controles, subtítulos y sonido siguen funcionando después de la transición.
- [ ] Se conserva la semilla y el estado de partida.
- [ ] El jugador puede empezar a moverse inmediatamente después de la entrega.
- [ ] El ritmo y la emoción son aceptados por el PO.
- [ ] La secuencia se prueba en Godot 4.7.2 Compatibility, PC antiguo y Moto G54.

## 14. Fuentes

### Referencias cinematográficas
1. [ARK: Survival Ascended — Survivor's Story Trailer](https://www.youtube.com/watch?v=wfbSu_yOFv4) y [entrevista de creación en Xbox Wire](https://news.xbox.com/en-us/2023/12/22/creation-of-newest-story-trailer-for-ark-survival-ascended/).
2. [ARK: Survival Evolved — detrás de cámaras del tráiler PIXOMONDO](https://survivetheark.com/index.php?/forums/topic/242726-pixomondo-live-action-ark-trailer-ark-soundtrack-behind-the-scenes/).
3. [I Am Fish — página oficial de Curve Games](https://curvegames.com/our-games/i-am-fish/) y [tráiler de Bossa](https://www.youtube.com/watch?v=M280Ztm1ibg).
4. [I Am Bread — web oficial](https://iambreadgame.com/).

### Ciencia y continuidad
5. [NASA — Webb Telescope & the Big Bang](https://science.nasa.gov/mission/webb/big-bang-q-and-a/): explicación del Big Bang, expansión y límites de observación directa.
6. [NASA — Big Bang and the Evolution of the Universe](https://science.nasa.gov/astrophysics/programs/physics-of-the-cosmos/big-bang-and-the-evolution-of-the-universe/): fondo cósmico de microondas y expansión.
7. [NASA — What Were the First Stars Like?](https://science.nasa.gov/mission/webb/science-overview/science-explainers/what-were-the-first-stars-like/): estrellas primeras y época oscura.
8. [NASA — How Do Planets Form?](https://science.nasa.gov/exoplanets/how-do-planets-form/): disco protoplanetario, acreción y planetesimales.
9. [NASA Astrobiology — Ask an Astrobiologist](https://astrobiology.nasa.gov/ask-an-astrobiologist/): estado abierto de la investigación del origen de la vida y ejemplo de la hipótesis del mundo de ARN.

---
**Estado final de este documento:** el PO confirmó el arranque Big Bang y la entrega directa a gameplay como requisitos de diseño. La secuencia, duración, narrador, motivo final del Eco y guion siguen siendo propuestas v0.1 y no se consideran historia canon.