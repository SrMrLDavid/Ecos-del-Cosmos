# ORIGIN 001 — Replanteamiento 010A/010B y análisis de los paquetes P1/P2

**Fecha:** 2026-12-18  
**Estado:** auditoría inicial completada; reconstrucción artística/técnica en preparación.  
**Base de código:** `claude/origin001-e010p-microbio-sensorial`, commit `568b9a265df0f1b3872f95f217d1db024fa69956`.  
**Respaldo:** `backup/2026-12-18-before-art-rebuild-010AB`, verificado idéntico a la base (0 commits ahead/behind).

## 1. Decisión de replanteamiento

Las primeras iteraciones 010A y 010B no se consideran dirección visual definitiva. Se propone reemplazarlas por un plan coherente de materialidad y presentación global: menús, HUD, botones, fondos, pantallas de carga, cinemáticas, escenarios, criaturas, editor, animaciones y efectos.

La estética objetivo combina materiales tangibles (plastilina, papel, cartón, madera, tela, cerámica y superficies orgánicas), volumen semi-realista y estilización cartoon. La referencia stop-motion debe expresarse en la materialidad, peso, anticipación, deformación y timing, no en reducir arbitrariamente los FPS ni hacer torpe el control.

## 2. Inventario real de los paquetes de referencia

Se inspeccionaron las listas internas de ambos ZIP:

| Paquete | Entradas ZIP | Tamaño descomprimido |
|---|---:|---:|
| P1 | 15.641 | 1.094.948.714 bytes |
| P2 | 34.921 | 742.233.044 bytes |
| **Total** | **50.562** | **1.837.181.758 bytes** |

Nota: el recuento de entradas ZIP incluye directorios explícitos. El manifiesto previo de archivos regulares contabilizó 49.994 archivos y 568 directorios; la diferencia corresponde a cómo el ZIP registra entradas de directorio explícitas y debe conservarse al comparar métricas.

### P1 — Sistemas de animación, recursos y datos de mundo

Extensiones más frecuentes: `.dds` (3.556), `.prop_t` (2.723), `.png` (2.329), `.anim_t` (2.223), `.locale` (1.955), `.rw4` (1.772), `.blockdata` (282), `.cell_t` (223), `.structure_t` (169).

Directorios destacados:
- `animations~`: 10.665 entradas; principal lote para estudiar organización de clips/animaciones.
- `common~`: recursos y definiciones compartidas.
- `AssetBrowserGraphics`, `AssetBrowserConfig`, `AssetBrowserFeedItems`: referencias de organización y presentación de bibliotecas.
- `building_rigblock~`, `buildingpainticons~`, `buildingparticons~`: bloques de piezas, iconografía y construcción.
- `building_editorModel~`, `buildingModelsDestroyed_LOD0~`: recursos de modelos/estados.
- `Adventure_roads~`, `ConsequenceGraphics`, `calloutDialogs`: posibles referencias para composición de escenarios y presentación.

### P2 — Criaturas, editor, VFX, UI, materiales y shaders

Extensiones más frecuentes: `.prop_t` (9.266), `.pfx` (9.016), `.png` (6.522), `.rw4` (2.523), `.gmsh` (2.419), `.dds` (1.574), `.blockdata` (1.267), `.smt_t` (429), `.spui` (397), `.shader` (230).

Directorios destacados:
- `creature_rigblock~`: 986 entradas; propiedades/bloques de piezas y anatomía.
- `editor_rigblock~`: 3.706 entradas; modelos/recursos asociados a bloques del editor.
- `editors_creature~`: 389 entradas; recursos gráficos del editor de criaturas.
- `gameEffects_3~`: 8.903 entradas; partículas y efectos.
- `layouts_atlas_2~`: layouts `.spui` y definiciones de UI.
- `graphics_atlas~`: atlas gráficos.
- `materials_shaders~`: shaders y constructores de materiales.
- `skinPaint_script~` y `skinPaint_texture~`: referencias para pintura/materiales de superficies.

## 3. Qué conocimiento técnico se puede transferir

Los paquetes muestran áreas técnicas útiles que deben investigarse por lotes, no copiarse indiscriminadamente:

