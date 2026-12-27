# Progreso de Ecos del Cosmos

Cada cambio se agrega al final como una entrada nueva, con tres secciones: funciona, código sin probar y no está hecho.

## Entrada 001 — Universo procedural y cinemática de inicio (07/12/2026)

El juego se reinició desde cero. Lo anterior (Ecos 023 y los scripts de referencia de CISPPH) quedó en `archivo/`, sin borrarse.

### Funciona (probado en Godot 4.7.2)
- `juego/scripts/universo/ciencia.gd`: fórmulas reales aproximadas (luminosidad, temperatura, zona habitable, periodo orbital, gravedad, escape, radio de Schwarzschild).
- `juego/scripts/universo/universo.gd`: generador determinista por semilla de galaxias (espiral, espiral barrada, elíptica, irregular, anillo, lenticular), nebulosas (emisión, reflexión, oscura, planetaria, remanente de supernova), estrellas (clases O-M, gigantes rojas, enanas blancas, estrellas de neutrones, agujeros negros estelares), sistemas y planetas con formas variadas, incluidas las ficticias cúbica y toroidal (muy raras).
- `juego/pruebas/prueba_universo.gd`: 28 comprobaciones, todas superadas. Verifican determinismo, valores conocidos (Tierra y Sol), que las esferas dominan y los cubos son raros, que aparecen cuerpos irregulares, y que se encuentra un mundo inicial habitable.
- `juego/scripts/vista/cinematica_inicio.gd`: cinemática de 54 s (universo, galaxia, sistema, mundo, llegada del Eco). Se ejecutó en Godot con renderizador Compatibility por software y se capturaron cuadros (`docs/capturas/entrada_001_cinematica.png`). Sin errores de ejecución.

### Código sin probar
- El sonido del Eco (generado por código) no se escuchó: la sesión no tiene salida de audio. Hay que probarlo en tu equipo.
- El rendimiento en tu PC (AMD Radeon HD 4300/4500, unos 2 GB de RAM) no se midió.
- Las formas cúbica, toroidal, irregular y binaria se construyen por código pero no se han visto en pantalla.

### No está hecho
- Que el jugador pueda mirar o mover la cámara durante la cinemática.
- El despertar de la criatura y la superficie del planeta (siguiente entrada).
- Mezcla 2D/2.5D/3D: esta entrada es solo 3D de cámara.

## Entrada 002 — Cinemática revisada (según tus comentarios)
**Cambios**
- Historia más corta (39 s) y más misteriosa: señal antigua → sistema joven → protoplanetas chocan → mundo con lunas → "alguien escucha".
- Transiciones de salto (zoom radial, aberración cromática, destello, FOV) entre fases (`transicion.gd`).
- Música nueva espacial y nostálgica compuesta offline (`herramientas/componer_tema.py`), sin el beat repetitivo.
- Ondas como frentes esféricos con brillo en el borde, amplitud ~1/r (ya no anillos planos).
- Origen por colisión: 2–5 cuerpos; los escombros definen cuántas lunas (0–5 en la muestra). Mundo y lunas finales coinciden con `formacion_mundo`.
- Botón "Saltar" → confirmación "¿seguro?" → resumen sin spoilers → montaje rápido (~4 s) → modo de juego (marcador).

**Funciona (probado)**: pruebas headless 0 fallos; render completo con xvfb sin errores de script; capturas revisadas.
**Sin probar**: el audio no lo he escuchado (solo espectrograma); el montaje de salto y los botones no se probaron con toque real; rendimiento en tu PC/teléfono sin medir.
**No hecho**: modo de juego real (Entrada 003). El planeta final se ve algo oscuro/pequeño; a pulir.

