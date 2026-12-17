# Inventario y evaluación de los archivos de referencia Spore P1/P2

**Fecha:** 2026-12-17  
**Responsable:** ChatGPT  
**Estado:** inventario y análisis documental; no se incorporan activos al juego.  
**Origen:** dos ZIP proporcionados por el PO en esta conversación.  
**Regla central:** los ZIP se conservan como material privado de referencia del PO. No se suben al repositorio público ni se extraen activos originales para distribuirlos.

## 1. Resumen ejecutivo

Los dos archivos parecen contener datos y recursos extraídos de un paquete del juego **Spore**. La evidencia interna incluye rutas y nombres de recursos propios de Spore y un `config.properties` en P2 que indica:

- `isReadOnly=true`
- `packPathType=SPORE`
- `packageName=Spore_(Game_&_Graphics).package`

No se encontró un archivo LICENSE, LICENCE, README, NOTICE ni un permiso de redistribución por nombre en el inventario. En P2 aparece un config.properties con isReadOnly=true, packPathType=SPORE y packageName=Spore_(Game_&_Graphics).package. La EULA de Spore para PC declara que EA reserva sus derechos sobre personajes, historias, imágenes, gráficos, animaciones, vídeo, música, texto y activos usados para crear y animar criaturas; además, restringe copiar, distribuir, modificar y crear obras derivadas de componentes del software. La EULA debe leerse junto con la legislación aplicable, y este informe no es asesoría jurídica. A efectos prácticos del repositorio público de Ecos del Cosmos, no se deben subir ni incorporar estos recursos sin una autorización o licencia independiente que lo permita.

**Aclaración importante sobre la intención del PO:** los ZIP sí se entregaron para ser estudiados activamente y aportar ideas a sistemas propios de evolución, editor, anatomía, animación, interfaz, escenarios, efectos, menús y cinemáticas. El informe no pretende prohibir su análisis ni convertirlos en material intocable. La distinción es entre analizar su función y crear una solución independiente, frente a copiar, portar literalmente o redistribuir activos de procedencia EA/desconocida. Se debe revisar cada archivo y su licencia por separado cuando se plantee reutilizar código o recursos de terceros. El PO pide además que los sistemas e imágenes originales sean diferentes y específicos de Ecos del Cosmos; una simple alteración cosmética de una imagen protegida no garantiza originalidad legal.

## 2. Huellas verificadas de los archivos

| Archivo recibido | Tamaño comprimido | Archivos internos (sin carpetas) | Tamaño descomprimido | SHA-256 |
|---|---:|---:|---:|---|
| `Spore (Game & Graphics)(P1).zip` | 515,883,662 bytes | 15,413 | 1,094,948,714 bytes | `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb` |
| `Spore (Game & Graphics)(P2).zip` | 359,109,915 bytes | 34,581 | 742,233,044 bytes | `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa` |
| **Total** | **874,993,577 bytes** | **49,994** | **1,837,181,758 bytes** | — |

Los hashes identifican exactamente los ZIP examinados. Si el PO vuelve a entregar versiones distintas con el mismo nombre, se debe comparar el hash, no asumir que son iguales.

## 3. P1: familias de recursos encontradas

Extensiones principales:

| Extensión | Cantidad | Lectura general del tipo de recurso |
|---|---:|---|
| `.dds` | 3,556 | Texturas |
| `.prop_t` | 2,723 | Definiciones/configuración del paquete |
| `.png` | 2,329 | Iconos e imágenes |
| `.anim_t` | 2,223 | Datos relacionados con animaciones |
| `.locale` | 1,955 | Datos de localización |
| `.rw4` | 1,772 | Recursos/modelos de formato Spore |
| `.blockdata` | 282 | Datos binarios del paquete |
| `.cell_t` | 223 | Datos del subsistema de células |
| `.structure_t` | 169 | Datos de estructuras |
| Otros | 201 | Tablas, triggers, configuraciones y recursos diversos |

Directorios relevantes por número de archivos:

| Directorio | Archivos | Interés de estudio |
|---|---:|---|
| `animations~` | 10,613 | Organización de animaciones, clips y recursos relacionados |
| `common~` | 634 | Recursos compartidos |
| `AssetBrowserGraphics` | 530 | Navegación y presentación de catálogos de recursos |
| `building_rigblock~` | 448 | Definiciones modulares de piezas |
| `buildingpainticons~` | 290 | Familias de iconos de pintura |
| `cell_rigblock~` | 116 | Definiciones de partes celulares |
| `cell_editorModel~` | 58 | Modelos ligados al editor celular |
| `cellparticons~` | 41 | Iconos de partes celulares |
| `CellEditorTemplates` | 28 | Organización por plantillas del editor celular |
| `cellpainticons~` | 25 | Iconos de pintura celular |
| `AssetBrowserConfig` | 138 | Organización/configuración del navegador de recursos |
| `AssetBrowserFeedItems` | 127 | Elementos de catálogos o feeds |
| `calloutDialogs` | 119 | Diálogos contextuales |

