# Recursos y herramientas externas

**Estado: evaluación. Nada está instalado, pagado, conectado ni integrado.** No se ha modificado `juego/`. Actualizado 2026-12-12 por Claude.
**Prioridad fijada por el PO (2026-12-13):** flujo profesional con herramientas **gratuitas o de código abierto**, aunque cueste más tiempo y trabajo manual; **sin sacrificar la calidad final**; nada se compra ni contrata sin su autorización; evitar herramientas que cobren por exportar. Tripo de pago: descartado por ahora. Mixamo: candidata, sin prueba inmediata.
Estados usados: **investigado** (hay fuente leída) · **propuesto** (idea de Claude, sin aprobar) · **aprobado** (lo dijo el PO) · **implementado/probado** (existe y se ejecutó). Hoy todo lo de este documento es *investigado* o *propuesto*; **no hay nada aprobado, implementado ni probado**.
Fuentes: se priorizaron páginas oficiales. Fechas de consulta: 2026-12-12 (la herramienta de lectura a veces devuelve una copia almacenada y no siempre indica su fecha). Lo que no pudo leerse en la fuente oficial queda **pendiente**. Los artículos de terceros no se usan como única prueba de precios, licencias ni privacidad.

## 1. Comparación (tipo de herramienta y qué falta comprobar)
| Herramienta | Clasificación según lo leído | Fuente oficial leída | Pendiente |
|---|---|---|---|
| **Blender** | Libre y de código abierto (licencia GPL: conocimiento general, no leída hoy). Sin coste. | Requisitos: blender.org/download/requirements | Licencia oficial; si corre en el equipo del PO (ver §3) |
| **Krita** | Libre, GPL v3; «lo que creas es de tu propiedad», sin restricciones de uso | krita.org/about/license | — |
| **Photopea** (navegador) | Gratis «para cualquier propósito»; plan Premium opcional de pago único; los archivos «nunca salen de tu dispositivo»; «todo tu trabajo es tuyo» y puede venderse | photopea.com (términos y privacidad) | Qué funciones concretas tiene gratis (p. ej. quitar fondo); anuncios |
| **GIMP** | Libre (GPL, conocimiento general) | No leída | Confirmar licencia y versión que corre en el PC del PO |
| **Canva — quitar fondo** | Gratis «para probar» con límites **no especificados**; uso ilimitado con **Canva Pro** (suscripción) | canva.com/es_es/funciones/quitar-fondo-imagen | Cupo gratuito real, marca de agua, límites de tamaño; términos de uso comercial de lo que se exporta |
| **Tripo Studio** | **Derechos poco claros** (contradicción entre páginas oficiales, ver §2) | tripo3d.ai: términos, ayuda de derechos comerciales, función imagen→3D | Precios y costes por operación (página de precios **no se pudo leer**); créditos gratuitos; formatos; rigging |
| **Mixamo** | Gratis con cuenta Adobe (general); uso comercial permitido sin regalías según una publicación oficial de Adobe de 2022 sobre la vista previa | Publicación de Adobe en su comunidad (2022). **El FAQ oficial no pudo leerse** (bloqueado por el sitio) | Términos actuales; requisitos de modelo |
| **ForgeGUI** | Gratis con créditos y catálogo público / planes de pago | **Solo terceros** (nilo.io); web oficial no leída | Términos oficiales |
| Alternativas libres para el flujo | rembg, TripoSR y similares | No leídas | Investigar licencias y requisitos de hardware (§5) |

