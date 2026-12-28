<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/EXTRACCION_REPOS_PUBLICOS_ECOLOGIA_IA_ANIMACION_TERRENO_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 9a086fd55f5434f8fb5a29cfffc30a169ab2e214. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Extracción de patrones de repositorios públicos: ecología, IA, animación y terreno

**Fecha:** 26-dic-2026  
**Estado:** lectura directa de README, licencias y muestras de código; candidatos de estudio, no dependencias integradas.  
**Motor de destino:** Godot 4.7.2, GDScript y Compatibility como ruta base.  
**Dispositivos:** PC antiguo, Android (Moto G54), móviles de menor capacidad y consolas/plataformas compatibles cuando existan herramientas oficiales.

## 1. Resumen

Se inspeccionaron repositorios externos que pueden aportar sistemas concretos para las carencias de Ecos del Cosmos. Se leyeron archivos de código y no solo descripciones. La conclusión no es importar proyectos enteros: es separar algoritmos/datos útiles, adaptar los principios a GDScript y probarlos en hardware real.

| Repositorio | Licencia verificada | Patrón útil | Decisión actual |
|---|---|---|---|
| [Artificial Evolution](https://github.com/Maitham16/Artificial_Evolution) | MIT | Energía, hambre, edad, muerte, linaje, genoma heredable, mutación, costes y estadísticas de diversidad | Referencia prioritaria de diseño; no importar motor Python/NumPy |
| [Genesis](https://github.com/judeudumullage/Genesis) | MIT | Simulación de organismos con energía, sensores, búsqueda de comida/presas, reproducción y tradeoffs | Referencia GDScript 2D; adaptar ideas y medir |
| [Beehave](https://github.com/bitbrain/beehave) | MIT | Árboles de comportamiento, blackboard, selector/sequence, estados SUCCESS/FAILURE/RUNNING, tick rate y métricas | Candidato prioritario a prototipo aislado de IA |
| [BaconEggsRL/procedural-animation](https://github.com/BaconEggsRL/procedural-animation) | MIT | Cadenas corporales, restricciones angulares, FABRIK, anclaje y deformación | Portar/estudiar algoritmo GDScript; no depender de GDExtension |
| [Hoimar/Planet-Generator](https://github.com/Hoimar/Planet-Generator) | MIT confirmado en LICENSE y README | Quadtree de seis caras, LOD de terreno, cola de trabajos y desplazamiento de origen | Estudiar algoritmo; el proyecto declara pruebas en Godot 3.x, no asumir Godot 4.7 |
| [TsokasGit/primitive-voxels-godot](https://github.com/TsokasGit/primitive-voxels-godot) | CC0-1.0 | Marching Cubes, chunks, streaming, densidad/material, generación multihilo y edición de terreno | Candidato futuro para cuevas/terreno destructible; no prioridad inmediata |

La licencia del repositorio no garantiza la licencia de todos los modelos, texturas, submódulos, datos o dependencias. Verificar por componente antes de importar cualquier recurso.

## 2. Artificial Evolution — metabolismo, herencia y diversidad

**Archivos consultados:** `README.md`, `v2/README.md`, `creature.py`, `ecosystem.py`, `reproduction.py`, `body_traits.py`, `LICENSE`.

El proyecto combina un motor científico Python con una presentación 3D en Godot 4.7.2. En su versión 2, Python sigue siendo autoridad para decisiones, criaturas y evolución; Godot presenta el ecosistema. La aplicación de escritorio está orientada a Apple Silicon y no es una base portátil directa para Android/PC antiguo.

Patrones concretos leídos:
- Un individuo tiene ID, posición/rumbo, velocidad, energía, edad, vida máxima, causa de muerte, alimento consumido, generación, ID del progenitor y mutaciones.
- La supervivencia consume energía basal y energía adicional por movimiento; el hambre es un estado derivado del déficit energético.
- La reproducción genera descendientes con copia mutada de la red neuronal; se registran mutaciones y progenitor.
- El genoma completo separa red neuronal y rasgos corporales (velocidad, radio/tamaño y alcance sensorial).
- El modelo de rasgos declara costes y tradeoffs: masa/capacidad/desarrollo, coste basal, locomoción y percepción.
- El ecosistema continuo conserva IDs de fundador, nacimientos, intentos reproductivos, hijos, energía de nacimiento y diversidad genética/familiar.

**Aplicación a Ecos del Cosmos:** adoptar la separación conceptual de individuo, genoma, fenotipo, recursos, reproducción, linaje y métricas. No copiar la autoridad Python↔Godot ni NumPy; reconstruir un núcleo GDScript determinista, compacto y portable. La energía y los costes deben derivar de anatomía/medio, no ser contadores arbitrarios. Mantener estadísticas para que el jugador pueda observar selección y consecuencias.

## 3. Genesis — referencia de IA ecológica simple en GDScript

**Archivos consultados:** `README.md`, `scenes/units/scripts/spawned_unit.gd`, `scenes/scripts/units_spawn.gd`, `LICENSE`.

El README declara Godot 4.4+, Windows 10/11 y 4 GB+ RAM. Es un simulador 2D, por lo que no es una base visual/arquitectónica directa para la versión 3D multiplataforma.

En `spawned_unit.gd` se observan campos de energía, velocidad, tamaño, alcance sensorial, objetivos de comida/presa, listas de objetos detectados, consumo de energía por movimiento y elegibilidad reproductiva basada en energía. El movimiento prioriza perseguir presa, luego comida, y usa movimiento de exploración cuando no hay objetivo. `units_spawn.gd` centraliza la creación y cálculo de rasgos de nuevos individuos y descendientes, aplica variación y tradeoffs configurables y limita los valores.

**Aplicación:** patrón sencillo de percepción → objetivo prioritario → movimiento → coste → alimentación/reproducción. Útil para construir un primer agente autónomo que sea comprensible y testeable. Reescribirlo en 3D, separar datos/simulación/vista y validar en móvil; no trasladar su límite de plataforma ni su UI 2D.

## 4. Beehave — árboles de comportamiento y presupuesto de actualización

**Archivos consultados:** `README.md`, `addons/beehave/nodes/beehave_tree.gd`, `nodes/composites/selector.gd`, `nodes/leaves/action.gd`, `LICENSE`. Rama `godot-4.x`.

Beehave permite construir árboles de comportamiento con nodos reutilizables y un blackboard por actor. Los árboles retornan estados SUCCESS, FAILURE o RUNNING; los selectores recorren acciones por prioridad y pueden interrumpir tareas cuando cambia el contexto. El árbol permite configurar `tick_rate`, proceso en idle/física/manual y métricas de rendimiento. El README recomienda no usar árboles de comportamiento para lógica simple donde serían excesivos.

**Aplicación:** para criaturas con necesidades complejas se puede modelar prioridades como escapar de peligro > alimentarse > reproducirse > explorar > descansar. El blackboard guarda información sensorial y objetivos. Para microorganismos simples bastará una máquina de estados o utilidad ligera. No asignar un árbol complejo que se actualice cada frame a cada organismo lejano; aplicar tick rate, LOD y poblaciones agregadas. Antes de integrar el addon, probar su rama 4.x en Godot 4.7.2, exportación Android, Compatibility y coste por cientos de agentes.

## 5. BaconEggsRL/procedural-animation — cadenas, FABRIK y cuerpos flexibles

**Archivos consultados:** `README.md`, `scripts/chain_body.gd`, `scripts/chain.gd`, `scripts/fish.gd`, `native/non_zero_tessellator/README.md`, `LICENSE`.

El núcleo GDScript crea cadenas de articulaciones, limita ángulos, resuelve el movimiento de la cabeza, permite anclar la cola y utiliza un paso FABRIK hacia delante y otro hacia atrás. Los cuerpos de pez, serpiente, lagarto y flor reutilizan una base de cadena y perfiles de anchura/forma distintos. Esto es una referencia directa para tentáculos, cuerpos alargados, colas, apéndices flexibles y organismos blandos.

**Límite de plataforma:** los renderizadores curvos de serpiente/pez/lagarto dependen de una GDExtension C++ de teselación. Los binarios publicados incluyen Windows x86-64 y Web wasm32; no se encontraron binarios Android en el inventario consultado. No integrar esa extensión como dependencia del juego. Estudiar/portar la cadena y FABRIK a GDScript y usar mallas/materiales simples compatibles.

## 6. Hoimar/Planet-Generator — LOD esférico y trabajos de terreno

**Archivos consultados:** `README.md`, `LICENSE`, `scripts/quadtree/cube_quadtree.gd`, `scripts/terrain/job_queue.gd`.

El README declara MIT, GDScript y pruebas en Godot 3.x. El quadtree administra seis caras de una esfera cúbica y selecciona subdivisiones según el observador. La cola de trabajo distribuye generación de terreno entre trabajadores, limita acceso concurrente con mutex/semaphore y permite cerrar/cancelar trabajos. El addon también incluye desplazamiento de origen, diagnóstico y escenas de órbitas/cuerpos celestes.

**Aplicación:** estudiar quadtree de seis caras, transición de LOD, origen flotante y cola de trabajos. No copiar el addon completo ni asumir compatibilidad con Godot 4.7.2: hay que adaptar APIs, probar colisiones, uso de hilos, cancelación al cambiar de planeta, Compatibility y Android. El README aún marca varias funciones como pendientes y señala que el proyecto fue probado con Godot 3.x.

## 7. TsokasGit/primitive-voxels-godot — terreno volumétrico destructible

**Archivos consultados:** `README.md`, `Voxels/Scripts/voxel_world.gd`, `voxel_edit.gd`, `LICENSE`.

El README describe Marching Cubes, densidad y materiales por voxel, chunks, streaming, cuevas, montañas, biomas, edición en tiempo real y generación multihilo. El mundo configura límites de carga/descarga, radio de colisión, número de chunks por frame, intervalo de generación y cantidad de trabajadores.

**Aplicación:** candidato para cuevas, túneles, destrucción local de terreno y herramientas de superficie, si se demuestra rendimiento. No confundir terreno volumétrico con destrucción/reacreción planetaria: el sistema de colisión cósmica requiere un modelo físico/masa propio. El estilo final de Ecos del Cosmos no debe convertirse en cubos tipo Minecraft. Aunque la licencia raíz es CC0, verificar assets/dependencias y ejecutar prueba aislada antes de importar.

## 8. Qué extraer y qué no

| Sistema propio | Patrón que conviene estudiar | Lo que no se debe importar sin prueba |
|---|---|---|
| Individuos/linajes | IDs, progenitores, energía, edad, muerte, mutaciones, diversidad | Motor Python/NumPy completo de Artificial Evolution |
| IA | Prioridades, blackboard, árboles, estados de tarea, tick rate | Un árbol por organismo cada frame sin perfil de coste |
| Editor/anatomía | Separación rasgo/capacidad/forma y cuerpo por cadenas | Modelos o recursos de terceros sin licencia individual |
| Animación | Cadenas, FABRIK, límites, anclajes y deformación | GDExtension C++ sin binarios por plataforma |
| Planetas | Quadtree, LOD, origen flotante, cola de trabajo | Addon Godot 3.x sin port/pruebas |
| Terreno | Densidad, Marching Cubes, chunks y streaming | Integración masiva de chunks/colisiones sin medir móvil |

## 9. Orden de prototipos

1. **Prototipo A — agente microbiano GDScript:** energía, hambre, búsqueda, huida, descanso, alimentación y muerte; tests headless con semillas.
2. **Prototipo B — linaje:** reproducción, IDs padre/hijo, herencia y mutación acotada, registro de generaciones.
3. **Prototipo C — comportamiento:** comparar FSM/utilidad frente a Beehave; medir coste con 10/50/100 agentes y LOD.
4. **Prototipo D — cadena flexible:** adaptar Chain/FABRIK a GDScript; una criatura tentacular y una nadadora; medir coste y respuesta en móvil.
5. **Prototipo E — terreno LOD/destructible:** solo cuando exista una necesidad jugable y después de probar el editor de planetas actual; comparar quadtree y chunks en hardware objetivo.

Estos prototipos no abren 010B automáticamente. 010A sigue pendiente de aceptación formal; el orden anterior es una preparación técnica para sus siguientes sistemas.

## 10. Fuentes y límites

- Artificial Evolution: https://github.com/Maitham16/Artificial_Evolution
- Genesis: https://github.com/judeudumullage/Genesis
- Beehave: https://github.com/bitbrain/beehave/tree/godot-4.x
- Procedural Animation: https://github.com/BaconEggsRL/procedural-animation
- Planet Generator: https://github.com/Hoimar/Planet-Generator
- Primitive Voxels: https://github.com/TsokasGit/primitive-voxels-godot

Se inspeccionaron muestras de código y licencias, no el repositorio completo ni su ejecución. No se instaló ningún addon, no se copió código ni se midió rendimiento en PC/Moto G54. La siguiente etapa requiere pruebas aisladas, licencia de cada componente y exportación por plataforma. Los repositorios externos son referencias, no dependencias ya integradas.
