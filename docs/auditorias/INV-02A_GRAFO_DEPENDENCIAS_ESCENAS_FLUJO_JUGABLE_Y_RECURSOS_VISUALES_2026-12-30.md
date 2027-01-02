# INV-02A — Grafo de dependencias de escenas, flujo jugable y recursos visuales

> Fecha de revisión: 2026-12-30  
> Rama documental: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (abierta, draft; no fusionada)  
> Commit de referencia examinado: `703a493da9a23b6d93ff7ee5f76997a82071ecbb`  
> Base comparada: `main` en `a09e6102446679c040c282407b2ab6171a47163c`  
> Método: lectura estática de escenas, scripts y configuración obtenidos de GitHub. No se ejecutó Godot ni se realizó una prueba de escucha.

## 1. Propósito y límites

Esta pasada sigue la ruta de arranque real desde `project.godot` hasta la primera etapa jugable. El objetivo es dejar de inferir el uso de un recurso por su carpeta o extensión y vincularlo con un consumidor concreto.

La clasificación distingue:
- **Flujo jugable registrado:** referencias que aparecen en la cadena de escenas que el proyecto declara como inicio y en la tabla `Etapas`.
- **Herramienta de desarrollo:** acceso explícito desde un menú de depuración o laboratorio.
- **Módulo fuera del flujo registrado:** escena o script existente cuya ruta no aparece en la tabla de etapas actual. No se considera huérfano ni se propone eliminarlo.
- **No verificado:** relación que necesita una búsqueda más amplia, una prueba en Godot o inspección binaria.

El análisis es estático. No certifica que los shaders compilen en todos los dispositivos, que los materiales se vean como se espera, que las rutas estén correctamente importadas por Godot en una instalación limpia o que el rendimiento cumpla el objetivo de hardware mínimo.

## 2. Cadena de escenas confirmada

La configuración del proyecto declara `res://escenas/aviso.tscn` como escena principal y el renderizador Compatibility. Los tres autoloads declarados son `Cargador`, `DetectorEntrada` y `ConsolaAdmin`.

| Orden | Escena / componente | Enlace comprobado | Función |
|---:|---|---|---|
| 1 | `juego/project.godot` | `run/main_scene = res://escenas/aviso.tscn` | Punto de entrada del proyecto. |
| 2 | `escenas/aviso.tscn` → `scripts/vista/aviso.gd` | Escena con un único script externo. | Presentación del estudio y avisos. |
| 3 | `Cargador` → `escenas/carga.tscn` → `scripts/vista/carga.gd` | `aviso.gd` llama `Cargador.ir_a("res://escenas/menu.tscn", true, "arranque")`; el cargador usa la pantalla de carga y esta abre el destino cuando `ResourceLoader` termina. | Carga inicial y transición al menú. |
| 4 | `escenas/menu.tscn` → `scripts/vista/menu.gd` | El menú se crea por código. | Continuar, nueva partida, partidas, opciones y herramientas de depuración. |
| 5 | `Partida.nueva()` | Asigna semilla, establece `etapa = Etapas.inicial()` y guarda. | Crea una partida nueva. |
| 6 | `escenas/inicio.tscn` → `scripts/vista/cinematica_inicio.gd` | `menu.gd` solicita esta escena tras crear la partida. | Cinemática de origen, galaxia, sistema, impactos, mundo y origen celular. |
| 7 | `Etapas.escena_de(Etapas.inicial())` | Tanto al terminar como al omitir la cinemática se consulta el registro de etapas. | Evita que la cinemática elija por su cuenta una escena de juego. |
| 8 | `escenas/origen.tscn` → `scripts/etapas/celula/escena_celula.gd` | La fila jugable actual de `Etapas.LISTA` apunta a esta escena. | Primera etapa jugable: Protocélula. |

La pantalla de carga inicial no es la escena que decide el contenido jugable: recibe un destino. Para el arranque, ese destino es el menú; para una nueva partida, el menú crea la partida y solicita después la cinemática.

### 2.1 Registro de etapas y discrepancia que debe conservarse visible

`juego/scripts/nucleo/etapas.gd` declara seis etapas, pero solo una está marcada como `jugable`:

| ID | Estado actual | Escena registrada |
|---|---|---|
| `protocelula` | jugable | `res://escenas/origen.tscn` |
| `procariota` | planeada | sin escena |
| `eucariota` | planeada | sin escena |
| `colonia` | planeada | sin escena |
| `animal` | planeada | sin escena |
| `criatura` | planeada | sin escena |

