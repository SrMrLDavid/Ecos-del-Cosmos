# Matriz de cobertura de pruebas y evidencias de main

**Corte vivo:** 29-dic-2026. **Proyecto:** `juego/project.godot`. **main auditado:** `a09e6102446679c040c282407b2ab6171a47163c`.

## 1. Inventario encontrado

Hay **44 archivos GDScript** en `juego/pruebas/`:
- 32 pruebas con prefijo `prueba_`;
- 8 capturadores visuales `captura_*`;
- 1 envoltorio para ejecutar pruebas basadas en Node (`ejecutar_prueba_nodo.gd`);
- 1 herramienta de exportación de audio;
- 2 demos de vitrina (`vitrina_comer.gd`, `vitrina_criatura.gd`).

El workflow actual ejecuta 28 pruebas que heredan de `SceneTree` como scripts directos y cuatro pruebas que heredan de `Node` mediante el envoltorio. Las ocho capturas visuales no sustituyen la revisión del PO.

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
| `prueba_biblioteca_materiales_arquitectura.gd` | biblioteca PBR de arquitectura |
| `prueba_jugable.gd` | terreno y jugador de superficie (modelo/prototipo aislado) |
| `prueba_perfil_entorno_planetario.gd` | perfiles de entorno planetario/HDRI |
| `prueba_recursos_activos_paquete.gd` | recursos necesarios en el paquete fuente 010A |
| `prueba_supervivencia_ambiental.gd` | núcleo desacoplado de supervivencia ambiental |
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

Esta tabla enumera las 28 pruebas que el workflow actual ejecuta directamente como `SceneTree`. Se añadieron al inventario anterior cinco pruebas: `prueba_biblioteca_materiales_arquitectura.gd`, `prueba_perfil_entorno_planetario.gd`, `prueba_recursos_activos_paquete.gd`, `prueba_supervivencia_ambiental.gd` y `prueba_jugable.gd`. Esta última sigue siendo una regresión del prototipo de superficie: ejecutarla en CI no significa que la etapa esté conectada al flujo de juego. Las cuatro pruebas `Node` se ejecutan aparte mediante el envoltorio. Si una prueba revela regresión o código obsoleto, se documenta y corrige/archiva explícitamente, no se omite silenciosamente.

## 3. Pruebas basadas en Node

Cuatro pruebas heredan de `Node` y necesitan un árbol de escena:
- `prueba_audio.gd`;
- `prueba_navegacion.gd`;
- `prueba_pantalla.gd`;
- `prueba_pausa.gd`.

Se creó `pruebas/ejecutar_prueba_nodo.gd` para cargarlas dentro de un SceneTree headless y respetar su código de salida. Se ejecutan por separado con el controlador de audio Dummy cuando corresponda.

## 4. Prototipo legado y evidencias

- `prueba_jugable.gd` prueba el prototipo de superficie `Terreno/Jugador`. El workflow de main, incluido el run #52376352157, la ejecuta porque incluye todos los archivos `prueba_*.gd`; puede bloquear CI aunque no sea requisito de aceptación de ORIGIN 001. No interpretar su resultado como prueba de que la etapa de superficie esté integrada.
- Los 8 archivos `captura_*` son evidencia visual, no sustituyen las pruebas lógicas. El workflow captura la apertura en Compatibility.
- `exportar_audio.gd` es una herramienta, no una prueba automatizada.
- `vitrina_comer.gd` y `vitrina_criatura.gd` son demos de vitrina, no runners.

## 5. Límites

- Headless no verifica percepción visual, escucha humana, tacto real ni rendimiento en dispositivos.
- `prueba_audio.gd` solo valida síntesis/buses/números con audio Dummy; el PO debe escuchar.
- `prueba_pantalla.gd` simula DPI y tamaños; no reemplaza Moto G54.
- La captura de Compatibility valida el render de CI por software, no la GPU Radeon antigua del PO.
- Toda prueba debe registrar semilla, dispositivo/configuración, SHA y resultado.


## 6. Ejecución verificada del workflow main — 29-dic-2026

- Workflow: **Ecos del Cosmos — Godot 4.7.2 validation**.
- Run #52376352157; commit `a09e6102446679c040c282407b2ab6171a47163c`; resultado `completed / success`.
- Un job `validate`; todos los pasos del job completados con éxito.
- 28 pruebas `SceneTree` ejecutadas directamente y cuatro pruebas `Node` lanzadas mediante `ejecutar_prueba_nodo.gd` (32 pruebas en total):
  - Pruebas añadidas respecto de la lista inicial de 23: `prueba_biblioteca_materiales_arquitectura.gd`, `prueba_perfil_entorno_planetario.gd`, `prueba_recursos_activos_paquete.gd`, `prueba_supervivencia_ambiental.gd` y `prueba_jugable.gd` (regresión del prototipo de superficie).
  - Wrappers Node visibles en logs: `node-prueba_audio.gd`, `node-prueba_navegacion.gd`, `node-prueba_pantalla.gd`, `node-prueba_pausa.gd`; los scripts de prueba subyacentes siguen siendo los cuatro indicados en la sección 3.
- No hay pasos fallidos en el job. Las pruebas y capturas requeridas completaron; este resultado corresponde al SHA exacto indicado, no a validación manual del PO.
- Se generaron 50 PNG de evidencia: 16 capturas de apertura, 16 diagnósticos, 8 pantallas/UI, 4 microcinemáticas, 2 cargas y 4 dioramas.
- En los logs históricos del run #94 se observaron errores esperados de descompresión/escritura en rutas negativas de persistencia, mensajes de traducciones aún no importadas y avisos de recursos/RID al salir. No se ha repetido la lectura detallada de esos fragmentos del log en el run #52376352157; mantenerlos como observaciones históricas que requieren confirmar si siguen presentes, no atribuirlos al último run sin evidencia.
- El artefacto fuente y las capturas son salidas de CI, no una entrega aceptada por el PO ni una prueba en el PC/teléfono del PO. La prueba `prueba_audio.gd` usa Dummy y sigue pendiente la escucha humana.
- La revisión visual automática se ejecutó en renderer Compatibility por software; no mide el rendimiento de la Radeon antigua del PO ni del Moto G54.
- La matriz no debe volver a usar «23 pruebas SceneTree» ni «39 archivos GDScript» como cifras vigentes. En el corte `a09e610` son 28 pruebas directas, cuatro Node, ocho capturadores, un envoltorio, un exportador y dos vitrinas (44 GDScript bajo `juego/pruebas/`). El inventario, workflow y evidencias deben actualizarse juntos.

