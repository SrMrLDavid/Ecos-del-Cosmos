<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 0b72a579c2e5977b34d35d942b8d8662e09eff9f. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de referencias audiovisuales Spore — menú, biblioteca, editores y gameplay

**Fecha de análisis:** 21-dic-2026  
**Origen:** dos vídeos aportados por el PO y un ZIP de referencias.  
**Estado:** análisis de referencia; no constituye aprobación de diseño ni autorización de implementación.

## 1. Inventario físico de los archivos aportados

### Vídeo A — captura horizontal
- Archivo: `screen-20261220-234347.mp4`
- Contenedor MP4, H.264 + AAC.
- Resolución: 2400×1080.
- Duración: 123,112 s.
- Tamaño: 294.955.109 bytes.
- Inspección: fotogramas de muestra a intervalos de 6 s y revisión individual de escenas clave.

### ZIP — `SporeIdeas.zip`
- Tamaño: 95.703.886 bytes.
- 4 entradas:
  1. `screen-20261220-212446.mp4` — vídeo MP4 H.264/AAC, 1080×2400, 169,947 s, 96.421.038 bytes.
  2. `spores-main-screen_avuy.800.gif` — GIF 500×375.
  3. `the-old-spore-main-menu-v0-onp3so61g85e1.png` — PNG 1275×957.
  4. `vq1z8s1pbf721.jpg` — JPEG 1600×1200.
- El ZIP fue leído sin modificarlo; se inspeccionaron visualmente las tres imágenes y fotogramas de ambos vídeos. El vídeo vertical incluye grandes márgenes negros y capturas del juego centradas; no se interpreta ese formato de captura como parte del juego.

## 2. Observaciones verificadas en las imágenes y fotogramas

### 2.1 Menú principal / navegación por el cosmos
Las imágenes muestran dos composiciones de menú distintas de Spore: una galaxia espiral como fondo de presentación y otra composición antigua con el nombre central y una disposición curva de iconos/creaciones que representan etapas y tipos de contenido. El vídeo horizontal muestra el menú galáctico con puntos seleccionables sobre la galaxia y navegación lateral (jugar, crear, compartir y otras opciones). El fondo es una escena contemplativa y sirve de contexto de navegación.

**Principio reutilizable (no la composición):** el menú puede sentirse como un lugar explorable y no como una lista estática de botones. Para Ecos del Cosmos esto se puede reinterpretar con la idea I-029: ventana viva multiescala, cámara 3D procedural y acontecimientos contextuales. La dirección artesanal del PR #39 (materialidad papel/cartón/arcilla) sigue siendo una línea independiente que podría convivir con el universo 3D; I-029 no la reemplaza.

### 2.2 Lanzador de creadores
En el vídeo horizontal, la opción de creación abre un selector radial de herramientas. El centro presenta el tipo de creador seleccionado y una descripción contextual; los iconos periféricos representan distintas familias de creación. Al seleccionar categorías, aparecen opciones/variantes adicionales alrededor.

**Principio reutilizable:** un lanzador contextual que permita descubrir herramientas sin saturar la pantalla. Para Ecos, explorar un lenguaje original de constelaciones, órbitas, nodos conectados o paneles desplegables, sin replicar la rueda, iconos, disposición ni arte de Spore. Debe existir una alternativa accesible con navegación lineal/teclado/táctil.

### 2.3 Biblioteca / galería de creaciones
El vídeo muestra Sporepedia como navegador de contenido multiuso:
- navegación lateral por colecciones, categorías y origen del contenido;
- filtros por tipo y categorías de creaciones;
- ordenación, búsqueda y tarjetas con miniaturas, nombre y autor;
- colecciones personales y contenido de otras fuentes;
- scroll y selección de elementos.

El vídeo evidencia la existencia de un catálogo que reúne distintas clases de creaciones; la ficha exacta de cada tipo y su persistencia no se deducen de una captura aislada.

**Principio reutilizable:** Ecos del Cosmos necesita una biblioteca propia y persistente para criaturas/organismos, estructuras, vehículos y posiblemente otros artefactos generados. Debe distinguir guardados locales, elementos de la partida, plantillas, favoritos y exportaciones, con metadatos de semilla/linaje/versión cuando proceda. La organización y el modelo de datos deben ser propios, no una copia de Sporepedia.

