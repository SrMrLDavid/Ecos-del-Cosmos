# Revisión funcional N1 — bibliotecas compartidas Thrive (27-dic-2026)

**Fuente:** commit ed660b10c9b0a54e4ac6a5457e7e685297f3b273, incorporado en juego/EquipoSinNombre/.
**Repositorio de origen identificado por su README:** RevolutionaryGamesCommon, usado por Thrive, Thrive Launcher, RevolutionaryWebApp y ThriveMods.
**Estado:** auditado por estructura, proyectos y muestras de código; no compilado ni conectado al runtime de Ecos.
**Licencia del subárbol:** incluye LICENSE MIT; cada archivo con procedencia/cabecera distinta debe revisarse por separado.

## 1. Alcance real

El subárbol actual contiene 248 archivos, 11 proyectos .csproj, una solución .sln, Directory.Build.props, global.json y proyectos de pruebas.
global.json fija SDK 11.0.0; los principales proyectos usan TargetFramework net11.0 y LangVersion 15. Las pruebas usan xUnit y Microsoft.NET.Test.Sdk.

Familias:
- SharedBase (61 archivos): serialización/archivo binario, modelos compartidos, verificadores de datos, utilidades de archivos y de proceso, logging, diff y mutex.
- ScriptsBase (64): chequeos de código/archivos, parseo, empaquetado, traducciones, compresión, metadatos y utilidades CLI.
- DevCenterCommunication (55): DTOs, estructuras y contratos de datos para comunicación con servicios y launcher.
- FeedParser / FeedParser.Shared: análisis de feeds y contenido web.
- LauncherThriveShared: contratos compartidos con el lanzador.
- Pruebas: suites separadas para SharedBase, DevCenterCommunication y FeedParser.

No son sistemas jugables de evolución, planeta, animación o simulación. Son infraestructura de herramientas y bibliotecas para el ecosistema Thrive.

## 2. Muestras inspeccionadas y qué nos enseñan

| Código N1 inspeccionado | Comportamiento | Aplicación posible en Ecos |
|---|---|---|
| SharedBase/Archive/IArchivable.cs | Cada objeto serializable declara versión, tipo y si admite referencias compartidas | Formalizar versiones por bloque de datos y reglas de migración |
| DefaultArchiveManager.cs | Registra tipos, referencias a objetos y ciclo de escritura/lectura | Evitar duplicación de grafos grandes si una futura simulación requiere guardar entidades compartidas |
| SArchiveWriterBase.cs | Escritura binaria, encabezados de tamaño y buffers reutilizados | Evaluar formato compacto para datos realmente grandes, solo con benchmark y migración segura |
| ProjectGodotCheck.cs | Comprueba que project.godot declara la versión de motor exigida | Mantener verificación estricta de Godot 4.7.2 en CI |
| TscnCheck.cs | Heurísticas para nombres de nodos, fuentes embebidas y líneas sospechosamente grandes en escenas | Añadir chequeos estáticos de escenas como lint, sin reescribir archivos automáticamente |
| JSONCheck.cs | Analiza y normaliza JSON, indentación y salto final | Comprobar formato de catálogos; en Ecos debe preferirse primero modo solo lectura |
| Directory.Build.props | Centraliza analizadores y reglas de estilo | Mantener reglas de lint en un solo punto del workflow, no duplicadas por proyecto |

La capa de validación de Thrive también muestra una separación útil entre reglas, analizadores, ejecutores y utilidades de cambio. Para Ecos conviene distinguir: (a) chequeos de arquitectura, (b) validación de datos, (c) pruebas funcionales y (d) capturas/render visual.

### Advertencia de procedencia

SharedBase/Utilities/AsyncMutex.cs declara en su propio comentario que deriva de un gist sin información de licencia adjunta. Aunque el subárbol contiene una licencia MIT, no debemos copiar ese archivo ni asumir que la licencia general resuelve automáticamente la procedencia de código incorporado de terceros. Se conserva solo para lectura conceptual.

## 3. Qué ya existe en Ecos y evita una integración redundante