Lectura: P1 contiene un gran paquete de animación y un subconjunto que ayuda a estudiar cómo se organiza un editor celular por plantillas, modelos, partes, iconos y definiciones. No se puede concluir solo por los nombres que todos esos recursos sean código fuente legible o reutilizable.

## 4. P2: familias de recursos encontradas

Extensiones principales:

| Extensión | Cantidad | Lectura general del tipo de recurso |
|---|---:|---|
| `.prop_t` | 9,266 | Definiciones/configuración |
| `.pfx` | 9,016 | Definiciones de efectos |
| `.png` | 6,522 | Iconos e imágenes |
| `.rw4` | 2,523 | Modelos/recursos 3D de formato Spore |
| `.gmsh` | 2,419 | Datos de malla de formato Spore |
| `.dds` | 1,574 | Texturas |
| `.blockdata` | 1,267 | Datos binarios |
| `.smt_t` | 429 | Definiciones de materiales |
| `.spui` | 397 | Recursos de interfaz |
| `.shader` | 230 | Definiciones de shaders |
| `.vertex_fragment` | 171 | Fragmentos de shader |
| `.pixel_fragment` | 153 | Fragmentos de shader |
| `.shader_builder` | 138 | Constructores/configuraciones de shaders |
| `.mcl` | 43 | Perfiles de músculo/curvas del editor |
| Otros | 278 | Datos adicionales |

Directorios relevantes:

| Directorio | Archivos | Interés de estudio |
|---|---:|---|
| `gameEffects_3~` | 8,896 | Organización de efectos y partículas |
| `editor_rigblock~` | 3,705 | Modelos de piezas de editor |
| `skinPaint_texture~` | 1,574 | Texturas para piezas orgánicas |
| `part_models_lod1~` | 1,190 | Modelos de menor detalle para juego |
| `vehicle_rigblock~` | 1,080 | Definiciones modulares de vehículos |
| `creature_rigblock~` | 985 | Definiciones de partes de criaturas |
| `skinPaint_script~` | 916 | Datos relacionados con pintura de piel |
| `layouts_atlas~` | 603 | Recursos de interfaz y atlas |
| `graphics_misc_2~` | 578 | Recursos gráficos |
| `graphics_atlas~` | 563 | Atlas gráficos |
| `materials_compiled_states_link~` | 432 | Referencias a materiales |
| `editors_creature~` | 388 | Recursos del editor de criaturas |
| `materials_shaders~` | 373 | Materiales y shaders |
| `global_ui~` | 348 | Recursos de interfaz global |
| `materials_shader_fragments~` | 327 | Fragmentos de shaders |
| `CreaturePartIcons~` | 229 | Iconografía de partes |
| `editor_muscles~` | 207 | Perfiles musculares/curvas |
| `planetTerrainScripts_space_T1A1~` | 187 | Datos relacionados con terreno planetario |
| `planetTerrainScripts_gamePlay~` | 162 | Datos relacionados con terreno/juego |

Lectura: P2 es particularmente interesante como mapa de subsistemas: editor de criaturas, piezas modulares, definición de músculos, efectos, materiales, shaders, UI y recursos planetarios.

## 5. Los tres scripts Python encontrados en P2

El ZIP contiene tres scripts auxiliares Python, escritos con sintaxis antigua compatible con Python 2. No tienen cabecera de licencia/copyright identificable en el contenido examinado; la ausencia de esa cabecera no los convierte en dominio público. También aparecen dos archivos readme.trigger con notas técnicas de uso, no con concesiones de licencia:

