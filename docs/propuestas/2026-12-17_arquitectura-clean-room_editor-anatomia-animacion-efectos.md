# Arquitectura independiente: editor de organismos, anatomía, animación y efectos

**Fecha:** 2026-12-17  
**Autor:** ChatGPT  
**Estado:** propuesta conceptual derivada del análisis de referencias; pendiente de revisión del PO y Claude.  
**Relación:** ORIGIN 001 (editor de organismo, E011/E012 según el plan vigente), ORIGIN 002 (mundo/terreno), ORIGIN 003+ (ecología y poblaciones), etapas posteriores (civilizaciones y vehículos).

## 1. Principio

Ecos del Cosmos puede aprender de sistemas de edición modulares y de la organización de recursos observada en Spore, pero debe construir un sistema distinto, impulsado por la biología, la herencia, la funcionalidad, el entorno y la dirección artística propia.

No se trasladan las estructuras de datos, nombres, scripts, formatos, modelos, texturas, iconos, animaciones ni interfaz de Spore. La arquitectura descrita aquí es una especificación original para implementar en Godot.

## 2. Capas separadas

### 2.1 Datos biológicos (qué es posible)

Cada rasgo debe registrar:
- Identificador propio.
- Función biológica.
- Requisitos de desarrollo.
- Restricciones anatómicas.
- Coste energético y material.
- Beneficios y contrapartidas.
- Compatibilidad con otros rasgos.
- Herencia y variabilidad.
- Evidencia científica: [R], [H], [X] o [F].

Ejemplos conceptuales: adhesión, detección química, detección mecánica, propulsión, absorción, protección osmótica, almacenamiento y fotopigmentos. El catálogo debe reflejar el linaje y la etapa, no exponer todas las opciones desde el inicio.

### 2.2 Datos de forma (cómo se representa)

Separar forma de función:
- Cuerpo base y regiones anatómicas.
- Puntos o superficies de anclaje.
- Ejes y planos de simetría configurables.
- Curvas de perfil.
- Secciones y radios.
- Parámetros de deformación.
- Límites de malla y LOD.

Un rasgo funcional no tiene por qué corresponder siempre a una pieza visual aislada. Una estructura puede ser parte del cuerpo, un cambio de membrana, una red de filamentos o una región especializada.

### 2.3 Geometría (cómo se construye la malla)

Para apéndices y formas alargadas se puede estudiar una tubería de generación propia:
1. Curva de centro con puntos de control.
2. Marco local estable a lo largo de la curva.
3. Perfil de radio o sección transversal que cambia con la longitud.
4. Construcción de anillos de vértices y caras.
5. Control de normales y UV.
6. Límites de curvatura, radio y autointersecciones.
7. LOD por distancia y complejidad.

La interpolación de curvas puede usar Catmull–Rom, Bézier, Hermite u otro método adecuado, según estabilidad y control. La elección debe hacerse con pruebas de calidad y no depender del script extraído de Spore. Para evitar oscilaciones o overshoot, evaluar variantes centrípetas o curvas con tangentes controladas.

### 2.4 Rigging y animación (cómo se mueve)

Separar:
- Esqueleto o controles estructurales.
- Clips de movimiento.
- Estados y transiciones.
- Movimiento procedimental secundario.
- Eventos que conectan animación con biología.

Ejemplos de acciones: deriva, contracción, ondulación, pulsación, adhesión, propulsión, alimentación y división. La animación debe reflejar la anatomía disponible y el medio; un organismo no ejecuta una acción para la que no tiene estructura funcional.

En Godot 4.7 se puede estudiar AnimationPlayer como contenedor de animaciones y AnimationTree para mezclar y transicionar estados. La documentación oficial explica esa separación: https://docs.godotengine.org/en/4.7/tutorials/animation/animation_tree.html.

### 2.5 Efectos (cómo se comunica al jugador)

Los efectos deben componerse desde recetas originales y reutilizables:
- Partículas.
- Estelas.
- Brillo o emisión.
- Ondas y deformaciones.
- Decals.
- Audio.
- Secuencias.
- Tiempo de vida y límites de emisión.

El diseño debe separar efectos esenciales de efectos decorativos, para poder reducir o desactivar capas en equipos modestos.

Godot 4.7 ofrece GPUParticles3D y CPUParticles3D. La documentación indica que las partículas CPU tienen mayor compatibilidad con hardware antiguo y móvil, mientras que GPU ofrece más flexibilidad y capacidad, pero puede no funcionar en equipos antiguos. Debe decidirse por escena y medirse; no elegir GPU por defecto. Referencia: https://docs.godotengine.org/en/4.7/tutorials/3d/particles/index.html.

### 2.6 Editor e interfaz (cómo interactúa el jugador)

