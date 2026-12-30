# INV-03/04/05 — Primer inventario de arte, modelos, materiales y audio

> Fecha: 2026-12-30
> Commit de referencia: `f38fc238fe71838578d3eea6132e5fb0bc45c0d7`
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`
> Alcance: inventario estructural de rutas, extensiones, tamaños Git, archivos de aislamiento, créditos y muestras de punteros LFS. No se descargó ni visualizó cada recurso binario.

## 1. Hallazgos que cambian la prioridad

1. **Los modelos y el concept art bajo `juego/assets/` están aislados deliberadamente.** El archivo `juego/assets/.gdignore` dice que son materiales externos/experimentales conservados en Git, no runtime activo, y que deben revisarse antes de portar selectivamente.
2. **Los archivos de modelo y concepto examinados son punteros Git LFS, no los binarios.** Ejemplo reproducible: `juego/assets/models/IceSnowflakeChunk1.glb` tiene blob Git de 130 bytes y su contenido es un puntero LFS con OID `ef42da330589fc8d425c1b30293727cdad70f00fe0a2b7ed91fe52ef348a2379`, tamaño declarado 20.192 bytes. En concept art, los blobs de imágenes observados tienen entre 130 y 133 bytes, compatibles con punteros; no se puede valorar la imagen final con el blob del puntero.
3. **Hay cinco conjuntos de texturas PBR de arquitectura con créditos CC0 explícitos.** El documento `juego/recursos_materiales/arquitectura/CREDITS.md` identifica Poly Haven, autores, mapas y re-encode a WebP 1K. Es la evidencia de licencia más clara encontrada en esta primera lectura de materiales.
4. **El audio está mezclado entre recursos propios del proyecto y pistas MP3 de procedencia/derechos aún no acreditados.** No se deben distribuir ni incluir automáticamente en builds hasta documentar la grabación, licencia y autorización.
5. **Hay varias bibliotecas aisladas por `.gdignore`.** Eso es una barrera de importación intencional, no una invitación a borrar o activar carpetas completas.

## 2. Conteos de extensiones del árbol Git

Conteos dentro de `juego/` en el commit de referencia. Son blobs versionados; incluyen recursos activos, demos, referencias y punteros.

| Tipo | Rutas | Bytes Git |
|---|---:|---:|
| PNG | 967 | 26.087.976 |
| JPG | 69 | 25.338.845 |
| JPEG | 3 | 14.738 |
| WEBP | 132 | 40.495.804 |
| SVG | 222 | 1.522.001 |
| GLB | 39 | 5.082 |
| GLTF | 1 | 365.936 |
| OBJ | 26 | 2.120.316 |
| FBX | 1 | 44.972 |
| MESH | 64 | 8.296 |
| WAV | 35 | 11.261.556 |
| OGG | 75 | 1.846.358 |
| MP3 | 5 | 15.048.704 |
| TRES | 159 | 26.248.443 |
| MAT | 34 | 123.823 |
| GDSHADER | 94 | 278.286 |
| GDSHADERINC | 46 | 483.079 |
| VOX | 7 | 801.177 |

**Advertencia:** la columna Bytes Git no representa el tamaño final de los recursos LFS. En GLB y MESH los blobs de ~128–133 bytes son punteros. No sumar tamaños de punteros como si fueran modelos.

## 3. Carpetas principales

| Ruta | Blobs | Lectura inicial |
|---|---:|---|
| `juego/assets/` | 3.174 | Gran conjunto de referencias/experimentos; aislado por `.gdignore`. Incluye modelos, concepto, Unity y otros materiales. |
| `juego/assets/models/` | 377 | Modelos, escenas, mallas, formas y materiales; muchos archivos fuente GLB/MESH son punteros LFS. |
| `juego/assets/concept_art/` | 66 | Arte conceptual e imágenes; los archivos de imagen examinados son punteros LFS. |
| `juego/audio/` | 19 | 5 MP3, 7 OGG y sus archivos import; incluye sonidos de origen y pistas que requieren revisión de derechos. |
| `juego/sounds/` | 81 | 35 WAV, 4 OGG, importadores y 2 scripts; contiene `.gdignore` que explica que es biblioteca de demostración no referenciada por el runtime actual. |
| `juego/materials/` | 3 | Dos recursos TRES y `.gdignore`; referencia Planet LOD aislada. |
| `juego/shaders/` | 257 | 74 GDSHADER, 32 GDSHADERINC y fuentes auxiliares; `.gdignore` a nivel de carpeta. |
| `juego/images/` | 23 | Imágenes cosmológicas/de referencia; `.gdignore` explica que no se encontraron referencias activas. |
| `juego/readmeImages/` | 27 | Capturas e imágenes de documentación; no clasificarlas como arte de juego. |
| `juego/meshers/` | 63 | Fuentes C/C++ de meshing, no modelos listos para importar. |
| `juego/terrain/` | 58 | Fuentes C/C++ de terreno/voxel, requieren toolchain y dependencias. |
| `juego/resources/` | 40 | Recursos y scripts de sistema voxel, aislados por `.gdignore`. |
| `juego/recursos_materiales/` | 17 | 15 mapas WEBP y 2 documentos de crédito/uso para arquitectura. |

## 4. Modelos y concept art: LFS y disponibilidad

### 4.1 Evidencia comprobada

El contenido de `juego/assets/models/IceSnowflakeChunk1.glb` recuperado por SHA no es un GLB, sino el encabezado Git LFS:
- versión: `https://git-lfs.github.com/spec/v1`
- OID SHA-256: `ef42da330589fc8d425c1b30293727cdad70f00fe0a2b7ed91fe52ef348a2379`
- tamaño declarado: 20.192 bytes.

