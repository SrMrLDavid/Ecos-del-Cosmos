<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/INVESTIGACION_EDITOR_ORGANISMOS_EJE_MORFOGENETICO_Y_LOCOMOCION_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 5899e9d2629b5ec49a757adcf5c7ffb372b0606e. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Investigación de referencia: editor de organismos, eje corporal y locomoción procedural
Fecha: 2026-12-25
Estado: investigación y propuesta; no constituye aprobación de implementación ni canon cerrado.

## Objetivo de diseño
Dar identidad jugable a Ecos del Cosmos haciendo que la evolución sea una experiencia creativa y funcional. El jugador no solo añade piezas: modifica un organismo cuya anatomía, materiales, metabolismo, percepción, locomoción, comportamiento y reproducción tienen consecuencias observables.

## Antecedentes propios recuperados
- I-019: editor inmersivo aprobado como dirección conceptual: esculpir cuerpo, colocar partes, ADN/presupuesto como restricción, pruebas físicas, fantasmas generacionales, linaje y mutaciones ambientales.
- Investigación previa de Spore: conectores anatómicos, capacidades y contrapartidas, locomoción, materiales, rig/animación e interfaz.
- 010B propuesto: genoma/rasgos, anatomía/fenotipo, herencia y descendencia autónoma, locomoción/animación, editor integrado, integración y pruebas.
- Se mantiene la puerta de aceptación: no empezar 010B hasta que el PO acepte 010A. Esta investigación se conserva como insumo de diseño y no altera el alcance técnico actual de 010A.

## Referencias externas revisadas
1. https://github.com/daniellochner/creature — generador de criaturas procedural en Unity inspirado en Spore. La ficha actual muestra GPL-3.0 (no MIT). El README remite al juego completo en otro repositorio. Referencia de flujo de construcción, pintura y datos anatómicos; no portar código sin auditoría de licencia.
2. https://github.com/Dev-Sona/Creature-Creator — fork de daniellochner/creature cuya ficha muestra MIT. No asumir que todo el código/activos del repositorio padre o del juego completo comparten esa licencia: revisar archivos LICENSE, historial y procedencia antes de reutilizar.
3. https://github.com/Revolutionary-Games/Thrive — proyecto de evolución en Godot con C#. Útil como referencia de arquitectura de simulación, etapas, parámetros y separación de datos/código. La rama actual consultada indica Godot 4.8 .NET; no es una dependencia directa adecuada para el proyecto actual Godot 4.7.2 GDScript sin adaptación.
4. https://github.com/idlerunner00/procedural-pixel-creatures — herramienta Godot 4.5.2 .NET/C# con genética, rig, animación, familias anatómicas, simulación de población, guardado versionado y pruebas. Es una referencia muy rica de arquitectura y alcance; no copiar código ni introducir C#/.NET sin evaluar coste de runtime y compatibilidad.
5. https://github.com/BaconEggsRL/procedural-animation — cadenas corporales, límites de distancia/ángulo y FABRIK en Godot 4.7, con extensión nativa GDExtension para ciertas geometrías. Útil para locomoción flexible y cuerpos serpentinos; la dependencia nativa y sus binarios deben evaluarse por plataforma antes de adoptar.
6. https://github.com/daniellochner/creature-creator-game — juego completo referido desde el proyecto del autor; investigar separadamente licencia, código y activos antes de considerar reutilización.

## Corrección de licencias importante
La lista inicial atribuía MIT a daniellochner/creature. La ficha consultada actualmente muestra GPL-3.0. Dev-Sona/Creature-Creator muestra MIT en su propia ficha, pero al ser un fork hay que auditar exactamente qué archivos y contribuciones están cubiertos. Thrive no debe describirse simplemente como GPLv3 para todo su contenido: el repositorio contiene licencias por componente; por ejemplo, assets/LICENSE.txt declara CC BY-SA 3.0 para ese conjunto. Auditar cada carpeta/archivo y terceros antes de reutilizar.