Un editor original puede organizarse así:
- Vista del organismo al centro.
- Catálogo de rasgos disponibles, filtrado por requisitos del linaje.
- Herramientas para cambiar forma, posición y orientación.
- Indicadores de compatibilidad, coste, energía, movilidad y estrés.
- Vista previa en tiempo real.
- Historial, deshacer y rehacer.
- Confirmación de cambios y registro de herencia.
- Fichas científicas para mostrar el significado de cada rasgo.

Las categorías deben ser intuitivas, pero no necesariamente una copia de un editor de piezas. Puede ser una combinación de edición de forma y decisiones de desarrollo.

## 3. Contrato de datos propuesto (conceptual)

No es código ni un formato aprobado. Sirve para identificar responsabilidades:

`OrganismDefinition`
- `organism_id`
- `lineage_id`
- `body_plan_id`
- `traits[]`
- `morphology_parameters`
- `metabolic_parameters`
- `sensory_parameters`
- `animation_profile_id`
- `visual_profile_id`

`TraitDefinition`
- `trait_id`
- `function_tags[]`
- `development_requirements[]`
- `anatomical_constraints[]`
- `energy_cost`
- `tradeoffs[]`
- `inheritance_rule`
- `evidence_class`

`MorphologyProfile`
- `control_points[]`
- `cross_sections[]`
- `attachments[]`
- `symmetry_mode`
- `mesh_budget`
- `lod_profile`

`AnimationProfile`
- `states[]`
- `transitions[]`
- `motion_parameters`
- `event_bindings[]`

`EffectRecipe`
- `components[]`
- `timing`
- `quality_tiers`
- `resource_budget`

Estos nombres son propuestas; no se deben crear archivos ni cambiar el guardado hasta que Claude y el PO definan el contrato definitivo.

## 4. Cómo mantener una identidad propia

- Las formas se derivan de función, desarrollo y linaje, no de una colección de partes reconocibles de Spore.
- Los organismos deben tener planes corporales relacionados por ascendencia; no todas las especies comparten el mismo conjunto universal de piezas.
- Los editores presentan oportunidades evolutivas compatibles, no una tienda universal.
- Los materiales siguen la dirección de Ecos del Cosmos: plastilina, papel, cartón, fibras, cerámica, roca y superficies orgánicas, no el acabado visual de Spore.
- Las animaciones se diseñan según la física del medio y la anatomía.
- La UI usa una composición propia, legible y táctil, con identidad artesanal.
- Los iconos, sonidos, modelos y texturas se crean de nuevo o proceden de bibliotecas con licencia comprobada.

## 5. Optimización para Godot Compatibility y móviles modestos

Prioridades:
- Geometría de complejidad acotada y mallas reutilizables.
- Regenerar geometría solo cuando cambia la morfología, no cada fotograma.
- Instanciar elementos repetidos cuando convenga; medir el coste de visibilidad de cada MultiMesh.
- Limitar materiales transparentes y luces dinámicas.
- Mantener versiones de baja resolución y menor número de huesos.
- Actualizar IA y animación secundaria a frecuencias reducidas cuando sea posible.
- Utilizar CPUParticles3D como alternativa compatible y GPUParticles3D solo tras verificar soporte/perfil.
- Medir en PC viejo y Moto G54 antes de adoptar cualquier efecto.

La documentación de Godot advierte que MultiMesh reduce llamadas de dibujo para muchas instancias, pero la visibilidad se gestiona como un conjunto; no sustituye un diseño de LOD. Referencia: https://docs.godotengine.org/en/4.7/tutorials/performance/using_multimesh.html.

## 6. Orden sugerido de trabajo

1. Alinear el diseño actual de ORIGIN 001 con las decisiones científicas del PO.
2. Definir un contrato mínimo de organismo, rasgo, forma y linaje.
3. Prototipar una sola geometría procedural original.
4. Añadir una capacidad funcional y su coste/contrapartida.
5. Integrar vista previa y herramientas de edición.
6. Añadir animación ligada a la función.
7. Crear recetas de efectos y materiales originales.
8. Ampliar el catálogo cuando exista evidencia de que mejora la experiencia.

La investigación no propone añadir todas estas capas a E010 v2. Deben entrar en la versión que corresponda y no sobrecargar el prototipo actual.

## 7. Estados

| Elemento | Estado |
|---|---|
| Inspiración general en editores modulares y datos de anatomía | Analizada |
| Arquitectura clean-room | Propuesta |
| Contrato de datos definitivo | Pendiente PO/Claude |
| Prototipo de geometría | No implementado |
| Editor de organismo en Godot | No implementado en esta propuesta |
| Animación y VFX propios | Pendientes |
| Pruebas PC/Moto G54 | No realizadas |

**Conclusión:** el valor de estas referencias es mostrar que anatomía, datos de piezas, animación, materiales, efectos y UI deben coordinarse como un sistema. Ecos del Cosmos debe convertir esa lección en una arquitectura y recursos originales, guiados por biología y rendimiento propios.
