# R-22 — Investigación de herramientas gratuitas para la producción integral

**Fecha de corte:** 2026-12-15  
**Responsable:** ChatGPT  
**Estado:** investigación entregada; stack propuesto y pendiente de aprobación del PO.  
**Objetivo:** identificar herramientas útiles para arte 2D/2.5D/3D, modelado, materiales, animación, audio, escenas, menús, cinemáticas, IA, programación y pruebas.  
**Contexto técnico:** Ecos del Cosmos usa Godot 4.7.2, renderer Compatibility, tiene como referencia móvil un Moto G54 y debe seguir funcionando en un PC antiguo con AMD Radeon HD 4300/4500.  
**Cambios de juego:** ninguno. No se instaló, contrató, conectó ni ejecutó ninguna herramienta; no se importaron assets.

## 0. Conclusión ejecutiva

No es posible garantizar que un servicio privado alojado en la web sea gratuito para siempre. El proveedor puede cambiar sus planes, reducir créditos, bloquear descargas, modificar derechos o retirar el nivel gratuito. Por ello, la base sostenible debe estar formada por **programas libres/open source que podamos ejecutar localmente**, sin pagar por cada generación. Los servicios de IA con cuota renovable son aceleradores opcionales, nunca dependencias del proyecto.

También hay que separar cuatro licencias diferentes: (1) licencia del programa, (2) licencia de pesos/modelos de IA, (3) licencia del asset de entrada, y (4) derechos/condiciones del resultado. Que una aplicación sea open source no significa que todos sus modelos, datos o resultados tengan automáticamente esa misma licencia.

### Stack propuesto para Ecos del Cosmos

| Necesidad | Herramienta prioritaria | Uso |
|---|---|---|
| Motor y ensamblaje | Godot 4.7.2 | Juego 3D, escenas, UI funcional, shaders, partículas, animación, audio e integración |
| Dibujo y concept art | Krita | Criaturas, plantas, escenarios, texturas pintadas, sprites y storyboards |
| Retoque y composición | GIMP | Máscaras, transparencia, atlas, composición y preparación de imágenes |
| Diseño vectorial | Inkscape | Iconos, símbolos de especies, diagramas, mapas y gráficos |
| 3D sencillo/low-poly | Blockbench | Modelos ligeros, UV, texturas y animaciones simples |
| Modelado poligonal ligero | Wings 3D | Mallas estáticas y UV; posible candidato al PC viejo |
| 3D complejo | Blender | Escultura, retopología, rigging, animación, Grease Pencil y composición; preferiblemente en el otro equipo si es compatible |
| Materiales | Material Maker | Materiales PBR/procedurales: cartón, papel, arcilla, madera, roca y membranas |
| Diseño de menús | Penpot | Maquetas visuales de HUD, menús, inventarios y paneles; Godot implementa la interfaz real |
| Animación 2D | OpenToonz | Secuencias dibujadas, animación tradicional y composición |
| Animación de sprites | Pixelorama | Spritesheets, animación cuadro a cuadro y prototipos 2D |
| Música | LMMS | Composición y secuenciación |
| Síntesis de sonidos | Surge XT | Timbres originales, firmas sonoras y ambientes |
| Edición/análisis de audio | Audacity | Normalización, recorte, limpieza, análisis de picos y clipping |
| Montaje de vídeo | Kdenlive | Edición de cinemáticas de referencia, trailers y montaje audiovisual |
| Pruebas automatizadas | GdUnit4 | Tests GDScript, escenas, entradas simuladas e informes; instalar solo tras revisión |
| Assets CC0 | Poly Haven, ambientCG | Texturas, HDRI y modelos con licencia CC0 |
| Modelos gratuitos | Quaternius y Kenney | Recursos de prototipo; revisar licencia de cada paquete |