### 2.4 Opciones
El vídeo muestra una ventana de ajustes con categorías laterales y una página de ajustes gráficos: niveles de sombras, texturas, efectos, modelos, iluminación, calidad del planeta y profundidad de campo, además de tamaño de caché, resolución y pantalla completa. El PO indica que el material también incluye control de volumen, opciones de juego/controles y ayuda; esas páginas no quedan todas verificadas en los fotogramas seleccionados y se registran como descripción aportada por el PO, pendiente de inspección visual específica.

**Principio reutilizable:** agrupar configuración por dominios (gráficos, audio, controles/juego, accesibilidad, ayuda, etc.), conservar ajustes y exponer perfiles de calidad adecuados a hardware modesto. No trasladar literalmente la lista ni los valores de Spore. En Ecos, las opciones gráficas deben corresponder a capacidades reales de Godot 4.7.2/Compatibility y a mediciones en el PC antiguo y Android; no ofrecer ajustes que el motor o el proyecto no soporten.

### 2.5 Gameplay y editor celular
El vídeo horizontal muestra gameplay de la fase celular desde una cámara de perspectiva/seguimiento, con organismos y elementos del entorno, HUD inferior, objetivos/tutorial contextual, indicador de progreso y acciones seleccionables. Después muestra un editor celular con organismo centrado en una superficie de presentación, paleta de rasgos a un lado, opciones de color y controles para modificar/confirmar.

El segundo vídeo vertical aporta más contexto de arranque/entrada, menú, selección y escenas de juego; en fotogramas posteriores se distinguen una estrella, un planeta/superficie acuática y una zona celular. La captura está muy reducida dentro de la pantalla del teléfono, por lo que no se infieren detalles finos de HUD ni controles.

**Límite esencial para Ecos:** el PO aclara que el juego no debe replicar el 2.5D de la fase celular de Spore. Ecos aspira a mantener una experiencia 3D coherente en las distintas escalas/etapas, aunque combine lenguajes 2D/2.5D en interfaces, mapas, overlays o presentaciones cuando convenga. Por tanto, el editor de organismos debe diseñarse como herramienta 3D real: cámara orbital, vistas libres, manipulación espacial, conectores anatómicos, validación de geometría/locomoción y previsualización de comportamiento. No asumir que el editor será una escena plana con una criatura de perfil.

## 3. Catálogo de sistemas de producto que deben rastrearse en Ecos

Estas son necesidades a estudiar y reconciliar con los documentos y el estado real del repositorio; no todas están aprobadas ni implementadas:

1. **Menú/observatorio vivo:** navegación por un universo 3D con escalas y escenas cambiantes; enlazar con I-029 y PR #39 sin confundir sus objetivos.
2. **Lanzador de modos de creación:** entrada a creadores de organismos, criaturas de distintas etapas, estructuras y vehículos; determinar qué creadores pertenecen a qué etapa y cuáles son herramientas universales.
3. **Biblioteca/galería persistente:** criaturas, organismos, edificios/estructuras, vehículos y otros diseños; búsqueda, filtros, etiquetas, orden, miniaturas, favoritos, metadatos, versiones y procedencia.
4. **Editor 3D de organismos:** construcción libre/guiada, anatomía modular, conectores, simetría, rig, materiales, animación y validación funcional.
5. **Editores de estructuras y vehículos:** herramientas distintas pero con lenguaje de interacción compartido y datos propios; no tratarlos como una sola herramienta genérica.
6. **Opciones y accesibilidad:** gráficos, audio, controles, juego, interfaz, ayuda, accesibilidad y créditos; persistencia y restauración de ajustes.
7. **HUD contextual por etapa:** mostrar acciones, recursos, objetivos, progreso y estado biológico/ambiental pertinentes sin saturar la vista 3D.
8. **Ayuda integrada:** tutorial contextual, glosario/enciclopedia, controles y explicación de sistemas; confirmar alcance en fuentes del PO y documentos existentes.

## 4. Diferencias que deben proteger la identidad de Ecos