| Archivo | Tamaño | Función general observada | Decisión |
|---|---:|---|---|
| `CreatureEditorTemplates/printWiki.py` | 3,204 bytes | SHA-256 `82668451a870d2cefe7096361e192e024d59816530904aafc9acf8f014435463` | Recorre archivos de propiedades, extrae un campo de tipo y genera un índice textual para wiki | No portar literalmente; si hace falta, crear un indexador independiente para nuestros propios recursos |
| `CreatureEditorTemplates/replace.py` | 1,050 bytes | SHA-256 `846f98e0abdd38e3a81a4345af2a64ecc75c994441ef4ee872875437822499a5` | Reemplaza cadenas en archivos de propiedades de un directorio | No usar sobre archivos ajenos ni portar directamente; diseñar migraciones de datos tipadas, con copia y validación |
| `editor_muscles~/ConvertMuscle.py` | 4,552 bytes | SHA-256 `20beb97cf7dd3ba1740c2185420322312083e8dbe722e1d0573e063825260219` | Lee perfiles de curvas musculares, escala datos, interpola valores y genera definiciones de grupos | El concepto matemático de curvas y perfiles es útil; reimplementar de forma independiente con un esquema propio |

### 5.1 Posible utilidad de la idea matemática

El tercer script muestra que una forma anatómica puede describirse mediante datos a lo largo de una curva: posición, radio o grosor, y progresión del perfil. La interpolación suaviza los valores entre puntos de control.

Este patrón general puede servir para un generador propio de apéndices, filamentos, tentáculos, cilios, estructuras blandas o prolongaciones celulares. La implementación futura debe:
- Definir un formato propio de puntos de control.
- Elegir y documentar una interpolación apropiada.
- Controlar el radio mínimo, máximos, curvatura y autointersecciones.
- Generar una malla propia o deformar una malla base.
- Aplicar restricciones anatómicas, metabólicas y evolutivas.
- Incluir LOD y límites de vértices para hardware modesto.

No se trasladan nombres, formatos, constantes, estructuras ni código del script de Spore.

## 6. Qué puede inspirar el diseño, sin reutilizar activos

### A. Editor celular y de organismos

Las carpetas de editores, rigblocks, iconos y plantillas sugieren una organización por familias de partes y recursos. Para Ecos del Cosmos se propone estudiar:
- Catálogo basado en categorías funcionales, no solo en la forma externa.
- Vista previa del organismo antes de confirmar.
- Puntos de conexión anatómicos con compatibilidades explícitas.
- Simetría bilateral, radial, axial o asimetría, dependiendo del plan corporal.
- Parámetros de escala, orientación, deformación y coste metabólico.
- Compatibilidad de piezas con el linaje y su etapa evolutiva.
- Historial de cambios y deshacer/rehacer.

La diferencia esencial será nuestra progresión biológica: las partes no son un catálogo universal de compras. Su disponibilidad depende de desarrollo, herencia, restricciones y condiciones del organismo.

### B. Anatomía y malla procedural

Estudiar el patrón abstracto de perfiles curvos para diseñar:
- Apéndices tubulares.
- Membranas y pliegues.
- Filamentos y estructuras flexibles.
- Proyecciones de defensa o percepción cuando sean evolutivamente coherentes.
- Deformaciones blandas controladas.

La geometría debe ser original. No se trazan ni reconstruyen piezas reconocibles de Spore.

### C. Animación

La gran cantidad de recursos de animación invita a separar:
- Biblioteca de acciones.
- Estados biológicos.
- Transiciones.
- Parámetros de movimiento.
- Variación individual.
- Animación procedimental secundaria.

En Ecos del Cosmos se busca que la locomoción emerja de la anatomía y el medio: deriva, pulsación, ondulación, contracción, propulsión, adhesión o desplazamientos especializados.

### D. Efectos y materiales

Los recursos de efectos, materiales y shaders sugieren estudiar sistemas configurables y reutilizables:
- Efectos compuestos por componentes pequeños.
- Eventos que ocurren en paralelo o en secuencia.
- Partículas, estelas, brillos, burbujas, gotas y deformaciones.
- Materiales que reaccionan a condiciones ambientales.

En Godot se crearán recetas propias usando sistemas nativos y materiales originales, respetando Compatibility y el presupuesto móvil.

### E. Interfaz y navegación de editores

Los directorios de UI, atlas, plantillas e iconos permiten estudiar:
- Paletas de selección por categorías.
- Filtros por función y compatibilidad.
- Miniaturas, etiquetas y fichas.
- Navegación contextual entre editor y catálogo.
- Vistas previas y paneles de información.

No se reutilizan iconos, tipografías, layouts ni pantallas originales.

### F. Terrenos, civilizaciones y vehículos

Los datos de terreno, edificios, vehículos y espacio se reservan como referencias conceptuales para etapas futuras. No pertenecen automáticamente al alcance actual de ORIGIN 001:
- ORIGIN 002: universo, sistemas planetarios, generación y terreno.
- ORIGIN 003+: ecología, población, relaciones y comportamientos.
- Etapas de civilización y exploración espacial: estudiar estructuras, herramientas, vehículos y navegación cuando la progresión llegue allí.

