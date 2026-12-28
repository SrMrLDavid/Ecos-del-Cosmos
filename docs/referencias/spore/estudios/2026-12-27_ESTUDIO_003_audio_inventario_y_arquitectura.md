# Estudio 003 — Inventario y arquitectura de referencia de Spore Audio

**Fecha:** 27-dic-2026  
**Fuente:** repositorio privado `ArchivosUtilesDeSporeParaEcosDelCosmos`, rama `carga/referencias-spore-p1-p2`, commit `37da35485aece7c86ed9af4385b83730414a808d`.  
**Alcance:** inventario completo del árbol Git de `Spore Audio/` y lectura de muestras textuales seleccionadas. No se reprodujeron ni decodificaron muestras de audio.

## 1. Inventario verificado

El árbol remoto recursivo no está truncado y contiene:

- **29.771 archivos** y 4 directorios.
- `audio~/`: 29.485 archivos.
- `0x061AD433/`: 275 archivos.
- `extra~/`: 9 archivos.
- `audio_mouthmap~/`: 1 archivo.
- `config.properties`: 1 archivo.

Extensiones principales:

| Extensión | Archivos |
|---|---:|
| `.snr` | 20.411 |
| `.prop_t` | 8.848 |
| `.pd` | 289 |
| `.pdr` | 79 |
| `.instrument` | 65 |
| `.sns` | 41 |
| `.eapdpixie` | 10 |
| `.mp3` | 8 |
| `.voice` | 7 |
| `.snd` | 6 |
| `.mrk` | 3 |
| `.wav` | 1 |
| `.log` | 1 |
| `.properties` | 1 |
| `.0x05bad11c` | 1 |

El inventario de rutas, tamaño del blob Git y SHA del blob se encuentra en cinco CSV: `manifiestos/INVENTARIO_SPORE_AUDIO_parte_01.csv` a `parte_05.csv`. El tamaño del blob Git no se debe confundir con el tamaño decodificado del audio ni con el tamaño del contenido de un posible contenedor.

## 2. Muestras textuales consultadas

### `Spore Audio/config.properties`

Declara `embeddedEditorPackages=None`, `isReadOnly=true`, `packPathType=SPORE` y `packageName=Spore_Audio.package`. Esto confirma la identidad del paquete y que el directorio es una extracción de recursos de un paquete de Spore.

### `Spore Audio/0x061AD433/BARD_afraid_v2.prop.prop_t`

Incluye una secuencia `floats lipSyncAmplitudes`. Es evidencia de que al menos este recurso de voz/expresión lleva datos de amplitud asociados a sincronización labial. No se infiere la frecuencia de muestreo, unidad temporal, algoritmo de sincronía ni el vínculo exacto con el clip binario sin estudiar más archivos.

### `Spore Audio/audio~/aah_voice.instrument` y `catgut.instrument`

Ambos contienen una tabla de instrumentos con parámetros etiquetados como ataque, hold, decay, sustain, release, pitch, rangos de teclado/velocidad, ID de muestra, longitud y límites de loop. Esto sugiere una capa de instrumento/muestreo que separa la configuración de interpretación del recurso de muestra referenciado.

### `Spore Audio/audio~/0x05017AAA.pd`

Es un patch de Pure Data. La muestra expone controles y señales con nombres como `pulse-division`, `number-of-phrase`, `density`, `intellibeat`, `rhythm-map`, `pulse-per-measure` y `total-pulses`. Esta muestra sugiere lógica de patrón rítmico parametrizable, pero no basta para inferir el funcionamiento de todo el sistema de audio.

## 3. Posibles principios transferibles a Ecos del Cosmos

Se pueden estudiar como arquitectura general, no como recursos para copiar:

1. **Separar muestra, instrumento y evento:** una voz o instrumento puede tener parámetros de envolvente/interpretación y referenciar muestras, mientras el gameplay decide cuándo y por qué se dispara.
2. **Sincronización expresiva:** los datos de amplitud asociados a labios sugieren sincronizar articulación visual con la energía de voz. Ecos puede crear su propio sistema de fonemas, resonancia, respiración y movimiento facial.
3. **Ritmo configurable:** patrones, densidad y división de pulsos pueden inspirar sistemas musicales/procedurales adaptativos, siempre con sonidos originales y no repetitivos.
4. **Metadatos semánticos:** mantener separado el significado del evento (miedo, llamada, locomoción, interacción) de la muestra concreta, permitiendo sustituir sonidos por especie, ambiente, material y contexto.
5. **Presupuestos por contexto:** cargar y reproducir solo capas necesarias; agrupar voces, limitar concurrencia y controlar LOD/mezcla para hardware modesto.

## 4. Restricciones para el diseño sonoro propio

El proyecto Ecos del Cosmos busca audio orgánico, natural, variado y coherente con el mundo. Este estudio no propone reutilizar voces, muestras, instrumentos ni composiciones de Spore. Tampoco recomienda imitar sus sonidos de forma reconocible. La transferencia válida es de conceptos: envolventes, capas, parámetros, eventos, sincronización y organización de datos, reconstruidos con material original.

## 5. Límites

- No se escuchó ni reprodujo ninguno de los archivos `.snr`, `.sns`, `.mp3`, `.wav` u otros recursos de audio.
- No se decodificaron contenedores propietarios ni se verificaron los IDs de muestra contra sus datos binarios.
- Las muestras `.prop_t`, `.instrument` y `.pd` son una selección pequeña, no una explicación exhaustiva de 29.771 archivos.
- No se afirma que cada archivo tenga licencia de redistribución. Los originales permanecen privados.
- El inventario registra rutas y metadatos Git, no el análisis de cada audio.

## 6. Siguiente lote

1. Clasificar `.snr` y `.sns` por paquetes, grupos y metadatos sin redistribuir los audios.
2. Relacionar recursos `.prop_t` con IDs de muestra y eventos, comprobando referencias reales.
3. Investigar el archivo único de `audio_mouthmap~/` y su relación con `lipSyncAmplitudes`.
4. Identificar las funciones de `.pdr`, `.voice`, `.eapdpixie` y `.mrk` a partir de muestras legibles.
5. Comparar con `juego/scripts/nucleo/sintesis.gd`, `sonido.gd` y el módulo de audio por eventos de Ecos para decidir si ya existe una capacidad equivalente.
6. Diseñar una especificación original de audio expresivo/biológico, sin reutilizar grabaciones o datos protegidos.
