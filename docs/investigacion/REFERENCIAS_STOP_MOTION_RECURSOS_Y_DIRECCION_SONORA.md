# Investigación complementaria — stop-motion, recursos reutilizables y dirección sonora

**Fecha:** 2026-12-19  
**Proyecto:** Ecos del Cosmos / ORIGIN 001-PROTOTYPE  
**Estado:** investigación y criterios; las herramientas y assets externos no se han descargado, instalado ni integrado.  
**Destino:** PR #38, rama `chatgpt/investigacion-fuentes-aprovechamiento-20261218`.

## 1. Objetivo

Ampliar la dirección artesanal con referencias de juegos que combinan escultura física, escaneo 3D, animación digital y técnicas stop-motion; localizar recursos que puedan reutilizarse legalmente; y convertir la preferencia sonora expresada por el PO en un criterio explícito para el proyecto.

## 2. Distinción importante: juego de referencia no significa repositorio libre

Los juegos comerciales citados por el PO son referencias de proceso, arte, puesta en escena y diseño sonoro. No se consideran repositorios de código o assets libres. No copiar modelos, texturas, animaciones, música, voces, sonidos, personajes, escenarios ni código de esos juegos.

### Referencias técnicas/artísticas

| Juego | Proceso confirmado o documentado | Qué estudiar para Ecos del Cosmos | Límite |
|---|---|---|---|
| **The Midnight Walk** | El equipo MoonHood esculpió elementos en arcilla, los escaneó en 3D y los llevó al juego. La presentación oficial de Venice Immersive describe el mundo como arcilla real animada en estilo stop-motion. | Huellas reales de modelado, siluetas irregulares, escaneo como captura de detalle, iluminación de maqueta, capas de materiales y animación digital con timing artesanal. | El juego y sus recursos no son libres. No copiar ni extraer assets. |
| **Harold Halibut** | Las esculturas físicas se escanearon; la animación facial terminó siendo digital. El equipo describe el uso de poses retenidas/chopped keyframes para conservar sensación de marioneta sin animar todo como stop-motion físico. | Separar captura de materialidad (escultura/escaneo) de animación interactiva; usar stepped/selective holds para gestos, no para toda la simulación. | No copiar modelos, texturas ni animaciones. |
| **Papetura** | El estudio describe esculturas físicas de papel fotografiadas/transferidas al juego; el mundo está construido visualmente con papel, luz y sombras. La historia utiliza animación y sonidos extraños sin diálogo. | Construcción por capas, bordes, pliegues, recortes, luz rasante, sombras y sonido narrativo no verbal. | No copiar arte, audio ni escenas. |
| **South of Midnight** | Referencia de estética digital inspirada en stop-motion; no es necesario asumir que utiliza stop-motion físico. | Cadencia selectiva de personajes y relación entre animación, composición y rendimiento. | Estudiar únicamente el lenguaje audiovisual; no copiar. |
| **The Neverhood / Armikrog / Skullmonkeys / Judero / Lumino City / The Dream Machine / LittleBigPlanet / Tearaway / Out of Words** | Referencias adicionales del PO para claymation, papel, cartón, tela, maquetas y animación artesanal. | Comparar distintos niveles de materialidad, escala, legibilidad, timing y coherencia entre mundo e interfaz. | Las referencias no constituyen licencias ni permisos de reutilización. Verificar por separado cualquier repositorio o recurso que se encuentre. |

### Conclusión técnica

No debemos perseguir una simulación literal de stop-motion en cada fotograma. Harold Halibut demuestra el valor de separar el origen físico del material (escultura escaneada) de la animación digital necesaria para un juego interactivo. The Midnight Walk demuestra el valor de conservar detalle de escultura física en un mundo 3D. Papetura aporta un lenguaje de construcción por capas y luz.

Para el presupuesto de Ecos del Cosmos, la ruta preferida es híbrida:
1. Materiales y siluetas procedurales o escaneos/recursos licenciados de baja resolución cuando aporten valor.
2. Mallas, normales y roughness compactos; detalle de alta frecuencia reservado a primeros planos.
3. Animación digital con poses, anticipación, asentamiento, deformación y retención selectiva de poses.
4. Cadencia escalonada solo en canales/gestos artísticos, nunca en entrada, cámara, física o simulación global.
5. Variación determinista por semilla o por estado cuando ayude a evitar repetición sin introducir ruido visual.