- No copiar la galaxia espiral exacta, los puntos de selección, la rueda radial, los iconos, tipografía, paleta, paneles, tarjetas, sonidos, animaciones ni modelos.
- No usar recursos de Spore directamente en el juego, aunque estén disponibles en el repositorio privado; se estudian estructura, función y experiencia, y se crean recursos originales.
- No asumir que las fases de Ecos cambian a 2D/2.5D como Spore. La coherencia 3D es un principio de diseño que debe evaluarse en todas las etapas.
- No reducir el HUD a una barra fija repetida en todas las escalas. Definir un sistema adaptativo: jerarquía común, composición contextual y controles consistentes.
- No convertir todas las opciones observadas en requisitos; distinguir lo que el PO pidió, lo que se ve en los archivos y lo que proponemos investigar.

## 5. Relación con el estado conocido del proyecto

- I-029 ya propone una cámara procedural que viaja entre escalas del universo, pantallas de carga relacionadas y separación entre eventos decorativos y persistentes.
- PR #39 es una exploración visual artesanal para la interfaz del menú; sigue sin integrar. Su dirección puede convivir con un fondo/escena 3D multiescala, pero no se debe mezclar sin diseño.
- El menú actual en `main` ya presenta una célula procedural 3D; la carga usa cuatro láminas procedurales; la cinemática de inicio fija dura aproximadamente 40,5 s. Estos son puntos de partida existentes, no la visión final.
- El editor celular/creación y la galería descritos en el material de Spore son referencias de experiencia. No prueban que las funciones equivalentes estén implementadas en Ecos.
- Las tarjetas AUD-057, REF-001, AUD-014, AUD-020, AUD-025, AUD-028 y I-029 son puntos de enlace para continuar la investigación, comparación visual, rendimiento, identidad sonora, contrato del editor y dirección del menú.

## 6. Próximos trabajos de auditoría

1. Comparar capturas y árbol de escenas de PR #39, #54, #61 y #62; clasificar las observaciones visuales previas como corregidas, vigentes o no reproducidas.
2. Inspeccionar los documentos y recursos UI del repositorio privado de Spore por familias: AssetBrowser, editor de célula/criatura/edificios/vehículos, opciones y ayuda. Estudiar metadatos y flujos; no copiar recursos.
3. Rastrear en Ecos todos los sistemas actuales de menú, HUD, galería, editores, opciones, ayuda, carga y cinemática; identificar archivos, escenas, datos, pruebas y estado real.
4. Construir una matriz «referencia → principio de UX → decisión del PO → diseño original Ecos → implementación actual → brecha → prueba».
5. Definir criterios 3D y rendimiento para editor y gameplay en PC de baja gama y Android, incluyendo controles táctiles y cámara.
6. Revisar biblioteca/guardado: persistencia, IDs, semilla, linaje, metadatos y compatibilidad entre versiones.
7. Proponer un concepto visual original del HUD dinámico y menú después de recuperar todas las decisiones previas del PO; presentar alternativas antes de fijar dirección.

## 7. Límites y confianza

- La inspección audiovisual fue por fotogramas muestreados y escenas clave, no una revisión cuadro a cuadro ni transcripción de audio.
- El vídeo vertical tiene franjas negras y la imagen de juego ocupa una parte pequeña; sus detalles menores no son legibles.
- Las páginas de ayuda, controles y volumen que menciona el PO se registran como información proporcionada por él; quedan pendientes de confirmación visual en el material.
- No se ejecutó Spore ni se midieron sus controles/rendimiento.
- No se inspeccionó cada archivo del repositorio privado; el árbol completo de la rama de estudio contiene 50.581 entradas y se usará como índice para análisis por familias.
- No se copió, extrajo a Ecos ni modificó ningún recurso de Spore. No se alteró el ZIP ni los vídeos.

**Conclusión:** el material amplía la investigación más allá del menú. Revela cuatro grandes experiencias conectadas —navegación del universo, creación, biblioteca y juego/editor— que Ecos puede reinterpretar en un mundo 3D continuo, con HUD adaptativo y herramientas propias. La prioridad ahora es comprobar qué existe ya en Ecos y qué falta, antes de diseñar o implementar equivalentes.


## 8. Contraste con el estudio visual previo del repositorio privado (21-dic-2026)

