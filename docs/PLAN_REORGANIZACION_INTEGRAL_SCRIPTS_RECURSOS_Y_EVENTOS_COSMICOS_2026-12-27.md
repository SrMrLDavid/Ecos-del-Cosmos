# Plan de reorganización integral, integración funcional y catálogo de eventos cósmicos

**Fecha:** 27-dic-2026  
**Base auditada:** `main` SHA `9ee909469525feaf53150fe66cbefb051f4145b1`  
**Estado:** nueva directriz expresa del PO; planificación y auditoría estructural iniciadas. No se han movido ni eliminado archivos de código en esta actualización.  
**Relación:** Entrada 010A.6.x / consolidación de 010A; las capacidades de etapas posteriores se documentan y preparan sin saltar la puerta de aceptación 010A.

## 1. Directriz del PO

El PO solicita que todos los scripts propios del juego queden organizados en una carpeta central de scripts, dividida en subcarpetas por responsabilidad. También solicita ordenar de forma equivalente los demás archivos del proyecto; localizar código, funciones o recursos duplicados; reutilizar implementaciones válidas entre sistemas; eliminar solo elementos demostrablemente inútiles; y garantizar que cada capacidad útil tenga un papel funcional dentro del juego.

Esta petición **no autoriza una limpieza destructiva ni una reducción del alcance**. La integración debe conservar y mejorar capacidades, no limitarse a mover archivos ni a borrar lo que hoy no tiene un consumidor inmediato.

El PO vuelve a exigir registro persistente en GitHub y conexión con Colmena/Trello de cada idea, investigación, aclaración, decisión, prueba, error y resultado relevante que comparta.

## 2. Línea base estructural comprobada

Árbol recursivo de `main` consultado en la fecha indicada:

- 13.508 archivos versionados en 14.378 entradas de árbol (el recuento de archivos se obtiene del árbol consultado; revisar de nuevo antes de cada lote).
- 626 archivos `.gd`.
- 1.709 archivos `.cs`.
- 395 archivos `.rs`.
- 599 escenas `.tscn`.
- 2.042 archivos `.uid`.
- 967 PNG, 132 WEBP, 69 JPG, 94 shaders `.gdshader`, 159 recursos `.tres` y 75 OGG.
- 13.357 archivos se encuentran bajo `juego/`.

La carpeta `juego/` contiene el proyecto activo `juego/project.godot`, pero también proyectos, demos, bibliotecas, addons, referencias, código nativo y herramientas independientes. Por ejemplo, el árbol contiene `juego/EquipoSinNombre/`, `juego/ThriveScriptsShared/`, `juego/godot-cpp/`, `juego/demo/`, `juego/VD Extra Resources/`, `juego/third_party/`, `juego/thirdparty/` y `juego/referencias_externas/`. Su presencia en el repositorio no significa que sean parte del runtime del juego.

Se encontraron scripts GDScript en la raíz de `juego/` (entre ellos `Main.gd`, `ColPol.gd`, `Quadrant.gd`, `binding.gd`, `collision_layers.gd`, `settings.gd`, `vox_importer.gd`, `voxel_destruction.gd`, `voxel_server.gd`) y en múltiples carpetas especializadas. El proyecto principal ya tiene una base de organización en `juego/scripts/` con subcarpetas como `nucleo/`, `etapas/`, `vista/`, `planeta/`, `ui/` y `ciencia/`, pero aún no concentra todos los scripts propios.

### Advertencia sobre nombres similares

El árbol contiene muchos nombres repetidos, por ejemplo `main.gd`, `camera.gd`, `project.godot`, `plugin.gd`, `README.md`, `LICENSE` y `CMakeLists.txt`. En bibliotecas C/C++, addons y proyectos independientes, los nombres repetidos suelen ser normales y no demuestran duplicación funcional. Tampoco basta con que dos scripts tengan el mismo nombre para concluir que Godot los confunde.

