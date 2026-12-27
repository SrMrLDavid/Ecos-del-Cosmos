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

La suite principal debe ejecutar las 23 pruebas SceneTree que corresponden al runtime vigente. La lista se amplía en el workflow; si alguna prueba revela una regresión o código obsoleto, se documenta y se corrige/archiva explícitamente, no se omite silenciosamente.

## 3. Pruebas basadas en Node

Cuatro pruebas heredan de `Node` y necesitan un árbol de escena:
- `prueba_audio.gd`;
- `prueba_navegacion.gd`;
- `prueba_pantalla.gd`;
- `prueba_pausa.gd`.

Se creó `pruebas/ejecutar_prueba_nodo.gd` para cargarlas dentro de un SceneTree headless y respetar su código de salida. Se ejecutan por separado con el controlador de audio Dummy cuando corresponda.

## 4. Prototipo legado y evidencias

- `prueba_jugable.gd` prueba el prototipo antiguo de superficie `Terreno/Jugador`. Se conserva como prueba histórica, pero no bloquea la suite de ORIGIN 001 mientras ese prototipo siga fuera del flujo activo.
- Los 8 archivos `captura_*` son evidencia visual, no sustituyen las pruebas lógicas. El workflow captura la apertura en Compatibility.
- `exportar_audio.gd` es una herramienta, no una prueba automatizada.
- `vitrina_comer.gd` y `vitrina_criatura.gd` son demos de vitrina, no runners.

## 5. Límites

- Headless no verifica percepción visual, escucha humana, tacto real ni rendimiento en dispositivos.
- `prueba_audio.gd` solo valida síntesis/buses/números con audio Dummy; el PO debe escuchar.
- `prueba_pantalla.gd` simula DPI y tamaños; no reemplaza Moto G54.
- La captura de Compatibility valida el render de CI por software, no la GPU Radeon antigua del PO.
- Toda prueba debe registrar semilla, dispositivo/configuración, SHA y resultado.