## Entrada 003 — Primer mundo jugable
**Qué hay**
- Al terminar (o saltar) la cinemática se pasa con la transición al mundo jugable (`escenas/juego.tscn`).
- Caminas por un mundo esférico a escala reducida (radio 90 u) con montañas y valles (`terreno.gd`), gravedad hacia el centro según la g real del planeta, salto (con menos g se salta más alto) y pendientes máximas de ~42° (`jugador.gd`, sin motor de física).
- Ciclo día/noche (160 s reales = 1 día del planeta), cielo según atmósfera, estrellas de noche, sol y las lunas de la formación orbitando.
- Tres balizas de Eco con sonido espacial 3D (se oyen más fuerte al acercarte), flecha y distancia en pantalla; al recogerlas suena el acorde de eco y aparece la siguiente.
- Controles táctiles (stick izquierdo, arrastrar a la derecha para mirar, botón Saltar) y de PC (WASD, clic izquierdo + ratón, Espacio).
- Audio nuevo sintetizado: `baliza_eco.ogg`, `eco_recogido.ogg` (`herramientas/componer_sonidos_mundo.py`).

**Funciona (probado)**: pruebas headless 0 fallos (terreno determinista, el jugador no se hunde ni flota tras 50 s caminando, salto y gravedad); render con xvfb sin errores; recorrido automático que recoge las 3 balizas.
**Sin probar**: controles táctiles reales y botón en tu teléfono, el sonido (nunca lo he oído), rendimiento en tu equipo, el paso cinemática→juego fuera de xvfb.
**A pulir**: relieve y colores aún simples (sin vegetación ni agua), sol y lunas se ven poco en las capturas, el fondo del cielo es plano.
**No hecho**: recursos, criaturas, construcción, evolución (siguientes entradas).

## Entrada 004 — Partidas, origen de la vida y cinemática que termina en la célula
**Qué hay**
- Menú (Nueva partida / Continuar). El universo es fijo; cada partida nueva tiene semilla propia y mundo distinto (59 semillas de prueba → 58 mundos distintos). Se guarda en `user://partida.json`.
- La cinemática ahora termina en el agua oscura: una célula siente el primer pulso del Eco y aparece el título. Los choques, lunas y ondas cambian con la partida.
- Etapa de origen de la vida jugable (2D ligera): lugar de origen según el planeta (chimenea hidrotermal, poza de marea, poza termal, océano bajo hielo, gotas atmosféricas), recoger moléculas, evitar peligros, dividirse, sentir tres pulsos.
- Audio nuevo: ambiente, pulso del Eco, burbuja (`herramientas/componer_sonidos_mundo.py`).
- Documento de diseño: `docs/DISENO_Origen_Vida.md`.

**Funciona (probado)**: pruebas headless sin fallos (universo, mundo jugable, origen/partidas/guardado); render completo de la cinemática y de la etapa de origen sin errores; flujo automático química → división → 3 pulsos.
**Sin probar**: controles táctiles de la etapa de origen y el menú en tu teléfono, sonidos (no oídos), el paso cinemática→origen fuera de mi entorno, dificultad/equilibrio real, rendimiento.
**No hecho**: planetas de tamaño y gravedad variables (propuesta Entrada 005), evolución, rediseño de la historia. La superficie jugable de la Entrada 003 sigue siendo una demo accesible desde el final de la etapa de origen.

## Entrada 005 — Célula 3D volumétrica, modelado procedural y HUD nuevo
**Qué hay**
- La etapa de origen pasó de 2D a **3D**: la célula nada en todas direcciones (stick + botones ▲▼ o WASD + Q/E), cámara en tercera persona con niebla y partículas para dar profundidad. Moléculas, chimenea, suelo, techo de hielo/luz y rayos son 3D. El pulso del Eco es ahora una esfera que se expande.
- **Modelado procedural suave** de la célula (`scripts/criatura/`): campo de distancia + surface nets, membrana translúcida, flagelo que ondula, 5 partes evolutivas que crecen en 4 pasos. El mismo modelo aparece al final de la cinemática.
- **Evolución**: panel con costes en ADN; las mejoras tienen efecto real en la simulación (velocidad, daño, detección del pulso).
- **HUD nuevo** (`scripts/ui/tema_hud.gd`): paneles de vidrio oscuro, barras finas de color por molécula, contador de ADN y pulsos, botón circular de acción, brújula del pulso.
- Hijas: tras dividirse, dos células más acompañan a la tuya.
- Código 2D anterior archivado en `archivo/entrada_004_origen_2d/`.