## 2. Hallazgos por herramienta
### ForgeGUI (**solo fuentes de terceros**; la web oficial no se leyó)
Según el análisis de nilo.io (de un competidor, posible sesgo): genera imágenes de interfaz (no UI funcional), miniaturas e iconos, y un borrador 3D en **GLB** que suele necesitar limpieza, rigging y optimización; el 3D exige plan de pago (60 créditos por modelo); planes citados de 9,90 / 19,90 / 49,90 USD al mes; las generaciones gratuitas **pueden aparecer en un catálogo público**; no indica licencia, propiedad ni uso de datos para entrenamiento. Todo eso queda **pendiente de comprobar en los términos oficiales**. Encaje: recursos visuales sueltos (iconos, HUD); no sustituye a Godot ni a un modelador. Orientado a Roblox/UEFN.
### Canva — quitar fondo (consultado 2026-12-12)
La página oficial dice «Pruébalo gratis o pásate a Canva Pro para uso ilimitado». Descarga «con fondo transparente en PNG, JPG o WEBP en alta resolución» (el PNG es el que conserva transparencia). Acepta subir JPG, PNG, HEIC, HEIF y WEBP. **No indica** cupo gratuito, límites de tamaño ni marca de agua. **No se clasifica como gratuita**: es gratuita con límite sin cifrar; el uso ilimitado requiere Pro.
### Tripo Studio
- **Función imagen→3D** (página oficial): admite una o varias vistas; exportación listada: STL, OBJ y FBX «y otros formatos» (**GLB/glTF no se confirmó**); texturizado por IA; rigging y animación como pasos opcionales («solid topology», sin mencionar retopología a cuadrángulos). No indica créditos gratuitos ni uso comercial.
- **Derechos — contradicción entre páginas oficiales de Tripo:**
  - *Términos de usuario* (§5.2.1): las salidas del plan gratuito son «públicas por defecto», se renuncia al derecho de autor y cualquiera puede explotarlas comercialmente sin atribución. Las salidas de pago son del usuario y pueden ser privadas (§5.2.2).
  - *Ayuda «uso comercial»*: «Tripo retains all rights to Inputs and Outputs generated by Free Users» y uso comercial **«Not granted»** para el plan gratuito; los de pago tienen «full rights».
  - Ambas coinciden en que **solo el plan de pago garantiza** la propiedad y la privacidad. Para el plan gratuito, **los derechos no están claros** y no debe usarse para recursos del juego sin aclararlo por escrito con Tripo.
- **Entrenamiento y privacidad:** los usuarios de pago: no se usan sus entradas ni salidas para entrenar (§5.3). Plan gratuito: sin restricción explícita en la ayuda; los términos permiten usar información agregada o anonimizada. Las imágenes de entrada de terceros o de propiedad ajena («fan art») se marcan de alto riesgo.
- **No se pudo leer:** la página de precios y créditos, ni la web principal. Por eso **«200 créditos mensuales», el coste de cada operación y qué funciones o exportaciones quedan bloqueadas en el plan gratuito siguen sin verificar.**
### Mixamo
- Publicación de Adobe (2022, sobre la vista previa tecnológica): «sin cuotas de licencia ni regalías, para uso comercial o no comercial ilimitado»; videojuegos permitidos; atribución no requerida; **no se pueden distribuir los archivos crudos** de personajes y animaciones (p. ej. en paquetes o tiendas de assets) fuera del equipo; **no se puede usar el contenido para entrenar modelos de aprendizaje automático**. Adobe conserva los derechos del contenido.
- **No pudo leerse** el FAQ oficial actual. Lo anterior es de 2022: **pendiente de confirmar con los términos vigentes** antes de usar.
- Limitaciones anatómicas (conocimiento general, **sin verificar hoy**): el auto-rigger está pensado para personajes humanoides bípedos; no sirve para cuadrúpedos, peces, tentáculos ni seres sin esqueleto humano. El PO ya indicó que Mixamo **no será** la única solución de animación.
### Blender
- **Requisitos oficiales vigentes** (página de requisitos, consultada 2026-12-12): Windows y Linux, mínimo **2 GB de VRAM con OpenGL 4.3** y **8 GB de RAM** (recomendado 8 GB VRAM y 32 GB RAM); macOS, GPU con Metal 2.2. La misma página indica que **versiones antiguas**, p. ej. Blender 3.6, requieren **OpenGL 3.3**. No hay versión para Android en esa lista.
- Existe el módulo Python `bpy` (Blender como librería) en PyPI hasta la 5.3.1 (consulta de índice; **no instalado ni probado**).
- **Godot:** la documentación oficial lista «Exportar archivos glTF 2.0 desde Blender (recomendado)», más importar `.blend` directamente, DAE, OBJ y FBX. Detalle de requisitos del import directo de `.blend` y de FBX: **no leído**.

