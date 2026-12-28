<!-- Snapshot histórico de auditoría/diseño. Fuente exacta: docs/auditorias/REVISION_PR20_AUDIO_Y_PR31_MICROBIOS_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: a1963758ef5d24c5e553e901c2a7c3ab19ee13c8. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Revisión histórica PR #20 (audio) y PR #31 (microbios sensoriales)

**Fecha:** 2026-12-21  
**Alcance:** metadatos, bases/heads, archivos modificados, discusión, código principal, catálogos y pruebas de PR #20 y #31.  
**Método:** inspección estática del contenido de GitHub y de comentarios existentes; no se ejecutó Godot en esta revisión.

## 1. Estado y relación

### PR #20 — ORIGIN001-E007: Audio (Build #8)
- Estado: abierto, borrador, no fusionado.
- Base: `claude/origin001-e006a`, SHA `3dedd146094df40c3a5a08839ae4447b296f7c62`.
- Head: `claude/origin001-e007`, SHA `eb48d84524bc298629500860aaa34b130db6bf61`.
- 4 commits, 24 archivos.
- La descripción dice expresamente que las pruebas fueron headless con audio Dummy y que ninguna persona había escuchado el resultado. También declara pendiente el volumen real en Moto G54, el rendimiento en teléfono y la revisión auditiva del PO.
- No había comentarios de PR registrados en la consulta actual.

### PR #31 — ORIGIN001-E010p: microbio sensorial acotado
- Estado: abierto, borrador, no fusionado.
- Base: `claude/origin001-e007`, exactamente el head de PR #20, SHA `eb48d84524bc298629500860aaa34b130db6bf61`.
- Head: `claude/origin001-e010p-microbio-sensorial`, SHA `568b9a265df0f1b3872f95f217d1db024fa69956`.
- 2 commits, 12 archivos.
- La descripción registra autorización del PO del 2026-12-16 para esta ampliación pequeña y acotada. La autorización del alcance no equivale a aceptación del resultado ni a autorización de fusionar.

PR #31 es hija directa de #20. Debe evaluarse como ampliación del prototipo E007, no como una implementación aislada sobre main.

## 2. PR #20: alcance real del audio

Los archivos introducen un sistema de síntesis procedural:
- `Sintesis` genera muestras numéricas para efectos y ambientes a partir de recetas JSON; separa el cálculo de nodos y servidor de audio.
- `Sonido` centraliza buses, voces, efectos, ambientes, música, atenuación y silencio en segundo plano.
- `Ajustes` conserva niveles General/Música/Ambiente/Efectos y delega la gestión de buses a `Sonido`.
- `sonidos.json` contiene recetas de tonos/ruido y ambientes para hábitats, más referencias a archivos OGG de música/sting.
- `exportar_audio.gd` exporta WAV de efectos y ambientes para que el PO pueda escucharlos fuera del juego.
- La prueba `prueba_audio.gd` mide propiedades numéricas (pico, RMS, media, continuidad de bucles, determinismo, existencia de buses, voces, rebote, cambios de ambiente y persistencia de ajustes). Su propia cabecera dice que usa Dummy y que no sustituye la escucha humana.

### Hallazgo de calidad/aceptación

Las métricas de forma de onda y la prueba Dummy no determinan si los sonidos son agradables, naturales, variados, orgánicos o cansinos. Las recetas incluyen tonos senoidales/triangulares/cuadrados y barridos; son síntesis funcionales de prototipo, no una biblioteca sonora aprobada. El catálogo y su nota declaran explícitamente que los valores siguen sin oírse y requieren el oído del PO.

La herramienta de exportación es una ruta de revisión, no evidencia de que se haya realizado esa escucha. No se halló en PR #20 una confirmación de escucha/aprobación. Esto coincide con la necesidad de mantener la identidad sonora final pendiente y evitar declarar como terminado el audio por tener pruebas numéricas correctas.

### Relación con el problema posterior de cierre

PR #20 introduce la infraestructura de sonido y precarga. El diagnóstico posterior de PR #54 y la defensa de PR #61 ya están documentados en §14.68 y en `RECONCILIACION_CAUSA_CIERRE_AUDIO_PR54_PR61_2026-12-21.md`. No debe atribuirse a la calidad de las recetas la causa del aborto 134: el diagnóstico posterior identifica el ciclo de vida de tareas WorkerThreadPool/llamadas repetidas de preparación como el problema relevante. La corrección de cierre tampoco resuelve la aceptación auditiva.

## 3. PR #31: alcance y arquitectura del microbio