Los errores de apertura pueden proceder de `class_name` globales duplicados, autoloads repetidos, rutas `res://` inválidas, UID obsoletos, scripts que no coinciden con sus escenas, clases/recursos incompatibles, addons cargados indebidamente, scripts de proyectos externos dentro del escaneo o errores de parseo. Se requiere el log exacto de Godot y el grafo de dependencias para identificar la causa; no atribuir el cierre inesperado a nombres similares sin evidencia.

## 3. Arquitectura de destino propuesta

La estructura final debe separar el código propio del juego de las dependencias externas, demos y herramientas. Es una propuesta de destino que se refinará con el inventario; no es una orden de mover todo en un único lote.

```text
juego/
  project.godot
  scripts/                   # código propio GDScript del juego
    nucleo/
    aplicacion/
    etapas/
      origen/
      celular/
      superficie/
      criaturas/
      civilizacion/
      exploracion/
    cosmos/
      universo/
      galaxias/
      sistemas/
      cuerpos/
      catastrofes/
      colisiones/
      formacion/
    planeta/
      generacion/
      geologia/
      atmosfera/
      oceanos/
      biomas/
      materiales/
    biologia/
      celulas/
      genomas/
      evolucion/
      ecologia/
      comportamiento/
      reproduccion/
    jugador/
    camara/
    fisica/
    audio/
    ui/
    guardado/
    localizacion/
    herramientas/
    adaptadores/
  escenas/
    aviso/
    menus/
    cinematica/
    universo/
    planetas/
    celular/
    jugador/
    ui/
    pruebas/
  recursos/
    modelos/
    materiales/
    texturas/
    audio/
    animaciones/
    particulas/
    fuentes/
    iconos/
  datos/
    catalogos/
    eventos/
    planetas/
    biologia/
    audio/
    localizacion/
  shaders/
  addons/                    # plugins de terceros, con estructura/licencia propia
  codigo_nativo/             # extensiones propias C++/Rust, opcionales y aisladas
  pruebas/
    unitarias/
    integracion/
    escenas/
    regresion/
    rendimiento/
  herramientas/
  referencias_externas/      # solo estudio; no cargar en runtime
```

Reglas:
- Todos los scripts GDScript **propios** del juego se centralizarán bajo `juego/scripts/`; las subcarpetas se decidirán por función real, no por el nombre actual.
- No mover archivos internos de addons, motores, SDK, bibliotecas, proyectos externos ni demos de terceros a `scripts/`: deben conservar su jerarquía, licencias, archivos de build y rutas relativas.
- El código C# y Rust no se mezclará artificialmente con GDScript. Si pertenece a una biblioteca/proyecto externo, permanece aislado. Si se convierte en código nativo propio, va a `codigo_nativo/` con manifiesto, licencia, build opcional y fallback GDScript.
- Las escenas, datos, recursos y pruebas se separan por función y etapa, preservando IDs, UID, import settings y procedencia.
- No introducir rutas espejo, copias de scripts ni carpetas genéricas como `misc` o `old` sin un propósito y un índice.
- `project.godot`, autoloads, `class_name`, escenas iniciales, rutas de recursos, referencias `preload/load`, UID, archivos de importación, pruebas y workflows deben actualizarse en el mismo lote coherente.

## 4. Inventario y clasificación obligatorios antes de mover o borrar

Cada archivo o conjunto relacionado debe clasificarse como:

1. **Runtime propio activo:** participa en el juego; conservar y mejorar.
2. **Runtime propio sin conexión:** capacidad valiosa aún no conectada; asignar consumidor, etapa y criterio de aceptación.
3. **Prototipo propio recuperable:** conservar su función, extraer contratos/código útil y reemplazar la implementación cuando proceda.
4. **Recurso propio reutilizable:** textura, modelo, audio, material, shader, animación o dato que debe tener destino y catálogo.
5. **Addon/dependencia de terceros:** conservar estructura, licencia, versión y créditos; evaluar compatibilidad y carga.
6. **Referencia externa/demostración:** mantener aislada, no cargar en el proyecto principal; estudiar y adaptar conceptos.
7. **Duplicado exacto demostrado:** comparar hash/contenido, consumidores, licencias y metadatos; solo después proponer consolidación.
8. **Obsoleto sustituido:** demostrar reemplazo funcional, paridad de características, migración de datos y pruebas antes de retirar.
9. **Sin utilidad demostrable:** candidato a eliminación únicamente después de búsqueda completa de referencias, revisión de procedencia, comparación, backup y evidencia.
10. **Licencia/procedencia desconocida:** preservar en cuarentena; no redistribuir ni activar como recurso final hasta resolverla.

