# INV-04A — Verificación estática de rutas de recursos del flujo inicial

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (abierta, draft; sin fusionar)  
> Método: lectura de 30 archivos de configuración, escenas y scripts de la ruta de inicio/Protocélula; extracción de referencias literales `res://` y contraste con el árbol Git de la rama. No se ejecutó Godot, el importador, ni una exportación del juego.

## 1. Resultado

En la muestra de 30 archivos examinados se encontraron 28 rutas únicas relevantes (incluyendo una ruta de carpeta y tres traducciones generadas). **No se encontró una referencia literal a un archivo fuente ausente** en las escenas y scripts revisados, una vez distinguidos los recursos que Godot genera durante la importación.

Esto es un resultado favorable de una verificación estática acotada, no una certificación completa del proyecto. No detecta automáticamente rutas construidas por concatenación, nombres recibidos de JSON, UID inválidos, dependencias de recursos importados, errores de parser, shaders que no compilan o fallos de runtime.

## 2. Alcance de lectura

Se leyeron 30 archivos del trayecto principal y sus auxiliares:

- configuración `project.godot`;
- escenas `aviso.tscn`, `carga.tscn`, `menu.tscn`, `inicio.tscn`, `origen.tscn`;
- scripts de aviso, carga, menú y cinemática;
- autoloads `cargador.gd`, `detector_entrada.gd`, `consola_admin.gd`;
- núcleo `etapas.gd`, `partida.gd`, `ajustes.gd`, `sonido.gd`, `sintesis.gd`, `datos.gd`, `eventos.gd`, `registro.gd`;
- interfaz `tema_artesanal.gd`, `tema_hud.gd`, `carga_lamina.gd`;
- Protocélula `escena_celula.gd`, `decorado_micro.gd`, `criatura.gd`, `sim_celula.gd`, `microbios.gd`;
- laboratorio de planeta `planeta_lab.gd`.

La verificación de rutas extrae cadenas literales que contienen `res://` y las compara con las rutas del árbol. Las rutas dinámicas se anotan por separado.

## 3. Referencias encontradas

### 3.1 Configuración del proyecto

| Referencia de `project.godot` | Estado en el árbol / importador | Resultado |
|---|---|---|
| `res://escenas/aviso.tscn` | Existe | Correcta. |
| `res://icon.svg` | Existe | Correcta. |
| `res://default_bus_layout.tres` | Existe | Correcta. |
| `res://scripts/nucleo/cargador.gd` | Existe | Correcta. |
| `res://scripts/nucleo/detector_entrada.gd` | Existe | Correcta. |
| `res://scripts/nucleo/consola_admin.gd` | Existe | Correcta. |
| `res://localizacion/ecos_del_cosmos.es.translation` | Recurso generado por importación del CSV | No es un archivo fuente ausente. |
| `res://localizacion/ecos_del_cosmos.en.translation` | Recurso generado por importación del CSV | No es un archivo fuente ausente. |
| `res://localizacion/ecos_del_cosmos.zh_CN.translation` | Recurso generado por importación del CSV | No es un archivo fuente ausente. |

### 3.2 Escenas y scripts del arranque

| Referencia | Consumidor | Estado |
|---|---|---|
| `res://scripts/vista/aviso.gd` | `escenas/aviso.tscn` | Existe. |
| `res://scripts/vista/menu.gd` | `escenas/menu.tscn` | Existe. |
| `res://scripts/vista/carga.gd` | `escenas/carga.tscn` | Existe. |
| `res://scripts/vista/cinematica_inicio.gd` | `escenas/inicio.tscn` | Existe. |
| `res://scripts/etapas/celula/escena_celula.gd` | `escenas/origen.tscn` | Existe. |
| `res://escenas/menu.tscn` | Aviso, cargador y menú | Existe. |
| `res://escenas/carga.tscn` | `Cargador` | Existe. |
| `res://scripts/vista/carga_lamina.gd` | `carga.gd` | Existe. |
| `res://escenas/inicio.tscn` | Menú de nueva partida | Existe. |
| `res://audio/tema_cinematica.ogg` | Cinemática de inicio | Existe. |
| `res://escenas/origen.tscn` | Tabla `Etapas` | Existe. |
| `res://fuentes/DejaVuSans-Bold.ttf` | `TemaHud` | Existe. |
| `res://escenas/planeta_lab.tscn` | Menú de laboratorio en build de depuración | Existe. |
| `res://escenas/lab_rendimiento.tscn` | Menú de laboratorio en build de depuración | Existe. |

### 3.3 Protocélula, datos y laboratorio

| Referencia | Estado / interpretación |
|---|---|
| `res://datos/` | Es la carpeta raíz dinámica de catálogos, no una referencia a un archivo. La carpeta existe y contiene los JSON descritos en §5. |
| `res://recursos_planetarios/blue_marble_nasa.webp` | Existe; se carga condicionalmente en la referencia terrestre del laboratorio. |
| `res://escenas/laboratorio_materiales.tscn` | Existe; destino de la herramienta de materiales desde el laboratorio planetario. |
| `res://escenas/menu.tscn` | Existe; usado como retorno desde el laboratorio. |

