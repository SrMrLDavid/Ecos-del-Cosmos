# Auditoría de recursos grandes, dependencias y módulos de referencia — 27-dic-2026

**Proyecto:** Ecos del Cosmos / ORIGIN 001  
**Rama:** `main`  
**SHA de partida de este informe:** `cbc4f0405c7f0255e75929fb633da8f2f1c0f696`  
**Estado:** inventario estático y reducción de escaneo aplicados; validación CI del último lote pendiente en el momento de redactar.

## 1. Qué se examinó

- 56 scripts GDScript bajo `juego/scripts/`.
- 10 escenas bajo `juego/escenas/`.
- 8 catálogos JSON bajo `juego/datos/`.
- materiales/recurso `.tres` del directorio `materials/`, `props/` y `resources/`.
- directorios pesados de texturas, sonidos, imágenes y recursos web.
- rutas de carga explícitas (`res://`, `load()`, `preload()`, `ResourceLoader`) encontradas en los scripts, escenas y catálogos inspeccionados.

No es un análisis de cada uno de los 13.000 archivos ni una prueba de ejecución de cada recurso. Las decisiones de aislamiento se limitaron a carpetas sin referencias en el flujo activo, y se conservaron todos los archivos.

## 2. Rutas que sí deben permanecer disponibles

| Recurso | Consumidor encontrado | Decisión |
|---|---|---|
| `audio/sting_salto.ogg` | `datos/sonidos.json` | Mantener |
| `audio/ambiente_origen.ogg` | `datos/sonidos.json` | Mantener |
| `audio/tema_cinematica.ogg` | `datos/sonidos.json`, `cinematica_inicio.gd` | Mantener |
| `audio/eco_recogido.ogg` | `etapas/superficie/mundo_jugable.gd` | Mantener para el prototipo de superficie conservado |
| `audio/baliza_eco.ogg` | `etapas/superficie/mundo_jugable.gd` | Mantener para el prototipo de superficie conservado |
| `fuentes/DejaVuSans-Bold.ttf` | `ui/tema_hud.gd` | Mantener |
| `datos/*.json` | `Datos`, `Partida`, `Sonido`, `MundoMicro`, `Genoma`, etc. | Mantener |
| `default_bus_layout.tres`, `default_env.tres`, escenas y shaders activos de UI | Proyecto Godot y escenas | Mantener |

Los cinco OGG anteriores no se mueven ni excluyen. La música de la cinemática tiene ahora una liberación explícita del stream al salir de la escena.

## 3. Recursos grandes sin referencias activas identificadas

| Directorio | Archivos | MiB aproximados | Contenido |
|---|---:|---:|---|
| `textures/` | 23 | 35,84 | texturas de terreno, rocas, césped, arena, estrellas |
| `public/` | 30 | 11,96 | HDRI, Earth y materiales/texturas de demostración web |
| `sounds/` | 81 | 11,87 | efectos de nave, pasos, entorno y scripts de una demo anterior |
| `images/` | 23 | 8,00 | imágenes de planetas, mapas y órbitas |
| `props/` | 35 | 1,24 | modelos OBJ y materiales de rocas/vegetación |
| `resources/` | 40 | 0,09 | recursos Voxel/iVoyager y definiciones asociadas |
| `materials/` | 3 | <0,01 | materiales de terreno/atmósfera del módulo Planet LOD |

Se añadieron `.gdignore` a estos siete directorios. El contenido, los modelos y los créditos permanecen en Git para investigación; Godot deja de escanear/importar esas carpetas como parte del proyecto activo.

No se concluye que estos recursos carezcan de valor. Se concluye que no están conectados a las escenas/scripts/catálogos activos verificados en este corte.

## 4. Módulo Planet LOD aislado y conservado

Se trasladaron, con sus cinco archivos `.uid`, las siguientes piezas desde `juego/scripts/` a `juego/referencias_externas/planet_lod/`:
- `planet.gd`;
- `planet_camera.gd`;
- `quad.gd`;
- `chunk.gd`;
- `terrain_noise.gd`.

No se encontró uso de `Planet`, `PlanetCamera`, `Quad`, `Chunk` o `TerrainNoise` desde las diez escenas, scripts activos o el código buscado. El módulo se conserva con README y `.gdignore`, no forma parte del runtime ni registra clases globales durante la importación del juego.

**Aprendizajes que merece la pena adaptar con diseño y pruebas propios:**
1. Quadtree/LOD con presupuesto máximo de divisiones por frame.
2. Pooling de chunks en vez de crear/destruir toda la geometría de manera continua.
3. Culling por frustum y horizonte.
4. Origin shifting para escalas astronómicas.
5. Sincronización de ruido CPU y shader para terreno y colisiones.

