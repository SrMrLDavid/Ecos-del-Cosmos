# Plan activo — main, contacto cinematográfico, localización, Rust y limpieza de arquitectura

**Corte:** 27-dic-2026. **Rama:** main. **Estado:** en desarrollo; 010A aún no aceptada.

## Punto de partida verificado
- HEAD antes del trabajo: `ed660b10c9b0a54e4ac6a5457e7e685297f3b273`.
- Respaldo conservado: `respaldo/main-antes-integracion-20261226`.
- Main abría una demo llamada Destructible terrain y no el flujo de Ecos del Cosmos.
- La curva etiquetada como impacto llegaba casi a tangencia: `radio_objetivo + 0.95 × radio_impactor`; el test aceptaba distancia hasta radio combinado +0.2.
- El catálogo ya distingue impacto protoplanetario, encuentro cercano y ausencia de gran colisión. Un sobrevuelo es válido cuando ese evento se selecciona, pero la cinemática debe identificarlo claramente.
- La carpeta juego mezcla código propio con Thrive, OpenSpore/Bevy, Unity, destructible-terrain y un experimento de voxels/Rust. No borrar el material sin revisar procedencia.

## Cambios aplicados en main
1. `48664b7797031001fa65134339f59827db4c2647`: se restaura `juego/project.godot` a Ecos del Cosmos, Godot 4.7.2 Compatibility y escena `res://escenas/aviso.tscn`; la trayectoria de impacto ahora termina dentro de la superficie y reduce la componente lateral; las pruebas exigen penetración visible en vez de mera tangencia. Se añadió un rótulo que distingue impacto, encuentro cercano y ausencia de gran colisión.
2. `45036fefa37d533e142ff926bde227535510f756`: se añade preferencia de idioma, Localizacion, CSV propio, selector en Opciones y traducción inicial de menú y panel de opciones a español, inglés y chino simplificado.
3. `9d81729c533217a66763388a72eee457b3bb2a8f`: se registra CSV en la configuración de Godot y se traducen los rótulos de los eventos de la cinemática.

## Lotes pendientes
- Lote 4: **completado en main** — normas globales, protocolo, plantilla, inventario externo, README, Colmena y workflow Godot 4.7.2 con captura de apertura.
- Lote 5: **completado para la incidencia de contacto del 27-dic** — importación, pruebas, smoke test, Compatibility y capturas revisadas sobre SHA `62d0f6e`. La ampliación multi-semilla y el catálogo de meteoritos/asteroides siguen en AUD-053.
- Lote 6: pendiente — traducir gradualmente menús restantes, pausa, HUD, controles, editor y diálogos. Las traducciones iniciales no significan que todo el juego esté localizado.
- Lote 7: pendiente — auditoría de código de main, perfilado y optimización incremental; separar módulos externos. No hacer limpiezas masivas.
- Lote 8: futuro — prototipo medido de GDExtension solo si se detecta un cuello de botella claro. GDScript sigue como capa principal.

## Rust: decisión técnica provisional
No convertir el juego entero a Rust. Godot oficialmente soporta GDScript, C# y C++ vía GDExtension; Rust usa bindings comunitarios. godot-rust 0.5.4 añadió API 4.7, por lo que se puede investigar sobre Godot 4.7.2, pero requiere pruebas propias y builds para cada plataforma.
- Candidatos solo tras perfilado: generación masiva de datos/terreno, consultas espaciales, pathfinding o simulación paralela de poblaciones.
- Requisitos: benchmark frente a GDScript, fallback funcional, integración pequeña, CI para Windows y Android, coste de memoria y tiempo de compilación medido.
- No activar OpenSpore/Bevy ni voxel_native como dependencias del juego.

## Validación requerida
- Importación Godot 4.7.2 en la configuración principal.
- Pruebas de cinemática: impacto con solapamiento claro; encuentro cercano separado; misma semilla reproduce el mismo evento.
- Localización: CSV importado, traducciones es/en/zh_CN, fallback automático y preferencia persistente.
- Smoke test, pruebas dirigidas y captura visual 1280×720 en Compatibility.
- El PO debe probar visual, audio, controles, guardados y rendimiento en su PC Radeon y Moto G54. CI no reemplaza estas pruebas.

