<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_MAIN_CALIDAD_RENDIMIENTO_Y_COMPATIBILITY_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 85501a40dd8719d8f0ca6e4447e4457cb52d4cf5. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de main: calidad, rendimiento y Compatibility

**Fecha:** 2026-12-21  
**Base inspeccionada:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Archivos:** `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md`, `juego/project.godot`, `juego/scripts/nucleo/ajustes.gd`, pruebas `prueba_fisica`, `prueba_jugable`, `prueba_arquitectura`.  
**Método:** inspección estática; no se ejecutó benchmark ni se midió hardware.

## 1. Renderer y proyecto real

`juego/project.godot` declara:
- Godot 4.7;
- renderer `gl_compatibility` tanto escritorio como móvil;
- viewport 1280×720 y stretch `canvas_items`;
- escena inicial `res://escenas/aviso.tscn`, no el menú.

La selección Compatibility es coherente con el objetivo de hardware antiguo, pero la documentación visual cita compatibilidad consultada en Godot 4.5 y deja expresamente pendiente validarla en 4.7.2 y en el teléfono. La existencia de una característica en Compatibility no garantiza buen rendimiento ni soporte en la GPU Radeon/Moto G54.

## 2. Calidad automática en main

El único gestor presente en main es `Ajustes`; no están en main `Calidad`, `VigilanteCalidad`, `lab_rendimiento` ni `calidad.json` de la rama PR #4.

`Ajustes.nivel_auto()` decide:
1. bajo si el nombre del adaptador contiene cadenas como llvmpipe, swiftshader, software, GMA, HD 3/4/5 o Intel HD antiguo;
2. si es móvil, bajo con hasta 4 núcleos y medio con más;
3. si es PC, medio con hasta 4 núcleos y alto con más.

No mide RAM, VRAM, ancho de banda, temperatura, consumo, memoria disponible, tiempo GPU/CPU ni capacidad real del renderer. Tampoco mide FPS para cambiar calidad dinámicamente. Es una heurística inicial, no un detector universal.

Para el equipo Radeon HD 4300/4500, el texto «HD 4» activaría nivel bajo. En un móvil con más de cuatro núcleos la heurística asigna medio, pero esto no demuestra que el juego sostenga 30 FPS ni respete memoria.

### Parámetros codificados
- Partículas: factores 0.35 / 0.7 / 1.0.
- Paso de modelado: dos tablas fijas por nivel.
- Los niveles no se derivan de mediciones del juego ni de un archivo de presupuesto.

## 3. Salvaguarda de efectos tras cierres

`Ajustes` registra etapa gráfica pendiente en `user://etapas.json`. Si en el siguiente arranque queda una etapa pendiente, la añade a `etapas_off`, registra el cierre en `user://registro.txt` y permite restaurar manualmente los efectos.

Esto evita repetir indefinidamente una etapa que pudo cerrar el juego, pero no distingue por sí solo un cierre inesperado de una salida normal mientras la etapa estaba activa. Debe probarse el flujo de inicio/fin y el comportamiento tras cerrar la aplicación en cada etapa; la lista puede permanecer desactivada hasta que el usuario la restaure.

## 4. Audio y buses en main

`Ajustes.preparar_buses()` crea dinámicamente los buses `Musica` y `Efectos` si faltan, y luego cambia volumen. `juego/project.godot` no define una distribución estática de buses.

La línea de audio posterior (#53/#61) mueve la arquitectura a buses estáticos y protege tareas de WorkerThreadPool. Esa solución está en PR no fusionadas; main todavía conserva la creación dinámica. No asumir que la corrección de audio de #61 está integrada.

## 5. Presupuestos y pruebas actuales

`docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` establece objetivos provisionales:
- teléfono: ≥30 FPS sostenidos, meta 45 en menús;
- PC modesto: ≥30 FPS en baja;
- 150k/400k triángulos visibles;
- 150/300 draw calls;
- 3/4 luces dinámicas;
- 800/2500 partículas;
- memoria «a medir» en ambos.

El documento dice que se calibrará con la compilación interna #2 en Moto G54. No contiene resultados medidos que confirmen esos valores.

Las pruebas actuales:
- `prueba_fisica.gd`: movimiento/deslizamiento y registro de comida, no benchmark.
- `prueba_jugable.gd`: terreno, gravedad, salto y estabilidad geométrica, no benchmark.
- `prueba_arquitectura.gd`: convenciones de capas, archivos y catálogos, no benchmark.
- No hay en main un laboratorio que compare efectos de Compatibility, mida p95/draw calls/memoria o vigile FPS en runtime.

El laboratorio y vigilante incluidos en PR #4 son herramientas de una rama no fusionada; el informe de PR #4 ya señala que su benchmark mide una escena de referencia y no el juego completo.

## 6. Brechas respecto a objetivos del PO

1. La meta de hardware extremo (1–2 GB mínimo y 4–6 GB máximo, según dirección del PO) aún no se convierte en límites medibles de proceso, picos, VRAM/texturas, streaming y almacenamiento.
2. No hay medición real en PC Radeon HD 4300/4500 ni Moto G54.
3. No hay FPS/frametime por etapa ni telemetría CPU/GPU/memoria en main.
4. La heurística por nombre/núcleos no puede sustituir detección de recursos.
5. No se ha demostrado que las características visuales del documento funcionen en Compatibility 4.7.2 en el hardware objetivo.
6. El nivel auto no se adapta en ejecución por FPS.
7. La salvaguarda de efectos necesita pruebas de cierre normal/anormal y restauración.
8. La corrección de buses estáticos no está en main.

## 7. Recomendaciones para una futura entrega

- Mantener Compatibility como base y probar cada técnica en Godot 4.7.2 real.
- Definir presupuestos de memoria de proceso y picos, texturas, geometría, draw calls, CPU/GPU, carga y almacenamiento; medir antes de fijar cifras.
- Probar la heurística con perfiles de GPU/RAM/CPU y añadir telemetría, sin asumir que nombre/núcleos son suficientes.
- Incorporar el laboratorio de PR #4 solo tras revisar sus límites y ejecutar escenarios representativos del juego completo.
- Validar bajo/medio/alto/auto en PC Radeon y Moto G54; registrar FPS medio/p95/frametime y memoria.
- Probar los efectos protegidos en cierres normales, inesperados y forzados.
- Reconciliar la arquitectura de audio de #53/#61 antes de integrar; no copiar buses dinámicos como solución definitiva.
- Mantener la calidad baja como una composición deliberada, no simplemente eliminar contenido esencial.

**Estado:** brechas confirmadas estáticamente en main SHA `adb730f`; no es benchmark ni validación física.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.89. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