1. **Editor anatómico:** composición modular de piezas, conectores, restricciones, simetría, parámetros y previsualización.
2. **Animación:** separación entre clips, rig, gait, estados y transiciones; estudiar cómo organizar ciclos y variaciones.
3. **Materiales y pintura:** capas, mapas de superficie, atlas, parámetros de material y variaciones de aspecto.
4. **VFX:** emisores, curvas, duración, dispersión, color, escalado por calidad y eventos.
5. **UI:** layouts, atlas, estados de botones, jerarquía de paneles, navegación y feedback.
6. **Escenarios:** módulos, props, composición, niveles de detalle y destrucción/variantes.
7. **Datos de piezas:** metadatos, categorías, puntos de unión, límites y relaciones entre recursos.

Los formatos propietarios (`.rw4`, `.gmsh`, `.spui`, `.pfx`, `.prop_t`, `.anim_t`, etc.) requieren identificación y análisis de estructura antes de afirmar que se pueden convertir. No se debe asumir que un nombre de archivo revela su contenido completo.

## 4. Método de desarrollo independiente

Para cada sistema:
- Registrar paquete, ruta interna, extensión, tamaño, hash y propósito observado.
- Separar hechos verificados de hipótesis sobre el formato.
- Extraer requisitos funcionales y patrones generales, no copiar código/recursos expresivos.
- Implementar una versión independiente en GDScript/Godot 4.7.2.
- Crear recursos visuales nuevos con geometría, composición, paleta, silueta, materiales y animaciones propias.
- Comparar resultados funcionales y visuales, documentar diferencias y pruebas.
- Conservar el original en el archivo de referencia hasta que el PO decida su destino; no eliminarlo automáticamente tras crear un reemplazo.

La disponibilidad de archivos públicos o de herramientas de modding no demuestra por sí sola que sus recursos puedan redistribuirse o incorporarse a un juego comercial/público. No se copiarán activos ni código protegido al repositorio del juego sin autorización/licencia comprobada. Los ZIP se tratan como material de estudio privado; el código y arte finales serán independientes.

## 5. Prioridad de reconstrucción 010A/010B

### 010A — Lenguaje visual global
- Sistema de tokens: paleta, escala, bordes, tipografía, sombras y materiales.
- Componentes UI: botón normal/hover/pressed/disabled, tarjetas, paneles, pestañas, barras, tooltips.
- Fondos distintos pero coherentes para menú principal, carga, pausa, editor y HUD.
- Transiciones y animaciones de interfaz con timing artesanal.
- Fondos de cinemática y tratamiento visual de subtítulos/textos.
- Escalado para resoluciones pequeñas y dispositivos modestos.

### 010B — Organismos y editor
- Materiales distintos para membrana, núcleo, orgánulos, apéndices y secreciones.
- Texturas procedurales tileables o UV simples, con control de repetición y coste.
- Deformación orgánica y animación con anticipación/overshoot moderado.
- Partes modulares con puntos de unión, restricciones y rasgos heredables.
- Base de datos de piezas separada de la presentación visual.
- Preparación del editor sin convertir todavía la evolución en una tienda de piezas.

## 6. Restricciones técnicas

- Mantener Godot 4.7.2 y Compatibility renderer como objetivo de referencia.
- No introducir shaders costosos por defecto ni texturas gigantes.
- Preferir atlas pequeños, texturas generadas/cacheadas, materiales compartidos y LOD.
- No crear un nodo/IA pesada por cada entidad lejana.
- No afirmar rendimiento en Moto G54 o PC real sin medición.
- Claude debe ejecutar importación, pruebas y capturas en su entorno; PO valida la dirección artística.

## 7. Estado y próximos pasos

- Inventario estructural de P1/P2: completado a nivel de ZIP/árbol de rutas.
- Análisis profundo de contenido: pendiente por lotes; aún no se han interpretado individualmente los 50.562 elementos.
- Conversión de formatos propietarios: pendiente; no se ha afirmado conversión funcional.
- Reconstrucción 010A/010B: pendiente de implementar en esta rama.
- PR: se abrirá cuando exista una primera entrega concreta y revisable, no solo por crear otra rama.