## Bloqueos y fuera de alcance
- No iniciar 010B ni Entrada 011 antes de la aceptación expresa de 010A.
- No borrar ramas/PR ni fusionar.
- No confundir el permiso de ChatGPT para trabajar en main con permiso automático de Claude.
- No entregar ZIP grande por chat.


## Continuidad — aislamiento de directorios externos para importación de Godot (26-dic-2026)

El primer workflow main `51995524842` sobre SHA `9f16926...` quedó cancelado al ser reemplazado por nuevos pushes mientras se atascaba en el import de recursos. El siguiente `51996235716` sobre `b17bdfb...` seguía demasiado tiempo en el paso de importación. No se ha registrado aún fallo de GDScript: las pruebas ni siquiera habían empezado.

Se añadió `.gdignore` en lotes separados para mantener fuera del escaneo del proyecto activo estos directorios externos/experimentales, conservándolos íntegros en Git: `assets`, `addons`, `program`, `ui_widgets`, `editor`, `samples`, `shaders`, `thirdparty`, `demo`, `solar_system`, `camera`, `ship`, `gui`. Los directorios `third_party`, `EquipoSinNombre`, `src`, `engine`, `lib`, `locale`, `Rust`, `project`, `ProjectSettings` y `.github` ya estaban excluidos en lotes anteriores. No se borró material ni se cambió su licencia.

HEAD actual de main en este corte: `120cd0d79a4a623d0d76532a4d376a784b9862d9`. Workflow nuevo `51997554907` (run 4) en cola/in progress; verificar el resultado de importación, pruebas y captura antes de entregar al PO.


## Continuidad — corrección del contacto y entrega desde main (27-dic-2026)

**HEAD listo para descargar:** `0747528fbe79d59e944a576ca4bc3acb63f05e0a`.
**Respaldo previo al lote:** `respaldo/main-antes-fix-impacto-frontal-20261227` → `06ac4b02f5fb90fd08d4857a2c031f072b3f6572`.

### Incidencia reportada por el PO
El PO observó dos aperturas en las que un protoplaneta parecía rozar el mundo y pasar de largo. La inspección de la captura anterior confirmó que el impactor quedaba parcialmente oculto detrás del planeta. El cálculo anterior tenía solapamiento geométrico, pero la aproximación no se leía como contacto en pantalla.

### Corrección implementada
- `3281507de17f97071533c02a807ac7c7c8a169a0`: trayectoria del impacto redirigida hacia el hemisferio que mira a cámara; se conserva el punto de partida orbital, pero el tramo final entra en la superficie. El solapamiento de diseño sube a 1.25 radios del impactor, por lo que el centro cruza la superficie objetivo en el punto final. Se añadieron pruebas de penetración real y alineación con cámara.
- `0747528fbe79d59e944a576ca4bc3acb63f05e0a`: se mantiene la captura visual con el conjunto de 16 marcas que exige el workflow; el test funcional sigue usando el instante 24.48 para comprobar la penetración profunda.
- Capturas revisadas del artefacto `17996321299`: en `24.45` el impactor está claramente superpuesto sobre la cara visible del planeta; en `24.5` comienza la fractura; en `26.0` se ven eyecciones alrededor del remanente. Esto elimina el efecto de “pasar por detrás” que originó el reporte, en la semilla visual 741.
- Workflow Godot 4.7.2 run `52160152235`, sobre el HEAD `0747528...`: **success** en importación, pruebas de cinemática/localización/entrada, smoke test, render Compatibility, 16 capturas y post-checkout. Las pruebas nuevas verifican que el centro del impactor atraviese la superficie y que el contacto ocurra en el hemisferio visible.
- La primera ejecución intermedia `52159812617` falló únicamente porque se añadió una captura redundante (17) sin actualizar el contador (16); se retiró esa marca y la ejecución final del HEAD actual pasó.

