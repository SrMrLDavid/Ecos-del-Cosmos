# Estudio 002 — Muestras visuales de UI, editor de criaturas y mapas de piel

**Fecha:** 2026-12-18  
**Fuentes:** ZIP originales P1 y P2 entregados por el PO; árbol de referencia guardado en GitHub.  
**Alcance:** inspección visual y metadatos de muestras PNG/DDS seleccionadas; no se revisaron visualmente todos los recursos.

## 1. P1 — `AssetBrowserGraphics/`

Inventario del ZIP P1:
- 530 archivos PNG.
- 2.269.793 bytes totales en esos PNG.
- 503 imágenes RGBA y 27 RGB.
- Dimensiones más frecuentes: 34×37 (198), 28×27 (140), 25×25 (35), 128×174 (27).

En una hoja de contacto de 24 muestras se observaron iconos compactos, símbolos de acciones, controles de navegación/selección, indicadores de estado, piezas de marco y algunos elementos mayores de panel. El tamaño recurrente apunta a recursos de interfaz diseñados para caber en espacios pequeños.

**Aplicación a 010A:** diseñar iconografía con tamaños coherentes y variantes para acción, estado y navegación. Nuestro tema artesanal deberá usar siluetas originales, borde/materialidad de papel o cerámica, relieve discreto y contraste legible; no reutilizar estos iconos.

## 2. P2 — `editors_creature~/`

Inventario:
- 388 PNG.
- 1.997.041 bytes.
- 384 RGBA y 4 RGB.
- Dimensiones frecuentes: 50×52 (29), 62×62 (25), 46×46 (23), 40×40 (21), 26×26 (20), 64×64 (12).

La muestra visual incluye recursos pequeños, símbolos y controles relacionados con el editor. La variación de tamaños sugiere varios contextos de interfaz y densidades, no un único tamaño de icono.

**Aplicación a 010A:** crear una escala de iconos y estados ajustada a pantallas pequeñas. En 010B, distinguir visualmente controles de edición y miniaturas anatómicas.

## 3. P2 — `CreaturePartIcons~/`

Inventario:
- 229 PNG.
- 1.670.329 bytes.
- 228 de 128×128 píxeles y uno de 1×1.
- 228 RGBA y uno RGB.

Los nombres identifican familias como `ce_details_armor`, `ce_details_bump`, `ce_details_crystal`, `ce_details_feather`, `ce_details_flora`, `ce_details_hair` y `ce_details_playful`. En la muestra visual las piezas se presentan como miniaturas aisladas, centradas y con una sombra suave, sobre un fondo transparente o neutro.

**Aplicación futura a 010B:** las miniaturas deben permitir comparar silueta y función sin abrir el modelo completo. Para Ecos del Cosmos serían representaciones nuevas en plastilina/arcilla, con pequeñas imperfecciones hechas a mano, iluminación coherente y escala de cámara consistente. Las categorías no deberían implicar que los rasgos son comprables: deben representar posibilidades biológicas y anatómicas.

## 4. P2 — `global_ui~/`

Inventario:
- 348 PNG.
- 1.885.116 bytes.
- Todos RGBA.
- Entre las dimensiones más repetidas aparecen 40×32 (15), 69×42 (15), 47×47 (9), 32×32 (9), 57×44 (8), 180×29 (8), 800×500 (5), 369×239 (5) y 155×50 (5).

En la hoja de contacto se observaron muestras de color, formas de botón/cápsula, marcos de panel, controles pequeños, indicadores de estado, barras delgadas y al menos una franja visual espacial. Esto sugiere un conjunto de piezas reutilizables para distintos contextos de interfaz.

**Aplicación a 010A:** separar tokens y componentes: botones, marcos, indicadores, barras, fondos, pestañas y pequeñas decoraciones. Cada componente debe contar con estados (normal, enfocado, presionado, deshabilitado) cuando sean necesarios. La estética de Ecos del Cosmos debe sentirse física y artesanal y, a la vez, conservar buena respuesta y accesibilidad.

## 5. P2 — `layouts_atlas_2~/`