Por tanto, el archivo binario real no se ha examinado. El tamaño de 130 bytes en el árbol es el tamaño del puntero.

En `assets/models/` aparecen grupos con nombres de materiales/objetos: fragmentos de hielo/roca/fosfato/azufre, micro-terreno mineral, orgánulos, elementos de menú y placeholders espaciales. Es una lectura de nombres y rutas, no prueba de calidad, autoría ni compatibilidad.

En `assets/concept_art/` se observan títulos como colonias microbianas, células, evolución acuática, membranas, planeta y criaturas. Como las imágenes examinadas son punteros, no se afirma qué representan visualmente ni se les asigna una valoración artística.

### 4.2 Riesgo de configuración Git LFS

El archivo `juego/.gitattributes` consultado solo contiene reglas de texto para C/C++/H/MD/TXT/SH y binario para TTF; no declara patrones `filter=lfs` para GLB, MESH, PNG, JPG o JPEG. El repositorio tampoco mostró un `.gitattributes` en la raíz del commit examinado.

Esto no demuestra por sí solo que los objetos LFS estén perdidos: los punteros existen y pueden depender de configuración histórica o externa. Sí exige una verificación específica de:
- reglas de atributos efectivas en el commit y en el entorno de clonación;
- disponibilidad de cada objeto OID en el servidor LFS;
- comportamiento de clone/pull con Git LFS instalado;
- tamaño y hash del binario descargado frente al puntero.

No añadir reglas ni migrar archivos a LFS dentro de esta auditoría; hacerlo podría alterar el repositorio y debe planificarse con respaldo.

## 5. Texturas PBR de arquitectura — evidencia CC0

Ruta: `juego/recursos_materiales/arquitectura/`.

El README describe cinco conjuntos CC0 de Poly Haven, cada uno con diffuse/albedo, normal OpenGL y ARM (AO/roughness/metallic). El archivo CREDITS atribuye:
- brick_wall_005: Dimitrios Savva y Dario Barresi.
- concrete_wall_008: Charlotte Baglioni y Dario Barresi.
- plastered_wall_02: Charlotte Baglioni.
- damaged_plaster: Amal Kumar.
- asphalt_03: Charlotte Baglioni y Dario Barresi.

Los documentos describen mapas 1K WebP, re-encode de JPEG con cwebp, y usos en paredes, mampostería, revoques, cimientos, pavimentos, refugios y ruinas. También advierten que no son texturas universales para geología/planetas.

**Decisión provisional:** conservar como biblioteca de arquitectura y probar en un laboratorio aislado. No reasignar sus mapas a planetas, biomas o superficies orgánicas sin un estudio visual y material separado. Mantener créditos y documentación CC0.

