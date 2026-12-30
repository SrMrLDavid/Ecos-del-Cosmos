# INV-03F — Archivos de audio sin consumidor confirmado: burbuja y pulso del Eco

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (abierta, draft; sin fusionar)  
> Método: inspección de las entradas de audio, sidecars de importación, catálogo activo, puerta única de reproducción, escenas de la superficie, pruebas/herramientas de audio y módulos históricos seleccionados. No se reprodujeron ni decodificaron los dos OGG.

## 1. Conclusión

`juego/audio/burbuja.ogg` y `juego/audio/pulso_eco.ogg` existen como archivos binarios normales versionados en Git, con sidecars `.import` de Godot. En las rutas de juego y herramientas examinadas **no se localizó un consumidor explícito** de ninguno de los dos.

No se clasifican como basura ni como huérfanos definitivos. El repositorio contiene material histórico, escenas de demostración, archivos experimentales y módulos que no forman parte del arranque actual. La ausencia de coincidencias en el conjunto de archivos inspeccionado no demuestra que nunca se hayan usado ni descarta que se consuman por una ruta dinámica no encontrada en esta pasada.

Su nombre sugiere dos papeles posibles dentro del vocabulario sonoro del proyecto:
- burbuja: candidato para ambientes de poza/fumarola o sonidos de pequeñas burbujas;
- pulso_eco: candidato para la señal narrativa y mecánica del Eco.

Estas son hipótesis de clasificación para una futura escucha, no usos confirmados.

## 2. Identificación exacta de los archivos

| Archivo | Tamaño Git | SHA del blob Git | Sidecar `.import` | Estado |
|---|---:|---|---|---|
| `juego/audio/burbuja.ogg` | 4.327 bytes | `a82e971cbaf87dfdc2c3257ed5993fbe615a3867` | `burbuja.ogg.import`, SHA `4c4e76379e3aa11eed34fad1fb42db2aa38e79a4` | Archivo presente, importador Ogg Vorbis. Consumidor no localizado. |
| `juego/audio/pulso_eco.ogg` | 25.686 bytes | `9594ea352b84d71b64a17667145ded5526b8f084` | `pulso_eco.ogg.import`, SHA `d8091f95ad58ddef4c8089fa2559a0518104e1a3` | Archivo presente, importador Ogg Vorbis. Consumidor no localizado. |

Los sidecars registran `source_file` como `res://audio/<archivo>` y el destino esperado bajo `res://.godot/imported/`. Eso demuestra que Godot tiene metadatos de importación para ambos; **no demuestra que una escena o script los reproduzca**.

Los tamaños y SHA son del blob Git original. No son duración, tasa de muestreo, tamaño decodificado ni huella acústica. No se verificaron códec interno, duración, canales ni volumen.

## 3. Relación con la arquitectura de sonido actual

### 3.1 Puerta única y catálogo

`juego/scripts/nucleo/sonido.gd` declara una puerta única de reproducción:
- `Sonido.efecto(id)` busca el ID en `datos/sonidos.json`;
- `Sonido.generar_efecto(id)` carga un archivo solo cuando la receta activa contiene el campo `archivo`, o sintetiza el efecto cuando contiene parámetros;
- la precarga recorre los efectos declarados en el catálogo;
- ambientes y música se obtienen también desde las secciones del mismo catálogo.

`juego/datos/sonidos.json` solo declara un efecto basado en archivo, `sting`, que apunta a `res://audio/sting_salto.ogg`. La música apunta a `ambiente_origen.ogg` y `tema_cinematica.ogg`. No aparecen entradas para `burbuja.ogg` ni `pulso_eco.ogg`.

Las recetas de ambiente sí incluyen una capa de tipo `burbujas` en algunos hábitats; esa capa se genera mediante `Sintesis`. La receta de efecto `pulso` también se sintetiza mediante parámetros. La coincidencia semántica entre nombres/recetas no significa que los OGG sean duplicados exactos ni que el catálogo los haya sustituido; no se comparó su forma de onda.

### 3.2 Rutas activas y demostrativas revisadas

| Ruta inspeccionada | Archivos de audio que sí aparecen explícitos | `burbuja.ogg` / `pulso_eco.ogg` |
|---|---|---|
| `sonido.gd` + `datos/sonidos.json` | `sting_salto.ogg`, `ambiente_origen.ogg`, `tema_cinematica.ogg` | No aparecen en el catálogo ni en las cargas que dependen de él. |
| Cinemática de apertura | `tema_cinematica.ogg` a través del catálogo | No localizados. |
| Etapa Protocélula | Efectos y ambientes por receta; `ambiente_origen` para música | No localizados como archivos. |
| Módulo de superficie `mundo_jugable.gd` | `eco_recogido.ogg`, `baliza_eco.ogg` | No localizados; la escena utiliza otros dos archivos explícitos. |
| Prueba `prueba_audio.gd` | Prueba recetas, buses, efectos, ambientes y música | No aparecen. |
| Herramienta `exportar_audio.gd` | Exporta a WAV recetas sintetizadas de efectos y ambientes | No exporta estos OGG; omite efectos que ya traen un archivo. |
| Escenas actuales `vitrina`, `vitrina_comer`, `planeta_lab`, `lab_rendimiento` | Sin referencia explícita en el archivo de escena | No localizados en esos puntos de entrada. |

### 3.3 Módulo de audio histórico GENESIS 023

Se revisaron `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/audio_notas.gd`, `data/audio_notas.json`, `ecos_3d.gd` y `eco_naciente.gd`.

