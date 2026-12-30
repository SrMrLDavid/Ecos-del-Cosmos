# INV-03E — Módulos heredados, shaders y materiales con dependencias aisladas

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (abierta, draft, sin fusionar)  
> Base de lectura: `989faf3e7c79148231424282732b1196c74365a4`  
> Método: lectura estática de `.gdignore`, escenas, materiales, shaders y referencias `preload/load`. No se importaron las carpetas en Godot ni se reactivaron complementos.

## 1. Conclusión

Las carpetas antiguas de interfaz, sistema solar, props, shaders, texturas y complementos no son basura ni una colección de archivos totalmente independientes. Hay una **familia demostrativa coherente** que conecta scripts de sistema solar, HUD, modelos de terreno, materiales PBR, atmósferas, shaders, audio y complementos de terceros.

Sin embargo, esta familia está deliberadamente aislada de la importación de Godot por archivos `.gdignore`. La escena de arranque actual sigue siendo `res://escenas/aviso.tscn`; las rutas documentadas en INV-02A no conducen a las escenas del módulo `solar_system` ni a sus pruebas.

La decisión correcta es conservarla como experimento heredado y referencia técnica, sin activarla en bloque. La integración futura debe extraer componentes con dependencias cerradas y una prueba propia para Compatibility.

## 2. Directorios aislados y su intención declarada

| Directorio | SHA del `.gdignore` | Texto/propósito declarado | Lectura |
|---|---|---|---|
| `juego/gui/` | `5664d62b6419` | Proyecto/código externo o demostrativo, no runtime activo; no borrar; revisar procedencia/licencia. | HUD, menú, pausa, carga, blur y controles de un módulo previo. |
| `juego/solar_system/` | `5664d62b6419` | Mismo aviso de aislamiento. | Sistema planetario, materiales, atmósfera, gráficos voxel y escenas de prueba. |
| `juego/props/` | `79e29ebf4395` | Modelos de rocas/vegetación y materiales de demostraciones externas; no aparecen instanciados por escenas jugables ni scripts/catálogos activos. | OBJ de césped, piedras pequeñas, rocas y rocas grandes, más prueba propia. |
| `juego/shaders/` | `5664d62b6419` | Proyecto/código externo o demostrativo; no runtime activo; no borrar. | Biblioteca grande de shaders e inclusiones; ya inventariada en la pasada de shaders (aprox. 140 `.gdshader/.gdshaderinc`). |
| `juego/textures/` | `8588de24cbad` | Texturas de demostraciones externas y módulo Planet LOD en cuarentena; consumidores no aparecen en escenas/scripts activos. | Rocas, césped, arena, nieve, fondo espacial y gradientes. |
| `juego/addons/` | `96610d683a04` | Material externo/experimental, no runtime activo; no borrar. | Incluye Zylann Voxel, Zylann Atmosphere, utilidades 3D, debug y lens flare, entre otros. |
| `juego/sounds/` | `f4502c090647` | Biblioteca de audio de demos nave/superficie/espacio; no hay referencias desde el runtime actual. | Recursos sonoros de módulos de demostración, no la puerta de sonido activa de Ecos. |
| `juego/camera/` | `5664d62b6419` | Proyecto/código externo o demostrativo; no runtime activo. | Cámara del módulo previo. |

La repetición del mismo texto y SHA en varios `.gdignore` indica una decisión deliberada de cuarentena, no un error de importación aislado. Los archivos no deben borrarse por estar ignorados.

## 3. El módulo planetario sí tiene una cadena de dependencias propia

### 3.1 Scripts y recursos conectados

`solar_system/solar_system.gd` precarga `solar_system_setup.gd`, `stellar_body.gd`, `settings.gd`, HUD y cámara. `solar_system_setup.gd` conecta:
- materiales de estrella, planeta rocoso, planeta con vegetación y agua;
- generador de planeta voxel `voxel_graph_planet_v4.tres`;
- materiales y modelos de rocas, piedras y césped;
- escenas y shaders de atmósfera de Zylann;
- texturas de ruido tridimensional y cubemaps de nubes;
- pistas de sonido de superficie y viento;
- shaders de atmósfera, nubes y scattering.

Esto constituye un módulo integrado en sí mismo, no un simple `.gdshader` que pueda copiarse sin contexto. Además, `solar_system.gd` utiliza HUD/cámara y el setup depende de `gui/`, `props/`, `textures/`, `sounds/` y `addons/`, todos ellos conservados como módulos externos o aislados.