## 7. Inspección visual de muestra (solo análisis interno)

Se revisó una hoja de contacto interna con 60 miniaturas PNG seleccionadas de carpetas de iconos y gráficos de ambos ZIP. La muestra confirmó categorías visuales diferentes:
- P1: iconos de partes de célula (incluidos grupos de piezas de boca/movimiento) y presets de pintura/superficie celular.
- P1: gráficos de navegador/catálogo y elementos pequeños de interfaz.
- P2: iconos de detalles y partes de criatura (p. ej. familias de placas/protuberancias), además de iconos de acciones y estados de editor.
- P2: varios recursos gráficos del editor de criaturas.

La inspección permite documentar que hay sistemas separados de iconografía y previsualización para células, criaturas y acciones. No se extrajo ni compartió la hoja de contacto, no se subió ninguna imagen al repositorio y no se creó un recurso derivado. La clasificación visual no concede permiso para copiar ni modificar esos iconos.

## 8. Matriz de reutilización y riesgo

| Material | ¿Se incorpora a GitHub/juego? | Uso permitido dentro de este proyecto de investigación |
|---|---|---|
| PNG, DDS, iconos, texturas | No | Registrar tipos y cantidades; analizar categorías a nivel general; generar recursos nuevos por separado |
| RW4, GMSH, modelos y meshes | No | Estudiar que hay recursos de modelos y LOD; crear modelos originales con herramientas propias |
| ANIM_T y animaciones | No | Estudiar la necesidad de una biblioteca de acciones; crear animaciones nuevas |
| PFX y efectos | No | Estudiar componentes, composición y secuenciación; construir recetas de efectos propias |
| PROP_T y definiciones | No | Analizar que los sistemas usan metadatos; definir Resources/JSON propios |
| SPUI, layouts y atlas | No | Estudiar la organización de UI; diseñar menús propios |
| MCL y perfiles musculares | No | Inspiración matemática general en curvas; crear datos y generadores nuevos |
| Tres scripts Python | No se portan literalmente | Describir funciones generales; escribir herramientas nuevas desde especificaciones independientes |
| Herramientas comunitarias con licencia propia | No se incorporan automáticamente | Investigar su licencia si en el futuro se desea utilizar su código |

## 9. Plan de trabajo propuesto

### Fase 0 — Inventario y procedencia
**Hecho en este informe.** Hashes, cantidades, extensiones, directorios relevantes, scripts y restricciones.

### Fase 1 — Especificaciones independientes
**Documentada en PR #33.** Traducir el aprendizaje a requisitos propios de Ecos del Cosmos, sin portar formatos ni código de Spore.

### Fase 2 — Prototipo de anatomía procedural
**Pendiente de turno de código del PO.** Crear una prueba aislada con curvas y perfiles generados desde cero. Primero un apéndice neutral de prueba, no una pieza que copie el juego de referencia.

### Fase 3 — Catálogo y editor de organismos
**Pendiente de planificación oficial.** Definiciones de partes, conectores, compatibilidad, restricciones de linaje y vista previa.

### Fase 4 — Animación y comportamiento
**Pendiente.** Biblioteca de estados y transiciones; movimiento secundario; animación según anatomía y medio.

### Fase 5 — Efectos, materiales e interfaz
**Pendiente.** Recetas de partículas, materiales originales, paletas de editor y fichas.

### Fase 6 — Etapas futuras
**Pendiente de versión.** Vegetación, construcción, vehículos, herramientas y sistemas de civilización/espacio.

Ninguna fase posterior se ejecuta automáticamente por el hecho de estar documentada.

## 10. Requisitos de originalidad para los futuros recursos

No se debe «modificar un activo de Spore para que parezca distinto». Cambiar colores, texturas, proporciones o detalles no elimina por sí mismo la procedencia ni autoriza su uso.

Para crear recursos originales:
1. Describir la función y necesidad de juego sin utilizar el archivo como plantilla visual directa.
2. Crear una silueta, proporciones, estructura, materiales y paleta propios.
3. Relacionar la forma con la biología y el hábitat de Ecos del Cosmos.
4. Aplicar la dirección artesanal aprobada cuando corresponda: plastilina, papel, cartón, fibras, minerales o dioramas.
5. Registrar autoría, fuente, licencia, fecha y transformaciones.
6. Comprobar que no sea una reproducción reconocible de un modelo, icono, criatura o interfaz de Spore.

## 11. Licencias y referencias consultadas

