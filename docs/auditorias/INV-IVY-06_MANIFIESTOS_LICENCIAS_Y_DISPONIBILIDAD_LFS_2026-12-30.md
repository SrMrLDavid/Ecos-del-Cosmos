# INV-IVY-06 — manifiestos de recursos, licencias y disponibilidad binaria — 2026-12-30

> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`
> Base de esta lectura: head `8621d222557a80e8102c9fe0beb340e8e24ff8a7`.
> Método: lectura completa de los manifiestos locales `juego/IVOYAGER_ASSETS.md` (969 líneas) y `juego/3RD_PARTY.md` (649 líneas), árbol Git recursivo y comprobación de punteros LFS individuales. No se descargó el paquete de recursos ni se ejecutó Godot.

## 1. Resultado ejecutivo

Los manifiestos son documentación de procedencia y licencias de I, Voyager; **no demuestran que el paquete de recursos esté instalado en Ecos del Cosmos**. La distribución descrita separa:

- `ivoyager_assets`: recursos que el simulador carga, destinados a `addons/ivoyager_assets/`.
- `ivoyager_originated_extras`: mapas maestros equirectangulares que no necesita el runtime.

En el árbol de Ecos inspeccionado no aparece `juego/addons/ivoyager_assets/`; bajo `juego/ivoyager/` solo aparecen `ivoyager_core.cfg` y `ivoyager_override_template.cfg`. Por tanto, la presencia de los manifiestos y de archivos dispersos no equivale a una instalación completa del paquete.

## 2. Manifiestos y alcance de licencias

Los dos documentos se complementan:

- `IVOYAGER_ASSETS.md` describe cada activo, su origen, transformaciones y titularidad por partes.
- `3RD_PARTY.md` resume los titulares externos y reproduce licencias/avisos.

No existe una licencia global que convierta todo el paquete en material libre de restricciones. El manifiesto distingue, entre otros:

- Recursos NASA identificados como dominio público, sujetos además a las directrices de uso de imágenes y marcas de NASA.
- Recursos con CC-BY-3.0 que requieren atribución.
- Recursos de Björn Jónsson con condiciones de atribución descritas en su aviso.
- Mosaicos de Paul Schenk/LPI para los que el manifiesto indica que no se afirma una licencia y pide citar/publicación de referencia; no tratarlos como CC0 ni redistribuirlos por defecto.
- Fuentes Roboto/Noto Sans Symbols bajo SIL Open Font License 1.1.
- Datos, mallas y texturas derivados por I, Voyager que pueden mezclar datos de terceros y trabajo de procesamiento del autor.

**Regla para Ecos:** no copiar el paquete entero ni dar por libre un archivo por estar dentro de la distribución. La unidad de aprobación debe ser cada archivo o conjunto homogéneo con su atribución, licencia, transformación y destino.

## 3. Qué tipos de recursos documenta el manifiesto

La estructura temática cubre mapas de albedo, nubes/emisión, mapas de relieve y rugosidad, mallas de cuerpos, formas de lunas pequeñas, modelos 3D empaquetados, fondo estelar, binarios de datos astronómicos, texturas de anillos, iconos 2D y una fuente combinada.

No aparece una sección de audio en el manifiesto de activos consultado. Esto no prueba que ningún repositorio auxiliar tenga sonido; solo significa que estos dos manifiestos no justifican importar audio de I, Voyager.

## 4. Comprobación de árbol y LFS

En el head de la rama, el árbol recursivo de Git devolvió 14.430 entradas totales sin truncamiento y 13.357 blobs bajo `juego/`. Es un recuento de la rama actual, no debe mezclarse con la línea base anterior de `main` ni con el número de recursos utilizables.

Se comprobó individualmente que los siguientes archivos son punteros Git LFS y no los binarios finales:

| Ruta | SHA-256 del objeto LFS | Tamaño declarado |
|---|---|---:|
| `juego/assets/concept_art/Bioluminescent Corals.png` | `09ead1d23c2e6ab7e08acfb3891c42e76a909d783436b6ff46ea0d8833b3fa6e` | 18.476.048 bytes |
| `juego/assets/models/IceSnowflakeChunk1.glb` | `ef42da330589fc8d425c1b30293727cdad70f00fe0a2b7ed91fe52ef348a2379` | 20.192 bytes |
| `juego/assets/models/IronRockLarge1.mesh` | `4ac8e807904cbf0423322f0de1180ea0f9e03a8de77b502563671c6aa7271e40` | 25.566 bytes |
| `juego/assets/fonts/Lato-Regular.ttf` | `e82542aed8293f49fc83c4aaea566b1f6b4fc7a9ab5da11e6fb9bc0973b5324b` | 75.152 bytes |

Estos ejemplos confirman que hay punteros LFS entre arte, modelos y fuentes. **No confirman todavía que todos los objetos LFS estén disponibles o descargables**; tampoco permiten inferir que los 1.240 blobs de tamaño aproximado a 130 bytes sean todos punteros. Ese filtro por tamaño produce falsos positivos y no se usará como conteo definitivo.

El archivo `juego/.gitattributes` examinado solo declara reglas de texto y fuentes; no muestra patrones `filter=lfs`. Aun así, GitHub identifica los tres ejemplos consultados como punteros LFS. Antes de migrar o regenerar atributos hay que revisar atributos heredados, historial y configuración de subida, sin cambiar nada durante el inventario.

## 5. Decisiones

1. No descargar los aproximadamente 396 MiB del paquete completo en esta fase.
2. No importar los mapas con permiso ausente/no afirmado (por ejemplo, mosaicos Schenk) hasta resolver el permiso y el crédito exigible.
3. Crear una lista corta de recursos astronómicos que sí aporten a Ecos: mapas de cuerpos concretos, modelos NASA de naves/sondas y fondo estelar; cada uno con registro de licencia independiente.
4. Separar los activos de demostración de los recursos de producción, y revisar sus tamaños/LOD para el hardware objetivo.
5. Verificar disponibilidad de cada objeto LFS elegido mediante su OID; no confundir un puntero con un recurso importable.
6. Mantener fuera del runtime cualquier recurso que solo sea referencia o cuya licencia/procedencia no esté resuelta.

## 6. Próxima tanda: inventario propio de Ecos

La revisión de I, Voyager queda como una línea y no bloquea el resto de INV-03/04/05. La siguiente tanda debe priorizar recursos que ya están en el repositorio de Ecos:

- `assets/concept_art/`: identificar autores, relación con el concepto del juego, y disponibilidad de cada imagen LFS.
- `assets/models/`: agrupar mallas, GLB, escenas importadas, materiales y dependencias; distinguir recursos de Thrive/prototipos/demos.
- `audio/` y `sounds/`: inventariar archivos y consumidores, luego revisar derechos y escucha real.
- `materials/`, `shaders/` y texturas: asociar cada recurso con escena/script y compatibilidad Compatibility.

Esta revisión no mueve archivos, no activa plugins y no modifica runtime, `main`, el repositorio privado de Spore ni C.I.S.P.P.H.