### Estado de la carpeta juego/
- El commit `ed660b10...` llamado `N1` añadió 246 archivos C# a `juego/EquipoSinNombre/` (bibliotecas del proyecto Thrive, con licencia MIT identificada en su subárbol), no una implementación directa de mecánicas de Ecos. Se conserva como referencia; no se compila ni se enlaza automáticamente al juego.
- `juego/Cargo.toml` raíz corresponde a OpenSpore/Bevy (GPL-3.0-or-later) y requiere recursos originales de Spore; no es el runtime Godot de Ecos. `juego/Rust/voxel_native` es otro experimento GDExtension separado. I, Voyager, Unity, demos de terreno/voxels y otros prototipos permanecen aislados mediante `.gdignore` y/o fuera de la escena de inicio.
- No integrar masivamente estas carpetas. Cualquier función útil se debe reimplementar/adaptar de forma selectiva después de comprobar licencia, dependencias, API, compatibilidad y mejora medible. La lista de procedencia está en `docs/INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md`.

### Lenguajes, optimización y localización
- GDScript sigue siendo la capa principal. Godot documenta GDScript, C# y C++/GDExtension como lenguajes oficiales; Rust se integra mediante bindings comunitarios. `godot-rust 0.5.4` añade nivel API Godot 4.7, pero aún exige builds y pruebas propias. No se migra todo el proyecto.
- Próximo proceso: perfilar primero CPU/GPU/memoria; optimizar algoritmos, asignaciones, generación, nodos, LOD, pooling y cachés. Solo un cuello de botella medido puede justificar un prototipo Rust opcional con fallback GDScript.
- Localización propia actual: español, inglés y chino simplificado para menú, opciones y etiquetas de eventos; el resto de la interfaz/scripts aún no está completamente traducido.
- Durante la primera importación limpia, Godot imprime avisos transitorios de que todavía no encuentra los recursos `.translation` antes de completar el escaneo/import. El smoke test y las pruebas de idioma posteriores a la importación pasan; conviene revisar ese arranque de importación para evitar ruido, pero no bloquea el build actual.

### Intervención del PO y límites
- **El HEAD `0747528...` está listo para que el PO lo descargue desde la rama `main` y pruebe la colisión.** No se adjunta ZIP de proyecto; el repositorio es el canal de entrega.
- Prueba solicitada: iniciar una partida nueva y observar el impacto protoplanetario cuando la etiqueta diga “IMPACTO PROTOPLANETARIO”; comprobar que el cuerpo entra claramente en el planeta y que la superficie se fragmenta. Comparar con “ENCUENTRO CERCANO · SIN CONTACTO”, que debe pasar separado. Escuchar el audio real y probar en Windows/Radeon y Moto G54.
- CI y capturas de Linux no sustituyen la revisión física. No declarar 010A aceptada ni iniciar 010B/011 hasta la confirmación expresa del PO.


## Continuidad — corrección de alineación de cámara en el contacto (27-dic-2026)

**Auditoría:** `docs/auditorias/AUDITORIA_ALINEACION_CAMARA_IMPACTO_MAIN_2026-12-27.md`.
**Respaldo previo:** `respaldo/main-antes-alineacion-camara-impacto-20261227`.
**Último SHA de código:** `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`.
**Último commit documental:** `c1a002c8f4e2d2ee7a793b67d9adea243d0905d7`.

### Hallazgo y corrección
La transición llamaba a `_activar_colision(true)` antes de que `_mover_camara()` actualizara la cámara al encuadre de impacto. `_direccion_frontal_camara()` leía la posición antigua de la fase orbital; el vector heredado difería ~26,9° del vector previsto al contacto. Ahora la dirección usa la interpolación prevista en `T_PRIMER_CHOQUE`, derivada de las constantes de fase.

La prueba de fases reproduce la cámara anterior, comprueba el eje de trayectoria y el punto final, y exige alineación ≥0,98. El test también tipa explícitamente como `float` el resultado de la llamada dinámica para cumplir el modo de advertencias como errores de Godot 4.7.2.