**Blender no se recomienda como instalación inmediata en la Radeon vieja.** La versión actual requiere OpenGL 4.3 y hardware AMD moderno; la familia Radeon HD 4300/4500 no pertenece a las arquitecturas AMD actuales compatibles. Blender 3.6 tiene requisitos gráficos más antiguos, pero eso no demuestra que vaya a funcionar bien. Se debe evaluar en el otro equipo del PO (especificaciones pendientes) o en una prueba aislada autorizada. Fuente oficial: https://www.blender.org/download/requirements/

## 1. Qué significa gratis y sostenible

| Tipo | Coste | Cuota renovable | Riesgo |
|---|---|---|---|
| Open source/local | Sin coste de licencia | No hace falta | Puede dejar de recibir desarrollo, pero las versiones publicadas siguen disponibles bajo su licencia |
| Asset CC0 | Sin coste | No | Debe verificarse que ese archivo concreto sea CC0 |
| Servicio web Free | Sin coste dentro de sus límites | Puede existir | El proveedor puede cambiar límites, privacidad o exportación |
| IA local con pesos descargados | Sin pago por llamada | No | Requiere GPU, RAM, almacenamiento y revisar licencia de pesos/resultados |
| Cliente open source de IA | Aplicación gratuita | Depende del proveedor | La inferencia/API puede ser de pago; cliente gratis no equivale a IA gratis |

## 2. Arte 2D, imágenes y texturas pintadas

### Krita — recomendada
https://krita.org/  
Aplicación libre/open source para ilustración digital, pintura, concept art, pinceles, capas, máscaras y animación 2D. Serviría para diseñar organismos, siluetas, fondos, mapas, sprites, storyboards y texturas artesanales. La licencia GPL permite estudiar y modificar el programa; los derechos de cada imagen creada dependen de su contenido y de los recursos externos utilizados.

### GIMP — recomendada
https://www.gimp.org/  
Editor libre de imágenes para retoque, composición, máscaras, transparencias, atlas, preparación de texturas y recursos 2D. Complementa a Krita: no hace falta elegir solo uno.

### Inkscape — recomendada
https://inkscape.org/  
Editor vectorial open source para iconos, logotipos, símbolos de especies, mapas, diagramas y elementos de interfaz exportables a SVG/PNG.

### Pixelorama — complementaria
https://pixelorama.org/  
Editor open source de pixel art y animación cuadro a cuadro; permite capas, onion skin, spritesheets y GIF/video. Aunque el proyecto no será pixel art, es útil para prototipos, pequeños efectos, iconos o animaciones específicas.

## 3. Modelado 3D y 2.5D

### Blockbench — primera herramienta 3D para evaluar
https://blockbench.net/  
Gratuito y open source. Modelado low-poly, UV, pintura de textura, animación por keyframes y formatos de exportación útiles. Es más accesible que Blender para crear objetos, estructuras, prototipos de criaturas y recursos estilizados de baja complejidad. No reemplaza una herramienta de escultura orgánica, retopología avanzada o rigging completo.

### Wings 3D — opción de modelado ligero
https://www.wings3d.com/  
Modelador poligonal open source, con UV mapping y requisitos publicados de OpenGL 2.1 para Windows. No tiene herramientas de animación. Es un candidato útil para probar en el PC viejo, siempre que la instalación y el controlador funcionen correctamente.

### Blender — paquete 3D integral, condicionado al hardware
https://www.blender.org/  
GPL, gratuito y open source. Modelado, escultura, retopología, UV, texturas, materiales, rigging, animación, Grease Pencil, cámaras, composición y render. Es el paquete más completo de esta selección, pero sus requisitos actuales superan lo que debemos asumir de la Radeon antigua. Conviene usarlo en el otro equipo del PO, tras conocer GPU/VRAM/RAM, o evaluar una versión antigua en copia aislada.

### Escenas 2.5D
No hace falta incorporar otro motor: podemos obtener una presentación 2.5D dentro de Godot mediante cámaras ortográficas, planos a distintas profundidades, capas, geometría simple, sombras y composición tipo diorama. La visión maestra sigue siendo un juego 3D continuo; el 2.5D sería una técnica artística puntual.

