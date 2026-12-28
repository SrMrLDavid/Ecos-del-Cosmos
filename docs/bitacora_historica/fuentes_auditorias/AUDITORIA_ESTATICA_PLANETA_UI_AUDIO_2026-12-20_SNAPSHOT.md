<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_ESTATICA_PLANETA_UI_AUDIO_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: c4a6a60fe2a3f49e53bf29fdb9502df21a759617. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría estática de planeta, superficie, interfaz y audio — Ecos del Cosmos

**Corte:** 2026-12-20  
**Base principal:** `main`.  
**Tipo:** lectura estática de código, datos y metadatos; no se ejecutó Godot, no se reprodujo audio ni se midió hardware.  
**No se modificó código ni recursos del juego.**

## 1. Archivos inspeccionados

| Archivo | SHA |
|---|---|
| `juego/scripts/planeta/planeta_proc.gd` | `c71d16f71fd3201b7a742e1608c1cd411edd8b8f` |
| `juego/scripts/planeta/formas_planeta.gd` | `dca780716366b329c78cf305c3df0b22becdf9ec` |
| `juego/scripts/etapas/superficie/terreno.gd` | `8a782f94ff4260f1f667d740e5900b3b7ccbc00d` |
| `juego/scripts/etapas/superficie/jugador.gd` | `995f6cb179ebbe6bfd9dc71c9a8283fd18ff88d8` |
| `juego/scripts/etapas/superficie/mundo_jugable.gd` | `d2671e5cae27f09d7376fc194850e512beaef3cb` |
| `juego/scripts/vista/planeta_lab.gd` | `28e5268399822b409428bd643db41b70715c418a` |
| `juego/scripts/nucleo/ajustes.gd` | `b0f70a173e6c8e96ff25354d812b0c960397092f` |
| `juego/scripts/vista/menu.gd` | `f7460a509d76e6dc661755a7049e50f475202e42` |
| `juego/scripts/ui/tema_hud.gd` | `154a43e13a5ee06da33d2eab2b812e939e28f1c7` |
| `juego/scripts/ui/pausa.gd` | `0931871dc62fe314457a8321ccc79fcd627c1df2` |
| `juego/scripts/vista/carga.gd` | `7248493712912032f3516f2ebcf43cba28e014d3` |
| `juego/scripts/vista/carga_lamina.gd` | `1c37f14a08908b0f7f8ed05f8dc5fd609558a628` |
| `juego/scripts/vista/cinematica_inicio.gd` | `667b20ee069ad4181392d19db35414256946b562` |
| `herramientas/componer_sonidos_mundo.py` | consultado en main |
| `herramientas/componer_tema.py` | consultado en main |

## 2. Planeta y superficie

### P-001 — Dos representaciones de planeta con objetivos distintos

- `PlanetaProc` genera un planeta esférico de seis caras, ruido, biomas, nubes, atmósfera y anillos; el cálculo de arrays se ejecuta en un hilo y el montaje de nodos se hace después en el hilo principal.
- `FormasPlaneta` ofrece una ruta de malla/material simplificada para esfera, esferoide, elipsoide, irregular, cristalino cúbico, toroidal ficticio y binario de contacto.
- `PlanetaLab` usa `PlanetaProc`, recorre dos galaxias y 80 sistemas por galaxia, conserva hasta tres muestras por familia planetaria y ofrece rotación/zoom táctil.
- La superficie jugable usa `Terreno` como esfera procedural separada, no la misma malla de `PlanetaProc`. La superficie es una representación reducida de la geografía, no una escala planetaria continua.

**Pendiente:** documentar qué ruta de renderizado es oficial para cada etapa y evitar duplicar mejoras/bugs entre dos constructores.

### P-002 — Selector y renderizado de agua/atmósfera son restrictivos

`PlanetaProc.generar()` representa agua superficial si el planeta es oceánico o si es rocoso con atmósfera N₂/O₂ y temperatura 240–330 K. Esto no modela océanos subsuperficiales en mundos helados ni agua estable bajo otras químicas. Es una regla visual del prototipo, no un modelo completo de habitabilidad.

