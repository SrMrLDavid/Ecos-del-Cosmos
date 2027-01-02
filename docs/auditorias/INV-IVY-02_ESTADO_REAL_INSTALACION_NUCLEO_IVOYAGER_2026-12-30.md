# INV-IVY-02 — Estado real de instalación del núcleo I, Voyager dentro de Ecos

> Fecha: 2026-12-30
> Upstream: `ivoyager/ivoyager_core`, rama `master`
> Ecos: `juego/`, commit comparado `80eebb12042532b419054a2c8db102fefce50720`
> Alcance: comparación de rutas y SHA de blobs, configuración de proyecto y rutas de plugin. Sin ejecutar Godot.

## 1. Corrección y precisión de la comparación

La primera comparación de upstream contó coincidencias de rutas. La comparación adicional de SHA revela:

- 588 blobs en el árbol oficial de `ivoyager_core`.
- 585/588 tienen una ruta relativa correspondiente dentro de `juego/`.
- **579/588 son idénticos por SHA de blob.**
- 6 rutas tienen contenido distinto.
- 3 rutas de plantillas de incidencias no aparecen en Ecos.

Las seis diferencias son:
1. `.gitattributes` — configuración de atributos del proyecto Ecos.
2. `.github/FUNDING.yml` — configuración del proyecto Ecos.
3. `.github/ISSUE_TEMPLATE/bug_report.md` — plantilla propia de Ecos.
4. `.gitignore` — configuración de ignore del proyecto Ecos.
5. `README.md` — README del proyecto Ecos.
6. `plugin.cfg` — el archivo actual contiene el descriptor de **Voxel Destruction** (Terabase Studios), mientras que upstream lo usa para el plugin **I, Voyager - Core** (Charlie Whitfield, v0.2.3).

Las primeras cinco diferencias son esperables al coexistir varios proyectos en un mismo árbol y no deben reemplazarse por los originales. La sexta es una colisión crítica de nombres: un único `plugin.cfg` en la raíz no puede describir ambos addons.

## 2. El núcleo está presente como código, pero no instalado como plugin

La estructura de I, Voyager espera que el núcleo esté en:

`res://addons/ivoyager_core/`

Su descriptor upstream declara:
- nombre: I, Voyager - Core;
- versión: 0.2.3;
- script: `editor/editor_plugin.gd`.

El archivo `juego/ivoyager_core.cfg` que sí está presente confirma rutas relativas al editor del addon y define autoloads, shader globals, clases de inicialización y un paquete de assets.

Pero en Ecos:
- no existe `juego/addons/ivoyager_core/`;
- los archivos del core están distribuidos en la raíz `juego/` y subcarpetas como `editor/`, `program/`, `tree/`, `singletons/`, etc.;
- `juego/addons/.gdignore` aísla la carpeta completa de addons;
- `juego/plugin.cfg` corresponde a Voxel Destruction, no a I, Voyager;
- `juego/project.godot` no contiene una sección de plugins habilitados ni registra autoloads IV*; solo registra Cargador, DetectorEntrada y ConsolaAdmin.

**Conclusión:** el código de I, Voyager está mayoritariamente conservado, pero no hay evidencia de que esté instalado/cargado como plugin dentro del proyecto actual. No debemos describirlo como funcionalmente integrado solo porque sus scripts estén presentes.

## 3. Dependencia de assets

`juego/ivoyager_core.cfg` solicita el bundle:
- nombre: `ivoyager_assets`;
- versión: `v0.2.1`;
- origen: release oficial de `ivoyager/asset_downloads`;
- tamaño configurado: 396 MiB.

El README oficial indica que el plugin gestiona descarga/actualización de los assets y que estos no se guardan todos en el repositorio de Planetarium/Core. Sin instalar el bundle correcto, el core puede carecer de mapas, mallas, shaders/recursos auxiliares y datos que sus scripts esperan.

No descargar el paquete completo automáticamente: es grande para el objetivo de Ecos. Primero se deben identificar los assets concretos que el juego aprovecharía y su licencia individual.

## 4. Qué significa para la integración

No hace falta reescribir los 579 archivos idénticos ni volver a copiarlos. Hay que reconstruir una instalación aislada y controlada:

1. Conservar los archivos actuales como referencia histórica.
2. Crear una carpeta de laboratorio que restituya `addons/ivoyager_core/` sin tocar los originales.
3. Recuperar su propio `plugin.cfg` dentro de esa carpeta; dejar el descriptor Voxel Destruction en su addon correspondiente.
4. Reconstruir también los plugins complementarios solo cuando sean necesarios: Tables, Units, Save.
5. Resolver assets por selección y licencia, no con descarga indiscriminada de 396 MiB.
6. Probar importación/arranque del core en un proyecto de laboratorio Godot 4.7.2 Compatibility.
7. Medir memoria, tiempo de importación, shaders y FPS en hardware modesto.
8. Si el coste o arquitectura no encaja, adaptar módulos puntuales o reescribir equivalentes ligeros, conservando atribución y trazabilidad Apache-2.0.

## 5. Sistemas de Ecos que deben mantenerse independientes

I, Voyager no sustituye:
- generación procedural de galaxias/sistemas/planetas para un universo compartido;
- colisiones y fragmentación cósmica;
- simulación biológica y evolución;
- terreno y superficies destructibles;
- ecología, supervivencia, industria y construcción;
- guardado completo de partida y progresión.

El código astronómico puede complementar la navegación, datos, escalas, órbitas y visualización. La física de colisión y el gameplay requieren diseño propio.

## 6. Estado

- Comparación de rutas y SHA: completada para el árbol del core.
- Diferencias de raíz y colisión de `plugin.cfg`: identificadas.
- Instalación como plugin: no realizada.
- Assets v0.2.1: no descargados.
- Compatibility/performance: no probado.
- Runtime y proyecto principal: sin cambios.
- Ninguna PR fusionada.
