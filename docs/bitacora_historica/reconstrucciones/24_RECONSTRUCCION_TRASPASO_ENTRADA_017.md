# Reconstrucción histórica 24 — Anexo 12 — Traspaso Entrada 017

**Tipo:** reconstrucción derivada con transcripción literal del bloque fuente. La sección analítica está separada de la fuente y no modifica su contenido.
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
**Rango:** líneas 3446–3580 (rango de extracción del Registro Maestro v1.6).
**Archivo independiente declarado en el Registro:** se conserva dentro de la transcripción; su existencia independiente no se presume.

## Alcance

Registra la observación de cavidades que se rellenaban, la corrección granular y nuevas líneas de IA social, lenguaje acústico y geometría planetaria.

## Transcripción literal del bloque fuente

> La transcripción se mantiene tal como aparece en el contenedor. Se preservan nombres, fechas, controles, cifras, estados y advertencias históricas.

```text

Entrada 019 — Entidad/amenaza de Estática con presencia espacial real, audio de aproximación limitado y una primera secuencia narrativa/cinemática. Separar terror ambiental de ruido sin contexto.

Entrada 020 — Optimización, menú de opciones, volumen, accesibilidad, exportación Windows y medir tamaño real/RAM/FPS; la meta <500 MB no debe declararse lograda antes de exportar.

Hitos posteriores: arquitectura de construcción más natural, soportes físicamente representados, mejor estabilidad material, agua/huellas/nieve, simulación de fauna y evolución, biomas y sistemas procedurales más amplios, y conectividad/multijugador solo cuando la base local esté estable.

9. ARCHIVOS NUEVOS / IMPORTANTES ENTREGADOS

- `Ecos_del_Cosmos_Entrada_016.zip`: proyecto completo 016 para importar en una carpeta nueva.
- `INSTRUCCIONES_ENTRADA_016.md`: pruebas completas y controles.
- `REGISTRO_ENTRADA_016.md`: registro y limitaciones.
- `docs/BLOQUE_CONCEPTO_011_016.md`: resumen para TXT maestro.
- `data/audio_notas.json`, `data/vegetacion.json`, `data/refugios.json`, `data/suelos.json`, con actualización de recetas y tecnología.

=====================================================================
FIN DEL INFORME. PUNTO DE REANUDACIÓN: probar Entrada 016; no declarar validación hasta recibir el log/feedback de Godot del creador.
=====================================================================


---------------------------------------------------------------------
ANEXO 12. INFORME DE TRASPASO — ENTRADA 017
Archivo fuente: INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_017.txt
SHA-256 de la fuente local al consolidar: 429148206673153ed7cd6bdd6c5508a511b89b5d75a3dc1081a47193d313cecd
---------------------------------------------------------------------

ECOS DEL COSMOS — INFORME DE TRASPASO
Estado: Entrada 016 probada por el creador -> Entrada 017 preparada, pendiente de prueba
Fecha del registro: 12/10/2026
Motor: Godot 4.7.2, Windows, GL Compatibility
Equipo objetivo: AMD Radeon HD 4300/4500, aproximadamente 2 GB RAM
Idioma: español (Colombia)

====================================================================
1. PRINCIPIO DE VERACIDAD
====================================================================
El creador compartió una consola de Entrada 016 donde cargan audio procedural, industria, cuaderno, supervivencia, Ecos 3D, vista fantasma, recolección, refugios y derrumbes. Confirmó que, por ahora, las funciones probadas funcionan correctamente. Esta validación cubre los comportamientos que probó, no todas las combinaciones ni el rendimiento universal.

Entrada 017 se armó con revisión estática. En este entorno no hay binario de Godot ni gdlint. El ZIP y los JSON pueden verificarse, pero no afirmar que la versión ya pasó el parser de Godot o una ejecución real. El creador debe probarla y enviar el log si aparece un error.

No sobrescribir la base 2D original. Probar cada ZIP en una carpeta separada. Guardados por entrada con migración de copia, no escritura sobre archivos fuente.

====================================================================
2. ENTRADA 016: OBSERVACIONES DE PRUEBA
====================================================================
- Nueve módulos reportados como cargados: audio_notas, industria, cuaderno, ciclo_supervivencia, ecos_3d, fantasma_construccion, recoleccion, refugios y derrumbes.
- Los perfiles de audio por planeta tienen parámetros diferentes en el registro: Oryos (98.0 Hz, 58 BPM, océano/viento), Iriion (110 Hz, 50 BPM, hielo/cristal), Velos (82.4 Hz, 72 BPM, drone tóxico), Zarion (87.3 Hz, 66 BPM, desierto), Oryeth (104.8 Hz, 62 BPM, bosque luminoso). Parámetros configuran diferencias, aunque la mezcla debe seguir evaluándose al oído.
- Se escanearon vetas, se otorgó RP por descubrimientos, se recolectaron recursos naturales y se vincularon Ecos, incluyendo Sylvo, Luminar, Dunar y Cinder.
- Se exploraron los cinco planetas. Iriion, Velos y Zarion se registraron sin una atmósfera respirable. El porcentaje 0.0% de O2 en la línea de CICLO es la composición atmosférica, no la cantidad de oxígeno almacenado en la barra del jugador.

====================================================================
3. PROBLEMA PRINCIPAL: CAVIDADES QUE SE RELLENAN
====================================================================
El creador observó que los bloques caían y parecía que podía minar la misma celda repetidamente, como si los bloques se duplicaran o nunca desaparecieran. En el log se repite la coordenada (5,13,27) con suelo orgánico, además de otras celdas cercanas.

Causa probable localizada en el código: el módulo granular permitía que cualquier bloque con flujo > 0 se moviese verticalmente aunque no estuviera marcado como suelto. Suelo orgánico y ciertos sedimentos tenían flujo pequeño; podían descender al hueco y ocupar la celda recién excavada. En materiales sueltos el movimiento es intencional, pero no debe ocurrir en todo suelo cohesivo.

Corrección en Entrada 017:
- Solo materiales definidos con `suelto: true` en data/suelos.json participan en flujo granular.
- Máximo 5 movimientos por paso y 18 por evento de excavación.
- Mensaje de aviso si el suelo suelto se desplaza y puede rellenar cavidades, para diferenciarlo de duplicación.
- Se evita el exceso de registros de estabilidad al reconstruir la malla varias veces.
- Examinar una celda AIRE responde que es una cavidad en vez de mostrar "Bloque desconocido".

Nota de diseño: en arena, grava, ceniza, nieve, lodo u otros suelos sueltos, el hueco puede volver a rellenarse porque son bloques reales que se desplazan desde celdas vecinas. Los soportes convencionales no fijan estos materiales según las reglas del juego. Más adelante se puede diseñar una pala, inclinación/talud, excavación por etapas, drenaje o contención, pero no cambiar la regla sin una mecánica y pruebas claras.

====================================================================
4. QUÉ PROBAR EN ENTRADA 017
====================================================================
1. Extraer ZIP en carpeta nueva, importar project.godot y abrir res://scenes/prueba_mineria_3d.tscn con F6.
2. En Oryos, excavar cubierta biológica y suelo orgánico varias veces en un mismo sitio. La cavidad cohesiva debe permanecer abierta salvo un derrumbe controlado por la regla de techo.
3. Examinar el hueco con E; no debe aparecer "Bloque desconocido" por apuntar a aire.
4. En arena/grava, observar flujo limitado y el aviso explicativo.
5. Comprobar que el contador de bloques extraídos aumenta cuando se extrae un bloque sólido real.
6. Probar escáner, recolección, vínculo con Ecos, construcción, cambio planetario y guardado/carga.
7. Si hay error, mandar el primer error rojo completo con su archivo y línea. No borrar guardados para solucionar sin hacer copia.

Archivos de guardado de Entrada 017:
- user://ecos_del_cosmos_excavacion_entrada017.json
- user://ecos_del_cosmos_progreso_entrada017.json
Puede leer una copia de Entrada 016 o 015 si no existe una partida 017; los archivos de origen no se modifican.

====================================================================
5. IDEAS NUEVAS QUE DEBEN QUEDAR REGISTRADAS, NO IMPLEMENTADAS AÚN
====================================================================
A. Criaturas que pueden ser aliadas, neutrales o hostiles:
- No dividir todos los organismos en enemigos irreconciliables y aliados fáciles.
- Relación según especie, temperamento, confianza, miedo, curiosidad, hambre, estrés, territorio, recuerdos limitados de acciones del jugador, señales y contexto.
- No prometer "conciencia real": diseñar conductas observables, percepción, necesidades, estados y planes limitados que se sientan coherentes.
- Algunas especies podrán llegar a tolerar o aceptar al jugador; otras huirán, defenderán el territorio o seguirán siendo hostiles.

B. Lenguaje acústico original:
- El sonido debe tener semántica biológica y social: timbre, ritmo, intervalos, duración, intensidad, distancia, contexto y firma individual.
- El jugador observa, registra, aprende, imita o responde a señales. Una señal incorrecta puede asustar, atraer depredadores o interpretarse como reto.
- Señales de audio se combinan con postura, movimiento y bioluminiscencia. Debe haber opciones visuales/subtítulos para accesibilidad.
- No copiar literalmente interfaces de emotes, melodías ni secuencias de obras ajenas.

C. NPC autónomos por niveles:
1. Reacciones básicas, hambre, huida y descanso.
2. Relaciones sociales y memoria limitada.
3. Recolección, transporte y herramientas.
4. Minería/construcción que comprueba materiales y estabilidad.
5. Comunidades con tareas y planificación, más adelante.
La actividad detallada se concentra cerca del jugador; lejos de él se conserva un estado resumido por razones de CPU/RAM.

D. Geometría planetaria variable:
- Algunos planetas cúbicos/vóxel; otros facetados low-poly, suaves, orgánicos, cristalinos o 2.5D.
- Separar los datos de terreno y material del método de renderizado. Probar terreno suave por chunks antes de sustituir la malla actual.
- La dirección artística combina nostalgia retro, cute, neón/bioluminiscencia, liminal, Dreamcore/Weirdcore, onirismo, realismo mágico, surrealismo y ambientes inquietantes con identidad propia.

====================================================================
6. ROADMAP RECOMENDADO
====================================================================
Entrada 017 — Validar corrección de excavación y diagnóstico de geología.
Entrada 018 — Prototipo pequeño de superficie no cúbica por chunks, medido en el equipo objetivo; no reemplazar la base hasta validar.
Entrada 019 — Primer organismo hostil con estados y señales de advertencia; luego una interacción de confianza/amenaza y lenguaje acústico pequeño.
Entrada 020 — Rendimiento, medición de FPS/RAM, accesibilidad de audio, opciones de presentación y pruebas multi-planeta.
Después: NPC que usan herramientas, minería autónoma, estructura/derrumbes más profundos, construcción avanzada, colonias y sistemas de universo. No ampliar NPC mineros hasta que el bucle de excavación, recursos y terreno sea fiable.

Prealfa/alfa/beta no dependen del número de entrada. Entrada 100 es un número de registro, no una certificación de versión. Se planteará prealfa cuando exista un bucle pequeño pero integrado y jugable; alfa cuando pueda jugarse de principio a fin una versión básica; beta cuando las funciones centrales estén mayormente implementadas y el trabajo se centre en balance, corrección y compatibilidad.

====================================================================
7. REGLAS QUE SE DEBEN CONSERVAR
====================================================================
- Mantener la base 2D funcional.
- Entregar scripts y ZIP completos, no parches sueltos para que el principiante reemplace muchas líneas a mano.
- Marcar como validado solo lo que el creador probó en Godot.
- Guardados separados por entrada y migración por copia.
- Diseñar para el equipo modesto por límites, chunks, reutilización y medición, no prometer rendimiento sin prueba.
- Conservar la identidad original: Ecos, frecuencias, biología, Estática, ciencia, misterio, mundo retro-onírico y geometría visual diversa.


---------------------------------------------------------------------
ANEXO 13. INFORME DE TRASPASO — ENTRADA 018, 14-10-2026
Archivo fuente: INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_018_14-10-2026.txt
```