### 3.2 Materiales de planeta

| Recurso | Dependencias directas | Estado |
|---|---|---|
| `planet_material_rocky.tres` | `Rocks07_col.webp`, `Rocks07_nrm.webp`, mapas de arena y `planet_ground.gdshader`. | Material heredado, aislado. |
| `planet_material_grassy.tres` | Mapa de césped y normal, mapas de roca y `planet_ground.gdshader`. | Material heredado, aislado. |
| `sun_yellow.tres` | Color emisivo de estrella. | Material sencillo del módulo aislado. |
| `water_sea_material.tres` | Material de color azul y rugosidad. | Material sencillo del módulo aislado. |

`planet_ground.gdshader` no es un shader autosuficiente: incluye código de Zylann Voxel para `transvoxel`, `lod_fade` y `virtual_texturing`. También aplica texturas triplanares a superficies superiores y laterales, normales y lógica de transición por LOD. Portarlo exigiría portar/adaptar esa API y las texturas asociadas.

### 3.3 Escena de pruebas planetarias

`solar_system/test_planet_shading.tscn` reúne:
- material de planeta con vegetación;
- `VoxelGeneratorGraph` de planeta;
- escena y shader de atmósfera de Zylann;
- textura de ruido 3D y cubemap de cobertura de nubes;
- un shader triplanar definido dentro de la escena.

Su grafo voxel utiliza subrecursos `FastNoiseLite` y `ZN_FastNoiseLite`, y el recurso de atmósfera enlaza a scripts de `addons/zylann.atmosphere`. La escena es útil como banco de pruebas del módulo anterior, pero sus dependencias viven dentro de carpetas aisladas. No es evidencia de una superficie planetaria ya disponible para el flujo actual.

## 4. Props de terreno y vegetación

El grupo `props/` contiene geometría OBJ real almacenada como blobs normales de Git:
- césped: `grass_quad_x2.obj` y escena `grass.tscn`;
- rocas: cuatro variantes OBJ y material compartido;
- piedras pequeñas: cuatro variantes OBJ y material compartido;
- rocas grandes: cuatro variantes OBJ y material compartido;
- escena de prueba `test_props.tscn`.

La escena de césped consume un shader propio (`grass.gdshader`), una textura de billboard y la malla OBJ. La escena `test_props.tscn` agrupa mallas de piedras/rocas y mapas de arena. Los materiales de roca, piedra y roca grande usan los mapas `Rocks07_col.webp` y `Rocks07_nrm.webp` con proyección triplanar.

`solar_system_setup.gd` sí referencia estos props dentro del módulo planetario, así que hay consumidores internos demostrativos. El comentario de `props/.gdignore` afirma que no se instancian desde escenas jugables ni scripts/catálogos activos; la ruta principal y el registro de etapas revisados tampoco apuntan a ellos.

**Oportunidad de diseño:** los modelos de roca, piedra y césped podrían ayudar a estudiar distribución de pequeños elementos de terreno, pero no se puede juzgar su apariencia ni su calidad sin inspeccionar los binarios. Tampoco se ha demostrado su licencia individual. Antes de reutilizar: revisar procedencia, topología, polígonos, texturas, dimensiones, licencia y adaptación al estilo stop-motion.

## 5. Shaders y GUI del módulo anterior

### 5.1 Blur de interfaz

`gui/background_blur.gdshader` lee la textura de pantalla mediante `hint_screen_texture`, `SCREEN_UV` y `textureLod` con mipmap. Está dentro de `gui/.gdignore`. La interfaz activa actual no depende de este shader y usa sus propias texturas generadas proceduralmente.

No se recomienda trasladarlo directamente a los paneles actuales: primero habría que medirlo en Compatibility, definir el rectángulo donde se aplica y evaluar si el desenfoque compite con el lenguaje material de papel/cartón. En caso de reusar la idea, recrear el efecto de forma ligera y controlada es preferible a adoptar el HUD antiguo entero.

### 5.2 Shader de césped

`props/grass/grass.gdshader` usa textura de albedo, alpha scissor, color por vértice y normales transformadas. Está ligado a la escena `grass.tscn`, a la malla OBJ y al mapa `grass_billboard.png`. Su geometría parece pensada para tarjetas cruzadas, pero no se afirma nada de su aspecto final sin visualizar el recurso.

### 5.3 Biblioteca `juego/shaders/`