Archivos funcionales principales:
- `juego/scripts/etapas/celula/microbios.gd`: clase `RefCounted` de lógica pura, sin nodos ni archivos.
- `juego/datos/microbios.json`: parámetros del sistema.
- `juego/scripts/etapas/celula/sim_celula.gd`: crea el sistema desde el catálogo y semilla, y llama a `microbios.paso()` desde el paso de simulación.
- `juego/scripts/etapas/celula/escena_celula.gd`: dibuja los individuos mediante un `MultiMeshInstance3D` y actualiza escala/color según excitación.
- `juego/pruebas/prueba_microbios.gd`: prueba cantidad, semillas, reacción al frente, estados, alejamiento, permanencia en el parche, integración y coste aproximado.
- `docs/ARQUITECTURA.md`: registra el alcance y las concesiones científicas.

### Comportamiento documentado

- 3–8 individuos por parche, creados de forma reproducible desde la semilla.
- Autómata: DERIVA → SOBRESALTO (~0,4 s) → ALEJAMIENTO (~2 s) → DERIVA.
- Reaccionan una vez por pulso al pasar el frente por su posición, con ancho de detección individual.
- No comen, no se reproducen, no atacan, no persiguen y no guardan estado propio.
- La mecanosensibilidad microbiana se marca [R]. Localizar el origen de la onda y alejarse deliberadamente se marca [X], simplificación jugable.

### Revisión y respuesta registrada

El comentario de revisión de ChatGPT del 2026-12-17 identificó seis puntos:
1. La descripción decía que DERIVA seguía la corriente, pero el código no aplicaba `flujo_actual`.
2. El paso variable ligado a `delta` hacía que la trayectoria dependiera de la secuencia de cuadros.
3. La detección puntual podía saltarse el frente con un delta grande.
4. Había que revisar los límites periódicos y el vector de alejamiento.
5. `velocidad_pulso` se recibía pero no se usaba.
6. La legibilidad en movimiento y teléfono no estaba verificada.

La respuesta de Claude en el mismo PR registra:
- Corrección semántica: la corriente mueve el mapa macro, no el parche local; DERIVA se redefine como agitación local aleatoria en el agua.
- Paso fijo de 1/30 s y tope de 8 pasos acumulados; prueba declarada de 10 s a 60 vs 20 fps con diferencia 0.000 µm.
- Detección por intervalo barrido del radio anterior al nuevo; prueba declarada de un cuadro de 8 s.
- Prueba de límites periódicos y mutación de vector de escape.
- Eliminación de `velocidad_pulso`.
- Radio visual aumentado de 0.7 a 1.0 y ajuste de color/brillo; se admite que solo hay captura de comprobación y que el movimiento/teléfono siguen sin verificarse.

El código del head confirma la implementación de esos puntos: `paso()` acumula tiempo y avanza con `paso_fijo`; `_detectar()` calcula el intervalo barrido y utiliza `MundoMicro.delta` para interpretar la imagen periódica más cercana; `velocidad_pulso` no aparece en la firma; el vector de alejamiento se calcula desde la fuente del pulso. `SimCelula` instancia `Microbios` con la semilla de partida y lo actualiza cada paso. La vista usa MultiMesh para los individuos.

## 4. Pruebas y límites

La prueba `prueba_microbios.gd` contiene contratos relevantes, incluidos:
- variación de 3–8 individuos entre semillas;
- misma semilla y misma secuencia de pasos → mismas posiciones;
- sin pulso no hay sobresaltos;
- frente activo → reacciones limitadas a una vez por pulso;
- transición por SOBRESALTO y ALEJAMIENTO;
- límites del parche;
- comparación de 60 vs 20 fps;
- cruce de frente con delta grande;
- tope de simulación tras pausa larga;
- alejamiento en posiciones cercanas a límites periódicos;
- integración en `SimCelula`;
- ausencia de estado microbiano en el guardado.

La consulta de ejecuciones de GitHub Actions asociadas al head de PR #31 no devolvió runs. Por tanto, los resultados de pruebas citados proceden del comentario de Claude, no de CI recuperada ni de ejecución propia en esta revisión. El comentario especifica PC sin pantalla, render por software y audio simulado. No se ha verificado Moto G54, PC real, animación en movimiento ni aceptación visual del PO.

El coste indicado (~8–10 µs por paso) es medición de la máquina de pruebas y no debe extrapolarse al hardware objetivo.

## 5. Conclusión operativa

1. Mantener PR #20 como prototipo de audio pendiente de escucha y aceptación; no declarar su calidad final a partir de métricas Dummy.
2. Mantener PR #31 como ampliación acotada y autorizada en alcance, pero aún borrador/no fusionada.
3. Conservar las correcciones E010 v2 documentadas en el código y pruebas; no volver a abrir los seis hallazgos como si siguieran sin resolver.
4. Mantener pendientes revisión visual de microbios en movimiento, teléfono y PC objetivo, y aceptación del PO.
5. Mantener separadas la estabilidad técnica del sistema de sonido (PR #54/#61) y la calidad/identidad auditiva final (escucha del PO).
6. No modificar `main`, no fusionar PR y no inferir aceptación de las pruebas reportadas.

**Estado:** revisión estática de PR #20 y #31 completada en el alcance descrito. No es aceptación del audio ni de la etapa celular.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.74. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