Se comprobó que el repositorio privado ya contiene `estudios/2026-12-18_ESTUDIO_002_muestras_visuales_UI_editor_y_piel.md`. Por tanto, el nuevo vídeo no se estudia aislado: se integra con un análisis anterior de muestras visuales y metadatos.

El Estudio 002 documenta:
- AssetBrowserGraphics: 530 PNG.
- editors_creature: 388 PNG.
- CreaturePartIcons: 229 PNG.
- global_ui: 348 PNG.
- layouts_atlas_2: 397 SPUI con nombres de vistas como AssetBrowser, AssetBrowserAssetGrid, AssetBrowserFeedFilter, AssetBrowserFeedList, AssetBrowserSearch, AssetView, AssetViewLarge y SporeGuide.
- skinPaint_texture: 1.574 DDS; nueve muestras decodificadas de tres piezas con familias diffuse/specBump/tintMask. La interpretación de canales sigue pendiente de shaders/materiales.

El árbol completo de la rama de estudio contiene 50.581 entradas, no truncado. El barrido de rutas revela además 138 AssetBrowserConfig, 36 AssetBrowserFeedCategories, 127 AssetBrowserFeedItems y 11 AssetBrowserFeedLists; 18 plantillas de editor celular, 39 de criaturas, 28 de edificios y 43 de vehículos. Hay 452 archivos de localización coincidentes con búsquedas de AssetBrowser/SporeGuide, incluyendo tablas en-us.

Se leyeron muestras concretas:
- `AssetBrowser.locale`: ordenación por fecha/título/creador/tipo, búsqueda, etiquetas, vistas de detalle, nombre/autor, anterior/siguiente y colecciones.
- `GlobalTemplate.prop.prop_t`: define el navegador como multiuso, categorías expandidas, feed por defecto y botones configurables.
- `AssetBrowserTuning.prop.prop_t`: parámetros de filtros, cuadrícula, desplazamiento, estados seleccionados/deshabilitados y respuesta visual.
- `MyStuff` y `Library`: categorías separadas de contenido propio y biblioteca general.
- `spg_sporeguide.locale`: estructura de ayuda/tutorial por encabezados, subtítulos, listas y temas contextuales. No es la ayuda exacta de todas las etapas, pero confirma que existe un sistema de guía textual estructurado.

Esto amplía el hallazgo: la galería no es simplemente una pantalla con miniaturas; se apoya en configuración de feeds, categorías, filtros, ordenación, búsqueda, vistas de detalle y contenido de ayuda. La biblioteca de Ecos debe definirse desde un modelo de datos y flujo de navegación propios.

## 9. Contraste con la implementación actual de Ecos en `main`

Se leyeron directamente los scripts actuales:
- `juego/scripts/vista/menu.gd`
- `juego/scripts/vista/carga.gd`
- `juego/scripts/vista/carga_lamina.gd`
- `juego/scripts/vista/cinematica_inicio.gd`

Hallazgos verificados en código:
1. **Menú:** escena raíz 3D con una célula procedural, niebla, luces, CPUParticles3D, moléculas como nodos individuales, paralaje de cámara con ratón y logo animado. La interfaz actual ofrece Continuar (si hay guardado), Nueva partida, Laboratorio de planetas, Opciones y Salir (no móvil). No hay en ese script un lanzador general de creadores, galería/biblioteca ni acceso a ayuda.
2. **Opciones actuales:** solo calidad Automática/Baja/Media/Alta, etiqueta de adaptador/núcleos, volumen de Música y Efectos y restauración de etapas gráficas omitidas tras cierres. No hay páginas separadas de resolución, texturas, sombras, accesibilidad, controles ni ayuda en este menú.
3. **Carga:** fondo dibujado por código, 38 burbujas, dos capas alternadas, cuatro láminas (mascota/célula, planeta, galaxia y microbios), consejos rotatorios, progreso real de ResourceLoader, porcentaje y transición de entrada. Las láminas son ilustraciones procedurales, no una escena 3D de viaje.
4. **Cinemática:** escena Node3D de 40,5 s con fases universo, galaxia, sistema joven, colisión y mundo/origen; tiene guion/frases fijas. El constructor de TorusMesh está relacionado con el fallo CI ya registrado en PR #62; no considerarla aprobada ni final.
5. **Editor y biblioteca:** estos cuatro scripts no implementan un editor general de organismos/estructuras/vehículos ni una galería persistente. Deben buscarse en el resto del árbol y clasificarse antes de afirmar ausencia global; la auditoría estática anterior identificó 11 escenas y 42 scripts, pero falta cruzar todos los puntos de entrada y recursos con esta nueva matriz de UX.

