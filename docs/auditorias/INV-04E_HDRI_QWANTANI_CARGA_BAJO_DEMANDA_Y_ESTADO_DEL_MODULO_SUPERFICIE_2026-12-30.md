# INV-04E — HDRI Qwantani, carga bajo demanda y estado del módulo de superficie

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR #70: abierta, draft, sin fusionar.  
> Método: lectura estática de recursos, catálogos, generador de metadatos, clase de carga, escena de superficie y prueba automatizada. Contraste de procedencia/licencia con Poly Haven. No se ejecutó Godot ni se midieron tiempos de carga o memoria.

## 1. Resultado ejecutivo

Los siete panoramas Qwantani HDRI están realmente versionados en Git dentro de `juego/recursos_planetarios/hdri/`; no son punteros LFS. Suman 8,026,962 bytes (aprox. 7.65 MiB) como fuentes Radiance HDR de 1K.

Su gestor existe y está conectado al módulo de superficie:
- `PerfilEntornoPlanetario` carga `Datos.catalogo("perfiles_hdri")`;
- el módulo `mundo_jugable.gd` instancia el gestor;
- durante el ciclo día/noche decide qué perfil utilizar;
- el gestor carga el panorama bajo demanda, aplica color/irradiancia del Sol y del cielo y deja un fallback procedural si no puede cargarlo;
- el script configura una resolución de radiancia de 64 y procesamiento incremental, y evita mantener todos los panoramas cargados a la vez.

No obstante, el módulo `juego.tscn` / `mundo_jugable.gd` no aparece registrado como una de las etapas jugables de `Etapas.LISTA`. Por eso los HDRI son una capacidad implementada en el módulo de superficie que está fuera de la progresión jugable declarada actualmente; no son una dependencia del arranque a Protocélula.

## 2. Los siete panoramas presentes en Git

| Perfil | Archivo | Tamaño (bytes) | SHA Git abreviado |
|---|---|---:|---|
| Mañana | `qwantani_morning_puresky_1k.hdr` | 1,118,343 | `482b80d823a4` |
| Mediodía | `qwantani_noon_puresky_1k.hdr` | 1,089,069 | `12f30c205033` |
| Tarde | `qwantani_afternoon_puresky_1k.hdr` | 1,086,770 | `c03b35d6af07` |
| Tarde avanzada | `qwantani_late_afternoon_puresky_1k.hdr` | 1,115,880 | `588852b3b751` |
| Atardecer | `qwantani_sunset_puresky_1k.hdr` | 1,061,624 | `fa44cbf75cf0` |
| Crepúsculo 2 | `qwantani_dusk_2_puresky_1k.hdr` | 1,166,018 | `62d1e3b0e2ab` |
| Noche | `qwantani_night_puresky_1k.hdr` | 1,389,258 | `37fa3cbcf853` |
| **Total** | **7 archivos** | **8,026,962** | |

Cada objeto aparece en Git con tamaño de aproximadamente 1.0–1.4 MB. Eso es consistente con un archivo binario normal completo y no con el puntero textual LFS de unos pocos bytes que se identificó en `assets/`.

En la carpeta están además:
- `README.md`;
- `CREDITS.md`;
- `index.json`.

El README declara siete panoramas Qwantani de Poly Haven, CC0, Radiance HDR 1K y carga bajo demanda. El crédito especifica las variantes de cielo puro (sin paisaje terrestre) para mañana, mediodía, tarde, tarde avanzada, atardecer, dusk 2 y noche.

No se ha abierto ni renderizado visualmente cada HDRI; el inventario confirma existencia, tamaño, formato declarado y metadatos, no calidad visual observada.

## 3. Procedencia y licencia

