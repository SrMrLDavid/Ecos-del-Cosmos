# INV-03B — biblioteca PBR activa y dependencias de materiales heredados — 2026-12-30

> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`
> Head base de la lectura: `0d5da06237593044ee1a7f9606906365d9dd27a5`.
> Alcance: lectura de biblioteca PBR, escena de laboratorio, prueba automatizada, materiales y shaders del antiguo prototipo planetario/props. No se ejecutó Godot ni se midió GPU.

## 1. Recurso activo que sí merece conservarse: biblioteca PBR de arquitectura

A diferencia de las texturas de demostración bajo `juego/textures/`, la biblioteca `juego/recursos_materiales/arquitectura/` no tiene un `.gdignore` y está conectada a código de Ecos:

- `scripts/materiales/biblioteca_materiales_arquitectura.gd` declara `BibliotecaMaterialesArquitectura`.
- `scripts/vista/laboratorio_materiales.gd` crea la escena de vista previa.
- `escenas/laboratorio_materiales.tscn` es la escena correspondiente.
- `pruebas/prueba_biblioteca_materiales_arquitectura.gd` define comprobaciones de disponibilidad de mapas, fábrica de materiales y carga de la escena.

La biblioteca ofrece cinco familias CC0 de Poly Haven con tres niveles de calidad:
- Baja: albedo únicamente.
- Media: albedo + normal OpenGL.
- Alta: albedo + normal + ARM/ORM.

Los materiales se cargan bajo demanda y el laboratorio presenta una familia a la vez. Esto es una decisión acertada para el límite de memoria del proyecto y puede servir para refugios, ruinas, caminos, plataformas y estructuras construidas. La propia documentación advierte que no son texturas universales para geología planetaria.

Los cinco grupos incluyen 15 mapas WebP 1K. El directorio conserva `README.md` y `CREDITS.md`, que identifican Poly Haven, autores y CC0. Los mapas están ya en el repositorio como blobs normales (no punteros LFS en el árbol examinado). La reubicación desde `juego/public/textures/` del 28-dic-2026 conservó los blobs y el historial Git según el crédito del directorio.

**Recomendación:** conservar la biblioteca y sus tres perfiles; usarla como base de construcción, no como sustituto del lenguaje visual artesanal. Conviene probar tintes, escala y rugosidad junto a materiales de madera, papel, cartón, arcilla y superficies orgánicas originales para que no todo termine pareciendo un escaneo PBR genérico.

## 2. Calidad y prueba

La fábrica reduce el uso de memoria cargando mapas a demanda y usa:
- tinte por familia;
- escala UV distinta;
- fuerza de normal moderada;
- roughness inicial de 0.92 y metallic 0;
- ORM solo en calidad alta.

La prueba automatizada contempla los cinco conjuntos, verifica la existencia de cada mapa y crea los tres niveles de material. También instancia la escena real del laboratorio y comprueba que aparezca la muestra con un material asignado.

La existencia del test no equivale a una ejecución reciente ni a una revisión visual. Esta ficha solo inspecciona el código y los recursos. La validación final debe medir memoria, tiempo de carga, calidad visual y compatibilidad Compatibility en el equipo objetivo.

## 3. Dependencias heredadas que parecen activas por ruta, pero están en cuarentena

La revisión de los materiales del antiguo prototipo encontró un conjunto distinto:

- `solar_system/materials/planet_material_rocky.tres` y `planet_material_grassy.tres` referencian `res://textures/Rocks07_col.webp`, `Rocks07_nrm.webp`, `sand_albedo.png`, `sand_normal.png` y `grass_albedo.png`.
- `juego/textures/.gdignore` declara que las texturas son de demos externas y del módulo Planet LOD, aisladas y no usadas por escenas/scripts del flujo activo.
- `solar_system/materials/planet_ground.gdshader` incluye shaders de `res://addons/zylann.voxel/shaders/`.
- `juego/addons/.gdignore` mantiene los addons aislados.
- `solar_system/test_planet_shading.tscn` es una escena de prueba que usa el material de planeta, el generador voxel y el addon de atmósfera.

Por tanto, el material y shader de planeta no son una solución lista para activar: sus dependencias están en carpetas que el repositorio ha aislado. La escena de test puede ser útil para recuperar técnicas, pero primero requiere un laboratorio independiente con dependencias resueltas y comprobación de Compatibility.

También hay escenas de prueba de props que apuntan a texturas y mallas de las rutas aisladas. No quitar `.gdignore` ni mover recursos para “hacer que funcione” antes de reconstruir el grafo completo de dependencias.

## 4. Inventario de shaders: clasificación prudente

En el árbol se identifican 140 archivos `.gdshader`/`.gdshaderinc`. Trece están fuera de tres raíces conocidas (`assets/`, `addons/`, `shaders/`), pero eso no los hace automáticamente activos:
- `demo/` contiene ejemplos y tiene aislamiento propio.
- `ship/` está aislado por `.gdignore`.
- `gui/background_blur.gdshader`, `props/grass/grass.gdshader` y `solar_system/materials/planet_ground.gdshader` son candidatos para inspección de consumidores.
- El shader del planeta depende de includes del addon voxel aislado.

La siguiente revisión debe rastrear referencias desde escenas de inicio y escenas jugables, no inferir uso por encontrarse fuera de un `.gdignore`. Los shaders que usan `SCREEN_TEXTURE`, voxel virtual texturing, transparencias o efectos de postprocesado deben evaluarse con Compatibility y el hardware AMD Radeon HD 4300/4500 antes de considerarlos.

## 5. Decisiones

1. Mantener la biblioteca PBR CC0 de arquitectura como recurso aprovechable y documentado.
2. No trasladar las cinco familias a materiales de planeta; mantener su ámbito arquitectónico.
3. Preservar los shaders/materiales del prototipo planetario como referencia, sin activar sus dependencias aisladas.
4. Auditar referencias desde las escenas del flujo principal y distinguir test/laboratorio de juego.
5. Probar visualmente los tres niveles PBR en Godot 4.7.2 Compatibility; no afirmar rendimiento ni importación correcta hasta ejecutar el motor.
6. Seguir el inventario con el grafo de dependencias de escenas, materiales, texturas y shaders.

## 6. Referencias

- `juego/recursos_materiales/arquitectura/README.md` y `CREDITS.md`.
- `juego/scripts/materiales/biblioteca_materiales_arquitectura.gd`.
- `juego/scripts/vista/laboratorio_materiales.gd` y `juego/escenas/laboratorio_materiales.tscn`.
- `juego/pruebas/prueba_biblioteca_materiales_arquitectura.gd`.
- `juego/textures/.gdignore`, `juego/addons/.gdignore`, `juego/materials/.gdignore`.
- `juego/solar_system/materials/planet_ground.gdshader`, `planet_material_rocky.tres`, `planet_material_grassy.tres`, `test_planet_shading.tscn`.
- `juego/props/test_props.tscn` y materiales asociados.
