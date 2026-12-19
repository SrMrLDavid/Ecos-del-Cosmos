# Herramientas de producción y bibliotecas de recursos

**Actualización documental:** 2026-12-18.  
**Origen:** consolidación del informe R-22 (investigación inicial con corte 2026-12-15) y priorización para la dirección artesanal actual.  
**Estado general:** investigadas/propuestas; ninguna instalada, contratada, conectada ni probada en el hardware del PO por este documento.

## Regla para escoger herramientas

La cadena principal del juego sigue siendo Godot 4.7.2. Las herramientas externas producen fuentes y recursos; la integración jugable, las escenas, los menús, las interacciones y la experiencia final deben funcionar dentro de Godot.

Preferimos:
1. aplicaciones libres/locales y formatos abiertos;
2. exportación sin pagos inesperados;
3. resultados editables, no cajas negras;
4. derechos comerciales y de modificación claros;
5. requisitos razonables para el PC antiguo;
6. alternativas en caso de que una herramienta deje de estar disponible.

Una aplicación gratuita no convierte automáticamente sus modelos, plugins, packs, datos de entrenamiento o resultados en recursos libres.

## Autorización obligatoria antes de descargar o instalar

**No descargar, clonar, instalar, ejecutar instaladores, añadir addons, conectar cuentas/servicios, aceptar términos, pagar ni subir archivos a una herramienta externa sin autorización previa y expresa del PO para esa herramienta y ese propósito.** La investigación documental puede consultar páginas públicas y describir opciones sin descargar sus paquetes.

Antes de solicitar autorización, presentar una ficha breve con: nombre y URL oficial; qué problema del proyecto resolvería; versión exacta; tamaño y requisitos; sistema operativo; dependencias; licencia del programa, addons, modelos y recursos; términos comerciales/privacidad si es servicio web; qué se descargará y desde dónde; destino previsto; riesgos de seguridad y compatibilidad; alternativa sin instalación. La autorización debe identificar herramienta, versión/fuente y alcance permitido. Si cambian la versión, el origen, los términos o el tipo de descarga, volver a consultar.

La autorización para descargar no equivale a permiso para integrar, publicar, redistribuir o incluir el resultado en el ZIP del juego. La adopción requiere su propia revisión de licencia, procedencia, pruebas y aceptación.

## 1. Arte 2D, pintura y preparación de imágenes