## 4. Materiales, superficies y bibliotecas de assets

### Material Maker
https://www.materialmaker.org/  
Herramienta open source para crear materiales procedurales mediante nodos y exportarlos como texturas PBR. Es especialmente interesante para la dirección artesanal: cartón, papel, plastilina, telas, madera, minerales, membranas y superficies orgánicas. La compatibilidad y la licencia de la versión exacta se revisan antes de incluirla en el flujo estable.

### Poly Haven
https://polyhaven.com/  
Biblioteca de modelos, texturas PBR y HDRI bajo CC0; no exige cuenta para descargar. Puede aportar bases y referencias que luego se estilizan, en lugar de llenar el juego de recursos fotorrealistas inconexos.

### ambientCG
https://ambientcg.com/  
Assets descargables bajo CC0 1.0: materiales, superficies, HDRI y otros recursos. La licencia permite uso comercial y modificación; guardar la ficha/licencia del asset concreto en el registro de procedencia.

### Quaternius
https://quaternius.com/  
Modelos, packs y recursos para videojuegos. La licencia QAL v1.0 (consultada en la web oficial) permite uso personal, educativo y comercial, sin regalías ni atribución obligatoria, pero prohíbe revender/redistribuir los archivos como assets independientes. Revisar la licencia del pack exacto y conservar copia de sus términos.

### Kenney
https://kenney.nl/assets  
Biblioteca útil de prototipos, modelos, interfaces, sprites y sonidos. Muchos packs son CC0, pero no asumir que todo el catálogo comparte una licencia; comprobar y archivar la licencia de cada paquete.

**Regla artística:** usar packs como referencias, bases o prototipos. Los recursos finales deben adaptarse a una dirección artística coherente, no formar un collage de estilos.

## 5. Animación 2D/3D y estilo stop-motion

### OpenToonz
https://opentoonz.github.io/  
Software de animación 2D open source para dibujo, entintado, composición y secuencias tradicionales. Buena alternativa gratuita para cinemáticas dibujadas, secuencias artesanales y piezas de transición.

### Synfig
https://www.synfig.org/  
Animación 2D vectorial open source con interpolación de movimiento. Alternativa para gráficos y secuencias vectoriales; no sustituye a una herramienta 3D.

### Mixamo
https://helpx.adobe.com/co/creative-cloud/faq/mixamo-faq.html  
Adobe indica que Mixamo es gratuito con Adobe ID y puede utilizarse en juegos personales y comerciales. Es una solución para humanoides bípedos y no resuelve bien criaturas de anatomías no humanas: células, peces, cuadrúpedos, tentáculos, alas, seis o más extremidades o cuerpos blandos. La página/FAQ debe revisarse de nuevo antes de usar animaciones en una entrega comercial.

### Stop motion sin prerenderizar todo el juego
La sensación stop-motion se puede construir en el runtime de Godot mediante poses retenidas/keyframes escalonados, por ejemplo una cadencia visual de 12–15 poses por segundo en movimientos seleccionados. La locomoción que requiera control preciso puede mantenerse más fluida. No hay que aplicar el efecto a todos los movimientos por igual.

Para la identidad artesanal propuesta:
- Krita/GIMP crean texturas con bordes, fibras, huellas, pinceladas y variaciones.
- Material Maker crea patrones y mapas de rugosidad/relieve.
- Blockbench/Blender producen la geometría.
- OpenToonz sirve para secuencias 2D y storyboards; Blender para 3D si el equipo puede ejecutarlo.
- Godot implementa las animaciones jugables y los menús interactivos.

## 6. Menús, HUD, diseño de interfaz y escenas

