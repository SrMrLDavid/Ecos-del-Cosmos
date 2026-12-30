# Reconstrucción 50 — Quinta consolidación: aceptación 010A, mundo celular, cinemática, Admin y Mente Colmena

**Fuente:** `Texto pegado.txt`, quinta consolidación (línea 1792; 96.051 caracteres).
**Integridad de la fuente:** 856.213 bytes; SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`.
**Corte de metadatos GitHub:** 29-dic-2026, hora local Colombia.
**Naturaleza:** reconciliación documental de la quinta consolidación, sus afirmaciones históricas y el estado verificable de documentación/PR en el corte. No es aceptación de 010A, auditoría completa de todas las ramas ni certificación de runtime.

## 1. Función de esta quinta consolidación

Esta parte documenta una fase posterior de ORIGIN 001: recuperación tras interrupciones, preparación de candidatas 010A, observaciones físicas del PO, autonomía de descendientes, cinemática planetaria, órbitas, memoria de biosferas, concepto de la manzana, Admin, menú/observatorio, biblioteca y creadores, auditoría Colmena, repositorios, ramas y reglas de relevo.

La finalidad no es trasladar sus 96.051 caracteres como un bloque al repositorio, sino ubicar cada asunto en su fuente especializada y registrar qué evidencia existe. Los datos de ZIP, ramas, CI y PR son fotografías temporales del historial; los estados actuales se consultan aparte.

## 2. 010A y 010B no son Entradas oficiales

La nomenclatura acordada conserva:
- **Entrada oficial 010:** Mundo celular.
- **Entrada oficial 011:** Célula y etapa.
- **010A:** subentrega de ChatGPT para identidad visual y experiencia global.
- **010B:** subentrega de ChatGPT para organismos, anatomía, materiales, animación y editor, bloqueada hasta la aceptación explícita de 010A.
- **010A.1–010A.6.x:** fases de trabajo internas de 010A; no nuevas Entradas oficiales.

La fuente describe 010A.1 identidad artesanal; 010A.2 componentes de interfaz; 010A.3 menú/opciones/pausa/partidas; 010A.4 fondos/cargas/transiciones; 010A.5 cámara/apertura/puesta en escena; 010A.6 integración global/audio/pruebas/paquete. Las subdivisiones 010A.6.1 y 010A.6.2 se crearon para separar cierre de audio y revisión renderizada. No se deben inventar familias 010C–010X: una subentrega solo se abre cuando hay una razón técnica y un alcance claro.

La propuesta de organización de 010B también es interna: genoma/rasgos/costes; anatomía/materiales/fenotipo; herencia/linaje/descendientes; locomoción/animación/inteligencia; editor/catálogo; integración/rendimiento/pruebas. No equivale a un plan ya aprobado en todos sus detalles ni autoriza comenzar 010B.

## 3. Alcance de experiencia 010A y puerta de aceptación

La quinta parte aclara que 010A no debía ser un cambio cosmético de menús. Su alcance histórico incluye:
- Menú principal, navegación, opciones, pausa y flujo de partidas.
- Crear, continuar, guardar, importar y exportar partidas.
- Apertura cósmica y transición al mundo.
- Exploración y movimiento de una protocélula funcional.
- Recolección de lípidos, aminoácidos y nucleótidos; desarrollo de membrana.
- Primera división cuando se reúnen ocho unidades de cada recurso.
- Microcinemática de descubrimiento y recuperación del control.
- Detección de tres pulsos del Eco y cierre de la etapa.
- Progresión/evolución con cambios físicos y funcionales.
- Identidad sonora orgánica, coherente y no repetitiva.
- Validación en los dispositivos reales acordados.

Ese recorrido es un objetivo y una guía de prueba; no significa que todos esos pasos se hayan probado en una sola candidata. La guía debe decir qué acciones realizar y qué comportamiento esperar, sin pedir al PO que inspeccione código.

### Dos puertas distintas

La fuente de verdad actual para el proceso de aceptación es `docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md`:
1. **Puerta A — preparación interna:** reconciliar base/commits, auditar recursos y dependencias, importar Godot 4.7.2, ejecutar pruebas adecuadas, recorrer las funciones completas, revisar capturas/renderizado, entrada, audio, accesibilidad, persistencia y paquete exacto.
2. **Puerta B — PO:** recibir un ZIP completo identificado por SHA, una guía sencilla vinculada a ese mismo paquete, probarlo en el hardware real y comunicar incidencias. Cada corrección produce una candidata nueva y trazable. Solo la aceptación explícita del PO cierra 010A y desbloquea 010B.

**Una CI verde, importación correcta, captura o ZIP verificado no equivale a aceptación.** Una prueba solo demuestra lo que realmente recorrió. La prueba visual de división que posicionaba manualmente las hijas no demuestra reproducción biológica autónoma de principio a fin.

### Candidatas históricas — conservar cada SHA separado

La fuente registra distintas candidatas y no se deben mezclar:

| Candidata histórica | Datos reportados | Estado que puede atribuirse |
|---|---|---|
| Primera candidata | 273 archivos, aprox. 4,2 MB; ZIP SHA-256 `4be88b2d6fef484e9f55de60f8d31541224cb641460e475d21bddad9ce8b2257`; commit `b42f17f1a99c7ad09fe4d69debfd1bc54e649a43`. | Paquete candidato interno con pruebas/capturas reportadas; no era juego terminado ni aceptación del PO. |
| Candidata posterior | 274 archivos; ZIP SHA-256 `0052ec18bcdaafebd1d10aa8c731449a45f6119c579637b222557ba185b7d670`. | ZIP/manifiesto y automatización reportados; pruebas físicas y aceptación pendientes. |
| Otra iteración interna | 274 archivos; SHA del paquete interno `def1ef0bd8207895bf0151214f9d6308386ff966c33ac369a4ecd2a031cbbf9a`. | Iteración distinta asociada a reacreción; no asumir que es el mismo ZIP de la fila anterior. |

Los hashes y conteos son identificadores históricos reproducidos desde la quinta consolidación; no se recalcularon a partir de los bytes de esos ZIP en esta pasada. La lista de archivos nombrados en la fuente incluye varios paquetes, manifiestos, guía y artefactos visuales. Que un nombre aparezca en el registro no demuestra que el archivo esté ahora disponible o corresponda al SHA indicado. Consultar el paquete/manifest real antes de usar cualquiera de ellos.

### CI, capturas y revisión

La fuente conserva ejecuciones de CI de diciembre (incluidos los runs `50567852903`, `50571694624` y `50574412845`) con resultados globales satisfactorios en los cortes correspondientes, además de inspecciones renderizadas y pruebas de audio estrictas. En la documentación de main:
- `docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md` registra el run `52200553840` como SUCCESS para importación, batería, smoke test, familias de capturas y paquete fuente extraído/verificado.
- `docs/reportes/2026-12-28_REVISION_VISUAL_010A_50_CAPTURAS.md` cita el run `52201246527`, artefacto visual `18012293020`, 50 PNG a 1280×720 en Godot 4.7.2 Compatibility sobre Linux/Xvfb/Mesa.

Las dos ejecuciones son registros separados, no deben fusionarse en una sola prueba. La revisión de 50 capturas observó que la apertura muestra contacto en la semilla capturada, pero no garantiza que todos los seeds eviten casi-aciertos; aún no representa destrucción planetaria de gran escala, disco de restos y reacreción convincentes. Menús/paneles siguen planos; la identidad artesanal no está terminada; la célula se ve lisa/azul y las hijas requieren separación legible; no hay prueba de autonomía persistente. CI Linux/Mesa no certifica el PC antiguo ni Android/Moto G54, escucha real de audio ni aceptación del usuario. La última guía indica que el paquete documentado no incluye ejecutable Windows ni APK Android.

## 4. Observación física del PO: las células hijas no eran autónomas

La quinta parte conserva una prueba manual real del PO: el proyecto abrió y menú/opciones/apertura parecían funcionar en términos generales, pero las dos células hijas permanecían pegadas al organismo original, no actuaban de forma independiente y su propósito no era claro.

La auditoría de `sim_celula.gd` describió que las hijas se creaban como objetos, pero seguían posiciones alrededor del jugador. No tenían ciclo de vida autónomo, metabolismo propio, necesidades, objetivos, percepción, decisiones, búsqueda de alimento, exploración, aprendizaje ni reproducción independiente. La prueba visual manual de hijas no equivalía a una simulación biológica funcional.

La reconstrucción debe mantener estas capas:
- **Representación visible:** crear/mostrar hijas.
- **Separación física:** que puedan apartarse del progenitor.
- **Agencia básica:** objetivos, necesidades, energía, percepción y respuesta.
- **Autonomía ecológica:** alimentarse, crecer, evitar peligros, comunicarse, reproducirse y formar poblaciones.
- **Herencia/linaje:** genoma/rasgos/descendencia persistentes, guardado y relación con evolución.

No todo necesita ocurrir en 010A: la carencia de autonomía persistente, linajes y editor pertenece al alcance de biología/editor 010B y siguientes, que permanece bloqueado por la aceptación de 010A. No convertir una hija decorativa o una vitrina de criaturas en población autónoma.

La nueva dirección microscópica «El nacimiento de un linaje» propone fumarolas, corrientes, depósitos minerales, microorganismos variados, protocélula que responde al ambiente, primera división, mutaciones con efectos visibles y evolución perceptible. La diversidad visual por semilla y MultiMesh reportada en una rama es un avance de presentación/rendimiento, no prueba de comportamiento autónomo.

## 5. Evolución, editor y anatomía: alcance histórico de 010B

El usuario indicó que la opción de evolución seguía siendo una lista de mejoras y no un editor inmersivo. La auditoría separó:
- `dividir()`: crear hijas/posiciones, no por sí solo autonomía.
- `evolucionar()`: consumir ADN y añadir mejora, no un proceso evolutivo completo.
- `genoma.gd`: añadir partes/datos, no por sí solo editor visual conectado.

El editor deseado debe permitir moldear el cuerpo, colocar partes funcionales, ajustar proporciones/orientación/simetría/ejes, usar cámara libre, probar capacidades y costes en el entorno, comparar generaciones, consultar linaje y mantener consecuencias biológicas. La anatomía debe permitir formas no vertebradas: centros celulares y polos, simetrías, cadenas flexibles, membranas, sistemas contráctiles, segmentos/articulaciones, tentáculos, colonias, organismos flotantes y grafos ramificados. «Eje morfogenético» fue un nombre provisional para una organización corporal flexible, no una columna literal universal.

La fuente vincula esta línea con:
- I-019: editor anatómico, conceptualmente aprobado por el PO.
- I-025: arquitectura de anatomía por rasgos y conectores.
- I-026: generación paramétrica de apéndices por curvas.
- I-027: recetas originales de VFX.
- I-028: catálogo visual de descubrimientos y recursos.

Los estados individuales de las ideas permanecen en el libro/matriz I-001–I-032; la mención en esta parte no convierte toda propuesta en implementación. El destino y los límites se enlazan en Reconstrucciones 02, 10, 13, 14 y 48.

## 6. Cinemática, impactos, órbitas y evolución del planeta

El PO encontró que las secuencias anteriores no comunicaban qué cuerpos chocaban: un cuerpo se acercaba y desaparecía, el planeta cambiaba a rojo y luego recuperaba color. Tampoco era claro si se trataba de asteroides, meteoritos, protoplanetas o varios cuerpos. Las órbitas parecían superpuestas.

La expectativa visual/física registrada:
1. Identificar cada cuerpo y su papel.
2. Aproximación y contacto claro (o clasificarlo explícitamente como sobrevuelo/casi-acierto).
3. Deformación, fragmentación y eyección de material cuando corresponda.
4. Dispersión, disco de escombros y material ligado/no ligado.
5. Reorganización, fusión parcial y formación del remanente.
6. Reacreción de fragmentos que regresan, separación de fragmentos que escapan o formación de satélites/anillos.
7. Remodelación del relieve, magma, enfriamiento, corteza y atmósfera según el evento.
8. Persistencia del resultado: planeta, lunas, anillos, órbita, superficie e historia deben reflejar el suceso.

No todos los mundos sufren una colisión gigante. Deben existir formación por acreción progresiva, impactos de cuerpos pequeños, encuentros cercanos, hit-and-run, disrupción y fusión, seleccionados por parámetros y semilla. Las probabilidades usadas en un catálogo procedural son parámetros del diseño, no probabilidades astronómicas calibradas. Una secuencia coreografiada no necesita simular millones de fragmentos, pero sí conservar masa, causalidad, continuidad y resultado comprensible.

El trabajo de 010A.5/6 y la auditoría posterior separan el impacto de dos cuerpos de la simulación multicuerpo completa. El addendum de `docs/reportes/2026-12-20_observaciones_PO_evolucion_colision_orbitas_y_planificacion.md` registra que el alcance de apertura 010A selecciona el impactor principal, mientras una simulación multicuerpo más completa (transferencia de masa, composición, eyección y reacreción, posibles lunas/cometas) se reserva para ORIGIN 002. No convertir la reserva en algo olvidado: mantenerla enlazada como trabajo futuro explícito.

La revisión renderizada actual observó contacto en la semilla capturada, pero todavía no destrucción/reacreción planetaria convincente ni garantía para todos los seeds. La orientación visual y las órbitas deben ser individualizadas, legibles y deterministas.

Documentos especializados:
- `docs/reportes/2026-12-20_observaciones_PO_evolucion_colision_orbitas_y_planificacion.md`
- `docs/DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md`
- `docs/DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md`
- `docs/auditorias/AUDITORIA_ALINEACION_CAMARA_IMPACTO_MAIN_2026-12-27.md`
- `docs/auditorias/COMPARATIVA_PR62_PR65_PR67_MAIN_2026-12-27.md`

## 7. Catástrofes, memoria de biosferas y nuevos comienzos

La idea I-030 evoluciona desde un mundo con biosfera anterior a una memoria procedural de creación, destrucción, transformación y renacimiento a diferentes escalas. I-031 amplía la historia cósmica procedural. Ambas se mantienen en el estado que documenta la Reconstrucción 42: propuesta/teoría, no canon implementado.

La historia previa de planeta/sistema/galaxia puede incluir vida antigua, civilizaciones, catástrofes, restos físicos y cambios ambientales. Un suceso puede destruir toda vida y dejar un mundo estéril, pero la materia/energía no desaparecen; pueden reorganizarse en fragmentos, discos, nuevos cuerpos y sistemas. La vida nueva puede surgir independientemente, con química, anatomía y evolución diferentes, sin ser descendiente de la biosfera anterior. También pueden generarse planetas nuevos que jamás tuvieron vida, sin necesidad de una catástrofe para iniciar abiogénesis.

La fuente deja una decisión pendiente: si un jugador puede comenzar en un planeta actualmente sin vida que conserve rastros de una biosfera extinguida hace miles de millones de años. No hay respuesta aprobada en la quinta parte. La ficción tecnológica (por ejemplo, una civilización desconocida que destruye un mundo) debe etiquetarse como ficción, distinta de fenómenos naturales o hipótesis científicas.

## 8. Manzana encerrada y recurrencia de Poincaré: ciencia y ficción separadas

La quinta parte recupera el experimento mental de una manzana en una caja hermética que se descompone y, tras un tiempo inconcebible, podría volver a un estado parecido al original. La conversación había atribuido esa imagen al teorema de recurrencia de Poincaré y a la Segunda Ley de la Termodinámica, y había mencionado fluctuaciones cuánticas y cerebros de Boltzmann.

La corrección científica que debe preservarse:
- El teorema de recurrencia se aplica bajo condiciones matemáticas concretas a sistemas dinámicos apropiados; no promete que cada átomo regrese exactamente a su lugar ni que una manzana idéntica se reconstruya como evento observable.
- Una caja del tamaño de una manzana no contiene materia/energía para formar estrellas o galaxias reales.
- Cerebros de Boltzmann y nuevos universos son discusiones especulativas dependientes de modelos cosmológicos, no evidencia de que una caja genere universos.
- La analogía no puede venderse como fenómeno físico demostrado del juego.

Como inspiración narrativa, la manzana puede representar ciclo de materia/vida, memoria/información, reconstrucción de una forma anterior o una ilusión de identidad. Las pistas pueden aparecer en escalas microscópicas, planetarias, civilizatorias y cósmicas. La historia antigua original del PO sigue pendiente de recibir; no sustituirla con una explicación inventada. Reconstrucción 33 conserva la dirección narrativa cósmica y la condición de mantener la manzana como misterio no canónico mientras falta esa historia.

## 9. Consola Admin: herramienta de diagnóstico, no modo de distribución ni seguridad

La quinta parte registra la propuesta de una consola persistente de administración para acelerar pruebas, saltar fases, poblar recursos y consultar estados sin repetir toda la progresión. La PR #65 creó una rama independiente y propuso botón, atajo de teclado, historial de comandos y operaciones de diagnóstico sobre seis áreas (cinemática, química, ADN, membrana, división y evolución). Los comandos descritos en el historial son herramientas internas y deben quedar documentados, con permisos y efectos sobre guardados.

Requisitos explícitos:
- Acceso por botón y táctil además de teclado; una tecla F10 no sirve en móvil.
- No bloquear navegación/controles de juego.
- Mostrar claramente cuándo Admin está activo.
- No contaminar ni sobrescribir partidas legítimas.
- Proteger y persistir el bloqueo de guardado normal durante sesiones de prueba.
- Incluir comandos y etapas futuras solo cuando existan y puedan comprobarse.
- Mantener una vía de desactivación y probar reapertura/salida de sesión.

**Límite de seguridad:** la contraseña local mencionada en el registro no se reproduce aquí. Una contraseña local de depuración no autentica servidores, cuentas, multijugador ni economía; no debe tratarse como una medida de seguridad. La consola debe estar excluida o bloqueada de forma explícita en builds de distribución. La inspección visual de 28-dic confirma que una captura interna habilitó Admin con una variable de entorno; esto no significa que Admin esté abierto al público.

La PR #65 está abierta/draft/no fusionada al corte actual; su base es la rama de PR #62. En el main existe documentación y archivos de prueba/inspección, pero las mejoras propuestas en esa PR no se dan por integradas por el solo hecho de existir el archivo.

## 10. Observatorio universal, menú, HUD, galería y creadores

I-029 representa el menú/observatorio dinámico del universo. La cámara puede viajar de escala cósmica a galaxias, agujeros negros, sistemas, planetas, biosferas, criaturas y microorganismos. El usuario quiere escenas variadas, no un menú inmóvil ni una reproducción de la organización de Spore.

La fuente exige coherencia con el universo guardado:
- Si un evento visible es real en la partida, debe corresponder a su estado procedural persistente.
- Si es un diorama ilustrativo, debe tratarse como escena visual, no como acontecimiento histórico del save.
- Las cargas pueden mostrar dioramas animados, consejos o descubrimientos contextuales, evitando repetición.
- Deben existir biblioteca/galería persistente para organismos, estructuras y vehículos, con miniaturas, filtros, metadatos y búsqueda.
- El lanzador debe abrir creadores acordes al estadio; el editor debe evolucionar/reutilizarse.
- Opciones, controles, calidad, volumen, ayuda y accesibilidad deben estar unificados sin forzar todas las etapas a la misma composición.

La auditoría de main que se conserva en la fuente encontraba menú 3D, cargas/dioramas, pausa, opciones, genoma procedural y una vitrina automatizada, pero no un editor interactivo completo, galería persistente universal, lanzador general ni creadores de edificios/vehículos. La vitrina es solo una presentación de organismos; no es un editor. La revisión visual del 28-dic también señala que el menú actual no es todavía el observatorio cosmos→galaxia→sistema→planeta y los paneles continúan planos/prototipo. Esto debe leerse con el estado de I-029/I-032 en Reconstrucción 42, no como una aprobación de todos los detalles.

Los vídeos, GIF e imágenes aportados por el PO se registran como referencias visuales para inspección y clasificación; no deben asumirse como recursos de producción ni como implementación ya lograda. La extracción de fotogramas representativos no equivale a revisión cuadro a cuadro completa.

## 11. Multiplataforma, accesibilidad y rendimiento real

La intención del PO es PC, PC antiguo, móvil, consola y entrada táctil donde sea viable. La arquitectura histórica favorece Godot 4.7.2, GDScript, renderizador Compatibility, módulos, determinismo, MultiMesh selectivo, límites de entidades/efectos, reutilización de objetos, consultas espaciales eficientes y simplificación de simulación distante. No promete soporte universal: cada objetivo debe comprobarse en el hardware acordado.

La documentación señala pruebas reales en PC y celular, incluido Moto G54, pero no todas las pruebas de una candidata se deben atribuir a otra. CI con Linux/Xvfb/Mesa llvmpipe a 1280×720 no certifica la GPU antigua del PO ni el móvil. El mundo jugable debe mantener la dirección más reciente de 3D continuo; las variantes 2D/2.5D/3D anteriores se conservan como historia/prototipo, no como permiso para retroceder sin decisión del PO.

## 12. Repositorios externos, herramientas y licencias: estado de referencia

La quinta parte recupera estos repositorios como candidatos de estudio, no dependencias aprobadas:
- `daniellochner/creature` (se corrigió la atribución de licencia a GPL-3.0, no MIT).
- `Dev-Sona/Creature-Creator`.
- `Revolutionary-Games/Thrive`.
- `idlerunner00/procedural-pixel-creatures`.
- `BaconEggsRL/procedural-animation`.
- `AI Evolution Simulation / Artificial Evolution`.
- `Beehave`.
- `Custom Free IK System For Godot Engine / Procedural Animation`.
- `Celestial Bodies / Planet-Generator`.
- `Free Sandbox Evolution Simulator Built With Godot / Genesis`.
- `Primitive Voxels / TerraForge`.
- Referencias de fractura/destrucción y gravedad radial.

En la fuente se incluyeron estos enlaces explícitos:
- https://github.com/daniellochner/creature
- https://github.com/Dev-Sona/Creature-Creator
- https://github.com/BaconEggsRL/procedural-animation
- https://github.com/ZachAR3/Destructibles-CSharp
- https://github.com/Jummit/godot-destruction-plugin
- https://github.com/Terabase-Studios/Godot-Voxel-Destruction
- https://github.com/HunterProduction/unity-libre-fracture-2.0
- https://github.com/sinanata/unity-mesh-fracture
- https://github.com/williambl/unity-destruction
- https://github.com/Venorrak/gd-gravity-fields
- https://store.godotengine.org/asset/venorrak/gravity-fields/
- https://github.com/SebLague/Spherical-Gravity
- https://github.com/SebLague/Spherical-Gravity/blob/master/GravityBody.cs
- https://github.com/3top1a/uCUPG
- https://github.com/Revolutionary-Games/Thrive
- https://github.com/idleR1nner/procedural-pixel-creatures (la fuente original lo escribe como idlerunner00; confirmar el identificador exacto antes de enlazar una tarea).

Las licencias mencionadas en esta bitácora son afirmaciones históricas del momento y deben reconfirmarse en cada repositorio, versión, dependencia y archivo antes de reutilizar código. Código abierto no significa licencia de assets idéntica; no portar código ajeno automáticamente. Evaluar GDScript/C#, dependencias, extensiones nativas, versión Godot y coste de rendimiento. Se propuso un umbral simplificado de daño basado en energía cinética y resistencia como punto de partida para diseño; no es una simulación física real completa.

Herramientas mencionadas (tldraw, Figma, fal, Runway, Higgsfield, Suno, Descript, Canva y otras) son candidatas/disponibilidad histórica. Conexión, créditos, costes, licencias y derechos deben verificarse; no se instala, contrata ni paga nada sin aprobación. Un vídeo generado no equivale a un modelo 3D riggeado y exportable al juego.

## 13. Mente Colmena, auditoría y Trello: propósito y criterio de término

La quinta parte vuelve a expresar la metáfora del PO: Colmena es la semilla que transforma una enredadera documental desordenada en una red ordenada, no un documento gigante. Debe conectar:
- documentos especializados e índice de autoridad;
- ideas I-xxx, decisiones del PO, fuentes y claims;
- sistemas, arquitectura, módulos y contratos;
- archivos, commits, ramas y PR;
- pruebas, capturas, artefactos, plataformas y aceptación;
- riesgos, conflictos, versiones, propietarios y tareas;
- notas de continuidad para retomar exactamente tras interrupciones.

Reglas:
1. Una fuente de verdad por asunto, con otros documentos enlazados.
2. Documentos históricos se conservan y enlazan como antecedentes; lo obsoleto se marca, no se borra por defecto.
3. Ideas no son requisitos; una propuesta no es decisión.
4. Un mismo identificador debe enlazar idea→tarea→PR→commit→prueba→resultado→aceptación.
5. No duplicar binarios grandes ni mezclar repositorios.
6. Trello debe representar el estado real del juego: implementado, probado, pendiente, corregir/rehacer y propuesto, no solo las tareas documentales.
7. «Terminado» exige alcance, evidencia, revisión, dependencias y aceptación cuando corresponda; crear documento/tarjeta no basta.

La fuente define A-001–A-009 como bloques de auditoría de inventario, recuperación de contenido, comparación histórica, consolidación, limpieza propuesta, aprobación, ramas/PR, fuentes/código/Trello y validación física/trazabilidad. Reconstrucciones 47–49 han avanzado en partes de esas actividades, pero no se afirma que A-001–A-009 estén cerrados. Los números históricos de secciones Colmena, informes y enlaces (por ejemplo §14.107–14.145 y conteos 71/82/83/95 informes) son snapshots; no se suman como un contador actual sin auditar la versión exacta. Se deben conservar, corregir con addenda y no borrar el historial.

La prueba abandonada de ForgeGUI queda como antecedente de un intento fallido; el usuario decidió volver al desarrollo y documentación principal. No se debe reactivar ni tratar como salida integrada.

## 14. PR y ramas relevantes — corte vivo 29-dic-2026

Las PR de esta línea se consultaron por metadatos actuales. No estaban fusionadas:

| PR | Alcance | Base → head | Estado y límites |
|---|---|---|---|
| #61 | 010A.6.1 audio/mezcla fija | rama 010A.6 → `chatgpt/ORIGIN001-010A6.1-audio-sobre-PR60-corregido-20261220` | Abierta/draft; 21 archivos, 12 commits, +1.470/−77. CI estricta no equivale a diseño sonoro aprobado. |
| #62 | 010A.6.2 revisión renderizada de apertura/división | head de #61 → `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220` | Abierta/draft; 14 archivos, 77 commits, +1.565/−23. No hay aceptación 010A. |
| #63 | Documento Colmena y auditoría | `main` → `docs/documento-colmena-auditoria-20261220` | Abierta/draft; 128 archivos, 501 commits, +14.843. Línea documental separada. |
| #65 | Consola Admin | head de #62 → `chatgpt/ORIGIN001-admin-consola-pruebas-20261226` | Abierta/draft; 11 archivos, 30 commits, +451/−12. |
| #67 | Órbitas elípticas, continuidad de cuerpos y reacreción | head de #65 → `chatgpt/ORIGIN001-010A5-impactos-reacrecion-20261226-v2` | Abierta/draft; 8 archivos, 62 commits, +1.073/−179. |

Esta relación forma una línea de bases #60→#61→#62→#65→#67, pero una PR abierta no significa que su base haya sido fusionada en main. PR #63 es una rama documental independiente. Los conteos de commits incluyen historia heredada; no se suman como trabajo exclusivo de cada PR.

PR #65 no sustituye a 010A ni autoriza 010B. PR #67 contiene trabajo de cinemática, pero la revisión actual distingue el alcance de apertura 010A de la formación planetaria multicuerpo más extensa reservada a ORIGIN 002.

## 15. Correcciones de interpretación y asuntos no decididos

- La candidata 010A no quedó aceptada en la quinta consolidación: falta la puerta externa del PO.
- Las hijas celulares no eran organismos autónomos; el síntoma fue observado por el PO y la explicación del código es limitada a lo auditado.
- El audio podía pasar pruebas técnicas de reproducción/liberación y seguir sin identidad sonora aprobada por escucha.
- La prueba de división visual con hijas preparadas no valida una reproducción end-to-end.
- La órbita visualmente superpuesta no permite afirmar que todos los cuerpos usen exactamente la misma órbita; el código histórico tenía radios/fases/velocidades distintos, pero la escena no los comunicaba bien.
- Un impacto mostrado en una semilla no garantiza contacto en todos los seeds ni destrucción/acreción realista.
- La vitrina de criaturas no es editor ni galería persistente.
- I-029/I-030/I-031 y el mundo con biosfera antigua son distintos estados; no aprobar por repetición.
- La manzana es misterio narrativo, no resultado científico garantizado por recurrencia de Poincaré.
- Los inventarios de ramas/PR, enlaces, recursos Spore y secciones Colmena son cortes temporales; no equivalen a auditoría semántica total.

## 16. Tareas que quedan enlazadas, sin adelantarlas

1. Terminar puerta interna de 010A con una sola candidata exacta, manifestada y probada.
2. Revisar impacto/orbitas de los seeds disponibles y documentar explícitamente impacto vs sobrevuelo.
3. Asegurar que las capturas, el código y el ZIP pertenecen al mismo SHA.
4. Reprobar el recorrido completo de protocélula, química, recursos, división y tres pulsos; no ocultar los fallos observados.
5. Validar manualmente guardados, importación/exportación, controles/pausa, accesibilidad y dispositivos acordados.
6. Evaluar audio mediante escucha humana y registrar qué se oye, dónde y en qué dispositivo.
7. Obtener aceptación expresa del PO antes de 010B y de cualquier relevo a Entrada 011.
8. Diseñar después el modelo de linaje/autonomía, editor, anatomía y catálogo con I-019/I-025–I-028.
9. Reconciliar la consola Admin para desarrollo/pruebas, sus guardados protegidos y su exclusión en builds de distribución.
10. Mantener el observatorio I-029, memoria de biosferas I-030 e historia cósmica I-031 en sus estados respectivos hasta resolver diseño/canon/implementación.
11. Localizar prototipos históricos de editor, galería y creadores antes de iniciar su reemplazo desde cero.
12. Verificar licencias/dependencias de cada herramienta/repo antes de incorporarlo.
13. Completar A-001–A-009 con pruebas y trazabilidad y mantener Trello alineado a la realidad.

## 17. Documentos especializados conectados

- `docs/COORDINACION_CHATGPT_010A_010B.md` — orden, numeración, PR y condiciones de relevo.
- `docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md` — puertas A/B, paquete y criterios de aceptación.
- `docs/GUIA_PRUEBA_PO_010A.md` — instrucciones del PO, ligadas a un paquete/SHA concreto.
- `docs/MANIFIESTO_PAQUETE_010A.md` — manifiesto de candidata.
- `docs/MATRIZ_INTEGRACION_FUNCIONAL_MAIN_010A_REFERENCIAS.md` — reconciliación de funcionalidades de main y ramas.
- `docs/reportes/2026-12-20_observaciones_PO_evolucion_colision_orbitas_y_planificacion.md` — observaciones funcionales del PO.
- `docs/reportes/2026-12-28_REVISION_VISUAL_010A_50_CAPTURAS.md` — resultados y límites de la revisión visual.
- `docs/DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md` y `docs/DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md` — eventos y formación planetaria.
- Reconstrucciones 02, 05, 10, 13, 14, 33, 39, 42, 47, 48 y 49 — biología, arte/audio, ideas, dependencias, evidencia, historia, autoridad/decisiones, cronología, parte 3 y parte 4.

## 18. Conclusión

La quinta consolidación se ha organizado en torno a aceptación real de 010A, mundo microscópico, autonomía de hijas, evolución/editor, impactos/orbitas, catástrofes, la manzana, Admin, observatorio, accesibilidad, Colmena y procedencia de referencias. Sus aportaciones se conectan a documentos existentes en lugar de duplicarse.

Al corte vivo de 29-dic-2026, PR #61/#62/#63/#65/#67 seguían abiertas y en borrador. Los registros de CI/capturas aportan evidencia acotada; no demuestran aceptación. **010A no debe declararse aceptada; 010B y el relevo a Entrada 011 siguen bloqueados hasta la decisión expresa del PO.** La integración de las seis consolidaciones continúa pendiente.


## Navegación a fuentes especializadas

- [Coordinación ChatGPT 010A/010B](../../COORDINACION_CHATGPT_010A_010B.md)
- [Proceso de aceptación y paquete 010A](../../PROCESO_ACEPTACION_Y_PAQUETE_010A.md)
- [Guía de prueba del PO para 010A](../../GUIA_PRUEBA_PO_010A.md)
- [Observaciones del PO sobre evolución, colisiones y órbitas](../../reportes/2026-12-20_observaciones_PO_evolucion_colision_orbitas_y_planificacion.md)
- [Revisión visual 010A de 50 capturas](../../reportes/2026-12-28_REVISION_VISUAL_010A_50_CAPTURAS.md)
- [Diseño de catástrofes y colisiones](../../DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md)
- [Diseño de colisión multicuerpo ORIGIN 002](../../DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md)
- [Vigencia de ideas I-001–I-032](42_RECONCILIACION_VIGENCIA_IDEAS_I001_I032_2026-12-29.md)
- [Cronología de PR](47_CRONOLOGIA_ENTRADAS_GENERACIONES_Y_LINAJES_PR_PARTES_1_2.md)
- [Matriz transversal](52_MATRIZ_TRANSVERSAL_COBERTURA_AUTORIDAD_CONTRADICCIONES_Y_PENDIENTES.md)