### 2b. Generadores 3D abiertos desde imagen y quitafondos local (investigado en repos oficiales, 2026-12-13)
Hay que distinguir **tres licencias**: la del código, la de los pesos del modelo y las condiciones sobre los resultados. «Código abierto» no implica uso comercial libre.
| Proyecto | Código / pesos | Condiciones relevantes (leídas) | Hardware (según su documentación) | Resultado | Veredicto preliminar |
|---|---|---|---|---|---|
| **TripoSR** | MIT para código y modelos preentrenados (README y ficha en Hugging Face) | Entrenado con un subconjunto de Objaverse (CC-BY según la ficha); **la licencia de los resultados no se declara**: pendiente. Pide no generar contenido ofensivo | ≈6 GB de VRAM por imagen | Color por vértice por defecto; con `--bake-texture`, textura. Formato de salida no indicado en el README | **El más claro en licencia.** Calidad: pendiente de medir |
| **rembg** (quitafondos) | Código MIT; **cada modelo tiene su propia licencia** | El modelo **por defecto actual es `bria-rmbg` (RMBG-2.0), con licencia BRIA que exige acuerdo de pago para uso comercial**. Otros modelos listados con su origen (U²-Net, IS-Net, BiRefNet, SAM): sus licencias **no las declara rembg; hay que leerlas en cada repo** | CPU funciona (Python 3.11 a <3.14); GPU opcional. Modelos se descargan a `~/.rembg/models` desde las releases de GitHub | PNG con transparencia | **Usable solo eligiendo explícitamente un modelo con licencia revisada** (nunca el valor por defecto) |
| **Hunyuan3D-2** (Tencent) | Licencia comunitaria propia (versión 2.0, 21-ene-2025) | **Territorio: excluye la Unión Europea, el Reino Unido y Corea del Sur**; gratis dentro del territorio hasta 1 millón de usuarios activos mensuales (por encima, hay que pedir licencia a Tencent, que puede negarla); **prohíbe usar el modelo o sus resultados para mejorar otra IA** (incluye datos sintéticos); obliga a entregar la licencia con cualquier redistribución y a marcar archivos modificados | 6 GB de VRAM para la forma; **16 GB** para forma y textura | glb/obj (trimesh); textura con módulo aparte | **Usable con condiciones** (Colombia no está excluida, pero **distribuir el juego en la UE o el Reino Unido quedaría fuera de la licencia**: grave si se publica allí). Revisar la licencia de las versiones 2.1/mini antes de elegir |
| **Stable Fast 3D** (Stability AI) | Licencia «Stability AI Community»; pesos **con acceso restringido** (hay que aceptar términos en Hugging Face) | Gratis para uso comercial con ingresos anuales ≤ 1 millón de USD; por encima exige licencia de empresa, **incluida la salida y derivados** | ≈6 GB de VRAM; **admite CPU** (sin cifras de velocidad) | GLB con **UV desplegado y parámetros de material** pensados para juegos | **Usable con condiciones.** Es el más orientado a juego; revisar los términos completos |
| **TRELLIS** (Microsoft) | MIT para modelos y la mayor parte del código; **dos submódulos con licencia propia** (diffoctreerast, Flexicubes modificado) | Conjunto de datos TRELLIS-500K: licencia no declarada en el README | **GPU NVIDIA con ≥16 GB**; probado en Linux; Windows «no totalmente probado» | GLB texturizado, gaussianas, mallas | Buena licencia, **hardware muy exigente** |
| **InstantMesh** (TencentARC) | Apache-2.0 (ficha de Hugging Face) | Datos de entrenamiento y dependencias: **no declarados** en la ficha | **No indicado** | Mallas desde una imagen | Licencia clara en apariencia; faltan datos |
Notas: (1) las cifras de calidad que publican los autores son **autoevaluaciones**; no se usan como prueba. (2) La licencia de **los resultados** es lo menos claro en TripoSR, TRELLIS e InstantMesh: **pendiente de comprobar** (R-09). (3) No se probó nada aún; cualquier prueba requerirá el equipo del PO, cuyas especificaciones están pendientes.
**Calidad esperable (conocimiento general, sin medir):** estos modelos suelen dar una malla utilizable como **borrador**, no como activo final; requieren corrección de geometría, retopología y texturizado manual (§4b). Por eso el flujo de §4b incluye pasos manuales obligatorios.
### Alternativas gratuitas de fondo (§1) y GitHub
Krita y Photopea están leídas en fuente oficial; GIMP y rembg, no. Para quitar fondos a mano, Krita/Photopea/GIMP funcionan con selección y máscaras (conocimiento general); la quitada automática gratuita **no está comprobada** en ninguna de ellas.