Ese sistema histórico se describe a sí mismo como “audio procedural por notas (sin archivos de audio)”: crea un `AudioStreamGenerator`, carga perfiles/escalas desde JSON y produce notas/secuencias desde otros módulos. `ecos_3d.gd` llama a `tocar_nota`, `tocar_secuencia` y `set_capas` en ese módulo; no se localizaron referencias a estos OGG.

Por lo tanto, GENESIS 023 explica una línea histórica de audio procedural y musical, pero no atribuye el origen ni el consumidor de `burbuja.ogg` o `pulso_eco.ogg`.

## 4. Relación con el concepto del Eco y los ambientes

`docs/DISENO_Origen_Eco.md` establece que una señal sonora antigua despierta la vida, y `docs/DISENO_PROTOCELULA.md` describe pulsos periódicos del Eco, percepción por mecanorreceptores y sintonía posterior a la división. Esto vuelve a `pulso_eco.ogg` un candidato temático razonable para escuchar junto al efecto `pulso` actual.

A la vez, el catálogo actual incluye recetas de burbujas para fumarola hidrotermal, pozas termales, océano bajo hielo, pozas de marea y gotas atmosféricas. Eso vuelve a `burbuja.ogg` un candidato razonable para comparar con el generador de burbujas.

La relación entre concepto y archivo aún no está confirmada. No debe escribirse en la Colmena que esos sonidos “son el pulso narrativo” o “el sonido de las burbujas” hasta comprobar autoría, escucha, duración, mezcla y contexto de uso.

## 5. Qué falta para cerrar su clasificación

1. **Inspección de archivo:** decodificar metadatos técnicos (duración, frecuencia de muestreo, canales, bitrate) y validar que ambos OGG abren sin error.
2. **Audición humana:** escuchar nivelado junto a las recetas actuales de `pulso` y `burbujas`, sin normalizar de manera que se escondan diferencias de volumen de origen.
3. **Procedencia:** localizar autor, origen y permiso/licencia de cada archivo antes de distribuirlos.
4. **Búsqueda histórica:** revisar commits/ramas antiguas y bitácoras relacionadas con la incorporación original de estos dos archivos.
5. **Decisión de diseño:** asignar un ID semántico solo después de la escucha y decidir si se mantienen como sonidos de archivo, se adaptan o se reemplazan por una receta original mejor.

La preferencia de diseño ya documentada sigue vigente: sonido orgánico, natural, variado y coherente con el entorno; evitar beeps sintéticos genéricos, repeticiones molestas o volumen excesivo.

## 6. Herramienta de escucha que ya existe

`juego/pruebas/exportar_audio.gd` ofrece una herramienta headless para exportar a WAV las recetas sintetizadas del catálogo, para que el equipo de desarrollo las escuche localmente. No exporta los OGG de origen y omite entradas con `archivo`.

Para una futura sesión comparativa, el paquete de escucha debería incluir:
- los archivos originales `burbuja.ogg` y `pulso_eco.ogg`;
- muestras WAV de las recetas actuales `pulso` y ambientes que contienen `burbujas`;
- una tabla con ID, fuente, semilla, duración, pico/RMS, volumen de reproducción y contexto.

No se generó ese paquete porque no se ejecutó Godot ni se reprodujeron/decodificaron los archivos en esta sesión.

## 7. Evidencias textuales examinadas

| Archivo | SHA Git abreviado |
|---|---|
| `juego/audio/burbuja.ogg` | `a82e971cbaf8` |
| `juego/audio/burbuja.ogg.import` | `4c4e76379e3a` |
| `juego/audio/pulso_eco.ogg` | `9594ea352b84` |
| `juego/audio/pulso_eco.ogg.import` | `d8091f95ad58` |
| `juego/scripts/nucleo/sonido.gd` | `87fcf3714849` |
| `juego/datos/sonidos.json` | `6f560d91c526` |
| `juego/scripts/etapas/superficie/mundo_jugable.gd` | `e796138ad681` |
| `juego/pruebas/prueba_audio.gd` | `f6a3b0494277` |
| `juego/pruebas/exportar_audio.gd` | `1f9368b8cd35` |
| `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/audio_notas.gd` | `ecfeba423825` |
| `archivo/GENESIS/proyecto_entrada_023/data/audio_notas.json` | `cf16dfa10dba` |
| `archivo/GENESIS/proyecto_entrada_023/scenes/modulos/ecos_3d.gd` | `a32742cf2cfe` |
| `archivo/GENESIS/proyecto_entrada_023/scenes/eco_naciente.gd` | `e09d877dfb58` |
| `docs/DISENO_Origen_Eco.md` | `d7a018421105` |
| `docs/DISENO_PROTOCELULA.md` | `7ad9de9d0f60` |

## 8. Estado de esta entrega

**Completado:** identificación de ambos blobs y sidecars; contraste con el catálogo y puerta activa de sonido; revisión del consumidor de superficie y de las pruebas/herramientas; comparación con el módulo de audio histórico GENESIS 023 y la documentación del Eco.

**Pendiente:** búsqueda histórica ampliada; decodificación y audición humana; verificación de procedencia/licencia; decisión semántica y de integración.

**Estado final de ambos archivos: conservados, presentes, importables por su sidecar, pero sin consumidor actual confirmado en las rutas inspeccionadas.** No se borraron, movieron, cambiaron de nombre ni agregaron al catálogo.