Por eso, el comienzo oficial de una partida nueva desemboca en la escena de Protocélula, no en el módulo de superficie.

Existe además `juego/escenas/juego.tscn`, que enlaza con `scripts/etapas/superficie/mundo_jugable.gd`. Esta escena no está registrada como etapa jugable en `Etapas.LISTA` y no es el destino de la ruta inicial inspeccionada. Se clasifica como **módulo de superficie fuera del flujo de etapas registrado**, pendiente de reconciliar con la planificación histórica y las entradas correspondientes. No se la etiqueta como recurso sobrante.

## 3. Qué recursos visuales consume la ruta jugable actual

### 3.1 Interfaz artesanal: texturas generadas en tiempo de ejecución

`scripts/ui/tema_artesanal.gd` declara expresamente que no carga recursos externos. Genera imágenes RGBA8 de 96 × 96 píxeles y las conserva en caché:
- papel;
- papel claro;
- cartón;
- madera.

La generación utiliza una semilla fija para cada material, variación de color, fibras y, cuando corresponde, veta horizontal o borde irregular. El código crea la textura una vez al solicitarla y devuelve la misma referencia cacheada después. No hay un archivo PNG/WebP externo asociado a estas cuatro superficies.

La pantalla de carga y las láminas de carga consumen las texturas de papel y madera. Otros paneles pueden solicitar las variantes de papel claro o cartón mediante el mismo helper. Esto constituye una base técnica ya alineada con el lenguaje artesanal que se busca; no debe confundirse con una biblioteca PBR fotográfica.

### 3.2 HUD y fuente

`scripts/ui/tema_hud.gd` genera también algunos gráficos pequeños con `Image.create`:
- textura de pomo de control: 24 × 24 píxeles;
- brillo radial: tamaño configurable, 64 píxeles por defecto.

El recurso externo identificado por esta pasada es la fuente `res://fuentes/DejaVuSans-Bold.ttf`. El directorio incluye `LICENCIA.txt`, que identifica DejaVu Sans Bold y enlaza su licencia. La fuente está presente como blob normal de Git, no como puntero LFS.

La ruta de inicio utiliza `TemaHud` en avisos, pantalla de carga, menú, cinemática y etapa celular. Es por tanto una dependencia transversal de interfaz; un cambio futuro de fuente debe probarse en todas esas pantallas y resoluciones, no solo en el menú.

### 3.3 Menú

`scripts/vista/menu.gd` construye por código la criatura decorativa, partículas, materiales y controles. El sombreado del logotipo se define como código de shader dentro del script y el brillo utiliza la textura generada por `TemaHud`. En la lectura de esta ruta no apareció una dependencia de modelos o texturas de `assets/models` o `assets/concept_art` para el menú.

El script también contiene una salvaguarda expresa para Compatibility: la criatura decorativa evita una configuración de `MultiMesh` con textura float porque algunos dispositivos móviles no la soportan. Esto es una decisión de implementación ya presente, no una prueba de rendimiento en el equipo mínimo.

### 3.4 Cinemática de apertura

`scripts/vista/cinematica_inicio.gd` genera cuerpos, órbitas, partículas, materiales y varios shaders desde el propio GDScript. El shader se construye en código; no se ha identificado una textura o modelo externo requerido por esta cinemática en las referencias examinadas.

Su recurso multimedia externo confirmado es `res://audio/tema_cinematica.ogg`, reproducido por un reproductor que pertenece a la escena y se libera al salir. La cinemática captura el encuadre final y lo entrega temporalmente a la escena celular; el estado visual de transición no se serializa como guardado permanente.

### 3.5 Primera etapa: Protocélula

`scripts/etapas/celula/escena_celula.gd` construye por código el entorno, la nieve marina, las moléculas, los microbios, la onda y buena parte del HUD. Sus dependencias visuales principales son clases del propio proyecto:
- `DecoradoMicro`: geometría y materiales generados por código para el hábitat;
- `Criatura`: malla corporal deformada por código, sin shader propio según el encabezado del script;
- `TemaHud` y `TemaArtesanal`: presentación e interfaz.

No se identificó en los segmentos examinados una carga de modelos o texturas de la biblioteca de arte para esta etapa. El aspecto celular que se ejecuta ahora es fundamentalmente procedural, con materiales `StandardMaterial3D` y un shader espacial construido en el script. La compatibilidad y el resultado visual deben comprobarse en Godot real.