## 3. Compatibilidad con el hardware del PO (sin suposiciones)
| Equipo | Blender actual (requisitos oficiales) | Blender 3.6 (según la misma página) | Conclusión |
|---|---|---|---|
| PC del PO: AMD Radeon HD 4300/4500, ~2 GB de RAM | **No cumple** (OpenGL 4.3, 8 GB RAM) | GPU: pide OpenGL 3.3; el soporte real de esa GPU antigua **no está comprobado**. RAM: 2 GB queda **muy por debajo** de lo que se recomienda | **No se debe asumir que Blender corra en ese PC.** Prueba pendiente, solo con autorización del PO |
| Moto g54 5G (Android) | No hay versión de Blender para Android | — | No aplica. El teléfono es objetivo de ejecución del juego, no de producción |
| Nube de Claude (Linux) | Posible vía `bpy` o Blender en modo sin pantalla: **pendiente de probar** | — | Candidata para convertir, ordenar y exportar sin GUI; no para modelado manual |
| Otro equipo del PO | **Existe y puede ejecutar Blender** (dicho por el PO, 13-dic); especificaciones **pendientes de recibir** | — | Se prioriza este equipo para Blender; las especificaciones decidirán qué IA 3D local es viable (§2b) |
**Distinción importante:** correr Blender y correr modelos de IA que generan geometría 3D son requisitos distintos; los de la IA son mucho más exigentes (GPU NVIDIA con 6 a 16 GB de VRAM según el modelo, ver §2b). Que el otro equipo ejecute Blender **no implica** que pueda ejecutar IA 3D.
Consecuencia de diseño: el flujo de producción debe poder hacerse **sin que el PC viejo ejecute Blender** (en la nube, en un equipo con mejor GPU o con herramientas web), mientras que el *resultado* debe correr en el PC viejo y el Moto g54 (§6).

## 4. Flujo de producción de modelos y animaciones (PROPUESTO; nada probado)
| Paso | Qué se hace | Herramienta candidata | Alternativa gratuita / local | Quién | Puerta de verificación |
|---|---|---|---|---|---|
| 1 | Diseñar el ser (silueta, anatomía, cómo se mueve y se alimenta) | Boceto/ideas de las IA y el PO | Papel, Krita | PO decide; IA proponen | Aprobación del PO |
| 2 | Referencia limpia y fondo transparente | Canva (quitafondos, cupo gratuito sin cifrar) | Krita, Photopea, GIMP (manual); rembg (investigar) | PO o IA | PNG con transparencia |
| 3 | Referencia → modelo 3D | Tripo (solo si se aclaran derechos) | Modelado manual en Blender; mallas procedurales por código como las actuales; open source por investigar | PO | Licencia anotada; malla importa sin errores |
| 4 | Corregir y optimizar la malla (limpieza, retopología, UV) | Blender | Reducir geometría en código (`sdf_malla` / mallas procedurales) | Quien tenga un equipo capaz | Dentro de presupuesto (§6) |
| 5 | Esqueleto adecuado a la anatomía | Blender (armaduras propias); Mixamo solo humanoides | `Skeleton3D` de Godot; **animación procedural por código** (como la célula blanda actual) | IA con revisión del PO | El esqueleto deforma sin artefactos |
| 6 | Animación | Mixamo (humanoides); Blender; bibliotecas | `AnimationPlayer`/`AnimationTree` y mezcla en Godot; cinemática inversa; animación procedural | IA | Se ve bien en el teléfono |
| 7 | Revisar materiales, texturas, geometría | Blender / Godot | Lista de la política (§7) | IA | Lista cumplida |
| 8 | Exportar | glTF 2.0 (recomendado por Godot) | FBX/OBJ solo si hace falta | IA | Archivo abre en Godot |
| 9 | Importar en Godot 4.7.2 | Importador de escenas de Godot | — | Claude | Sin errores en `--import`; prueba headless |
| 10 | Optimizar y **medir en el Moto g54** | Contador de FPS/memoria ya existente | — | PO mide; IA ajusta | Presupuesto cumplido en el teléfono |
**Qué puede resolverse sin herramienta externa (propuesta, por probar):** animación por código y por huesos en Godot (`AnimationTree`, IK), deformación de cuerpos blandos en CPU (ya funciona en la célula, validado en teléfono según el PO), mallas procedurales y variantes por semilla. **Qué requiere herramienta externa:** modelado y texturizado artístico complejo, y rigging de criaturas poco convencionales si se quiere calidad de autor.
### Tipos de organismos que el flujo debe cubrir (ninguno implementado todavía)
| Tipo | Enfoque propuesto | Mixamo sirve | Nota |
|---|---|---|---|
| Humanoides y bípedos | Rig estándar y biblioteca de animaciones | Sí (con límites a confirmar) | |
| Cuadrúpedos | Rig propio en Blender o procedural + IK de patas | No | |
| Acuáticos y peces | Ondulación por vértices/espina dorsal (shader o CPU, medir en PowerVR) | No | Reutiliza la lógica de la célula blanda |
| Con alas | Rig con huesos de ala; batido procedural | No | |
| Seis o más extremidades | IK por pata con patrón de marcha procedural | No | |
| Tentáculos | Cadenas de huesos o curvas en código | No | |
| Reptantes, excavadores | Ondulación + IK al terreno | No | |
| Flotan / baja gravedad | Física propia y animación procedural | No | |
| Plantas con movimiento | Huesos o shader de viento y respuesta | No | |
Comportamientos (locomoción, alimentación, descanso, reacción, reproducción, defensa, interacción): se animan como **estados** de un `AnimationTree` o de la simulación; la lista concreta depende de las mecánicas de cada etapa y **todavía no existe**.

