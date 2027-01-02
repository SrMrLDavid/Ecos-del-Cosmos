# INV-04B — Mapa de procedencia, licencias y subproyectos mezclados dentro de juego/

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (abierta, draft, sin fusionar)  
> Referencia del árbol revisado: rama de auditoría derivada de `main` `a09e6102446679c040c282407b2ab6171a47163c`.  
> Método: comparación de hashes Git y contenido con repositorios oficiales, lectura de manifiestos, licencias, escenas y archivos de configuración. No se compiló ningún subproyecto ni se modificaron sus fuentes.

## 1. Hallazgo principal

La carpeta `juego/` no contiene un único proyecto de código y una licencia única. Dentro del árbol que también aloja el proyecto GDScript de Ecos coexisten, al menos, componentes procedentes de:

- el proyecto activo de Ecos del Cosmos (Godot 4.7.2, GDScript, Compatibility);
- Thrive (C#, escenas Godot y código compartido);
- OpenSpore (Rust/Bevy y fuentes C/C++);
- I, Voyager (código y documentación de licencia Apache 2.0, más activos externos con licencias individuales);
- RevolutionaryGamesCommon (biblioteca compartida con aviso MIT en la copia local);
- Godot Voxel Destruction de Terabase Studios (MIT);
- godot-destructible-terrain de matterda (MIT);
- otras dependencias y complementos con avisos individuales.

El hecho de que estos elementos estén dentro de `juego/` no significa que todos sean parte del runtime de Ecos, ni que la licencia de un archivo situado en la raíz se extienda a los directorios vecinos.

## 2. Mapa de procedencia y licencia por familia

| Familia y rutas locales | Evidencia de procedencia | Licencia/aviso encontrado | Estado y criterio |
|---|---|---|---|
| **Ecos activo** — `project.godot`, `scripts/`, `escenas/`, `datos/` | `juego/README.md` lo identifica como proyecto activo: Godot 4.7.2, GDScript y Compatibility. | No se encontró un aviso de licencia global del juego en esta revisión; esto no determina quién posee el contenido original del proyecto. | Es la raíz que debe ejecutarse para el juego actual. No hereda las licencias de los proyectos externos. |
| **Thrive** — `ECOS.csproj`, parte de `src/`, `ThriveScriptsShared/`, `doc/`, `simulation_parameters/`, `third_party/` | `ECOS.csproj` coincide exactamente por SHA con `Thrive.csproj` upstream. Varios archivos C# en `src/` y `ThriveScriptsShared/` también coinciden exactamente. | La licencia upstream de Thrive declara GPL-3.0-or-later y una excepción especial para módulos independientes cargados dinámicamente. En la copia local está el texto genérico GPLv3 en `gpl.txt`, pero no se encontró el aviso de proyecto `LICENSE.txt` con esa excepción. | Código externo/experimental dentro de un árbol mezclado. No reutilizar ni redistribuir como código propio de Ecos. Revisar y restaurar sus avisos completos si se conserva o distribuye esa copia. |
| **OpenSpore** — `Cargo.toml`, parte de `src/*.rs` | `Cargo.toml`, `src/main.rs`, `src/audio.rs` y `src/creature.rs` coinciden exactamente por SHA con `imtracehi/openspore`. | El manifiesto declara `GPL-3.0-or-later`; el repositorio upstream distribuye su licencia GPLv3. | Subproyecto externo de Rust/Bevy aislado de Godot mediante `src/.gdignore`. Solo referencia de arquitectura y técnicas generales; no incorporar código o recursos de Spore al juego original. |
| **RevolutionaryGamesCommon** — `EquipoSinNombre/` | Su README local lo describe como código compartido de Revolutionary Games y menciona Thrive, Thrive Launcher, RevolutionaryWebApp y ThriveMods. El repositorio upstream Thrive lo maneja como submódulo `RevolutionaryGamesCommon`. | `EquipoSinNombre/LICENSE`: MIT, Copyright 2022–2026 Revolutionary Games Studio. | Biblioteca externa aislada. El nombre local difiere del nombre esperado por los proyectos C# originales; sus rutas necesitan reconciliación antes de compilar. |
| **I, Voyager** — `LICENSE.txt`, `3RD_PARTY.md`, `CREDITS.md`, `IVOYAGER_ASSETS.md`, módulos de planeta | Los tres documentos centrales tienen coincidencia exacta por SHA con los documentos publicados por `ivoyager/ivoyager_core`; el mismo patrón ya se había confirmado en las rutas de Core. | Código Core: Apache License 2.0. Activos: procedencia y condiciones individualizadas en `3RD_PARTY.md` y `IVOYAGER_ASSETS.md` (incluyen CC-BY, dominio público, atribuciones y excepciones). | El Apache 2.0 del Core no debe aplicarse automáticamente a cada mapa, malla o activo. Conservar los documentos de licencia junto con cada subconjunto que se estudie. |
| **Voxel Destruction** — `README.txt`, `plugin.cfg`, `LICENSE.md`, recursos del complemento | README y `plugin.cfg` identifican Godot Voxel Destruction de Terabase Studios; `plugin.cfg` declara autor Terabase Studios y versión 1.3.0-alpha1. | MIT, Copyright 2025 Terabase Studios. | Complemento externo/experimental; además de la licencia, la auditoría INV-VD-01 registró su distribución de archivos y que no está habilitado en el proyecto activo. No activarlo como parte de esta auditoría. |
| **godot-destructible-terrain** — `Main.gd`, `Quadrant.gd`, `Main.tscn`, `ColPol.gd` y escenas auxiliares | `Main.gd`, `Quadrant.gd` y `Main.tscn` coinciden exactamente con archivos de `matterda/godot-destructible-terrain`; `referencias_externas/destructible-terrain/README_ORIGINAL.md` apunta al mismo proyecto. | MIT, Copyright 2021 matterda; `juego/LICENSE` coincide exactamente con la licencia upstream. | Demostración antigua escrita con API/escenas de Godot 3 (por ejemplo `export`, `onready`, `format=2`). No es un sistema de destrucción ya integrado ni listo para Godot 4.7. |
| **Biblioteca de assets de Thrive** — `assets/` | README y estructura corresponden a la distribución de recursos externos de Thrive, ya identificada en INV-03C. | CC BY-SA 3.0 como licencia general declarada, con excepciones específicas documentadas por archivo/familia en el README local. | Referencia externa; los binarios LFS siguen pendientes de descarga/inspección. No convertirla en biblioteca de arte propia de Ecos. |
| **Complementos y terceros** — `addons/`, `godot-cpp/`, `third_party/`, `thirdparty/`, `extern/` | Contienen complementos y dependencias separados, algunos con sus propios manifiestos y documentos de licencia. | Hay avisos locales individuales MIT, Apache, Boost y otros. | No existe una licencia colectiva única. Revisar la licencia del componente exacto antes de portar o distribuirlo. |

## 3. Pruebas directas de coincidencia con upstream

Los SHA Git de la tabla siguiente son comparaciones exactas del contenido versionado, no deducciones por similitud de nombres.

| Archivo local | SHA Git local | Archivo upstream | Resultado |
|---|---|---|---|
| `juego/Cargo.toml` | `622df7d9bf59672e3f5563de5cab8bf6a5ddca94` | `imtracehi/openspore/Cargo.toml` | Coincidencia exacta. |
| `juego/src/main.rs` | `7f875d5a9db8be0c1f981f6655803798373a4598` | `imtracehi/openspore/src/main.rs` | Coincidencia exacta. |
| `juego/src/audio.rs` | `4efc810b869e4d0e31ac1367314b681913c1a0df` | `imtracehi/openspore/src/audio.rs` | Coincidencia exacta. |
| `juego/src/creature.rs` | `112937c30f545319ae7a46b78ce112b6dbfbbb5a` | `imtracehi/openspore/src/creature.rs` | Coincidencia exacta. |
| `juego/ECOS.csproj` | `5778ba50314adf9a8dffec58859fb4e999607742` | `Revolutionary-Games/Thrive/Thrive.csproj` | Coincidencia exacta. |
| `juego/ThriveScriptsShared/ThriveScriptsShared.csproj` | `a0f8126b93c94e32656b8ed9c64560af38c6d5f1` | `Thrive/ThriveScriptsShared/ThriveScriptsShared.csproj` | Coincidencia exacta. |
| `juego/ThriveScriptsShared/README.md` | `b5aa8602df47ace56f0e5a6524968e62d5d64471` | `Thrive/ThriveScriptsShared/README.md` | Coincidencia exacta. |
| `juego/ThriveScriptsShared/BuildInfo.cs` | `66f0f742772867aa899d8dc71e0e4016143d38a1` | `Thrive/ThriveScriptsShared/BuildInfo.cs` | Coincidencia exacta. |
| `juego/src/gui_common/CreditsScroll.cs` | `4d3da9ce3fb3628e71be183f62a3fa0ccf81c70e` | `Thrive/src/gui_common/CreditsScroll.cs` | Coincidencia exacta. |
| `juego/src/microbe_stage/OrganelleMeshWithChildren.cs` | `eda5f49d31048d551575b2eef864c1c84f083b5f` | `Thrive/src/microbe_stage/OrganelleMeshWithChildren.cs` | Coincidencia exacta. |
| `juego/Main.gd` | `0a3c20948dc6f85e90219fc04e534eead7398679` | `matterda/godot-destructible-terrain/Main.gd` | Coincidencia exacta. |
| `juego/Quadrant.gd` | `5155963467651b533e45895f8a56e5d1f026fe4f` | `matterda/godot-destructible-terrain/Quadrant.gd` | Coincidencia exacta. |
| `juego/Main.tscn` | `282e0c6164a46a04a207a97f3fdc6a83facc7520` | `matterda/godot-destructible-terrain/Main.tscn` | Coincidencia exacta. |
| `juego/LICENSE` | `45af65a8fe7fa63e1bee1fbaaea0da8ff88c5b71` | `matterda/godot-destructible-terrain/LICENSE` | Coincidencia exacta. |
| `juego/LICENSE.txt` | `727fccc7b00442662b57cd73798fa9605ba09806` | `ivoyager/ivoyager_core/LICENSE.txt` | Coincidencia exacta. |
| `juego/3RD_PARTY.md` | `362e9539a604d866a82ea5e74d9c7be5edca3251` | `ivoyager/ivoyager_core/3RD_PARTY.md` | Coincidencia exacta. |
| `juego/CREDITS.md` | `53f60d65fb1c84f0c89373bc5c477236338eb6bd` | `ivoyager/ivoyager_core/CREDITS.md` | Coincidencia exacta. |

La comparación de muestra confirma procedencia de esos archivos concretos. No implica que todos los archivos cercanos en sus directorios tengan el mismo origen o licencia; por ejemplo, `juego/src/` contiene varios lenguajes y subproyectos.

## 4. La carpeta `juego/src/` es una mezcla real, no un módulo uniforme

El árbol contiene 4.013 archivos bajo `juego/src/`, distribuidos así (incluye sidecars UID y escenas):

| Extensión | Cantidad |
|---|---:|
| `.cs` | 1.253 |
| `.rs` | 394 |
| `.tscn` | 307 |
| `.hpp` | 313 |
| `.h` | 93 |
| `.c` | 55 |
| `.cpp` | 35 |
| `.ts` | 36 |
| `.inl` | 139 |
| Otras extensiones | 1.388 |

Dentro de ese mismo árbol se encontraron archivos Rust de OpenSpore con hashes iguales al upstream y archivos C# de Thrive con hashes iguales al upstream. También hay C/C++ y escenas. El directorio tiene `.gdignore`, por lo que se conserva como código externo/experimental y no se importa como parte del proyecto GDScript activo.

No se debe asumir que:
- los 1.253 archivos C# pertenecen todos a Thrive;
- los 394 archivos Rust pertenecen todos a OpenSpore;
- todos los archivos C/C++ están mantenidos por el mismo subproyecto;
- activar o compilar `src/` sea necesario para ejecutar `project.godot`.

La atribución detallada de cada familia de C/C++/headers y archivos de soporte requiere una pasada adicional por manifiestos y hashes.

## 5. Inconsistencias que impedirían tratar los proyectos C# como una compilación lista

Hay dos desajustes claros en los archivos revisados:

### 5.1 Proyecto C# Thrive sin adaptar a la estructura local

`juego/ECOS.csproj` es idéntico al `Thrive.csproj` upstream. Entre sus parámetros mantiene:
- `Godot.NET.Sdk/4.8.0`;
- `TargetFramework net11.0`;
- proyecto/empresa y dependencias propios de Revolutionary Games Studio;
- referencias a rutas que el proyecto original espera bajo `RevolutionaryGamesCommon/`.

En este repositorio no existe una carpeta raíz `juego/RevolutionaryGamesCommon/`. La copia local está en `juego/EquipoSinNombre/`. El `.csproj` y `ThriveScriptsShared.csproj` aún apuntan a la denominación original.

### 5.2 Referencias a un directorio renombrado

`ThriveScriptsShared.csproj` declara:

`..\RevolutionaryGamesCommon\SharedBase\SharedBase.csproj`

pero el archivo existente está en:

`juego/EquipoSinNombre/SharedBase/SharedBase.csproj`

El `ECOS.csproj` también incluye y excluye archivos dentro de `RevolutionaryGamesCommon\...`. Estas rutas no se resuelven literalmente con la estructura actual. No se ejecutó MSBuild; por tanto, el hallazgo es de rutas de proyecto y no un informe de compilación.

### 5.3 Diferencia de versión frente al proyecto activo

`juego/project.godot` y `juego/README.md` declaran el proyecto activo como Godot 4.7.2/GDScript. `ECOS.csproj`, en cambio, pide Godot .NET SDK 4.8.0 y .NET 11, y procede del proyecto Thrive. No debe usarse como prueba de que Ecos requiere Godot .NET 4.8 ni como instrucción para compilar el runtime actual.

## 6. Aviso GPL específico de Thrive: falta una pieza documental

La licencia upstream `Revolutionary-Games/Thrive/LICENSE.txt` empieza identificando Thrive Game, Revolutionary Games y GPL-3.0-or-later. También incluye una excepción especial de vinculación para módulos independientes cargados dinámicamente en el proceso de Thrive, sujeta a las condiciones de cada módulo.

En el árbol local:
- `juego/gpl.txt` es el texto genérico de GNU GPLv3 y coincide con el archivo `gpl.txt` de Thrive;
- el `LICENSE.txt` local no es esa licencia: es Apache License 2.0 de I, Voyager;
- no se encontró en `juego/` la copia del aviso de proyecto `Thrive/LICENSE.txt` con el titular, la versión "or later" y la excepción especial.

Esto no permite concluir por sí solo que todos los avisos legales estén ausentes en cada archivo o que no exista otro fundamento de licencia; sí deja una **brecha de preservación de avisos** que debe resolverse antes de redistribuir la copia del subproyecto Thrive. La excepción de Thrive no debe copiarse o aplicarse a otro código por inferencia.

OpenSpore es otro proyecto distinto: su `Cargo.toml` declara `GPL-3.0-or-later`; su README dice que necesita una copia legal de Spore instalada y que lee sus archivos en modo de solo lectura, sin distribuir los archivos de EA. No se deben incluir assets de Spore en Ecos ni confundir el manifiesto OpenSpore con la licencia de Thrive.

## 7. Licencias locales adicionales: ejemplos verificados

La raíz de `juego/` también contiene licencias de componentes distintos. Algunos ejemplos documentados directamente:

| Archivo de licencia local | Titular/condición identificada |
|---|---|
| `juego/LICENSE` | MIT — matterda (2021), demostración destructible-terrain. |
| `juego/LICENSE.md` | MIT — Terabase Studios (2025), Voxel Destruction. |
| `juego/LICENSE.txt` | Apache 2.0 — Charlie Whitfield / I, Voyager Core. |
| `juego/EquipoSinNombre/LICENSE` | MIT — Revolutionary Games Studio (2022–2026), biblioteca común local. |
| `juego/assets/LICENSE.txt` | CC BY-SA 3.0, con excepciones del README de assets. |
| `juego/addons/zylann.3d_basics/LICENSE.md` | MIT — Marc Gilleron. |
| `juego/addons/zylann.atmosphere/LICENSE.md` | MIT — Marc Gilleron. |
| `juego/addons/zylann.collision_scanner/LICENSE.md` | MIT — Marc Gilleron. |
| `juego/addons/zylann.debug_draw/LICENSE.md` | MIT — Marc Gilleron. |
| `juego/addons/gdUnit4/LICENSE` | MIT — Mike Schulze. |
| `juego/addons/SIsilicon.vfx.lens flare/LICENSE` | MIT — SIsilicon. |
| `juego/godot-cpp/LICENSE.md` | Aviso del proyecto Godot C++ (debe conservarse junto al binding). |
| `juego/third_party/boost/LICENSE_1_0.txt` | Boost Software License 1.0. |
| `juego/thirdparty/fast_noise_2/LICENSE` | Licencia propia de FastNoise 2. |
| `juego/thirdparty/lz4/LICENSE` | Licencia propia de LZ4. |
| `juego/thirdparty/meshoptimizer/LICENSE.md` | Licencia propia de meshoptimizer. |

La lista completa del árbol contiene más avisos individuales. No se evaluaron jurídicamente todos los términos ni se comprobó la procedencia de cada blob de terceros. Para `zylann.voxel` no apareció un archivo de licencia en la búsqueda de nombres `LICENSE/COPYING/NOTICE` de este árbol; antes de reutilizarlo debe recuperarse y conservarse la licencia upstream correcta, no asumir la del complemento Zylann vecino.

## 8. Decisiones para Ecos del Cosmos

1. Mantener el proyecto GDScript actual y su flujo independiente. No cargar proyectos ajenos desde la raíz de Godot.
2. Mantener Thrive, OpenSpore, I, Voyager y los demos de destrucción como referencias externas aisladas. No fusionar sus sistemas, código, assets o licencias dentro del runtime por el simple hecho de estar en `juego/`.
3. No copiar assets de Spore ni material de EA. OpenSpore es referencia de ingeniería inversa/compatibilidad del motor, no fuente de arte para el juego original de Ecos.
4. Extraer aprendizajes de sistemas (LOD, quadtree, pooling, ECS, renderizado, audio, destrucción) y escribir implementaciones originales con pruebas de Ecos.
5. Conservar los avisos de licencia con cada biblioteca. Si se decide llevar un módulo a una rama activa, acompañarlo de manifiesto de archivos, procedencia, licencia, cambios propios y prueba de compatibilidad.
6. Separar o documentar claramente los subproyectos que comparten `juego/src/`; no intentar compilar el `ECOS.csproj` ni arreglar nombres de rutas dentro de esta auditoría.
7. Antes de redistribuir fuentes Thrive u OpenSpore, recuperar y revisar los avisos completos de proyecto y las condiciones copyleft aplicables. Este inventario no sustituye asesoría legal.

## 9. Fuentes upstream examinadas

- [Revolutionary-Games/Thrive](https://github.com/Revolutionary-Games/Thrive) — `Thrive.csproj`, `ThriveScriptsShared/`, `LICENSE.txt`, `gpl.txt` y `.gitmodules`.
- [imtracehi/openspore](https://github.com/imtracehi/openspore) — `Cargo.toml`, `src/main.rs`, `src/audio.rs`, `src/creature.rs`, `README.md`, `LICENSE`.
- [ivoyager/ivoyager_core](https://github.com/ivoyager/ivoyager_core) — `LICENSE.txt`, `3RD_PARTY.md`, `CREDITS.md`.
- [matterda/godot-destructible-terrain](https://github.com/matterda/godot-destructible-terrain) — `LICENSE`, `Main.gd`, `Quadrant.gd`, `Main.tscn`.
- [Terabase-Studios/Godot-Voxel-Destruction](https://github.com/Terabase-Studios/Godot-Voxel-Destruction) — `README.md`, MIT license y versión de plugin.
- [OpenSpore README](https://github.com/imtracehi/openspore#readme) — requisitos y política declarada de lectura de archivos de una instalación legal del juego original.

## 10. Estado de esta entrega

**Completado:** procedencia exacta demostrada para muestras OpenSpore, Thrive, I, Voyager y matterda; relación de licencias y excepciones; identificación de mezcla de lenguajes y subproyectos; detección de rutas C# heredadas que no coinciden con el nombre de carpeta local; registro de la brecha del aviso de Thrive.

**Pendiente:** atribución exhaustiva de cada subdirectorio/archivo bajo `src/`; localizar y conservar la licencia upstream de Zylann Voxel; auditar todos los archivos de `third_party/` y `thirdparty/`; resolver avisos documentales si alguna familia externa se mantiene en un paquete redistribuible.

No se modificaron código, proyecto, submódulos, licencias ni carpetas aisladas. Este documento es un mapa de procedencia para la auditoría, no una autorización de reutilización ni un cambio al juego.
