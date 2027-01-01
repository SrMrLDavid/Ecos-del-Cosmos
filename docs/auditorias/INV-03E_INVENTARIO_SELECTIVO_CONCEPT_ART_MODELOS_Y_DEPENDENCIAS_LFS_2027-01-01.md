# INV-03E — Inventario selectivo de concept art, modelos y dependencias LFS

> Fecha: 01-ene-2027  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> Alcance: inventario Git, lectura de punteros LFS, metadatos .import y escenas representativas.  
> Estado: documental; no se descargaron lotes LFS, no se importaron recursos ni se modificó runtime.

## 1. Resumen

La lectura recursiva del árbol `juego/assets/` devuelve:

| Carpeta | Entradas de archivo | Observación |
|---|---:|---|
| `concept_art/` | 66 | 33 imágenes fuente y 33 archivos `.import`. |
| `models/` | 377 | Mezcla de escenas, mallas, colisiones, materiales, GLB, metadatos y otros archivos. |

Las 33 imágenes de concept art inspeccionadas en el árbol están almacenadas como pares fuente + `.import`. Las 33 fuentes se presentan en Git como objetos LFS (los tamaños de sus punteros son ~130 bytes); se verificaron directamente cinco punteros y sus OID/tamaños. En `models/` aparecen 39 archivos GLB, 64 archivos `.mesh`, 124 escenas `.tscn`, 86 archivos `.shape` y 14 materiales `.material`, además de otras extensiones. El recuento de 204 candidatos de tamaño de puntero no se trata como prueba definitiva de que todos sean LFS: se requiere lectura de contenido o metadatos por archivo para confirmarlo.

**Conclusión:** no hay base para declarar esta biblioteca lista para integración masiva. Su contenido debe dividirse por uso, procedencia, disponibilidad binaria, dependencias y compatibilidad.

## 2. Concept art: selección temática inicial

Los nombres de archivo permiten proponer una cola de inspección temática, pero no describir ni valorar visualmente las imágenes. Los siguientes grupos son solo hipótesis por nomenclatura:

| Grupo para revisar | Archivos | Posible utilidad que debe validarse visualmente |
|---|---|---|
| Microbios y morfología | `cell.jpeg`, `cells2.jpg`, `cell-gang-clean.jpg`, `even-more-cells.jpg`, `flagellum-concepts.jpg`, `MicroBubbles.png` | Formas celulares, membranas, apéndices y agrupaciones. |
| Ecología microbiana | `Microbial Clouds.png`, `Pink Colonies.png`, `Tidepool Colonies.png`, `early-evolution-aquatic.jpg`, `multicellular-scene.jpg` | Colonias, transición acuática y ecosistemas. |
| Ambientes y geología | `Bioluminescent Corals.png`, `abyss.jpg`, `ocean.jpg`, `Oxalic_Roots.png`, `floor.jpg` | Referencias de hábitat, fondo y bioluminiscencia. |
| Evolución posterior | `lizard.jpg`, `tree-creature.jpg`, `tribe-gang.jpg`, `MudSlug.jpg`, `Motherly_Love_by_Trappist-1e.png` | Criaturas, conducta y etapas posteriores; no implica aprobación del diseño. |
| Planetas y escenas generales | `planet_generation.jpg`, `shining-planet.jpg`, `Intercepted.png`, `Vitrium.png`, `Liberty Pili.png` | Generación planetaria y conceptos cuya función aún no se ha establecido. |

La prioridad recomendada de inspección visual es: (1) morfología celular/flagelos, (2) colonias y microambientes acuáticos, (3) bioluminiscencia y abismos, (4) criaturas y etapas posteriores, (5) planetas y conceptos sin contexto. No se debe redibujar ni integrar un concepto hasta verificar la imagen original, su autoría, licencia y relación con el diseño vigente.

### 2.1 Disponibilidad LFS verificada