Una coincidencia de nombre, tamaño o contenido parcial no basta para borrar. Un archivo sin referencia directa puede ser recurso de una etapa futura, plantilla, fuente, licencia, herramienta, metadato de importación o dependencia dinámica.

## 5. Auditoría de scripts y reutilización de funciones

Para cada script propio se debe registrar: ruta actual, clase/nombre global, herencia, señales, variables públicas, funciones, autoload/escenas consumidoras, dependencias, recursos cargados, datos modificados, etapa de juego, pruebas, solapamientos y estado.

La revisión debe:
- Detectar `class_name` duplicados, autoloads, señales, constantes, enums, métodos y contratos repetidos.
- Comparar cuerpos y semántica, no solo nombres.
- Identificar funciones generales reutilizables (validación, semilla determinista, serialización, pooling, LOD, cálculos, audio, interacción, localización) y extraerlas a módulos compartidos solo cuando exista una API estable.
- Evitar un “script dios” o utilidades universales con dependencias ocultas.
- Mantener una sola fuente de verdad por responsabilidad, con adaptadores para consumidores heredados cuando sea necesario.
- No fusionar scripts si eso crea acoplamiento, dependencias circulares, estados globales o una carga innecesaria en memoria.
- Añadir pruebas de paridad antes de reemplazar funciones; mantener compatibilidad de guardados y datos versionados.
- Corregir advertencias y errores de parseo sin silenciar diagnósticos ni eliminar funciones.

El análisis de duplicación debe distinguir: duplicado byte a byte, duplicado semántico, implementaciones alternativas válidas, versiones de demo, archivos generados y nombres coincidentes de bibliotecas distintas.

## 6. Flujo seguro de migración

1. Congelar y registrar el SHA base, estado de CI, ramas, PR y copia de respaldo.
2. Obtener logs completos del error de Godot, importar en entorno limpio y reproducir el cierre.
3. Construir inventario de archivos y grafo de referencias (escenas, scripts, UID, autoloads, recursos, datos, plugins y código nativo).
4. Establecer línea base de pruebas y capturas antes de modificar.
5. Crear un manifiesto de migración por lote: origen, destino, razón, referencias afectadas, función preservada, pruebas y rollback.
6. Migrar una familia pequeña por vez, con renombres explícitos y cambios de rutas atómicos.
7. Ejecutar importación limpia, validación de recursos, pruebas unitarias/integración, arranque, capturas y regresión de guardados/audio/entrada.
8. Comparar comportamiento, recursos cargados, tamaño, RAM/CPU/GPU y tiempos de importación antes/después.
9. Registrar cada lote con SHA, diff, métricas, limitaciones y evidencia; actualizar Colmena y Trello.
10. Solo retirar archivos sustituidos tras demostrar paridad, respaldo, ausencia de consumidores y aceptación de criterios.

No mover los 626 scripts GDScript ni miles de recursos de una sola vez. No renombrar en masa por similitud de nombres. No editar rutas sin revisar `project.godot`, escenas, scripts, UIDs y pruebas. No eliminar directorios `.gdignore` como atajo: la cuarentena es distinta de la organización y de la integración.

## 7. Catálogo ampliado de eventos del origen cósmico

El PO aclara que las colisiones son solo una de varias ramas de la cinemática. El selector determinista de eventos debe contemplar:

### A. Origen cosmológico / Big Bang (evento de apertura universal)
- Representación narrativa y visual del universo temprano y su expansión.
- Distinguir una visualización artística de la cosmología física: no presentar el Big Bang como una explosión de materia desde un punto dentro de un espacio preexistente.
- Evolución temporal de energía, partículas, nucleosíntesis, átomos, primeras estrellas y galaxias, con escalas temporales comprimidas explícitamente para la cinemática.
- No confundir este evento con el teorema de recurrencia de Poincaré ni afirmar que un objeto pequeño crea literalmente un universo.

### B. Eventos cósmicos/galácticos
- Formación tranquila de estrellas y sistemas planetarios.
- Formación y evolución de galaxias; fusiones e interacciones galácticas.
- Supernovas y, cuando proceda, kilonovas; nebulosas, regiones de formación estelar y vientos estelares.
- Agujeros negros, acreción y chorros relativistas como eventos raros con escala y contexto adecuados.
- Encuentros estelares, perturbaciones gravitatorias, expulsión de cuerpos y lluvias cometarias.
- Catástrofes de gran escala solo con causalidad, consecuencias y frecuencia configuradas; no convertir todo inicio en una destrucción.

### C. Eventos planetarios
- Mundo virgen que se forma sin una gran colisión visible y evoluciona por acreción/desgasificación/enfriamiento.
- Impacto de meteorito/asteroide, impacto gigante, fusión de embriones, hit-and-run, lluvia de cuerpos, disrupción y sobrevuelo sin contacto.
- Cataclismos no necesariamente colisionales: volcanismo extremo, tectónica, pérdida atmosférica, glaciación, calentamiento, inundación, tormentas y cambios orbitales, si el modelo de etapa los soporta.
- Resultado del planeta con atmósfera, agua, océanos, corteza, campo magnético si el modelo lo incluye, biomas potenciales, lunas, anillos, troyanos y otros cuerpos, de acuerdo con masa, composición, momento angular, volátiles y entorno estelar.
- Los eventos de impacto deben derivar el resultado de los cuerpos participantes y el balance de masa/energía simplificado; los encuentros cercanos no producen contacto falso.

### D. Resultados biológicos
- Mundo sin vida: habitabilidad potencial no equivale a vida instantánea; debe pasar por química prebiótica y origen de vida según el sistema de juego.
- Mundo con biosfera: distinguir supervivencia en refugios, extinción parcial, colapso ecológico y esterilización total.
- La recuperación de supervivientes no es abiogénesis.
- El Eco conserva su papel narrativo establecido; una colisión no crea vida por sí misma.

Cada evento tendrá ID estable, categoría, condiciones de elegibilidad, rareza/peso de diseño, semilla, duración, precursores, cuerpos implicados, fases visuales, efectos persistentes, consecuencias planetarias/biológicas, destinos de materia, fallback, pruebas y etiqueta de precisión científica. Los pesos de juego no se presentarán como frecuencias astronómicas observadas.

## 8. Recurrencia de Poincaré: investigación del PO

El PO aporta una explicación divulgativa sobre la hipotética reconstrucción de una manzana y la especulación de universos. Registrar con estas precisiones:

- El teorema de recurrencia de Poincaré es un resultado matemático para sistemas dinámicos que preservan medida y satisfacen condiciones como medida finita del espacio de fases; bajo esas hipótesis, casi todos los estados regresan arbitrariamente cerca de su estado inicial después de un tiempo suficientemente largo.
- No afirma que toda caja aislada real reconstruya exactamente una manzana, ni garantiza un retorno exacto en tiempo finito.
- El tiempo de recurrencia para un sistema macroscópico puede ser inconcebiblemente grande; no es una predicción práctica ni una escala de “miles de años”.
- Un sistema físico real puede no satisfacer indefinidamente las hipótesis ideales: interacción externa, radiación, gravedad, cambios de fase, inestabilidad de los contenedores y procesos fundamentales pueden invalidar el modelo simplificado.
- La especulación de que configuraciones complejas o “universos” aparezcan dentro de una caja no es consecuencia directa del teorema y no debe presentarse como hecho científico.
- Una manzana no crea un universo físico. La idea puede usarse como inspiración narrativa/metafísica de una anomalía de recurrencia, simulación o ciclo cósmico, etiquetada expresamente como ficción del juego y separada de la cosmología real.
- El Big Bang es una rama independiente del origen cosmológico del universo; no se explica mediante una manzana, una caja o la recurrencia de Poincaré.