**Funciona (probado)**: pruebas headless sin fallos (universo, mundo jugable, simulación 3D, modelado: malla cerrada, determinista, crece con las partes); render completo con xvfb sin errores; recorrido automático: recoger → dividir → evolucionar las 5 partes → pulsos.
**Sin probar**: controles táctiles 3D (stick, mirar, ▲▼) y el panel de evolución en tu teléfono; sonidos; rendimiento (el modelado tarda ~0,2–1 s por parte en un hilo, en tu móvil no lo sé); equilibrio (la química se completa en ~1 min con un bot, con una persona será más).
**Limitaciones honestas**
- El **desenfoque de profundidad real** (DOF) no existe en el renderizador Compatibility; la profundidad se da con niebla, partículas y tamaño.
- El modelado es un primer paso: aún hay pequeños agujeros/ruido en la membrana en partes finas y las espinas son simples.

**No hecho — hoja de ruta propuesta hacia "estilo Spore / No Man's Sky"** (cada entrada aparte, para no mezclar):
- 006: planetas de tamaño y gravedad variables en superficie (esfera por trozos con nivel de detalle), vuelo de nave y salida del planeta.
- 007: rehacer la cinemática y el universo con el estilo visual de ese juego (cielos, nebulosas volumétricas, transiciones).
- 008: etapas siguientes (criatura multicelular, editor de partes más rico), con el HUD actual como base.

## Entrada 006 — Pantallas de carga, menú nuevo y calidad
**Funciona (probado en xvfb/llvmpipe y pruebas automáticas, 0 fallos en las 4 suites):**
- Pantalla de carga al abrir (con "Toca para empezar") y al continuar/crear partida, barra de progreso real, consejos rotativos (20), precalentado del mundo en hilo.
- Transiciones con fundido a negro (sin desaparición brusca).
- Menú nuevo: escena 3D viva con la célula, logo con brillo, botones de vidrio con icono, tarjeta de novedades, confirmación de nueva partida, Opciones (calidad y volúmenes guardados).
- Brillo y ojo caricaturescos en la criatura.

**Sin probar:** rendimiento en tu celular y PC viejo; el audio (nunca lo he escuchado); el toque en pantalla real; la transición completa menú→juego se probó solo por partes.
**No hecho:** calidad aplicada a todas las escenas, port a Roblox, planetas de distinto tamaño/gravedad (siguiente).
Detalle: docs/ESTILO_Y_PORTABILIDAD.md. Capturas: docs/capturas/006_*.png.

## Entrada 006b — Arranque, láminas y protección contra cierres
**Funciona (xvfb):** secuencia aviso (logo del estudio + advertencias, saltable) → carga automática → menú; en la carga de partida sí se pide tocar. Láminas cambiantes (célula, planeta, galaxia, microbios) con orden y detalles al azar. El fondo del menú se crea por etapas protegidas: si el juego se cierra en una, la siguiente vez se omite sola (Opciones lo avisa y permite restaurar); registro en user://registro.txt.
**Sin probar:** que esto resuelva el cierre en el celular (causa real aún no identificada; sospechosos: criatura/malla, partículas con textura, MultiMesh).
**Pendiente:** nombre del estudio (ESTUDIO en aviso.gd), arte propio para las láminas.

**006c:** el aviso "RGBAFloat not supported" venia de GradientTexture2D (textura float) en menu y cinematica; reemplazado por TemaHud.brillo() en RGBA8. Sin confirmar en celular si era la causa del cierre.

**006d:** el menu usaba MultiMesh (en Compatibility usa textura float -> aviso RGBAFloat en PowerVR); reemplazado por nodos MeshInstance3D sueltos. Sin confirmar en celular. La escena de origen aun usa MultiMesh.

**006e:** la celula ahora se valida por capas en el dispositivo (malla SDF creada en el hilo principal, luego shader de membrana); si una capa cierra el juego, la siguiente vez se usa un elipsoide simple o un material sin shader (probado simulando el cierre). Sin confirmar en celular. Decision de fondo pendiente: reducir/rehacer el modelado volumetrico para equipos viejos.