Las dependencias del módulo se mantienen en `materials/`, `textures/`, `props/`, `resources/` y `shaders/`, todas conservadas como referencia aislada. La procedencia/licencia del módulo completo debe verificarse antes de reutilizar código o recursos en una distribución.

## 5. Audio no integrado pendiente de decisión

`juego/audio/` mezcla OGG usados por el juego con archivos no referenciados en los scripts/catálogos inspeccionados:
- `interstellarPiano.mp3`, `Mountains.mp3`, `Bach.mp3`, `sound.mp3`, `TheGreatGigInTheSky.mp3`;
- `burbuja.ogg`, `pulso_eco.ogg`.

No se movieron ni borraron porque la procedencia/licencia y el deseo del PO sobre su conservación deben verificarse. No deben incluirse automáticamente en el paquete de 010A ni usarse como audio final hasta documentar origen y permisos. La línea sonora prioritaria sigue siendo original, orgánica y no repetitiva.

## 6. Resultado de importación esperado por el árbol Git

Antes de este lote, con 35 directorios `.gdignore`:
- 11.369 archivos (~185,6 MiB) quedaban fuera del escaneo;
- 1.959 archivos (~113,8 MiB) seguían elegibles para escaneo/importación.

Tras el lote de exclusión y el traslado del módulo Planet LOD:
- 44 directorios `.gdignore`;
- 11.620 archivos (~254,7 MiB) fuera del escaneo;
- 1.722 archivos (~44,8 MiB) elegibles para escaneo/importación.

Cambio estimado: unos **69,1 MiB menos de contenido elegible para el escaneo/importación de Godot**. Es una estimación a partir del árbol Git y las carpetas ignoradas; no equivale a medir tiempo de importación o RAM en un PC real.

## 7. Lo que esta optimización no hace

- No reduce el tamaño del clon Git: `main` continúa alrededor de 305,4 MiB de blobs versionados.
- No borra ni destruye archivos de referencia.
- No demuestra menor RAM en ejecución.
- No demuestra más FPS ni menor temperatura.
- No reduce por sí sola el tamaño de una build exportada; se debe generar una build y medirla.
- No certifica la GPU Radeon antigua ni Android/Moto G54.

Para reducir el espacio ocupado por el clon/descarga del repositorio será necesario separar referencias externas en otro repositorio o diseñar un paquete selectivo. No se reescribe el historial Git ni se purgan blobs antiguos sin una decisión separada del PO.

## 8. Próximas comprobaciones

1. Esperar y revisar la CI del último SHA que contiene estas exclusiones.
2. Comprobar que el proyecto importa y arranca en Godot 4.7.2 Compatibility.
3. Confirmar que no se perdió ningún recurso necesario en las escenas activas.
4. Auditar por separado los siete archivos de audio sin referencia y su licencia.
5. Definir un empaquetador fuente que omita directorios `.gdignore` y mantenga dependencias activas.
6. Añadir al laboratorio métricas de pico RAM, tiempo de carga y tamaño exportado; medir en el PC de referencia y móvil.
7. Diseñar la adaptación del módulo LOD a `FormasPlaneta` y al futuro contrato planetario ORIGIN 002; no copiarlo sin perfilado ni revisión de licencia.

## 9. Limpieza de prueba de audio

La prueba de fases de cinemática estaba reproduciendo `tema_cinematica.ogg` aunque su objetivo es comprobar geometría/tiempos. El reporte anterior detectó retención del playback OGG al terminar. La escena ahora detiene y vacía su reproductor en `_exit_tree()`; el test de fases puede desactivar la reproducción real con `audio_desactivado`, mientras la prueba de audio se mantiene en su suite específica. El resultado de esta separación debe confirmarse con la CI del nuevo SHA antes de declarar cerrado el aviso de recursos retenidos.


## 10. Validación CI y revisión de la apertura — 27-dic-2026

La CI [52187521280](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52187521280) terminó en **success** sobre SHA `cbc4f0405c7f0255e75929fb633da8f2f1c0f696` (Godot 4.7.2). Ese commit contiene las exclusiones `.gdignore`, el módulo Planet LOD en cuarentena y la prueba de fases en modo silencioso. La comparación `cbc4f04...main` confirma que los diez commits posteriores solo modificaron documentación; el código y los recursos validados no cambiaron.

Evidencia visual: artefacto CI `18005489396`, 16 capturas de apertura a 1280×720, 2,9 MB:
- 24,0 s: aproxima el impactor al planeta.
- 24,45 s: se observa solapamiento/contacto entre el cuerpo secundario y el objetivo; no es la pasada tangencial que se había reportado en las semillas anteriores.
- 24,5 s: la superficie entra en fractura y aparecen fragmentos.
- 25,0 s: los fragmentos y material expulsado se dispersan.
- 26,0 s: el remanente vuelve a verse con cicatrices y fragmentos restantes.
- 28–31,5 s: el planeta se mantiene visible durante la transición de enfriamiento.
- 35–39,5 s: transición hacia el origen celular.