## 9. Lunas, anillos y arquitectura del resultado planetario

En impactos y reacreción, la salida del modelo no debe limitarse a un planeta remanente. Debe producir un inventario determinista de destinos:
- planeta principal (masa, composición, radio, temperatura y rotación);
- cero o más lunas/satélites (masa, órbita, composición, resonancia y estabilidad);
- anillo o disco de escombros (masa, extensión, composición y vida estimada);
- asteroides/fragmentos ligados;
- cometas/cuerpos ricos en volátiles si la composición y trayectoria lo permiten;
- material que vuelve a caer;
- material expulsado del sistema y material vaporizado/escapado.

El número de lunas no se fija arbitrariamente: se deriva de masa ligada, distribución de momento angular, Roche/estabilidad orbital simplificados y límites de presentación. Los anillos pueden ser transitorios o persistentes; no todo impacto crea lunas o anillos. Los mundos formados tranquilamente también pueden adquirir lunas por acreción/captura según el generador, sin forzar un choque.

El modelo debe conservar masa y, en el nivel de fidelidad elegido, aproximar energía y momento angular con tolerancias documentadas. La presentación visual puede agrupar fragmentos por clase y usar LOD/pooling sin perder su destino lógico.

## 10. Plan de ejecución por bloques

**Bloque 0 — Reproducción del error de Godot**
- Obtener log exacto de Editor/Output/crash; importar en copia limpia del SHA actual.
- Identificar primera causa raíz, no solo mensajes en cascada.
- Comprobar global classes, autoloads, plugins, UIDs, rutas, dependencias nativas y proyectos externos.

**Bloque 1 — Inventario y grafo**
- Censo de scripts por lenguaje y procedencia.
- Inventario de escenas, recursos, datos, audio, shaders, materiales, addons, herramientas, tests y archivos generados.
- Grafo de dependencias/consumidores y lista de archivos huérfanos con clasificación; sin borrados.

**Bloque 2 — Diseño de estructura y contratos**
- Acordar mapa de carpetas definitivo y reglas de nombres.
- Catálogo de APIs compartidas y candidatos a consolidación.
- Manifiesto de migración y matriz de paridad de funciones.

**Bloque 3 — Migración GDScript por familias**
- Consolidar scripts propios en `scripts/` con adaptadores y rutas actualizadas.
- Mantener intactos addons y proyectos externos.
- Validar cada lote antes del siguiente.

**Bloque 4 — Organización de escenas, datos y recursos**
- Separar escenas, recursos, datos, shaders, materiales, audio y pruebas.
- Mantener UID, import settings, créditos y rutas.
- Integrar cada recurso en su fase o mantenerlo como referencia con destino documentado.

**Bloque 5 — Consolidación funcional y rendimiento**
- Eliminar redundancia real sin perder contratos.
- Medir importación, tamaño, RAM, CPU, GPU y stutter.
- Crear perfiles bajo/medio/alto y fallback para PC antiguo/móvil.

**Bloque 6 — Eventos y origen cósmico**
- Diseñar el selector determinista y sus catálogos.
- Prototipar evento tranquilo de mundo virgen, impacto, sobrevuelo y catástrofe rara.
- Añadir destino de lunas/anillos/fragmentos y consecuencias biológicas.
- Mantener el alcance de ORIGIN 001 separado de la simulación completa ORIGIN 002.

## 11. Criterios de aceptación

