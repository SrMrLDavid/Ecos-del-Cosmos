<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_DIFFS_PR39_54_61_62_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: b2130d43b5218683cd39d3beb116c47c8cb7e70b. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de diffs seleccionados PR #39, #54, #61 y #62

**Fecha:** 2026-12-21  
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`  
**Rama de documentación:** `docs/documento-colmena-auditoria-20261220`  
**Estado:** revisión estática de parches seleccionados; no es aceptación ni prueba runtime.

## 1. Alcance y método

Se obtuvieron las listas completas de rutas modificadas de PR #39, #54, #61 y #62. Después se inspeccionaron los parches de rutas representativas de menú/tema/genoma/pausa, diagnóstico de cierre de audio, motor de sonido, detector de entrada, cinemática y pruebas de fases.

Esta pasada **no** es una lectura de todos los archivos de los cuatro PR, no ejecuta Godot y no inspecciona todos los comentarios/checks. Se limita a los diffs identificados abajo. La matriz completa de archivos de cada PR se mantiene en GitHub; no se atribuye a esta revisión cobertura que no se hizo.

## 2. PR #39 — 010A.1: identidad visual artesanal

**Archivos cambiados (12):** workflow de menú; dos reportes; tres pruebas/capturas; `criatura.gd`, `genoma.gd`, `pausa.gd`, `tema_artesanal.gd`, `tema_hud.gd` y `menu.gd`.

### Cambios verificados en los parches
- `menu.gd` cambia la paleta y tratamiento del logo a papel/arcilla, modifica escala/posición del organismo decorativo, baja brillo/emisión de moléculas, ajusta tamaños y alturas de botones, introduce el rótulo «UNIVERSO VIVO» y mejora el ajuste de columna tras mostrar avisos de partidas.
- El botón de laboratorios queda condicionado a `OS.is_debug_build()`; se conserva navegación de Continuar/Nueva partida/Partidas/Opciones y Salir fuera de móvil.
- La función local de sonido de interfaz queda en `pass`: es una desactivación temporal de tonos sintéticos, no una implementación de audio orgánico final.
- `tema_artesanal.gd` añade texturas procedurales pequeñas/cacheadas de papel, cartón y madera; no usa recursos externos. El parche declara generación determinista de textura.
- `tema_hud.gd` aplica tratamientos a controles, paneles, botones, deslizadores y campos; se necesita revisar el archivo completo y las capturas para evaluar consistencia, legibilidad y coste real.
- `genoma.gd` permite pasar un parámetro de crecimiento al añadir una parte y corrige la descripción de dieta: un fotorreceptor pasa a significar «percibe luz», no fototrofia. La fototrofia queda como metabolismo separado pendiente.
- `pausa.gd` incorpora el tema artesanal a casilla y deslizador.

### Lectura de alcance
PR #39 es una capa visual y ajustes de presentación del menú/HUD; no implementa observatorio vivo multiescala I-029, biblioteca persistente, lanzador general de creadores, ayuda completa ni editores funcionales. El cambio de menú es más que una simple recoloración, pero no debe confundirse con rediseño integral de navegación.

### Estado/precauciones
- Sigue siendo PR abierta/no integrada en la fotografía previa; confirmar HEAD/checks antes de citar evidencia como vigente.
- Las capturas CI Linux/Xvfb no validan Windows/Radeon antiguo ni Moto G54.
- La desactivación del sonido de interfaz puede evitar pitidos genéricos, pero deja una ausencia funcional temporal; no es cierre de dirección sonora.
- La corrección semántica de fotorrecepción en esta rama no demuestra que el cambio esté en `main` ni que el metabolismo fototrófico esté implementado.

## 3. PR #54 — diagnóstico de cierre de tareas de audio

**Archivos cambiados (4):** README diagnóstico, un archivo de reproducción mínima, informe técnico Claude A y nota de dirección Claude B.

### Cambios verificados
- El archivo de reproducción mínima crea variantes de tareas `WorkerThreadPool.add_task`: lambda, método, método con `bind`, y variantes de duración; espera un tiempo corto y termina.
- La entrega es diagnóstico y reportes; no contiene por sí misma una corrección del motor de audio del juego.

### Lectura de alcance
PR #54 aporta evidencia reproducible para investigar el cierre prematuro/vida útil de tareas, pero la solución debe verificarse en la rama que la integra y en sus pruebas. No confundir el diagnóstico #54 con la corrección implementada después en #61 ni con aprobación auditiva del audio.

## 4. PR #61 — 010A.6.1: cierre de audio, entrada y paquete de revisión

**Archivos cambiados (21):** workflows headless/rendered; coordinación/aceptación; reportes; layout de buses; pruebas de captura/audio/carga/componentes/detector/menú/navegación/pantalla/pausa; `escena_celula.gd`, `mundo_jugable.gd`, `sonido.gd` y `cinematica_inicio.gd`.

### Cambios verificados en el motor de sonido
- Declara buses intermedios y bancos de voces separados para interfaz/efectos, capas de música y dos capas ambientales.
- Deja de crear buses dinámicamente en runtime; exige que la topología esté declarada en `default_bus_layout.tres` y reporta error si falta un bus o enrutamiento.
- Sustituye lambdas de tareas de síntesis por métodos estáticos ligados con `bind`.
- Añade protección de precarga idempotente y espera de tareas activas al salir del árbol.
- Asigna buses fijos a los reproductores y controla ganancia mediante buses, evitando reasignar el bus de una voz activa.
- Detiene el reproductor antes de cambiar su stream y hace fundidos mediante buses dedicados.

### Cambios verificados en pruebas
- La prueba del detector libera explícitamente etiquetas que se habían asignado como propiedades y no como hijos, evitando dejar nodos huérfanos en esa prueba.

### Lectura de alcance
Esta PR trata infraestructura de reproducción, concurrencia/cierre, detector de entrada y proceso de revisión. No crea por sí misma una biblioteca sonora orgánica ni acredita la escucha/aceptación de los siete OGG. La arquitectura de buses puede mejorar la robustez, pero debe validarse con el layout completo, secuencia de inicialización, cambios de escena y dispositivos reales.

### Estado/precauciones
- Los checks/capturas solo se pueden atribuir al SHA exacto en que corrieron.
- El HEAD documental posterior puede no tener check-runs; no extrapolar una CI histórica.
- Falta prueba física en PC objetivo/Moto G54 y aceptación auditiva del PO.
- No asumir que los cambios de #61 están en #62 o en `main` sin comprobar linaje/archivos efectivos.

## 5. PR #62 — 010A.6.2: revisión renderizada y cinemática

**Archivos cambiados (14):** workflows; coordinación y guía PO; proceso de aceptación; reportes de revisión/observaciones PO; capturas; pruebas de cinemática/microbios; `escena_celula.gd`, `microbios.gd` y `cinematica_inicio.gd`.

### Cambios verificados en los parches
- Oculta la fase futura recién preparada para evitar que se renderice antes de la transición.
- Amplía la representación orbital: distancias mayores entre semiejes, excentricidad e inclinación leves, carriles visuales tenues y actualización de posición con fórmula elíptica simplificada conservando el semieje.
- Añade a la fase de colisión un campo estelar procedural de 900 puntos y dos brumas de color con comentarios sobre compatibilidad y bajo coste.
- Amplía la prueba de fases para verificar ocultación de fase futura, fondo de 900 puntos y persistencia del fondo durante enfriamiento.
- La prueba mínima añade el diccionario `planetas` requerido por la cinemática.

### Hallazgo técnico crítico
El parche usa `TorusMesh.radial_segments = 96` para construir los carriles orbitales. El diagnóstico de Godot 4.7.2 ya registrado para PR #62 indica que esa propiedad no es válida en el `TorusMesh` usado y causa fallo de paquete en `cinematica_inicio.gd`. Por tanto, no se debe presentar la mejora orbital como verificada/aceptada mientras el check siga fallando. La ruta exacta del constructor debe corregirse en una entrega autorizada y volver a probarse; esta auditoría no modifica código.

### Lectura de alcance frente a observaciones PO
- Los carriles y parámetros orbitales hacen más legible la distribución; no demuestran una simulación orbital estable de largo plazo ni persistencia de historia/identidad fuera de cámara.
- El fondo y las brumas mejoran la puesta en escena; no resuelven la colisión con fragmentación, transferencia/acreción de masa, remodelación de corteza/silueta y enfriamiento físicamente legible.
- La prueba verifica estructura de escena y arrays, no calidad visual percibida ni rendimiento en hardware objetivo.
- El microbio sensorial y las pruebas de fase no resuelven por sí solos la autonomía reproductiva, herencia y contribución de descendientes al linaje.

## 6. Matriz comparativa y relaciones

| PR | Naturaleza | Aporta | No demuestra |
|---|---|---|---|
| #39 | UI/arte | Tema artesanal, ajustes de menú, semántica fotorreceptor | Menú cósmico completo, editores, biblioteca, aceptación física |
| #54 | Diagnóstico | Reproducción mínima de escenarios de tareas | Corrección final integrada o aceptación auditiva |
| #61 | Infraestructura/entrada | Buses y ciclo de vida de audio, detector y paquete | Sonido final, prueba en hardware real, aceptación PO |
| #62 | Revisión/cinemática | Ocultación de fases, carriles orbitales, fondo procedural | Paquete válido en Godot 4.7.2, acreción real, órbitas persistentes, aceptación PO |

Las cuatro PR deben mantenerse diferenciadas. #54 explica un problema investigado antes de cambios de #61; #61 y #62 forman parte de la cadena de revisión 010A; #39 representa una línea visual que puede combinarse conceptualmente con I-029, pero no la implementa. No se recomienda fusionar PR por similitud temática ni duplicar código de ramas apiladas.

## 7. Conexiones necesarias en la Colmena y Trello

Relacionar este informe con:
- PR #39, #54, #61 y #62.
- I-029 y auditoría audiovisual de menú/biblioteca/editores.
- Auditoría estática de planeta/UI/audio y matriz de cumplimiento ORIGIN 001.
- Observaciones PO de evolución, descendencia, editor, colisión/acreción y órbitas.
- Tarjetas de UI/menú, audio/cierre, entrada adaptativa, cinemática/órbitas y aceptación 010A.

La tarjeta DOC-COLMENA-001 debe enlazar este informe y conservarse en revisión. No marcar cerrada ninguna tarjeta de sistema porque el diff se haya leído: cada una necesita sus propios criterios y pruebas.

## 8. Pendientes de esta línea

1. Revisar el resto de archivos de #39/#54/#61/#62 y sus comentarios/checks actuales por SHA.
2. Comparar los archivos efectivos de #39/#61/#62 con `main` y entre ramas apiladas para distinguir cambios heredados, nuevos y divergentes.
3. Verificar en la fuente de Godot 4.7.2 el API de `TorusMesh` y registrar la corrección permitida en la rama adecuada, no en esta auditoría.
4. Inspeccionar capturas reales de cada SHA y realizar prueba física/aceptación PO cuando corresponda.
5. Incorporar el grafo de linaje y los veredictos a la Colmena principal y actualizar tarjetas específicas.

**Veredicto:** revisión estática parcial completada para los parches enumerados. No hay aprobación de PR, no hay fusión, no hay cambios en `main` ni en código del juego.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.67. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