**Brecha confirmada a nivel del menú:** frente a las experiencias observadas, el menú de `main` es hoy un punto de entrada pequeño y funcional, no todavía un centro de creación/biblioteca/ayuda. Eso no es automáticamente un defecto: puede ser una decisión de alcance del prototipo. Sí es una diferencia que debe quedar explícita para planificar futuras entradas sin añadirlas por copia.

## 10. Matriz de brechas inicial (no aprobada como alcance)

| Experiencia | Referencia observada | Estado comprobado en Ecos | Trabajo de auditoría |
|---|---|---|---|
| Menú/observatorio | Escena galáctica seleccionable | Menú 3D de célula con paralaje | Conciliar I-029, PR #39 y menú actual; concepto propio |
| Lanzador de creadores | Selector contextual radial | No aparece en `menu.gd` | Buscar modos/editores y definir si son globales o por etapa |
| Biblioteca | Sporepedia multiuso | No aparece en `menu.gd` | Buscar persistencia, inventario, galerías y formatos |
| Ajustes | Páginas de gráficos/audio/juego/ayuda | Calidad + música + efectos en menú | Contrastar Ajustes globales, controles y opciones en otras escenas |
| HUD de gameplay | Objetivos, progreso y acciones | HUDs de etapas ya existen; cobertura y coherencia pendientes | Mapear por etapa, cámara 3D y accesibilidad |
| Editor celular | Vista de organismo + paleta | Hay sistemas celulares en main; editor integral no demostrado por este alcance | Revisar AUD-028, editor/Genoma y datos de rasgos |
| Editor de criaturas | Construcción anatómica 3D | No demostrado como sistema integral | Buscar escenas/scripts/ramas y decisiones PO |
| Edificios/vehículos | Creadores separados | No demostrado en el prototipo actual | Determinar si forman parte del alcance del juego y de qué etapa |
| Ayuda | SporeGuide contextual | Consejos de carga existen; guía completa no demostrada | Inventariar tutoriales, ayuda, glosario y F1 |

**Advertencia de autoridad:** `docs/AUDITORIA.md` en main es un informe histórico del 12-dic, previo a la auditoría estática 20-dic. Sus afirmaciones de pruebas en teléfono no sustituyen la evidencia reciente de pruebas faltantes en PC antiguo/Moto G54 ni la aceptación actual del PO. Mantenerlo como historia, no usarlo como estado actual.

## 11. Próximo lote específico de UI y flujo de creación

- Leer por familias los archivos de configuración y localización de AssetBrowser, opciones, ayuda y creadores; no analizar 50.000 recursos sin prioridad.
- Identificar layouts SPUI relevantes y qué parte puede inspeccionarse con herramientas disponibles; actualmente los binarios SPUI no se han decodificado por dentro.
- Mapear en Ecos todos los scripts/escenas de HUD, pausa, editores, catálogo, guardado, opciones y tutoriales.
- Comparar el editor actual y la decisión PO del 16-dic (variación heredable, selección guiada por linaje/entorno y desbloqueo después de la primera división) antes de diseñar un editor de criatura independiente.
- Definir si estructuras/vehículos son sistemas creativos futuros, contenido de etapa o ideas no aprobadas; no convertir la referencia de Spore en compromiso de alcance.


## 12. Barrido de escenas y scripts principales relacionados con editores/biblioteca/HUD

Se volvió a consultar el árbol completo de `main` (273 entradas, no truncado) y se listaron todas las escenas, scripts y pruebas bajo `juego/`.

