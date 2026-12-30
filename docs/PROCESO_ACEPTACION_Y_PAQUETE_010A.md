# Protocolo de finalización, paquete ZIP y aceptación del PO — 010A

**Proyecto:** Ecos del Cosmos / ORIGIN 001-PROTOTYPE  
**Fecha de registro:** 2026-12-19  
**Estado:** regla de trabajo confirmada por el Product Owner. Este documento define un procedimiento obligatorio; no certifica que 010A esté terminada.

## 1. Instrucción expresa del Product Owner

El PO aclaró que la aceptación de 010A no consiste en revisar una lista de PR ni en aceptar una afirmación de ChatGPT. El orden correcto es:

1. ChatGPT debe completar el alcance de 010A y realizar una revisión interna seria de código, escenas, recursos, experiencia, integración, pruebas y riesgos.
2. ChatGPT solo puede anunciar que la versión está lista para revisión cuando tenga evidencia suficiente y no conozca bloqueadores pendientes que hagan prematura la entrega.
3. En ese momento debe preparar y entregar un **ZIP completo del juego correspondiente a una revisión exacta y trazable**.
4. Junto al ZIP debe entregar una guía de prueba concreta: qué abrir, qué recorrer, qué acciones ejecutar, qué controles probar, qué comportamiento debe observar el PO y qué incidencias/capturas debe devolver.
5. El PO probará la entrega. Si encuentra problemas, ChatGPT los corregirá y generará un nuevo paquete de prueba vinculado a otro SHA exacto.
6. Solo después de que las pruebas del PO resulten satisfactorias y el PO confirme expresamente que acepta 010A podrá iniciarse la implementación de 010B.

**No basta con que CI esté verde. No basta con que el proyecto importe. No basta con que ChatGPT considere visualmente correcta una captura aislada. No se inicia 010B por calendario, por terminar una subentrega ni por tener muchos PR abiertos.**

## 2. Dos puertas de aceptación distintas

### Puerta A — Preparación interna de ChatGPT

Antes de crear el paquete para el PO se deben cumplir y documentar estos puntos:

- **Base de código:** identificar y reconciliar los commits/ramas/PR que realmente componen la versión; comprobar que no se han omitido cambios útiles ni duplicado funcionalidades. Usar un commit SHA exacto y crear respaldo.
- **Integridad del proyecto:** abrir/importar el proyecto completo en Godot 4.7.2; comprobar escenas, scripts, autoloads, recursos, catálogos, rutas y dependencias.
- **Compilación:** no dejar errores de parseo, dependencias que fallen al cargar, advertencias críticas ignoradas ni recursos esenciales ausentes.
- **Pruebas automatizadas:** ejecutar las pruebas específicas y la batería funcional/UI; registrar comando, versión del motor, resultado y enlaces a CI. Las suites de diagnóstico no pueden convertir abortos o salidas no nulas en un éxito.
- **Recorrido funcional completo:** iniciar el juego, navegar, crear/continuar/borrar/importar/exportar partidas cuando esas funciones existan, modificar opciones, pausar/reanudar/guardar/salir y entrar/salir de las etapas cubiertas por 010A. No basta con probar scripts aislados.
- **Experiencia de entrada:** revisar teclado/ratón, mando y táctil según corresponda; foco, prompts, botón atrás, navegación y comportamiento al cambiar de dispositivo.
- **Arte e interacción:** revisar menú, ranuras, opciones, pausa, carga, HUD, transiciones, apertura, microcinemáticas y escenas representativas. Confirmar que comparten la identidad artesanal y que los estados de control se entienden.
- **Dirección visual:** materialidad de arcilla/plastilina, papel/cartón/madera y materiales orgánicos según el contexto; volumen, composición, iluminación, legibilidad y movimiento. No aplicar una limitación global de FPS para simular stop-motion; los controles/cámara deben conservar respuesta.
- **Cinemática/narrativa:** comprobar continuidad, salto, subtítulos y retorno a juego. La historia actual no se debe presentar como canon mientras no haya sido aceptada por el PO; si una parte narrativa es necesaria para cerrar la experiencia, debe presentarse como decisión pendiente y resolverse con el PO antes de declarar final esa parte.
- **Accesibilidad y escalado:** revisar resoluciones, relaciones de aspecto, tamaños de controles, contraste, áreas táctiles, opción de reducir movimiento/sonido cuando esté implementada y lectura en pantallas pequeñas.
- **Rendimiento/compatibilidad:** medir, no adivinar. Documentar FPS, memoria, CPU/GPU, tiempos de carga, temperatura/estabilidad cuando existan datos. Los resultados de CI headless no certifican el PC antiguo ni Android.
- **Revisión de regresiones:** verificar que la nueva capa visual no rompa guardados, navegación, controles, carga, simulación ni audio preexistentes.
- **Informe de límites:** enumerar honestamente lo que se probó, lo que no se pudo probar y los riesgos residuales. No describir una prueba simulada como prueba en dispositivo real.

