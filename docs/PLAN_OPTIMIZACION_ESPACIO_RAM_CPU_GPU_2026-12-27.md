# Plan de optimización de espacio, memoria y rendimiento — Ecos del Cosmos

**Corte:** 27-dic-2026. **Estado:** auditoría de tamaño y plan; no se han medido todavía RAM/FPS en el hardware del PO.
**Objetivos de plataforma:** conservar compatibilidad con equipos muy modestos (referencia del PO: 1–2 GB RAM) y PC/móviles con presupuestos aproximados de 4–6 GB.

## 1. Línea base del repositorio

Conteo del árbol GitHub `main` al corte:
- 13.453 blobs, suma de tamaños de blobs: 320.195.235 bytes (~305,4 MiB).
- 13.322 archivos bajo `juego/`, suma: 314.006.910 bytes (~299,5 MiB).
- Esto no es el tamaño del pack Git, el tamaño descargado de una build ni el consumo de RAM; son los tamaños de archivos versionados en el árbol actual.

Antes del lote actual, 29 directorios tenían `.gdignore`: quedaban excluidos del escaneo/importación de Godot 10.897 archivos (~107,4 MiB), pero 2.425 archivos (~192,1 MiB) seguían bajo el proyecto activo y eran elegibles para escaneo/importación.

### Reducción segura aplicada

Se añadieron `.gdignore` explicativos, sin borrar ni mover contenido, a:
- `juego/doc/` — documentación externa de terreno/voxels;
- `juego/docs/` — documentación de prototipos externos;
- `juego/readmeImages/` — imágenes de README;
- `juego/_media/` — imágenes y GIF de documentación;
- `juego/User/` — recursos guardados de demostraciones voxel;
- `juego/VD Extra Resources/` — recursos de demostraciones externas.

Commits: `d1a9af8`, `a65d3a8`, `7f456c7`, `1476e47`, `cb7166b`, `6b40a70`. Estos cambios reducen el trabajo de escaneo/importación de Godot, pero **no reducen el tamaño del clon Git ni eliminan esos archivos del repositorio**. La nueva cifra exacta de archivos/bytes elegibles debe medirse en el siguiente árbol y workflow.

## 2. Directorios grandes que requieren decisión por referencia

| Ruta | Tamaño aproximado | Tratamiento actual |
|---|---:|---|
| `juego/textures/` | 35,8 MiB | Pendiente de localizar referencias antes de excluir |
| `juego/sounds/` | 11,9 MiB | Pendiente de localizar referencias/licencias |
| `juego/audio/` | 15,0 MiB | Mantener OGG usados por el juego; auditar MP3 no catalogados |
| `juego/public/` | 12,0 MiB | Pendiente de procedencia/referencias |
| `juego/images/` | 8,0 MiB | Pendiente de procedencia/referencias |
| `juego/third_party/` | 15,6 MiB | Ya aislado por `.gdignore` |
| `juego/thirdparty/` | 10,8 MiB | Ya aislado por `.gdignore` |
| `juego/src/` | 33,4 MiB | Thrive/externo, ya aislado |
| `juego/User/SavedResources/VoxelObject/` | 24,9 MiB | Ahora aislado por `.gdignore` en `juego/User/` |
| `juego/doc/` y `juego/docs/` | 41,7 MiB | Ahora aislados por `.gdignore` |

El directorio `juego/audio/` contiene los OGG que sí usa el proyecto (por ejemplo `tema_cinematica.ogg`, `ambiente_origen.ogg` y `sting_salto.ogg`) y cinco MP3 grandes que no aparecen en el catálogo actual (`interstellarPiano.mp3`, `Mountains.mp3`, `Bach.mp3`, `sound.mp3`, `TheGreatGigInTheSky.mp3`). No borrar ni redistribuir estos MP3: primero identificar procedencia, licencia y referencias. La preferencia sonora del PO sigue siendo audio original, orgánico y variado, evitando pitidos sintéticos repetitivos.