Se encontraron 397 archivos `.spui`. Los nombres consultados incluyen:
- `AssetBrowser`, `AssetBrowserAssetGrid`, `AssetBrowserCardGlow`.
- `AssetBrowserFeedEdit`, `AssetBrowserFeedFilter`, `AssetBrowserFeedList`, `AssetBrowserSearch`, `AssetBrowserVerbs`.
- `AssetView`, `AssetViewLarge`, `MakeNewSporecastDialog`, `ProfileView`, `SporeGuide`, `TraitRollover` y `TraitSuperPowerRollover`.

Los nombres, junto con `AssetBrowser.locale`, revelan una estructura de pantallas separadas para búsqueda, cuadrícula, lista, filtros, edición, vistas de detalle, perfiles y tooltips. Esto es una lectura basada en nombres de recursos y etiquetas; los binarios SPUI todavía no se han interpretado por dentro.

**Aplicación a 010A:** organizar la interfaz por tareas y vistas pequeñas reutilizables, no construir un único panel gigante. Prever búsqueda, filtros, tarjetas, vista de detalle y ayuda contextual para las bibliotecas del juego.

## 6. P2 — mapas de piel `skinPaint_texture~/`

El ZIP P2 contiene 1.574 archivos DDS en esta carpeta. Se decodificaron nueve muestras vinculadas a tres piezas (`SA_grob_foot`, `SA_grob_grasper`, `SA_grob_helmet`), usando las referencias presentes en sus archivos de propiedades.

Para cada pieza aparecen mapas con los nombres:
- `__diffuse`
- `__specBump`
- `__tintMask`

Las nueve muestras son 128×128 RGBA. En los ejemplares observados, los tamaños por tipo son 11.064 bytes (diffuse), 87.508 bytes (specBump) y 22.000 bytes (tintMask). Las imágenes tienen disposición tipo atlas/UV y representan diferentes datos visuales del mismo elemento.

**Precaución técnica:** se registran los nombres y la apariencia decodificada, pero no se afirma qué canales exactos utiliza el juego para cada función sin investigar el shader/material que los consume.

**Aplicación futura a 010B:** conviene separar mapas por propósito en vez de mezclar toda la apariencia en una sola imagen. Para la versión original de Ecos del Cosmos podríamos diseñar un flujo simple de base color, relieve/superficie y máscara de variación cromática, con mapas pequeños, compartidos y ajustados al hardware objetivo. La estructura técnica debe ser nuestra; no se reutilizan los mapas originales.

## 7. Decisiones y recomendaciones derivadas

### Para 010A (primera implementación)
1. Construir un sistema de diseño con tokens de tamaño, espaciado, silueta, borde, material y contraste.
2. Crear componentes reutilizables en Godot para panel, botón, cápsula, pestaña, barra, indicador, tarjeta, tooltip y selector.
3. Crear fondos específicos para menú, pausa, carga, HUD y editor, unidos por la misma materialidad.
4. Diseñar una biblioteca visual con búsqueda, filtros, categorías, tarjetas y vista ampliada, pero sin replicar la organización exacta de Spore.
5. Preparar estados legibles para mouse, teclado y táctil; no reducir FPS ni volver torpes las interacciones para simular stop-motion.

### Para 010B (estudio posterior, no implementación todavía)
1. Separar parte anatómica, metadatos, puntos de unión, rig, material y miniatura.
2. Mantener pares/simetría como opción estructural, no requisito universal.
3. Diseñar materiales originales con variación por especie, ambiente y desarrollo.
4. Relacionar rasgos con función biológica, coste energético, desarrollo y herencia, no con una tienda.

## 8. Limitaciones

- Se inspeccionó visualmente una muestra de 24 imágenes por cada uno de cuatro grupos, no los 1.495 PNG en su totalidad.
- Se decodificaron nueve texturas DDS específicas; no se estudiaron los 1.574 mapas.
- Los binarios SPUI, RW4 y GMSH todavía requieren análisis de formato/renderizado.
- No se ejecutó Godot ni se probó rendimiento en PC o Moto G54.
- Las muestras se utilizaron para comprender estructura y funciones; no se extrae ni reutiliza su arte en Ecos del Cosmos.

---
**Estado:** estudio visual inicial completado. Se abre el siguiente lote de análisis de interfaz para 010A antes de pasar a la implementación.