- Escenas de juego: `aviso.tscn`, `carga.tscn`, `inicio.tscn`, `juego.tscn`, `menu.tscn`, `origen.tscn`, `planeta_lab.tscn`, `vitrina.tscn`, `vitrina_comer.tscn`.
- Pruebas: `prueba_arquitectura`, `prueba_celula`, `prueba_criatura`, `prueba_fisica`, `prueba_jugable`, `prueba_pausa`, `prueba_planeta`, `prueba_universo`, además de capturas y vitrinas.
- `vitrina.tscn` solo instancia `vitrina_criatura.gd`, que muestra dos organismos (genoma base y genoma con todas las partes) desde una cámara fija y guarda capturas. No es un editor interactivo ni una galería persistente.
- `vitrina_comer.gd` es una demostración automatizada de ingestión y movimiento, no un editor.
- `Genoma` define rasgos actuales y genera una malla SDF procedural; `con_parte` añade tipos de rasgo al diccionario. En el código leído no se encontró una interfaz de arrastrar/colocar, esculpir, conectar anatómicamente o guardar una creación desde un editor.
- `Pausa` es una UI reutilizable con reanudar, cambio de calidad, volumen de música/efectos, volver al menú y mostrar FPS/memoria/objetos/draw calls. Es un HUD de pausa, no un panel de opciones completo.
- `Ajustes` persiste calidad, música, efectos y FPS en JSON; el nivel automático se decide por nombre de adaptador, si es móvil y número de núcleos. La limitación de no usar VRAM/RAM/FPS medidos ya está registrada en AUD-020/AUD-039.
- El menú principal ofrece Continuar/Nueva partida/Laboratorio de planetas/Opciones/Salir. No presenta galería, creador general ni ayuda en el menú actual.
- La carga ofrece cuatro láminas, consejos y progreso; no hay aún un director de microescenas 3D contextual.
- La cinemática inicial es una secuencia fija de 40,5 s y su error CI sigue registrado en BUG-001/PR #62.

**Conclusión acotada:** en el `main` actual no se identificó una escena de editor general de criaturas, una galería persistente de creaciones ni un creador de edificios/vehículos. Se identificaron herramientas de modelado procedural y vitrinas de prueba. Esto no descarta que existan diseños, código en ramas no fusionadas o prototipos históricos; esos orígenes deben buscarse antes de decidir si construir desde cero o rescatar/reconstruir.

## 13. Prioridad sugerida para la siguiente auditoría de juego

1. **Protocélula y genoma:** comparar el sistema actual de rasgos SDF con decisiones PO de herencia/variación, selección y energía; distinguir editor de evolución emergente.
2. **HUD por etapa:** inventariar `TemaHud`, `Pausa`, escena celular y superficie; comprobar si se puede unificar lenguaje sin forzar el mismo panel en todas las escalas.
3. **Biblioteca y persistencia:** buscar cualquier serialización, catálogo, guardado de genomas/artefactos, miniaturas e IDs; determinar qué existe realmente.
4. **Editores de organismo:** revisar ramas/PR no fusionados, prototipos y decisiones D-23/PO; no dar por hecho que se quiere un editor libre tipo Spore. La decisión actual incluye variación heredable y selección guiada por linaje/entorno.
5. **Creadores de estructuras/vehículos:** primero confirmar alcance de juego y etapas oficiales; las referencias no son una orden de añadir esos sistemas.
6. **Ayuda/tutoriales:** consejos actuales de carga frente a ayuda contextual, glosario científico y tutorial de controles.
7. **Menú I-029/PR #39:** separar navegación del universo, identidad artesanal, cámara, lanzador de modos y biblioteca en subsistemas distintos; presentar una propuesta original después de reconciliar decisiones previas.


## 14. Reconciliación con decisiones y observaciones directas del PO en PR #62

Se leyó íntegramente el documento `docs/reportes/2026-12-20_observaciones_PO_evolucion_colision_orbitas_y_planificacion.md` de la rama PR #62. Contiene observaciones directas del PO que deben prevalecer sobre una lectura superficial de las referencias Spore:

1. **Evolución:** el modo se percibe igual a la versión anterior; falta una identidad de evolución propia y consecuencias visibles.
2. **División:** aparecen organismos parecidos al jugador agrupados, sin autonomía ni contribución observable. La clase `SimCelula.dividir()` registra dos posiciones hijas, pero no demuestra organismos autónomos con necesidades, percepción, decisiones, acción o contribución al linaje.
3. **Editor:** el PO declara que todavía no existe un editor de criaturas integrado como experiencia real. Quiere un sistema original, no una copia del editor de Spore ni de Sproyt.
4. **Colisión/acreción:** la cinemática tiene destello, cambio de luz/color, onda y partículas, pero no representa con claridad fragmentación, transferencia/acreción de material, remodelación de silueta/corteza y enfriamiento.
5. **Órbitas:** hay radios/ángulos/velocidades iniciales diferentes, pero la animación no comunica carriles orbitales estables y legibles ni identidad/historia persistente por planeta.

