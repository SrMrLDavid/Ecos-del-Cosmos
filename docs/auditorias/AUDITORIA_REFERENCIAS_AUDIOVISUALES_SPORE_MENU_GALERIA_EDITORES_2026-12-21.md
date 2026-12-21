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
