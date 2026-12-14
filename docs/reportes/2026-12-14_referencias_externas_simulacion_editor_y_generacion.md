# Referencias externas para Ecos del Cosmos: simulación evolutiva, editor de criaturas y generación procedural

**Fecha de revisión:** 2026-12-14  
**Autor:** ChatGPT  
**Origen:** enlaces entregados por el Product Owner el 2026-12-14.  
**Estado:** revisión documental inicial; no es una selección de dependencias ni una autorización de integración.

## 1. Alcance y límites

Se revisaron páginas públicas, descripciones, README, metadatos de repositorios y, cuando fue posible, archivos de licencia. No se clonó ni ejecutó ninguno de estos proyectos, no se probó compatibilidad con Godot 4.7.2, Compatibility, Windows, Android ni el Moto G54, y no se midió rendimiento. Las funciones descritas son las que declaran sus propias páginas o repositorios, no resultados comprobados por nosotros.

Este documento complementa —no reemplaza— el estudio previo de repositorios, las ideas I-019/I-020 y los documentos de editor, recursos y diseño procedural. Varias referencias ya aparecían en el estudio anterior; aquí se actualizan o amplían los hallazgos nuevos.

## 2. Conclusiones principales

1. **Spore y Dark Injection son referencias de experiencia y libertad creativa**, especialmente para el editor de organismos. La idea útil no es copiar sus piezas, interfaz o archivos, sino estudiar cómo se descubre, coloca, escala, combina, pinta y modifica una criatura. Dark Injection no debe tratarse como una dependencia actual: la wiki consultada advierte que la versión pública está rota o apenas funciona. Además, algunas partes agregadas por el mod no consumen ADN ni complejidad, mientras que Ecos del Cosmos tiene previsto un presupuesto de ADN y contrapartidas. Esa diferencia debe conservarse.
2. **Artificial Evolution es la referencia técnica más interesante para investigar la separación entre simulación y representación.** Su versión V2 muestra criaturas en Godot 4.7.2, pero el motor que decide alimento, energía, movimiento, supervivencia, reproducción y evolución está en Python. Godot recibe estados y anima/interpola la representación. Documenta semillas, experimentos repetibles, herencia, mutación, depredación, conducta social y telemetría. La distribución y validación publicadas se orientan a Apple Silicon/M3; no se debe asumir que su arquitectura o rendimiento sirven directamente para el teléfono.
3. **GODS es una referencia amplia para la continuidad procedural del cosmos a la superficie.** Su README declara generación determinista por semilla de galaxia a superficie, consistencia entre vista orbital y terreno, biomas, clima, fauna y audio procedural. Está construido en GDScript/Godot 4.6.2, pero su enfoque PCVR, la cantidad de sistemas y su tamaño hacen que sea una referencia arquitectónica, no una base que debamos importar sin recortar.
4. **Thrive es una referencia valiosa de diseño biológico y evolución**, pero su código está bajo GPL-3.0-or-later y está escrito en C#. No copiar ni mezclar código sin que el PO decida conscientemente la licencia del juego y se revise el impacto. Se pueden estudiar sus conceptos, documentación y decisiones.
5. **Los proyectos de planetas y voxeles aportan técnicas distintas, no una solución universal.** Conviene estudiar por separado semillas jerárquicas, ruido en capas, LOD, chunks, campos de densidad, SDF, Marching Cubes, Surface Nets, streaming y origen flotante. Las extensiones C++/GDExtension y los compute shaders añaden riesgos específicos para Compatibility y Android.
6. **Portar un algoritmo entre lenguajes es viable; convertir un proyecto completo no es una traducción automática.** La IA puede reconstruir la lógica de una técnica en GDScript, C#, C++ u otra tecnología, pero hay que adaptar APIs, tipos, memoria, concurrencia, integración con Godot, plataforma, licencia y pruebas. Para Ecos del Cosmos se priorizará reutilizar ideas y algoritmos aislados, no añadir dependencias grandes sin una prueba que justifique su coste.

