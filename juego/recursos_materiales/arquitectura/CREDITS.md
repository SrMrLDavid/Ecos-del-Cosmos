# Texturas PBR de arquitectura — Poly Haven CC0

Los mapas fueron reubicados desde `juego/public/textures/` a esta ruta activa el 28-dic-2026. Se conservó exactamente cada blob, crédito e historial Git; la antigua segunda ruta física se retiró para evitar duplicación en el árbol de trabajo.

Todos los conjuntos son Poly Haven, CC0, 1K WebP, re-encode de JPEG con cwebp. Mapas por conjunto:
- `*_diff_1k.webp`: color/base.
- `*_nor_gl_1k.webp`: normal en convención OpenGL (X+, Y+, Z+).
- `*_arm_1k.webp`: AO/roughness/metallic empaquetados.

Autores indicados por el manifiesto de origen:
- brick_wall_005: Dimitrios Savva, Dario Barresi.
- concrete_wall_008: Charlotte Baglioni, Dario Barresi.
- plastered_wall_02: Charlotte Baglioni.
- damaged_plaster: Amal Kumar.
- asphalt_03: Charlotte Baglioni, Dario Barresi.

Uso en Ecos del Cosmos: paredes, mampostería, revoques, cimientos, pavimentos, refugios y arquitectura/ruinas. No son texturas universales para la geología de planetas. La biblioteca aplica tintes cálidos y normales atenuadas como adaptación visual, manteniendo los mapas fuente intactos.


Re-encode original: JPEG 1K a WebP mediante cwebp (`-q 90 -m 6 -sharp_yuv`); la ficha de origen reportaba 3,5 MB para el conjunto frente a 11,7 MB en JPEG. Los mapas aquí incluidos no se alteraron durante la reubicación.