No se encontró una referencia literal rota dentro de los scripts de criatura, simulación de Protocélula, microbios, sonido, síntesis, eventos, registro, HUD o decoración examinados.

## 4. Las traducciones: ausencia aparente, no archivo perdido

`project.godot` contiene tres rutas `.translation`, pero Git solo versiona `juego/localizacion/ecos_del_cosmos.csv`. Su encabezado es:

`keys,es,en,zh_CN`

Los códigos coinciden exactamente con los tres recursos registrados en la configuración. Godot documenta que trata CSV como traducción por defecto y que lo importa para generar uno o más recursos de traducción comprimidos por idioma; las rutas generadas se agregan a la lista de traducciones del proyecto. Por eso los `.translation` no necesitan existir como fuentes independientes versionadas junto al CSV.

Fuentes oficiales:
- [Godot 4.7 — Importing translations](https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/importing_translations.html).
- [Godot — Localization using spreadsheets](https://docs.godotengine.org/en/4.x/tutorials/i18n/localization_using_spreadsheets.html).

**Pendiente real:** abrir una copia limpia del proyecto en Godot y confirmar que el CSV se importa y genera los tres recursos de idioma sin errores. En esta rama no hay sidecar `ecos_del_cosmos.csv.import` versionado y no se ha ejecutado el importador. No se considera una ruta rota demostrada.

## 5. Catálogos dinámicos

`Datos.catalogo(nombre)` construye la ruta `res://datos/` + nombre + `.json`, por lo que el análisis de cadenas literales no puede resolver cada catálogo a partir del script. La carpeta tiene diez JSON versionados:

- `calidad.json`
- `controles.json`
- `escalas.json`
- `habitats.json`
- `locomocion.json`
- `microbios.json`
- `partes.json`
- `perfiles_hdri.json`
- `perfiles_planetarios_genesis.json`
- `sonidos.json`

Los catálogos de microbios y sonido existen, aunque el esquema genérico `Datos.ESQUEMAS` no incluye aún validadores específicos para ellos; esa necesidad ya está señalada en el inventario general. Su existencia no demuestra que todos los datos tengan coherencia semántica ni que la escena los consuma sin errores.

## 6. Lo que esta prueba sí y no confirma

**Confirma:**
- los archivos fuente de escenas, scripts, audio, fuente y materiales enlazados por las rutas literales enumeradas existen en el árbol;
- los tres idiomas registrados tienen un CSV fuente con columnas correspondientes;
- los catálogos JSON de la carpeta dinámica están presentes;
- las principales escenas del flujo no tienen una dependencia textual ausente entre las referencias revisadas.

**No confirma:**
- importación de CSV, OGG, fuente, WebP o escenas;
- resolución de todos los UIDs y recursos importados;
- rutas que se formen concatenando strings, leyendo JSON o creando recursos en tiempo de ejecución;
- parseo de GDScript, carga de escenas, compilación de shaders o ausencia de errores de ejecución;
- éxito al exportar el paquete final.

## 7. Siguiente prueba en Godot

Cuando se ejecute en un equipo con Godot 4.7.2, la verificación debe hacerse en una copia limpia de esta rama y en este orden:

1. Abrir `juego/project.godot` y esperar a que termine la importación inicial.
2. Confirmar que no aparecen errores al importar el CSV y que Español, English y 简体中文 están disponibles.
3. Ejecutar el proyecto desde el aviso y recorrer menú → nueva partida → cinemática → Protocélula.
4. Revisar el registro de errores y advertencias después de cada transición.
5. Abrir los laboratorios desde el menú de depuración por separado; no confundirlos con el flujo normal.
6. Exportar un paquete de prueba y verificar que el idioma, la fuente, música y recursos aparecen en el destino.

No se debe modificar ninguna ruta para “arreglar” las traducciones antes de observar el resultado de una importación limpia.

## 8. Evidencias de Git

SHA Git abreviados de archivos clave:

| Archivo | SHA abreviado |
|---|---|
| `juego/project.godot` | `7c0311188308` |
| `juego/localizacion/ecos_del_cosmos.csv` | `0a71ce4812c5` |
| `juego/scripts/nucleo/datos.gd` | `1edcb7f76749` |
| `juego/scripts/vista/menu.gd` | `41efebed6998` |
| `juego/scripts/vista/cinematica_inicio.gd` | `aac09ca7b6c3` |
| `juego/scripts/etapas/celula/escena_celula.gd` | `8034fd407d62` |
| `juego/scripts/etapas/celula/criatura.gd` | `dada62086d6e` |
| `juego/scripts/nucleo/sonido.gd` | `87fcf3714849` |
| `juego/scripts/nucleo/sintesis.gd` | `7e86a8a3c828` |

## 9. Estado de esta entrega

**Completado:** comprobación estática de rutas literales de una muestra de 30 archivos clave; contraste con el árbol; clasificación correcta de recursos de traducción generados y directorio dinámico de datos.

**Pendiente:** importación limpia en Godot 4.7.2, revisión de UID/imports, ejecución real de la ruta de arranque y exportación de prueba.

Resultado: no se ha demostrado una ruta rota en el flujo examinado. La verificación sigue siendo estática y parcial.
