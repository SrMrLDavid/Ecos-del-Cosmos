# INV-IVY-01 — Reconciliación con la organización original I, Voyager

> Fecha de consulta: 2026-12-30
> Rama de trabajo: `auditoria/inventario-integracion-recursos-2026-12-29`
> Commit del inventario Ecos comparado: `3fd155b95d705d42919ce563448ef5dd84e3c64a`
> Fuentes: repositorios públicos oficiales de la organización `ivoyager`; comparación estática de árboles Git. No se descargaron ni ejecutaron los paquetes de assets.

## 1. Cambio de criterio

La URL facilitada por el usuario (`https://github.com/ivoyager`) permite consultar la fuente oficial y no solo los fragmentos ya copiados a Ecos. A partir de ahora, I, Voyager se trata como un ecosistema de repositorios coordinados: núcleo, aplicación Planetarium, plugins auxiliares, plantilla de proyecto, herramientas y distribución separada de assets.

La instrucción del usuario es estudiar código original y archivos complementarios que falten, y aprovechar/adaptar/combinar/mejorar lo útil dentro de Ecos. Esto autoriza el análisis y la preparación de adaptaciones, pero no significa importar el proyecto completo ni reemplazar sistemas existentes sin pruebas.

## 2. Reconciliación de archivos: núcleo original vs Ecos

Comparación de rutas relativas de los árboles Git:
- Fuente: `ivoyager/ivoyager_core`, rama `master`, 588 blobs.
- Ecos: rutas bajo `juego/`, commit indicado arriba.
- Coincidencia exacta de ruta: **585/588** archivos del núcleo.
- Los tres archivos no encontrados en la misma ruta son plantillas de incidencias de GitHub (`.github/ISSUE_TEMPLATE/astronomical_inaccuracy.md`, `config.yml`, `other_issue.md`). No son componentes de ejecución del juego.

**Conclusión:** el núcleo fuente está ya casi íntegramente representado en el árbol de Ecos por rutas, mucho más de lo que sugería una revisión de muestras. El trabajo pendiente no es copiar otra vez el core, sino verificar que sus dependencias externas, datos, assets, configuración, versiones y escenas de uso estén completas y que la integración real con el juego sea intencional.

La coincidencia de ruta no prueba que cada archivo esté habilitado, actualizado, referenciado o funcionando. Tampoco prueba que las dependencias descargadas estén presentes. Se debe comparar contenido/SHA/versiones en los casos donde se vaya a adaptar.

## 3. Repositorios complementarios oficiales

| Repositorio | Rol descrito por su proyecto | Comparación exacta de rutas contra `juego/` | Lectura para Ecos |
|---|---|---:|---|
| `ivoyager/planetarium` | Aplicación de planetario basada en Core, con UI, navegación, escenas y web export. | 13/82 blobs exactos; 69 no presentes en la misma ruta. | Referencia de aplicación completa, paneles, escenas, universo y navegación; no se copia como juego. |
| `ivoyager/ivoyager_tables` | Plugin para importar tablas y exponer datos procesados/estáticamente tipados. | 8/24 exactos; 16 faltantes. | Complemento potencial para catálogos astronómicos y datos científicos. Ver si Ecos ya tiene pipelines equivalentes. |
| `ivoyager/ivoyager_units` | Conversión de unidades y formateo de cantidades. | 8/21 exactos; 13 faltantes. | Candidato acotado para unidades físicas, científicas y UI; evitar duplicar utilidades actuales. |
| `ivoyager/ivoyager_save` | Guardado/carga de árboles de escenas procedurales por propiedades declaradas. | 7/38 exactos; 31 faltantes. | Referencia para persistencia de escenas generadas; no sustituye automáticamente guardados de jugador, progreso, inventario o migraciones. |
| `ivoyager/ivoyager_table_importer` | Plugin anterior de importación de tablas. | 8/21 exactos; 13 faltantes. | Posible tecnología histórica/alternativa; evaluar frente a `ivoyager_tables` actual, no instalar ambos a ciegas. |
| `ivoyager/ivoyager_assistant` | Plugin de asistente y automatización de pruebas/desarrollo. | 8/52 exactos; 44 faltantes. | Herramienta de desarrollo opcional; no es dependencia necesaria del juego publicado. No incorporar conexión a servicios IA sin decisión explícita. |
| `ivoyager/project_template` | Plantilla funcional tipo viewer con menú, UI, hotkeys y save/load. | 13/35 exactos; 22 faltantes. | Referencia de organización de escenas y flujo de aplicación; su GUI rápida no sustituye el diseño artesanal de Ecos. |
| `ivoyager/asset_downloads` | Descargas versionadas de assets y extras originales. | 6/6 blobs de documentación coinciden; los paquetes binarios se distribuyen en releases. | Fuente importante para completar referencias visuales; requiere revisar assets y licencias individualmente. |