**Relación:** S-001/S-002 y PR #43. Debe coordinarse con la definición de cinco hábitats de origen.

### P-003 — La superficie jugable es una escala de juego fija

`MundoJugable` usa `RADIO=90`, relieve máximo 11 y ciclo visual de 160 segundos. El HUD presenta gravedad, temperatura, día y lunas del planeta generado; `Jugador` escala gravedad por el dato planetario, pero la multiplica por 1.6 para mejorar sensación. El código comenta que el mundo jugable es una versión a escala reducida.

Esto es una abstracción deliberada del prototipo. Falta definir cómo se conserva la relación con radio, gravedad, relieve, rotación, clima y atmósfera reales cuando se conecte con la superficie planetaria definitiva.

### P-004 — El día jugable comprime el periodo real

`DIA_SEG=160` define la duración de una rotación jugable; el HUD traduce esos 160 s a las horas de rotación del planeta. Es una compresión temporal, no una simulación en tiempo real. Debe quedar documentada como concesión de escala y no confundirse con el periodo físico.

### P-005 — Laboratorio de planetas no es validación exhaustiva

El laboratorio muestrea dos galaxias y 160 sistemas, guarda hasta tres planetas por familia y presenta una muestra aleatoria. No garantiza cobertura de todas las formas, atmósferas, remanentes estelares, extremos de masa ni combinaciones. Sirve como vitrina de exploración, no como prueba científica/estadística.

## 3. Calidad, UI y portabilidad

### U-001 — Auto-calidad no mide realmente la capacidad gráfica

`Ajustes.nivel_auto()` usa nombres de adaptador, si el dispositivo es móvil y número de núcleos:
- reconoce una lista de adaptadores de baja capacidad;
- en móvil elige baja con cuatro núcleos o menos y media con más;
- en PC elige media con cuatro núcleos o menos y alta con más, salvo adaptadores identificados como débiles.

No consulta VRAM, RAM disponible, ancho de banda, resolución, soporte real de características ni FPS sostenido. El Moto g54 tiene más de cuatro núcleos, por lo que la heurística móvil tendería a media, sin evaluar su GPU PowerVR. La detección es punto de partida, no benchmark.

### U-002 — El menú tiene degradación por etapas

El menú construye niebla, luz, partículas, moléculas, destellos y criatura en pasos separados. Si el proceso se cierra durante una etapa gráfica, `Ajustes` la registra y puede omitirla en el siguiente arranque. Es una estrategia de recuperación; hay que comprobar que el jugador puede restaurar las etapas y que no se ocultan elementos de forma permanente por un cierre transitorio.

### U-003 — Diferencia MultiMesh entre menú y etapa celular

El menú evita `MultiMesh` porque el comentario del código advierte que en Compatibility utiliza una textura float que algunos móviles no soportan; crea nodos individuales para las moléculas del fondo. En cambio, `escena_celula` sí crea tres MultiMesh para las 210 moléculas de la simulación. Esto no demuestra un fallo en el Moto g54, pero sí es una inconsistencia que debe validarse en el renderer Compatibility y el dispositivo objetivo.

### U-004 — UI creada por código, con zonas fijas y pruebas táctiles simuladas

`TemaHud` centraliza paneles oscuros, botones, barras y tipografía; las escenas añaden controles táctiles. Hay posiciones y tamaños absolutos en varios paneles, aunque algunos usan anclas. La prueba de render virtual de PR #62 es útil, pero no demuestra tacto real, legibilidad en distintas relaciones de aspecto ni navegación de Android en hardware.

### U-005 — Pausa y telemetría

`Pausa` permite reanudar, cambiar calidad, ajustar volúmenes, volver al menú y mostrar FPS, ms, memoria, nodos y draw calls. Es una fortaleza de observabilidad. Los números solo son útiles como medición si se capturan en dispositivos reales y en escenarios reproducibles.

### U-006 — Cinemática y narrativa aún son provisionales