- Ningún script propio desaparece o cambia de función sin fila de trazabilidad y paridad de pruebas.
- Todos los GDScript propios quedan bajo `juego/scripts/`, excepto código de terceros y herramientas aisladas justificadas.
- Las escenas y recursos no presentan rutas rotas ni UID perdidos.
- No quedan `class_name` o autoload duplicados; cada clase global tiene identidad única.
- La importación limpia del proyecto principal termina sin errores de parseo, recursos faltantes o cierres inesperados.
- Se ejecutan pruebas unitarias, integración, arranque, guardado/carga, entrada, audio, captura visual y regresión.
- Cada archivo eliminado tiene evidencia de duplicación/sustitución y respaldo recuperable.
- Cada recurso útil tiene un consumidor actual o un destino/fase y contrato documentados.
- Los eventos tranquilos, impactos, sobrevuelos y catástrofes se distinguen y son reproducibles por semilla.
- El resultado planetario puede incluir lunas/anillos/cuerpos menores, pero solo cuando las condiciones físicas simplificadas lo permiten.
- La recurrencia de Poincaré y el Big Bang se presentan con etiquetas científicas/narrativas correctas.
- No se declara 010A aceptada ni se inicia 010B/Entrada 011 sin aprobación explícita del PO y prueba en su hardware.

## 12. Próxima acción inmediata

No realizar aún movimientos masivos. Primero:
1. actualizar el inventario con hashes, licencias, consumidores y grafo de dependencias;
2. recuperar el log exacto del cierre de Godot;
3. mapear todos los scripts propios dispersos y distinguirlos de bibliotecas/demos;
4. crear el manifiesto de migración y pruebas de paridad;
5. migrar un primer módulo pequeño, reversible y verificable.

**Nota de alcance:** este plan amplía y concreta el plan de integración total existente; no lo reemplaza ni rebaja sus requisitos. La Colmena debe enlazar ambos documentos.


## Addendum 29-dic-2026 — primera auditoría estructural contra main actual

La línea base original del plan (main SHA 9ee9094, 27-dic) se conserva como fotografía histórica. Se hizo una primera reconciliación contra main SHA `a09e6102446679c040c282407b2ab6171a47163c`. Informe: [Auditoría estructural main/juego](auditorias/AUDITORIA_ESTRUCTURAL_MAIN_JUEGO_2026-12-29.md).

### Recuento actual y separación de código

- Árbol completo: 14.417 entradas de repositorio; 14.205 bajo juego/; 13.357 blobs bajo juego/.
- 596 GDScript; 592 TSCN; 66 JSON; 44 marcadores .gdignore.
- De los 596 GDScript: 403 bajo .gdignore; 56 bajo la carpeta canónica juego/scripts/; 44 bajo juego/pruebas/; 93 fuera de scripts/ y pruebas/ y no bajo .gdignore.
- Los 93 elegibles no se declaran automáticamente propios ni externos. Hay que mapear cada ruta a procedencia, licencia, class_name/UID, consumidores, dependencias y fase de destino. Los grupos más grandes son tree/ (15), ui_components/ (12), raíz (11), static_utils/ (10), ui/ (10), Utilities/ (6), singletons/ (6), program_components/ (5), init/ (4), tree_components/ (4), Nodes/ (3), character/ (3), waypoints/ (2), double_clip/ (1) y util/ (1).
- Main project es Godot 4.7.2 Compatibility, escena aviso.tscn. Las 11 escenas bajo escenas/ tienen sus referencias directas de script resueltas. La tabla Etapas.LISTA sigue teniendo solo Protocélula como jugable; la escena juego.tscn de superficie existe, pero no aparece como etapa en ese registro.
- Diez JSON en datos/: ocho en Datos.ESQUEMAS; microbios.json y sonidos.json tienen consumidores pero no pasan por el validador genérico. Se recomienda estudiar validadores específicos con pruebas.

### Recuento de .gdignore y conservación