| Herramienta | Uso previsto | Ventajas | Límites / comprobación pendiente |
|---|---|---|---|
| [Krita](https://krita.org/) | Concept art, ilustración, pintura de materiales, storyboards, organismos y texturas. | Libre/open source; trabajo por capas y pinceles; útil para crear arte original. | Probar el rendimiento en el PC disponible y definir formatos de intercambio. |
| [GIMP](https://www.gimp.org/) | Máscaras, transparencia, atlas, recorte, composición y retoque. | Libre/open source; complementa Krita. | No sustituye al programa de pintura principal; comprobar plugins necesarios. |
| [Inkscape](https://inkscape.org/) | Iconos, símbolos de especies, diagramas, mapas y gráficos vectoriales. | Vectorial y open source; exportación SVG/PNG. | Preparar escala y rasterización coherente con Godot. |
| [Photopea](https://www.photopea.com/) | Retoque puntual en navegador, PSD y máscaras. | Puede abrir formatos comunes sin instalar un programa pesado. | Servicio web, no base local del proyecto; revisar privacidad, anuncios y condiciones antes de subir imágenes sensibles. |
| [Canva — quitafondos](https://www.canva.com/es_es/funciones/quitar-fondo-imagen/) | Quitar fondo a imágenes de referencia cuando proceda. | Operación sencilla. | La página consultada hablaba de prueba gratuita y uso ilimitado de pago; cupo gratuito y condiciones comerciales deben comprobarse antes de depender de ella. No se considera una solución gratuita ilimitada. |

## 2. Modelado 3D y geometría

| Herramienta | Uso previsto | Ventajas | Límites / comprobación pendiente |
|---|---|---|---|
| [Blockbench](https://www.blockbench.net/) | Modelos low-poly, accesorios, piezas, UV, texturas y animación sencilla. | Curva de entrada accesible; útil para prototipos y recursos ligeros. | No reemplaza escultura orgánica, retopología ni rigging avanzado. Probar exportación a Godot. |
| [Wings 3D](https://www.wings3d.com/) | Modelado poligonal estático y UV. | Alternativa ligera para el PC antiguo. | No es un paquete de animación; probar driver y exportación. |
| [Blender](https://www.blender.org/) | Escultura, retopología, UV, materiales, rigging, animación 3D, cámaras y composición. | Paquete libre muy completo; el otro equipo del PO puede ser candidato. | La versión actual pide GPU/OpenGL y memoria por encima de lo que debemos asumir para la Radeon HD 4300/4500. No instalar en el PC antiguo sin evaluación previa. Investigar versión compatible en el otro PC cuando se conozcan sus especificaciones. |
| [Godot 4.7.2](https://godotengine.org/) | Ensamblar, animar, iluminar, presentar y probar los recursos finales. | Motor oficial y entorno de integración real. | No se debe forzar a ser un DCC completo; para geometría compleja se apoya en herramientas externas. |

## 3. Materiales y texturas

| Herramienta / fuente | Uso previsto | Licencia/condición |
|---|---|---|
| [Material Maker](https://www.materialmaker.org/) | Materiales procedurales para cartón, papel, plastilina, madera, roca, piel, membranas y superficies biológicas. | Revisar versión y licencia de los recursos/presets que se importen; los materiales creados por nosotros deben quedar editables. |
| [Poly Haven](https://polyhaven.com/) | Texturas, HDRI y modelos para referencia/producción. | La biblioteca se presenta bajo CC0; registrar el recurso concreto y conservar su procedencia. |
| [ambientCG](https://ambientcg.com/) | Materiales PBR y superficies para prototipos o bases de trabajo. | CC0 1.0 según la biblioteca; guardar ficha del material y su identificador. |
| [Quaternius](https://quaternius.com/) | Modelos y packs de prototipo. | Comprobar la licencia QAL y los términos del paquete descargado; no revender el archivo como asset independiente. |
| [Kenney](https://kenney.nl/assets) | Prototipos, interfaces, modelos, iconos y sonidos. | Muchos packs son CC0, pero la licencia se verifica por pack, no por el nombre del sitio. |

La dirección artística final no debe convertirse en una mezcla de packs genéricos. Los recursos externos pueden servir de base técnica, placeholders o prototipos; los recursos finales tienen que integrarse con la identidad artesanal y con los créditos.

## 4. Animación 2D/3D y cinemáticas

| Herramienta | Uso previsto | Límites / condición |
|---|---|---|
| [OpenToonz](https://opentoonz.github.io/) | Animación 2D dibujada, composiciones y secuencias para cinemáticas. | Investigar flujo de exportación y compatibilidad de formatos con Godot. |
| [Pixelorama](https://orama-interactive.itch.io/pixelorama) | Spritesheets, pequeños efectos y animación cuadro a cuadro. | Complementaria; no define el estilo visual de todo el juego. |
| Blender | Rigging, animación 3D, cámaras y composición. | Condicionado al hardware disponible. |
| [Mixamo](https://www.mixamo.com/) | Probar animaciones humanoides cuando una etapa lo necesite. | Es una herramienta orientada a personajes humanoides; no resuelve cuerpos blandos, peces, tentáculos o anatomías múltiples. Revisar términos Adobe vigentes antes de usar en una entrega. No será nuestra única solución. |
| Godot AnimationPlayer/AnimationTree + animación procedural | Animación jugable, mezcla, estados y eventos en runtime. | Debe ser el sistema final de integración. Para criaturas no humanoides, estudiar FABRIK, IK y cadenas con implementación compatible con el hardware. |

## 5. Audio, música y vídeo

| Herramienta | Uso previsto | Limitaciones |
|---|---|---|
| [LMMS](https://lmms.io/) | Composición musical y secuenciación. | Exportar formatos compatibles; la mezcla final se valida dentro del juego. |
| [Surge XT](https://surge-synthesizer.github.io/) | Síntesis de sonidos, ambientes y timbres originales. | Crear bibliotecas de presets propias y registrar licencias de cualquier preset externo. |
| [Audacity](https://www.audacityteam.org/) | Edición, análisis, recorte, normalización y limpieza de audio. | No sustituye el diseño sonoro interactivo en Godot. |
| [Kdenlive](https://kdenlive.org/) | Montaje de cinemáticas, trailers, diarios de desarrollo y vídeo de referencia. | Vídeo prerenderizado no reemplaza cinemáticas jugables/cámara de juego cuando se necesita interactividad. |

## 6. Pruebas y automatización

| Herramienta | Uso previsto | Estado |
|---|---|---|
| [GdUnit4](https://github.com/godotengine/gdUnit4) | Tests unitarios/integración en GDScript y pruebas de escenas. | Candidato; evaluar instalación, compatibilidad con Godot 4.7.2 y uso en CI antes de adoptarlo. |
| Godot headless y pruebas propias | Determinismo, datos, herencia, simulación, guardado y regresiones. | Mantener como base obligatoria, incluso si se incorpora un framework. |
| Herramientas de perfilado Godot | FPS, memoria, tiempo de scripts, draw calls, recursos y carga por escena. | Medir PC antiguo y Moto G54; no cerrar una entrada con estimaciones. |

## 7. Modelos 3D generativos y servicios de IA

Los servicios de imagen-a-3D pueden crear borradores, pero no deben ser una dependencia del pipeline final. Separar siempre:
- licencia del código de la aplicación;
- licencia de pesos/modelo;
- licencia de imágenes de entrada y datos de entrenamiento;
- derechos de salida, uso comercial, privacidad y exportación;
- restricciones territoriales y límites gratuitos.

### Evaluación resumida de candidatos del informe R-22

- **Tripo Studio:** hubo contradicciones entre páginas oficiales sobre derechos, privacidad y uso comercial en el nivel gratuito. No usar recursos de producción hasta aclarar por escrito los términos aplicables.
- **TripoSR:** código/pesos publicados con MIT según el repositorio estudiado, pero la licencia de los resultados y de los datasets requiere comprobación; la VRAM citada (~6 GB) no encaja con el PC antiguo.
- **Hunyuan3D-2:** licencia comunitaria con restricciones territoriales y condiciones de redistribución; no asumir que un recurso se puede publicar en todos los mercados.
- **Stable Fast 3D:** licencia de comunidad con condiciones de ingresos/uso y acceso a pesos; revisar términos completos.
- **TRELLIS:** hardware NVIDIA exigente (la documentación estudiada pedía 16 GB VRAM); no candidato para el equipo actual.
- **rembg:** código MIT no significa que todos los modelos sean MIT. El modelo predeterminado y cada alternativa tienen licencias propias; no asumir uso comercial del modelo sin leer su licencia.

Ninguna de estas herramientas se ha instalado o probado por este documento. Si no hay una solución adecuada gratuita/legal/compatible, preferir trabajo manual en Krita/Blockbench/Godot y código procedural propio.

## 8. Prioridad práctica para el proyecto

**010A, primero:** Godot + Krita/Inkscape/GIMP + Penpot para diseñar/organizar la interfaz + Material Maker para superficies originales. Kdenlive y OpenToonz se reservan para la narrativa/cinemática si resultan útiles. Las pantallas finales siguen siendo escenas Godot funcionales.

**010B, después:** Blockbench/Wings 3D para piezas simples; Blender solo si el otro equipo lo soporta; Godot para rigs/animación jugable; GdUnit4 y pruebas propias para regresiones. Beehave y fuentes de animación procedural se evalúan como componentes técnicos.

**Principio de accesibilidad:** no exigir una herramienta pesada para cada tarea. Mantener formatos de intercambio y una ruta alternativa ligera. Ninguna herramienta se descarga, clona, instala, paga, ejecuta o conecta sin autorización previa y expresa del PO, conforme a la sección «Autorización obligatoria antes de descargar o instalar».

## 9. Registro

Esta ficha consolida el trabajo del informe R-22 que existe como PR #28 en borrador. Antes de aceptar cambios en el PR antiguo, comparar contenido, fechas y fuentes para evitar mantener dos listas divergentes.

**Estado:** selección inicial de herramientas; aprobación e instalaciones pendientes del PO.