**Límite visual:** la escena sigue siendo un impacto de un solo impactor contra el planeta objetivo. El modelo acepta una lista de masas impactoras, pero el llamador cinematográfico continúa enviando una sola. La escena no representa todavía una colisión de dos o más planetas, ni calcula el planeta final a partir de composición combinada, satélites y cuerpos que escapan. La simulación multicuerpo completa permanece como alcance ORIGIN 002; no se declara resuelta por estas capturas.

**Limpieza de audio:** en esta ejecución no aparecen líneas de playback OGG/ObjectDB retenidos al cerrar la prueba de fases. La prueba ahora desactiva el playback real porque valida cinemática/visual y no audio; la escena tiene `_exit_tree()` que detiene y vacía su AudioStreamPlayer en salida normal. Esto elimina la fuga inducida por el test de geometría, pero la liberación completa de una reproducción real debe seguir verificándose desde la suite específica de audio y una prueba de salida con playback.

Artefacto: [workflow y capturas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52187521280).

## 11. Corrección de criterio: la ausencia de referencias no es descarte — 27-dic-2026

La búsqueda de rutas `res://`, `load()`, `preload()` y escenas responde una pregunta concreta: “¿qué usa el flujo activo actual?”. No responde “¿qué debe contener el juego final?”. Por tanto, las conclusiones de las secciones 3 y 4 deben entenderse como **sin consumidor detectado en el flujo actual**, no como “sin valor” ni “no integrar”.

### Evidencia de procedencia ya confirmada
- `juego/public/hdri/CREDITS.md`: siete Qwantani HDRI de Poly Haven, CC0.
- `juego/public/textures/CREDITS.md`: cinco conjuntos PBR de Poly Haven, CC0, con albedo/normal OpenGL/ARM y autores identificados.
- `juego/public/space/CREDITS.md`: Blue Marble de NASA Visible Earth / NASA Earth Observatory, dominio público.
  
Estos recursos son candidatos concretos de integración por fase: perfiles de entorno y luz solar para superficie; materiales PBR para rocas/estructuras; mapa terrestre para un preset específico. El crédito existente se debe preservar.

### Estado correcto por familia
- `textures/`, `images/`, `props/`, `sounds/`: cuarentena de importación temporal; falta rastrear la procedencia/licencia de cada archivo. Se deben integrar los que tengan permiso o reconstruir alternativas originales.
- `materials/` y Planet LOD: código/materiales de referencia con dependencias acopladas; portar conceptos de LOD, pooling, culling, origin shifting y ruido coherente a la arquitectura propia.
- `resources/` y `terrain/`: conservar la investigación de recursos voxel/terreno e iVoyager; adaptar capacidades de persistencia, instancing y modificación a superficies orgánicas propias, sin activar el motor completo.
- `sounds/` y audio extra: revisar fuente, licencia y escucha; preservar la intención de audio orgánico y evitar pitidos repetitivos.
  
**No se debe eliminar ningún recurso por esta auditoría.** Tampoco basta con quitar `.gdignore`: la integración requiere consumidor de juego, calidad adaptable, fallback, pruebas y métricas. Consultar el [plan de integración total](../PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md).


## Addendum — recálculo de tamaños de cuarentena en main — 29-dic-2026

Recuento recursivo del árbol main SHA a09e6102446679c040c282407b2ab6171a47163c, con 13.357 archivos (blobs) bajo juego/ y 44 marcadores .gdignore:

- Bajo los 44 directorios ignorados: **11.593 archivos**, 254.661.547 bytes (254,66 MB decimales / 242,86 MiB).
- Fuera de esos directorios: **1.764 archivos**, 59.432.333 bytes (59,43 MB decimales / 56,68 MiB).
- Total sumado desde tamaños de blobs: 314.093.880 bytes (314,09 MB / 299,54 MiB).

Frente al corte del 27-dic descrito arriba (11.620/1.722), este árbol contiene 15 blobs más en total; el conteo bajo carpetas ignoradas baja 27 y el elegible sube 42. No se ha hecho en esta pasada un diff path-by-path de los 69 movimientos netos de clasificación para atribuir cada cambio. Las cifras de bytes son sumas de tamaños de blobs, no tamaño del clon comprimido, descarga Git, caché .godot, tiempo de importación ni consumo de RAM/FPS. El resultado refuerza la regla ya escrita en este informe: no borrar ni activar directorios por volumen; revisar familias, licencias, consumidores y destino de fase.