## 4b. Flujo 100 % gratuito por fase (PROPUESTA; sin probar; prioridad del PO)
Regla: ninguna fase puede depender de una herramienta que cobre por exportar. «General» = conocimiento de Claude, **por verificar en la fuente oficial** antes de adoptarla.
| Fase | Herramientas gratuitas candidatas | Estado de la verificación | Riesgo de dependencia |
|---|---|---|---|
| 1 Concepto e ilustración | Krita (GPL v3) ✓ leída; lápiz y papel; generadores de imagen locales | Krita verificada; IA de imagen local: **no investigada** (licencias de pesos distintas) | Bajo |
| 2 Quitar fondo y preparar referencia | GIMP, Krita, Photopea (leídas Krita/Photopea); rembg con modelo elegido | Ver prueba comparativa abajo | Bajo; **no usar el modelo por defecto de rembg** |
| 3 Generar o modelar 3D | Blender (modelado/escultura manual); TripoSR, SF3D, Hunyuan3D, TRELLIS según hardware | §2b; Blender: general | La IA requiere GPU; el modelado manual no |
| 4 Geometría y retopología | Blender (remallado, retopología manual, decimar); Instant Meshes (general) | General | Bajo |
| 5 Texturas y materiales | Blender, Krita, Material Maker (general); **color por vértice** (estilo ya usado en el planeta, sin texturas) | General; el color por vértice ya funciona en el juego | Bajo |
| 6 Rigging | Blender (armaduras propias y Rigify, general); `Skeleton3D` de Godot | General | Bajo |
| 7 Animación | Blender, Godot (`AnimationPlayer`, `AnimationTree`, IK), animación procedural por código | General; sin prueba | Bajo |
| 8 Optimización | Blender (decimar, LOD manual); presupuestos de §6 | General | Bajo |
| 9 Exportación e integración | **glTF 2.0** (recomendado por la documentación de Godot) | Verificado el índice de la documentación | Bajo |
| 10 Revisión de rendimiento y calidad | Contador de FPS/memoria del juego (existe), medición en el Moto g54 | Hecho en el juego; falta medir con assets reales | — |
**Calidad sin pagar:** la ruta de calidad es modelar o corregir a mano en Blender, usar la IA solo como borrador, y optimizar con presupuestos medidos en el teléfono. Hace falta más tiempo humano; las herramientas gratuitas no son el cuello de botella de calidad si hay un equipo capaz.