Si algún punto esencial no se cumple, la versión todavía no está lista para presentarse como candidata final. Se continúa trabajando; no se pide al PO que actúe como depurador de una entrega incompleta.

### Puerta B — Prueba y aceptación del Product Owner

Una vez superada la Puerta A, ChatGPT entrega el ZIP y una guía. El PO ejecuta las pruebas en sus equipos disponibles y devuelve resultados. ChatGPT atiende los fallos y, si hace falta, publica otra revisión.

El estado pasa por estos términos sin confundirlos:

- **Desarrollo:** trabajo activo; no entregar como versión final.
- **Candidata interna:** ChatGPT está revisando; todavía no se entrega al PO.
- **Lista para revisión del PO:** Puerta A satisfecha; paquete y guía preparados.
- **En prueba del PO:** el usuario está ejecutando el paquete.
- **Correcciones solicitadas:** se detectaron problemas; el paquete anterior no queda aceptado.
- **Aceptada por el PO:** el usuario declara expresamente que la versión cumple.
- **010A cerrada:** la aceptación del PO, el SHA aceptado, el ZIP y el informe final quedan registrados.

Una frase de cortesía, el silencio, la descarga del ZIP o el inicio de la prueba no equivalen a aceptación.

## 3. Qué debe incluir el ZIP

El objetivo es entregar un paquete autosuficiente y verificable:

### Proyecto fuente Godot
- Carpeta completa e importable de Godot 4.7.2.
- `project.godot`, escenas, scripts, recursos, datos, fuentes, texturas, audio, shaders y addons usados.
- Estructura de carpetas y rutas intactas.
- README de apertura, versión exacta del motor y cómo ejecutar el juego.
- Avisos/licencias y atribuciones de recursos de terceros cuando corresponda.
- Manifiesto con nombre de versión, commit SHA, fecha, base, contenido y límites conocidos.
- Hash SHA-256 del ZIP para comprobar integridad.

### Build ejecutable para pruebas
Siempre que se pueda exportar y verificar de forma reproducible, incluir también una build Windows compatible con el entorno objetivo. La build y el proyecto fuente deben corresponder al mismo SHA y configuración. Si la exportación no está disponible o falla, indicarlo expresamente; no sustituir un ejecutable no probado por la promesa de que existe.

### Limpieza y procedencia
- Excluir `.git`, cachés locales de importación (`.godot`), temporales, logs personales y archivos ajenos al juego.
- No eliminar recursos fuente necesarios para importar o ejecutar.
- No incluir archivos propietarios de Spore ni assets cuya licencia/procedencia no permita redistribución.
- Generar el ZIP desde una revisión congelada, no desde un árbol de trabajo que siga cambiando.
- Verificar que el ZIP se puede listar y extraer; comprobar rutas, tamaños y hash. Si es posible, importarlo desde la carpeta extraída como una comprobación independiente.

## 4. Guía de prueba que acompaña al ZIP

La guía no será una petición vaga de “prueba el juego”. Tendrá pasos numerados, resultado esperado y datos que debe devolver el PO. Como mínimo cubrirá:

1. Abrir el proyecto en Godot 4.7.2 o ejecutar la build Windows incluida; confirmar que no aparecen errores críticos.
2. Recorrer el menú principal y probar todas las opciones visibles.
3. Crear una partida, entrar a jugar, salir y continuar; comprobar persistencia y las ranuras de guardado disponibles.
4. Abrir/cerrar pausa, cambiar opciones, guardar, reanudar y volver a menús sin perder el estado.
5. Probar navegación por teclado/ratón y, cuando el dispositivo esté disponible, mando y controles táctiles; confirmar prompts y foco.
6. Revisar carga, transiciones, cámara, cinemáticas, subtítulos y opción de saltar.
7. Examinar la identidad artística en pantalla completa y en la resolución/aspecto del dispositivo.
8. Observar fluidez, tirones, consumo perceptible, tiempos de carga, bloqueos, cierres y errores.
9. Repetir los recorridos principales después de cambiar opciones o dispositivo, para buscar regresiones.
10. Registrar incidencia con paso exacto, resultado esperado/obtenido, dispositivo, resolución, captura/vídeo si ayuda y log cuando exista.

La guía priorizará los equipos que el PO tenga disponibles, incluido el PC antiguo y el Motorola Moto G54 si puede probar en ambos. Nunca se afirmará que esos dispositivos están certificados solo porque el paquete arranque en CI.

## 5. Evidencia para declarar 010A cerrada

El informe de cierre debe enlazar:
- SHA exacto de la revisión candidata y de la revisión aceptada.
- PR/ramas que componen el contenido.
- Resultados CI y de pruebas locales, con fecha y versión de Godot.
- ZIP entregado, tamaño, SHA-256 y manifiesto.
- Guía de prueba enviada.
- Respuestas del PO, incidencias encontradas y correcciones aplicadas.
- Declaración expresa de aceptación del PO.
- Limitaciones residuales aceptadas conscientemente.

Si el PO rechaza la candidata o pide cambios, se abre otra revisión y se repite el proceso pertinente.

## 6. Bloqueo de 010B

**010B no puede comenzar como implementación hasta que se cumplan todas las condiciones siguientes:**

1. Puerta A superada y documentada.
2. ZIP y guía entregados al PO.
3. Pruebas del PO completadas y problemas esenciales corregidos.
4. El PO expresa que acepta la versión concreta de 010A.
5. El SHA aceptado y los artefactos finales quedan registrados en GitHub.

Después se prepara un relevo a 010B con la base exacta aceptada. Las ideas e investigaciones de 010B pueden documentarse antes; no se debe confundir preparación documental con empezar la implementación.

## 7. Regla de honestidad

ChatGPT debe preferir retrasar una entrega a presentar como terminada una versión incompleta. Debe reconocer explícitamente cuando no pudo ejecutar una prueba, inspeccionar una escena, escuchar audio o medir un dispositivo. Las pruebas automatizadas, la revisión estática, las capturas y los ensayos físicos son evidencias diferentes y ninguna sustituye automáticamente a las demás.

**Fuente de esta regla:** aclaración expresa del Product Owner en la conversación del 2026-12-19. Esta política complementa el plan 010A → 010B y prevalece sobre cualquier interpretación anterior que permitiera pasar a 010B al terminar simplemente los PR o subentregas.


## 8. Audio en la candidata integrada
El audio se considera validado técnicamente solo si `prueba_audio.gd` produce `Fallos: 0` y el proceso Godot termina con código 0. El código 134, timeout u otra salida no nula bloquean la Puerta A. Después aún se requiere escucha real para valorar timbre, volumen, fatiga por repetición y espacialización en PC y Android.


## 9. Evidencia automatizada de audio en la cadena 010A.6
La reconciliación PR #61 obtuvo CI #50566960442 en éxito con el test estricto de audio: `Fallos: 0`, reproductores finalizados, nodo persistente liberado y proceso Godot con código 0. Aun así, esto valida el arnés Linux/headless/Dummy, no la calidad auditiva. Siguen obligatorias las pruebas de escucha en PC/Android, la revisión de mezcla y los recorridos integrados del PO. Los avisos ObjectDB/RID restantes en pruebas no-audio deben conservarse en el informe de deuda técnica.


