# Matriz de fuentes externas y oportunidades de reutilización

**Fecha de revisión:** 2026-12-18  
**Motor oficial:** Godot 4.7.2, renderizador Compatibility.  
**Dispositivos de referencia:** PC antiguo con AMD Radeon HD 4300/4500 y Motorola Moto G54.  
**Principio:** aprovechar trabajo existente cuando sea legal, compatible, mantenible y realmente ahorre tiempo; adaptar o reescribir cuando la arquitectura, motor, licencia o hardware lo exijan.

> Una licencia MIT/CC0 no demuestra que el recurso funcione en nuestro juego. Una licencia de repositorio tampoco cubre automáticamente assets de terceros, submódulos, datasets, pesos de IA, música o contenido incluido. Cada componente que se importe necesita su propia ficha de procedencia.

## 1. Candidatos con mayor valor para Ecos del Cosmos

| Fuente | Licencia / tecnología revisada | Qué aporta | Recomendación actual |
|---|---|---|---|
| [Artificial Evolution](https://github.com/Maitham16/Artificial_Evolution) · [documentación](https://maitham16.github.io/Artificial_Evolution/) | Código MIT; fuentes de animales y paisajes registradas como CC0. Python original + vista 3D Godot. Revisión del commit `c5649d0519e32f4e0e4393e206868a55f865b935`. | Redes neuronales heredables, selección, mutación, supervivencia, alimentación, reproducción, grupos, siete modos ecológicos, registros de linaje, inspección individual, experimentos reproducibles y exportación de datos. Su V2 conserva Python como autoridad numérica y Godot como presentación/interpolación. | **Referencia prioritaria de ecología y evolución.** Estudiar modelos, registros, recetas de experimentos y separación simulación/presentación. No copiar su arquitectura Python↔Godot sin medir: el paquete V2 documentado está dirigido a Mac Apple Silicon/macOS 14+, y su renderizado es Metal. Portar principios y módulos MIT útiles a GDScript/CPU de forma independiente. Confirmar licencia de cada asset antes de tomarlo. |
| [Genesis](https://github.com/judeudumullage/Genesis) | MIT; Godot 4.4+, orientado a Windows; recomienda 4 GB+ RAM. Commit `2afb86d90ff884955d4211e988994247f2c16ffc`. | Poblaciones, rasgos heredables, mutación, selección, recursos, contrapartidas entre velocidad/tamaño/energía/sentidos, gráficas y exportación. | **Candidato para reusar/portar componentes concretos** de genética y balance, no el simulador entero. Revisar scripts y dependencias, separar lógica de UI y reducir consumo. |
| [Beehave](https://github.com/bitbrain/beehave) | MIT; addon GDScript para Godot 4.x. Rama `godot-4.x`, commit `fe589153fa780a3f88989578ceb5f539afffb7c2`; README declara versión 2.10+ para Godot 4.5+. | Árboles de comportamiento visuales, depuración en runtime, monitores de rendimiento y tests. | **Candidato prioritario a prueba aislada** para decisiones de fauna: explorar, alimentarse, huir, cazar, cortejar, proteger crías, socializar y descansar. No integrarlo hasta probar Godot 4.7.2, coste por agente, exportación Android y Compatibility. Los comportamientos simples quizá sigan siendo mejor con máquinas de estados/utilidad. |
| [Hoimar/Planet-Generator](https://github.com/Hoimar/Planet-Generator) | MIT; addon GDScript con ruido en capas, recursos configurables y quadtree/LOD. Rama `dev`, commit `a6626b9d600eebcba909183395e34c319e49369e` (2023). | Generación de planeta, parches de terreno, LOD, gradientes, atmósfera, agua y colisión. | **Candidato principal para estudiar ORIGIN 002**, no para distraer 010A. Código antiguo: revisar compatibilidad 4.7.2, errores, memoria, transiciones espacio-superficie y móvil antes de adoptar. |
| [TsokasGit/primitive-voxels-godot](https://github.com/TsokasGit/primitive-voxels-godot) | CC0 1.0 en licencia del repositorio; Godot 4/GDScript, Marching Cubes, chunks, generación con semilla, cuevas, biomas y edición. Commit `5af560bb8ff936bfbd12468f64c22d63ffb0e36c`. | Terreno volumétrico procedural y editable, streaming y generación multihilo. | **Candidato para estudio y prototipo posterior.** CC0 permite reutilización, pero hay que inspeccionar código, dependencias, rendimiento, límites de memoria y compatibilidad del renderizador antes de integrar. No es prioridad de 010A. |
| [Oli97430/GODS](https://github.com/Oli97430/GODS) | MIT; Godot 4.6.2. Commit `9fcc3f26e30315e4901387635090bce4b3bfd346`. README lo describe como explorador contemplativo PCVR/desktop. | Continuidad galaxia→sistema→órbita planetaria→superficie, semillas deterministas, biomas, vegetación, clima, orígenes flotantes y mundo vivo. | **Referencia arquitectónica y visual importante**, no base para copiar a ciegas: apunta a PCVR/PC y contiene sistemas muy costosos. Auditar cada algoritmo y separar el enfoque CPU/Compatibility. Su MIT permite estudiar código, conservando aviso si se adapta. |
| [BaconEggsRL/procedural-animation](https://github.com/BaconEggsRL/procedural-animation) | MIT; Godot 4.7. Commit `eb26a1692d1a79ef5d4b9d95727b80509c589b71`. | Cuerpos encadenados (serpiente, pez, lagarto, flor), FABRIK, límites flexibles/duros, deslizamiento y deformación. | **Referencia fuerte para 010B**: estudiar FABRIK, cadenas y límites blandos. Su renderizador curvo requiere GDExtension C++ y el repositorio incluye binarios Windows x86-64; no tratarlo como listo para Android. Portar a GDScript o reconstruir el método sin la extensión. Respetar también créditos del proyecto Processing original de Argonaut. |
| [TheBogdichHD/procedural-animation-godot](https://github.com/TheBogdichHD/procedural-animation-godot) | Código MIT; Godot 4.4. Commit `30cf8b96274970e76cce893edf398e2c0e4ab150`. Modelos incluidos con licencias distintas: zorro CC BY-NC-ND 4.0 y perro CC BY 4.0. | Animación procedural cuadrúpeda e IK. | **Estudiar solo el código y su dependencia GodotIK**, previa auditoría. No incorporar el modelo de zorro; su licencia no permite uso comercial ni derivados. El modelo de perro requiere atribución y su propio registro. |
| [Zylann/godot_voxel](https://github.com/Zylann/godot_voxel) | MIT; módulo C++/GDExtension para Godot 4. Commit `5c13111d4589f0a2b0ea7fb07837776ab714230b`. | Terreno voxel editable, chunks, cuevas, overhangs, LOD e instancias. | **Futuro condicionado**: es valioso técnicamente, pero exige binarios/compilación para cada plataforma. No adoptarlo hasta demostrar que funciona en Android, Compatibility y PC antiguo. |
| [JorisAR/GDVoxelTerrain](https://github.com/JorisAR/GDVoxelTerrain) | MIT; Godot 4.4.1+, C++17/GDExtension. | SDF en octree, surface nets, terreno plano/esférico editable, LOD y edición por scripts. | **Futuro condicionado** por C++/compilación nativa, Android y rendimiento. Puede servir para túneles/terreno destructible si supera una prueba real. |

## 2. Fuentes del PO revisadas: utilidad y límites

| Fuente | Situación de licencia/tecnología | Qué puede aportar | Estado |
|---|---|---|---|
| [Thrive](https://github.com/Revolutionary-Games/Thrive) | Código GPL-3.0-or-later. Los assets del repositorio tienen licencia CC BY-SA 3.0. Motor Godot con código C#. Commit consultado: `66e906ceca2b01233f981954eaccd90972b5fbfb`. | Sistemas por etapas, parámetros de simulación, documentación científica, arquitectura, datos, pruebas y organización de recursos. | **Referencia técnica/científica; no importar código/assets al juego propietario sin decisión explícita sobre GPL y ShareAlike.** Su organización y documentación son muy valiosas. |
| [RichardSchulz52/LifeSim](https://github.com/RichardSchulz52/LifeSim) | No se encontró licencia en la raíz inspeccionada. Godot; README describe cazadores, presas, plantas y árboles de comportamiento. | Nichos, relaciones depredador-presa, comportamiento y equilibrio ecológico. | **Ideas solamente**, implementar de forma propia. Buscar licencia en archivos/rutas antes de cualquier reutilización futura. |
| [naymat/Evolution-Simulator](https://github.com/naymat/Evolution-Simulator) | No se encontró licencia en la raíz inspeccionada. Godot; algoritmos genéticos de población, selección y mutación. | Conceptos de algoritmos evolutivos. | **Ideas solamente**. |
| [GarrettGunnell/God-Machine](https://github.com/GarrettGunnell/God-Machine) | No se encontró licencia en la raíz inspeccionada; autómata celular de dos estados. README advierte riesgo de patrones estroboscópicos/fotosensibilidad. | Autómatas locales y sistemas de reglas emergentes. | **Ideas solamente**; no adoptar efectos estroboscópicos ni código sin licencia. |
| [nevarek/godot-game-of-life](https://github.com/nevarek/godot-game-of-life) | No se encontró licencia en la raíz inspeccionada; Godot, autómata de Conway. | Visualización y herramientas de edición/avance de generaciones. | **Ideas solamente**. |
| [ExpMayVary/Character-Life-Simulator-in-Godot](https://github.com/ExpMayVary/Character-Life-Simulator-in-Godot) | No se encontró licencia en la raíz inspeccionada; utility AI de necesidades y actividades. | Utilidad/urgencia, necesidades, actividades por horario y diferencias individuales. | **Ideas solamente**; nuestra implementación se escribe desde cero. |
| [artak10t/ProceduralGalaxy](https://github.com/artak10t/ProceduralGalaxy) | GPL-3.0, proyecto Unity/C#. | Distribución procedural de galaxias, sectores, sistemas y órbitas. | **Referencia conceptual solamente**; no incorporar código ni assets bajo la licencia actual del juego. |
| [MeroVinggen/Godot-Spider-Procedural-Animation](https://github.com/MeroVinggen/Godot-Spider-Procedural-Animation) | No se encontró licencia en la raíz inspeccionada; demo/fundamento IK procedural para patas. | Colocación de patas, coordinación y cinemática inversa. | **Ideas/tutorial solamente**, sin copiar código. |
| [Zylann/solar_system_demo](https://github.com/Zylann/solar_system_demo) | No se encontró licencia en la raíz inspeccionada. Demo depende de Voxel Tools; README advierte que requiere CPU/GPU potente y usa Vulkan por defecto. | Vuelo superficie-espacio, origen flotante, planetas/entornos y persistencia. | **Referencia conceptual solamente** hasta localizar permiso/licencia del demo. La licencia MIT de Voxel Tools no cubre automáticamente este repositorio. |

## 3. Assets y herramientas de Godot

| Fuente | Licencia/tecnología comprobada | Utilidad | Decisión |
|---|---|---|---|
| [Asset Library 3683 — Celestial Bodies](https://godotengine.org/asset-library/asset/3683) | MIT, addon Godot 4.3 publicado 2025-02-13. | Generación procedural de cuerpos celestes y simulación orbital. | Candidato de código para auditar/actualizar desde 4.3; verificar renderer y pruebas. |
| [Asset Library 2354 — Cellular Automata Studio](https://godotengine.org/asset-library/asset/2354) | MIT, herramienta Godot 4.2 (2023); implementa autómatas mediante compute shaders GLSL. | Reglas de autómatas y prototipado de colonias/biopelículas. | No usar compute shaders en el objetivo Compatibility. Reimplementar reglas CPU/GDScript si alguna mecánica lo justifica. |

## 4. Fuentes nuevas descubiertas para cubrir huecos

| Fuente | Licencia/tecnología | Oportunidad | Estado |
|---|---|---|---|
| [Beehave](https://github.com/bitbrain/beehave) | MIT; addon de árboles de comportamiento en GDScript para Godot 4.5+. | Acelerar IA de fauna con depuración y monitores. | **Candidato prioritario para prueba aislada** en Godot 4.7.2 y Android. |
| [LimboAI](https://github.com/limbonaut/limboai) | Open source; plugin nativo C++/GDExtension para Godot 4. | Behavior trees + state machines, editor visual. | Alternativa futura; nativo C++ exige prueba de plataforma. No asumir que funciona en Moto G54. |
| [Godot Behavior Tree Plugin](https://github.com/godot-addons/godot-behavior-tree-plugin) | MIT; GDScript puro. | Alternativa ligera de árbol + blackboard. | Candidato secundario frente a Beehave; comparar mantenimiento, API y tests. |
| [Thrive](https://github.com/Revolutionary-Games/Thrive) | GPL / CC BY-SA, ver §2. | Referencia científica/arquitectónica. | No código/assets en el juego salvo futura decisión de licencia. |
| [Artificial Evolution — arquitectura](https://maitham16.github.io/Artificial_Evolution/architecture/) | Proyecto MIT Python + Godot view; V2 usa una capa local Python y Godot recibe snapshots. | Separación de simulación determinista, observaciones, render, replay, exportación y linajes. | **Patrón de arquitectura prioritario**; nuestro juego no debe depender obligatoriamente de un proceso Python ni del renderer Metal. |

## 5. Producción de arte, animación y herramientas

La investigación de herramientas gratuitas ya existe como borrador R-22 en el repositorio y debe reconciliarse antes de crear duplicados: [PR #28 — R-22 herramientas gratuitas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/28). Su propuesta incluye Godot, Krita, GIMP, Inkscape, Blockbench, Wings 3D, Blender condicionado por hardware, Material Maker, Penpot, OpenToonz, Pixelorama, LMMS, Surge XT, Audacity, Kdenlive, GdUnit4 y bibliotecas CC0 como Poly Haven/ambientCG.

Para cada herramienta se debe comprobar versión, licencia, exportación real, requisitos de hardware, formatos, privacidad y si el resultado se puede llevar a Godot. Un editor visual no sustituye la implementación funcional dentro del juego.

**Activos 2D/3D/audio/video:** además de código, revisar recursos de Unity, Unreal, Roblox y repositorios artísticos. No asumir que la licencia del proyecto cubre cada modelo, imagen, GIF, vídeo, sample de audio, fuente, shader o dataset. Los créditos de terceros se guardan por archivo/pack y se conservan los notices correspondientes.

## 6. Prioridad de evaluación

1. **010A:** revisar R-22 y sistemas de UI/arte. Las referencias Spore se usan como estudio privado y cada concepto se reconstruye con arte original artesanal.
2. **010B:** Beehave (prueba IA), Genesis (genética/rasgos), Artificial Evolution (linajes/ecología), BaconEggsRL (cadenas/FABRIK) y anatomía/animación del archivo de referencia.
3. **ORIGIN 002:** Hoimar, GODS, Asset 3683 y repositorios de galaxia/sistema.
4. **Terreno editable más adelante:** Tsokas CC0, Zylann/Voxel Tools y JorisAR, siempre con pruebas de Compatibility/Android y presupuesto de memoria.
5. **Ideas únicamente:** repos sin licencia detectada y proyectos GPL/CC BY-SA mientras no exista decisión de licencia compatible.

## 7. Datos que deben fijarse antes de reutilizar cualquier fuente

Para una adopción real se crea una entrada en `docs/CREDITOS.md` con autor, URL, licencia, commit/tag, archivos exactos utilizados, cambios realizados, dependencias y dónde aparece en el juego. En el pull request de implementación se adjunta la prueba de importación/ejecución, medición y destino del asset/código.

**Estado general:** revisión inicial. Ningún paquete externo de esta matriz se ha integrado en el proyecto por este documento.