Estas observaciones confirman que la necesidad del editor no nace del vídeo recién aportado: ya era una petición explícita del PO. La referencia audiovisual añade información de UX (vista 3D, paleta, previsualización, catálogo) pero no define el editor final. El alcance debe conectarse con la decisión de evolución heredable/selección guiada por linaje y entorno, no con un editor cosmético aislado.

## 15. Estado de PR experimentales relacionados con interfaz y apertura

- **PR #39 (010A.1 visual artesanal):** 12 archivos, 55 commits, abierto/en borrador. Modifica `menu.gd`, `tema_hud.gd`, `tema_artesanal.gd`, pausa, criatura/genoma decorativos y pruebas visuales. Su revisión documenta CI exitosa en Linux/Xvfb a 1280×720, panel opaco, botones con capa inferior, célula mate y corrección de encuadre del flagelo. Persisten límites visuales de la célula y ausencia de pruebas Windows/PC antiguo/Moto G54. Es un tema visual de UI; no implementa la ventana viva multiescala, galería persistente ni lanzador general de creadores. No está integrado.
- **PR #61 (010A.6.1):** 21 archivos, 12 commits, abierto/en borrador. Añade detector de entrada (teclado/ratón, mando, táctil), prompts adaptativos, ayuda de controles y captura renderizada de menú/opciones/protocélula/pausa. El informe reporta CI completa y seis capturas en un SHA anterior de la cadena, pero no atribuir esa evidencia a un HEAD posterior sin checks. No valida Moto G54, Windows/Radeon objetivo, mando físico, comodidad táctil ni escucha PO. No está integrado.
- **PR #62 (010A.6.2):** 14 archivos, 58 commits, abierto/en borrador. Añade arneses de captura de apertura/microcinemática y documentación de aceptación; el CI visual tuvo capturas oscuras/rechazadas y la verificación actual registra el fallo Godot 4.7.2 de `TorusMesh.radial_segments` y aserción orbital. El documento PO en la rama registra las cinco observaciones de §14. No está integrado.
- Las capturas de CI son evidencia de una revisión puntual de esas ramas; no son evidencia del aspecto actual de `main`, ni aceptación final.

**Consecuencia de planificación:** separar tres entregas que se estaban mezclando en la conversación: (a) lenguaje visual artesanal de UI, (b) observatorio/menú vivo y navegación contextual, (c) sistemas de biblioteca/creación/editor. Ninguna se debe dar por resuelta porque PR #39 cambie el tema de botones o porque Spore tenga una galería.


## 16. Revisión de los otros repositorios conectados y separación de proyectos

La búsqueda de repositorios instalados devolvió tres repositorios del propietario:
- `SrMrLDavid/Ecos-del-Cosmos` — repositorio principal del videojuego.
- `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` — repositorio privado de material de referencia P1/P2.
- `SrMrLDavid/CISPPH` — proyecto académico independiente de control de acceso de parqueaderos.

Se leyó el README y se inspeccionó el árbol completo de `CISPPH/main` (155 entradas, no truncado). El repositorio contiene simulador Godot, prototipo Arduino, sistema Python, web y documentación de C.I.S.P.P.H.; no es un repositorio de Ecos del Cosmos. Sus reglas, credenciales de demostración, código de parqueadero y documentación no deben incorporarse al videojuego. Los archivos C.I.S.P.P.H. encontrados dentro de `archivo/GENESIS/proyecto_entrada_023` ya se clasificaron como archivo de ese proyecto y no como módulos de Ecos.

La referencia privada Spore se conserva como repositorio de investigación/archivo, no como fuente para copiar assets o código. El repositorio principal Ecos es el único destino de implementación del juego. Esta separación debe mantenerse en el grafo de fuentes y en Trello.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.61, 14.62, 14.63, 14.64, 14.65. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