`cinematica_inicio.gd` contiene una secuencia fija de 40,5 s, fases y frases incrustadas en el script. La señal cósmica, colisión y primer pulso son una propuesta narrativa existente; PR #38 indica que la historia/cinemáticas actuales no son canon final y que deben presentarse alternativas al PO. El contrato futuro de narrativa como datos sigue pendiente.

## 4. Audio: procedencia, síntesis y límites

### A-001 — Los siete OGG de main se generan con scripts propios

`componer_sonidos_mundo.py` y `componer_tema.py` sintetizan audio con NumPy/SciPy y convierten a OGG mediante FFmpeg. No usan muestras de Spore ni bancos externos en el código inspeccionado. Semillas fijas permiten repetir la generación.

Archivos observados en `juego/audio`:

| Archivo | SHA de blob | Tamaño (bytes) |
|---|---|---:|
| `ambiente_origen.ogg` | `57e3e00af5eac80c1664f35a9db5436e2d8927ee` | 161.136 |
| `baliza_eco.ogg` | `37ac58ed468d917c10607d0a70fe604ea7bf1acb` | 23.557 |
| `burbuja.ogg` | `a82e971cbaf87dfdc2c3257ed5993fbe615a3867` | 4.327 |
| `eco_recogido.ogg` | `4c57640ae7d55c486a08ecd038b406b1c148d53a` | 29.200 |
| `pulso_eco.ogg` | `9594ea352b84d71b64a17667145ded5526b8f084` | 25.686 |
| `sting_salto.ogg` | `3086f6fea522bc8f369e05e1372b54d3698931e3` | 38.622 |
| `tema_cinematica.ogg` | `b74bf5b33d33cf9f3d1f34fba9a47edafeb7b64c` | 390.370 |

### A-002 — La síntesis actual es tonal y repetitiva en varios elementos

El generador de sonidos usa campanas sinusoidales con parciales, tonos graves, ruido filtrado y barridos de frecuencia:
- la baliza usa dos notas MIDI que se repiten en un bucle de cuatro segundos;
- la burbuja es un chirrido ascendente de 0,22 s;
- el ambiente combina un drone de 55/82,6/110,3 Hz, ruido filtrado y burbujas sintetizadas;
- el pulso combina golpe grave, ruido filtrado y campana;
- la música de cinemática usa pads, campanas de cristal, bajo, ruido filtrado, barrido tonal y choques sintetizados.

Esto describe la técnica del código; no sustituye una escucha ni permite certificar su calidad. Sin embargo, confirma que el diseño actual se apoya mucho en osciladores/campanas y chirridos, por lo que no debe darse por identidad sonora definitiva. El criterio del PO es sonido orgánico, natural, variado y contextual, evitando pitidos genéricos y bucles repetitivos. La futura dirección debe priorizar texturas naturales/procedurales complejas, capas ambientales, materiales resonantes y variaciones no obvias, sin copiar muestras de Spore.

### A-003 — Audio no validado auditivamente

La auditoría `docs/AUDITORIA.md` del 12-dic indica que los siete OGG no habían sido escuchados. Las pruebas CI posteriores verifican estructura/importación y errores de audio, pero no escuchan ni juzgan timbre, fatiga, mezcla, espacialización o coherencia con el mundo. El PO sigue siendo la puerta de validación auditiva.

## 5. Hallazgos y tareas

| ID | Hallazgo | Estado |
|---|---|---|
| P-006 | Constructor planetario `PlanetaProc` y ruta alternativa `FormasPlaneta` deben tener responsabilidades definidas | Pendiente |
| U-007 | Auto-calidad debe combinar heurística y medición real; no basta número de núcleos | Pendiente |
| U-008 | Contrastar uso de MultiMesh en menú vs escena celular en Compatibility | Pendiente |
| U-009 | Revisar UI en diferentes resoluciones, tacto y Android back | Pendiente |
| A-004 | Rediseñar identidad sonora original para cumplir preferencia orgánica del PO | Pendiente |
| A-005 | Escucha comparativa y validación auditiva de los siete OGG actuales | Pendiente del PO |
| A-006 | Separar narrativa/cinemática como datos y esperar elección del PO sobre canon | Pendiente |