La carpeta contiene decenas de shaders de cuerpos, atmósferas, materiales de orgánulos, partículas de corrientes, membranas, filtros de pantalla y utilidades, además de archivos de inclusión `.gdshaderinc`. Se mantiene bajo `.gdignore`. Algunos shaders se relacionan con escenas y assets externos igualmente aislados; por ejemplo, los shaders de orgánulos aparecen en las escenas de `assets/models/organelles`, que forman parte de la biblioteca externa documentada en INV-03C.

No se deben interpretar los nombres `Membrane`, `MicrobeBackground`, `OrganelleOpaque` o `CreatureTexturizer` como características activas del juego actual. Son recursos disponibles en el repositorio, no características ya integradas al runtime.

## 6. Diferencia entre aislamiento y pérdida

Estos módulos están:
- versionados en Git;
- relacionados por rutas internas y escenas de prueba;
- acompañados por `.gdignore` que explican que son externos/demostrativos;
- conectados a complementos, modelos y texturas que también están aislados.

Por lo tanto, no se clasifican como archivos huérfanos ni como borrables. Al mismo tiempo, no se debe declarar que son importables o listos para usar en una instalación limpia: el aislamiento evita su importación normal y faltan pruebas de habilitación y dependencias.

## 7. Recomendación de recuperación selectiva

Orden sugerido para una revisión futura, sin implementarlo todavía:

1. **Primero:** abrir la escena de pruebas planetarias en una copia de laboratorio, identificar la versión real y licencia de cada complemento, y comprobar si todo el conjunto importa en Godot 4.7.2.
2. **Segundo:** medir coste/compatibilidad del generador voxel, transición LOD, mapas triplanares y atmósfera por separado. La escena combina varias tecnologías; no debe tomarse su FPS como un solo dato inexplicable.
3. **Tercero:** evaluar los props OBJ de rocas/césped tras abrir mallas y texturas, y decidir si inspiran recursos originales o si se pueden adaptar con licencia verificada.
4. **Cuarto:** estudiar el blur de pantalla como técnica independiente, no importar el HUD viejo.
5. **Quinto:** comparar los materiales de roca/arena/vegetación con las cinco familias Poly Haven CC0 ya catalogadas en INV-03B; evitar duplicar bibliotecas.
6. **Sexto:** mantener aisladas las dependencias que no se utilicen. Activar un plugin completo solo con una rama de prueba, manifiesto de dependencias y resultados de importación.

## 8. Evidencias textuales examinadas

| Archivo | SHA Git abreviado |
|---|---|
| `juego/gui/.gdignore` | `5664d62b6419` |
| `juego/solar_system/.gdignore` | `5664d62b6419` |
| `juego/props/.gdignore` | `79e29ebf4395` |
| `juego/shaders/.gdignore` | `5664d62b6419` |
| `juego/textures/.gdignore` | `8588de24cbad` |
| `juego/addons/.gdignore` | `96610d683a04` |
| `juego/sounds/.gdignore` | `f4502c090647` |
| `juego/gui/background_blur.gdshader` | `20db7fa85dbd` |
| `juego/gui/hud.gd` | `3b8d87544a25` |
| `juego/props/grass/grass.gdshader` | `b10c14e84f30` |
| `juego/props/grass/grass.tscn` | `491d8f4cadb5` |
| `juego/props/test_props.tscn` | `efc992cc923b` |
| `juego/solar_system/solar_system.gd` | `58072216559e` |
| `juego/solar_system/solar_system_setup.gd` | `db25326f37d2` |
| `juego/solar_system/test_planet_shading.tscn` | `16ca77eb3abc` |
| `juego/solar_system/materials/planet_ground.gdshader` | `d9753068c828` |
| `juego/solar_system/materials/planet_material_rocky.tres` | `61415aaa79c2` |
| `juego/solar_system/materials/planet_material_grassy.tres` | `d52f23468031` |
| `juego/solar_system/voxel_graph_planet_v4.tres` | `41331c252a0d` |

## 9. Estado de esta entrega

**Completado:** clasificación de directorios aislados; lectura de dependencias del módulo planetario, materiales y shader de superficie; relación con props, interfaz, shaders y complementos; distinción entre módulos de demostración y runtime actual.

**Pendiente:** ejecución en una copia aislada, validación de licencias/procedencias individuales, inspección visual de mallas/texturas, medición de Compatibility y extracción de componentes originales de utilidad.

No se modificaron `.gdignore`, complementos, materiales, escenas, shaders ni el runtime. Se conserva todo el módulo tal como está en la rama de auditoría.