## 4c. Cómo animar cada parte del juego (PROPUESTA; método por defecto + cuándo recurrir a algo externo)
Ninguno de estos métodos se ha probado aquí; los de Godot son conocimiento general (la documentación de animación **no se leyó** en esta pasada). **Todo se mide en el Moto g54** antes de adoptarlo (los shaders y partículas pueden comportarse distinto en PowerVR).
| Parte del juego | Método recomendado | Cuándo basta | Cuándo hace falta herramienta externa |
|---|---|---|---|
| Cámara, órbitas, rotación de cuerpos celestes | **Código**: posiciones por fórmula de tiempo (elipses) y `Escala`; `Tween` para movimientos guionizados | Siempre | Nunca |
| Galaxias, nebulosas, partículas, fenómenos cósmicos | **Shaders** (ruido, ondas) y partículas (`GPUParticles3D`, con respaldo en CPU); texturas pequeñas | La mayoría | Texturas dibujadas en Krita si se quiere una nebulosa con identidad artística |
| Cinemáticas, planos y transiciones | **Secuenciador por datos** (ORIGIN001-E008) + `AnimationPlayer` para pistas de cámara/luz/texto | Siempre | Solo si se quiere vídeo pregrabado (pesado; evitar) |
| Células y organismos simples | **Cuerpo blando en CPU y ondas procedurales** (ya funcionan en la célula) + shader de ondulación | Siempre | No |
| Criaturas humanoides | `Skeleton3D` + `AnimationTree` (máquina de estados y mezcla) | Solo con ciclos ya hechos | **Sí**: ciclos de caminar/correr (Mixamo, Blender a mano) |
| Animales de anatomías distintas | Esqueleto propio + `AnimationTree`; **marcha procedural con IK** para patas | Marcha y orientación al terreno | Modelo y pesos de huesos (Blender); animaciones singulares |
| Alas | Huesos con ciclo de aleteo + variación procedural | Aleteo simple | Un ciclo de autor para criaturas «héroe» |
| Tentáculos | **Cadenas de huesos o curvas simuladas por código** (resortes/FABRIK) | Casi siempre | Solo el modelado de la malla |
| Muchas extremidades | **IK por pata** y generador de patrón de marcha | Siempre que haya un generador | Animaciones especiales (ataque, alimentación) |
| Reptar, excavar, locomoción no convencional | **Ondulación por código** a lo largo de una columna o shader de vértices | Frecuente | Casos raros con deformación compleja |
| Plantas y organismos reactivos | **Shader de balanceo** con parámetros de viento y de la simulación (reacción al entorno) | Casi siempre | Huesos solo para plantas grandes |
| Peces y nadadores | Ondulación de la columna (huesos o shader) | Siempre | No |
Criterio general: **si el movimiento se deduce de reglas (física, ondas, IK), va por código o shader; si requiere gesto de autor (caminar humano, expresiones, ataques característicos), se necesita animación hecha en una herramienta externa.**

## 4d. Prueba comparativa de quitafondos (autorizada por el PO; **no ejecutada todavía**)
- **Muestra:** una imagen de referencia de una criatura, objeto o recurso visual **del videojuego** (nunca una foto personal ni sensible). La puede dar el PO o, si prefiere, se usa una imagen generada por el propio juego. **Pendiente de elegir.**
- **Se compara:** Canva (cuenta gratuita, sin Pro), GIMP, Krita, Photopea y rembg con modelos de licencia revisada (U²-Net o IS-Net, BiRefNet; **no** `bria-rmbg`).
- **Casos mínimos:** (a) borde duro, (b) borde difuso o translúcido, (c) detalle fino (pelos, filamentos).
- **Criterios:** calidad del recorte, halos en los bordes, facilidad de uso, transparencia real (canal alfa), formatos de exportación, tiempo, y en Canva el cupo gratuito real. **Sin pagar nada.**
- **Resultado:** tabla herramienta × criterio, con capturas; solo entonces se decide el flujo.
- Quién ejecuta: Canva lo opera el PO (Claude no controla navegadores en su plan actual); lo local lo puede probar Claude en la nube con rembg y el PO en su equipo con GIMP/Krita/Photopea.

## 5. Opciones sin créditos ni suscripción (por investigar antes de proponer)
Blender para todo el modelado, rigging y animación (limitado por el equipo, §3); Godot para animar y mezclar; Krita/Photopea/GIMP para imágenes; generación procedural por código. Los candidatos de código abierto para imagen→3D y quitafondos ya se investigaron en §2b (licencias leídas; **calidad y hardware real sin medir**).

## 6. Criterios para recursos visuales (PROPUESTA inicial; se calibran con la compilación #2 en el Moto g54)
Basados en los presupuestos de `CALIDAD_VISUAL_Y_RENDIMIENTO.md` §5 (teléfono ≤150 000 triángulos visibles en total; PC ≤400 000): cada criatura debe caber en ese presupuesto junto con el resto de la escena, con **niveles de detalle**; texturas pequeñas y sin formatos float ni `GradientTexture2D` (problema conocido en PowerVR); pocos huesos por criatura y pocos materiales; tamaño de archivo ligero. **Las cifras por recurso se fijarán al medir; hoy no hay mediciones en el teléfono.**