## 3. Mejoras de espacio en disco

1. Separar el contenido activo de referencias externas, demos y material de documentación. Usar `.gdignore` para evitar importación; evaluar subrepositorios/sparse-checkout o un archivo de referencias separado para reducir el tamaño del clon, sin reescribir historial ni borrar archivos.
2. No versionar cachés `.godot/`, temporales, builds locales ni duplicados de importación.
3. Auditar recursos de imagen y audio por uso real, licencia, resolución y formato; conservar originales de referencia fuera del paquete de juego.
4. Para texturas 3D, probar compresión VRAM adecuada; para imágenes 2D con bordes, conservar lossless; usar Basis Universal solo tras revisar calidad/tiempo de transcodificación.
5. Crear variantes por calidad/resolución y evitar incluir texturas 4K/8K cuando la cámara nunca las necesita.
6. Definir exportación y filtros del paquete para incluir recursos realmente referenciados; no afirmar tamaño final hasta generar y medir un paquete reproducible.

## 4. Mejoras de RAM

- Cargar solo la escena/etapa actual y liberar recursos de etapas no visibles.
- Generar universo, biomas y poblaciones por sectores/ventanas de interés; no mantener todos los cuerpos detallados simultáneamente.
- Usar LOD por distancia, impostores y reducción de detalle en cuerpos lejanos.
- Agrupar instancias repetidas (MultiMesh cuando sea compatible y medido) y limitar el número de fragmentos de colisión según calidad.
- Pooling de partículas/fragmentos y reutilización de mallas/materiales; evitar crear y destruir cientos de nodos en un mismo frame.
- Reducir copias de arrays/diccionarios grandes, texturas duplicadas y recursos únicos que podrían compartirse.
- Medir pico de memoria durante carga, cinemática, división celular, cambios de etapa y guardado.

## 5. CPU, GPU y fluidez

El laboratorio existente `juego/escenas/lab_rendimiento.tscn` (`lab_rendimiento.gd`) compara 16 casos: base, glow, niebla, MSAA, escalado 3D, partículas CPU/GPU, transparencias, shaders y luces. Registra ms medio, p95 y draw calls. Es una base útil, pero no mide todavía el conjunto completo de RAM, carga y consumo en dispositivo.

Orden:
1. Capturar baseline reproducible por semilla, escena, calidad, resolución y dispositivo.
2. Medir CPU/GPU, p95, draw calls, nodos activos, memoria, tiempos de importación/carga y tamaño exportado.
3. Corregir algoritmos, asignaciones por frame, consultas repetidas, mallas y llamadas de dibujo antes de cambiar de lenguaje.
4. Aplicar resolución 3D dinámica, densidad de partículas, luces/sombras, transparencia y frecuencia de animación según perfil.
5. Probar en Compatibility y hardware real; el render por software de CI no certifica una GPU antigua ni Android.

Los perfiles actuales ya contienen niveles baja/media/alta, reducción de partículas, 30/60 Hz y escalado 3D 0,6–0,75. Se debe comprobar que todas las escenas respeten esos parámetros.

## 6. Rust, C++ y scripting

No existe un ganador universal que garantice simultáneamente el ejecutable más pequeño, menor RAM y más FPS:
- Rust y C++ producen código nativo y pueden lograr rendimiento comparable; Rust aporta garantías de seguridad de memoria en código seguro, no inmunidad absoluta a fugas ni garantía de menor consumo.
- C++ ofrece integración oficial mediante godot-cpp/GDExtension; Rust usa bindings comunitarias y exige validar versión, ABI, exportación y binarios por plataforma.
- Java suele ejecutarse sobre JVM, pero no es correcto afirmar que cualquier juego Java consume necesariamente más RAM o que Bedrock siempre use menos de la mitad: influyen heap, motor, contenido, plataforma y configuración.
- Godot recomienda GDScript para comenzar y soporta oficialmente GDScript, C# y C/C++ por GDExtension. GDScript no tiene un GC trazador; Godot gestiona referencias. En muchos casos el coste real está en algoritmos, llamadas al motor y GPU, no en el lenguaje aislado.

