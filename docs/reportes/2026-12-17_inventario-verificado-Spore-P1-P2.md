# Inventario de referencia temporal — Spore P1/P2

**Fecha de inventario:** 2026-12-17. **Uso:** material temporal de estudio para comprender funciones técnicas y desarrollar recursos independientes para Ecos del Cosmos.

## Totales verificados

| Paquete | Archivos | Directorios | Tamaño comprimido | Tamaño sin comprimir | SHA-256 del ZIP |
|---|---:|---:|---:|---:|---|
| P1 | 15.413 | 228 | 515.883.662 bytes | 1.094.948.714 bytes | `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb` |
| P2 | 34.581 | 340 | 359.109.915 bytes | 742.233.044 bytes | `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa` |
| **Total** | **49.994** | **568** | **874.993.577 bytes** | **1.837.181.758 bytes** | — |

## Extensiones más frecuentes

### P1
- `.dds`: 3.556
- `.prop_t`: 2.723
- `.png`: 2.329
- `.anim_t`: 2.223
- `.locale`: 1.955
- `.rw4`: 1.772
- `.blockdata`: 282
- `.cell_t`: 223
- `.structure_t`: 169

### P2
- `.prop_t`: 9.266
- `.pfx`: 9.016
- `.png`: 6.522
- `.rw4`: 2.523
- `.gmsh`: 2.419
- `.dds`: 1.574
- `.blockdata`: 1.267
- `.smt_t`: 429
- `.spui`: 397
- `.shader`: 230
- `.vertex_fragment`: 171
- `.pixel_fragment`: 153
- `.shader_builder`: 138
- `.cur`: 137

## Manifiesto detallado

Se generó un CSV local con 49.994 filas y estas columnas: paquete, ruta interna, extensión, bytes sin comprimir, bytes comprimidos, CRC32 y SHA-256 del contenido. El archivo está disponible en el entorno de trabajo de esta conversación como `manifiesto_spore_P1_P2.csv` (aprox. 6,8 MB). El CSV completo todavía no está incorporado a GitHub; este informe registra los totales y hashes verificados, no sustituye el manifiesto fila por fila.

## Política de uso del material temporal

El PO quiere analizar y aprovechar activamente los archivos para estudiar sistemas, comportamientos, estructuras y técnicas que ayuden a evolución, editor, anatomía, modelos, animación, escenas, menús, HUD, cinemáticas, shaders y efectos. El trabajo se organizará por lotes, priorizando lo que resuelve carencias reales del prototipo.

El material original sirve como referencia de estudio. Los recursos finales de Ecos del Cosmos se desarrollan de forma independiente y se registran con procedencia/licencia. No se realiza traducción literal de código protegido ni se publican activos originales de Spore en el repositorio público. La licencia de una herramienta de modding no concede por sí sola derechos sobre los recursos del juego.

## Próximos lotes de análisis

1. Editor y anatomía: formatos de propiedades, estructuras, conectividad y parámetros de piezas.
2. Animación: formatos de secuencias, estados, esqueletos, gait y ciclos de movimiento.
3. FX: partículas, shaders, materiales y presupuesto de efectos.
4. UI: layouts, botones, paneles, iconos y flujo de navegación.
5. Recursos de entorno: modelos, texturas, estructuras y composición de escenas.

Cada lote deberá identificar el subconjunto realmente inspeccionado, sus límites, el conocimiento transferible y la especificación independiente resultante.