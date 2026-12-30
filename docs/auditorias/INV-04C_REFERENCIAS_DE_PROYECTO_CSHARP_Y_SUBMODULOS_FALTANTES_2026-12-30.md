# INV-04C — Referencias de proyectos C# heredados y submódulos ausentes

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR #70: abierta, draft, sin fusionar.  
> Método: lectura estática de `ECOS.csproj`, `ThriveScriptsShared.csproj`, `.gitmodules` y listados de carpetas. No se ejecutó MSBuild, dotnet ni Godot.

## 1. Resultado ejecutivo

La comprobación amplía INV-04B: el proyecto C# heredado no solo tiene el nombre de carpeta `RevolutionaryGamesCommon` cambiado a `EquipoSinNombre`; su manifiesto principal conserva referencias a subproyectos de Thrive que no aparecen en el directorio `juego/third_party/` de esta copia.

No es un fallo del flujo actual GDScript de Ecos. Sí significa que **no debe presentarse `ECOS.csproj` como una compilación C# lista para usar**. Los archivos coinciden con un proyecto de Thrive, pero el árbol local no conserva íntegramente las rutas/submódulos que ese proyecto espera.

## 2. Referencias de `juego/ECOS.csproj`

El proyecto contiene estas referencias:

| Referencia que solicita el proyecto | Estado estático en el árbol local | Observación |
|---|---|---|
| `RevolutionaryGamesCommon\LauncherThriveShared\LauncherThriveShared.csproj` | No existe el directorio con ese nombre. | Hay una carpeta local `EquipoSinNombre/LauncherThriveShared/`; no se ha comprobado que todos sus archivos sean equivalentes ni que la solución esté ajustada a ella. |
| `RevolutionaryGamesCommon\SharedBase\SharedBase.csproj` | No existe el directorio con ese nombre. | Existe `EquipoSinNombre/SharedBase/SharedBase.csproj`; el nombre y la ruta esperados no coinciden. |
| `RevolutionaryGamesCommon\DevCenterCommunication\Models\Enums\PrecompiledTag.cs` | No existe la ruta con ese nombre. | Existe `EquipoSinNombre/DevCenterCommunication/Models/Enums/PrecompiledTag.cs`. |
| `third_party\Arch.Extended\Arch.System.SourceGenerator\Arch.System.SourceGenerator.csproj` | No aparece en el listado de `third_party/`. | Dependencia de Thrive que no está presente con esa ruta. |
| `third_party\Arch.Extended\Arch.System\Arch.System.csproj` | No aparece en el listado de `third_party/`. | Dependencia de Thrive que no está presente con esa ruta. |
| `third_party\Arch\src\Arch\Arch.csproj` | No aparece en el listado de `third_party/`. | Dependencia de Thrive que no está presente con esa ruta. |
| `third_party\GodotPckTool\GodotPckTool.CSharp\GodotPckTool.CSharp.csproj` | No aparece en el listado de `third_party/`. | Dependencia de Thrive que no está presente con esa ruta. |
| `third_party\ThirdParty.csproj` | Existe. | Es el único proyecto de esa lista confirmado en el directorio local. |
| `ThriveScriptsShared\ThriveScriptsShared.csproj` | Existe. | Su propia referencia a `RevolutionaryGamesCommon/SharedBase` también queda sin resolver por nombre/ruta. |

El listado de `juego/third_party/` contiene `CMakeLists.txt`, `Directory.Build.props`, `FastNoiseLite.cs`, `StyleCop.ruleset`, `ThirdParty.csproj`, y las carpetas `boost/`, `linux/`, `windows/`. No contiene los directorios `Arch/`, `Arch.Extended/` ni `GodotPckTool/` solicitados por `ECOS.csproj`.

## 3. `.gitmodules`: diferencias con Thrive upstream

El `juego/.gitmodules` local solo declara:

- `godot-cpp`, rama `4.3`.

El `.gitmodules` de Thrive upstream también contiene referencias a:
- `RevolutionaryGamesCommon`;
- `third_party/JoltPhysics`;
- `third_party/concurrentqueue`;
- `third_party/godot-cpp`;
- `third_party/Arch.Extended`;
- `third_party/Arch`;
- `third_party/GodotPckTool`.

Por tanto, el proyecto local conserva una copia del manifiesto C# de Thrive, parte de las carpetas y algunos subproyectos, pero no las mismas declaraciones de submódulos ni todos los destinos que el manifiesto espera.

## 4. Relación con el proyecto activo

El proyecto realmente configurado para ejecutar Ecos continúa siendo `juego/project.godot`, que declara Godot 4.7.2, GDScript y renderizador Compatibility. El `ECOS.csproj` local coincide por SHA con `Thrive.csproj` y pide Godot .NET SDK 4.8.0 y .NET 11. Es una rama técnica heredada/separada; no es requisito para abrir el juego GDScript actual.

No se recomienda:
- renombrar carpetas a ciegas;
- descargar todos los submódulos;
- cambiar Godot a la versión del proyecto heredado;
- intentar construir `ECOS.csproj` como si fuera el proyecto principal de Ecos;
- copiar sus dependencias a la ruta del runtime activo.

Antes de cualquier decisión se tendría que aclarar si el C# heredado se conserva únicamente como referencia, si se va a retirar de forma documental en una revisión separada o si se quiere recuperar como un subproyecto autónomo.

## 5. Verificaciones y límites

**Confirmado estáticamente:**
- las referencias escritas en los dos `.csproj`;
- la existencia de `EquipoSinNombre/SharedBase/SharedBase.csproj`;
- la existencia de `EquipoSinNombre/DevCenterCommunication/Models/Enums/PrecompiledTag.cs`;
- el listado completo del directorio inmediato `third_party/`;
- el contenido del `.gitmodules` local y el upstream de Thrive.

**No comprobado:**
- compilación real;
- equivalencia completa de `EquipoSinNombre` con el submódulo upstream;
- si algunos binarios/paquetes necesarios están guardados fuera de las rutas esperadas;
- si el proyecto C# debe conservarse en el futuro.

## 6. Evidencias

| Archivo | SHA Git local |
|---|---|
| `juego/ECOS.csproj` | `5778ba50314adf9a8dffec58859fb4e999607742` |
| `juego/ThriveScriptsShared/ThriveScriptsShared.csproj` | `a0f8126b93c94e32656b8ed9c64560af38c6d5f1` |
| `juego/EquipoSinNombre/SharedBase/SharedBase.csproj` | `12b88bdd7d9d5f009e6ed46fa40c2c23b65cd970` |
| `juego/EquipoSinNombre/DevCenterCommunication/Models/Enums/PrecompiledTag.cs` | `9bbf071fb3cd1997cc747d5597b8b4f98b85751c` |
| `juego/.gitmodules` | `028b6e2d6feb575fe74a1b1d888e9846c5131346` |
| `juego/third_party/ThirdParty.csproj` | `fc1419e37f892bfac514f6b26543a70992e4246d` |

## 7. Estado

**Completado:** mapa estático de referencias C# que no resuelven por nombre/ruta en el árbol local y contraste de submódulos.

**Pendiente:** decidir el futuro del subproyecto C# heredado y, solo si se autoriza recuperarlo, reconstruir sus dependencias y compilarlo aisladamente.

No se cambió ningún proyecto, ruta, submódulo, código ni runtime.
