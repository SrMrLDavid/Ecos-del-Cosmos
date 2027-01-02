# INV-01 — segunda lectura: familias I, Voyager y utilidades de simulación — 2026-12-29

> Base: `main` SHA `a09e6102446679c040c282407b2ab6171a47163c`.
> Rama documental: `auditoria/inventario-integracion-recursos-2026-12-29`.
> Alcance: lectura de cabeceras y descripción inicial de 25 scripts de familias `init`, `program_components`, `singletons`, `static_utils`, `tree`, `tree_components`, `ui` y `ui_components`. No se afirma que los 25 estén auditados línea por línea.

## 1. Procedencia confirmada en los archivos examinados

Los 25 scripts de esta muestra contienen cabecera explícita de **I, Voyager**, atribución a Charlie Whitfield, copyright 2019–2026 y licencia **Apache License 2.0**. Entre ellos:

- `init/asset_preloader.gd`, `language_manager.gd`, `resource_initializer.gd`, `table_initializer.gd`.
- `program_components/body_2d_capturer.gd`, `body_2d_icon_saver.gd`, `cache_handler.gd`, `fragment_id_compositor_effect.gd`, `state_auxiliary.gd`.
- `singletons/astronomy.gd`, `core_initializer.gd`, `core_settings.gd`, `global.gd`, `settings_manager.gd`, `state_manager.gd`.
- `static_utils/arrays.gd`, `conversions.gd`, `debug.gd`.
- `tree/body.gd`, `camera.gd`, `world_environment.gd`.
- `tree_components/orbit.gd`.
- `ui/options_popup.gd`.
- `ui_components/framing.gd`, `selection_manager.gd`.

Esta evidencia permite atribuir esos archivos concretos; no autoriza a atribuir automáticamente cada archivo de esas carpetas al mismo autor. El resto debe verificarse individualmente.

## 2. Función aparente por familia

| Familia | Función indicada por las cabeceras/documentación de código | Interés potencial para Ecos |
|---|---|---|
| `init` | Precarga de assets, gestión de idioma, inicialización de recursos y tablas. | Patrones de carga, localización y arranque; evaluar si el arranque actual necesita alguna solución equivalente. |
| `program_components` | Captura 2D de cuerpos 3D, guardado de iconos, caché, efecto compositor por ID de fragmento y estado auxiliar. | Herramientas de iconos, caché y render; revisar especialmente coste de GPU y compatibilidad. |
| `singletons` | Constantes astronómicas, inicialización/configuración del núcleo, estado global y opciones. | Referencia para simulación astronómica y arquitectura de estado; evitar importar arquitectura completa sin adaptación. |
| `static_utils` | Utilidades para arrays, conversiones y depuración. | Posibles patrones reutilizables; comparar con utilidades propias para evitar duplicados. |
| `tree` | Cuerpos astronómicos, cámara y entorno de mundo. | Relevancia alta para representación de universo/sistemas; requiere separar comportamiento, render y dependencias. |
| `tree_components` | Órbitas y componentes de cuerpos. | Referencia técnica para movimiento orbital y visualización; contrastar con simulación propia y precisión requerida. |
| `ui` | Ventana de opciones. | Referencia de arquitectura de preferencias; no copiar su diseño visual sin evaluación. |
| `ui_components` | Enmarcado y gestión de selección. | Patrones de interfaz/editor que pueden ser útiles, sujetos a dependencias y accesibilidad. |

## 3. Riesgos y condiciones de reutilización

Apache-2.0 permite uso, modificación y redistribución bajo sus condiciones. Antes de integrar o distribuir cualquier archivo derivado, el proyecto debe conservar los avisos de copyright y licencia aplicables, entregar una copia de la licencia y documentar cambios; si el material incluye un archivo `NOTICE`, hay que revisar y reproducir sus avisos pertinentes. No debe eliminarse la atribución a I, Voyager ni presentarse el código como escrito originalmente por Ecos.

La licencia no resuelve por sí sola:
- compatibilidad con Godot 4.7.2 y el renderer Compatibility objetivo;
- dependencias de plugins, datos, escenas, shaders y recursos externos;
- coste de memoria/CPU/GPU en dispositivos modestos;
- adecuación del diseño arquitectónico al juego;
- compatibilidad de licencia de recursos asociados que puedan tener términos diferentes.

La presencia de `CompositorEffect` y captura/render de cuerpos implica que hay componentes que podrían depender de capacidades gráficas más exigentes que las disponibles en todos los equipos objetivo. Se deben probar alternativas y degradación funcional; no asumir que la ruta de GPU se ejecuta en todos los dispositivos.

## 4. Recomendación de integración

No importar I, Voyager completo como un bloque. Estudiarlo por capacidades y dependencias:

1. **Astronomía y órbitas:** comparar modelos y algoritmos con el sistema actual; decidir qué principios se reconstruyen y cuáles se pueden adaptar conservando atribución.
2. **Cuerpos y entorno:** mapear la separación entre modelo, representación visual, cámara y ambiente; evaluar una implementación propia compatible con el estilo artesanal y el presupuesto gráfico.
3. **Carga y datos:** estudiar inicialización, tablas y precarga para diseñar un pipeline de recursos más ligero, evitando cargar todo al inicio.
4. **Interfaz y selección:** rescatar patrones funcionales, no trasladar pantallas enteras sin revisión de identidad y accesibilidad.
5. **Caché y render auxiliar:** medir si el beneficio justifica el coste y mantener fallback para hardware de gama baja.

## 5. Alcance de la auditoría

Se verificó la cabecera de licencia y el propósito descrito en el encabezado de 25 archivos. No se ha hecho todavía:
- inventario exhaustivo de dependencias internas y externas;
- comparación de cada archivo con el upstream exacto de I, Voyager;
- auditoría de licencia de todos los recursos asociados;
- prueba de compilación/importación en Godot 4.7.2;
- benchmark de CPU/GPU/memoria;
- decisión de integración o modificación de código.

Por tanto, la conclusión es **procedencia Apache-2.0 confirmada para la muestra**, no “subsistema completo listo para integrar”.

## 6. Siguiente paso

Completar la muestra de `static_utils`, `tree`, `tree_components`, `ui`, `ui_components` y `ui_widgets`; revisar también los archivos raíz y los componentes no atribuidos. Después construir una matriz de dependencias y contrastar el subsistema astronómico de I, Voyager con las escenas y scripts realmente activos de Ecos.
