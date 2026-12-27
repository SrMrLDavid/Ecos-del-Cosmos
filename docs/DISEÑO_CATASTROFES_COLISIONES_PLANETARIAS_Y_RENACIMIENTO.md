# Diseño de catástrofes planetarias, colisiones múltiples y renacimiento — Ecos del Cosmos

**Estado:** propuesta del PO registrada el 27-dic-2026; diseño por implementar y validar. No es canon narrativo cerrado.
**Referencia visual:** vídeo adjunto del PO `1000081245.mp4`, inspeccionado en esta conversación.

## 1. Intención de experiencia

La cinemática debe comunicar una colisión real y sus consecuencias, no un roce ambiguo. Cuando el catálogo anuncie un impacto, los cuerpos deben tocarse/penetrar de forma legible, fracturarse, expulsar material y evolucionar hacia un resultado reconocible. Los encuentros sin contacto siguen siendo válidos solo si el algoritmo seleccionó expresamente un sobrevuelo y la puesta en escena lo deja claro.

El PO propone una escala mayor que el impacto actual: dos o más cuerpos grandes pueden colisionar y la gravedad del sistema puede reunir parte de su materia para formar un planeta nuevo. No todos los fragmentos deben regresar: algunos quedan ligados, otros escapan y otros pueden fragmentarse.

## 2. Secuencia cinematográfica deseada

1. **Contexto orbital:** presentar estrella, cuerpos, masas relativas y órbitas distintas. Los cuerpos que participarán en el evento deben ser los mismos que después aparecen en la toma cercana.
2. **Inestabilidad:** perturbaciones orbitales y acercamiento de dos o más cuerpos; no moverlos de forma teletransportada.
3. **Contacto:** mostrar el primer contacto sobre la silueta visible; evitar que un cuerpo pase por detrás sin que se entienda. El contacto puede ser oblicuo o frontal según el evento.
4. **Transferencia de energía:** destello localizado, onda de choque, material fundido, deformación y fractura. Evitar una explosión blanca que oculte todo el evento durante demasiado tiempo.
5. **Eyección:** separar fragmentos por tamaño, velocidad y dirección; mantener continuidad visual de los cuerpos originales.
6. **Reacreción:** parte del material ligado vuelve a reunirse por gravedad en uno o varios cuerpos. El remanente puede ser irregular/caliente y luego redondearse/enfriarse.
7. **Destino de restos:** material ligado puede formar luna(s), anillo o satélites; material que escapa puede convertirse en asteroides/cometas o quedar en órbita estelar; parte puede caer de nuevo.
8. **Consecuencia planetaria:** mostrar corteza fundida, cráteres, océanos de magma, atmósfera erosionada o reconstituida, según energía y composición.
9. **Transición biológica:** solo después de enfriamiento y condiciones apropiadas se evalúa la posibilidad de nueva química prebiótica y vida.

## 3. Catálogo de sucesos

El selector actual contiene tres resultados iniciales: `impacto_protoplanetario`, `encuentro_cercano` y `sin_gran_colision`. Debe ampliarse gradualmente a:

| Evento | Condición conceptual | Resultado visual |
|---|---|---|
| Fusión de embriones | Masas comparables, velocidad y ángulo compatibles | Un remanente mayor y disco de restos |
| Impacto gigante | Impactor importante contra planeta objetivo | Deformación global, eyección y reacreción |
| Hit-and-run | Ángulo/velocidad oblicuos | El impactor atraviesa parcialmente, conserva un remanente y escapa |
| Asteroide/meteorito | Cuerpo pequeño respecto al objetivo | Cráter, eyección local y posible extinción regional |
| Lluvia de cuerpos menores | Muchos cuerpos pequeños | Cráteres múltiples, polvo y cambios atmosféricos |
| Disrupción | Energía suficiente para superar cohesión/gravedad del objetivo | Fragmentación extensa y remanente parcial o ausente |
| Encuentro cercano | Trayectoria sin contacto | Perturbación orbital, sin fractura ni falsa explosión |
| Sin gran colisión | Ningún evento grande durante la ventana | Formación tranquila; no inventar impacto |