## 6. Límites

- No se reprodujo ningún OGG ni se inspeccionó la forma de onda mediante escucha.
- No se ejecutó el proyecto en Godot 4.7.2.
- No se midió GPU, VRAM, RAM, FPS ni temperatura en PC/Moto g54.
- No se comprobó el input táctil en un dispositivo físico.
- Las conclusiones son estáticas y se deben cruzar con PR #55–#62 antes de decidir cambios.


### A-007 — Menú main conserva dos sonidos automáticos/sintéticos

La lectura completa de `juego/scripts/vista/menu.gd` en main confirma:
- `burbuja.ogg` se reproduce al pulsar botones y al pasar el ratón (con cambios de pitch/ganancia);
- `pulso_eco.ogg` se reproduce automáticamente cada 14–22 segundos;
- `ambiente_origen.ogg` se reproduce en bucle como cama musical/ambiental.

La rama PR #39 (`chatgpt/ORIGIN001-010A-artesanal-v2`) desactiva temporalmente `_sonido()` y retira el pulso periódico, pero sigue abierta/no integrada. Por tanto, main mantiene esos sonidos. El cambio de PR #39 es una mitigación experimental coherente con la preferencia del PO, no una solución final aprobada. No se escuchó el audio ni se juzgó su calidad subjetiva.

### A-008 — Metadatos técnicos verificables de los 7 OGG activos

Se inspeccionaron las cabeceras Ogg/Vorbis, páginas/granule final, comentarios de Vorbis, tamaños/SHAs Git y archivos `.import`. No se escucharon los archivos.

| Archivo | Bytes | Codec | Canales | Frecuencia | Duración | Bitrate nominal |
|---|---:|---|---:|---:|---:|---:|
| `ambiente_origen.ogg` | 161.136 | Vorbis | 1 (mono) | 32 kHz | 24,00 s | 72 kb/s |
| `baliza_eco.ogg` | 23.557 | Vorbis | 1 (mono) | 32 kHz | 4,00 s | 72 kb/s |
| `burbuja.ogg` | 4.327 | Vorbis | 1 (mono) | 32 kHz | 0,22 s | 72 kb/s |
| `eco_recogido.ogg` | 29.200 | Vorbis | 1 (mono) | 32 kHz | 4,50 s | 72 kb/s |
| `pulso_eco.ogg` | 25.686 | Vorbis | 1 (mono) | 32 kHz | 4,00 s | 72 kb/s |
| `sting_salto.ogg` | 38.622 | Vorbis | 2 (estéreo) | 32 kHz | 5,00 s | 112 kb/s |
| `tema_cinematica.ogg` | 390.370 | Vorbis | 2 (estéreo) | 32 kHz | 40,00 s | 112 kb/s |

Los siete contenedores declaran el mismo proveedor/encoder Vorbis: `Lavf60.16.100` / `Lavc60.31.102 libvorbis`. No hay campos de comentario que indiquen título, autor, fuente o fecha de creación. Los siete `.import` declaran `loop=false`, `bpm=0`, `beat_count=0`; el menú activa `a.loop = true` por código solamente para `ambiente_origen.ogg`.

El código de `menu.gd` confirma el uso de `ambiente_origen.ogg` en bus Musica a -9 dB, `burbuja.ogg` en Efectos a -10 dB y `pulso_eco.ogg` en Efectos a -16 dB. `pulso_eco` se activa automáticamente cada 14–22 segundos. Estos valores son evidencia de configuración, no evaluación de mezcla o percepción.

**Conclusión limitada:** formato, frecuencia, canales, duración y encoder ya están registrados. Sigue pendiente la escucha del PO, revisión de clipping/mezcla/espacialización, procedencia/licencia de cada archivo y decisión de conservar, rehacer o reemplazar. No inferir la calidad artística a partir de los metadatos.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.23, 14.49. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