## 3. Spore y edición de criaturas

### 3.1 Spore

La ficha de Steam presenta Spore como una aventura individual que recorre la evolución «de una sola célula a una deidad galáctica». Sirve como referencia de progresión de fantasía y de cómo conectar etapas muy distintas dentro de una misma identidad de juego. La ficha de tienda no sustituye una investigación detallada de las reglas de cada etapa.

Enlaces entregados:
- [Spore en Steam (página en español)](https://store.steampowered.com/app/17390/SPORE/?l=spanish)
- [Spore — Fandom en español](https://spore.fandom.com/es/wiki/Spore)
- [SporeWiki — página indicada por el PO](https://spore.fandom.com/wiki/SporeWiki)

Las dos páginas de Fandom no se pudieron abrir directamente en esta pasada. Se conservan como fuentes secundarias pendientes de lectura y contraste; no se toman como autoridad científica ni como documentación oficial del juego.

### 3.2 Dark Injection

La página de Dark Injection encontrada en SporeWiki describe un mod que añade piezas de Darkspore y partes de distintas etapas, amplía las opciones del editor, ofrece extremidades invisibles, nuevas opciones de pintura, efectos, cámaras y distintas interfaces. También describe un Genetic Modifier para editar criaturas en etapas posteriores. La misma página muestra una advertencia de que la versión pública está rota y apenas funciona, y no recomienda instalarla.

La página de descargas de DavoOnline indica requisitos de Spore Galactic Adventures actualizado y Spore ModAPI, y contiene reglas sobre redistribución y obras derivadas. No se debe descargar, instalar, redistribuir ni incorporar contenido del mod como parte de Ecos del Cosmos durante esta revisión. Su valor aquí es el estudio de la experiencia del editor, no el uso de sus archivos.

Enlaces entregados:
- [Dark Injection — SporeWiki](https://spore.fandom.com/wiki/Dark_Injection)
- [Dark Injection — DavoOnline / Rob55Rod](https://davoonline.com/sporemodder/rob55rod/DarkInjection/)

**Aplicación conceptual propuesta (no aprobada ni implementada):** estudiar un editor donde el jugador manipule directamente la forma del organismo, coloque módulos anatómicos sobre el cuerpo, use puntos de anclaje y controladores intuitivos, ajuste simetría/escala/rotación y vea al instante las consecuencias. Mantener el diseño propio de Ecos del Cosmos: presupuesto de ADN, coste de mantenimiento, contrapartidas y relación entre geometría, fisiología y comportamiento. No adoptar la eliminación de costes que algunas piezas de Dark Injection ofrecen.

## 4. Simulación de vida, ecología y evolución

### 4.1 Artificial Evolution — prioridad alta de estudio

- [Sitio y documentación](https://maitham16.github.io/Artificial_Evolution/)
- [Repositorio](https://github.com/Maitham16/Artificial_Evolution)
- [Documentación de la versión 3D V2](https://maitham16.github.io/Artificial_Evolution/v2/)

La revisión actual encontró una V2 descrita como simulador de ecosistema 3D en Godot, con etiqueta Godot 4.7.2 y código MIT. El proyecto conserva un motor de simulación Python y usa Godot como mundo 3D e interfaz. Entre las funciones documentadas: siete modos ecológicos, alimentación, estaciones, obstáculos, rasgos heredables, depredador-presa, conducta social y reproducción continua; inspección de individuos, telemetría, exportación, registros de linaje y experimentos reproducibles. La documentación explica que Python avanza ticks fijos de 1/60 s y que Godot recibe snapshots de hasta 30 Hz para interpolar animaciones y poses.

**Qué merece estudiarse:** separación entre reglas de simulación y presentación; reloj fijo; semillas independientes; identidad estable de individuos; reproducción, herencia y mutación; datos de linaje; medición del comportamiento; exportación de estados y experimentos; interpolación visual sin alterar la autoridad de la simulación.

**Limitación:** la aplicación de escritorio descrita actualmente se distribuye para Apple Silicon/arm64 y su validación de rendimiento citada se hizo en un M3. No es evidencia de rendimiento en Windows antiguo ni Android. Su puente Python tampoco debe adoptarse automáticamente en el juego móvil; puede servir para prototipos de investigación o como especificación para reimplementar el núcleo en GDScript.

### 4.2 Thrive

- [Repositorio oficial](https://github.com/Revolutionary-Games/Thrive)

Juego de evolución y simulación biológica en Godot, con código C#. Su licencia principal declara GPL versión 3 o posterior. Es una referencia fuerte para estudiar diseño de etapas, procesos celulares, organelos, evolución y organización de un juego científico complejo. No autoriza importar código o módulos GPL al proyecto actual. Las dependencias, recursos artísticos y submódulos también requieren revisión de sus licencias particulares.

### 4.3 Genesis

- [Repositorio](https://github.com/judeudumullage/Genesis)

Simulador en Godot 4.4+ con licencia MIT y orientación declarada a Windows 10/11; su README indica 4 GB o más de RAM. Expone selección natural, herencia, mutación, competencia por recursos y cinco rasgos interrelacionados (tamaño, energía, velocidad, rango sensorial y comportamiento predatorio), con costes/beneficios y gráficas. Puede aportar conceptos para los rasgos heredables y el equilibrio evolutivo. Su requisito declarado de RAM queda por encima del objetivo mínimo más estricto de Ecos del Cosmos; no es una base directa para el juego móvil.

### 4.4 LifeSim

- [Repositorio](https://github.com/RichardSchulz52/LifeSim)

Ejemplo pequeño en Godot con plantas, presas, cazadores y árboles de comportamiento. El README describe ideas para reproducción vegetal, dinámica de población y equilibrio entre velocidad y gasto de calorías. No se identificó una licencia reutilizable en los metadatos consultados; por seguridad, tratar como referencia de lectura, no copiar código hasta verificar la licencia.

### 4.5 Evolution Simulator

- [Repositorio](https://github.com/naymat/Evolution-Simulator)

Proyecto Godot antiguo (actividad de repositorio de 2019 en los metadatos consultados) que explica una implementación sencilla de población, selección y mutación. Es útil como referencia didáctica para algoritmos evolutivos, no como arquitectura moderna ni como dependencia. No se identificó una licencia reutilizable en la revisión rápida.

### 4.6 Character Life Simulator in Godot

- [Repositorio](https://github.com/ExpMayVary/Character-Life-Simulator-in-Godot)

Describe IA de utilidad para elegir actividades según necesidades, con decaimiento y recuperación de necesidades, actividades disponibles según tiempo y actividades particulares de cada personaje. Puede servir para NPC, fauna o especies sapientes en etapas futuras, pero no representa por sí solo evolución biológica, ecología ni inteligencia general. La licencia no quedó confirmada en esta pasada.

### 4.7 God Machine y Game of Life

- [God Machine](https://github.com/GarrettGunnell/God-Machine): autómata celular configurable de dos estados y múltiples vecindarios. Su README advierte sobre patrones estroboscópicos y pide una GPU relativamente reciente; útil para explorar reglas emergentes y patrones visuales, no como sistema principal para hardware modesto.
- [Godot Game of Life](https://github.com/nevarek/godot-game-of-life): ejemplo de Conway's Game of Life en Godot, con actualización por generaciones y edición de celdas. Proyecto antiguo; útil para entender autómatas celulares básicos.

En ambos casos la licencia debe confirmarse antes de reutilizar código o recursos.

## 5. Generación procedural de cosmos, planetas y terreno

### 5.1 GODS

- [Repositorio](https://github.com/Oli97430/GODS)

El README describe un explorador espacial contemplativo para PCVR y escritorio, hecho con GDScript en Godot 4.6.2, con código y recursos propios bajo MIT y licencias independientes para addons. Declara generación determinista por semilla en escalas continuas de galaxia, sistema, planeta orbital y superficie; el mismo punto observado desde órbita corresponde al terreno visitado a pie. Incluye sistemas planetarios, relieve, erosión, ríos, lagos, biomas, clima, fauna, ciclo día/noche, audio procedural y origen flotante.

**Prioridad alta para estudiar arquitectura de semillas y continuidad de escalas**, pero no para importar el juego completo: su orientación VR, gran cantidad de subsistemas, peso del repositorio y requisitos gráficos pueden ser incompatibles con la meta móvil/bajo consumo. La licencia MIT verificada del proyecto indica que los addons tienen licencias propias, que deben respetarse por separado.

### 5.2 Zylann — Voxel Tools

- [Repositorio del módulo/extensión](https://github.com/Zylann/godot_voxel)
- [Demo de sistema solar](https://github.com/Zylann/solar_system_demo)

Voxel Tools ofrece terreno volumétrico editable, chunks, streaming, mallas por polígonos, colisiones y LOD para terreno suave. Está escrito como módulo/extensión C++ y declara MIT. La demo de sistema solar incluye planetas y lunas procedurales, atmósferas simples, terreno voxel editable, cuevas, vuelo entre superficie y espacio, guardado por planeta, waypoints y origen flotante. Su README advierte que necesita CPU potente; por defecto requiere Vulkan, con posibilidad limitada de usar GLES3 al desactivar funciones exclusivas de Vulkan. La referencia de 60 FPS/1 GB RAM se midió en PC con Ryzen 5 2600 y GTX 1060, no en teléfono.

**Aplicación:** estudiar chunks, streaming, origen flotante, consistencia entre escalas y terreno editable. La integración de una extensión C++ necesita binarios/compilación para cada plataforma y una prueba explícita en Android/Compatibility; no asumir que funcionará solo por ser Godot.

### 5.3 GDVoxelTerrain

- [Repositorio](https://github.com/JorisAR/GDVoxelTerrain)

Plugin MIT para Godot 4.4.1 o posterior, basado en C++17, SDF, octree y una variante de Surface Nets, con LOD y edición de terreno en tiempo real en mundos planos o esféricos. El README pide Python 3, SCons y compilador C++ para compilar. Incluye presupuestos para generación de colisiones y reutilización de chunks. Muy útil como estudio de técnicas de terreno y control de costes, pero requiere verificar extensiones, binarios y compatibilidad real con Android/Compatibility.

### 5.4 Primitive Voxels Godot / TerraForge

- [Repositorio](https://github.com/TsokasGit/primitive-voxels-godot)

Prototipo técnico para Godot 4, escrito en GDScript, con Marching Cubes, campos de densidad, chunks, generación multihilo, streaming, cuevas, montañas, biomas y excavación en runtime. Es especialmente interesante porque declara semillas configurables y generación por chunks. La licencia incluida en el archivo LICENSE es CC0 1.0; sin embargo, el README/badge indexado también muestra una referencia MIT. **Existe una discrepancia entre las etiquetas visibles y el archivo de licencia**: no reutilizarlo hasta aclarar con el autor cuál licencia aplica a cada archivo.

### 5.5 Generadores de planetas

- [ProceduralPlanetGodot](https://github.com/athillion/ProceduralPlanetGodot): planetas procedurales en Godot, inspirado en el trabajo de Sebastian Lague para Unity; repositorio declarado MIT. El proyecto y sus técnicas pueden servir para estudiar ruido, malla y relieve, pero hay que revisar la versión de Godot, shaders y requisitos actuales.
- [Hoimar Planet-Generator](https://github.com/Hoimar/Planet-Generator): addon GDScript con ruido en capas y LOD dinámico por chunks; archivo LICENSE MIT. El README consultado no presenta una guía completa de instalación; su rama principal actual consultada es dev. Verificar compatibilidad con Godot 4.7.2 antes de cualquier prueba.

### 5.6 Generación de galaxias

- [ProceduralGalaxy](https://github.com/artak10t/ProceduralGalaxy)

Generación procedural de galaxias, estrellas y planetas con órbitas precalculadas. El repositorio indica C# y GPL-3.0. Puede ser referencia matemática/visual para distribución galáctica y sistemas orbitales. No copiar código GPL; reconstruir solo algoritmos generales con implementación propia y revisar primero el modelo astronómico que se quiera representar.

## 6. Recursos de Godot Asset Library y terreno destructible

- [Asset 2354 — Cellular Automata Studio](https://godotengine.org/asset-library/asset/2354): addon MIT, presentado para Godot 4.2, que permite escribir autómatas celulares mediante compute shaders GLSL. Su técnica GPU no debe asumirse compatible con Compatibility; estudiar las reglas y considerar versión CPU si se requiere.
- [Asset 3683 — Celestial Bodies](https://godotengine.org/asset-library/asset/3683): scripts MIT, presentados para Godot 4.3; implementación de generación procedural de planetas y simulación de cuerpos celestes inspirada en Sebastian Lague. Confirmar compatibilidad y dependencias.
- [Godot-Destructable-Terrain](https://github.com/milesturin/Godot-Destructable-Terrain): sistema de terreno destructible 2D de contorno suave, licencia MIT.
- [godot-destructible-terrain](https://github.com/matterda/godot-destructible-terrain): otro ejemplo 2D de terreno destructible, licencia MIT.

Los dos últimos son referencias para máscaras, polígonos y actualización localizada de terreno 2D; no son motores 3D listos para el juego. Una conversión a 3D implicaría diseñar otra representación, algoritmo de superficie, colisiones, chunks y presupuesto de memoria.

## 7. Qué investigar o adaptar para Ecos del Cosmos

Las siguientes son **líneas de investigación propuestas**, no decisiones aprobadas ni funciones implementadas:

| Línea | Aprendizaje a extraer | Posible destino |
|---|---|---|
| Simulación separada de render | Estado autoritativo, ticks fijos, snapshots, interpolación y telemetría | Arquitectura de ecosistemas y poblaciones |
| Ecología emergente | Relaciones alimento-energía, competencia, depredación, reproducción, nichos y extinción | Etapas biológicas y ecosistemas |
| Evolución heredable | Genoma, mutación, selección, rasgos acoplados y costes energéticos | Editor, descendencia y presiones adaptativas |
| IA de organismos | Árboles de comportamiento o utilidad para decisiones inmediatas; evolución solo donde aporte algo | Fauna, rivales y especies sapientes |
| Editor modular libre | Puntos de anclaje, simetría, handles, escalado, pintura, historial y vista previa | Diseño del editor de criatura |
| Semillas jerárquicas | Semilla global y semillas derivadas por galaxia, sistema, planeta, sitio, hábitat, organismo y eventos | Generación reproducible |
| Continuidad orbital-superficie | Mismo campo de terreno y datos observables desde escalas distintas | Cámara continua y planetas |
| Terreno editable | Chunks, LOD, campos de densidad, SDF, Marching Cubes/Surface Nets, streaming y colisiones selectivas | Versiones futuras; no asumir para ORIGIN 001 |
| Autómatas celulares | Reglas locales y patrones emergentes, primero en CPU para Compatibility | Colonias, biopelículas y fenómenos de distribución |

**Recomendación de estudio:** empezar con Artificial Evolution para arquitectura de simulación, GODS para semillas/continuidad, Spore/Dark Injection para UX del editor, Thrive para diseño de sistemas biológicos y Hoimar/GDVoxelTerrain/Zylann/TerraForge para técnicas de planeta/terreno. Mantener Genesis, LifeSim, Evolution Simulator, God Machine y Game of Life como ejemplos comparativos más acotados.

## 8. Portabilidad entre lenguajes: criterio para usar IA

Una técnica escrita en C#, C++, Python, GLSL u otro lenguaje puede estudiarse y reimplementarse en GDScript, pero hay que separar:

1. **Algoritmo:** la idea matemática o lógica (por ejemplo, selección, mutación, ruido, SDF, Marching Cubes).
2. **Estructuras de datos:** cómo se guardan individuos, vértices, celdas, semillas, colas y resultados.
3. **APIs y motor:** nodos, escenas, recursos, física, render, shaders, threads, GDExtension y llamadas específicas.
4. **Plataforma:** Windows, Android, CPU/GPU, Compatibility, compiladores y binarios disponibles.
5. **Licencia y procedencia:** permiso de código y assets, obligaciones de atribución y licencias de terceros.
6. **Verificación:** pruebas equivalentes, determinismo por semilla, límites y mediciones en el hardware objetivo.

La conversión no debe ser una traducción literal línea por línea. Se conserva el comportamiento que interesa, se adapta la implementación al motor y se simplifica lo que no se necesita. Cuando una función dependa de compute shaders, C++ nativo o una API particular, se puede investigar una alternativa CPU/GDScript, pero el coste y la fidelidad deben medirse. Una versión más rápida en PC no demuestra que sea mejor en el Moto G54.

## 9. Criterios de licencia y uso

- **MIT:** puede permitir reutilizar y adaptar código si se conserva el aviso y se cumplen sus términos. Comprobar también los assets y dependencias.
- **CC0:** ofrece una renuncia amplia de derechos sobre la obra licenciada, pero primero debe confirmarse que el archivo cubre los recursos que se quieren usar. En TerraForge hay una discrepancia de identificación que debe resolverse.
- **GPL-3.0-or-later:** no incorporar código de Thrive o ProceduralGalaxy al juego sin decisión explícita del PO y análisis de las consecuencias para la licencia del producto.
- **Sin licencia confirmada:** no copiar código, arte, modelos ni audio; limitarse al estudio de ideas y algoritmos generales.
- **Mods y contenido de Spore:** no reutilizar modelos, piezas, texturas, sonidos, interfaces ni archivos extraídos de Spore/Dark Injection. Su aparición en un mod o wiki no concede derechos para incorporarlos a un juego independiente.

Ninguna referencia queda aprobada para instalación, integración, redistribución o uso de assets por el hecho de aparecer en este informe.

## 10. Inventario completo de enlaces recibidos del PO

1. https://store.steampowered.com/app/17390/SPORE/?l=spanish
2. https://spore.fandom.com/wiki/Dark_Injection
3. https://davoonline.com/sporemodder/rob55rod/DarkInjection/
4. https://spore.fandom.com/es/wiki/Spore
5. https://spore.fandom.com/wiki/SporeWiki
6. https://github.com/Revolutionary-Games/Thrive
7. https://maitham16.github.io/Artificial_Evolution/
8. https://github.com/judeudumullage/Genesis
9. https://github.com/RichardSchulz52/LifeSim
10. https://github.com/naymat/Evolution-Simulator
11. https://godotengine.org/asset-library/asset/2354
12. https://github.com/GarrettGunnell/God-Machine
13. https://github.com/nevarek/godot-game-of-life
14. https://github.com/ExpMayVary/Character-Life-Simulator-in-Godot
15. https://github.com/Zylann/godot_voxel
16. https://github.com/Zylann/solar_system_demo
17. https://github.com/JorisAR/GDVoxelTerrain
18. https://github.com/TsokasGit/primitive-voxels-godot
19. https://github.com/athillion/ProceduralPlanetGodot
20. https://github.com/Hoimar/Planet-Generator
21. https://github.com/Oli97430/GODS
22. https://github.com/artak10t/ProceduralGalaxy
23. https://godotengine.org/asset-library/asset/3683
24. https://github.com/milesturin/Godot-Destructable-Terrain
25. https://github.com/matterda/godot-destructible-terrain

## 11. Consultas registradas en esta revisión

Consultas exactas realizadas a buscadores web:
- "Dark Injection Spore mod features editor parts capabilities rob55rod davoonline"
- "Spore Dark Injection mod official features editor parts catalog official"
- "Dark Injection Spore mod Rob55Rod package creature editor parts catalog official"
- "site:spore.fandom.com/wiki/Dark_Injection \"Dark Injection\" features"
- "site:davoonline.com/sporemodder/rob55rod/DarkInjection \"Dark Injection\""
- "rob55rod Dark Injection Spore mod editor parts abilities features"
- "judeudumullage Genesis Evolution of Traits by Natural Selection GitHub README license"
- "RichardSchulz52 LifeSim Godot github README"
- "naymat Evolution Simulator Godot github README"
- "GarrettGunnell God Machine GitHub README cellular automaton"
- "nevarek godot-game-of-life github README license"
- "ExpMayVary Character Life Simulator in Godot README license"
- "Zylann godot_voxel GitHub documentation Android compatibility Godot 4"
- "Zylann solar_system_demo README Godot voxels"
- "JorisAR GDVoxelTerrain github README"
- "TsokasGit primitive-voxels-godot README license Godot 4"
- "athillion ProceduralPlanetGodot README license"
- "Hoimar Planet-Generator Godot README license LOD"
- "Oli97430 GODS Godot galaxy system planet generator GitHub"
- "artak10t ProceduralGalaxy GitHub README license C#"
- "milesturin Godot-Destructable-Terrain github"
- "matterda godot-destructible-terrain github"
- "Artificial Evolution Maitham16 Living World V2 features 3D ecosystem simulator"
- "Godot asset library 2354 Cellular Automata Studio compute shaders MIT"
- "Godot asset library 3683 Celestial Bodies MIT"

Consultas exactas de búsqueda de repositorios GitHub:
- "Godot artificial life ecosystem evolution simulator"
- "Godot procedural planet generator LOD"
- "Godot procedural galaxy universe generator"

También se abrieron directamente las 25 URL originales del apartado 10. Algunas páginas de Fandom/DavoOnline no permitieron lectura directa; la información de Dark Injection procede de resultados indexados y queda sujeta a verificación adicional. Los repositorios se consultaron por metadatos y README; no se inspeccionó todo su historial ni cada archivo fuente.

## 12. Estado y próximos pasos

- **Investigado inicialmente:** Spore/Steam, Dark Injection (con límites de acceso), Thrive, Artificial Evolution, Genesis, LifeSim, Evolution Simulator, God Machine, Game of Life, Character Life Simulator, GODS, Voxel Tools, Solar System Demo, GDVoxelTerrain, TerraForge, ProceduralPlanetGodot, Hoimar Planet-Generator, ProceduralGalaxy, dos recursos de Godot Asset Library y dos proyectos 2D de terreno destructible.
- **Pendiente:** lectura completa de las wikis de Spore; auditoría de licencias donde no se confirmaron; revisión de dependencias y código de los proyectos más prometedores; comparación de técnicas; compatibilidad Godot 4.7.2/Compatibility/Android; medición en Moto G54.
- **No realizado:** clonado, instalación, importación, integración, pruebas de Godot, benchmark ni uso de código o assets externos.
- **Siguiente trabajo recomendado:** completar primero la auditoría técnica y de licencias de 3–5 candidatos prioritarios y convertir sus aprendizajes en propuestas específicas de arquitectura/mecánicas, sin tocar el proyecto del juego mientras el PO no declare el turno de implementación de ChatGPT.