Los números anteriores cuentan blobs y coincidencia de ruta exacta, no solo scripts. Entre las rutas con mismo nombre pero diferente ruta aparecen, por ejemplo, `editor_plugin.gd` y `widgets.gd`; no se consideran equivalentes ni se reemplazan sin cotejar contenido y contexto.

## 4. Assets: dependencia externa real

El README oficial de `planetarium` indica que sus submódulos y assets no están todos versionados en el repositorio principal; el plugin gestiona la descarga/actualización de assets. `asset_downloads` explica que distribuye `ivoyager_assets` y, por separado, `ivoyager_originated_extras`.

En la consulta de releases:
- `ivoyager_core` v0.2.3: publicado 2026-12-13.
- `planetarium` v0.2.3: publicado 2026-12-13.
- `project_template` v0.2.3: publicado 2026-12-13.
- `ivoyager_units` v0.2.3, `ivoyager_save` v0.2.3 y `ivoyager_assistant` v0.2.3: publicados 2026-12-13.
- `ivoyager_tables` v0.2.1: publicado 2026-10-15.
- `asset_downloads` v0.2.1: paquete `ivoyager_assets-v0.2.1.zip` de 414.790.901 bytes y `ivoyager_originated_extras-v0.2.1.zip` de 95.319.218 bytes.

Esto confirma que una parte considerable del contenido visual/geométrico se distribuye fuera del árbol de código y puede explicar huecos aparentes. También advierte que el paquete completo es grande para el objetivo de bajo consumo de Ecos: no descargar ni importar todo en el runtime sin filtrar y medir.

## 5. Licencias: separar código de assets

Los README oficiales describen el código fuente I, Voyager bajo Apache-2.0. Para los assets, la organización mantiene documentación separada:
- `IVOYAGER_ASSETS.md`: inventario de cada archivo, su origen, proceso y licencia.
- `3RD_PARTY.md`: contenido de terceros y condiciones/licencias.
- `CREDITS.md`: reconocimientos y fuentes de datos.

Por tanto:
1. Apache-2.0 del código no convierte automáticamente en Apache-2.0 los modelos, mapas, texturas, catálogos ni grabaciones.
2. Cada asset candidato debe rastrearse hasta la entrada individual y su licencia.
3. Si se adapta código Apache-2.0, mantener avisos, copia de licencia y avisos de cambios en archivos modificados, junto con NOTICE/atribuciones aplicables.
4. No asumir que los paquetes descargados tienen una licencia uniforme.

## 6. Qué complementar en Ecos — propuesta de integración por capas

### Capa A — Núcleo astronómico ya presente
- No volver a copiar el core entero.
- Verificar versión y procedencia de los 585 archivos coincidentes.
- Mapear plugins/autoloads, recursos, datos, shaders, tablas y escenas realmente usados.
- Identificar archivos huérfanos, cambios locales y dependencias que solo aparecen en el proyecto original.