### Fuente legal principal
- **Electronic Arts, Spore PC End User License Agreement.** https://media.contentapi.ea.com/content/dam/eacom/en-us/eula/spore-end-user-license-agreement-pc.pdf. Las cláusulas de restricciones y propiedad intelectual reservan los derechos sobre los componentes y activos del juego y limitan su copia, distribución, modificación y obras derivadas. Se consultó para decidir el tratamiento prudente de los ZIP. No sustituye asesoría legal ni un análisis de la legislación colombiana o de la jurisdicción aplicable.

### Documentación técnica comunitaria de Spore (solo para entender nombres de formatos y familias)
- SporeModder FX Wiki, índice de formatos y áreas: https://github.com/Spore-Community/SporeModder-FX/wiki
- Property Lists (.prop): https://github.com/Spore-Community/SporeModder-FX/wiki/Property-Lists-(.prop). Describe los archivos de propiedades como configuración de objetos y sistemas.
- Creating Custom Part Rigblocks: https://github.com/Spore-Community/SporeModder-FX/wiki/Creating-Custom-Part-Rigblocks. Explica que las definiciones de piezas enlazan modelos, texturas, habilidades, coste y variantes simétricas.
- Blender Addons: materials: https://github.com/Spore-Community/SporeModder-FX/wiki/Blender-Addons:-materials. Describe categorías de materiales y texturizado.
- Effects (.pfx): https://github-wiki-see.page/m/Spore-Community/SporeModder-FX/wiki/Effects-(.pfx). Describe componentes de efectos como partículas, sonido, secuencias y otros elementos.
- Materials and Compiled States: https://github.com/Spore-Community/SporeModder-FX/wiki/Materials-and-Compiled-States-(.smt_t-and-.rw4). Describe que los materiales enlazan texturas, shaders y estados de render.

La documentación comunitaria es útil para interpretar formatos, pero no concede una licencia para utilizar los recursos de EA. SporeModder FX es una herramienta de terceros y no está asociada ni respaldada por EA/Maxis.

### Documentación técnica oficial Godot 4.7
- AnimationTree: https://docs.godotengine.org/en/4.7/tutorials/animation/animation_tree.html
- MultiMeshInstance3D: https://docs.godotengine.org/en/4.7/classes/class_multimeshinstance3d.html
- MultiMesh performance: https://docs.godotengine.org/en/4.7/tutorials/performance/using_multimesh.html
- CPU particles: https://docs.godotengine.org/en/4.7/classes/class_cpuparticles3d.html
- Creating a 3D particle system: https://docs.godotengine.org/en/4.7/tutorials/3d/particles/creating_a_3d_particle_system.html

Estas referencias proporcionan opciones nativas para animación, instanciación y efectos; no se ha afirmado que ninguna técnica esté ya validada en el PC del PO o Moto G54.

## 12. Consultas de investigación registradas

Consultas realizadas el 2026-12-17:
1. `Electronic Arts Spore end user license agreement redistribution game assets copyright proprietary assets`
2. `Spore Creature Editor procedural animation muscle system rigblocks modding documentation file formats license`
3. `site:docs.godotengine.org/en/4.7/tutorials/3d particles GPUParticles3D CPUParticles3D performance`
4. `site:docs.godotengine.org/en/4.7 tutorials animation animation_tree Skeleton3D animation player glTF import`
5. `site:docs.godotengine.org/en/4.7 MultiMeshInstance3D instancing 3D performance`

## 13. Limitaciones

- Se inventariaron los ZIP sin distribuir sus contenidos.
- No se extrajeron modelos, texturas, animaciones, efectos ni shaders para incorporarlos a Ecos del Cosmos.
- Se leyeron los tres scripts Python para identificar su función general, pero no se ejecutaron ni se copiaron.
- Se inspeccionaron temporalmente 60 miniaturas PNG para clasificar visualmente iconos de célula, criatura, acciones y editor; no se publicaron ni transformaron.
- No se tradujo ni reescribió ningún código del paquete.
- No se generó ningún recurso gráfico derivado.
- No se ejecutó Godot y no se modificó `juego/`.
- No se alteró la rama de Claude ni sus archivos.
- La clasificación legal es prudencial y debe confirmarse por asesoría especializada si el PO pretende una reutilización de activos del juego.

**Conclusión:** los dos ZIP son un mapa de referencia técnica muy amplio para estudiar editores modulares, animación, anatomía procedural, efectos, materiales y UI. Su mayor valor para Ecos del Cosmos será inspirar especificaciones y sistemas independientes, no servir como biblioteca de recursos que se copie, traduzca o disimule.
