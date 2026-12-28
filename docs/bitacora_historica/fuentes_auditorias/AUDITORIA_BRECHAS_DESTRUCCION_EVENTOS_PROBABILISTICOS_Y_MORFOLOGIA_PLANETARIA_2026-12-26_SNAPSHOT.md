<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_BRECHAS_DESTRUCCION_EVENTOS_PROBABILISTICOS_Y_MORFOLOGIA_PLANETARIA_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: a7b3600eafa2d2aae7066d3d3f035c8c76b63c3f. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de brechas: destrucción planetaria, eventos probabilísticos y morfología de mundos

**Fecha:** 26-dic-2026  
**Estado:** inspección estática del HEAD `7a497d802ac2ae9d1e783f818919b6f5e7ba0f7d` de PR #67. No se ejecutó Godot localmente ni se probó hardware físico.  
**PR inspeccionada:** [#67](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/67).  
**Archivo principal:** `juego/scripts/vista/cinematica_inicio.gd`.  
**Geometría planetaria:** `juego/scripts/planeta/formas_planeta.gd`.

## 1. Respuesta directa: ¿hay destrucción y reconstrucción reales?

**Todavía no al nivel que pidió el PO.** La versión actual contiene una coreografía básica de impacto y algunos restos, pero no una destrucción planetaria legible seguida de una reconstrucción del cuerpo resultante.

En el código actual:
- La fase del sistema joven crea varios cuerpos; el objetivo usa `FormasPlaneta.construir()`, pero los impactores son `SphereMesh` lisas.
- El impactor principal se mueve por una trayectoria temporal predefinida y el contacto se activa al llegar a un tiempo, no por una colisión geométrica entre superficies.
- Al impactar, el cuerpo impactor reduce su escala hasta cero y se elimina. No se muestra su fractura, desprendimiento de corteza ni transformación en una nube de fragmentos.
- El cuerpo objetivo ya existe como planeta completo antes del choque. Se comprime brevemente y recupera escala; no se fragmenta su silueta ni se reconstruye desde un remanente destruido.
- Se crea una onda local, una luz, hasta 64 partículas CPU, una marca superficial y 12 fragmentos pequeños por evento. Una parte vuelve a la superficie, otra queda ligada en órbita y otra desaparece como escape.
- La clasificación actual es limitada: `_generar_resultado_impacto()` decide entre `fusion_acrecion` e `impacto_rasante` según un ángulo aleatorio reproducible. No implementa aún un catálogo de resultados que incluya cráter/eyección, erosión, hit-and-run, disco extenso, disrupción y reacreción de restos.
- Las fracciones de masa son proporciones aproximadas para coreografía, no una contabilidad física de masa por partícula ni una simulación hidrodinámica.

Por tanto, la descripción honesta es: **impacto estilizado con deformación leve, partículas y reacreción parcial de fragmentos pequeños**. No debe etiquetarse como destrucción/reconstrucción planetaria completa.

## 2. Eventos de la cinemática: catálogo probabilístico pendiente

La petición previa del PO no era repetir siempre un único impacto. La cinemática debe elegir, a partir de la semilla y pesos/probabilidades controlables, un suceso entre varios tipos compatibles con la historia del sistema. El resultado debe ser determinista para una misma semilla, pero variar entre partidas.

Catálogo inicial a implementar y balancear:
1. **Acreción/impacto entre embriones planetarios:** fusión parcial o completa, transferencia de material y remanente mayor.
2. **Impacto rasante (hit-and-run):** cuerpos que se rozan, pierden material y pueden continuar en trayectorias separadas.
3. **Impacto de asteroide/meteorito:** cráter, eyección localizada, ondas de choque y depósito de material; no destruye un planeta entero.
4. **Lluvia de cuerpos menores:** múltiples impactos de tamaños distintos, con daños acumulados y una secuencia temporal legible.
5. **Disrupción/fragmentación:** un cuerpo se rompe en fragmentos; parte puede quedar ligada, formar anillo/disco/luna o escapar.
6. **Encuentro cercano sin colisión:** alteración orbital, deformación de mareas si corresponde y posible inestabilidad posterior.
7. **Acreción de disco y bombardeo residual:** caída de material desde el disco protoplanetario, sin fingir que cada partícula es un planeta.

Cada suceso necesita: precondiciones, peso/probabilidad, escala de cuerpos, masa/velocidad/ángulo relativos, duración visual, resultado, reparto aproximado de masa, consecuencias y huellas persistentes. Las probabilidades no deben ser números arbitrarios desconectados de las condiciones: se ponderan por arquitectura del sistema, población de cuerpos, composición, órbitas y semilla. No todas las partidas deben tener una colisión gigante.

Los eventos de escala estelar/galáctica y anomalías pertenecen al sistema de historia cósmica/I-031 y a escenas de escala apropiada; no deben representarse como si un asteroide pudiera causar una catástrofe galáctica.

## 3. Destrucción y reconstrucción que debe verse

Para impactos grandes, el plano debe mostrar, con continuidad:
1. Dos cuerpos identificables y de geometría/material distinto.
2. Aproximación orbital con trayectorias coherentes.
3. Primer contacto: compresión, deformación y transferencia de movimiento.
4. Rotura/eyección: bloques y fragmentos de distintos tamaños salen de zonas de contacto; el impactor no se desvanece mágicamente.
5. Dispersión: nube y/o disco de restos con trayectorias diferenciadas.
6. Remanente: mostrar el cuerpo deformado, incompleto o parcialmente fundido; no sustituirlo por una esfera intacta.
7. Reacreción: algunos restos vuelven a caer y se incorporan gradualmente; otros siguen en órbita o escapan.
8. Resultado final: cuerpo con relieve, cicatrices, cuencas, corteza, océanos/atmósfera si las condiciones lo justifican; posibles lunas/anillos solo si el balance lo permite.
9. Enfriamiento y transición al mundo jugable.

No es necesario usar destrucción voxel ni física de cientos de rigid bodies. Se puede lograr con mallas procedurales de baja resolución, fragmentos precomputados/deterministas, materiales por capas, partículas limitadas y animación de silueta, compatible con Compatibility y móviles. El método debe probarse y presupuestarse.

## 4. Forma de los mundos: brecha actual

`FormasPlaneta` ya tiene familias de forma: esfera, esferoide oblato, elipsoide, irregular, cubo cristalino ficticio, toroide ficticio y binario de contacto. Pero:
- La forma por defecto es esfera y la cinemática usa esferas lisas para los impactores.
- La forma irregular actual desplaza vértices de una esfera de solo 24×12 segmentos con ruido; es una deformación sencilla, no relieve geológico detallado.
- El material usa una textura de ruido 512×256, pero el ruido de color no modifica por sí solo la geometría.
- No se observa en esta clase una capa atmosférica independiente, nubes, bruma de borde ni interacción visual de atmósfera con el relieve.
- La atmósfera no es la causa de la forma redonda: la gravedad lleva a los cuerpos suficientemente masivos hacia el equilibrio hidrostático, aproximadamente esférico; rotación, mareas, densidad interna y topografía producen achatamiento y desviaciones. La atmósfera sí puede añadir un limbo difuso y modificar el contorno aparente.

### Objetivo morfológico
- Generar relieve geométrico determinista de varios tamaños (continentes, cuencas, montañas, cráteres, grietas, dorsales) según familia y semilla.
- Permitir achatamiento rotacional, elipsoides y anomalías topográficas plausibles en mundos masivos; cuerpos menores pueden ser mucho más irregulares.
- Diferenciar la forma/material de asteroides, meteoritos, embriones y planetas; evitar impactores esféricos idénticos.
- Separar superficie sólida, océano, nubes y atmósfera en capas; el borde atmosférico debe ser sutil, con grosor/composición/altura variables, no un halo rojo genérico.
- Tras impactos, modificar el relieve y la corteza de forma persistente en la escena y conservar marcas/cicatrices en el mundo resultante.
- No imponer formas terrestres: las reglas deben permitir morfologías alienígenas según gravedad, composición, rotación y ambiente.

## 5. Relación con las ideas e investigaciones ya documentadas

- I-030/I-031 y estudio Poincaré/de Sitter fundamentan que los nuevos mundos pueden surgir tras historias cósmicas muy distintas; la cinemática puede mostrar una historia previa generada por semilla sin obligar a que todos los mundos hayan tenido vida.
- El informe de acreción/impactos y formación planetaria (§14.131) aporta la base científica para resultados de colisión, magma, diferenciación, desgasificación y enfriamiento.
- La propuesta de ecos físicos/animación procedural/IK (§14.132) puede reutilizar la lógica de propagación de impactos, polvo y respuesta del entorno.
- Estas referencias son fundamento para implementar y probar, no funciones ya existentes.

## 6. Orden de implementación revisado

**Bloque A — modelo de eventos y probabilidad**
- Definir datos y clases de evento, precondiciones y pesos condicionados.
- Semilla reproducible y posibilidad de reproducir/inspeccionar la selección desde Consola Admin.
- Pruebas para distribución estadística en muchas semillas, invariantes físicos aproximados y selección determinista.

**Bloque B — cuerpos y morfología**
- Malla de superficie procedural y relieve de varios tamaños.
- Cuerpos menores y embriones con morfología adecuada a su masa.
- Capas independientes de corteza/superficie, océano, nubes y atmósfera.
- Presupuesto de polígonos, memoria y actualización por LOD.

**Bloque C — coreografía de impacto**
- Identidad/continuidad de cuerpos.
- Contacto y deformación visibles.
- Fractura/eyección y dispersión.
- Reacreción parcial, remanente, anillo/luna/escape según evento.
- Resultado persistente en el planeta final.

**Bloque D — cámara, sonido, pruebas y acabado**
- Cámara que deje leer causa y consecuencia, no solo el destello.
- Sonido orgánico por tipo/material/escala, sin pitidos repetitivos.
- CI exacta por SHA, capturas inspeccionadas, límites de rendimiento y prueba física.

## 7. Criterios de aceptación ampliados

- Una persona puede describir qué cuerpos chocaron y qué resultado ocurrió solo viendo la secuencia.
- El impactor no desaparece sin causa: se fragmenta, se fusiona o escapa de forma visible según evento.
- Si hay destrucción, se ve una fase de cuerpo roto/disperso y una fase de remanente/reacreción; no se salta directamente a un planeta intacto.
- Los eventos cambian entre semillas según probabilidades/precondiciones, y la misma semilla reproduce el mismo resultado.
- Hay sucesos pequeños, grandes y ausencia de colisión gigante; la escala causal es correcta.
- Los planetas no son todos esferas lisas idénticas: relieve y forma responden a familia, masa, composición, rotación y semilla.
- Atmósfera, nubes, océanos y superficie son capas distintas y no se confunden con la forma física del planeta.
- La forma final conserva consecuencias visibles del evento y la masa se distribuye coherentemente entre remanente, disco/lunas y escape.
- La secuencia corre dentro del presupuesto definido para PC modesto y perfil móvil.
- Ningún bloque se declara implementado por estar documentado: se requiere código, pruebas, capturas, artefacto y aceptación del PO.

## 8. Referencia visual del PO

Se buscó el vídeo de referencia en los archivos accesibles de conversación y biblioteca. No apareció el archivo de vídeo; solo se recuperó texto histórico que confirma que el PO había compartido una referencia de colisión/destrucción planetaria. No se afirmará que el vídeo fue inspeccionado. Si el archivo no se puede recuperar desde la conversación original, habrá que volver a adjuntarlo para comparar planos, tiempos y estilo. La implementación debe basarse en la intención descrita y no copiar literalmente el vídeo.


## 9. Estado de implementación del primer corte — 26-dic-2026 (HEAD `008d9b05af8053dcb47027e43d99e7274ce22c26`)

### 9.1 Funciones ya implementadas en la rama PR #67
- Nuevo selector `CatalogoEventosCosmicos` con tres salidas iniciales: impacto de protoplanetas, encuentro cercano sin contacto y sin gran colisión.
- La elegibilidad del impacto exige al menos dos cuerpos y una masa secundaria que alcance el umbral configurado frente al objetivo. El encuentro cercano requiere más de un cuerpo; sin compañero queda como resultado válido la ausencia de gran colisión.
- La selección y parámetros se derivan de RNG sembrado: la misma semilla/formación reproduce el mismo diccionario. Se integra con el montaje y las trayectorias de la cinemática.
- El encuentro no ejecuta el camino de impacto: mantiene separación, aplica deformación mareal reversible y retira el cuerpo de paso.
- El impacto real alcanza contacto y activa una fractura visual temporal del cuerpo objetivo con 10–16 fragmentos angulares limitados; después reaparece el remanente. Se oculta el aro toroidal perfecto en impactos ordinarios.

### 9.2 Alcance y límites que permanecen
- Los pesos son parámetros de diseño no calibrados como frecuencias astrofísicas. La prueba con 200 semillas confirma variedad entre las tres salidas para la formación de test, no una distribución científica universal.
- La fractura es una coreografía de baja complejidad compatible con Compatibility/móvil, no una simulación hidrodinámica ni un sistema de fractura de corteza. El propio impactor todavía se retira/reduce en el flujo actual; no se modela su descomposición/masa fragmento a fragmento.
- No se implementaron aún las familias completas de asteroide/meteorito con cráter, lluvia de cuerpos menores, hit-and-run como resultado independiente, disrupción, disco de reacreción residual ni las consecuencias geológicas persistentes de cada familia.
- La morfología incluye relieve geométrico procedural determinista y atmósfera separada opcional; falta un catálogo geológico completo y morfología específica consistente para impactores, asteroides, embriones y restos.
- CI de audio usa el driver Dummy y no prueba escucha/calidad real en dispositivos del PO.

### 9.3 Pruebas y artefactos del HEAD exacto
- HEAD: `008d9b05af8053dcb47027e43d99e7274ce22c26`, PR #67 abierta/borrador.
- Runs exactos: visual/headless `51973619368` y paquete `51973619405`, ambos success sobre ese SHA.
- La batería confirmó misma semilla = mismo evento/parametría; 200 semillas dan las tres salidas permitidas; un sistema de un solo cuerpo no inventa impacto; el contacto real activa la fractura; la prueba dirigida terminó con cero fallos.
- La captura de apertura registra `APERTURA_EVENTO_COSMICO: semilla=741 evento=impacto_protoplanetario`; el proceso de captura reporta `RESULTADO apertura fallos=0`.
- Artefacto visual `17921757728` (digest del ZIP de capturas: `b31f31d972256111ad7daddc88cc4ca28ea608890f8acda85f28f76a787faac8`). Artefacto de paquete `17921453471`.
- Proyecto fuente ZIP interno: 280 archivos, SHA-256 `22e383740f2ce0c3b685235b73966fedd17e446af6588ea766f98058a5772f1d`; integridad ZIP y hash de manifiesto comprobados. No es un export para Windows/Android.

### 9.4 Próximas unidades de implementación
1. Evento de asteroide/meteorito con cráter y eyección localizada, incluida la forma del impactor y una marca persistente.
2. Lluvia de cuerpos menores con impactos separados, masas/tamaños variados y presupuesto de partículas.
3. Hit-and-run explícito y destino visible del impactor (fragmentación, escape o reacreción en función del evento).
4. Disrupción y acreción residual, solo cuando las condiciones permitan disco/anillo/luna.
5. Persistencia de cicatrices y deformación geológica en el planeta final; tests y capturas independientes para cada familia.
6. Rendimiento físico y revisión PO en Windows/Radeon y Moto G54 antes del cierre de 010A.

La brecha no se considera resuelta por este primer corte; las nuevas familias siguen pendientes de código, prueba y revisión.