## Lectura y reconciliación

El informe presenta Entrada 017 como preparada y pendiente de prueba, después de que el creador reportara la Entrada 016. El problema central era que materiales no marcados como sueltos podían desplazarse por tener flujo positivo, rellenando celdas excavadas y pareciendo duplicación. La corrección limita el flujo a materiales con `suelto: true`, impone topes y mejora el mensaje al examinar cavidades.

El anexo preserva ideas que expresamente no estaban implementadas: criaturas con relaciones graduales (aliadas, neutrales u hostiles), comunicación acústica con semántica, NPC autónomos por niveles y geometría planetaria diversa. También establece una regla importante de simulación: detalle cerca del jugador y estado resumido a distancia.

### Ideas y límites
- No atribuir conciencia real a NPC; diseñar conductas observables, necesidades, memoria limitada y planes acotados.
- El lenguaje acústico debe ser original, contextual y accesible también mediante señales visuales/subtítulos.
- Los planetas pueden usar geometrías distintas, manteniendo separados los datos geológicos del método de renderizado.
- El roadmap 017–020 es una propuesta de ese corte, no una secuencia automáticamente vigente.
- La prealfa depende de un bucle jugable integrado, no del número de Entrada.

### Reconciliación posterior
El informe 018 posterior afirma pruebas básicas satisfactorias de túneles, flujo de arena/grava, balizas y agotamiento de vetas, pero deja el crujido sin confirmar auditivamente. Por ello 017 debe leerse como causa/corrección propuesta y 018 como un corte posterior de pruebas reportadas.

## Procedencia y límites

El texto anterior se extrajo del rango indicado del Registro Maestro v1.6. Los hashes que aparecen en el propio anexo son metadatos declarados por aquel documento; no certifican por sí solos que los archivos independientes originales hayan sido recuperados ni se han recalculado aquí. Las afirmaciones de prueba reflejan el reporte histórico del creador y no una ejecución independiente del motor. Las propuestas se conservan como propuestas y no se elevan automáticamente a decisiones vigentes.
