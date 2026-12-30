# INV-04F — Cobertura real de CI: importación, pruebas automatizadas y paquete fuente

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR #70: abierta, draft, sin fusionar.  
> Workflow examinado: `.github/workflows/ecos-godot-validation.yml`.  
> Método: lectura estática del YAML, inventario de pruebas y consulta del estado de la ejecución vinculada al SHA actual. No se modificó el workflow.

## 1. Resultado ejecutivo

La cobertura de integración continua es más amplia de lo que sugería la revisión aislada de pruebas individuales. La CI:
- importa el proyecto con Godot 4.7.2 headless;
- verifica configuración y tabla de traducciones;
- ejecuta las pruebas raíz `prueba_*.gd`;
- ejecuta cuatro pruebas de nodos con un adaptador;
- hace un smoke test del arranque;
- genera capturas con Compatibility y renderizador de software;
- construye un paquete fuente, lo importa de nuevo y ejecuta una batería específica contra ese paquete.

El inventario encontró 32 scripts de prueba `prueba_*.gd` en el nivel raíz de `juego/pruebas/`: 28 van por ejecución directa y cuatro por un adaptador de nodos. Entre los tests integrados están:
- `prueba_microbios.gd`;
- `prueba_perfil_entorno_planetario.gd`;
- `prueba_biblioteca_materiales_arquitectura.gd`;
- `prueba_audio.gd` (a través del adaptador).

La carencia que permanece es la validación estructural de los diez JSON: no hay `prueba_datos.gd` en esa carpeta ni un paso equivalente visible en el workflow. Es el hueco que INV-04D recomendó cubrir.

## 2. Activación del workflow

El workflow se ejecuta:
- en `push` a `main`, cuando cambian `juego/**`, `docs/**`, `README.md` o el propio workflow;
- en `pull_request` hacia `main` con esos mismos filtros;
- mediante `workflow_dispatch`.

La tarea usa Ubuntu 24.04 y restaura o descarga Godot 4.7.2 estable para Linux x86_64. La suma de controles de descarga se verifica antes de descomprimir el ejecutable.

## 3. Fases automatizadas

| Fase | Comprobación | Tipo de evidencia |
|---|---|---|
| 1. Importación | `godot --headless --editor --import --quit`; comprueba nombre, versión/features, escena inicial y CSV de localización. | Importación automatizada real en CI, no en esta sesión local. |
| 2. Pruebas de scripts | Descubre `juego/pruebas/prueba_*.gd` en el nivel raíz, ejecuta 28 directamente y cuatro mediante `ejecutar_prueba_nodo.gd`. | Pruebas automatizadas headless. |
| 3. Smoke test | Ejecuta proyecto desde `project.godot` durante seis segundos headless. | Detección de fallos de arranque básicos. |
| 4. Captura de apertura | Renderizador Compatibility y software GL bajo Xvfb. | Capturas visuales reproducibles. |
| 5. Capturas de revisión | Menú, opciones, Protocélula, administrador, pausa, pantalla de carga, dioramas y microcinemática de división. | 16 capturas de apertura y 16 diagnósticos, más capturas adicionales de las pantallas de revisión. |
| 6. Evidencia renderizada | Verifica el número previsto de PNGs y los sube como artefacto. | Evidencia visual consultable por PR. |
| 7. Paquete fuente | Construye ZIP de candidato de prueba; omite `.godot`, carpetas aisladas por `.gdignore`, capturas y MP3. | Paquete fuente, no ejecutable ni APK. |
| 8. Reimportación del paquete | Importa el ZIP en una ubicación limpia, hace smoke test y ejecuta pruebas específicas de arquitectura, supervivencia ambiental, recursos activos, consola admin, juego y cinemática. | Comprueba que el paquete empaquetado mantiene los recursos necesarios de la ruta probada. |

### 3.1 Las cuatro pruebas con adaptador

El workflow no ejecuta las siguientes pruebas como scripts `SceneTree` directos; utiliza `pruebas/ejecutar_prueba_nodo.gd`:
- `prueba_audio.gd`;
- `prueba_navegacion.gd`;
- `prueba_pantalla.gd`;
- `prueba_pausa.gd`.

Las otras 28 pruebas raíz se ejecutan directamente, incluida la prueba HDRI y la de microbios. La prueba de cinemática usa el modo `--verbose`.

### 3.2 Pruebas específicas del paquete ZIP

Después de generar el paquete, el workflow lo importa y prueba de nuevo. La lista explícita incluye:
- `prueba_arquitectura.gd`;
- `prueba_supervivencia_ambiental.gd`;
- `prueba_recursos_activos_paquete.gd`;
- `prueba_consola_admin.gd`;
- `prueba_jugable.gd`;
- `prueba_cinematica_fases.gd`.

Esta fase es útil para distinguir una prueba que pasa en el árbol fuente de una función que realmente sobrevive al empaquetado. No ejecuta las 32 pruebas otra vez; ejecuta la selección indicada para el candidato de paquete.

## 4. Conexión con INV-04D e INV-04E

### 4.1 HDRI

`prueba_perfil_entorno_planetario.gd` cae en el bucle general porque:
- está directamente en `juego/pruebas/`;
- su nombre comienza con `prueba_`;
- no está entre las cuatro excepciones del adaptador.

Por tanto, la CI ejecuta la prueba que verifica las siete claves HDRI, las rutas con `ResourceLoader.exists`, la selección de perfiles y la aplicación de PanoramaSkyMaterial. La prueba existe y está conectada al workflow; su resultado depende de cada ejecución.