| Idea N1 | Equivalente actual de Ecos | Estado |
|---|---|---|
| Versión de compilación y formato de datos | Version, Partidas.FORMATO, migración de ranuras y checksum SHA-256 | Ya existe para guardados JSON |
| Versionar datos al migrar | Partidas.interpretar(), protección de formatos futuros y migración legada | Ya existe; ampliar cuando cambie el esquema |
| Validar JSON y campos | Datos.ESQUEMAS y Datos.validar_todo() | Ya existe para 6 catálogos |
| Evitar I/O disperso | Datos, Partida, Ajustes, Partidas y Registro; prueba_arquitectura.gd lo comprueba | Ya existe como regla de arquitectura |
| Verificar escenas, entrada y pureza de simulación | prueba_arquitectura.gd | Ya comprueba que las escenas no lean teclas directamente, que el I/O quede centralizado y que simulación/ciencia no dependan de nodos |
| Suite de pruebas por módulo | 28 pruebas prueba_*.gd y workflow Godot | Ya existe; conviene ampliar sin añadir una segunda infraestructura .NET |

La persistencia actual se mantiene en JSON legible, con tres ranuras, .bak, .tmp, migración, checksum y protección frente a formatos futuros. No debe cambiarse a binario únicamente porque N1 use un archivo binario. Solo se evaluaría un formato compacto si una medición demuestra que el tamaño de partidas es un problema, y entonces se exigirían migración bidireccional, versión, corrupción recuperable y benchmark.

## 4. Decisión de integración

**No integrar los proyectos .NET N1 en el runtime de Godot.** El subárbol fija SDK 11 / net11.0 / C# 15; el runtime .NET documentado por Godot 4.7 se basa en .NET 8. El proyecto de Ecos actualmente usa GDScript y Compatibility, no un ejecutable Godot .NET.

La compatibilidad de framework, dependencias, herramientas y plataformas no se resuelve por tener licencia MIT. Introducir el SDK 11 y todas las bibliotecas aumentaría el mantenimiento y el tamaño del toolchain sin aportar una mecánica jugable. Las utilidades C# podrían mantenerse como herramientas desktop independientes solo si hubiera una necesidad demostrada y una build separada; no es necesario para esta etapa.

**Acciones propias adoptables sin importar código:**
1. Mantener una comprobación CI que falle si cambia la versión declarada del proyecto sin una actualización aprobada del workflow.
2. Mantener validación read-only de catálogos y escenas; no reescribir recursos durante la validación.
3. Formalizar versiones por subsistema para datos persistentes de universo/organismos cuando el formato crezca.
4. Separar chequeos estáticos, pruebas unitarias/funcionales y pruebas visuales.
5. Añadir pruebas de round-trip y compatibilidad hacia atrás antes de cambiar el formato de guardado.

## 5. Próximos pasos graduados

- **Ahora / 010A.6.x:** mantener la CI de Godot, validar project.godot, catálogos, escenas, arquitectura y persistencia. La cobertura actual ya incluye la prueba de arquitectura y pruebas de persistencia.
- **ORIGIN 001 / 010B:** aplicar contratos de versión/validación al genoma, rasgos heredables y configuración celular cuando se amplíen esos datos.
- **ORIGIN 002:** estudiar si se necesita serialización más compacta para poblaciones/ecología/entidades persistentes; medir tamaño, CPU de codificación, p95 y RAM antes de decidir JSON/binario.
- **Tooling futuro:** si se necesita un empaquetador o auditor CLI más potente, elegir una herramienta independiente y compatible con Windows; comparar un pequeño script Python/GDScript antes de adoptar SDK .NET 11.

## 6. Fuentes

- N1 README y licencia en juego/EquipoSinNombre/.
- Muestras de código y proyectos del mismo subárbol citadas en la sección 2.
- Godot 4.7 C# y lenguajes: https://docs.godotengine.org/en/4.7/getting_started/step_by_step/scripting_languages.html
- Godot 4.7 plataformas y funcionalidades: https://docs.godotengine.org/en/4.7/about/list_of_features.html
- .NET support policy: https://dotnet.microsoft.com/en-us/platform/support/policy
- .NET 11 release: https://devblogs.microsoft.com/dotnet/announcing-dotnet-11/


## 7. Adaptación N1 aplicada a CI (27-dic-2026)

Se adaptó el principio de ProjectGodotCheck a la validación Bash existente, sin incorporar C# ni .NET:
- el workflow exige que project.godot declare features Godot 4.7 + GL Compatibility;
- exige que la escena de inicio siga siendo res://escenas/aviso.tscn;
- exige el nombre de aplicación Ecos del Cosmos.

El cambio se añadió al paso de importación de .github/workflows/ecos-godot-validation.yml. Workflow activado: 52188459937, SHA 2e50d151acc3e67e8356696ce3f21790be4b070a. Su resultado debe registrarse al terminar; esta nota solo acredita que el cambio se envió a CI.