### Capa B — Complementos funcionales faltantes
Prioridad de evaluación:
1. **Tables + Units:** posible base de datos astronómicos, unidades, formateo y conversión.
2. **Planetarium:** paneles, navegación, inspector, selección, vistas, controles de tiempo/cámara como patrones que se pueden adaptar a los menús dinámicos de Ecos.
3. **Save:** estudiar el guardado de árboles procedurales para sistemas/planetas/escenas; integrarlo solo si complementa el guardado actual y respeta migraciones.
4. **Project Template:** comparar arranque, menús, flujo de escenas y estructura, sin adoptar su apariencia.
5. **Table Importer:** mantener como antecedente/alternativa hasta determinar si el plugin actual lo reemplaza.
6. **Assistant:** mantener como herramienta opcional de desarrollo, no dependencia del juego.

### Capa C — Assets selectivos
- Recuperar solo un lote pequeño de modelos, mapas, iconos o materiales necesarios para un prototipo.
- Leer los manifiestos/licencias de cada archivo.
- Priorizar recursos que aporten valor a un sistema concreto (cuerpos celestes, mapas, modelos de nave/sondas, iconos de inspección).
- Convertir/reducir texturas y mallas para Compatibility y hardware modesto.
- Crear sustitutos procedurales/artesanales cuando el asset externo no encaje con la identidad visual de Ecos.

### Capa D — Integración con sistemas propios
I, Voyager aporta sobre todo simulación astronómica, visualización de cuerpos, órbitas, escalas, datos y navegación. Ecos debe conservar y ampliar su identidad de evolución, biología, ecología, supervivencia, construcción, exploración y generación procedural.

No adoptar sin diseño propio:
- simulación orbital como si fuera colisión destructiva;
- datos del Sistema Solar real como universo procedural de todos los jugadores;
- visuales físicamente calibrados como estética obligatoria;
- HUD de planetario como sustituto de interfaz de juego;
- guardado de escena como guardado integral de partida.

La meta es reutilizar componentes útiles y completar dependencias, no transformar Ecos en otro planetario.

## 7. Próximas tareas verificables

1. Comparar hashes/contenido de los archivos core con upstream para detectar versiones antiguas, cambios locales y divergencias, empezando por clases ya revisadas y dependencias de órbitas.
2. Leer los archivos faltantes de Tables, Units y Save junto con sus pruebas y configuración; mapear equivalentes de Ecos.
3. Comparar escenas/UI de Planetarium y Project Template con las escenas/menús actuales de Ecos.
4. Auditar submódulos y configuración de plugin de upstream para detectar rutas de assets/dependencias ausentes.
5. Consultar manifiestos de assets y descargar solo un lote pequeño autorizado/útil; verificar LFS por separado.
6. Crear prototipos aislados y medir importación, memoria y FPS en Godot 4.7.2 Compatibility antes de integrar.
7. Registrar cada adaptación como derivada de upstream, con archivo fuente, commit/tag, licencia, cambios y pruebas.

## 8. Límites de esta reconciliación

- La comparación es por ruta Git y no es una certificación de equivalencia semántica.
- No se descargaron los ZIP de assets (paquetes de cientos de MB), ni se validaron sus hashes o contenido interno.
- No se ejecutó Planetarium ni los plugins.
- No se cambió runtime ni assets de Ecos.
- No se modificaron los repositorios originales de I, Voyager.
- No se fusionó ninguna PR.


## Precisión posterior: rutas no equivalen a instalación

La comparación posterior de SHA precisa el resultado inicial: de las 585 rutas coincidentes del Core, 579 tienen blobs idénticos y 6 difieren (configuración/README del proyecto y `plugin.cfg`, que en Ecos es el descriptor de Voxel Destruction). El código del Core está mayoritariamente conservado, pero no instalado en `addons/ivoyager_core/`; la carpeta `addons/` está aislada por `.gdignore` y `project.godot` no habilita el plugin. Véase [INV-IVY-02 — estado real de instalación](INV-IVY-02_ESTADO_REAL_INSTALACION_NUCLEO_IVOYAGER_2026-12-30.md). Esta precisión no invalida la coincidencia de rutas, pero evita confundir copia de fuentes con integración funcional.
