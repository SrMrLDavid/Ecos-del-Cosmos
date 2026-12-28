<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/ESTUDIO_REPOSITORIOS.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 48bb8b3b366de3362f3295bb8c9c22c2817cbab5. Copia preservada sin cambiar su estado de autoridad. -->

# Estudio de los 18 repositorios (Entrada 011)
Los clonamos y revisamos licencia, versión de Godot, tecnología y si sirven para celular. Regla: **sin licencia = no se copia código** (solo se aprenden ideas). **GPL = no se mezcla** con el juego. **MIT / CC0 = se puede usar y adaptar**, conservando el aviso de licencia.
Restricción clave: tu celular usa Godot Android con el renderizador **Compatibility**. Eso **excluye** los *compute shaders* (solo Forward+) y las extensiones nativas (C++) si no traen binarios Android listos. Todo lo que usemos debe ser GDScript puro y shaders normales.

| Repositorio | Licencia | Qué es | Veredicto |
|---|---|---|---|
| **Oli97430/GODS** | MIT | Exploración galaxia→sistema→planeta→superficie, todo por semilla, 4.6 | **Referencia principal** de arquitectura (generadores de galaxia/sistema/planeta, origen flotante, chunks). Usa Forward+ y compute en 8 archivos: se porta solo la parte en CPU. Ojo: 345 MB, no se copia el proyecto, se toman ideas y módulos concretos. |
| **Hoimar/Planet-Generator** | MIT | Planeta por quadtree con LOD, ruido en capas, colisión, atmósfera | **Base para el planeta con LOD** (del espacio al suelo). GDScript puro, sin compute. Hay que actualizarlo de Godot 4.1 a 4.7 y optimizarlo para móvil. |
| **athillion/ProceduralPlanetGodot** | MIT | Planeta procedural (4.1) | Ideas de relieve y colores; usa compute en 12 archivos (no sirve tal cual). 100 MB de recursos. |
| **Asset 3683 Celestial Bodies** (HexagonNico) | MIT | Port del proyecto de planetas de Sebastian Lague | Ideas de generación en CPU y de simulación orbital. |
| **Zylann/solar_system_demo** | MIT | Demo de sistema solar con planetas voxel, vuelo de nave, origen flotante | **Referencia** para vuelo de la superficie al espacio y origen flotante. Necesita el módulo godot_voxel (nativo). |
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

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.


## Actualización 26-dic-2026 — biblioteca Spore y requisito multiplataforma

La revisión del archivo privado confirma que no es solo una colección de imágenes: sus árboles incluyen plantillas de editor celular/criatura, rigblocks, metadatos de capacidades y conectores, animaciones por canales/eventos, perfiles gait, VFX/LOD, layouts, miniaturas, mapas de piel y audio. Se inspeccionaron directamente muestras de `CellEditorTemplates/CellMovementFlagellaTemplate.prop.prop_t`, `CreatureEditorTemplates/CreatureFootTemplate.prop.prop_t` y `CreatureEditorTemplates/LimbAssemblyTemplate.prop.prop_t`.

- Rama `main`: 49.994 archivos gráficos bajo `Spore (Game & Graphics)/`.
- Rama `study/01-inventario-y-analisis-inicial`: índice maestro, dos estudios y 11 manifiestos/README.
- Rama `carga/referencias-spore-p1-p2`: 56.517 entradas en el árbol consultado, incluyendo `Spore Audio` (5.946 entradas observadas).

La oportunidad principal es extraer patrones de arquitectura (definición → plantilla/conectores → geometría/rig → capacidades → animación/gait → eventos audio/VFX → miniatura/UI) y reconstruirlos con código/arte propios. No se importan assets propietarios ni se asume que la privacidad equivale a licencia.

La plataforma objetivo se amplía explícitamente a PC, móviles, consolas y otros dispositivos compatibles. Cada sistema nuevo debe diseñarse con entrada abstracta (ratón/teclado, mando y táctil), UI adaptable/safe areas, perfiles de calidad y memoria, y dependencias que puedan exportarse a cada plataforma. No se promete compatibilidad universal sin builds y pruebas por plataforma.

Informe de integración y límites: [Auditoría de editor, órbitas, cataclismos, linajes y referencias Spore](auditorias/AUDITORIA_INTEGRACION_EDITOR_ORBITAS_CATACLISMOS_LINAJES_Y_REFERENCIAS_SPORE_2026-12-26.md). Ver Colmena §14.139.


## Extracción de patrones de repositorios públicos — 26-dic-2026

Se leyeron README, licencias y muestras de código de Artificial Evolution, Genesis, Beehave, BaconEggsRL/procedural-animation, Hoimar/Planet-Generator y TsokasGit/primitive-voxels-godot. El informe de detalle está en [EXTRACCION_REPOS_PUBLICOS_ECOLOGIA_IA_ANIMACION_TERRENO_2026-12-26.md](auditorias/EXTRACCION_REPOS_PUBLICOS_ECOLOGIA_IA_ANIMACION_TERRENO_2026-12-26.md), conectado con Colmena §14.141.

Hallazgos concretos:
- **Artificial Evolution (MIT):** los scripts separan estado individual (ID, energía, edad, muerte, progenitor, generación, mutaciones), rasgos corporales, genoma, reproducción, costes energéticos y diversidad de linajes. El motor científico es Python/NumPy y Godot es la vista 3D; no importar el motor completo al proyecto multiplataforma.
- **Genesis (MIT):** muestra GDScript 2D con energía, radio sensorial, objetivos de comida/presa, movimiento, gasto energético, reproducción y variación/tradeoffs. README limita su orientación a Windows 10/11 y 4 GB+ RAM; tomar patrones, no base 3D.
- **Beehave (MIT, Godot 4.x):** árboles de comportamiento, blackboard, SUCCESS/FAILURE/RUNNING, selector por prioridades, tick rate y métricas. Candidato a prototipo de IA, no requisito universal; FSM/utilidad puede ser más ligera.
- **BaconEggsRL/procedural-animation (MIT):** cadena GDScript y FABRIK con restricciones y anclajes, útil para tentáculos/cuerpos alargados. Los renderizadores curvos dependen de GDExtension C++; los binarios inspeccionados son Windows x86-64 y Web, sin Android confirmado. Portar la matemática de cadena, no la extensión.
- **Hoimar/Planet-Generator (MIT confirmado por LICENSE y README):** quadtree de seis caras, LOD, cola de trabajos y origen flotante. El README declara pruebas en Godot 3.x; no se adopta sin port a 4.7.2 y pruebas.
- **TsokasGit/primitive-voxels-godot (CC0):** Marching Cubes, densidad/materiales, chunks, streaming, cuevas y edición. Candidato para terreno destructible/cuevas, no para colisión/reacreción planetaria; probar memoria y colisiones en móvil.

No se ha instalado ni copiado código. Cada candidato requiere prueba aislada, revisión de dependencias/assets y build para cada plataforma. El objetivo es extraer algoritmos y estructuras, no importar proyectos completos.