44 marcadores .gdignore: 11.593 blobs bajo carpetas ignoradas (254,66 MB/242,86 MiB) y 1.764 elegibles fuera (59,43 MB/56,68 MiB), sumados desde tamaños de blobs del árbol. Los .gdignore siguen siendo cuarentena temporal, no descarte. El conteo por bytes no es RAM/FPS ni tamaño de clon; el diff path-by-path entre el corte anterior y este sigue pendiente.

### Proyectos coexistentes y paquete fuente

La raíz de juego/ mezcla el proyecto principal con Thrive/.NET (ECOS.sln/ECOS.csproj), OpenSpore/Bevy (Cargo.toml), Three/Vite/WebGPU (package.json/vite.config), C/C++ (CMakeLists, SConstruct, godot-cpp), Voxel Destruction y prototipos. No se deben activar ni mover en bloque. .gitmodules fija godot-cpp a 4.3 y su carpeta está bajo .gdignore; revisar versión si se retoma esa GDExtension para Godot 4.7.2.

El workflow de ZIP fuente recorre juego/ y omite .gdignore, .godot, capturas y exclusiones concretas; por ello, varios archivos de raíz de las otras pilas son candidatos a entrar al paquete 010A. La inclusión binaria real no se ha comprobado descargando el ZIP. La siguiente puerta de empaquetado debe definir allowlist del proyecto Godot, excluir manifiestos/prototipos ajenos del ZIP y volver a importar/probar el artefacto; no eliminar las fuentes del repositorio.

### Evidencia y estado de la migración

Run [52376352157](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52376352157) pasó en main SHA `a09e610`: importación, 28 pruebas ejecutadas directamente, cuatro pruebas Node mediante runner, capturas y paquete fuente. El audio usa Dummy; no sustituye escucha humana, rendimiento físico ni aceptación del PO.

**No se movió ni eliminó ningún archivo de código, recurso, escena o guardado.** Este addendum cierra el primer censo estructural, no el Bloque 1 de inventario completo. La migración sigue bloqueada hasta clasificar los 93 scripts elegibles fuera de las carpetas canónicas, revisar todos los recursos/licencias/dependencias y validar el alcance de empaquetado.

Siguientes pasos inmediatos:
1. Grafo de dependencias por cada familia de los 93 GDScript elegibles.
2. Manifiesto de procedencia y licencia por carpeta/recurso externo y proyecto coexistente.
3. Validación binaria del ZIP fuente de 010A y propuesta de allowlist.
4. Conciliar la escena de superficie/Entrada 003 con Etapas, sin integrarla ni borrarla por inferencia.
5. Solo después, diseñar una migración por lotes, con rutas/UID/adaptadores y paridad de pruebas.



## Addendum — procedencia muestreada de scripts externos — 29-dic-2026

El muestreo de cabeceras y referencias ya da dos clasificaciones con evidencia:
- Parte del código fuera de las rutas canónicas pertenece a I, Voyager, con cabeceras explícitas, copyright Charlie Whitfield y Apache-2.0. Las familias muestreadas incluyen tree, ui_components, static_utils, ui, singletons, init y program_components. No moverlas ni reescribir sus atribuciones como si fueran propias.
- El plugin Voxel Destruction tiene infraestructura en Nodes/, Utilities/ y scripts de raíz (VoxelDestructionGodot, VoxImporter, voxel_server, VoxelObject/Damager/Marker). Mantener el conjunto aislado y con sus rutas/dependencias originales.
- character/, waypoints/, double_clip/, util/, binding.gd, settings.gd, collision_layers.gd, editor_settings_description.gd y otros scripts de raíz siguen con procedencia/consumidor por confirmar.

El informe [AUDITORIA_ESTRUCTURAL_MAIN_JUEGO_2026-12-29.md](auditorias/AUDITORIA_ESTRUCTURAL_MAIN_JUEGO_2026-12-29.md) contiene muestras y rutas. Esta clasificación es parcial por archivo/familia; no autoriza migración. El inventario de procedencia, licencia, UID, class_name, consumidor y dependencia debe cerrarse antes de mover un script propio a juego/scripts/.
