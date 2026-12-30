# INV-VD-01 — Reconstrucción de procedencia y estado del addon Voxel Destruction

> Fecha: 2026-12-30
> Fuente upstream: `Terabase-Studios/Godot-Voxel-Destruction`
> Commit comparado: `f6b79595bd85e54ae3f2f05f9b206995db07a599`
> Rama documental: `auditoria/inventario-integracion-recursos-2026-12-29`
> Alcance: comparación de árbol Git y lectura de README, licencias, configuración y código principal. No se reconstruyó ni activó el plugin.

## 1. Identificación de la fuente original

La búsqueda de código encontró la fuente exacta de `voxel_destruction.gd` y `vo_utils.gd` en:

- Repositorio: https://github.com/Terabase-Studios/Godot-Voxel-Destruction
- Licencia: MIT, copyright Terabase Studios (2025).
- Configuración upstream: plugin `Voxel Destruction`, versión `1.3.0-alpha1`.
- README: sistema de destrucción voxel para Godot 4, importación de archivos MagicaVoxel `.vox`, MultiMeshInstance3D, varios modos de escombros, seguimiento de daño/salud, monitores y multithreading.
- El README advierte que hay una reescritura completa en curso. Por tanto, la rama revisada no debe tratarse como una API estable ni como la versión definitiva.

## 2. Comparación de archivos: resultado muy relevante

En el commit upstream se contaron 133 blobs bajo `addons/VoxelDestruction/`.

Al comparar las rutas relativas sin distinguir mayúsculas/minúsculas con los archivos bajo `juego/`:
- **133/133** archivos tienen una correspondencia en el repositorio Ecos.
- **131/133** tienen el mismo SHA de blob Git.
- Los dos que difieren son `icon.png` y `icon.png.import`; no se presume que sea una modificación funcional.
- No se encontró un archivo de contenido faltante en el conjunto comparado.

La aparente falta del addon es principalmente una **dispersión/alteración de estructura y rutas**: los archivos fueron colocados en varias carpetas de `juego/` en vez de conservar la raíz `addons/VoxelDestruction/` del proyecto original. Ejemplos:
- `voxel_destruction.gd` está en la raíz `juego/`, no en `juego/addons/VoxelDestruction/`.
- `Nodes/`, `Utilities/`, `Rust/`, `User/` y `VD Extra Resources/` están distribuidos como carpetas hermanas en la raíz de `juego/`.
- Los recursos originales `Resources/` corresponden a `juego/resources/` (cambio de mayúsculas/minúsculas).

Esta diferencia importa porque el plugin usa rutas relativas y absolutas como `res://addons/VoxelDestruction/Utilities/progress_window.tscn`. Tener los bytes en otro lugar no satisface esas rutas.

## 3. Por qué no está listo para activarse

### 3.1 El addon no está en la ruta esperada

El árbol no contiene `juego/addons/VoxelDestruction/`. El script raíz `juego/voxel_destruction.gd` referencia:
- `res://addons/VoxelDestruction/Utilities/progress_window.tscn`
- `Nodes/voxel_object.gd`, `Nodes/voxel_damager.gd`, `Nodes/voxel_marker.gd`
- `Rust/voxel_native` y utilidades del addon.

Con la estructura actual, no se puede dar por resuelto que Godot encuentre esos recursos.

### 3.2 Los recursos están aislados

`juego/resources/.gdignore` declara que los recursos de módulos voxel/I Voyager y herramientas externas no se encontraron referenciados por el flujo jugable y deben conservarse aislados, sin registrar addons ni importar recursos al runtime.

`juego/VD Extra Resources/.gdignore` también declara que ese material es documental/de demostración externo, no parte del runtime activo.

Esto es una barrera intencional que debe respetarse mientras se prepara una copia/laboratorio separado.

### 3.3 El plugin no está habilitado en el proyecto

La configuración `juego/project.godot` revisada define los autoloads Cargador, DetectorEntrada y ConsolaAdmin, pero no registra Voxel Destruction como plugin habilitado. Por ello, no hay evidencia de que el plugin se cargue durante el arranque actual. El archivo `voxel_destruction.gd` aislado no implica que esté activo.

### 3.4 Extensión Rust

El proyecto upstream incluye `Rust/voxel_native`, Cargo.toml con Rust edition 2024 y dependencia `godot 0.5.4` con `api-4-7`. El README de Rust describe compilación con Cargo y configuración de una GDExtension. No hay una prueba de binarios nativos listos para todas las plataformas objetivo de Ecos.