## 7. Política de revisión (obligatoria antes de que un recurso externo entre al repositorio)
(1) Licencia compatible con uso comercial **leída en la fuente oficial y anotada**; (2) escala y orientación correctas (`Escala`); (3) geometría limpia y dentro del presupuesto; (4) materiales y texturas sin formatos prohibidos en PowerVR, tamaño razonable; (5) animaciones revisadas; (6) importa sin errores en Godot 4.7.2; (7) **medido en el Moto g54** cuando afecte al rendimiento; (8) aprobado por el PO; (9) **entradas de terceros**: no usar imágenes de entrada con derechos ajenos.

## 8. Registro de procedencia (una fila por recurso externo)
| Recurso | Herramienta/fuente | Fecha | Formato | Licencia | Modificaciones | Ubicación | Aprobado por |
|---|---|---|---|---|---|---|---|
| (ninguno todavía) | | | | | | | |
Los recursos existentes (7 `.ogg` y otros) están en `INVENTARIO_RECURSOS.md`; su procedencia exacta es **pendiente de comprobar**.

## 9. Decisiones
**Respondidas por el PO (2026-12-13):** hay otro equipo para Blender (se prioriza; especificaciones pendientes); Canva: prueba gratuita y limitada autorizada con una imagen del juego; Tripo de pago: no por ahora; prioridad al flujo gratuito y de código abierto con licencias claras; Mixamo: candidata, sin prueba inmediata; el flujo 100 % gratuito es prioridad.
**Siguen abiertas:**
1. Especificaciones del otro equipo (GPU, VRAM, RAM, disco, sistema) para decidir qué IA 3D local es viable.
2. Muestra para la prueba de quitafondos (§4d).
3. Si se publica el juego en la **UE o el Reino Unido**, Hunyuan3D queda fuera de su licencia (§2b): decidir si se descarta desde ya.
4. Aclarar la licencia de los **resultados** de TripoSR, TRELLIS e InstantMesh (R-09) antes de usar cualquier salida en el juego.

