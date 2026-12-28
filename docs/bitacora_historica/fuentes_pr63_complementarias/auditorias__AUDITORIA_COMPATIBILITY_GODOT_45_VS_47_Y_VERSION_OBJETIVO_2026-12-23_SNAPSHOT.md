<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_COMPATIBILITY_GODOT_45_VS_47_Y_VERSION_OBJETIVO_2026-12-23.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: aab85e7fbd18d8f6f35d716a04232d088402923b. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de la tabla Compatibility: documentación Godot 4.5 frente a 4.7/4.7.2

**Fecha de revisión:** 23-dic-2026.
**Documento afectado:** `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md`.
**Motor usado por el proyecto en el corte de main:** Godot 4.7.2 stable; no se modifica la versión objetivo.

[Documento Colmena](../COLMENA.md) — §14.123.

## 1. Hallazgo principal

`docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` §3 enlaza documentación Godot 4.5 y declara expresamente que sus datos deben validarse en Godot 4.7.2 y en el teléfono. La comprobación en la documentación oficial de Godot 4.7 encuentra una diferencia concreta:

- El documento del proyecto marca **SSAO (Screen-Space Ambient Occlusion) como no disponible** en Compatibility.
- La tabla oficial de Godot 4.7 marca **SSAO como compatible** con Compatibility.

Por tanto, la afirmación de que SSAO no está disponible está desactualizada para la rama Godot 4.7. Esto no significa que deba activarse en el juego: el rendimiento, calidad y soporte del controlador de cada GPU objetivo deben probarse por separado.

## 2. Fuente técnica contrastada

- [Godot 4.7 — Overview of renderers](https://docs.godotengine.org/en/4.7/tutorials/rendering/renderers.html), sección «Environment and post-processing», tabla de Compatibility: SSAO figura como soportado; SSR, niebla volumétrica y SDFGI siguen sin soporte en Compatibility.
- [Archivo oficial Godot 4.7.2 stable](https://godotengine.org/download/archive/4.7.2-stable/): versión estable publicada el 18-ago-2026.
- [Archivo oficial de versiones Godot](https://godotengine.org/download/archive/): Godot 4.8 aparece como estable desde 10-dic-2026.

La documentación del proyecto debe apuntar a la rama versionada 4.7 para describir el motor utilizado, no a la versión 4.5. La documentación de la rama 4.7 es la fuente técnica más cercana al Godot 4.7.2 fijado en el proyecto.

## 3. Matriz de discrepancias

| Capacidad | Documento del proyecto (fuente 4.5) | Documentación oficial 4.7 | Resultado de auditoría |
|---|---|---|---|
| SSAO | No disponible | **Disponible en Compatibility** | Corregir la clasificación documental; medir coste/calidad por GPU antes de usar. |
| SSR | No disponible | No disponible | Coincide. |
| SDFGI / iluminación global en tiempo real | No disponible | No disponible en Compatibility | Coincide en lo esencial; distinguir VoxelGI, SDFGI y LightmapGI. |
| Niebla volumétrica | No disponible | No disponible | Coincide. |
| DOF (Depth of Field) | No disponible | No disponible | Coincide. |
| Subsurface scattering | No disponible | No disponible | Coincide. |
| Decals | No disponible | No disponible | Coincide. |
| FXAA / TAA | No disponible | No disponibles en Compatibility | Coincide. |
| Compute shaders | No disponible | No disponibles en Compatibility | Coincide. |
| Proyectores de luz | No disponible | Light projector textures no disponibles | Coincide. |
| Fog de profundidad/altura, glow y tone mapping | Disponibles | Disponibles | Coincide. |
| Screen texture y depth texture | Disponibles | Disponibles | Coincide. |
| MSAA 3D / SSAA | Disponibles | Disponibles | Coincide. |
| ReflectionProbe | 2 por malla | 2 por malla | Coincide. |
| Luces Omni/Spot | 8 por malla | 8 por malla | Coincide; el límite por vista/escena tiene otras condiciones. |

Esta tabla contrasta la lista documental con la tabla de capacidades oficial; no es una prueba en la Radeon HD 4300/4500 ni en el Moto G54.

## 4. Versión del motor: 4.7.2 frente a 4.8

El archivo oficial muestra que Godot 4.8 se publicó como estable el 10-dic-2026 y que Godot 4.7/4.7.2 continúa como rama de mantenimiento. El proyecto Ecos del Cosmos conserva Godot 4.7.2 como versión explícita en sus documentos, CI y PR históricas.

**Decisión de esta auditoría:** no migrar ni recomendar actualizar el proyecto de forma automática. Una actualización de motor sería una decisión del PO que requeriría copia de seguridad, importación, pruebas de regresión de todos los sistemas, render Compatibility en hardware objetivo y revisión de cambios de API. La existencia de 4.8 no convierte 4.7.2 en un estado incorrecto ni modifica la puerta de aceptación de 010A.

## 5. Qué se debe corregir cuando se autorice la sincronización de la fuente

1. Cambiar la fuente de documentación 4.5 por la página oficial versionada de Godot 4.7.
2. Cambiar la fila SSAO a «soportado en Compatibility según la documentación 4.7; uso sujeto a prueba de rendimiento/calidad en GPU objetivo».
3. Mantener separados soporte del motor, disponibilidad del controlador y rendimiento real: que el renderer admita SSAO no garantiza que la Radeon antigua lo ejecute con buena calidad o coste.
4. Mantener la regla de presupuesto permanente: probar cada efecto nuevo y medir FPS, memoria, draw calls y estabilidad en dispositivos reales.
5. No activar efectos ni alterar código en esta auditoría; la fuente `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` en `main` permanece intacta.

## 6. Estado de la evidencia

- Revisión de documentación oficial de Godot 4.7: realizada.
- Comparación de fila SSAO y otras capacidades indicadas: realizada.
- Prueba real de SSAO en Godot 4.7.2, Radeon HD 4300/4500 y Moto G54: **no realizada**.
- Migración a Godot 4.8: **no propuesta como cambio de proyecto ni ejecutada**.
- Actualización de `CALIDAD_VISUAL_Y_RENDIMIENTO.md` en `main`: **no realizada**.

---
**Índice central:** [Documento Colmena](../COLMENA.md) — §14.123.