**006f:** shader de la membrana dividido en niveles (sin animacion de vertices / con ella) y animacion por CPU de respaldo (respira y se mece). Cada nivel se comprueba solo en el dispositivo. Sin confirmar en celular.

## Entrada 007 — Cuerpo blando y movimiento realista
**Funciona (pruebas, 0 fallos; render xvfb):** cuerpo gelatinoso que se estira y se dobla al moverse; menú con célula redonda con cola (sin espinas); movimiento por mecanismo (pasiva/cilios/flagelo) con deriva browniana y sin inercia.
**Sin probar:** sensación real en celular. **No hecho:** mundo sin paredes (007b), pili y ameboide, historia nueva.
Ver docs/DISENO_Movimiento_Origen_y_Escala.md

## Entrada 008 — Planeta procedural completo (primera version) y gelatina
**Funciona (pruebas 0 fallos + capturas xvfb):** PlanetaProc: planeta esferico con relieve, oceanos, biomas por clima, nubes, atmosfera, anillos y gigantes con bandas, desde los datos reales del universo; Laboratorio de planetas (boton en el menu) para verlos; lobulos lentos de gelatina en la celula.
**Sin probar:** celular; rendimiento de la generacion en equipos lentos; que la gelatina se note en tu dispositivo.
**No hecho:** craters visibles, planeta nacido de las colisiones en la cinematica, descenso del espacio a la escala celular, mundo sin paredes, historia nueva.

## Entrada 009 — Célula gelatinosa v2
**Funciona (pruebas 0 fallos, capturas xvfb):** cuerpo blando por código (sin shaders ni hilos): ondulaciones lentas, resorte de gelatina que lo estira/rebota/dobla al acelerar y girar, orgánulos que flotan por dentro con retraso, flagelo corto animado desde el inicio, flagelo largo, cilios, espinas, ojo y pelos sensores al evolucionar. Sin temblor en reposo (corriente lenta en vez de agitación). Célula 1.5x más grande en pantalla. La versión con campos de distancia queda en archivo/entrada_008_criatura_sdf/.
**Sin probar:** celular (la gelatina se anima a 30 Hz en calidad baja); si hace falta, bajar vertices.
**No hecho:** pseudopodos/pili, textura interna mas realista (referencia GIF 1), planeta conectado a cinematica.

## Entrada 010 — Inercia, onda de rebote y comer
**Funciona (pruebas 0 fallos, capturas xvfb):** al soltar la célula sigue deslizando y frena poco a poco (prueba_fisica); onda de rebote de atrás hacia adelante al acelerar/frenar; animación de tragar (la membrana se hunde, envuelve la partícula y la lleva a una vesícula interior, el núcleo brilla); parte "Citostoma (boca)" que hunde la membrana al frente y alarga el alcance; texto de nutrición en el HUD; docs/NECESIDADES_CELULARES.md.
**Sin probar:** celular. **No hecho:** necesidades por tipo (osmosis, pH, minerales), competidores con IA, pseudopodos.

## Entrada 011 — Estudio de repositorios y plan maestro
**Hecho:** estudio de los 18 repositorios (licencias, Godot, compatibilidad con movil) en docs/ESTUDIO_REPOSITORIOS.md; plan maestro de la evolucion celula→criatura y orden de construccion en docs/PLAN_MAESTRO.md; se quito el salto a la superficie al terminar la quimica (ahora el linaje continua); mundo de la celula mas bajo (64) para que no parezca superficie-fondo.
**No hecho:** todo lo de los hitos H1-H10. Ningun codigo de terceros copiado todavia.


## Actualización 27-dic-2026 — corrección de contacto cinematográfico y trabajo desde main

