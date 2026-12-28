<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_DOCUMENTAL_PR17_PR32_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 0afcb46dcccd09c706d4890b42ebc2d00378ef88. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación documental PR #17 y PR #32 — referencias, decisiones y propuestas

**Fecha:** 2026-12-21  
**Alcance:** lectura de los informes/propuestas, metadatos y reglas de coordinación registradas en PR #17 y #32.  
**Método:** inspección documental estática; no se ejecutaron proyectos externos ni Godot.

## 1. Estado y separación

### PR #17 — referencias externas
- Abierto, borrador, no fusionado.
- Base: `docs/memoria-y-coordinacion`, SHA `8f6cffa3c86a1a99498eef06afd70448988a83af`.
- Head: `chatgpt/referencias-externas-ecos-20261214`, SHA `8ba2b0a08776def63eabc2aeadde7a942aecc8c4`.
- Un archivo de informe documental, 260 adiciones. No modifica `juego/`.

### PR #32 — revisión integral previa a E010 v2
- Abierto, borrador, no fusionado.
- Base: `claude/e008-evaluacion-y-guion-v1`, SHA `bdeea3e1931c0a4266419c3017eec166ce799d2a`.
- Head: `chatgpt/revision-integral-pre-E010v2-20261217`, SHA `d2c60a3d1c83ac8efd504c48e51316be0e7ea6c9`.
- Ocho archivos documentales. No modifica `juego/`, no modifica PR #31 y no autoriza integración.

Ambos son ramas documentales separadas. Ninguno convierte una referencia externa o una propuesta de ChatGPT en dependencia, decisión aprobada o función implementada.

## 2. PR #17 — mapa de referencias y límites de uso

El informe cubre 25 enlaces entregados por el PO, agrupados en:
- Spore/Dark Injection: libertad creativa y experiencia del editor como referencia conceptual; no copiar modelos, piezas, texturas, audio, interfaces ni archivos extraídos.
- Simulación evolutiva/ecológica: Artificial Evolution, Thrive, Genesis, LifeSim, Evolution Simulator, Character Life Simulator, God Machine y Game of Life.
- Generación procedural: GODS, Voxel Tools/Solar System Demo, GDVoxelTerrain, TerraForge, ProceduralPlanetGodot, Hoimar Planet-Generator y ProceduralGalaxy.
- Recursos Godot Asset Library y ejemplos de terreno destructible 2D.

### Candidatos de estudio prioritarios descritos
- Artificial Evolution: separar simulación Python y representación Godot, ticks fijos, herencia, linajes, telemetría y experimentos reproducibles. La validación publicada descrita era Apple Silicon/M3; no extrapolar a PC antiguo o Android.
- GODS: semillas y continuidad galaxia→sistema→planeta→superficie; referencia arquitectónica amplia, orientada a PCVR/escritorio, no base directa para importar.
- Thrive: referencia biológica importante, pero GPL-3.0-or-later; no copiar código sin decisión explícita de licencia.
- Spore/Dark Injection: observar UX del editor, colocación, simetría, escalado y pintura; mantener diseño original, presupuesto ADN y contrapartidas propias.
- Voxel Tools/GDVoxelTerrain/TerraForge/Hoimar: estudiar chunks, LOD, streaming, SDF, Marching Cubes/Surface Nets y origen flotante, sin asumir compatibilidad Android/Compatibility.

### Estado de evidencia
El informe es una investigación inicial de páginas, README, metadatos y licencias visibles. No clonó ni ejecutó proyectos, no probó Godot 4.7.2/Compatibility/Android, no midió rendimiento y no importó código/recursos. Señala límites de acceso en algunas wikis y discrepancias/licencias pendientes (incluida TerraForge). Las consultas exactas y las 25 URL originales se preservan en el informe fuente.

### Criterio de licencia
- MIT/CC0 requieren confirmar el alcance de la licencia y los assets/dependencias.
- GPL-3.0-or-later no se incorpora sin decisión del PO y análisis de consecuencias.
- Sin licencia confirmada: estudio de ideas generales, no copia de código/arte.
- Contenido de Spore/Dark Injection: no incorporar recursos extraídos.

## 3. PR #32 — revisión científica, diseño y secuencia de autoridad