### 4.2 Microbios

`prueba_microbios.gd` también cae en el bucle general y se ejecuta directamente. Esto significa que la CI sí protege los invariantes conductuales del autómata microbiano. No valida la estructura del JSON antes de cargarlo.

### 4.3 Audio

`prueba_audio.gd` se ejecuta por el adaptador de nodos en headless con `--audio-driver Dummy`. Sus pruebas numéricas de señal pueden detectar regresiones de síntesis, pero no sustituyen la escucha humana ni una validación de esquema para las capas del JSON.

### 4.4 Biblioteca PBR

`prueba_biblioteca_materiales_arquitectura.gd` se ejecuta en la pasada general. Esto confirma que la biblioteca tiene una prueba integrada en el circuito, aunque no implica que haya pasado en la ejecución actual hasta que el job termine. Tampoco convierte su biblioteca de laboratorio en parte del flujo jugable de Protocélula.

## 5. Huecos y límites de la CI actual

1. **Esquema de catálogos:** no hay prueba raíz `prueba_datos.gd` ni una prueba de validación JSON dedicada. Los scripts de microbios, HDRI, audio y PBR validan sus subsistemas, no la estructura completa de los diez JSON.
2. **Pruebas fuera del nivel raíz:** el descubrimiento usa `find ... -maxdepth 1`; una prueba nueva dentro de una subcarpeta no entraría automáticamente en este bucle y tendría que declararse de manera explícita o cambiar el descubrimiento.
3. **Controlador de audio:** todas las pruebas de sonido son headless con controlador Dummy. No certifican el timbre escuchado, la mezcla ni la compatibilidad del dispositivo de audio del usuario.
4. **Hardware:** el render visual corre con software GL bajo Ubuntu/Xvfb, no sobre AMD Radeon HD 4300/4500 ni sobre Android de 1–2 GB de RAM.
5. **Memoria y rendimiento:** el workflow recoge imágenes y comprueba ejecución, pero no sustituye un benchmark de RAM/VRAM/FPS en dispositivos mínimos.
6. **Directorios aislados:** el empaquetador excluye directorios que contienen `.gdignore`; por lo tanto, la CI no importa ni prueba las bibliotecas externas en cuarentena. Esto es intencional para que el paquete de prueba contenga el proyecto activo, no los subproyectos enteros.
7. **Paquete:** produce proyecto fuente Godot 4.7.2, no ejecutable de Windows, APK ni build de consola.

## 6. Ejecución vinculada a esta PR (estado observado al revisar)

Para el head SHA `fde6bbc77cf5a0c4630e0c2e47d8f5f78846a48e`, GitHub lanzó:
- Run ID: `52790320156`;
- workflow: `Ecos del Cosmos — Godot 4.7.2 validation`;
- evento: `pull_request`;
- inicio: 2026-12-30 16:20:11 UTC;
- URL: [ejecución 52790320156](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52790320156).

En la consulta realizada:
- importación de recursos y traducciones: success;
- bucle de pruebas de scripts: success;
- smoke test del arranque: success;
- instalación del renderizador de software: success;
- capturas de apertura, menú/opciones/Protocélula/admin/pausa, carga/dioramas y microcinemática: success;
- verificación y subida de evidencias visuales: success;
- paso de construcción y verificación del paquete fuente: **in_progress**;
- subida de paquete y limpieza: pending.

Por ello el run completo todavía no tenía conclusión al redactar esta pasada. No se presenta como CI aprobada hasta que GitHub reporte `success` para el job y el run.

## 7. Recomendaciones de mejora (sin cambios aplicados)

- Añadir `prueba_datos.gd` con fixtures válidos e inválidos para los diez catálogos.
- Ejecutar `Datos.validar_todo()` dentro de esa prueba y ampliar los esquemas para microbios y sonido.
- Incluir casos de ruta inexistente, enum inválido, campo de tipo incorrecto y límites min/max invertidos.
- Mantener las pruebas HDRI, microbios, audio y PBR en el flujo general.
- Considerar que un test se agregue a un manifiesto explícito o que el descubrimiento incluya subcarpetas, para evitar pruebas silenciosamente omitidas.
- Añadir después una etapa de benchmark separada para memoria, FPS y controladores reales; no convertir la captura software en falsa evidencia de hardware mínimo.

## 8. Evidencia

| Archivo | SHA Git abreviado |
|---|---|
| `.github/workflows/ecos-godot-validation.yml` | `d47bbac07357` |
| `juego/pruebas/prueba_perfil_entorno_planetario.gd` | `91714873c11d` |
| `juego/pruebas/prueba_microbios.gd` | `44457aecf5fa` |
| `juego/pruebas/prueba_audio.gd` | `f6a3b0494277` |
| `juego/pruebas/prueba_biblioteca_materiales_arquitectura.gd` | `30f2c8` (SHA consultable en el árbol de la rama) |
| `juego/pruebas/ejecutar_prueba_nodo.gd` | `sha conservado en el árbol de la rama` |

## 9. Estado

**Completado:** mapa de triggers, versiones, entorno de ejecución, descubrimiento de pruebas, pruebas HDRI/microbios/audio/PBR y paquete; identificación de huecos y limitaciones.

**Pendiente:** resultado terminal del Run 52790320156; añadir validador de datos solo en un bloque futuro autorizado; benchmark de hardware real.

Este informe describe el workflow existente. No modifica las reglas de CI ni añade pruebas.