| Archivo | OID SHA-256 | Tamaño declarado |
|---|---|---:|
| `Bioluminescent Corals.png` | `09ead1d23c2e6ab7e08acfb3891c42e76a909d783436b6ff46ea0d8833b3fa6e` | 18,476,048 B |
| `early-evolution-aquatic.jpg` | `9b6edaf7cd8cb3ab3481baae2d31e87ef61161afb1b89ef5db90ef6252f3d318` | 289,928 B |
| `flagellum-concepts.jpg` | `d901d504d01ed755dcdd826c3b0cf835f6ebec915428146d1b70eb1358b625fa` | 604,586 B |
| `Microbial Clouds.png` | `ba13339e1fc96bf2c4c43e60672866fd463666877402e7bec4025cbf3e3d14c4` | 5,561,849 B |
| `planet_generation.jpg` | `04eaf6c1214f7a8f8e14fef7a2b51566ffb774b2a275fa76686674e0fef79b07` | 512,657 B |

Los hashes y tamaños son los declarados por los punteros LFS; no constituyen verificación criptográfica del contenido descargado. En esta sesión no se obtuvo el binario real, por lo que no se afirma haber inspeccionado las imágenes.

### 2.2 Metadatos de importación

Los archivos `.import` apuntan a rutas `.godot/imported/*.ctex`, que son artefactos generados localmente, no sustitutos del original. En las muestras revisadas:
- `early-evolution-aquatic.jpg` y `flagellum-concepts.jpg` usan compresión de textura modo 0, calidad con pérdida 0.7 y sin mipmaps.
- `Bioluminescent Corals.png` usa modo 1, calidad con pérdida 0.8 y mipmaps habilitados.

Esto requiere revisar si la configuración es adecuada para imágenes de referencia/concept art. No cambiarla globalmente: algunas imágenes pueden ser solo documentación visual y otras podrían usarse dentro del juego. No se encontró todavía un consumidor runtime demostrado para estos cinco ejemplos.

## 3. Modelos: composición y señales de procedencia

La carpeta contiene familias con nombres asociados a hielo/nieve, hierro, fosfatos, azufre, rocas, árboles, elementos de editor y objetos de prueba. La estructura incluye:
- `.glb`: fuentes de modelo importables;
- `.mesh`: mallas Godot serializadas;
- `.shape`: formas de colisión;
- `.tscn`: escenas que ensamblan malla, materiales, scripts y colisiones;
- `.material`: materiales reutilizables;
- `.json`, `.tres`, `.svg`, `.cs` y archivos UID auxiliares.

### 3.1 Ejemplos de dependencias

**IceChunkLarge1.tscn** referencia:
- `res://shaders/Crystal.gdshader`;
- `res://assets/textures/IronChunk_normal.png`;
- `res://assets/textures/IceChunk.png`;
- `res://assets/textures/dissolve_noise.tres`;
- `res://assets/models/IceChunkLarge1.mesh`.

Por tanto, el archivo de escena no es autosuficiente. Su shader/material debe evaluarse en Compatibility y sus texturas/malla deben estar disponibles.

**IceSnowflakeChunk1.tscn** instancia el GLB correspondiente y añade `CrystalOpaque.gdshader`, texturas de nieve/normal y ruido de disolución. La importación del GLB tiene mipmaps/LOD y shadow mesh habilitados según el archivo `.import`; el coste real debe medirse en el perfil de hardware objetivo.

**Tree01.tscn** instancia `Tree01.glb` y enlaza `PlaceholderTree.cs`. Es una dependencia C# que debe verificarse contra el proyecto .NET/Thrive correspondiente antes de reutilizarla en el runtime Godot actual.

**PhosphateChunkApatiteLarge1.tscn** usa shaders Crystal/IronChunk, texturas y `src/microbe_stage/OrganelleMeshWithChildren.cs`. Esto evidencia que parte de la biblioteca está acoplada a scripts y shaders de otro stack de juego, no que pueda cargarse como recurso aislado en la escena actual.

### 3.2 Clasificación provisional

| Familia | Valor potencial | Riesgo/pendiente |
|---|---|---|
| Hielo/cristales | Fragmentos para asteroides, hielo y eventos de impacto. | Shader, textura, disolución, LFS y coste de transparencias/emisión. |
| Hierro/rocas | Recursos minerales y geología planetaria. | Mallas/colisiones separadas y materiales de procedencia por confirmar. |
| Fosfatos | Posible material/mineral de interés biológico. | Dependencias C# y shaders de otro stack; no portar directamente. |
| Azufre | Recursos geológicos/volcánicos. | Verificar materiales, texturas y escala. |
| Árboles/vegetación | Posible vegetación de etapas terrestres. | Script C# y licencia/procedencia no identificada aquí. |
| Editor/placeholder | Indicadores y fallbacks de herramienta. | No confundir con arte final. |