El paquete incluye:
1. Revisión de microbio sensorial, protocélula, hábitats y herencia.
2. Propuesta R0–R6 v2 para muerte, descendencia, recursos y linaje.
3. Guion E008 v2 «La señal».
4. Dirección sonora original.
5. Dirección artística Cosmic Handcrafted Stop-Motion.
6. Actualizaciones de coordinación, decisiones del PO y tareas.

### Propuestas, no decisiones automáticas
- **E008 v2:** prólogo de misterio y señal, conectando universo, planeta/hábitat real de la partida y organismo; duración orientativa 40–55 s, saltabilidad, 0–3 frases, sin explicar el origen de la vida ni revelar el Eco. El Eco es ficción [F]. Pendiente de aprobación del PO; no autoriza cambios de cinemática.
- **R0–R6 v2:** reglas de muerte/descendencia, transferencia de recursos, dormancia, protección [F], extinción y registros genealógicos. La propia propuesta lista preguntas pendientes del PO; no se implementó ni probó.
- **Dirección sonora:** identidad original, variedad por timbre/ritmo/espacio/función, paleta de hábitats y mezcla por capas. El ZIP de sonidos del PO es referencia no reutilizable: no copiar, recortar, samplear, editar, clonar ni subir. Build #8 no estaba aprobada auditivamente; el oído del PO es criterio final.
- **Dirección artística:** lenguaje artesanal/material táctil, dioramas y stop-motion selectivo, no «todo de plastilina» ni copia de obras; prioridad a legibilidad y rendimiento en Compatibility/dispositivos modestos. No es biblia visual final aprobada.

### Decisiones del PO que sí constan en el material
- Protocélula estilizada, sin afirmar cómo fue la primera vida; distinguir hecho/hipótesis/licencia.
- Editor de libertad guiada por linaje/herencia/condiciones; partes con costes, ventajas, desventajas y requisitos; intervención tras primera división exitosa.
- Muerte individual definitiva; continuar con descendiente viable; extinción posible conservando descubrimientos/registros; detalles cuantitativos aún pendientes.
- Gotas atmosféricas como hábitat poco frecuente y diferenciado, distinguiendo fenómeno físico, hipótesis y extrapolación/ficción.
- Etiquetas de nutrición simples en HUD y términos científicos en fichas; percibir luz no equivale a fototrofia.
- No incorporar código GPL ni recursos de terceros sin revisión de licencia.
- Linaje e identidad reproducibles desde ORIGIN 001; árbol completo en etapa posterior.
- El audio debe tener identidad propia y variedad; el PO no aprobó aún mezcla ni muestras finales.

La decisión del PO sobre el microbio sensorial fue inicialmente autorizar estudiar/preparar diseño; luego la autorización específica para la ampliación pequeña quedó registrada en PR #31. Esto no autoriza convertir el microbio en sistema completo de evolución ni altera las limitaciones de PR #31.

## 4. Regla de secuencia que bloquea implementación

PR #32 registra una instrucción explícita del PO:
1. ChatGPT termina documentación.
2. El PO indica a Claude preparar ORIGIN 001 E010 v2 usando esa documentación.
3. Después de que Claude entregue E010 v2, el PO declara expresamente el turno de código de ChatGPT.

Hasta esa declaración, ChatGPT no modifica código ni recursos del juego. Terminar una auditoría documental o alcanzar una entrada no concede ese turno automáticamente. La actividad actual sigue siendo exclusivamente documental en rama, sin tocar `juego/`.

## 5. Conclusión operativa

1. Mantener PR #17 como inventario de referencias y mapa de riesgos; antes de seleccionar dependencias, completar licencias, inspección técnica y pruebas de compatibilidad.
2. Mantener PR #32 como paquete de propuestas y revisión; no tratar sus documentos como aprobaciones de implementación.
3. Las decisiones explícitas del PO prevalecen sobre propuestas R0–R6, guion, arte y audio.
4. Preservar la prohibición de reutilizar audios de referencia y recursos extraídos de Spore/Dark Injection.
5. Respetar la secuencia de E010 v2 y el turno explícito de código de ChatGPT.

**Estado:** reconciliación documental de #17/#32 completada en el alcance descrito. Propuestas y dependencias siguen pendientes de aprobación; no hay implementación autorizada por este informe.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.77. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