**Funciona (CI Godot 4.7.2, HEAD `0747528fbe79d59e944a576ca4bc3acb63f05e0a`):**
- El impacto protoplanetario ahora termina en la cara visible del mundo y penetra la superficie; el test verifica penetración del centro y alineación con cámara, no solo solapamiento entre radios.
- La captura de semilla 741 muestra impactor sobre la cara visible antes del contacto, fractura al comenzar el impacto y eyecciones alrededor del remanente.
- Workflow `52160152235`: importación, pruebas dirigidas/funcionales, localización, controles, smoke test y captura Compatibility (16 imágenes) completados con éxito.
- Se creó respaldo previo en `respaldo/main-antes-fix-impacto-frontal-20261227`. El proyecto se entrega desde GitHub `main`, sin ZIP grande por chat.
- Reglas comunes AGENTS/CLAUDE/protocolo reafirmadas: ChatGPT puede escribir en main con respaldo y SHA esperado; el permiso no se transfiere a Claude.

**Sin probar físicamente:** visual, audio, rendimiento y controles en PC Radeon y Moto G54. Las capturas son de Linux con renderizador por software.

**No hecho:** catálogo completo de eventos, cráter/meteorito, lluvia de cuerpos menores, hit-and-run independiente, disrupción, destino completo del impactor, cicatrices persistentes; localización completa de HUD/pausa/diálogos; perfilado real en hardware del PO; prototipo Rust con benchmarks. No iniciar 010B/011 ni declarar 010A aceptada.


## Actualización 27-dic-2026 — alineación de cámara y revisión visual del impacto

**Funciona (CI y revisión visual del artefacto, SHA de código `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`):**
- La trayectoria usa la pose prevista de la cámara al instante de contacto, no la posición heredada del sistema joven.
- La regresión reproduce el cambio de fase y comprueba que el eje y el punto final de trayectoria coinciden con la cámara prevista.
- Workflow `52165093817`: importación, pruebas dirigidas, smoke test y render Compatibility superados; 16 capturas 1280×720 y 1995 fotogramas; `RESULTADO fallos=0`.
- Se inspeccionaron los cuadros 23.0 (aproximación), 24.45 (contacto visible), 24.5 (fractura) y 26.0 (dispersión/restos). Artefacto `17998590444`.

**Sin probar físicamente:** Windows con Radeon, Moto G54, controles reales, escucha del audio y rendimiento. El artefacto usa render por software y no sustituye la prueba del PO.

**No hecho:** cobertura de todas las semillas/eventos; cráteres de meteoritos/asteroides, lluvia de cuerpos menores, hit-and-run independiente, disrupción y destino detallado del impactor. La destrucción sigue siendo una coreografía visual limitada, no una simulación física completa. 010A no aceptada; no iniciar 010B/Entrada 011.


## Actualización 27-dic-2026 — reconciliación 010A.6.x, N1, colisiones y optimización