### Penpot
https://penpot.app/pricing  
Herramienta open source de diseño UI/UX. Su plan cloud Professional aparece a $0 por usuario/mes, con funciones de diseño completas. También puede autoalojarse, pero el servidor y mantenimiento corren por cuenta del usuario. Útil para prototipar menú principal, opciones, pausa, inventario, mapas, diario de especies, panel de linaje y HUD.

**Importante:** Penpot diseña la interfaz, no crea por sí mismo una interfaz de juego funcional. La implementación de botones, navegación, animaciones e integración de partida seguirá en Godot.

### LDtk y Tiled — solo si aparece una etapa 2D
https://ldtk.io/  
https://www.mapeditor.org/  
Editores open source de niveles 2D con datos exportables. No son prioridad para el mundo 3D continuo actual; podrían usarse en minijuegos o prototipos específicos.

## 7. Audio y música

### Audacity
https://www.audacityteam.org/  
Editor/analizador gratuito y open source para grabación, limpieza, recorte y normalización. Es importante para la situación actual de E007: medir picos, buscar clipping, comparar loudness y equilibrar efectos, ambientes y música antes de añadir más firmas sonoras.

### LMMS
https://www.lmms.io/  
DAW gratuito y open source para composición, secuenciación, capas e instrumentos. Puede utilizarse para música original y bases ambientales.

### Surge XT
https://surge-synthesizer.github.io/  
Sintetizador open source para crear timbres, texturas sonoras, pulsos y firmas por especie/linaje. La FAQ del proyecto permite utilizar comercialmente la música, sonidos y samples creados con el sintetizador. Sus requisitos publicados incluyen 4 GB de RAM.

**Flujo recomendado:** sintetizar/crear con Surge XT y LMMS, limpiar y medir con Audacity, integrar formatos ligeros en Godot. Las recetas, parámetros y semillas de audio deben conservarse para reproducibilidad.

## 8. Edición de cinemáticas y vídeo

### Kdenlive
https://kdenlive.org/  
Editor de vídeo open source (GPL) con múltiples pistas, títulos, transiciones, filtros, subtítulos y montaje. Útil para hacer pruebas de cinemáticas, trailers internos, referencias y montaje de secuencias. Las transiciones principales del juego deben seguir siendo interactivas y controladas por Godot cuando sea necesario mantener continuidad de mundo/partida.

## 9. IA con cuotas gratuitas renovables (complementos, no base)

Los límites de esta sección son instantáneas publicadas y consultadas al 15-dic-2026. Los proveedores pueden modificarlas sin garantizar que duren permanentemente.

### Leonardo.Ai — concepto e imágenes de referencia
https://leonardo.ai/pricing  
Plan gratuito publicado: 150 tokens diarios, reinicio cada 24 horas. Los costes en tokens dependen de modelo, resolución y herramienta. Según su documentación, Leonardo conserva la propiedad de las generaciones Free, pero el usuario recibe una licencia perpetua, mundial, no exclusiva y royalty-free que incluye uso comercial. Las salidas no son exclusivas. El modo privado está disponible para usuarios gratuitos; activarlo antes de producir referencias sensibles/no públicas.  
Fuentes: https://intercom.help/leonardo-ai/en/articles/8044033-token-usage ; https://intercom.help/leonardo-ai/en/articles/8044018-commercial-use-and-ownership ; https://intercom.help/leonardo-ai/en/articles/8044029-private-public-images

**Uso recomendado:** moodboards, siluetas alternativas, paletas, referencias de materiales y exploración visual. No depender de Leonardo para diseños principales exclusivos.

### Meshy — borradores 3D
https://www.meshy.ai/  
Plan Free publicado: 100 créditos mensuales, que se reinician el día 1 a las 00:00 UTC; hasta 10 descargas/mes solo para modelos sin texturizar generados con Meshy 6 Lite. No se descargan desde Free los modelos texturizados ni las salidas de los modelos/funciones superiores indicados en su tabla. Los resultados Free usan CC BY 4.0, por lo que requieren atribución y registro.  
Fuentes: https://help.meshy.ai/en/articles/15696428-what-is-included-on-the-free-plan ; https://docs.meshy.ai/en/webapp/pricing