Los pesos iniciales del selector son parámetros de diseño, no frecuencias astrofísicas. La elegibilidad depende de masa, radio, velocidad relativa, ángulo, composición, volátiles y número de cuerpos. La misma semilla y los mismos datos de formación deben reproducir el mismo evento.

## 4. Modelo simplificado de conservación

No se requiere una simulación hidrodinámica completa para la cinemática inicial. Sí se exige un modelo determinista coherente:

`M_total = M_remanente + M_ligada + M_escape + M_vaporizada_perdida`

- `M_remanente`: masa que queda en el planeta principal.
- `M_ligada`: material que permanece gravitacionalmente ligado y puede formar luna/anillo/fragmentos.
- `M_escape`: material que escapa del sistema local.
- `M_vaporizada_perdida`: fracción modelada como perdida del cuerpo local por eyección/volatilización.

La suma de fracciones debe ser 1 dentro de una tolerancia explícita. El modelo puede estimar energía/impulso y angular momentum de forma simplificada; debe etiquetarse como modelo de juego y no como predicción científica exacta.

Para cada fragmento se registran ID, masa, radio, velocidad, composición simplificada, estado (ligado/escape/reacreción) y destino. No hace falta simular miles de rocas individualmente: agrupar por clases de masa y usar instancias/pooling cuando la pantalla lo permita.

## 5. Dos historias planetarias diferentes

### A. Mundo que ya tenía vida
- La catástrofe puede extinguir gran parte de la biosfera o eliminarla por completo, según energía y profundidad del daño.
- Posibles refugios: subsuelo, océano profundo, fuentes hidrotermales o regiones protegidas; solo sobreviven si el modelo de energía/alcance lo permite.
- Si la esterilización es total, no debe aparecer vida nueva inmediatamente. Debe pasar por enfriamiento, química prebiótica y un nuevo proceso de origen.
- Si sobreviven organismos o propágulos, la recuperación ecológica es una rama distinta de la abiogénesis.

### B. Mundo virgen/estéril
- La colisión puede construir un nuevo mundo o alterar uno sin biosfera previa.
- La retención de volátiles, desgasificación, gravedad, masa y distancia estelar condicionan atmósfera/océanos.
- La vida no aparece como efecto instantáneo de la explosión. La secuencia puede terminar en un mundo habitable potencial y dejar que la etapa de origen de vida ocurra mucho después.

## 6. Continuidad de identidades y destino de cuerpos

Cada cuerpo conserva ID, masa, radio, composición, órbita y semilla. El cuerpo que vemos en la fase orbital debe ser el que llega a contacto. Los restos no se reciclan visualmente sin destino: cada clase termina como remanente, satélite, anillo, asteroide/cometa, material reabsorbido o escape.

El mundo final debe derivar de los datos del resultado de colisión, no generarse como un planeta independiente sin relación con la masa y composición de los cuerpos participantes.

## 7. Dirección visual original

El vídeo de referencia utiliza una estética Minecraft/voxel y un efecto de destrucción espectacular. Ecos debe reinterpretar la sensación de escala, contacto, eyección y reacreción mediante su dirección artesanal:
- masas con relieve y materiales rocosos/vidriosos/fundidos;
- fragmentos de tamaños variados y siluetas legibles;
- ondas y destellos localizados, sin llenar toda la pantalla de ruido;
- superficies con cicatrices, cráteres y placas fracturadas;
- capas atmosféricas, nubes, océanos y anillos como sistemas separados;
- cámara que muestre la colisión y después revele el remanente.

No copiar bloques, texturas, modelos, efectos ni música del vídeo.

## 8. Pruebas obligatorias