El crédito local atribuye la serie Qwantani de cielo puro a Poly Haven y CC0. La comprobación externa coincide:
- [Qwantani (Pure Sky)](https://polyhaven.com/a/qwantani_puresky) identifica la versión de cielo puro y su licencia CC0;
- [Qwantani Morning (Pure Sky)](https://polyhaven.com/a/qwantani_morning_puresky) identifica el cielo de mañana editado por Jarod Guest y CC0;
- [Qwantani Noon (Pure Sky)](https://polyhaven.com/a/qwantani_noon_puresky) identifica la variante de mediodía y CC0;
- [Qwantani Night (Pure Sky)](https://polyhaven.com/a/qwantani_night_puresky) identifica la variante nocturna y CC0;
- las páginas de [Qwantani Afternoon](https://polyhaven.com/a/qwantani_afternoon_puresky), [Late Afternoon](https://polyhaven.com/a/qwantani_late_afternoon_puresky), [Dusk 2](https://polyhaven.com/a/qwantani_dusk_2_puresky) y [Sunset](https://polyhaven.com/a/qwantani_sunset_puresky) identifican esas variantes bajo CC0.

Los créditos locales deben mantenerse aunque CC0 permita el uso amplio del recurso: documentan procedencia y trazabilidad de las versiones concretas que contiene el proyecto.

## 4. Cadena de datos: dos catálogos con la misma información

Se encontraron dos archivos que contienen los siete registros:

1. `juego/datos/perfiles_hdri.json`, consumido por `Datos.catalogo("perfiles_hdri")`; tiene raíz `perfiles`, requerida por el esquema genérico.
2. `juego/recursos_planetarios/hdri/index.json`, junto a los binarios; contiene los registros directamente en la raíz.

La comparación de las siete entradas confirma que las claves y todos los campos de cada entrada coinciden exactamente:
- nombre del archivo;
- dirección del Sol (`sun`);
- elevación;
- color del Sol (`sunColour`);
- irradiancia solar (`sunIrradiance`);
- color medio del cielo (`skyColour`).

No es una coincidencia aproximada: las siete entradas comparadas son iguales valor por valor. La diferencia está en la estructura raíz y en el papel que cada archivo declara tener.

### 4.1 Generador de metadatos

`juego/scripts/hdri-sun.ts` lee los archivos HDR, calcula dirección y color de la luz, irradiancia y color medio del cielo y genera un `index.json`. Su encabezado y su destino siguen describiendo la ruta histórica `public/hdri/index.json` y hacen referencia a `render.ts / sky.ts`.

El sistema GDScript de superficie, en cambio, carga el catálogo `perfiles_hdri.json` bajo `juego/datos/`. La carpeta actual contiene un segundo `index.json` en la nueva ubicación `recursos_planetarios/hdri/`.

Esto deja una pregunta documental para cerrar: cuál de los dos archivos es la fuente canónica que debe actualizarse al modificar o sustituir un HDRI. No se debe ejecutar ahora el generador sobre el proyecto sin resolver primero su destino, porque podría escribir en una ruta antigua o recrear un archivo que no es el que consulta el runtime de superficie.

**Decisión de esta auditoría:** conservar ambos JSON, no regenerarlos y registrar la necesidad de definir una sola fuente de verdad o un paso reproducible que sincronice ambos.

## 5. Gestor de entorno planetario

`juego/scripts/planeta/perfil_entorno_planetario.gd` implementa:

- `RUTA_BASE = res://recursos_planetarios/hdri/`;
- carga del catálogo mediante `Datos.catalogo("perfiles_hdri")`;
- selección de perfil a partir de elevación y sentido de movimiento solar;
- comprobación de que el archivo exista antes de cargar;
- `ResourceLoader.load(..., CACHE_MODE_IGNORE)` para evitar retener en caché todos los perfiles al cambiar de hora;
- creación de `PanoramaSkyMaterial` y `Sky`;
- radiancia limitada a `Sky.RADIANCE_SIZE_64`, adecuada como ajuste de baja resolución para el módulo;
- procesamiento incremental del cielo;
- lectura de color e irradiancia desde los datos para actualizar luz direccional, niebla e iluminación ambiental;
- retorno `false` si faltan el entorno, la luz, el perfil o el recurso;
- método explícito `restaurar_fallback()` para recuperar el fondo de color cuando no se pueda usar el HDRI.

La clase está escrita para no requerir que los siete mapas permanezcan cargados a la vez. Este diseño reduce el riesgo de tener todas las panorámicas residentes simultáneamente, pero no garantiza por sí solo el coste máximo de memoria ni el rendimiento en el hardware mínimo.

## 6. Escena que lo utiliza: módulo de superficie

`juego/scripts/etapas/superficie/mundo_jugable.gd`:
- crea `PerfilEntornoPlanetario.new()` durante `_ready()`;
- crea `Environment`, `WorldEnvironment` y luz direccional;
- ejecuta `_ciclo_dia()` para calcular la posición/elevación del Sol;
- permite el HDRI cuando la atmósfera es `nitrogeno_oxigeno` y la temperatura está entre 250 K y 330 K;
- selecciona el perfil según elevación y si el Sol asciende o desciende;
- actualiza cielo, niebla, color de luz e irradiancia si el HDRI se aplica correctamente;
- restaura el cielo procedural para atmósferas incompatibles o si la carga falla.

El código mantiene estrellas y un disco solar posicionados respecto a la cámara, con visibilidad que cambia con la elevación del Sol. No usa los HDRI como fondo del espacio profundo: el README de la carpeta dice explícitamente que se destinan a superficies planetarias.

### 6.1 Relación con la progresión del juego

La escena `juego.tscn` está conectada a `mundo_jugable.gd`, pero el registro de etapas actual solo marca Protocélula como jugable y dirige a `escenas/origen.tscn`. El módulo de superficie tampoco se solicita desde la ruta inicial de cinemática descrita en INV-02A.

Por ello se clasifica como:
- **implementación real:** sí;
- **escena consumidora propia:** sí;
- **prueba automatizada dedicada:** sí;
- **parte del flujo jugable registrado actualmente:** no;
- **eliminable o sin utilidad:** no.

Es un sistema recuperable que podría servir a una etapa planetaria/superficial futura, pero primero debe integrarse en la progresión y recibir validación visual y de rendimiento.

## 7. Prueba automatizada dedicada

Existe `juego/pruebas/prueba_perfil_entorno_planetario.gd`. La prueba está escrita para comprobar:
- siete entradas del catálogo;
- presencia de las siete claves esperadas;
- existencia de los siete archivos bajo la ruta `RUTA_BASE`;
- vector solar de tres componentes y magnitud próxima a la unidad;
- irradiancia no negativa;
- selección de perfil para noche, mañana, mediodía, tarde, tarde avanzada, atardecer y crepúsculo;
- carga de un cielo panorámico;
- asignación de `PanoramaSkyMaterial` y textura HDR;
- iluminación ambiental procedente del cielo;
- cambio del perfil matinal al nocturno y aplicación del color/energía de luz.

Esta prueba es especialmente valiosa porque comprueba que el conjunto de recursos y código fue diseñado para trabajar junto, no solo que los archivos están guardados.

**Límite:** el archivo de prueba existe, pero no se ejecutó en esta sesión. No se puede declarar que los siete HDRI hayan pasado la importación o que la prueba esté verde.

## 8. Sidecars de importación y validación pendiente

El árbol Git no contiene archivos `.import` junto a los siete `.hdr` ni junto a `blue_marble_nasa.webp` en `recursos_planetarios/`. Esto no demuestra por sí solo que Godot no pueda importarlos: el editor puede generar metadatos al realizar una importación limpia. Sí implica que debe verificarse en una copia limpia de Godot 4.7.2:
1. que detecte e importe los siete HDR Radiance;
2. que `ResourceLoader.exists()` sea verdadero para las siete rutas;
3. que `ResourceLoader.load()` devuelva una textura utilizable;
4. que el método de prueba cargue y cambie perfiles sin retener todos los panoramas;
5. que el cielo procedural se mantenga cuando la atmósfera no sea compatible o cuando falle la importación.

No se deben crear a mano sidecars `.import` ni cambiar opciones de compresión sin observar el importador real.

## 9. Evidencias de archivos

| Archivo | SHA Git abreviado |
|---|---|
| `juego/datos/perfiles_hdri.json` | `31117aed908e` |
| `juego/recursos_planetarios/hdri/index.json` | `5edbd13249cf` |
| `juego/recursos_planetarios/hdri/README.md` | `08a589a44642` |
| `juego/recursos_planetarios/hdri/CREDITS.md` | `9e09287c2adf` |
| `juego/scripts/planeta/perfil_entorno_planetario.gd` | `7633538fa9ff` |
| `juego/scripts/etapas/superficie/mundo_jugable.gd` | `e796138ad681` |
| `juego/pruebas/prueba_perfil_entorno_planetario.gd` | `91714873c11d` |
| `juego/scripts/hdri-sun.ts` | `2dd4567a1a4a` |
| `juego/scripts/nucleo/datos.gd` | `1edcb7f76749` |
| `juego/scripts/nucleo/etapas.gd` | `d9430d4c429e` |

## 10. Estado

**Completado:** existencia y tamaños de los siete HDRI; procedencia/CC0 según créditos y páginas de Poly Haven; igualdad de las siete entradas entre catálogos; cadena clase → mundo de superficie; prueba automatizada existente; separación respecto a la escena inicial y el registro de etapas.

**Pendiente:** ejecutar prueba en Godot; validar importación limpia sin sidecars preexistentes; confirmar rendimiento y memoria en hardware de baja capacidad; decidir el archivo fuente canónico y corregir documentalmente el destino del generador si es necesario; integrar el módulo de superficie en la progresión solo mediante una decisión de diseño separada.

No se modificaron perfiles, panoramas, generador, clase, escena, prueba ni runtime.