**Uso recomendado:** blockouts y pruebas de forma, no activos finales texturizados.

### Adobe Firefly — complemento de imagen
https://www.adobe.com/products/firefly/plans.html  
Adobe ofrece a los usuarios gratuitos generaciones diarias limitadas, pero la cantidad exacta no es una cuota fija verificable y puede cambiar. No lo usar como dependencia estable.  
Fuente: https://helpx.adobe.com/creative-cloud/apps/generative-ai/generative-credits-faq.html

### GitHub Copilot Free — ayuda limitada de código
https://github.com/features/copilot/plans  
Plan Free publicado con 2.000 completados de código al mes y límites de chat/agente. Es un complemento de autocompletado/segunda opinión, no un agente ilimitado ni sustituto de Claude/ChatGPT.

### Servicios no recomendados como dependencia
- Ideogram: para nuevas cuentas la documentación vigente muestra cero créditos gratuitos salvo elegibilidad heredada de determinadas cuentas antiguas; no recomendar para una cuenta nueva. https://docs.ideogram.ai/plans-and-billing/available-plans
- Hyper3D/Rodin: las vistas previas gratuitas no equivalen a una cuota mensual fiable de exportaciones. https://hyper3d.ai/pricing
- LTX Desktop: aplicación open source, pero la generación local requiere GPU NVIDIA compatible y el uso de API puede ser de pago; no encaja con la Radeon antigua. https://github.com/Lightricks/LTX-Desktop
- TRELLIS.2: modelo abierto, pero el README pide Linux y GPU NVIDIA con al menos 24 GB de VRAM; no encaja en el hardware conocido. https://github.com/microsoft/TRELLIS.2
- ComfyUI: interfaz open source/local potente para workflows de imagen, vídeo, audio y 3D, pero los modelos consumen memoria, GPU y espacio; no instalar en el PC viejo sin conocer sus especificaciones. https://github.com/comfy-org/ComfyUI
- Roo Code: extensión gratuita/open source; la inferencia suele requerir un proveedor/API o modelo local. Extensión gratuita no significa modelo gratuito. https://github.com/RooCodeInc/Roo-Code/blob/main/apps/docs/docs/faq.md
- Continue: repositorio antiguo archivado/solo lectura; no recomendar como instalación nueva. https://github.com/continuedev/continue
- Google Gemini Code Assist for Individuals/Gemini CLI antiguos: Google anunció su transición a Antigravity en junio de 2026; no usar las cuotas antiguas como referencia de una nueva instalación. https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/

## 10. Programación, agentes y pruebas de Godot

### GdUnit4
https://github.com/godot-gdunit-labs/gdUnit4  
Plugin de pruebas open source MIT para Godot: tests de GDScript/C#, ejecución de escenas, simulación de entradas, mocks y reportes. La versión 7 declara soporte Godot 4.7–4.8; comprobar compatibilidad exacta con Godot 4.7.2 antes de activarlo. No instalar dentro del proyecto sin aprobación del PO y revisión de Claude.

### Clientes de agentes
Un cliente de código open source (Roo Code, Cline u otros) no incluye necesariamente un modelo gratuito. Si se conecta a una API, esa API puede cobrar. Si se conecta a un modelo local, la máquina necesita recursos. Las conexiones MCP o permisos de escritura al proyecto deben tratarse como cambios de seguridad: nunca conceder acceso completo sin entender qué puede leer, escribir o ejecutar el agente.

## 11. Compatibilidad específica y reglas del proyecto