- Reproducibilidad: misma semilla/formación produce mismos eventos, fracciones y destinos.
- Conservación: suma de masa/fracciones = 1 dentro de tolerancia.
- Contacto: todo evento etiquetado como impacto alcanza contacto real; encuentro cercano no colisiona.
- Catálogo: pruebas de elegibilidad para cuerpo único, cuerpo menor, masas comparables, impacto oblicuo, lluvia y disrupción.
- Destino: cada fragmento termina en un estado válido; no desaparece sin registro.
- Visual: capturas de aproximación, contacto, fractura, eyección, reacreción, mundo final y restos.
- Regresión: el impacto no rompe cámara, audio, entrada, salto de cinemática ni paso a la célula.
- Rendimiento: límites de fragmentos/instancias y coste de CPU/GPU/RAM en calidad baja/media/alta.

## 9. Alcance por fases

1. Ampliar el modelo de datos y selector determinista.
2. Construir un único impacto gigante convincente con conservación y destino de restos.
3. Añadir hit-and-run, asteroide/meteorito y cráter.
4. Añadir lluvia de cuerpos menores y disrupción.
5. Integrar el historial de biosfera/planeta virgen y el enfriamiento/renacimiento.
6. Optimizar la representación mediante agrupación, LOD, pooling y límites por calidad.



## 10. Relación con el Eco, cataclismos del concepto y alcance de ORIGIN

La colisión **no transporta ni crea vida por sí sola**. El documento de identidad `DISENO_Origen_Eco.md` establece que una señal sonora antigua —el Eco— es el misterio que despierta/guía el origen de la vida. La colisión puede crear o destruir condiciones, aportar minerales/volátiles y preparar química prebiótica; el Eco mantiene su función narrativa. Si un mundo estéril se vuelve habitable, la etapa de origen ocurre después del enfriamiento y de la química adecuada, y el Eco es el evento que conecta esa oportunidad con la vida del juego.

Si un planeta ya tenía biosfera, se registra si sobreviven refugios, si la biosfera queda fragmentada o si la superficie queda esterilizada. La recuperación ecológica de supervivientes no debe confundirse con una nueva abiogénesis.

El concepto completo también pide cataclismos raros, señales previas cuando sean razonables, oportunidades de estudiar/evacuar/refugiarse y consecuencias persistentes. La limitación de población y la simulación de entidades lejanas deben ser reglas ecológicas/LOD transparentes, no una purga invisible activada solo para ahorrar RAM. Estas catástrofes jugables pertenecen a etapas posteriores; la cinemática de origen solo presenta una parte del sistema.

**Alcance de versión:** `ORIGIN_001.md` excluye la simulación completa de formación planetaria por colisiones; `HOJA_DE_RUTA.md` la coloca en ORIGIN 002. El trabajo 010A.6.x puede corregir y enriquecer la secuencia de apertura y su modelo simplificado de impacto, pero la simulación multicuerpo completa, con generación del planeta resultante, queda como sistema ORIGIN 002. No ampliar silenciosamente el alcance de ORIGIN 001.

## 11. Primer modelo implementado en main (27-dic-2026)

Se añadió `juego/scripts/vista/modelo_colision_cosmica.gd` (`ModeloColisionCosmica`) y se conectó a `cinematica_inicio.gd`:
- reparte la masa entre remanente, material ligado, material sólido que escapa y gas que escapa;
- garantiza suma de fracciones = 1 y balance de masa dentro de tolerancia;
- acepta una lista de varios impactores en su API, aunque la cinemática actual todavía le pasa un único impactor;
- genera un presupuesto determinista de 12–32 fragmentos y una estimación de satélites, todavía no completamente conectados al conteo visual;
- no pretende resolver hidrodinámica, gravedad N-body ni composición real.

Prueba nueva: `juego/pruebas/prueba_modelo_colision_cosmica.gd`; la prueba de cinemática existente también verifica el nuevo término de gas. Workflow `52172138494` **SUCCESS** sobre SHA `e25055f982d293f8015c02f184bd520ffb7e80d6`. Artefacto visual `18000503013` (16 capturas, 1280×720).

