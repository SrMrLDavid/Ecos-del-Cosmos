# Auditoría de procedencia de módulos heredados y estructura I, Voyager

**Fecha:** 27-dic-2026  
**Base:** `main` en `d0eeaf16486538d366ecced494c2e66058e1b48a` (documentación enlazada; código del proyecto sin cambios en esta pasada).  
**Tipo:** inspección de README, reglas del proyecto, licencias y carpetas heredadas.

## 1. Hallazgo principal

La carpeta `juego/` contiene el proyecto Godot de Ecos del Cosmos, pero el árbol también conserva una base considerable de I, Voyager y otras herramientas/proyectos. Por tanto, no se puede interpretar cada carpeta de `juego/` como código propio de Ecos solo porque esté dentro del proyecto principal.

La evidencia consultada incluye:

- `juego/3RD_PARTY.md` identifica expresamente software y archivos de terceros usados/distribuidos por I, Voyager y remite a su inventario maestro.
- `juego/IVOYAGER_ASSETS.md` documenta procedencia, copyright y licencia de assets individuales.
- `juego/LICENSE` declara MIT y copyright 2021 matterda; no reemplaza las licencias específicas de los assets enumerados en 3RD_PARTY/IVOYAGER_ASSETS.
- `juego/.gitmodules` registra `godot-cpp` como submódulo separado.
- `juego/AGENTS.md` ordena no cargar automáticamente demos, proyectos, assets o extensiones externas y conservar su procedencia.
- `juego/ui_widgets/.gdignore` y `juego/program/.gdignore` explican que el material es externo/experimental, está conservado en Git y no pertenece al runtime activo de Ecos.

## 2. Familias identificadas

| Ruta | Evidencia / contenido observado | Clasificación de trabajo |
|---|---|---|
| `juego/ui_widgets/` | Widgets GDScript y escenas para controles de cámara, fecha, exposición, HUD, navegación, selección, tiempo y vistas; contiene `.gdignore` que declara material externo/experimental. | Código heredado de referencia; preservar estructura y estudiar componentes reutilizables, no mover a runtime propio por ahora. |
| `juego/program/` | Managers de cámara, exposición, gráficos, entrada, guardado, scheduler, capturas, velocidad, vistas, wiki y construcción de sistemas; contiene `.gdignore` externo/experimental. | Arquitectura externa de referencia; conservar y extraer patrones selectivamente. |
| `juego/tree/` | Modelos de cuerpo, posición, cámara, luces, órbitas, anillos, cuerpos menores, estrellas y entorno. | Familia de visualización/árbol astronómico heredado; estudiar API, licencia y dependencias antes de cualquier portado. |
| `juego/ui_components/` | Componentes de controles, framing, composición, selección y vista. | Componentes UI heredados; estudiar comportamiento y accesibilidad, no asumir compatibilidad directa con el tema propio. |
| `juego/static_utils/` | Utilidades de arrays, conversiones, debug, archivos, matemáticas, fotometría, strings, árbol y widgets. | Biblioteca de utilidades heredada; comparar semántica con utilidades propias antes de adaptar o reemplazar. |
| `juego/scripts/` | GDScript propio organizado en subcarpetas y raíz C# con herramientas de build/localización/empaquetado. | Clasificar archivo por archivo; no trasladar herramientas ni dependencias a carpetas de gameplay. |

Las carpetas listadas no deben declararse inútiles. Algunas contienen capacidades potencialmente valiosas para el mapa astronómico, cámaras, órbitas, anillos, cuerpos menores, selección, exposición, UI, persistencia y herramientas.

## 3. Regla de organización resultante

La organización final debe separar al menos estas capas:

1. **Runtime original de Ecos:** lógica GDScript, escenas, datos y recursos con consumidores del juego.
2. **Herramientas propias:** importadores, validadores, generadores, scripts de build, empaquetado y automatización.
3. **Referencias externas preservadas:** I, Voyager y otros proyectos, con su estructura, créditos, licencias y dependencias.
4. **Portados originales:** implementaciones de Ecos que adaptan una capacidad externa, con pruebas y atribución cuando corresponda.
5. **Prototipos heredados:** demos antiguas y código experimental conservado para recuperar algoritmos/ideas.

No se deben copiar carpetas enteras al runtime ni reescribirlas por similitud de nombres. Tampoco debe romperse la jerarquía externa solo para que todas las carpetas tengan nombres uniformes.

## 4. Oportunidades de adaptación sin pérdida de capacidades

- **Árbol astronómico y órbitas:** estudiar `tree/` para cuerpos, anillos, posiciones, trayectorias y visualización; adaptar al modelo de datos/escala de Ecos.
- **Cámara y navegación:** estudiar `program/camera_handler.gd`, `body_proximity_monitor.gd` y gestores de vista para navegación por escalas; contrastar con la cámara propia y sus contratos.
- **Materiales y exposición:** estudiar gestores de exposición, oclusión solar y entorno; conservar compatibilidad con GL Compatibility y los perfiles de calidad.
- **UI:** estudiar widgets/componentes de selección, framing, navegación y tiempo; recrear la experiencia con la identidad artesanal de Ecos y sus controles adaptables.
- **Utilidades:** comparar matemáticas, fotometría, archivos, strings y estructuras con `static_utils/` y el núcleo propio. Reutilizar solo funciones cuya licencia, semántica, precisión y dependencia estén claras.
- **Assets:** utilizar `3RD_PARTY.md` e `IVOYAGER_ASSETS.md` como fuentes obligatorias para atribución/licencia por archivo. La licencia MIT del repositorio no concede automáticamente permisos sobre assets de terceros.

## 5. Siguiente auditoría

1. Leer el inventario de activos de I, Voyager por familias y extraer procedencia/licencia para cada recurso candidato.
2. Leer manifiestos de origen/versión y comparar la copia vendorizada con upstream para reconocer modificaciones locales.
3. Identificar consumidores, escenas, scripts y dependencias dentro del proyecto heredado.
4. Construir una matriz de capacidad externa → capacidad de Ecos existente → brecha → adaptación propia → licencia → pruebas.
5. Comparar `tree/`, `program/`, `ui_components/` y `static_utils/` con los módulos originales de Ecos sin mezclar sus clases globales ni sus autoloads.
6. Mantener los `.gdignore` mientras las familias sigan aisladas; retirarlos únicamente de módulos que hayan pasado revisión de procedencia y portado.
7. No eliminar ni mover las carpetas externas hasta tener un plan de archivo/ubicación y confirmar que no se rompe su valor como referencia.

## 6. Límites

Esta revisión no constituye una auditoría exhaustiva de las 49.996 referencias Spore ni de cada archivo de I, Voyager. No se ha verificado aquí la versión exacta de upstream ni la licencia individual de cada script/asset. No se movió, fusionó ni eliminó nada. El cierre de Godot en el equipo del PO sigue sin diagnóstico por falta del log exacto.
