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


## Referencias añadidas — 27-dic-2026

- **N1 / Thrive shared libraries:** `SrMrLDavid/Ecos-del-Cosmos:juego/EquipoSinNombre/`, commit `ed660b10c9b0a54e4ac6a5457e7e685297f3b273`. Contiene bibliotecas C# con licencia MIT (SharedBase, ScriptsBase, DevCenterCommunication, FeedParser y LauncherThriveShared). Se conserva aislado; estudiar patrones de herramientas, validación, datos y pruebas. No es una mecánica lista para el runtime Godot ni una razón para añadir .NET.
- **Spore (repositorio privado):** 49.996 recursos extraídos (~102,7 MiB). Usar solo como referencia conceptual para capacidades, editores, animación, IA, efectos, materiales y sistemas planetarios/espaciales. No copiar recursos/código de Spore ni redistribuirlos. Índice: `ESTUDIO_REFERENCIAS_SPORE_POR_SISTEMAS.md`.
- **Voxel/terreno destructible:** mantener en cuarentena; estudiar geometría, fractura y persistencia, pero no activar una extensión nativa hasta validar Compatibility, Android arm64, licencias, RAM y build. La etapa actual no necesita un mundo de cubos.
- **Regla de integración:** tomar una capacidad concreta, documentar origen/licencia, crear una implementación propia, añadir prueba y medir en Compatibility antes de incluirla.


### Compatibilidad N1/Thrive con el runtime actual — 27-dic-2026

Se inspeccionaron `Directory.Build.props`, `SharedBase.csproj`, `ScriptsBase.csproj`, `DevCenterCommunication.csproj`, `LauncherThriveShared.csproj` y `FeedParser.csproj` dentro de `juego/EquipoSinNombre/`:
- Los proyectos principales apuntan a `net11.0` y `LangVersion 15`.
- Usan paquetes/herramientas como StyleCop, NetAnalyzers, DiffPlex, CommandLineParser, Karambolo.PO, Newtonsoft.Json, AngleSharp y SmartFormat.
- Son bibliotecas compartidas de Thrive, Thrive Launcher y otros servicios Revolutionary Games, no módulos de gameplay Godot listos para instanciar.

Godot 4.7 documenta su runtime .NET con base .NET 8; .NET 11 es una versión independiente publicada en noviembre de 2026. Por ello estas bibliotecas `net11.0` no se pueden consumir directamente desde el runtime .NET de Godot 4.7.2 sin adaptar/recompilar el conjunto y cambiar el entorno objetivo. La edición del juego actual ni siquiera usa C# en runtime.

**Decisión:** N1 permanece como referencia/tooling aislado. Si alguna utilidad aislada de datos/validación resulta útil, se extraerá su contrato y se reimplementará en GDScript/Rust o se mantendrá como herramienta desktop independiente, según benchmark. No introducir .NET 11 ni convertir el proyecto de Godot a C# por defecto.

Fuentes:
- Godot 4.7 scripting languages: https://docs.godotengine.org/en/4.7/getting_started/step_by_step/scripting_languages.html
- Godot 4.7 feature list: https://docs.godotengine.org/en/4.7/about/list_of_features.html
- .NET support policy: https://dotnet.microsoft.com/en-us/platform/support/policy
- .NET 11 release: https://devblogs.microsoft.com/dotnet/announcing-dotnet-11/


### Profundización N1 — patrones y equivalencias Ecos (27-dic-2026)

Se revisaron muestras concretas de SharedBase/Archive (IArchivable, DefaultArchiveManager, SArchiveWriterBase), ScriptsBase (ProjectGodotCheck, TscnCheck, JSONCheck) y la configuración SDK/proyectos. El inventario de patrones y su correspondencia con Datos, Partidas, prueba_arquitectura y CI queda en `docs/ESTUDIO_N1_THRIVE_BIBLIOTECAS_Y_PATRONES.md`.

La conclusión no es añadir un segundo subsistema: Ecos ya dispone de validación JSON por esquema, I/O centralizado, persistencia JSON con versión/checksum/migración/backup, y prueba de arquitectura. Lo que conviene adoptar es la disciplina de contratos y chequeos estáticos; se debe evitar una segunda infraestructura .NET 11. Se detectó además AsyncMutex.cs con procedencia de gist sin licencia adjunta; no reutilizar ese código.