1. Godot 4.7.2 sigue siendo el único motor oficial. No migrar el proyecto a Rosebud, GDevelop, Shiny Gen, Summer Engine u otros motores para aprovechar un nivel gratuito.
2. Usar GLB/glTF 2.0 como formato prioritario de intercambio 3D. Godot documenta glTF 2.0 como ruta recomendada. Fuentes: https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/exporting_3d_scenes.html y https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html
3. El PC viejo es objetivo de ejecución y condición de bajo rendimiento, no necesariamente equipo de autoría 3D avanzada. No asumir que pueda ejecutar Blender actual o modelos locales de IA.
4. El Moto G54 es dispositivo de validación del juego; no se propone utilizarlo para crear modelos.
5. La Radeon HD 4300/4500 limita Blender actual y generación local 3D. Las cifras de RAM registradas en documentación anterior no son consistentes; hay que pedir confirmación de RAM exacta y especificaciones del otro equipo antes de elegir versiones de Blender/IA local.
6. Cada recurso debe importar en Godot 4.7.2, cumplir presupuesto de geometría/textura/materiales y ser medido en el Moto G54 si afecta al rendimiento.
7. No enviar archivos internos, diseños inéditos, código privado, claves ni datos de cuenta a servicios externos sin aprobación del PO.
8. Los activos externos deben tener procedencia y licencia documentadas. Ninguna licencia se presume por el nombre de la biblioteca.

## 12. Flujo de producción propuesto

| Etapa | Trabajo | Herramientas | Salida |
|---|---|---|---|
| 1 | Concepto y anatomía | ChatGPT/Claude, Krita, Leonardo opcional | Hoja visual aprobada por PO |
| 2 | Preparar arte | Krita, GIMP, Inkscape | PNG/SVG/atlas/texturas |
| 3 | Modelar 3D inicial | Blockbench o Wings 3D | GLB/OBJ de prueba |
| 4 | Modelado complejo | Blender en equipo compatible | Malla, UV, materiales |
| 5 | Materiales | Material Maker, Krita/GIMP, CC0 assets | Texturas optimizadas |
| 6 | Rigging/animación | Blockbench, Blender/Mixamo donde aplique, Godot | Clips y esqueletos |
| 7 | UI/menús | Penpot para diseño; Godot para implementación | Escenas Control/Theme funcionales |
| 8 | Audio | Surge XT, LMMS, Audacity | Música y FX medidos |
| 9 | Cinemáticas | Godot + OpenToonz/Kdenlive según la secuencia | Introducción/transiciones |
| 10 | Validación | Godot, tests, PC y Moto G54 | Registro de pruebas, errores, FPS y memoria |

## 13. Aplicación a la dirección artesanal/stop-motion

Para la idea de cartón, papel, plastilina y la atmósfera de Little Nightmares:
- Krita/GIMP: pintar irregularidades, fibras, bordes rotos, huellas, manchas, costuras y detalles.
- Material Maker: crear roughness/normal/albedo procedural de papel, arcilla, madera, tela, minerales y materia orgánica.
- Blockbench/Blender: formas y siluetas estilizadas, detalles de escala y geometría.
- OpenToonz: secuencias 2D artesanales y storyboards.
- Godot: cámara, composición, niebla económica, luces compatibles, animación escalonada, UI y transiciones.
- Penpot/Inkscape: menús y símbolos; Godot los convierte en interfaces reales.

No conviene reducir todo a “plastilina” ni copiar directamente una película/juego. Cada material debe reforzar la biología, cultura o ambiente del lugar. Mantener movimientos fluidos donde la jugabilidad lo necesita y reservar las poses escalonadas para dar identidad.

## 14. Herramientas que recomiendo investigar/probar primero (no instaladas)

### Prioridad A — herramientas de uso cotidiano propuestas
Krita, GIMP, Inkscape, Blockbench, Wings 3D, Audacity, LMMS, Surge XT, Material Maker, OpenToonz y Penpot; más Poly Haven/ambientCG/Quaternius/Kenney como bibliotecas de assets sujetos a licencia.