### 3.6 Audio vinculado al trayecto

La ruta principal conecta:
- `aviso.gd`: efecto `pulso`, definido como receta;
- menú y pantalla de carga: música `ambiente_origen`;
- cinemática: archivo `tema_cinematica.ogg`;
- Protocélula: ambiente generado según el tipo de hábitat y música `ambiente_origen`.

El catálogo `datos/sonidos.json` declara expresamente que las recetas son un primer borrador pendiente de oído humano. Por tanto, la presencia de las recetas y su análisis técnico no significa que el audio esté aprobado por escucha. Debe conservarse el criterio del proyecto: evitar sonidos de interfaz repetitivos o molestos y buscar un paisaje orgánico, sutil y coherente con cada hábitat.

## 4. Bibliotecas visuales fuera de la ruta principal

### 4.1 PBR de arquitectura — herramienta de desarrollo

La ruta estática desde el menú es:

`menú (solo botón de laboratorios en build de depuración)` → `planeta_lab.tscn` → botón **Materiales** → `laboratorio_materiales.tscn` → `BibliotecaMaterialesArquitectura.crear_material()`.

El laboratorio PBR crea su propia escena de muestra y carga una familia de mapas a la vez. La biblioteca declara cinco materiales de arquitectura: mampostería, hormigón envejecido, revoque cálido, revoque erosionado y pavimento mineral. Cada familia dispone de mapas Diffuse, OpenGL Normal y ARM a 1K: 15 mapas WebP en total.

Los niveles de calidad están previstos como:
- baja: albedo;
- media: albedo + normal;
- alta: albedo + normal + ARM/ORM.

Los créditos y el README locales atribuyen estos mapas a Poly Haven y CC0. La disponibilidad física se confirma para los 15 WebP por sus blobs Git y tamaños normales; no son punteros LFS.

**Clasificación:** biblioteca real y reutilizable, accesible desde herramientas de desarrollo. No se encontró conexión con la ruta jugable de Protocélula ni con los materiales de la cinemática. Su uso declarado es construcción, refugios, caminos, plataformas, ruinas y arquitectura; no se debe convertir en textura universal del terreno ni sustituir con ella el lenguaje de plastilina, papel, cartón o madera.

### 4.2 Blue Marble — referencia terrestre del laboratorio planetario

`planeta_lab.gd` incluye una ficha de referencia terrestre cuyo campo `textura_superficie` apunta a `res://recursos_planetarios/blue_marble_nasa.webp`. `planeta_proc.gd` carga esa ruta como `Texture2D` y la asigna al albedo cuando se proporciona el campo.

El README de `recursos_planetarios` aclara que la textura solo se carga cuando los datos del planeta incluyen `textura_superficie`; la generación procedural sigue siendo el valor por defecto y el fallback. Los créditos locales atribuyen Blue Marble Next Generation a NASA Visible Earth / NASA Earth Observatory y mantienen el reconocimiento de fuente.

**Clasificación:** recurso activo en la referencia terrestre del laboratorio, no evidencia de que todos los planetas ni la primera etapa jugable dependan de una textura terrestre.

## 5. Módulo de superficie pendiente de reconciliación

`escenas/juego.tscn` enlaza a `scripts/etapas/superficie/mundo_jugable.gd`. Este script contiene referencias explícitas a `audio/eco_recogido.ogg` y `audio/baliza_eco.ogg`, además de geometría y materiales creados por código.

Como el mapa de etapas solo registra Protocélula como jugable y el trayecto de la cinemática resuelve su destino mediante `Etapas`, no se debe mezclar automáticamente esta escena con la ruta de inicio. El trabajo pendiente es determinar su relación con entradas anteriores, si existe una transición prevista desde la etapa celular y qué sistemas de superficie pueden recuperarse para etapas futuras.

La escena no se elimina ni se considera duplicada. Se conserva como módulo que requiere una decisión documental antes de cualquier integración.

## 6. Evidencias de archivos y hashes examinados

Los SHA siguientes son hashes Git del contenido textual, no hashes de los recursos binarios que esos scripts puedan cargar.