## 10. Fuentes consultadas
Consultadas el 2026-12-12 (lectura web): [Canva, quitar fondo](https://www.canva.com/es_es/funciones/quitar-fondo-imagen/) · [Tripo: página imagen a 3D](https://www.tripo3d.ai/features/image-to-3d-model) · [Tripo: términos de usuario](https://www.tripo3d.ai/terms) · [Tripo: derechos comerciales](https://www.tripo3d.ai/help/privacy-policy/how-to-use-tripo-models-commercially) · [Blender: requisitos](https://www.blender.org/download/requirements/) · [Krita: licencia](https://krita.org/de/about/license) · [Photopea: términos y privacidad](https://Photopea.com/privacy.html) · [Godot: formatos 3D disponibles](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html) (solo el índice de temas) · [Adobe, publicación sobre licencias de Mixamo (2022)](https://community.adobe.com/t5/mixamo-discussions/mixamo-faq-licensing-royalties-ownership-eula-and-tos/m-p/13234775) · [GitHub, forks y visibilidad](https://docs.github.com/de/pull-requests/collaborating-with-pull-requests/working-with-forks/what-happens-to-forks-when-a-repository-is-deleted-or-changes-visibility) · [OpenAI, GitHub en ChatGPT](https://help.openai.com/sr-rs/articles/11145903-connecting-github-to-chatgpt).
**No se pudo leer:** web principal de Tripo, su página de precios y créditos, el FAQ oficial de Mixamo (bloqueado por el sitio), la web principal de Blender, el foro de Blender sobre la versión 5.0, y el resto de la documentación de Godot sobre `.blend`/FBX. Terceros (solo como pista, no como prueba): nilo.io sobre ForgeGUI.
**Fuentes añadidas el 2026-12-13:** [TripoSR (GitHub)](https://github.com/VAST-AI-Research/TripoSR) · [TripoSR (Hugging Face)](https://huggingface.co/stabilityai/TripoSR) · [rembg](https://github.com/danielgatis/rembg) · [Hunyuan3D-2 (GitHub)](https://github.com/Tencent/Hunyuan3D-2) · [Licencia Hunyuan3D 2.0](https://huggingface.co/tencent/Hunyuan3D-2/blob/main/LICENSE) · [Stable Fast 3D (README)](https://raw.githubusercontent.com/Stability-AI/stable-fast-3d/main/README.md) · [Stable Fast 3D (licencia)](https://huggingface.co/stabilityai/stable-fast-3d/blob/refs%2Fpr%2F8/README.md) · [TRELLIS](https://raw.githubusercontent.com/microsoft/TRELLIS/main/README.md) · [InstantMesh](https://huggingface.co/TencentARC/InstantMesh). Algunas páginas se leyeron en copia almacenada, con fechas entre oct y dic de 2026 (indicadas por la herramienta); **verificar vigencia antes de decidir**. No se leyeron las licencias individuales de U²-Net, IS-Net ni BiRefNet.

## 10. Archivos de referencia Spore P1/P2 aportados por el PO (2026-12-17)

**Estado:** inventariados como material privado de referencia; **no autorizados como biblioteca de recursos de Ecos del Cosmos**.

El PO entregó:
- `Spore (Game & Graphics)(P1).zip` — SHA-256 `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb`.
- `Spore (Game & Graphics)(P2).zip` — SHA-256 `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa`.

Total inventariado: 49.994 archivos. Los paquetes contienen principalmente recursos y datos del juego, entre ellos imágenes, texturas, modelos, animaciones, definiciones de piezas, efectos, shaders, materiales, interfaces y tres scripts Python auxiliares.

**Tratamiento:** no subir los ZIP ni sus activos internos al repositorio público, no reutilizar directamente sus modelos/texturas/iconos/animaciones/efectos y no traducir los scripts de forma literal. Solo se documentan conteos, hashes, categorías e ideas de diseño generales. Cualquier sistema futuro debe implementarse desde especificaciones y datos propios. La EULA de EA reserva derechos sobre los componentes y activos de Spore y restringe la copia, distribución, modificación y creación de obras derivadas; consultar la fuente legal en el informe antes de considerar cualquier uso.

Informe completo: `docs/reportes/2026-12-17_inventario-y-riesgos_archivos-Spore-P1-P2.md`.
Propuesta de arquitectura independiente: `docs/propuestas/2026-12-17_arquitectura-clean-room_editor-anatomia-animacion-efectos.md`.

### Documentación técnica consultada (para entender formatos, no para obtener derechos de uso)

- [SporeModder FX Wiki](https://github.com/Spore-Community/SporeModder-FX/wiki): formatos, definiciones de partes, materiales y efectos. Es documentación comunitaria no oficial.
- [Property Lists (.prop)](https://github.com/Spore-Community/SporeModder-FX/wiki/Property-Lists-(.prop)).
- [Creating Custom Part Rigblocks](https://github.com/Spore-Community/SporeModder-FX/wiki/Creating-Custom-Part-Rigblocks).
- [Effects (.pfx)](https://github-wiki-see.page/m/Spore-Community/SporeModder-FX/wiki/Effects-(.pfx)).
- [Godot 4.7 AnimationTree](https://docs.godotengine.org/en/4.7/tutorials/animation/animation_tree.html).
- [Godot 4.7 3D particles](https://docs.godotengine.org/en/4.7/tutorials/3d/particles/index.html).
- [Godot 4.7 MultiMesh performance](https://docs.godotengine.org/en/4.7/tutorials/performance/using_multimesh.html).

## 11. Aclaración del PO: aprovechamiento activo de referencias P1/P2

El PO precisa que estos archivos se entregaron para estudiar y aprovechar de forma sistemática sus ideas funcionales y técnicas en evolución, editor/modo creador, anatomía, modelos, animación, escenas, menús, HUD, botones, cinemáticas, texturas, efectos y etapas futuras. No se trata de prohibir su estudio ni de dejarlos como archivos intocables.

El flujo será análisis por lotes → ficha de función → especificación propia → implementación/recurso original → revisión de originalidad y licencia → prueba → integración. Los recursos protegidos o sin procedencia clara no se copian ni se modifican cosméticamente para aparentar originalidad. El código se estudia por función; cualquier reimplementación será independiente, no traducción línea a línea.

Protocolo: `docs/propuestas/2026-12-17_protocolo-uso-referencias-Spore-y-reconstruccion-original.md`.

**Biblioteca de archivos llena:** las cargas de esta conversación pueden seguir analizándose aquí, pero el aviso de la biblioteca indica que no se guardarán allí como archivos persistentes nuevos. GitHub se usará para los manifiestos, hashes, inventarios, especificaciones, código y recursos originales que sí puedan almacenarse legítimamente. Los ZIP binarios originales de Spore permanecen fuera del repositorio público; el PO debe conservar su copia local si quiere mantener acceso a los originales.