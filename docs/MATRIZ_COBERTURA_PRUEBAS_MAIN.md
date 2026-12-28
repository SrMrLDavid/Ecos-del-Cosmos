# Matriz de cobertura de pruebas y evidencias de main

**Corte:** 27-dic-2026. **Proyecto:** `juego/project.godot`.

## 1. Inventario encontrado

Hay 39 archivos GDScript en `juego/pruebas/`:
- 28 pruebas con prefijo `prueba_`;
- 8 capturadores visuales `captura_*`;
- 1 herramienta de exportación de audio;
- 2 escenas/demos de vitrina (`vitrina_comer.gd`, `vitrina_criatura.gd`).

El workflow main antes de ampliar la cobertura ejecutaba 9 pruebas headless y 1 captura de apertura con 16 imágenes. Eso no cubría todas las pruebas existentes.

## 2. Pruebas que se ejecutan como SceneTree

| Prueba | Sistema |
|---|---|
| `prueba_arquitectura.gd` | límites de arquitectura y catálogos |
| `prueba_carga_artesanal.gd` | láminas de carga |
| `prueba_celula.gd` | simulación celular y mundo |
| `prueba_cinematica_fases.gd` | secuencia, contacto y fases |
| `prueba_componentes_artesanales.gd` | componentes HUD artesanales |
| `prueba_consola_admin.gd` | consola de desarrollo |
| `prueba_criatura.gd` | malla procedural de criatura |
| `prueba_detector_entrada.gd` | detección de entrada |
| `prueba_fisica.gd` | locomoción celular |
| `prueba_genoma_dieta.gd` | genoma y dieta |
| `prueba_localizacion.gd` | es/en/zh_CN |
| `prueba_menu_1280.gd` | menú a 1280×720 |
| `prueba_microbios.gd` | población y comportamiento microbiano |
| `prueba_microcinematica.gd` | transición microcinemática |
| `prueba_modelo_colision_cosmica.gd` | balance de masa determinista |
| `prueba_nucleo.gd` | eventos, registro, escala y etapas |
| `prueba_persistencia.gd` | ranuras, migración, exportación/importación |
| `prueba_planeta.gd` | generación planetaria |
| `prueba_plataforma.gd` | compatibilidad y controles |
| `prueba_tema_artesanal.gd` | tema visual artesanal |
| `prueba_transicion_visual.gd` | transiciones visuales |
| `prueba_traspaso_cinematica.gd` | traspaso de cinemática |
| `prueba_universo.gd` | universo determinista |

Este listado de 23 pruebas SceneTree corresponde al corte documental del 27-dic. El workflow main ya ejecuta una cobertura ampliada: run #94 (28-dic) ejecutó 28 pruebas `prueba_*.gd` + cuatro wrappers Node (32 grupos). Las cuatro pruebas SceneTree que no estaban listadas aquí son `prueba_biblioteca_materiales_arquitectura.gd`, `prueba_perfil_entorno_planetario.gd`, `prueba_recursos_activos_paquete.gd` y `prueba_supervivencia_ambiental.gd`; además, el workflow sigue ejecutando `prueba_jugable.gd` como regresión histórica. La lista de ejecución verificada se documenta en la sección 6. Si una prueba revela regresión o código obsoleto, se documenta y corrige/archiva explícitamente, no se omite silenciosamente.

## 3. Pruebas basadas en Node

Cuatro pruebas heredan de `Node` y necesitan un árbol de escena:
- `prueba_audio.gd`;
- `prueba_navegacion.gd`;
- `prueba_pantalla.gd`;
- `prueba_pausa.gd`.

Se creó `pruebas/ejecutar_prueba_nodo.gd` para cargarlas dentro de un SceneTree headless y respetar su código de salida. Se ejecutan por separado con el controlador de audio Dummy cuando corresponda.

## 4. Prototipo legado y evidencias

- `prueba_jugable.gd` prueba el prototipo antiguo de superficie `Terreno/Jugador`. Se conserva como prueba histórica. El workflow #94 sí la ejecuta porque incluye todos los archivos `prueba_*.gd`; por tanto, puede bloquear CI aunque no sea requisito de aceptación de ORIGIN 001. No interpretar su resultado como prueba de que la etapa de superficie esté integrada.
- Los 8 archivos `captura_*` son evidencia visual, no sustituyen las pruebas lógicas. El workflow captura la apertura en Compatibility.
- `exportar_audio.gd` es una herramienta, no una prueba automatizada.
- `vitrina_comer.gd` y `vitrina_criatura.gd` son demos de vitrina, no runners.

## 5. Límites

- Headless no verifica percepción visual, escucha humana, tacto real ni rendimiento en dispositivos.
- `prueba_audio.gd` solo valida síntesis/buses/números con audio Dummy; el PO debe escuchar.
- `prueba_pantalla.gd` simula DPI y tamaños; no reemplaza Moto G54.
- La captura de Compatibility valida el render de CI por software, no la GPU Radeon antigua del PO.
- Toda prueba debe registrar semilla, dispositivo/configuración, SHA y resultado.


## 6. Ejecución verificada del workflow main — 28-dic-2026

- Workflow: **Ecos del Cosmos — Godot 4.7.2 validation**.
- Run #94: `52200553840`; commit `be8f6650700fdf9eaab455421fe5844cdcf45681`; resultado `completed / success`.
- Un job `validate`, todos sus pasos completados.
- 28 pruebas SceneTree con prefijo `prueba_` y cuatro pruebas Node lanzadas mediante `ejecutar_prueba_nodo.gd` (32 grupos):
  - SceneTree añadidas frente a la tabla anterior: `prueba_biblioteca_materiales_arquitectura.gd`, `prueba_perfil_entorno_planetario.gd`, `prueba_recursos_activos_paquete.gd`, `prueba_supervivencia_ambiental.gd`.
  - Se ejecuta también `prueba_jugable.gd`, que sigue siendo una prueba histórica del prototipo de superficie.
  - Wrappers Node visibles en logs: `node-prueba_audio.gd`, `node-prueba_navegacion.gd`, `node-prueba_pantalla.gd`, `node-prueba_pausa.gd`; los scripts de prueba subyacentes siguen siendo los cuatro indicados en la sección 3.
- No hay líneas `FALLO` en el log. `prueba_cinematica_fases`, `prueba_modelo_colision_cosmica`, apertura visual y microcinemática visual reportan `fallos=0`.
- Se generaron 50 PNG de evidencia: 16 capturas de apertura, 16 diagnósticos, 8 pantallas/UI, 4 microcinemáticas, 2 cargas y 4 dioramas.
- Los errores de descompresión y de escritura a una ruta deliberadamente no escribible aparecen en pruebas negativas de persistencia/importación. También hay mensajes de traducciones no importadas al inicio y recursos/RID aún en uso al salir. No produjeron fallos de aserción, pero los avisos de limpieza/importación deben seguirse.
- El artefacto de fuente de prueba y el artefacto visual son salidas de CI, no una entrega aceptada por el PO ni una prueba en el PC/teléfono del PO.
- La matriz no debe volver a usar «23 pruebas SceneTree» como cifra vigente. El inventario de pruebas, el workflow y las evidencias deben actualizarse juntos en cada cambio.

