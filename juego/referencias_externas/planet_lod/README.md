# Módulo de planeta de alta resolución — referencia aislada

**Estado:** referencia técnica, no parte del runtime actual de Ecos del Cosmos.
**Fecha de aislamiento:** 27-dic-2026.
**Motivo:** no se encontraron referencias desde las diez escenas del proyecto, ni desde los scripts activos, a las clases `Planet`, `PlanetCamera`, `Quad`, `Chunk` o `TerrainNoise`. El módulo no aparece en la ruta de arranque `aviso → menú → inicio/origen`.

## Contenido conservado

- `planet.gd`: construcción procedural de planeta, quadtree, LOD y pool de chunks.
- `planet_camera.gd`: cámara pasiva con origin shifting, control de clipping y llamada al LOD.
- `quad.gd`: nodos del quadtree con split/merge y culling.
- `chunk.gd`: geometría por chunk.
- `terrain_noise.gd`: ruido CPU sincronizado con el shader del terreno.
- Los archivos `.uid` se conservaron para no perder sus identificadores originales.

## Dependencias originales que permanecen en carpetas de referencia

- `res://materials/terrain.tres` y `res://materials/atmosphere.tres`.
- `res://shaders/terrain.gdshader` y `res://shaders/atmosphere.gdshader` (la carpeta `shaders/` ya está excluida del escaneo).
- Texturas del terreno y materiales de roca en `textures/` y `props/`.
- Parámetros de entorno de demostración en `resources/`.

Se aplican exclusiones `.gdignore` a las carpetas externas indicadas en el inventario. Por ello este módulo está **desactivado deliberadamente**: no debe copiarse de vuelta a `scripts/` hasta retirar las exclusiones de sus dependencias, verificar procedencia/licencia y crear una integración probada con `FormasPlaneta`/el contrato de planeta de Ecos.

## Aprendizajes que sí se estudiarán

1. Quadtree con límites de divisiones por frame para controlar picos de CPU.
2. Reutilización/pooling de chunks en vez de crear y destruir mallas continuamente.
3. LOD por distancia y culling de horizonte/frustum.
4. Desplazamiento del origen para sistemas de coordenadas a gran escala.
5. Ruido de terreno CPU sincronizado con los parámetros del shader.

**No es una implementación lista para producción.** Antes de adaptar estos conceptos a Ecos se debe medir la carga, RAM, draw calls y compatibilidad Godot 4.7.2 Compatibility y Android.
