# INV-03C — Muestreo de concept art, modelos, LFS y procedencia de la biblioteca externa

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (draft, abierta, sin fusionar)  
> Base de auditoría del árbol: commit `703a493da9a23b6d93ff7ee5f76997a82071ecbb`  
> Alcance: inventario de nombres, escenas descriptivas, sidecars de importación, punteros Git LFS, configuración y licencias. No se descargaron ni visualizaron los binarios LFS.

## 1. Resultado ejecutivo

`juego/assets/` no es una biblioteca de arte ya integrada al juego. El directorio contiene material externo/experimental conservado deliberadamente fuera del runtime por `juego/assets/.gdignore`, cuyo comentario dice que no pertenece al runtime activo y que no debe borrarse sin revisar procedencia, licencia y portado selectivo.

La estructura coincide de forma directa con la distribución de Thrive:
- `juego/assets/README.txt` conserva la documentación de licencias de la biblioteca;
- `juego/assets/LICENSE.txt` es Creative Commons Attribution-ShareAlike 3.0;
- `juego/.lfsconfig` es idéntico por SHA al `.lfsconfig` del repositorio oficial `Revolutionary-Games/Thrive`;
- nombres y organización incluyen escenas y recursos de Thrive: microbe terrain, organelles, menu backgrounds, structures, sonidos, vídeos y fuentes.