### Prioridad B — condicionado al equipo o a prueba aislada
Blender, Kdenlive, Pixelorama y GdUnit4. Blender queda sujeto a las especificaciones del otro equipo y a la prueba de compatibilidad; GdUnit4 requiere revisión técnica de Claude.

### Prioridad C — servicios IA opcionales con cuotas
Leonardo (150 tokens diarios), Meshy (100 créditos mensuales y 10 descargas de un tipo limitado), Firefly (generaciones diarias cuyo número puede cambiar) y GitHub Copilot Free (2.000 completados mensuales con chat/agente limitados). No son garantías de gratuidad perpetua.

## 15. Puerta de aprobación antes de adoptar cualquier herramienta

1. El PO aprueba la herramienta concreta.
2. Revisar licencia de aplicación, pesos, entrada y salida.
3. Descargar solo desde el sitio oficial o repositorio verificado.
4. Probar en proyecto vacío o copia aislada, no en la única copia del proyecto.
5. Comprobar formatos de exportación, privacidad, hardware y compatibilidad Godot 4.7.2.
6. Para cualquier recurso que vaya al juego: registrar fuente, autor, fecha, versión, licencia, modificaciones y aprobación; importarlo en Godot y medirlo en Moto G54 cuando aplique.
7. No dar a agentes IA acceso de escritura/ejecución más amplio de lo necesario.

## 16. Consultas exactas registradas

Consultas web realizadas el 2026-12-15, agrupadas aquí sin atribuir consultas que no se hicieron:

- free open source 2D 3D game production tools Blender Krita GIMP Inkscape Godot official license hardware 2026
- Blockbench features license low poly modeling UV texture animation official
- Wings 3D requirements OpenGL 2.1 free commercial official
- Blender 5.2 system requirements AMD OpenGL 4.3 2026 official
- free open source material procedural texture node editor Material Maker Godot export official
- CC0 3D models HDRI textures Poly Haven ambientCG license official
- Quaternius QAL v1.0 commercial use redistribution license 2026
- Kenney assets individual pack license CC0 official
- free open source animation 2D OpenToonz Synfig Pixelorama official Windows requirements
- Penpot cloud free plan features open source self hosted pricing official 2026
- Audacity always free open source audio editor official
- LMMS 100 percent free open source DAW official
- Surge XT commercial use generated samples music license system requirements official
- Kdenlive GPL Windows video editor features official
- Adobe Mixamo free commercial use game assets humanoid character license FAQ official
- Godot GdUnit4 version 7 Godot 4.7 MIT tests official
- Godot 4.7 glTF 2.0 recommended export import official
- Leonardo AI free daily tokens reset commercial rights private generations official 2026
- Meshy free plan 100 credits reset monthly 10 downloads untextured Meshy 6 Lite CC BY 4.0 official
- Adobe Firefly free daily generative credits amount official
- GitHub Copilot Free monthly completions chat agent quota official 2026
- Ideogram free credits new account eligibility official 2026
- Hyper3D Rodin free plan previews credits official 2026
- LTX Desktop free open source NVIDIA local inference hardware API credits official
- Microsoft TRELLIS.2 minimum NVIDIA 24GB Linux requirements official
- ComfyUI open source offline workflows image video audio 3D official
- Roo Code free extension external inference provider cost official
- Continue repository archived unmaintained official
- Google transition Gemini Code Assist individual/Gemini CLI to Antigravity June 2026 official

## 17. Fuentes principales