### Validación al corte
- `52164905057` falló al analizar el test en SHA `8263ec3...` por inferencia Variant; no alcanzó a ejecutar la suite. Corregido en `d1645aa...`.
- `52165055086` y `52165089495` se cancelaron por pushes posteriores.
- `52165093817` **SUCCESS** sobre SHA `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`: importación, pruebas, smoke test, Compatibility y 16 capturas completados; `RESULTADO fallos=0`, `APERTURA_VISUAL_OK`, 1995 fotogramas. Artefacto `17998590444` revisado manualmente en los cuadros de aproximación, contacto, fractura y dispersión.
- No atribuir el éxito de `52160152235` (SHA anterior `0747528...`) a este nuevo cambio.

### Próximos pasos
1. Confirmar workflow y capturas del SHA `62d0f6e...`; corregir cualquier fallo antes de avanzar.
2. Probar varias semillas para distinguir impacto, encuentro cercano y ausencia de gran colisión.
3. Mantener pendientes las pruebas físicas/auditivas del PO en Windows/Radeon y Moto G54.
4. Continuar Lote 6 de localización y Lote 7 de auditoría/perfilado; no iniciar migración Rust sin cuello de botella medido.
5. 010B y Entrada 011 siguen bloqueadas hasta aceptación expresa de 010A.


**Cierre del bloque de alineación (27-dic):** el contacto de la semilla visual 741 quedó validado por CI y revisión del artefacto. Esto no completa AUD-053 ni 010A: faltan pruebas de varias semillas/eventos, catálogo de meteoritos/asteroides y destino detallado del impactor, además de prueba física/auditiva del PO.


## Continuidad — reconciliación 010A.6.x + main + N1 + optimización (27-dic-2026)

**Auditoría:** `docs/auditorias/AUDITORIA_RECONCILIACION_010A6X_MAIN_N1_Y_RECURSOS_2026-12-27.md`.
**Diseño de colisiones:** `docs/DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md`.
**Optimización:** `docs/PLAN_OPTIMIZACION_ESPACIO_RAM_CPU_GPU_2026-12-27.md`.
**Respaldo:** `respaldo/main-antes-integracion-010A6X-N1-optimizacion-20261227`.

### Estado recuperado de 010A.6.x
- Última subentrega identificada: 010A.6.2, PR #62, HEAD `fb8315626f5396ea8c324c5870e4b14f566e598f`.
- PR #62 y sus CI históricas pasaron en ese HEAD; paquete fuente de 274 archivos, sin ejecutable Windows/APK verificado.
- La cadena de colisión #67 reporta CI y paquete success sobre `008d9b05af8053dcb47027e43d99e7274ce22c26`, pero su propia documentación reconoce que todavía no es destrucción planetaria completa.
- No crear numeración nueva sin decisión del PO. Siguiente lote: reconciliación global 010A.6.x sobre main, conservando los cambios adicionales de main y portando funciones útiles de la cadena 010A.

### Lotes nuevos
1. Inventariar todas las funciones/escenas de main y clasificarlas como funcional probada, implementada sin prueba, incompleta, solo referencia externa o sin verificar.
2. Reconciliar 010A.6.1/.6.2: audio, entrada, UI, carga, apertura, microcinemática y primera división. No reemplazar archivos completos de main por ramas anteriores.
3. Desarrollar el catálogo ampliado de eventos cósmicos y un modelo determinista de masa/destinos; diferenciar planeta con biosfera de mundo virgen.
4. Estudiar Spore por categorías y extraer comportamientos/conceptos; reimplementar con código/recursos originales y licencia limpia.
5. Auditar directorios no ignorados y reducir el escaneo de Godot en lotes pequeños. Las seis nuevas carpetas documentales/demo ya tienen `.gdignore`; queda pendiente el recálculo exacto de bytes y CI.
6. Ampliar el laboratorio para medir RAM, carga y p95; no migrar a Rust sin perfilado.
7. Reconciliar el paquete fuente y la guía de prueba para Puerta A. No iniciar 010B/Entrada 011 antes de aceptación expresa.

### Permiso actualizado
El PO autorizó directamente a ChatGPT y Claude a escribir en main el 27-dic-2026. Se reflejó en `AGENTS.md`, `CLAUDE.md` y el Protocolo operativo. Siguen prohibidas las fusiones/cierres de PR, borrados y reescritura de historia sin autorización separada.

