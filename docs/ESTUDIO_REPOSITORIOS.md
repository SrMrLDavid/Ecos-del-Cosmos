# Estudio de los 18 repositorios (Entrada 011)

> **Nota de vigencia (2026-12-18):** este documento conserva la evaluación histórica de la Entrada 011; no es la matriz vigente ni debe usarse como autorización automática para importar código. La evaluación ampliada se encuentra en [Matriz de fuentes y reutilización](investigacion/MATRIZ_FUENTES_Y_REUSO.md), el [protocolo de aprovechamiento](investigacion/PROTOCOLO_APROVECHAMIENTO.md) y el [centro de investigación](investigacion/README.md). Se conserva el archivo para no borrar la trazabilidad de decisiones anteriores.

Los clonamos y revisamos licencia, versión de Godot, tecnología y si sirven para celular. Regla: **sin licencia = no se copia código** (solo se aprenden ideas). **GPL = no se mezcla** con el juego. **MIT / CC0 = se puede usar y adaptar**, conservando el aviso de licencia.
Restricción clave: tu celular usa Godot Android con el renderizador **Compatibility**. Eso **excluye** los *compute shaders* (solo Forward+) y las extensiones nativas (C++) si no traen binarios Android listos. Todo lo que usemos debe ser GDScript puro y shaders normales.

| Repositorio | Licencia | Qué es | Veredicto |
|---|---|---|---|
| **Oli97430/GODS** | MIT | Exploración galaxia→sistema→planeta→superficie, todo por semilla, 4.6 | **Referencia principal** de arquitectura (generadores de galaxia/sistema/planeta, origen flotante, chunks). Usa Forward+ y compute en 8 archivos: se porta solo la parte en CPU. Ojo: 345 MB, no se copia el proyecto, se toman ideas y módulos concretos. |
| **Hoimar/Planet-Generator** | MIT | Planeta por quadtree con LOD, ruido en capas, colisión, atmósfera | **Base para el planeta con LOD** (del espacio al suelo). GDScript puro, sin compute. Hay que actualizarlo de Godot 4.1 a 4.7 y optimizarlo para móvil. |
| **athillion/ProceduralPlanetGodot** | MIT | Planeta procedural (4.1) | Ideas de relieve y colores; usa compute en 12 archivos (no sirve tal cual). 100 MB de recursos. |
| **Asset 3683 Celestial Bodies** (HexagonNico) | MIT | Port del proyecto de planetas de Sebastian Lague | Ideas de generación en CPU y de simulación orbital. |
| **Zylann/solar_system_demo** | **Sin licencia raíz localizada en la revisión 2026-12-18** | Demo de sistema solar con planetas voxel, vuelo de nave, origen flotante | **Referencia conceptual solamente** hasta localizar permiso/licencia del demo. La licencia MIT de `godot_voxel` no cubre automáticamente este repositorio. |
| **Zylann/godot_voxel** | MIT | Terreno voxel editable (módulo C++ / GDExtension) | Tiene Android arm64 en su lista, pero hay que conseguir los binarios y probarlos en tu móvil. Se deja para más adelante (terreno editable, minería). |
| **JorisAR/GDVoxelTerrain** | MIT | Terreno voxel con GDExtension | Usa compute (Forward+): no sirve en Compatibility. |
| **TsokasGit/primitive-voxels-godot** | CC0 | Voxeles simples en GDScript | Útil como punto de partida ligero para terreno por bloques. |
| **milesturin/Godot-Destructable-Terrain**, **matterda/godot-destructible-terrain** | MIT | Terreno destructible en **2D** | Se pasa a 3D más adelante (derrumbes de túneles); las ideas de máscaras de destrucción sirven. |
| **judeudumullage/Genesis** | MIT | Simulador de evolución por selección natural (rasgos, mutación, recursos) | **Ideas y partes de código** para la población de células rivales y la herencia de rasgos. Es 2D y para Windows: se reescribe en 3D. |
| **Asset 2354 Cellular Automata Studio** | MIT | Autómatas celulares con compute shaders | Los compute no corren en tu móvil; el concepto (autómata) sirve en CPU para colonias y biopelículas. |
| **RichardSchulz52/LifeSim** | sin licencia | Cazadores, presas y plantas con árboles de comportamiento | Solo ideas (árboles de comportamiento para la IA de rivales). No se copia código. |
| **naymat/Evolution-Simulator** | sin licencia | Algoritmo genético (población, selección, mutación) | Solo ideas. |
| **GarrettGunnell/God-Machine** | sin licencia | Autómata celular de dos estados | Solo ideas; inspiración visual. |
| **nevarek/godot-game-of-life** | sin licencia | Juego de la vida en Godot | Solo ideas. |
| **ExpMayVary/Character-Life-Simulator-in-Godot** | sin licencia | Simulador de vida de personaje (2 scripts) | Solo ideas. |
| **artak10t/ProceduralGalaxy** | **GPL** + C# | Galaxia procedural | **Descartado**: GPL no se puede mezclar con tu juego y C# no corre en el Godot Android. La distribución espiral se hace propia (es una fórmula sencilla). |

## Decisiones
1. Planeta: partimos de **Hoimar** (LOD en CPU) + lo que ya hicimos (PlanetaProc), y copiamos el esquema de **GODS** para pasar de galaxia a sistema a planeta.
2. Evolución y rivales: **Genesis** + árboles de comportamiento propios (inspirados en LifeSim, sin copiar código).
3. Terreno editable (voxel): **después**, cuando exista una prueba de que un módulo nativo funciona en tu móvil.
4. Cada pieza que tomemos se anota en `docs/CREDITOS.md` con su licencia.


## Adenda de verificación — 2026-12-18

- La fila de `Zylann/solar_system_demo` se corrigió: durante la revisión de su raíz no se encontró un archivo LICENSE. No debe clasificarse como MIT por depender de `godot_voxel`, cuyo código sí tiene licencia MIT independiente.
- La matriz actualizada incluye nuevos repositorios, entre ellos Artificial Evolution, Beehave y ejemplos de animación procedural Godot 4.7, además de los proyectos ya estudiados.
- Para nuevas decisiones, consultar `docs/investigacion/MATRIZ_FUENTES_Y_REUSO.md`; este estudio se conserva como registro histórico de la Entrada 011.