Plan: mantener GDScript para escenas, UI, simulación y coordinación. Rust opcional solo si un perfil demuestra que un algoritmo de datos/CPU es cuello de botella. Requerir API pequeña, fallback GDScript, pruebas deterministas y benchmarks de Windows x86_64 y Android arm64. No adoptar Bevy/OpenSpore ni el voxel demo como motor.

## 7. Criterios de aceptación de optimización

- Ninguna mejora se declara por cambiar lenguaje o comprimir un archivo sin medir.
- Comparar antes/después en la misma semilla, escena, dispositivo y calidad.
- Registrar tamaño del paquete, pico RAM, ms medio/p95, FPS, draw calls, tiempo de carga y errores.
- Mantener calidad visual legible y la identidad artesanal; no optimizar eliminando sistemas jugables.
- CI verde + pruebas en PC Radeon y Moto G54 cuando sea posible. No afirmar certificación física sin esos resultados.

## 8. Fuentes técnicas

- Godot 4.7 — lenguajes: https://docs.godotengine.org/en/4.7/getting_started/step_by_step/scripting_languages.html
- Godot 4.7 — otros lenguajes/bindings: https://docs.godotengine.org/en/4.7/tutorials/scripting/other_languages.html
- Godot 4.7 — compresión de imágenes: https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/importing_images.html
- Godot 4.7 — GDExtension: https://docs.godotengine.org/en/4.7/engine_details/engine_api/gdextension/index.html


## Medición posterior a los seis .gdignore — 27-dic-2026

Árbol main recalculado: 35 directorios con `.gdignore`; 11.369 archivos (~185,6 MiB) fuera del escaneo/importación de Godot y 1.959 archivos (~113,8 MiB) elegibles. Workflow `52171461963` success sobre SHA `6b40a702d657d1e5d9425faa984db7e79cf6db70`. No cambia el tamaño del clon Git ni la cantidad de archivos almacenados en GitHub.

## Primer reparto de masa y calidad gráfica

`ModeloColisionCosmica` añade un reparto determinista con conservación de masa. La cinemática usa el resultado para el impacto actual; el API admite varias masas impactoras pero la escena todavía envía una. Los presupuestos de 12–32 fragmentos se escalan por calidad: 10–24 mallas de fractura, 8–32 nodos de reacreción y partículas CPU reducidas en perfil bajo. CI ampliada pendiente sobre `b366ce1...`; no fijar aún estos límites como presupuesto definitivo.


## Segunda ronda de aislamiento de recursos — 27-dic-2026

Auditoría completa de rutas activas: `docs/auditorias/AUDITORIA_RECURSOS_PESADOS_Y_REFERENCIAS_2026-12-27.md`.

Se añadieron `.gdignore` a `public/`, `images/`, `sounds/`, `textures/`, `materials/`, `props/` y `resources/`; se aisló Planet LOD en `referencias_externas/planet_lod/`. Conteo recalculado del árbol:
- 44 directorios `.gdignore`;
- 11.620 archivos / 254,7 MiB excluidos del escaneo;
- 1.722 archivos / 44,8 MiB elegibles.
Comparado con la primera medición (35 dirs, 185,6 MiB excluidos y 113,8 MiB elegibles), aproximadamente 69,1 MiB menos quedan elegibles para el escaneo/importación.

**Importante:** no cambia el tamaño del clon Git (sigue ~305,4 MiB). No se han medido RAM, CPU/GPU, FPS ni tamaño de exportación. Se necesita un empaquetador que omita material ignorado y separar referencias a otro repositorio para reducir descargas. Los archivos no se han borrado.

El grupo de audio MP3 y OGG sin referencia se mantiene pendiente por licencia/procedencia; no incluirlo automáticamente en la entrega 010A.