Revisión de capturas de semilla 741: 23.0 aproximación; 24.45 contacto frontal visible; 24.5 fractura; 25.0 eyección; 26.0 remanente con restos/cicatrices. La incidencia de roce no se reproduce en esta semilla. La secuencia sigue siendo una colisión de un impactor contra un objetivo, con fragmentación estilizada y no una fusión multicuerpo de varios planetas. Falta integrar los cuerpos adicionales y hacer que el nuevo remanente derive de su masa/composición.


## 12. Evidencia de la apertura validada — 27-dic-2026

La CI `52187521280` (success, Godot 4.7.2, SHA `cbc4f0405c7f0255e75929fb633da8f2f1c0f696`) generó 16 capturas a 1280×720. En la semilla de prueba se observó:
- 24,45 s: contacto/solapamiento visible del impactor con el objetivo;
- 24,5 s: fractura de la superficie;
- 25,0 s: eyección de fragmentos;
- 26,0 s: remanente visible con cicatrices y material;
- 28–31,5 s: persistencia del remanente durante enfriamiento.

Esto confirma que, para esa semilla, la secuencia no roza el planeta sin tocarlo. No demuestra que todas las semillas generen un impacto, porque el catálogo también contempla encuentro cercano y ausencia de gran colisión; esas dos ramas deben permanecer no destructivas.

La visualización sigue usando un solo impactor y fragmentación de baja complejidad. El algoritmo acepta varias masas, pero el montaje de escena no les da todavía cuerpos independientes ni destinos orbitales. Faltan contacto de 2+ cuerpos, fusión/reacreción desde sus masas/composiciones, satélites/anillos con masa asignada y material de escape con trayectorias persistentes. No se declara este sistema completo; la simulación multicuerpo corresponde a ORIGIN 002.


## 13. Brecha real de la implementación actual: varios cuerpos orbitales no equivalen a varios impactos

La inspección directa de `cinematica_inicio.gd` (main) encontró:
- `_crear_sistema_joven()` muestra varios cuerpos y órbitas distintas; solo selecciona un índice `indice_impactador_principal` para la órbita de encuentro.
- `_crear_colision()` limpia `proyectiles` y añade exactamente un proyectil con masa `masa_impactador`.
- `_activar_colision()` solo asegura/reutiliza `proyectiles[0]`; su segundo `proyectiles.append` es un fallback cuando el array está vacío, no un segundo impactor.
- `T_ENTRE_CHOQUES := 1.1` aparece solo en su declaración y no controla un segundo choque.
- `ModeloColisionCosmica.calcular_reparto()` acepta un `Array` de masas, pero la escena le pasa `[masa_impactador]` (un solo elemento). La prueba del modelo sí prueba dos valores, pero esa prueba unitaria no implica integración multicuerpo en la escena.
- El modelo devuelve `cantidad_satelites`, pero `cinematica_inicio.gd` no consulta ese campo. Las lunas actuales se generan desde `formacion.datos_lunas`, no como resultado de la masa ligada del impacto.

La rama PR #67 también contiene un solo `proyectiles.append` real en su constructor de impacto y el mismo fallback; no aporta una secuencia multicuerpo terminada. Su mejora de órbitas/penetración de superficie puede conservarse, pero no debe etiquetarse como fusión de varios planetas.

**Conclusión de estado:** la colisión de un cuerpo contra el objetivo ya tiene contacto y fragmentación comprobables; la cadena de masa está preparada para recibir varias masas como dato, pero el montaje visual no lo integra. El siguiente diseño ORIGIN 002 deberá convertir cuerpos elegibles en impactores independientes, asignar llegadas/ángulos reproducibles, calcular el resultado con el conjunto completo y materializar los restos ligados/escape/lunas desde ese reparto.