**Recuperación de 010A:** la última subentrega localizada es 010A.6.2 (PR #62, HEAD `fb8315626f5396ea8c324c5870e4b14f566e598f`). PR #62, #65 y #67 siguen abiertas/en borrador. Las CI de 010A.6.2 y de la cadena orbital reportaron éxito en sus SHA, pero los paquetes son fuente y no ejecutables verificados. La siguiente tarea se registra provisionalmente como 010A.6.x — reconciliación global y cierre; no se cambia numeración oficial.

**N1:** commit `ed660b10c9b0a54e4ac6a5457e7e685297f3b273`, añade 246 archivos C# de bibliotecas Thrive bajo `juego/EquipoSinNombre/`. Se conserva como referencia MIT, no se conecta automáticamente al runtime.

**Reconciliación:** main contiene más funciones, pruebas, localización y consola que la rama #62; hay once archivos activos compartidos con diferencias. No fusionar/reemplazar en bloque; portar por contrato y preservar los cambios más recientes de main.

**Vídeo del PO:** inspeccionado el adjunto `1000081245.mp4`. Se registró la dirección de colisión de varios cuerpos, eyección, reacreción y formación de un remanente, con destinos distintos para fragmentos ligados y material que escapa. Diseño detallado en `docs/DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md`.

**Optimización:** árbol main 13.453 blobs (~305,4 MiB); `juego/` 13.322 blobs (~299,5 MiB). Antes del nuevo lote, 192,1 MiB quedaban elegibles para escaneo de Godot. Se añadieron `.gdignore` a `doc`, `docs`, `readmeImages`, `_media`, `User` y `VD Extra Resources`, sin borrar archivos. El plan de medición está en `docs/PLAN_OPTIMIZACION_ESPACIO_RAM_CPU_GPU_2026-12-27.md`. El consumo real de RAM/FPS y el tamaño de build no están medidos todavía.

**Permisos:** el PO autorizó a ChatGPT y Claude a editar main con las salvaguardas documentadas. 010A no está aceptada; 010B/Entrada 011 continúan bloqueadas.

**Validación de aislamiento (main):** workflow `52171461963` success sobre SHA `6b40a702d657d1e5d9425faa984db7e79cf6db70`. Con 35 `.gdignore`, el árbol estima 11.369 archivos / 185,6 MiB excluidos del escaneo de Godot y 1.959 / 113,8 MiB elegibles. No reduce el clon Git. Índice de estudio Spore creado en `docs/ESTUDIO_REFERENCIAS_SPORE_POR_SISTEMAS.md`.


## Actualización 27-dic-2026 — primer modelo de masa y cobertura de pruebas

**Modelo implementado:** `juego/scripts/vista/modelo_colision_cosmica.gd` reparte masa de forma determinista entre remanente, material ligado, material sólido que escapa y gas que escapa. La cinemática lo usa en `_generar_resultado_impacto`. Acepta varias masas de impactores en su API, pero la escena todavía le pasa un único impactor. No es simulación N-body ni hidrodinámica.

**Pruebas:** `prueba_modelo_colision_cosmica.gd` valida semilla, varios impactores como datos, balance de masa y presupuestos acotados. Workflow `52172138494` success sobre SHA `e25055f982d293f8015c02f184bd520ffb7e80d6`; artefacto visual `18000503013` revisado. Se inspeccionaron aproximación, contacto, fractura, eyección y remanente para semilla 741. La secuencia sigue siendo un impacto de un solo cuerpo, no la fusión de varios planetas.

**Optimización visual:** commits `1676e19` y `5d34990` conectan el presupuesto de fragmentos con la calidad: fractura principal 10–24 mallas, reacreción 8–32 nodos y partículas CPU escaladas. Validación posterior y suite ampliada pendientes; workflow `52172938956` está en cola sobre el commit del runner de pruebas.

**Cobertura:** `docs/MATRIZ_COBERTURA_PRUEBAS_MAIN.md` clasifica 39 archivos en `juego/pruebas/`. Se añadió un runner para cuatro pruebas que heredan de Node y se amplió la CI para ejecutar las 23 pruebas SceneTree activas y las cuatro Node. `prueba_jugable.gd` queda como prueba histórica del prototipo de superficie, fuera del gate ORIGIN 001. La CI ampliada todavía no ha terminado.

**Pendiente:** integrar dos o más cuerpos visuales en la colisión; usar el presupuesto de satélites/fragmentos en destinos visibles; distinguir biosfera previa y mundo virgen; generar el remanente a partir de la composición; probar múltiples semillas y el hardware real del PO.


## Continuidad — auditoría de recursos pesados y limpieza de audio (27-dic-2026)

**Reanudación exacta:** el trabajo interrumpido estaba en la auditoría de dependencias y recursos de main. Se había terminado el barrido de los 56 scripts GDScript, pero faltaba cruzar rutas con escenas/materiales y excluir lo que no formaba parte del runtime.

**Módulo Planet LOD:** se identificó como módulo no referenciado por escenas jugables: `Planet`, `PlanetCamera`, `Quad`, `Chunk`, `TerrainNoise`. Se trasladó con sus UIDs a `juego/referencias_externas/planet_lod/`, documentado y con `.gdignore`. Aporta ideas de quadtree, LOD, pooling de chunks, culling y origin shifting, pendientes de adaptación original y perfilado.

**Recursos:** tras inspeccionar 56 scripts, 10 escenas y 8 catálogos, se añadieron `.gdignore` a `public`, `images`, `sounds`, `textures`, `materials`, `props` y `resources`. Se conserva todo el contenido. Las rutas activas de audio y la fuente HUD se mantienen. Los MP3 y OGG sin referencia de `audio/` se conservan pendientes de origen/licencia y no deben incorporarse automáticamente al paquete.

**Tamaño de escaneo calculado:** 44 directorios `.gdignore`; 11.620 archivos / 254,7 MiB excluidos de escaneo/importación; 1.722 archivos / 44,8 MiB elegibles. Aproximadamente 69,1 MiB menos quedan elegibles frente al lote anterior. El árbol sigue en ~305,4 MiB, por lo que el tamaño de clone/descarga no se ha reducido.

**Limpieza de audio:** se confirmó que el playback OGG retenido era generado por `cinematica_inicio.gd`. La escena detiene y vacía el stream en `_exit_tree()`. La prueba de fases ahora puede desactivar el audio real y se centra en geometría/tiempos. El nuevo workflow debe confirmar que los avisos de OGG/ObjectDB desaparecen; si no, seguirán como deuda pendiente.

**Auditoría detallada:** `docs/auditorias/AUDITORIA_RECURSOS_PESADOS_Y_REFERENCIAS_2026-12-27.md`. **Colmena:** actualizado. 010A no está aceptada y 010B sigue bloqueada.

**CI final de la auditoría de recursos:** workflow `52187521280` success sobre `cbc4f0405c7f0255e75929fb633da8f2f1c0f696`. Importación, batería, arranque y revisión renderizada Compatibility pasaron; 16 capturas 1280×720 se generaron. La comparación `cbc4f04...main` muestra que los commits posteriores solo actualizaron docs.

**Revisión visual:** 24,45 s contacto visible; 24,5 s fractura; 25 s eyección; 26 s remanente con cicatrices. Se corrige la incidencia de tangencia para esta semilla, no para todas las posibles semillas. La escena sigue usando un impactor; multi-cuerpo y la formación final completa siguen pendientes de ORIGIN 002.

**Audio:** la prueba de fases ya no inicia OGG real (no mide sonido) y los avisos de playback retenido desaparecieron en CI. La cinemática detiene/vacía su player en `_exit_tree()`; aún falta validar salida de escena con reproducción real en una suite específica.

**Brecha multicuerpo verificada:** `cinematica_inicio.gd` muestra varios cuerpos orbitales pero crea un solo proyectil en `_crear_colision()`; `_activar_colision()` solo usa `proyectiles[0]`. La constante `T_ENTRE_CHOQUES` está declarada pero no utilizada. `ModeloColisionCosmica` acepta varias masas y su test las prueba, pero el llamador envía un array unitario; `cantidad_satelites` no gobierna el resultado visual de lunas. PR #67 también crea un solo proyectil. La formación planetaria multicuerpo y la materialización de satélites/escape quedan como brecha explícita de ORIGIN 002.

**N1 profundizado:** se inspeccionaron global.json (SDK 11), 11 csproj, SharedBase archive (IArchivable/DefaultArchiveManager/SArchiveWriterBase), ScriptsBase ProjectGodotCheck/TscnCheck/JSONCheck y proyectos xUnit. Se documentó en `docs/ESTUDIO_N1_THRIVE_BIBLIOTECAS_Y_PATRONES.md`. Los conceptos útiles ya tienen equivalentes parciales en Ecos: Partidas (formato/checksum/migración), Datos (esquemas JSON) y prueba_arquitectura (I/O/entrada/pureza); reutilizar disciplina, no importar .NET 11. AsyncMutex tiene una nota de origen de gist sin licencia; no copiar.

**Adaptación N1 a CI:** añadido al workflow un chequeo explícito de config/features Godot 4.7 + GL Compatibility, run/main_scene aviso.tscn y nombre Ecos del Cosmos, inspirado en ProjectGodotCheck. Run 52188459937 sobre SHA 2e50d151 en ejecución al momento de registrar; pendiente confirmar resultado.
