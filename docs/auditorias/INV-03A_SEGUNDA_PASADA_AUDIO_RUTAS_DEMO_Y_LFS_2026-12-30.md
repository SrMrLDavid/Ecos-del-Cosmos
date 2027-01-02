# INV-03A — segunda pasada: rutas reales de audio, aislamiento de demos y recursos LFS — 2026-12-30

> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`
> Head inspeccionado antes de esta ficha: `e7ad5212c9c41b677954f797e2b102a13bab85f8`.
> Alcance: lectura de `project.godot`, `Sonido`, `sonidos.json`, prueba de audio, escenas demo de personaje/nave, marcadores `.gdignore` y árbol Git. No se reprodujo ni escuchó audio; no se ejecutó Godot.

## 1. Corrección de precisión sobre la biblioteca `juego/sounds/`

El comentario de `juego/sounds/.gdignore` afirma que no hay referencias desde scripts, escenas o datos del runtime actual. Una lectura más amplia encontró referencias desde los módulos demostrativos:

- `juego/character/character_audio.gd` precarga pasos, excavación y `multisound.gd`.
- `juego/character/character.tscn` incorpora ese script y tres sonidos de waypoint/linterna.
- `juego/ship/ship_audio.gd` precarga sonidos de motor, impactos y `ambient_sounds.gd`.
- `juego/ship/ship.tscn` declara múltiples sonidos bajo `res://sounds/`.

Esto no demuestra que la biblioteca esté conectada al flujo principal de Ecos: `juego/ship/` tiene su propio `.gdignore` que lo marca como código externo/demostrativo, y `project.godot` inicia en `res://escenas/aviso.tscn`, no en las escenas de demostración de personaje/nave. La formulación correcta es: **hay consumidores en demos/prototipos conservados, pero no se ha encontrado evidencia de que formen parte del flujo jugable activo**. No borrar la biblioteca ni retirar su `.gdignore`.

También se debe revisar en una futura limpieza documental el texto del `.gdignore` para que distinga explícitamente “sin consumidores del flujo activo” de “sin referencias en todo el repositorio”.

## 2. Arquitectura de audio realmente conectada al proyecto

El proyecto principal dispone de una puerta de audio central en `juego/scripts/nucleo/sonido.gd`, alimentada por `juego/datos/sonidos.json`. El catálogo contiene:

| Sección | Elementos | Forma de producción |
|---|---:|---|
| Efectos | 11 | 10 recetas sintetizadas y 1 archivo (`sting_salto`). |
| Ambientes | 6 | Recetas sintetizadas/procedurales. |
| Música | 2 | Archivos OGG: `ambiente_origen.ogg` y `tema_cinematica.ogg`. |

El sistema declara buses separados para música, ambiente, efectos e interfaz, voces múltiples, fundidos, persistencia entre escenas, atenuación y silencio en segundo plano. Es una arquitectura aprovechable y más completa que una colección de llamadas sueltas a reproductores.

Los archivos `juego/audio/sting_salto.ogg`, `ambiente_origen.ogg` y `tema_cinematica.ogg` sí están conectados directamente al catálogo JSON. Además, `mundo_jugable.gd` carga explícitamente `eco_recogido.ogg` y `baliza_eco.ogg` para las recogidas y balizas espaciales. Quedan `burbuja.ogg` y `pulso_eco.ogg` sin consumidor confirmado en esta pasada; no clasificarlos todavía como huérfanos.

## 3. Pruebas: qué certifican y qué no

`juego/pruebas/prueba_audio.gd` verifica estructura de buses, generación finita, niveles RMS/picos, continuidad de bucles, firmas espectrales, determinismo, mezcla y secuencia de reproducción. Sin embargo, el propio test declara que se ejecuta con controlador `Dummy` y que nadie ha oído las muestras.

Por tanto:
- Sí hay pruebas numéricas/estructurales automatizadas del subsistema.
- No hay certificación auditiva de timbre, naturalidad, fatiga, volumen percibido ni adecuación artística.
- El catálogo incluye una nota expresa de que el PO debe afinarlo escuchando; las recetas actuales son borradores.
- Esta distinción encaja con la preferencia del proyecto: sonidos orgánicos, contextuales, variados y no molestos; no aprobar efectos solo porque pasen el test matemático.

La próxima validación auditiva debe generar un paquete corto de muestras normalizadas, con nombre, semilla, volumen, versión y contexto de uso, para que el PO pueda compararlas en lugar de probar el catálogo entero de golpe.