## 6. Audio: separación y revisión de derechos

### 6.1 `juego/audio/`

Rutas observadas: `ambiente_origen.ogg`, `baliza_eco.ogg`, `burbuja.ogg`, `eco_recogido.ogg` y varios MP3, entre ellos `Bach.mp3`, `Mountains.mp3`, `TheGreatGigInTheSky.mp3` e `interstellarPiano.mp3`.

Los nombres de los MP3 sugieren material musical o pistas de referencia, pero el nombre no identifica al titular de la grabación ni demuestra permiso. Incluso si una composición histórica está en dominio público, una interpretación/grabación concreta puede conservar derechos. `TheGreatGigInTheSky` exige especial cautela y no debe entrar en distribución sin licencia expresa.

Los OGG con nombres de elementos de Ecos son candidatos a audio del proyecto, pero todavía deben revisarse procedencia, autoría, licencia, uso en escenas/scripts y escucha real. No se certifica que sean orgánicos, variados o no repetitivos solo por su nombre.

### 6.2 `juego/sounds/`

El archivo `.gdignore` dice expresamente que es una biblioteca de audio para demostraciones de nave/superficie/espacio, que no se encontraron referencias desde scripts, escenas ni datos del runtime actual, y que se conserva para estudiar/adaptar sonidos originales tras revisar procedencia/licencia.

Contiene 35 WAV y 4 OGG, entre ellos archivos de excavación numerados y sonidos ambientales. Hay un script `ambient_sounds.gd` que mezcla sonido de espacio profundo, día y noche según la proximidad al planeta y su orientación al Sol; usa clases de un árbol `solar_system` y una dependencia de depuración `DDD`. No se debe activar sin mapear dependencias ni comprobar si ese árbol pertenece a demo/prototipo aislado.

**Decisión provisional:** preservar la biblioteca completa; clasificar por uso y licencia; escuchar y medir antes de integrar. La preferencia de diseño de Ecos sigue siendo sonido orgánico, contextual y no repetitivo, no una colección de pitidos sintéticos.

## 7. Shaders, materiales y código nativo

- `shaders/` contiene shaders Godot y fuentes auxiliares GLSL/C++/Python. Su `.gdignore` implica que no forman parte de la importación normal actual; no se puede asumir que funcionen en el renderer Compatibility.
- `materials/` está aislado como módulo Planet LOD de referencia.
- `meshers/` y `terrain/` contienen C/C++ de generación de mallas/terreno. Su integración requeriría identificar extensión nativa, SCons/CMake, versiones de Godot, compiladores y plataformas objetivo. No son recursos que se activen copiando archivos a una carpeta.
- `resources/` contiene recursos/scripts relacionados con voxel y está aislado. Revisar sus licencias/dependencias con el módulo Voxel Destruction antes de cualquier reutilización.

## 8. Acciones recomendadas antes de integración

1. Verificar objetos LFS por OID en el servidor, comenzando por modelos y concept art; registrar qué binarios se pueden recuperar.
2. Abrir y catalogar cada imagen/modelo real: dimensiones, formato, geometría, materiales, autoría, licencia y destino previsto.
3. Separar en un manifiesto audio propio, referencia, terceros, licencia confirmada y licencia pendiente; escuchar cada sonido antes de aprobarlo.
4. Revisar créditos y licencias de todos los recursos dentro de `assets/`; la presencia de `Apache.txt` no concede automáticamente Apache-2.0 a todos los binarios de esa carpeta.
5. Hacer un prototipo de importación aislado con una selección pequeña y representativa, en Godot 4.7.2 Compatibility, midiendo memoria y rendimiento.
6. Mantener las bibliotecas aisladas y sin cambios hasta disponer de un mapa de dependencias y una decisión explícita por lote.

## 9. Límites de esta revisión

- No se inspeccionaron visualmente todos los archivos.
- No se recuperaron los objetos binarios LFS.
- No se ejecutaron escenas ni shaders.
- No se escucharon archivos de audio ni se midieron duración/códec.
- No se hizo un dictamen legal definitivo sobre cada recurso.
- No se modificó runtime, assets binarios, configuración LFS, guardados, main, repositorio Spore ni CISPPH.
