# Estudio de referencias Spore por sistemas — adaptación original a Ecos del Cosmos

**Fuente privada:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`.
**Corte del árbol:** 27-dic-2026.
**Estado:** índice inicial de investigación; no significa que se hayan inspeccionado individualmente todos los recursos.

## 1. Alcance del archivo

El árbol consultado contiene 49.996 archivos y aproximadamente 102,7 MiB. Los grupos más numerosos son:
- `animations~`: 10.613 archivos;
- `gameEffects_3~`: 8.896;
- `editor_rigblock~`: 3.705;
- `skinPaint_texture~`: 1.574;
- `part_models_lod1~`: 1.190;
- `vehicle_rigblock~`: 1.080;
- `creature_rigblock~`: 985;
- `skinPaint_script~`: 916;
- `common~`: 634;
- `layouts_atlas~`: 603;
- `graphics_misc_2~`: 578;
- `graphics_atlas~`: 563.

Otros grupos útiles identificados: `CreatureAbilities/`, `CellEditorTemplates/`, `CreatureEditorTemplates/`, `AnimationRemapping/`, `gameEffects_pfx~/`, `materials_shaders~/`, `planetTerrainScripts_gamePlay~/`, `space_conversations~/`, `spaceevents~/`, `herdtypes~/`, `SchedulerCreatures/`, `CreatureGoalCards/` y `DramaEvents_Creature/`.

El README de la biblioteca propone conservar ZIP originales, manifiestos, estudios y reconstrucciones. En el árbol actual solo se observan el README, `.gitattributes` y `Spore (Game & Graphics)/`; las carpetas `originales/`, `manifiestos/` y `estudios/` todavía no aparecen. Hay que crear el índice de procedencia/estudio y verificar los originales antes de dar la biblioteca por completa.

## 2. Mapa de capacidades para adaptar

| Grupo de referencia | Qué estudiar conceptualmente | Sistema propio de Ecos |
|---|---|---|
| `CreatureAbilities/`, `AbilityTemplates/`, `TribeAbilityTemplates/` | Capacidades, requisitos, costes, límites y contrapartidas | Sistema de capacidades derivadas de anatomía/genoma, con costes energéticos y comportamiento |
| `CellEditorTemplates/`, `cell_rigblock~/`, `cell_editorModel~` | Módulos celulares, movimiento, alimentación y defensa | Orgánulos/capacidades celulares, adhesión, flagelo, cilios, pseudópodos, membrana y reproducción |
| `CreatureEditorTemplates/`, `creature_rigblock~/`, `creature_editorModel~`, `editor_muscles~/` | Partes anatómicas, anclajes, simetría, músculos y validación del cuerpo | Editor anatómico procedural con sockets, restricciones, masa, centro de gravedad y biomecánica |
| `AnimationRemapping/`, `animations~/`, `part_animations~/` | Retargeting, correspondencia de animaciones y variación | Rig procedural, IK, locomoción y animación contextual; no copiar clips |
| `herdtypes~/`, `SchedulerCreatures/`, `CreatureGoalCards/`, `DramaEvents_Creature/` | Grupos, objetivos, rutinas, eventos y relaciones ecológicas | IA por estados/objetivos, necesidades, roles ecológicos, cooperación, competencia y evolución del comportamiento |
| `gameEffects_3~/`, `gameEffects_pfx~/`, `flashes~/` | Capas de impacto, señales, explosiones, ambiente y eventos | VFX procedural determinista con límites por calidad, pooling y feedback legible |
| `materials_shaders~/`, `materials_shader_fragments~/`, `skinPaint_texture~/`, `skinPaint_script~/` | Capas de material, coloración, patrones y parámetros | Materiales originales de membrana, quitina, piel, roca, hielo, lava, agua y atmósfera |
| `planetTerrainScripts_gamePlay~/`, `planetTerrainThemes_*`, `planet_asset/` | Distribución de terreno, biomas, clima, erosión y composición | Generación planetaria por semilla, biomas condicionados por clima/química y LOD |
| `spaceevents~/`, `space_conversations~/`, `spacetools/`, `spacetrading/`, `trading~/` | Eventos sistémicos, diálogos, comercio y herramientas espaciales | Exploración, encuentros, diplomacia, intercambio, misiones y consecuencias persistentes |
| `editors_*`, `AssetBrowser*`, `layouts_atlas*`, `global_ui*` | Flujo de editor, categorías, previsualización y jerarquía visual | Editor propio de organismos/planetas con biblioteca, búsqueda, previsualización y controles accesibles |

## 3. Orden de integración recomendado

### Prioridad A — etapa celular
- capacidades celulares expresadas como datos, con requisitos y contrapartidas;
- alimentación, detección, defensa, locomoción y adaptación al medio;
- división/reproducción y herencia de rasgos;
- comportamiento de microorganismos autónomos y competencia ecológica.

### Prioridad B — criatura multicelular
- anatomía modular con anclajes y límites biomecánicos;
- rig procedural, IK y animación sensible al entorno;
- locomoción y acciones derivadas de las partes;
- IA por objetivos y estados, no árboles de animación copiados.

### Prioridad C — ecología y planeta
- nichos, redes tróficas, manadas/colonias y cambios de población;
- distribución procedural de flora/fauna según clima, geología y química;
- efectos ambientales y catástrofes que cambian el hábitat.

### Prioridad D — civilización y espacio
- capacidades culturales/tecnológicas y herramientas;
- comercio, diplomacia, encuentros y eventos espaciales;
- consecuencias persistentes en planetas y sistemas.

### Prioridad E — herramientas
- editores modulares de célula, criatura y planeta;
- catálogo/Asset Browser propio, previsualización y validación;
- intercambio de creaciones solo después de diseñar identidad, formato, seguridad y licencias.

## 4. Reglas de adaptación

1. La biblioteca privada es referencia de investigación, no una licencia para redistribuir recursos de Spore.
2. No copiar modelos, texturas, sonidos, animaciones, shaders, efectos ni código protegido.
3. Extraer requisitos funcionales y comportamiento de alto nivel; diseñar datos, APIs y assets originales.
4. Registrar para cada idea: fuente/ruta estudiada, concepto, decisión, diseño propio, implementación, pruebas y limitaciones.
5. Revisar licencia de cualquier biblioteca externa por separado; no asumir que la licencia MIT de Thrive/N1 se aplica a los archivos de Spore.
6. Mantener rendimiento multiplataforma: LOD, límites por calidad, instancing/pooling y carga bajo demanda.
7. Las capacidades deben ser útiles en gameplay; no incorporar un sistema de Spore solo por similitud estética.

## 5. Primeras fichas de estudio a producir

- **BIO-01:** capacidades celulares y requisitos/contrapartidas.
- **BIO-02:** anatomía modular, anclajes, músculos e IK.
- **BIO-03:** animación procedural y remapeo por morfología.
- **ECO-01:** objetivos, rutinas, grupos y relaciones depredador-presa.
- **VFX-01:** gramática de efectos para contacto, fractura, eyección y reacreción.
- **PLAN-01:** temas de terreno, biomas y distribución planetaria.
- **SPACE-01:** eventos, diálogos, comercio y herramientas de exploración.

Cada ficha se conectará con la Colmena y con el hito de juego que la necesita. No se crea una copia masiva de los recursos originales en el proyecto activo.


## 6. Muestras de datos inspeccionadas (no copiar al runtime)

Se abrieron muestras concretas de las propiedades extraídas para comprobar qué tipo de información contienen:

- `CreatureAbilities/TribalAccessory_Attack1.prop.prop_t`: define daño de habilidad (`creatureAbilityDamage`) y rango de capacidades requeridas. Aprendizaje: una parte/acción debe tener capacidad, potencia y requisitos explícitos; en Ecos se modelará como datos originales con coste energético, tiempo de recuperación, biomecánica y contrapartidas.
- `CellEditorTemplates/CellFilterMouthTemplate.prop.prop_t`: relaciona una boca filtradora con varias partes compatibles, capacidades de filtro/boca, precio y desbloqueos aleatorios. Aprendizaje: el editor debe derivar capacidades de las partes instaladas y registrar qué piezas/variantes se desbloquean; no usar el catálogo de partes de Spore.
- `CreatureEditorTemplates/CreatureAntennaTemplate.prop.prop_t`: contiene ejes de deformación, orientación a superficies, pinning y manejadores de rotación/estiramiento. Aprendizaje: el editor propio necesita anclajes, ejes, límites, orientación y deformación procedimental; esto conecta con IK y animación contextual.
- `spaceevents~/FetchAnimal.prop.prop_t`: define duración, rango, recompensa y cuándo empieza el temporizador de una misión. Aprendizaje: las misiones espaciales pueden describirse como contratos de datos con objetivos, límites, riesgo, recompensa y condiciones de inicio.
- `planetTerrainScripts_gamePlay~/bumpy_organic.prop.prop_t`: compone el terreno mediante muchas operaciones de elevación, continente, océano, montaña, grieta y aplanado. Aprendizaje: un bioma/tema planetario puede ser una receta determinista de operaciones geomorfológicas, no solo una textura de color.
- `SchedulerCreatures/0x106FC089.prop.prop_t`: incluye ventanas horarias de comer, dormir y beber. Aprendizaje: la ecología puede usar agendas/ritmos diarios y necesidades, simplificadas por distancia/LOD para no simular cada criatura a máxima frecuencia.

Estas muestras confirman que el repositorio aporta sobre todo **configuración data-driven y contratos de comportamiento**, no una API lista para llamar desde Godot. El siguiente paso de investigación será crear fichas BIO-01, BIO-02, ECO-01, PLAN-01 y SPACE-01 con datos propios y pruebas.