## 9. Evidencia reciente de CI y capturas (2026-12-20)

La CI integrada [#50570018140](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50570018140) en el head 8ca05be029abcc0e2c9a221c8e311f17ad1a24e7 pasó importación, suites dirigidas, detector, batería funcional/UI, diagnósticos detallados de recursos y audio estricto (cero fallos y código de salida 0). La revisión renderizada [#50570018124](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50570018124) subió seis capturas 1280×720: menú, opciones (dos posiciones), protocélula teclado, protocélula táctil y pausa.

Estas evidencias respaldan una revisión interna de 010A. No son una build Windows ni una prueba en el PC antiguo/Moto G54. No demuestran tacto físico, mando real, rendimiento de hardware objetivo ni calidad auditiva. Por tanto no se ha preparado ni entregado ZIP de aceptación y no se declara 010A aceptada. El siguiente paso es integrar y auditar el resto del alcance 010A, revisar las limitaciones pendientes y solo después preparar el paquete exacto y la guía para el PO.


## 10. Continuación de 010A.6.2 — evidencia y cambios (2026-12-20)

- PR #62 continúa sobre PR #61 y permanece en borrador. No se ha fusionado nada ni se ha alterado `main`.
- CI headless #50574412845 (run 258) terminó en éxito con cero fallos, cierre limpio de audio y sin diagnósticos de ObjectDB/RID al finalizar.
- CI headless #50574788522 (run 259) también terminó en éxito sobre el cambio del criterio de luminancia.
- La revisión renderizada #50574788578 (run 20) guardó las 13 marcas de la apertura y permitió inspeccionar las marcas 23/26/28 s. Sus objetos son visibles, pero el fondo oscuro y los cuerpos pequeños no alcanzaban el umbral inicial de píxeles brillantes. El registro confirma fase 3 activa, raíz visible y transición apagada; no era un fundido negro.
- El arnés se ajustó para comprobar detalle central y luminancia media, evitando rechazar por defecto escenas de espacio profundo. No se rebajó la validación a una mera comprobación de archivo existente.
- Se incorporó un fondo estelar procedural determinista de una sola malla de 900 puntos y dos brumas discretas a la fase de impacto/enfriamiento. La prueba de fases verifica el número de puntos, su tipo de malla y su persistencia en la fase 4.
- CI #50575112627 (run 262) y revisión renderizada #50575112633 (run 23) validan la nueva malla, el código de prueba y las capturas completas; los resultados deben registrarse cuando terminen.
- La Puerta A sigue abierta: falta cerrar la inspección de capturas, revisar composición final, completar el recorrido funcional interno, preparar el ZIP y la guía, y declarar los límites de las pruebas físicas que no puedo ejecutar en el PC antiguo/Moto G54.
- 010B sigue bloqueada hasta que el PO reciba y pruebe la revisión exacta y la acepte expresamente.


## 11. Estado de la puerta interna tras 010A.6.2 — 2026-12-20

- Revisión de código: `a59359ddd41358f6d0f68fb40b074c1164ed2f9e`.
- CI headless #50575463888 / run 265: success, cero fallos, importación limpia y audio con cierre normal.
- CI renderizada #50575463857 / run 26: success; menú, opciones, protocélula teclado/táctil, pausa, carga/dioramas, 13 marcas de apertura y cuatro momentos de primera división renderizados.
- Se inspeccionó el artefacto CI #17344812958; es evidencia temporal y no el paquete fuente de entrega.
- Existe guía de pruebas en `docs/GUIA_PRUEBA_PO_010A.md`.
- Sigue faltando generar, verificar y entregar el ZIP fuente completo con su manifiesto y hash SHA-256. No hay preset de exportación en `juego/export_presets.cfg`, por lo que no se afirma que exista una build Windows/Android.
- No se han ejecutado pruebas físicas en Windows, el PC con Radeon antigua ni el Moto G54. La escucha de audio real tampoco se ha hecho.
- La Puerta A no se declara cerrada hasta completar empaquetado, verificación independiente del ZIP, última revisión estática y documentación de los límites. El PO aún no ha probado ni aceptado esta versión.
- 010B permanece bloqueada hasta la prueba del PO y su aceptación expresa.


## 12. Incidencia de archivo de guía en main y restauración del árbol — 2026-12-20

Se registró una incidencia de herramienta: al crear `docs/GUIA_PRUEBA_PO_010A.md` se omitió el parámetro de rama y se usó por defecto `main`. El commit `d64ed2888461ca48440a33f68269a34f80a99e9c` añadió únicamente ese documento.

Se corrigió:
1. Copia íntegra de la guía a la rama #62.
2. Eliminación del mismo archivo de `main` en `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`, sin otros archivos afectados.
3. La rama #62 contiene la guía en el commit `1f6d0283019991dcda39054a4c5b45d5f246f99a`, posteriormente corregida en formato Markdown mediante `8004e68162ce0e9c00e990e04e0afeae646d81ee`.

El contenido actual de `main` vuelve a no incluir la guía; los dos commits de añadir y retirar permanecen en el historial. No se reescribió el historial ni se alteró código del juego en `main`. No se ejecutará ninguna otra escritura en `main` durante esta entrega.


## 13. Incidencia reportada por el PO: fases de apertura superpuestas — 2026-12-20

El PO informó que, antes de cargar cada parte de la cinemática inicial, parece comenzar a mostrarse/interponerse una escena sobre la anterior. La revisión del código de juego/scripts/vista/cinematica_inicio.gd identificó una causa concreta compatible con el síntoma: _orquestar() llama a _preparar_fase(k) con 2.5 segundos de anticipación; cada constructor añade una raíz nueva al árbol mediante add_child(), que queda visible por defecto. La raíz futura podía renderizarse durante el intervalo previo al fundido aunque la fase lógica aún no hubiera cambiado.

Corrección inicial aplicada en la rama del PR #62:
- Al terminar de preparar una raíz futura, se oculta inmediatamente si su índice no coincide con la fase activa.
- Se añadió una aserción a prueba_cinematica_fases.gd para comprobar que la fase futura queda oculta mientras se precarga.
- Commit de corrección: 1beb020ecb85a8c26a5343e1f5fdf09f92283d34.
- Commit de regresión: 70a67a40ab343529c1e67d903c6773b65561dea3.

Estado: corrección propuesta, todavía no validada por CI ni por inspección renderizada. No se declara resuelto hasta comprobar la transición entre todas las fases en capturas secuenciales y, posteriormente, en el equipo del PO. El paquete ZIP anterior no contiene esta corrección y debe considerarse obsoleto para una prueba de aceptación. No pedir al PO que evalúe la apertura usando ese ZIP como versión corregida.


## 14. Observación del PO: identidad sonora sin renovación — 2026-12-20

El PO informa que el sonido de la candidata sigue percibiéndose igual al material que había dejado Claude. La inspección del paquete confirma que el catálogo de sonidos sigue identificado como recetas de ORIGIN001-E007 y que el tema de apertura usa el archivo tema_cinematica.ogg ya existente. La CI previa comprobó el funcionamiento técnico y la liberación de reproductores con Audio Dummy; no creó una nueva identidad sonora ni evaluó timbres mediante escucha humana.

Por tanto, no se considera cumplido el objetivo de dirección sonora acordado para Ecos del Cosmos. Sigue pendiente una revisión auditiva real y una propuesta de sonido original, orgánico y contextual, evitando depender de pitidos sintéticos repetitivos o de una capa de sonidos genéricos. No se afirmará que el audio está renovado por el mero hecho de que el test técnico pase.


## 15. Cambio visible de ecosistema: fenotipos individuales de microbios — 2026-12-20

Se inició el giro de trabajo hacia contenido jugable/visible en lugar de dedicar la entrega solo a infraestructura. El parche microscópico ahora asigna a cada microbio, de forma determinista por semilla, una escala tridimensional y un pigmento propios. El renderizador aplica esa forma individual y conserva la respuesta de contracción/brillo al sobresalto. No se añadieron nodos por individuo: se mantiene MultiMesh para contener el coste de dibujo.

Archivos:
- `juego/scripts/etapas/celula/microbios.gd`: genera y expone escala/pigmento individuales con el RNG de la semilla.
- `juego/scripts/etapas/celula/escena_celula.gd`: representa la variación mediante transformaciones y colores por instancia.
- `juego/pruebas/prueba_microbios.gd`: comprueba que la misma semilla reproduce los fenotipos y que existe variación entre individuos.

Commits: `bcb2a24f06486acbd1dd61024e4fa3ca5609bf52`, `9e34904aedfb361017480d2351163353fed647d8`, `d77d1959f7cb0883a09abcb81181d24bba62db8d`.

Estado: implementación subida a la rama del PR #62; CI headless, revisión renderizada y empaquetado están en curso. No se declara validado hasta que terminen y se inspeccionen sus resultados. Es una ampliación visual acotada del ecosistema, no una etapa nueva ni una afirmación de que la evolución completa esté implementada.


## 16. Sistema joven: carriles orbitales independientes — 2026-12-20

Se corrigió la animación del sistema joven en `juego/scripts/vista/cinematica_inicio.gd`. Antes los protoplanetas se colocaban en radios iniciales distintos pero la animación contraía cada radio hasta el 80% durante la fase, haciendo que las órbitas parecieran converger. Ahora cada cuerpo conserva un semieje mayor propio, recibe excentricidad baja e inclinación deterministas por índice, y se anima sobre una órbita elíptica simplificada. Se añadieron carriles orbitales tenues como guía visual. La velocidad angular sigue diferenciada por distancia.

Commit: `42345260260dd47a806ec17600a7c42383b3a4e2`.

Alcance: mejora de legibilidad y coherencia visual de la fase de sistema joven; no constituye todavía una simulación gravitatoria N-cuerpos ni implementa la historia/lore persistente de cada planeta. Pendiente: CI, inspección de capturas y revisión en la cámara de la cinemática, especialmente separación de carriles y legibilidad en Compatibility.


## Addendum de estado — 28-dic-2026

La automatización actual genera un ZIP fuente de runtime, incorpora documentación, genera SHA-256 como archivo lateral y vuelve a importar/ejecutar el proyecto extraído. Excluye temporalmente carpetas `.gdignore`, caché, capturas y cinco MP3 sin referencia activa/licencia de grabación acreditada; todo lo excluido permanece en GitHub. No hay build ejecutable ni APK en esta entrega. La aceptación interna requiere CI, capturas renderizadas inspeccionadas y paquete extraído probado; la puerta externa requiere prueba y aceptación explícita del PO.


## Registro de ejecución — 28-dic-2026

Run `52200553840` completó con SUCCESS: importación, batería de pruebas, smoke test, cuatro familias de capturas y paquete fuente extraído/verificado. El control visual exige 50 PNG 1280×720. El paquete no contiene ejecutable Windows ni APK. La aceptación final sigue pendiente de la prueba manual del PO y de su confirmación expresa.


## Reconciliación de la bitácora — quinta consolidación (Reconstrucción 50)

La quinta consolidación conserva varias candidatas históricas con tamaños/hashes distintos (273/274 archivos). No reutilizar sus identificadores para una entrega nueva sin disponer de los bytes y comparar el manifiesto. También documenta que una prueba de división visual con hijas preposicionadas no demuestra ciclo biológico ni autonomía, y que la prueba manual del PO detectó hijas agrupadas sin propósito independiente. La revisión de 50 capturas del 28-dic confirma renderizado en CI a 1280×720 pero no rendimiento del PC antiguo/Moto G54, calidad auditiva percibida o aceptación.

La aceptación sigue siendo de dos puertas. Un paquete nuevo debe quedar vinculado a un solo SHA y sus pruebas/capturas deben corresponder al mismo árbol. 010B y el relevo a Entrada 011 no se inician antes de aceptación expresa.