La opción Rust está marcada como experimental en los ajustes del addon. No se debe activar como requisito del juego ni asumir que un binario para Windows funcionará en Android/consolas.

## 4. Riesgos de rendimiento y diseño para Ecos

El README y el propio código ofrecen modos de escombros:
- Multimesh: menor coste y sin colisión física individual.
- Rigid bodies: más realismo físico, pero el README advierte de una caída considerable de rendimiento.
- El README recomienda Jolt para el modo de escombros rígidos y advierte de problemas de actualización de áreas de colisión.

Para el objetivo de hardware modesto de Ecos:
1. Priorizar MultiMesh y pooling.
2. Limitar la cantidad de fragmentos y su tiempo de vida.
3. Usar colisión simplificada o solo para fragmentos relevantes.
4. Mantener rigid bodies como opción de calidad alta, no como comportamiento base.
5. Perfilar CPU, memoria, física y GPU en Compatibility antes de aceptar el sistema.

Además, la destrucción de objetos voxel no equivale por sí sola a destrucción de terreno planetario infinito ni a colisiones cósmicas. Se debe integrar por dominio: objetos construidos/rocas destructibles primero; terreno procedural después, si su arquitectura lo permite.

## 5. Decisión provisional

**No volver a descargar ni copiar el addon completo a ciegas.** La mayor parte del contenido ya está dentro de Ecos, pero con estructura no ejecutable y recursos aislados.

La ruta segura es:
1. Mantener intactas las copias actuales.
2. Crear una rama/laboratorio que reconstruya la estructura upstream sin habilitar el plugin.
3. Reubicar/copiar primero solo archivos de texto y escenas imprescindibles; mantener los originales como evidencia hasta comparar.
4. Restaurar la ruta de recursos con casing correcto y revisar referencias internas.
5. Mantener fuera del runtime los demos y recursos de usuario.
6. Verificar que el plugin importa en Godot 4.7.2 Compatibility y que las pruebas básicas pasan.
7. Probar una escena aislada de objeto voxel y daño con escombros MultiMesh.
8. Solo entonces decidir si se integra como herramienta de construcción/minería/destrucción de objetos, y cómo se conecta con el terreno de Ecos.

## 6. Licencia y atribución

La fuente upstream publica licencia MIT, copyright Terabase Studios (2025). Si se conserva o adapta código:
- mantener la licencia y aviso de copyright en el material distribuido;
- registrar los cambios en archivos modificados;
- mantener trazabilidad al repositorio/commit upstream;
- revisar por separado cualquier dependencia o asset que no pertenezca al addon MIT.

El hecho de que el código esté ya copiado dentro de Ecos no elimina la obligación de preservar la atribución ni demuestra que todas las modificaciones previas estén documentadas.

## 7. Scripts de la familia revisados en esta tanda

| Archivo | Observación |
|---|---|
| `voxel_destruction.gd` | Plugin de editor; necesita estructura de addon y escenas auxiliares. |
| `voxel_server.gd` | Singleton de métricas, pools y coordinación de voxel; depende de recursos de destrucción. |
| `vox_importer.gd` | Importador EditorImportPlugin de MagicaVoxel `.vox`. |
| `voxel_debug_info.gd` | Herramientas de depuración de `SolarSystem`, colisiones y octree; no es lógica de jugador. |
| `Utilities/frame_clock.gd` | Reloj simple para registrar comienzo de frames de proceso/física; útil solo si hay consumidor claro. |
| `waypoints/waypoint.gd` / `waypoint_hud.gd` | Marcadores HUD vinculados a `SolarSystem` y textura de demo; no son waypoint genérico autónomo de Ecos. |
| `double_clip/double_clip_host.gd` | Renderiza dos SubViewports para cubrir rangos de cámara; espera `DDD` y requiere dos cámaras/escenas coordinadas. |
| `util/util.gd` | Utilidades matemáticas/árbol/formato; contiene mensaje de error poco profesional y límites de formato numérico; comparar con `static_utils` antes de reutilizar. |

## 8. Estado

- Procedencia upstream identificada: sí.
- Licencia del addon principal comprobada: MIT.
- Correspondencia de contenido: 133/133 rutas equivalentes sin distinguir casing; 131 hashes idénticos.
- Estructura de addon recuperada: no.
- Plugin habilitado: no.
- Compatibilidad Godot 4.7.2 probada: no.
- Rendimiento Compatibility probado: no.
- Cambios de runtime o recursos: ninguno.