## Propuesta: eje corporal orgánico, no columna vertebral obligatoria
Crear una representación abstracta llamada provisionalmente **eje morfogenético**. No es un hueso ni implica vertebrados. Es una estructura de control que organiza el cuerpo:
- Microorganismos: centro celular, membrana/corteza, gradientes de forma, polos, simetría radial/bilateral/asimetría y puntos de inserción de orgánulos/flagelos/cilios.
- Organismos blandos o segmentados: cadena flexible de nodos, segmentos, articulaciones o módulos contráctiles.
- Organismos con esqueleto: ejes rígidos o semirrígidos, articulaciones y soportes.
- Formas ramificadas, coloniales, tentaculadas o flotantes: grafos anatómicos y redes de inserción, no una única línea central.

El editor debe permitir elegir o descubrir topologías válidas según el linaje y el estadio, no forzar una columna vertebral universal.

## Separación de sistemas recomendada
1. Genoma: datos heredables, rasgos, mutaciones y costes.
2. Morfogénesis: convierte genoma y decisiones del jugador en topología/forma corporal.
3. Anatomía: módulos, conectores, simetría, límites y validación.
4. Materiales y superficie: pigmentos, patrones, piel, membranas, caparazones.
5. Control motor: ejes, articulaciones, músculos/actuadores, cilios/flagelos y restricciones.
6. Animación: locomoción procedural y reacciones físicas.
7. Fisiología/ecología: energía, nutrición, percepción, respiración/intercambio, daño, temperatura y hábitat.
8. Conducta: decisiones autónomas, necesidades, exploración, evitación, interacción.
9. Reproducción y linaje: herencia, variación, selección, parentesco y población.
10. Editor/experiencia: construir, pintar, probar, comparar generaciones, guardar/cargar y compartir.

## Modos de experiencia propuestos
- **Modo evolución/juego:** se juega el organismo en su ambiente; se descubren recursos, peligros y oportunidades; la anatomía afecta realmente las acciones.
- **Modo editor/evolución:** se interviene en el diseño del organismo mediante recursos/energía genética obtenidos o disponibles según reglas del juego; no es un menú aislado sin consecuencias.
- **Modo laboratorio/prueba:** banco de pruebas corto para caminar, nadar, flotar, adherirse, excavar, alimentarse y reaccionar; compara resultados y muestra costes/limitaciones.
- **Modo linaje:** conserva ancestros, descendientes y mutaciones; permite observar cambios y recuperar versiones.

## Reglas de diseño para que tenga el toque especial
- Cada pieza o rasgo debe ofrecer una capacidad, un coste y una contrapartida contextual.
- La forma debe cambiar el comportamiento, no ser solo cosmética.
- Las criaturas deben poder sorprender al jugador por su autonomía, sin romper reglas de simulación.
- La evolución debe ser visible en generaciones y ambientes.
- El Eco puede servir como sistema original de comunicación/señal y percepción, pero no sustituye la biología ni concede capacidades sin coste.
- El editor debe sentirse artesanal y táctil, coherente con plastilina/materiales hechos a mano.
- Priorizar GDScript, mallas de bajo coste y simulación por niveles de detalle para hardware débil; no añadir C# ni GDExtension como dependencia hasta justificarlo con pruebas reales.

## Pendientes de investigación
- Auditar I-019 y documentos genoma/anatomía/locomoción ya existentes para fusionar referencias sin duplicar.
- Inspeccionar el repositorio privado de Spore por conectores, anatomía, locomoción, rig, animaciones y flujos de editor; registrar aprendizajes, no copiar activos propietarios.
- Revisar repositorios externos por archivo, licencia, dependencias, plataforma, coste de CPU/GPU y compatibilidad Godot 4.7.2.
- Crear matriz de capacidades/contrapartidas por estadio: microbio, multicelular, macroscópico.
- Diseñar prototipo de eje morfogenético con una célula y un organismo flexible antes de generalizar.
- Validar editor con pruebas jugables, no solo capturas.

## Estado
Propuesta de investigación para el futuro bloque 010B, sujeta a revisión del PO. No modifica 010A, no crea fases oficiales nuevas y no autoriza copiar ni incorporar directamente repositorios externos.