Esta clasificación no implica que las mallas sean visualmente adecuadas ni que tengan colisiones correctas; los binarios no fueron abiertos en esta pasada.

## 4. Referencias runtime y aislamiento

El análisis de esta entrega se limita a la estructura y a escenas representativas. No se ha demostrado que las familias de modelos anteriores estén instanciadas desde las escenas iniciales o jugables actuales. Tampoco se han declarado huérfanas: para ello se requiere rastreo completo de referencias desde escenas, scripts, recursos dinámicos y cargas por ruta.

La presencia de `.gdignore` en otros sectores de `assets` y la separación de stacks obliga a no asumir que toda la biblioteca está disponible para Godot. Mantener aisladas las demos y dependencias externas hasta que se identifique un consumidor y se valide el entorno.

## 5. Procedencia y licencias

No se encontró un README/CREDITS específico en las rutas `assets/`, `assets/concept_art/` o `assets/models/` consultadas. Eso no demuestra que los archivos carezcan de licencia ni que sean propiedad del proyecto. La procedencia de cada concepto y modelo queda **sin verificar** en esta auditoría.

Antes de redistribuir, modificar o incorporar:
1. identificar autor/fuente original;
2. localizar la licencia aplicable al archivo exacto;
3. distinguir licencia de modelo, texturas, materiales y scripts;
4. conservar atribución y avisos exigidos;
5. si no hay permiso verificable, mantener como referencia interna y no empaquetar en una build pública.

## 6. Decisiones y siguientes pasos

- No borrar ni mover ningún archivo de estas carpetas.
- No descargar los 33 concept art ni los 377 archivos de modelos en bloque.
- No clasificar por nombre como arte final, recurso activo o contenido libre de derechos.
- Priorizar una pequeña muestra de imágenes LFS y modelos con binario disponible; validar OID, tamaño, licencia y contenido visual real.
- Rastrear referencias de modelos desde escenas y scripts jugables, incluyendo cargas dinámicas.
- Crear un manifiesto por familia con: ruta, tipo, tamaño real, LFS OID, disponibilidad, dependencias, consumidor, licencia, utilidad, adaptación necesaria y decisión.
- Probar shaders y materiales en Compatibility; separar resultados de inspección estática de pruebas reales.
- Evaluar conversión a recursos ligeros/originales solo después de confirmar que aportan valor y que los derechos permiten modificar.

## 7. Evidencias de archivos representativos

| Archivo | SHA Git |
|---|---|
| `concept_art/Bioluminescent Corals.png` | `c4f9f26d3fa18af8075791e047e3197062ed5bbf` |
| `concept_art/early-evolution-aquatic.jpg` | `8bb3ffde2d8579606529f8f20f1ccd2db129ea9c` |
| `concept_art/flagellum-concepts.jpg` | `04ba73c0e973c505059bf69171e8bd291d8337e2` |
| `models/IceSnowflakeChunk1.glb` | `182a89ccd0df448a805e59a783d38ff439e38e5b` |
| `models/IceChunkLarge1.tscn` | `cbe878e4afd6c580373b92822167402b16577dda` |
| `models/Tree01.tscn` | `5f88d024412f6380e7bfbfb1d64c586855f5c054` |
| `models/PhosphateChunkApatiteLarge1.tscn` | `4a1352d82248e3eebce047d8c7da434ab55736f3` |

## 8. Estado

**Completado:** inventario cuantitativo de las dos carpetas, muestreo de punteros LFS, lectura de metadatos de importación y escenas representativas, identificación de dependencias externas y límites de procedencia.

**Pendiente:** obtener binarios LFS de una muestra acotada, inspección visual/3D, rastreo exhaustivo de consumidores, procedencia/licencias por archivo y pruebas reales de importación/renderizado.

Esta entrega es documental. No modifica runtime, no activa plugins y no integra nada en `main`.