### Software y documentación
- Blender requirements: https://www.blender.org/download/requirements/
- Blender 5.2 manual: https://docs.blender.org/manual/en/latest/
- Godot 4.7 export 3D: https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/exporting_3d_scenes.html
- Godot available formats: https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html
- Blockbench: https://blockbench.net/
- Wings 3D: https://www.wings3d.com/ ; https://www.wings3d.com/download-2/
- Krita: https://krita.org/
- GIMP: https://www.gimp.org/ ; https://www.gimp.org/about/
- Inkscape: https://inkscape.org/
- Pixelorama: https://pixelorama.org/
- OpenToonz: https://opentoonz.github.io/
- Synfig: https://www.synfig.org/
- Material Maker: https://www.materialmaker.org/
- Penpot pricing: https://penpot.app/pricing
- LDtk: https://ldtk.io/
- Tiled: https://www.mapeditor.org/
- Kdenlive: https://kdenlive.org/ ; https://apps.kde.org/kdenlive/
- Audacity: https://www.audacityteam.org/
- LMMS: https://www.lmms.io/
- Surge XT: https://surge-synthesizer.github.io/ ; https://surge-synthesizer.github.io/faq/
- Mixamo FAQ: https://helpx.adobe.com/co/creative-cloud/faq/mixamo-faq.html
- GdUnit4: https://github.com/godot-gdunit-labs/gdUnit4

### Assets y licencias
- Poly Haven: https://polyhaven.com/about-contact
- ambientCG license: https://docs.ambientcg.com/license/
- Quaternius license: https://quaternius.com/license
- Kenney assets: https://kenney.nl/assets

### IA, planes y límites
- Leonardo pricing: https://leonardo.ai/pricing
- Leonardo token usage: https://intercom.help/leonardo-ai/en/articles/8044033-token-usage
- Leonardo commercial rights: https://intercom.help/leonardo-ai/en/articles/8044018-commercial-use-and-ownership
- Leonardo public/private: https://intercom.help/leonardo-ai/en/articles/8044029-private-public-images
- Meshy Free plan: https://help.meshy.ai/en/articles/15696428-what-is-included-on-the-free-plan
- Meshy pricing: https://docs.meshy.ai/en/webapp/pricing
- Adobe Firefly credits FAQ: https://helpx.adobe.com/creative-cloud/apps/generative-ai/generative-credits-faq.html
- Adobe Firefly plans: https://www.adobe.com/products/firefly/plans.html
- GitHub Copilot plans: https://github.com/features/copilot/plans
- Ideogram plan eligibility: https://docs.ideogram.ai/plans-and-billing/available-plans
- Hyper3D/Rodin pricing: https://hyper3d.ai/pricing
- LTX Desktop: https://github.com/Lightricks/LTX-Desktop
- TRELLIS.2: https://github.com/microsoft/TRELLIS.2
- ComfyUI: https://github.com/comfy-org/ComfyUI
- Roo Code FAQ: https://github.com/RooCodeInc/Roo-Code/blob/main/apps/docs/docs/faq.md
- Continue repository: https://github.com/continuedev/continue
- Google Antigravity transition: https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/

## 18. Limitaciones y estado

- Los precios, créditos y derechos de planes web son instantáneas consultadas el 2026-12-15; pueden cambiar. Un servicio hospedado nunca se describe como “gratis para siempre”.
- No se instaló ni ejecutó ninguna herramienta. No se probó en Godot 4.7.2 ni en el Moto G54.
- No se generaron, descargaron o incorporaron assets.
- No se verificó el rendimiento de Blockbench, Wings 3D, Blender, Penpot, Material Maker, OpenToonz, Kdenlive o GdUnit4 en el hardware del PO.
- Las cifras de RAM del PC antiguo y de otro equipo están pendientes de confirmación; la GPU antigua sí es un factor limitante para Blender actual y la IA 3D local.
- Los límites de los servicios gratuitos y las licencias de modelos/resultados deben volver a comprobarse antes de cada uso en producción.
- Este informe propone un stack; no constituye autorización para instalar, abrir cuentas, otorgar permisos ni integrar herramientas.

**Conclusión:** el flujo más robusto es Godot 4.7.2 + aplicaciones creativas open source + assets CC0/licencias claras. Las cuotas de Leonardo, Meshy, Firefly y Copilot pueden acelerar tareas, pero Ecos del Cosmos debe poder desarrollarse y mantenerse aunque esos servicios desaparezcan o pasen a ser de pago.