## 3. Recursos reutilizables con licencias identificables

La búsqueda no encontró un juego comercial completo de este estilo cuyo repositorio de arte y animación esté liberado íntegramente como CC0. Sí hay fuentes de materiales, herramientas y sonidos. La licencia se verifica por recurso/archivo, no por el nombre del sitio.

| Fuente | Evidencia de licencia/alcance | Posible uso | Estado para el proyecto |
|---|---|---|---|
| [ambientCG — Clay 001](https://ambientcg.com/view?id=Clay001) | El sitio declara sus recursos bajo CC0, incluso para uso comercial sin atribución. La página ofrece mapas PBR y varios tamaños. | Arcilla, barro, superficies minerales y prototipos de material. | Candidato CC0; revisar el archivo y su metadata al descargar. |
| [CC0 Textures — Clay 001](https://cc0-textures.com/t/cc0t-clay-001) | La ficha declara dedicación al dominio público / CC0. | Material de arcilla para pruebas. | Candidato CC0; conservar URL y evidencia de la ficha. |
| [Material Maker](https://github.com/RodZill4/material-maker) | Repositorio MIT; herramienta de materiales procedurales basada en Godot. La página del proyecto ofrece exportación a Godot, Unity y Unreal. La distribución de itch.io identifica código MIT y assets CC0. | Crear materiales propios de papel, cartón, arcilla, madera, membrana y superficies minerales. | Herramienta prioritaria para evaluación; no descargada ni instalada. Comprobar requisitos y memoria antes de decidir. |
| [3DTextures — Clay 001](https://3dtextures.me/2021/09/01/clay-001/) | La página describe mapas Diffuse, Normal, Displacement, Roughness y AO, pero la página consultada no demuestra por sí sola una licencia CC0 inequívoca. | Referencia técnica/material de comparación. | No clasificar como libre para redistribución hasta localizar licencia explícita. |
| [ShareTextures](https://www.sharetextures.com/) | La página principal anuncia recursos gratuitos; debe comprobarse licencia y condiciones por descarga. | Papel, cartón, madera, telas y materiales. | Pendiente de verificación por asset; no asumir CC0 global. |
| [Kenney](https://kenney.nl/support) | Kenney declara que los assets publicados en sus asset pages son dominio público CC0. | UI, iconos, objetos provisionales y placeholders. | Fuente CC0 general; revisar la página concreta y el contenido de cada pack. |
| [OpenGameArt — CC0 resources](https://opengameart.org/content/cc0-resources) | Colección etiquetada CC0; OpenGameArt contiene también recursos con otras licencias. | Sprites, animaciones, UI, sonidos y placeholders. | Usar únicamente fichas que indiquen CC0 y guardar evidencia individual. |
| [Freesound](https://freesound.org/help/faq/) | La plataforma permite CC0, CC BY y CC BY-NC; la licencia depende del archivo subido por cada usuario. | Grabaciones de naturaleza, texturas de materiales, agua, aire, fricción y ambientes. | Muy útil para búsqueda selectiva; filtrar CC0 o CC BY compatible. Excluir BY-NC de cualquier distribución comercial potencial. Verificar procedencia y riesgo de material subido sin autorización. |
| [Sonniss — Game Audio GDC Bundle](https://gdc.sonniss.com/) | El bundle 2026 ofrece licencia mundial, no exclusiva, libre de regalías para uso en proyectos audiovisuales/juegos, con términos propios. No equivale a CC0 y no permite redistribuir los archivos de audio como librería independiente. | Efectos grabados por diseñadores de sonido, ambientes, criaturas, pasos y materiales. | Candidato de biblioteca con licencia específica; leer y archivar los términos exactos antes de cualquier descarga/uso. No descargado. |

### Reglas de selección

- **CC0:** opción preferida para assets reutilizables y redistribuibles dentro del juego, conservando la ficha de procedencia.
- **CC BY:** puede ser compatible si se puede cumplir la atribución y mantener el registro.
- **CC BY-SA:** requiere revisar obligaciones de compartir adaptaciones bajo la misma licencia; no asumir compatibilidad.
- **CC BY-NC:** excluir de la ruta de distribución comercial o futura monetización.
- **MIT/Apache/GPL:** son licencias de código, no autorizan automáticamente modelos, texturas, audio, fuentes ni otros assets que estén en el mismo repositorio.
- Si no se puede demostrar licencia para el archivo concreto, queda como referencia/ideas solamente.

No se autoriza ninguna descarga, clonación, instalación, pago o conexión por esta investigación. Hace falta aprobación del PO antes de ejecutar esos pasos.

## 4. Dirección sonora: criterio solicitado por el PO

### Requisito de experiencia expresado por el PO

El PO no está satisfecho con la identidad sonora usada hasta ahora en algunos efectos generados por Claude: pitidos, tonos electrónicos fácilmente reconocibles, patrones repetidos y sonidos que no se sienten naturales. Los percibe como monótonos, artificiales y molestos. La solución no es sustituir todos los sonidos por grabaciones realistas, sino construir una paleta con personalidad, contexto, variación y confort.

**Criterio aceptado como dirección por el PO (2026-12-19):** evitar que pitidos sintéticos, blips, tonos ascendentes/descendentes o motivos sonoros genéricos se conviertan en el recurso por defecto. Se pueden usar sonidos electrónicos si su fuente, función y contexto lo justifican, pero no deben dominar la identidad.

### Principios de diseño sonoro propuestos

1. **Identidad por material y acción:** papel, madera, arcilla, metal, piedra, membrana, gel, agua, aire y organismos tienen familias sonoras diferentes.
2. **Orgánico no significa ruido aleatorio:** usar capas controladas, transitorios suaves, resonancias, respiración, burbujeo, fricción, vibración y microvariaciones coherentes.
3. **Variación sin repetición obvia:** varias tomas o variantes por evento; pequeñas diferencias de tono, duración, envolvente, filtro, velocidad y espacialización; evitar que una misma muestra se repita con el mismo intervalo.
4. **Sonido vinculado a causalidad:** el efecto debe corresponder al contacto, masa, velocidad, superficie, tamaño, hábitat, distancia y estado del objeto.
5. **Ambientes vivos:** capas de fondo que cambien según hábitat, hora, clima, actividad biológica, profundidad y proximidad.
6. **Criaturas con firma propia:** vocalizaciones y llamadas construidas desde su anatomía, tamaño, medio y conducta; no usar el mismo pitido para especies diferentes.
7. **Interfaz discreta:** feedback de botones y menús breve, táctil y de bajo brillo auditivo; priorizar clics amortiguados, papel, madera, pequeños mecanismos o aire, según el diseño del control.
8. **Música con espacio:** no rellenar cada silencio; usar motivos, timbres y dinámicas que acompañen descubrimiento, misterio y escala.
9. **Accesibilidad y mezcla:** control por categorías (UI, ambiente, criaturas, música, efectos), límites de picos, evitar fatiga y ofrecer reducción/silencio de señales repetitivas.
10. **Prueba auditiva obligatoria:** los tests headless verifican que el audio no crashee y que buses/players existan; no pueden aprobar calidad, confort ni naturalidad.

### Sistema técnico recomendado para el futuro

- Crear un catálogo de eventos sonoros semánticos (por ejemplo: `ui.focus`, `ui.confirm`, `material.paper.contact`, `organism.move`, `water.bubble`, `discovery.new_species`) en lugar de llamar a sonidos arbitrarios desde cada script.
- Definir perfiles por material/organismo/hábitat con capas, rangos y variantes.
- Elegir variantes de forma determinista cuando la repetibilidad de una semilla sea importante; usar una variación controlada y registrada para evitar repetición audible.
- Separar el sonido de UI, ambiente, criaturas, música, cinemática y feedback de interacción en buses con volumen independiente.
- Añadir enfriamiento/anti-repetición por evento y límites de densidad sonora para evitar que muchas entidades saturen la mezcla.
- Conservar compatibilidad con el hardware objetivo: streaming y formatos comprimidos para recursos largos; muestras cortas ligeras para eventos frecuentes; no generar cientos de voces simultáneas.
- La arquitectura actual de buses y reproductores de 010A.6.1 se conserva como base técnica pendiente de escucha; no demuestra que el diseño sonoro ya sea aceptable.

### Referencia Spore y límites

El repositorio privado [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos) es una referencia principal para estudiar organización, categorías y comportamiento de audio de Spore cuando los archivos y metadatos correspondientes estén disponibles. No se copiarán ni extraerán sonidos, música, voces, samples ni bancos propietarios de Spore para el juego, el repositorio público, builds o ZIP.

El README actual del repositorio privado indica que los ZIP originales P1/P2 se mantienen sin modificar, que los manifiestos deben contener SHA-256/CRC32 y que los estudios se guardan aparte de los originales. En esta revisión se confirmó el README y el propósito/privacidad del repositorio, pero no se verificó el inventario real de archivos de audio ni la presencia de un banco de sonidos concreto. No se inventa un inventario. Si el PO incorpora material adicional, primero se catalogará su procedencia y se delimitará qué se puede estudiar sin redistribuirlo.

Las nueve referencias de audio externas mencionadas anteriormente siguen sin identificadores exactos recuperados y no son propiedad del PO: no se copian, samplean, editan ni incorporan.

## 5. Relación con 010A

010A sigue siendo la fase de identidad global y experiencia. El sonido se integra en el mismo criterio que la materialidad visual:
- botón presionado = respuesta táctil breve, no pitido por defecto;
- transición/carga = sonido ligado al movimiento y al montaje de elementos;
- cinemática = paisaje sonoro y música que acompañen la escena sin saturarla;
- HUD = señales discretas y diferenciadas por prioridad;
- mundo = materiales y ecosistemas con comportamiento sonoro propio.

La siguiente revisión de 010A debe incluir un inventario de eventos repetidos, sonidos temporales y sonidos finales; cada evento tendrá estado (temporal, candidato, aprobado), fuente, licencia, categoría de bus, variaciones, condiciones de reproducción y prueba auditiva.

## 6. Próximas acciones

1. Continuar con el rediseño de botones y paneles en PR #39: espesor visual, capas, sombras de contacto, respuesta de presión y materiales diferenciados.
2. Inspeccionar y mejorar fondos, pantallas de carga y transiciones sin fingir progreso de carga.
3. Revisar las cinemáticas con el principio híbrido: esculturas/materialidad artesanal digital, poses retenidas selectivas y cámara suave.
4. Auditar el sonido actual por evento; marcar como temporales los pitidos repetitivos que no tengan justificación.
5. Preparar una pequeña prueba de concepto sonora con sonidos originales/procedurales o fuentes verificadas, sin sustituir aún los recursos del proyecto.
6. Recuperar, cuando sea posible, el inventario de audio del repositorio privado sin copiar ningún archivo propietario.
7. Antes de considerar 010A completa: prueba auditiva real en PC y Android, revisión de accesibilidad y comprobación de rendimiento.

## 7. Fuentes consultadas

- The Midnight Walk — Venice Immersive: https://www.labiennale.org/en/cinema/2025/venice-immersive/midnight-walk
- The Midnight Walk — PlayStation Blog, proceso de escultura y escaneo: https://blog.playstation.com/?p=396255
- The Midnight Walk — Inside Unreal, charla de MoonHood: https://www.youtube.com/watch?v=BFoPdQlTYaY
- Harold Halibut — entrevista técnica de Cartoon Brew: https://www.cartoonbrew.com/tech/behind-the-scenes-of-harold-halibut-a-handcrafted-stop-motion-inspired-video-game-241868.html
- Papetura — proceso de creación del estudio: https://petums.com/papetura/
- Material Maker — repositorio y licencia: https://github.com/RodZill4/material-maker
- Material Maker — sitio oficial: https://materialmaker.org/
- ambientCG — Clay 001 y licencia CC0: https://ambientcg.com/view?id=Clay001
- CC0 Textures — Clay 001: https://cc0-textures.com/t/cc0t-clay-001
- 3DTextures — Clay 001: https://3dtextures.me/2021/09/01/clay-001/
- Freesound — FAQ/licencias por archivo: https://freesound.org/help/faq/
- Sonniss — GDC Game Audio Bundle: https://gdc.sonniss.com/
- Sonniss — licencia GDC 2026: https://sonniss.com/gdc-bundle-license/
- Kenney — soporte/licencia de assets: https://kenney.nl/support
- OpenGameArt — recursos CC0: https://opengameart.org/content/cc0-resources

**Nota de trazabilidad:** las licencias y páginas se revisaron el 2026-12-19. Antes de incorporar un archivo se debe volver a comprobar su ficha, términos y metadata en la versión descargada. La investigación no equivale a aprobación de integración.