La documentación oficial describe que los binarios grandes de Thrive se almacenan con Git LFS y que los archivos grandes se recuperan mediante Git LFS. También indica que la lectura del almacén LFS no requiere credenciales; el token se necesita para subir cambios. Véase [Thrive en GitHub](https://github.com/Revolutionary-Games/Thrive) y [Git LFS — Thrive Developer Wiki](https://wiki.revolutionarygamesstudio.com/wiki/Git_LFS).

**Conclusión:** el contenido tiene valor como biblioteca de consulta y como fuente para identificar referencias científicas, pero no debe activarse en bloque ni copiarse sin un proceso de diseño original, verificación de binarios, atribución y decisión explícita sobre la licencia ShareAlike.

## 2. Inventario por familias

Los conteos proceden de las entradas visibles en el árbol de la rama revisada; no representan cantidad de modelos ya recuperados ni de recursos importables.

| Ruta | Conteo | Qué representa | Estado |
|---|---:|---|---|
| `assets/concept_art/` | 33 imágenes y 33 sidecars `.import` | Bocetos/conceptos de células, evolución, vida acuática, planetas, criaturas y escenas. | Las 33 imágenes aparecen en Git como archivos de 130–133 bytes; las muestras examinadas son punteros LFS. Binarios no inspeccionados. |
| `assets/models/` (nivel raíz) | 101 archivos, 6 subdirectorios; 58 archivos con extensión `.glb`, `.gltf`, `.mesh` o `.shape` | Mallas, formas, escenas, materiales y placeholders. | Muchos modelos son punteros LFS; escenas auxiliares son texto y pueden inspeccionarse estáticamente. |
| `models/microbe_terrain/` | 101 archivos; 50 entradas de malla/formato de modelo | Terreno mineral, fragmentos y chimeneas hidrotermales. | Modelos y texturas asociados dependen de LFS. |
| `models/organelles/` | 103 archivos; 64 entradas de malla/formato de modelo | Orgánulos y estructuras biológicas: actomiosina, axón, cloroplasto, quimiorreceptor, entre otros. | Dependen de LFS, texturas y shaders externos. |
| `models/menu_backgrounds/` | 30 archivos; 6 entradas de modelo/malla | Escenas de fondo espacial y submarino, cometas, planeta de menú y chimeneas. | Escenas descriptivas disponibles, binarios no inspeccionados. |
| `models/easter_eggs/` | 21 archivos; 8 entradas de modelo/malla | Objetos humorísticos y modelos secundarios, incluida la celda con ojos. | No son prioridad de integración. |
| `models/space/` | 8 archivos más un subdirectorio | Mallas de placeholders espaciales y recursos de cohete. | No verificados como parte del juego actual. |
| `models/structures/` | 9 escenas | Refugios/estructuras de sociedades y andamiajes. | Más vinculadas a etapas tardías de Thrive; no son dependencias del arranque actual. |
| `assets/textures/` | 150 archivos; 74 imágenes | Mapas de orgánulos, biología, minerales, espacio y fondos. | Las muestras revisadas son punteros LFS. |
| `assets/fonts/` | 102 archivos | 51 archivos de fuentes y 51 sidecars de importación. | Fuentes LFS externas; no confundir con la fuente DejaVu de `juego/fuentes/` utilizada por el HUD actual. |
| `assets/videos/` | 10 archivos | 5 vídeos OGV y 5 identificadores `.uid`. | Los 5 OGV tienen tamaño de puntero LFS (130–133 bytes). No reproducidos ni descargados. |

## 3. Concept art: selección por tema, no por calidad visual

El directorio contiene 33 imágenes; los nombres permiten identificar grupos de interés, pero no permiten confirmar contenido, calidad, autoría individual ni adecuación estética. No se han abierto los binarios.

### Candidatos temáticos para estudiar primero

| Grupo | Nombres visibles en Git | Posible valor para la investigación de Ecos |
|---|---|---|
| Microbios, membrana y orgánulos | `cell.jpeg`, `cells2.jpg`, `MicroBubbles.png`, `Microbial Clouds.png`, `flagellum-concepts.jpg`, `membrane.jpg`, `cell-gang-clean.jpg`, `even-more-cells.jpg` | Ideas científicas generales para morfología celular, membranas, movilidad, agrupaciones y escala microscópica. |
| Ambientes acuáticos y origen | `early-evolution-aquatic.jpg`, `ocean.jpg`, `abyss.jpg`, `Tidepool Colonies.png`, `Pink Colonies.png`, `Bioluminescent Corals.png` | Referencia temática para pozas, fondos marinos, colonias y bioluminiscencia. |
| Criaturas y ecosistemas | `MudSlug.jpg`, `Oxalic_Roots.png`, `tree-creature.jpg`, `lizard.jpg`, `Motherly_Love_by_Trappist-1e.png` | Referencia de siluetas, relaciones entre organismos y formas no humanas; requiere inspección visual. |
| Cosmos y formación planetaria | `planet_generation.jpg`, `shining-planet.jpg`, `Intercepted.png`, `Vitrium.png` | Ideas de representación y fenómenos; no se confirma su contenido solo por el nombre. |

No se recomienda insertar imágenes originales directamente en interfaces, cinemáticas o materiales de Ecos. La intención es estudiar los problemas que resuelven y crear ilustraciones, modelos y composiciones propias con la identidad artesanal definida para el proyecto.

### Punteros comprobados

| Imagen | Estado en GitHub | OID SHA-256 | Tamaño declarado |
|---|---|---|---:|
| `Bioluminescent Corals.png` | puntero LFS confirmado | `09ead1d23c2e6ab7e08acfb3891c42e76a909d783436b6ff46ea0d8833b3fa6e` | 18,476,048 B |
| `Liberty Pili.png` | puntero LFS confirmado | `756f2620f154a6e64b47c27c893e6db01ca67b4fe37d46b294a12d1d577871e1` | 11,346,625 B |
| `MudSlug.jpg` | puntero LFS confirmado | `9866c20ea8b006d6c87e174e3214597dfa6d97a2f45af0ba75860466cb4467b0` | 2,678,733 B |
| `early-evolution-aquatic.jpg` | puntero LFS confirmado | `9b6edaf7cd8cb3ab3481baae2d31e87ef61161afb1b89ef5db90ef6252f3d318` | 289,928 B |
| `planet_generation.jpg` | puntero LFS confirmado | `04eaf6c1214f7a8f8e14fef7a2b51566ffb774b2a275fa76686674e0fef79b07` | 512,657 B |

Los sidecars `.import` contienen configuración de importación, no la imagen original ni una vista previa utilizable para juzgar el contenido.

## 4. Modelos: escenas y dependencias en cascada

Se leyeron escenas de ejemplo para entender si los modelos serían independientes. No lo son: suelen depender de mallas GLB/LFS, texturas LFS, shaders y scripts de Thrive.

### 4.1 Terreno microscópico

- `microbe_terrain/BariteTerrainChunk1.tscn` enlaza a su GLB y a tres texturas: barita, oclusión ambiental y normal.
- `microbe_terrain/HydrothermalVent1.tscn` enlaza a su GLB, textura de color y normal.
- `microbe_terrain/ChalcopyriteTerrainChunk1.tscn` enlaza a GLB y cuatro mapas (color, AO, material/roughness y normal).

Estos conjuntos son candidatos útiles para investigar geología, minerales y chimeneas hidrotermales; no se afirma que sean adecuados para el estilo stop-motion/plastilina sin visualizar sus binarios.

### 4.2 Orgánulos

- `organelles/Actomyosin.tscn` depende de GLB, shader `OrganelleOpaque.gdshader`, textura `Myofibril.png` y textura de ruido de disolución.
- `organelles/Chloroplast.tscn` depende de una malla, shader `OrganelleTransparent.gdshader`, textura `Chloroplast.png` y ruido de disolución.
- `organelles/Axon.tscn` depende de GLB, textura `Axon.png`, shader transparente y ruido de disolución.
- `PhosphateChunkApatiteLarge1.tscn` usa dos mallas, varios shaders/texturas y el script C# `src/microbe_stage/OrganelleMeshWithChildren.cs`.

El conjunto es científicamente temático, pero está ligado a convenciones de materiales, nombres de nodos, scripts C# y shaders del stack externo. No se puede portar una escena sin portar y adaptar primero sus dependencias.

### 4.3 Menús y escenas de fondo

`menu_backgrounds/MainMenuScene1.tscn` es una escena textual grande que depende de SkySphere, malla de planeta, texturas de espacio y planeta, materiales de nubes y varias instancias de cometas. Es una composición completa del proyecto fuente, no un archivo de fondo independiente.

`menu_backgrounds/UnderwaterChimney1.tscn` instancia un GLB de chimenea y le asigna un material propio.

`models/Tree01.tscn` usa GLB y el script `PlaceholderTree.cs`, con colisión cilíndrica. También requiere el binario real del árbol.

Estas escenas podrían servir para estudiar cómo se organiza un diorama o composición 3D, pero no deben sustituir el menú y la cinemática actuales de Ecos, que ya generan sus formas y shaders mediante código.

## 5. Procedencia y licencia: consecuencia para Ecos

El README local de la biblioteca indica que, con excepciones explícitas, los assets de `assets/` y sus subdirectorios usan la licencia Creative Commons Attribution-ShareAlike 3.0 Unported contenida en `assets/LICENSE.txt`. El mismo README enumera excepciones para fuentes e iconos concretos:
- Jura, Lato y Noto bajo SIL Open Font License;
- Roboto Mono bajo Apache 2.0;
- iconos de redes sociales bajo las condiciones de cada titular;
- iconos de prompts concretos CC0.

La Wiki oficial de Thrive resume que sus assets están bajo CC-BY-SA y que las adaptaciones deben atribuir a Revolutionary Games y compartirse bajo las mismas condiciones. Esto coincide con la licencia local general de esta carpeta, sin eliminar las excepciones individualizadas que el README enumera.

**Decisión recomendada para Ecos:** usar esta carpeta como referencia de investigación y diseño. Si algún elemento se quisiera reutilizar directamente o adaptar, primero se debe identificar el recurso exacto, confirmar su licencia/excepción y autor, y decidir expresamente si Ecos puede cumplir la atribución y el ShareAlike de esa adaptación. No asumir que una licencia abierta significa que se puede integrar sin condiciones. No copiar arte ni código de Spore ni convertir Thrive en una plantilla estética.

## 6. Incidencia de configuración Git LFS

Hallazgo crítico de configuración:

| Archivo | Estado | Evidencia |
|---|---|---|
| `juego/.lfsconfig` en Ecos | Existe | Contiene `url = https://dev.revolutionarygamesstudio.com/api/v1/lfs/thrive`. |
| `.lfsconfig` oficial de Thrive | Existe | El contenido y SHA Git coinciden exactamente con el archivo de Ecos: `efc1b78ae5007495831b50117e3c208c691bd01f`. |
| `juego/.gitattributes` en Ecos | Existe, 94 bytes | Solo define texto para extensiones como C/C++/MD/TXT/SH y `*.ttf binary`. No contiene reglas `filter=lfs`. |
| `.gitattributes` raíz de Ecos | No existe en la rama inspeccionada | La lista de raíz no muestra ese archivo. |
| `assets/.gitattributes` y reglas locales en subdirectorios | No aparecen | Listados de assets, concept art, modelos, terreno, orgánulos, texturas y fuentes no muestran reglas anidadas. |
| `.gitattributes` oficial de Thrive | Existe | Declara `filter=lfs diff=lfs merge=lfs -text` para `.png`, `.jpg`, `.glb`, `.mesh`, `.shape`, `.material`, `.ttf`, `.ogv` y otras extensiones. |

La ausencia de reglas de filtro en el archivo versionado de Ecos no prueba por sí sola que los objetos remotos se hayan perdido, pero sí es una discrepancia respecto a la configuración oficial de Thrive. Un clon limpio puede no aplicar el filtro/smudge esperado a todos esos punteros. Por eso, no se debe declarar que la biblioteca está descargada ni lista para importarse basándose en que el puntero está presente en GitHub.

### Pruebas de estado

- Las cinco imágenes enumeradas en la tabla de concept art se confirmaron como punteros LFS.
- Se confirmaron como punteros LFS: `IceSnowflakeChunk1.glb` (20,192 B), `IronRockLarge1.mesh` (25,566 B), `Tree01.glb` (165,200 B) y `PhosphateChunkApatiteLargeCrystal.mesh` (4,741 B).
- Texturas relacionadas con Barite, Hydrothermal Vent, Axon, Myofibril, espacio y planeta menú también fueron identificadas como punteros LFS.
- Los sidecars `.import` son archivos de configuración reales y sí pueden leerse desde GitHub, pero no contienen los objetos multimedia.

### Límite de esta sesión

El entorno de auditoría no tiene instalado Git LFS y no tiene salida DNS de red desde el contenedor. Por ello no se ha podido ejecutar un `git lfs fetch` selectivo contra el servidor Thrive ni verificar los objetos binarios descargados. La documentación oficial de Thrive indica que la lectura LFS no requiere autenticación; no hemos comprobado en esta sesión la disponibilidad individual de cada OID. No se afirma que los archivos estén corruptos ni ausentes del servidor.

### Siguiente corrección a proponer (no aplicada)

Antes de activar o portar cualquier subconjunto:
1. Preparar una propuesta de `.gitattributes` acotada al subárbol `juego/assets/`, con reglas LFS adecuadas a los formatos realmente presentes, evitando alterar otros recursos del juego.
2. Verificar con Git LFS que el filtro reconoce los punteros y que puede recuperar una muestra pequeña de cada familia (imagen, GLB, mesh, textura y vídeo), comprobando SHA-256 y tamaño frente al puntero.
3. Solo después, abrir los binarios y decidir qué merece una ficha de referencia, una recreación original o un portado selectivo.

No se aplicó esa corrección en esta entrega porque modifica el comportamiento de Git al añadir, comparar y recuperar binarios y merece una revisión propia.

## 7. Estado de integración con Ecos del Cosmos

| Familia | Valor posible | Estado actual | Decisión de esta auditoría |
|---|---|---|---|
| Concept art microbiano | Referencia temática | Binarios no inspeccionados; fuera de importación Godot. | Conservar; no insertar tal cual. |
| Modelos de orgánulos | Investigación visual y anatómica para evolución posterior | Dependencias externas y LFS sin recuperar. | Conservar; usar como referencia, diseñar orgánulos propios. |
| Terreno hidrotermal/mineral | Referencia de ambientes de origen y geología | Mallas/texturas LFS; shaders externos. | Prioridad alta para estudiar después de recuperar muestras, sin portar todavía. |
| Fondos cósmicos | Referencia de composición y escala | Escenas completas de Thrive, no recursos independientes. | Estudiar principios, no reemplazar el menú actual. |
| Estructuras de sociedades | Referencia tardía | No relacionada con el flujo actual de Protocélula. | Mantener archivada para evolución futura. |
| Easter eggs | Valor bajo para el alcance actual | Biblioteca externa. | Preservar sin priorizar. |
| Fuentes | Tipografía y cobertura lingüística | Familias separadas por licencias; la colección LFS no es el HUD activo. | No activar en bloque; revisar cada familia/archivo. |

## 8. Evidencias locales examinadas

- `juego/assets/.gdignore` — SHA `96610d683a04f0b44bfa05378d2d99005408e7b1`.
- `juego/assets/README.txt` — SHA `f9c0dc28fb5f0f395a5d98a4affa9a2bdbc59dbc`.
- `juego/assets/LICENSE.txt` — SHA `1d1e1d6e88579dd32086b23e95723a0f4864c22a`.
- `juego/assets/Apache.txt` — SHA `d645695673349e3947e8e5ae42332d0ac3164cd7`.
- `juego/.lfsconfig` — SHA `efc1b78ae5007495831b50117e3c208c691bd01f`.
- `juego/.gitattributes` — SHA `a04f5fa4b8ab48687e6ae1ec696bf2a4dcee3833`.
- Thrive upstream `.gitattributes` — SHA `977218f5ee394d3af2842a5a6f1333b3bb75c8a7`.
- `models/microbe_terrain/BariteTerrainChunk1.tscn` — SHA `4d83b9ec6298c51bb77e7d238074dd806f59dfab`.
- `models/microbe_terrain/HydrothermalVent1.tscn` — SHA `68c6e9697f473d8ce4a0107996f9d432834698fb`.
- `models/organelles/Actomyosin.tscn` — SHA `4879ccc56f87222ccaf6a7a12b64891b407040b1`.
- `models/organelles/Chloroplast.tscn` — SHA `259886a4d930366e8969ec17aedfc80e39d806a1`.
- `models/organelles/Axon.tscn` — SHA `20e9c612898c120a000dcd621bc8950543e33ccf`.
- `models/menu_backgrounds/MainMenuScene1.tscn` — SHA `68ecba6431cd5e7f78645a82e50c45120e7eb629`.
- `models/menu_backgrounds/UnderwaterChimney1.tscn` — SHA `63ec268212330ae5779bc5b5514d16518623bce9`.
- `models/Tree01.tscn` — SHA `5f88d024412f6380e7bfbfb1d64c586855f5c054`.

## 9. Estado de esta entrega

**Completado:** inventario por familias; selección temática de concept art; lectura estática de escenas de modelos; identificación de dependencias en cascada; revisión local de licencia y procedencia; comparación del LFS config y atributos con upstream.

**Pendiente:** recuperar y visualizar binarios LFS, verificar OIDs contra objetos descargados, evaluar el arte visual real, confirmar atribución individual donde corresponda y decidir una estrategia segura para habilitar LFS en un subárbol aislado.

Este informe no integra recursos al runtime, no copia activos a otro proyecto, no modifica la configuración LFS y no declara lista la biblioteca para desarrollo.