| Archivo | SHA Git (abreviado) |
|---|---|
| `juego/project.godot` | `7c0311188308` |
| `juego/escenas/aviso.tscn` | `e12f89830363` |
| `juego/scripts/vista/aviso.gd` | `7bf825e4d14b` |
| `juego/scripts/nucleo/cargador.gd` | `5ab23fb52c2f` |
| `juego/escenas/carga.tscn` | `9065d5538260` |
| `juego/scripts/vista/carga.gd` | `9c6e26a8bed3` |
| `juego/escenas/menu.tscn` | `f6f7c5d3852f` |
| `juego/scripts/vista/menu.gd` | `41efebed6998` |
| `juego/scripts/nucleo/partida.gd` | `ce64ff7c8c28` |
| `juego/scripts/nucleo/etapas.gd` | `d9430d4c429e` |
| `juego/escenas/inicio.tscn` | `7adbf016baab` |
| `juego/scripts/vista/cinematica_inicio.gd` | `aac09ca7b6c3` |
| `juego/escenas/origen.tscn` | `052fc9fe222d` |
| `juego/scripts/etapas/celula/escena_celula.gd` | `8034fd407d62` |
| `juego/scripts/ui/tema_artesanal.gd` | `758ac5996de4` |
| `juego/scripts/ui/tema_hud.gd` | `4152f92a7e42` |
| `juego/scripts/vista/carga_lamina.gd` | `7df6de5d189c` |
| `juego/scripts/etapas/celula/decorado_micro.gd` | `7cb7a9c0f74c` |
| `juego/scripts/etapas/celula/criatura.gd` | `dada62086d6e` |
| `juego/scripts/vista/planeta_lab.gd` | `a1b0152736be` |
| `juego/scripts/vista/laboratorio_materiales.gd` | `7cdcf87ae8a7` |
| `juego/scripts/materiales/biblioteca_materiales_arquitectura.gd` | `be14adbbc7ee` |
| `juego/scripts/planeta/planeta_proc.gd` | `acbc6747dfdd` |
| `juego/datos/sonidos.json` | `6f560d91c526` |

## 7. Decisiones y salvaguardas

1. Conservar la generación procedural artesanal de papel, cartón y madera: ya está conectada a pantallas activas y no necesita importar texturas externas para funcionar.
2. Conservar la biblioteca PBR Poly Haven en su papel de laboratorio y posible recurso de construcción; su presencia no autoriza aplicarla a todo el mundo.
3. Conservar Blue Marble como referencia terrestre explícita, manteniendo su crédito y el fallback procedural.
4. No incorporar aún `juego.tscn` a la tabla `Etapas` ni alterar su código: primero reconciliar el módulo de superficie con la progresión histórica y el diseño de etapas.
5. No activar addons, directorios ignorados, paquetes de modelos ni shaders heredados a partir de esta lectura.
6. No modificar runtime, guardados, escenas ni recursos de `main`. Esta entrega solo documenta relaciones estáticas en la rama de auditoría.

## 8. Pendientes verificables

- Ejecutar importación limpia y pruebas de arranque con Godot 4.7.2 Compatibility.
- Probar menú, carga, cinemática y Protocélula a 1280×720 y en resoluciones pequeñas.
- Verificar shaders y consumo de memoria/FPS en el hardware de referencia; la lectura de código no sustituye esas pruebas.
- Audicionar muestras de música, efectos y ambientes; el propio catálogo indica que falta aprobación humana.
- Rastrear consumidores completos de `TemaArtesanal`, `TemaHud`, recursos planetarios y PBR mediante búsqueda global del árbol, además de inspeccionar los materiales antiguos aislados.
- Reconciliar formalmente `juego.tscn` y `mundo_jugable.gd` con las entradas de desarrollo y el plan de evolución.
- Continuar INV-04/INV-03 con modelos y concept art seleccionados: confirmar disponibilidad de objetos LFS, formatos, dimensiones/geometría, procedencia, licencia y destino. No inferir calidad a partir del puntero Git LFS.

## 9. Estado de esta entrega

**Completado:** grafo estático del arranque y primera etapa; relación de sus dependencias visuales explícitas; distinción entre materiales procedurales, recursos externos de la ruta principal y bibliotecas de laboratorio.

**No completado:** validación en runtime, revisión visual de todos los binarios, auditoría integral de modelos/concept art, prueba de compatibilidad en hardware mínimo y reconciliación funcional de la escena de superficie.

Esta entrega amplía el inventario, no declara finalizada la auditoría general ni autoriza desarrollo de integración.