## 4. Pistas MP3: duplicación y derechos

En `juego/audio/` aparecen cinco MP3. La comparación de SHA Git muestra que `Bach.mp3` y `sound.mp3` son exactamente el mismo blob (`bde0f8ffef992a98a27f566145da4472b04e9c44`), por lo que son duplicados byte a byte. También están `Mountains.mp3`, `TheGreatGigInTheSky.mp3` e `interstellarPiano.mp3`. Ninguno de los cinco aparece en el catálogo de música del runtime principal.

No se identificó en esta revisión una licencia/permiso verificable para las grabaciones. El nombre “Bach” no basta para asumir que la grabación sea de dominio público: composición y grabación son derechos distintos. Mantener los cinco MP3 fuera de cualquier build/publicación hasta documentar titular, grabación, licencia y alcance de uso. El duplicado puede registrarse como redundancia, pero no eliminarlo todavía.

## 5. Audio de Thrive conservado bajo `juego/assets/sounds/`

El árbol contiene 64 archivos de audio bajo `juego/assets/sounds/`. El directorio está dentro de `juego/assets/.gdignore`, que declara el conjunto como material externo/experimental no perteneciente al runtime activo. Los archivos multimedia de muestra aparecen como punteros LFS (por ejemplo `awakening-theme-1.ogg`: objeto de 3.013.483 bytes). No son archivos OGG completos en el blob Git, y no se deben copiar/importar en bloque.

Este conjunto pertenece al lote de recursos externos conservados junto a otros materiales de `assets/`; antes de reutilizar cualquier sonido hay que resolver procedencia/licencia y comprobar la disponibilidad del OID. No se ha oído ni caracterizado el audio.

## 6. Modelos y arte conceptual: estado confirmado y límites

- `juego/assets/concept_art/` contiene 33 imágenes más 33 sidecars `.import`. Los blobs de imágenes consultados son punteros LFS; el ejemplo `Bioluminescent Corals.png` declara 18.476.048 bytes y OID SHA-256 `09ead1d23c2e6ab7e08acfb3891c42e76a909d783436b6ff46ea0d8833b3fa6e`.
- `juego/assets/models/` contiene 377 blobs entre fuentes de modelo, escenas, materiales, formas y metadatos. Se comprobó un GLB adicional, `Tree01.glb`, como puntero LFS con tamaño declarado 165.200 bytes.
- Ambos conjuntos están bajo `juego/assets/.gdignore`: son biblioteca aislada, no recursos importados automáticamente al runtime actual.
- Las imágenes no se visualizaron y los modelos no se descargaron; no se atribuye calidad, estilo, contenido visual ni compatibilidad a partir del nombre.

Los conteos anteriores se deben tratar como inventario de blobs/rutas, no como cantidad de assets listos para usar.

## 7. Decisiones y acciones pendientes

1. Conservar sin cambios las bibliotecas aisladas `assets/`, `sounds/`, `ship/`, `textures/`, `materials/` y `shaders/`.
2. No incorporar los MP3 sin autorización verificable; mantener constancia de los dos duplicados exactos.
3. Mantener `Sonido` + `sonidos.json` como arquitectura activa a evaluar, pero planear escucha humana antes de declarar aprobado el sonido.
4. Rastrear consumidores de los cuatro OGG de Ecos aún no vinculados al catálogo y diferenciar “sin referencia hallada” de “huérfano confirmado”.
5. Verificar objetos LFS de los activos seleccionados antes de descargarlos; un puntero Git no es el recurso binario.
6. Seguir con el inventario de texturas PBR, shaders y materiales de la ruta activa y mapear escenas/scripts consumidores; no activar los 257 archivos de `juego/shaders/` en bloque.

## 8. Referencias de evidencia

- `juego/project.godot`: escena inicial y autoloads del proyecto.
- `juego/scripts/nucleo/sonido.gd`: buses, API, carga de recetas y reproducción.
- `juego/datos/sonidos.json`: 11 efectos, 6 ambientes, 2 pistas musicales.
- `juego/pruebas/prueba_audio.gd`: criterios automatizados y limitación de audio Dummy.
- `juego/character/character_audio.gd`, `juego/character/character.tscn`: referencias de demo a `sounds/`.
- `juego/ship/.gdignore`, `juego/ship/ship_audio.gd`, `juego/ship/ship.tscn`: módulo de nave aislado y referencias de demo.
- `juego/assets/.gdignore`, `juego/sounds/.gdignore`: política de conservación/aislamiento.