- Aislamiento documental/demo validado: 35 `.gdignore`, 11.369 archivos / 185,6 MiB fuera del escaneo y 1.959 archivos / 113,8 MiB elegibles; workflow `52171461963` success sobre SHA `6b40a702...`. El tamaño del clon Git no cambia.
- Índice de estudio Spore creado: `docs/ESTUDIO_REFERENCIAS_SPORE_POR_SISTEMAS.md`.

- Cobertura de pruebas main: [matriz](MATRIZ_COBERTURA_PRUEBAS_MAIN.md). Se detectaron 39 archivos en `juego/pruebas/`; la CI se amplió para ejecutar las pruebas SceneTree activas y cuatro pruebas Node mediante runner. `prueba_jugable.gd` queda como prueba de prototipo de superficie archivado, no como gate de ORIGIN 001.

- Matriz funcional creada: `docs/MATRIZ_INTEGRACION_FUNCIONAL_MAIN_010A_REFERENCIAS.md`. Usarla como checklist vivo: ninguna función útil de main se pierde, ninguna referencia externa se integra sin licencia/contrato/prueba/medición.


## Recursos externos y Planet LOD — 27-dic-2026

- Auditoría: `docs/auditorias/AUDITORIA_RECURSOS_PESADOS_Y_REFERENCIAS_2026-12-27.md`.
- Se examinaron 56 scripts, 10 escenas y 8 catálogos; se mantuvieron los cinco OGG con consumidores reales y DejaVuSans usado por HUD.
- Planet LOD quedó aislado como referencia en `juego/referencias_externas/planet_lod/`: quadtree, pooling, split-budget, culling y origin-shifting son aprendizajes potenciales para ORIGIN 002, no implementación activa.
- Se añadieron siete `.gdignore` para assets externos. El proyecto queda con 44 carpetas ignoradas, 254,7 MiB excluidos y 44,8 MiB elegibles; el clon no cambia.
- La cinemática ahora detiene y vacía su AudioStreamPlayer al salir; el test de fases tiene opción `audio_desactivado` para no abrir playback real en un test de geometría. Falta revisar CI nueva y confirmar ausencia de retenciones.


## Addendum — paquete fuente y criterio de aceptación, 28-dic-2026

La afirmación histórica de este plan de que no se adjuntaba ZIP correspondía al corte inicial del documento. Desde el run `52200553840` existe un ZIP fuente generado por CI, con documentación, README, manifiesto, checksum lateral y verificación tras extracción. No se adjunta ejecutable Windows ni APK; el paquete es un proyecto Godot 4.7.2 para importar. El paquete del SHA `be8f665` no incluye la documentación multicuerpo añadida en el commit `66af633`; el siguiente run de CI regenerará el ZIP para el HEAD actualizado.


## Addendum — recálculo del estado de .gdignore — 29-dic-2026

Recuento recursivo del árbol main SHA a09e6102446679c040c282407b2ab6171a47163c, con 13.357 archivos (blobs) bajo juego/ y 44 marcadores .gdignore:

- Bajo los 44 directorios ignorados: **11.593 archivos**, 254.661.547 bytes (254,66 MB decimales / 242,86 MiB).
- Fuera de esos directorios: **1.764 archivos**, 59.432.333 bytes (59,43 MB decimales / 56,68 MiB).
- Total sumado desde tamaños de blobs: 314.093.880 bytes (314,09 MB / 299,54 MiB).

Frente al corte del 27-dic descrito arriba (11.620/1.722), este árbol contiene 15 blobs más en total; el conteo bajo carpetas ignoradas baja 27 y el elegible sube 42. No se ha hecho en esta pasada un diff path-by-path de los 69 movimientos netos de clasificación para atribuir cada cambio. Las cifras de bytes son sumas de tamaños de blobs, no tamaño del clon comprimido, descarga Git, caché .godot, tiempo de importación ni consumo de RAM/FPS. La política continúa: cada .gdignore es cuarentena temporal y no descarte. El nuevo inventario debe guiar una revisión de procedencia/licencia y destino, nunca una eliminación masiva.
