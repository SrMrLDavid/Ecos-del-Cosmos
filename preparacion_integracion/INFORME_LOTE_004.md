# Lote 004 — evaluación de clips anatómicos y eventos temporales

**Estado:** prototipo de datos y evaluación, no conectado al runtime.  
**Fecha:** 28-dic-2026.

## Evidencia de referencia y de Ecos

El Estudio 005 documentó muestras de clips de animación y gait de Spore, con canales corporales y eventos temporizados, y advirtió que el campo `length` no tiene unidad/FPS confirmado. También comprobó que Ecos ya tiene movimiento procedural en `Criatura`, deformación corporal gelatinosa y locomoción celular en `SimCelula`; por ello no se debe imponer un rig articulado a organismos ameboides.

El contrato propio `EcosClipAnatomico` usa tiempo normalizado 0..1 y canales abstractos. Este lote añade un evaluador puro para interpolar datos y detectar eventos cruzados, sin asumir FPS, segundos ni un esqueleto concreto.

## Artefactos

- `contratos/evaluador_clip_anatomico.gd`: evalúa una pista escalar o vectorial (array numérico), conserva estados discretos y obtiene eventos que cruzan un intervalo, incluso cuando el tiempo vuelve a cero al repetir un clip.
- `datos/ejemplos_clips.json`: ejemplos originales para contracción de membrana y un apéndice genérico.

## Límites deliberados

- No reproduce clips, crea AnimationPlayer, huesos, rigs ni nodos.
- No asume que un microorganismo tenga extremidades.
- No convierte ni copia los archivos de animación de Spore.
- No establece todavía curvas Bézier, easing por pista, cuaterniones ni retargeting; se añadirán solo si un caso de uso de Ecos lo requiere.
- El orden y rango de claves se valida con `EcosClipAnatomico`; el evaluador presupone un clip validado antes de consumirlo.

## Validación pendiente

Parsear GDScript con Godot 4.7.2; probar interpolación en claves intermedias, extremos, vectores, valores discretos y cruce de eventos en bucle; probar clips malformados y rendimiento. Los JSON se parsearán antes de considerar este lote apto para integración.
