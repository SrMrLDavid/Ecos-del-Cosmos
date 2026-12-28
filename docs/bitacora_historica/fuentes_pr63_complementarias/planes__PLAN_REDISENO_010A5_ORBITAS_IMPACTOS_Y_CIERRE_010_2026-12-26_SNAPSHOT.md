<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/planes/PLAN_REDISENO_010A5_ORBITAS_IMPACTOS_Y_CIERRE_010_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: a74a320b3f675acfec0d27620150f36a113897d3. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de continuidad cinematográfica 010A.5 — órbitas, impactos y reacreción (26-dic-2026)

**Estado:** auditoría estática de código y trazabilidad. No se ha implementado la corrección descrita aquí.
**PR de desarrollo:** [#62 — 010A.6.2](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/62), rama `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`.
**SHA de referencia verificado:** `03db0cab30cd7bb6f20e14b580afdf8f0e49f42a` (corrección de iluminación). Confirmar HEAD real otra vez antes de editar.
**Colmena:** §14.144.
**Trello:** [AUD-053 — Rediseño de órbitas, impactos y reacreción planetaria](https://trello.com/c/iIayLTVk/60-aud-053-redise%C3%B1o-de-%C3%B3rbitas-impactos-y-reacreci%C3%B3n-planetaria).

## 1. Alcance revisado

Se inspeccionó `juego/scripts/vista/cinematica_inicio.gd` en la rama de PR #62, incluyendo:
- construcción de sistema joven y pistas orbitales;
- construcción de la escena separada de colisión/enfriamiento;
- movimiento de proyectiles e impactos;
- generación y animación de fragmentos de acreción;
- fases, cámara, liberación de raíces y traspaso a la etapa celular.

También se consultaron `juego/scripts/nucleo/partida.gd`, la guía `docs/GUIA_PRUEBA_PO_010A.md`, el body y comentarios de PR #62, y la PR #65 apilada para herramientas de prueba.

**No se inspeccionó el vídeo de referencia en esta auditoría:** no se localizó ni abrió su archivo en el contexto consultado. La secuencia propuesta debe contrastarse con ese vídeo cuando se recupere.

## 2. Hallazgos de órbitas

En `_crear_sistema_joven()` los cuerpos visibles se generan como esferas y reciben parámetros individuales:
- semieje/distancia: `22.0 + i * 5.2`;
- excentricidad: `0.015 + 0.012 * (i % 4)`;
- inclinación: `-5.0 + i * 2.1` grados;
- fase inicial: `i * 0.9 + 0.4`;
- velocidad: `0.35 / sqrt(dist / 22.0)`.

En `_animar_sistema()` se actualiza un radio polar simplificado y una coordenada vertical derivada de la inclinación. Las pistas se crean con toros concéntricos, orientación común salvo inclinación y baja opacidad.

**Conclusión:** no son literalmente una sola órbita: los semiejes y velocidades difieren. Sin embargo, las inclinaciones están dentro de un intervalo pequeño (aprox. −5° a +5.5°), las pistas comparten una presentación muy parecida y los cuerpos son visualmente homogéneos. Desde la cámara actual es fácil leerlas como carriles coplanares o una misma órbita. La diferencia matemática no se traduce en legibilidad suficiente.

## 3. Hallazgos de continuidad entre sistema e impacto

La fase 2 construye los planetas del sistema joven dentro de una raíz propia. Al entrar en la fase 3 se libera la raíz anterior y se construye otra escena `ColisionYEnfriamiento`. La nueva escena no conserva referencias a los nodos planetarios de la fase 2 ni identifica cuál de esos cuerpos continúa como planeta objetivo.

La fase de colisión construye directamente el cuerpo central final desde los datos del planeta seleccionado y crea una lista de impactores adicionales. Sus trayectorias se generan con direcciones aleatorias reproducibles por semilla, pero no se presentan con identidad, masa relativa o relación inequívoca con los cuerpos vistos en la fase 2.

**Conclusión:** falta continuidad perceptible entre el sistema orbital mostrado y los cuerpos de la colisión. El espectador no puede identificar con seguridad qué planeta se aproxima, cuál recibe el impacto ni si el evento es planeta-planeta o fragmentos menores.

## 4. Hallazgos de impactos y reconstrucción

En `_animar_colision()` el impacto se dispara por tiempo de llegada calculado, no por una prueba geométrica de contacto entre mallas. Al llegar:
- `_impacto()` incrementa `choques_hechos`;
- enciende una luz de choque;
- aumenta la escala del cuerpo central;
- oculta el nodo impactor (`p["nodo"].visible = false`);
- crea un cascarón de choque temporal y partículas;
- llama a `_crear_acrecion()`.

El planeta central ya existe como malla final antes del impacto. No hay fractura de su silueta, separación de fragmentos de la corteza, pérdida parcial de masa, disco de escombros ligado ni una fase visible de reacreción del cuerpo principal.

`_crear_acrecion()` añade una marca superficial y ocho fragmentos pequeños por impacto. `_animar_acrecion()` los desplaza brevemente hacia fuera y de regreso a la superficie, y luego los elimina. Esto es un gesto visual de acreción, no una reconstrucción de un planeta fragmentado. Las lunas se crean desde `formacion["datos_lunas"]` al enfriarse el mundo; no se ve su procedencia desde el disco de restos del impacto.

**Conclusión:** la implementación actual comunica una lluvia de impactores sobre un planeta preexistente con destellos/partículas y marcas. No comunica todavía una colisión entre protoplanetas con fractura, dispersión, redistribución de masa y reacreción extensa. Las pruebas actuales verifican contratos, parámetros de ondas, fases y estabilidad; no prueban por sí mismas una colisión planetaria legible.

## 5. Correcciones previas que sí están verificadas

- La propiedad incorrecta `TorusMesh.radial_segments` se corrigió a `ring_segments` en la cadena previa.
- La iluminación de relleno `LuzRellenoMundo` evita que la toma de mundo quede casi negra; el artefacto renderizado asociado a `03db0cab...` fue inspeccionado.
- Iteraciones previas redujeron la dominancia de cascarones de onda; comentarios de PR #62 registran varias inspecciones y ajustes de CI.
- La observación de que las ondas ocupaban demasiado encuadre fue registrada; ocultar la concha en la fase de impactos resolvió el problema de composición de la onda, pero no resuelve la claridad del impacto.

Estas correcciones no se deben revertir al rediseñar la secuencia.

## 6. Propuesta de rediseño para 010A.5

### 6.1 Contrato determinista de evento

Crear un pequeño modelo de evento basado en la semilla de la partida. Como mínimo, registrar:
- ID estable de cada cuerpo;
- masa relativa, radio, densidad/composición visual;
- semieje, excentricidad, inclinación, nodo ascendente y anomalía/fase;
- cuerpo objetivo e impactor identificados;
- velocidad relativa y ángulo de impacto;
- clase de resultado seleccionada;
- fracciones aproximadas de masa final, restos ligados, satélite/disco y material que escapa.

No ejecutar hidrodinámica real ni una simulación gravitatoria costosa. Usar reglas deterministas y resultados artísticos acotados.

### 6.2 Órbitas legibles sin falsificar la escala

- Dar a cada órbita diferencias visibles pero plausibles de inclinación, excentricidad, fase y orientación del plano (nodo ascendente).
- Dibujar carriles finos y tenues, sin anillos brillantes dominantes.
- Separar visualmente los radios orbitales y evitar que las pistas se superpongan desde el encuadre elegido.
- Mantener coherencia entre semieje, velocidad orbital aproximada y masa estelar; no sortear valores sin relación.
- Marcar de forma visual discreta el par que va a interactuar (cambio de cámara, encuadre, trayectoria o material), sin convertir la escena en una interfaz llena de etiquetas.

### 6.3 Continuidad de los cuerpos

El cuerpo objetivo y el impactor que se ven en el sistema deben ser los mismos IDs/modelos que continúan en la fase de impacto. La cámara debe seguir el par o cortar de forma comprensible al mismo evento. No crear un planeta final desconectado y después arrojarle rocas anónimas.

### 6.4 Coreografía legible de impacto

Secuencia mínima:
1. aproximación con trayectorias distintas;
2. identificación visual inequívoca de dos cuerpos;
3. contacto físico visible;
4. deformación/compresión breve;
5. eyección de material y fragmentación superficial;
6. expansión del disco/nube de restos;
7. reacreción parcial, con algunos fragmentos que se unen al remanente y otros que permanecen en órbita o escapan;
8. cuerpo final con silueta/materiales alterados;
9. enfriamiento, diferenciación y transición al origen de vida.

El evento debe permitir distinguir si se trata de fusión, impacto rasante/hit-and-run, eyección/cráter o disrupción. Para esta apertura puede elegirse una secuencia principal fija por semilla; no es necesario mostrar todos los resultados en una sola cinemática.

### 6.5 Conservación narrativa y visual de masa

No todos los restos deben regresar. Mostrar categorías visuales coherentes:
- masa incorporada al cuerpo final;
- material que queda ligado como disco o satélite;
- fragmentos en órbita estelar;
- material expulsado que escapa.

No mostrar una luna nueva si no se ha generado material ligado suficiente. No convertir la escena en una explosión Hollywood genérica: escala, ángulo y masa determinan el resultado.

### 6.6 Restricciones de plataforma

- Mantener Compatibility y presupuesto modesto.
- Preferir pocas mallas reutilizadas, instancias agrupadas y partículas limitadas; evitar cientos de rigid bodies o fractura física en tiempo real.
- Separar datos del evento y capa visual para que la semilla reproduzca la misma secuencia.
- Probar a 1280×720 y al menos un perfil móvil de baja calidad.
- Las capturas de CI no sustituyen la prueba del PO en su Radeon y Moto G54.

## 7. Plan de implementación y puertas

1. Confirmar el HEAD real de PR #62 y revisar cambios posteriores a este corte.
2. Recuperar/inspeccionar el vídeo de referencia del PO y registrar qué principios visuales se tomarán, sin copiar recursos.
3. Diseñar el contrato determinista del evento y una storyboard técnica con tiempos/cámara.
4. Implementar órbitas distinguibles y continuidad de IDs entre fases.
5. Implementar una colisión principal visible con deformación, fragmentación, dispersión y reacreción parcial.
6. Implementar el remanente, disco/satélite/escape y enfriamiento.
7. Añadir pruebas deterministas para masas/fracciones, IDs, orden temporal, límites de fragmentos y liberación de nodos.
8. Ejecutar CI headless, revisión renderizada y paquete sobre el mismo SHA; inspeccionar manualmente las capturas.
9. Auditar PR #65 (Consola Admin) como herramienta de prueba solicitada por el PO; decidir si se incorpora a la candidata final 010A o se entrega como herramienta opcional, sin fusionar PR por separado.
10. Actualizar la guía de prueba y entregar un ZIP fuente con manifiesto/hash del SHA final.
11. Esperar la prueba física/auditiva del PO y su aceptación expresa. Solo entonces liberar la puerta de 010B/Entrada 011.

## 8. Estado de la Consola Admin — PR #65

Se localizó una PR abierta/en borrador:
- [PR #65 — Consola Admin](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/65).
- Rama: `feature/consola-admin-pruebas-20261226`.
- Base apilada sobre la rama de PR #62; no debe integrarse ni redirigirse por separado sin reconciliar dependencias.
- Autoload `ConsolaAdmin`, acceso por clave local, F10, comandos de estado/etapas, fase/omitir cinemática y herramientas de protocélula/evolución.
- `Partida.modo_pruebas` bloquea guardados normales tras activar consola durante esa sesión para evitar contaminar ranuras.
- CI reportada sobre HEAD `9f500c91cf36c93c352b859305ca0ab439d06894`: headless `51886818413`, visual `51886818434`, paquete `51886818411`, los tres en success. Capturas de acceso y consola inspeccionadas; paquete fuente 278 archivos.
- Pendiente ejecutar manualmente los comandos, saltos de fase, verificar que el bloqueo de guardado no tiene rutas de bypass y probar interfaz táctil/PC/Moto G54.
- La clave/hash de cliente es una barrera de comodidad, no seguridad real. No debe habilitar herramientas de desarrollo en builds públicas ni usarse como control de seguridad online.
- La consola no es editor anatómico, no implementa IA de población ni convierte descendientes en organismos autónomos.

## 9. Límites y no objetivos

- Esta auditoría no afirma que se haya modificado o probado el código de colisión.
- No se ejecutó Godot localmente ni se validó hardware físico.
- No se implementa un motor de impactos planetarios científicamente exacto; se implementa una presentación determinista y coherente.
- No se cambia el canon de universo compartido, historia de biosferas o misterio de la manzana.
- No se inicia 010B ni Entrada 011.
- No se fusiona PR #62, #63 o #65 y no se modifica `main`.

## 10. Criterios de aceptación de la corrección

- El espectador puede identificar sin explicación verbal el cuerpo objetivo y el impactor.
- Las órbitas no parecen un único carril; cada una se distingue desde la cámara y mantiene movimiento consistente.
- Se ve el contacto y una consecuencia física en la silueta/material del remanente.
- Se distingue material que vuelve, material que queda ligado y material que escapa.
- La toma final muestra el planeta resultante, no solo el planeta original con color cambiado.
- La secuencia es determinista por semilla y no excede límites de rendimiento definidos.
- CI, capturas, paquete y manifiesto corresponden al mismo SHA.
- El PO prueba el paquete exacto y acepta expresamente antes de 010B/011.


## 11. Bitácora de implementación inicial (26-dic-2026)

**PR de implementación vigente:** [#67 — órbitas elípticas, continuidad de cuerpos y reacreción](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/67), borrador, apilada directamente sobre el HEAD correcto de PR #65. **PR #66** queda sustituida y marcada NO FUSIONAR.
**Rama vigente:** `chatgpt/ORIGIN001-010A5-impactos-reacrecion-20261226-v2`.
**Base vigente:** `chatgpt/ORIGIN001-admin-consola-pruebas-20261226` (HEAD `9f500c91...`, PR #65), que depende de PR #62. La rama `feature/consola-admin-pruebas-20261226` estaba atrasada y no incluía la protección `Partida.modo_pruebas`.
**Último SHA vigente al corte:** `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`.

### Cambios iniciales en rama
- Se añadió reutilización de los nodos del mundo objetivo y del impactor vistos en el sistema joven, trasladándolos a la toma de colisión; el objetivo mantiene la geometría del mundo seleccionado.
- Se añadieron metadatos por cuerpo: ID, masa, radio visual, semieje, excentricidad, inclinación, nodo ascendente, fase y velocidad.
- Se añadieron planos orbitales distintos y posición orbital con rotación de nodo e inclinación.
- Se selecciona el impactor principal por masa.
- Se añadió un modelo determinista y explícito de reparto visual de masa entre reacreción, material ligado y material que escapa; las fracciones suman 1.
- Se cambió la trayectoria para alcanzar la superficie del objetivo.
- Se añadió deformación temporal del remanente, fragmentos de eyección acotados, fragmentos que regresan, restos ligados que permanecen en órbita y restos que escapan, además de un disco tenue de escombros.
- Se amplió `prueba_cinematica_fases.gd` para comprobar continuidad de identidades, planos orbitales, balance de fracciones y persistencia de restos ligados.
- Se actualizó `.github/workflows/010a-package-review.yml` para incluir la rama de PR #66 y describir la cadena de dependencias.

### Incidencia de CI y correcciones
- La primera ejecución de headless sobre `32f80835...` falló en la prueba de fases: el arnés de test no construye el ambiente completo, por lo que las búsquedas directas de luces no encontraban nodos; además se intentó preservar transformación global al reparentar nodos fuera del árbol. La aserción de los frentes de onda también se ejecutó antes de añadir la fuente correspondiente a la escena de impacto.
- Se corrigió el traslado de cuerpos con `remove_child/add_child` y se añadieron los dos frentes de onda a la fase de impacto.
- Se descubrió que la escena real crea `LuzEstrella` y `LuzSol` en `_crear_ambiente()`; se eliminaron luces duplicadas y se hicieron seguras las búsquedas opcionales en `_mostrar_fase()`.
- Commits iniciales en la rama sustituida: `daee826d...`, `b387a7b1...`, `32f80835...`, `f71d4d88...`, `ffcc09c1...`, `f67e6008...`, `daea635a...`.
- Traslado y adaptación a la base correcta PR #65 en la rama vigente: `7fe50fae...`, `cd126edb...`, `7404cecc...`, `8149d3df...`, `086c7607...`, `8bb7d1f3...`, `57e48a8f...`.
- En la rama sustituida, sobre SHA `daea635a...`, headless run `51897936274` y paquete run `51897936265` terminaron **success** (todas las suites y empaquetado fuente). Son evidencia preliminar del cambio cinematográfico, pero no validan la base correcta de Consola Admin.
- La rama vigente PR #67 termina en SHA `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`. Headless + revisión visual run `51899631719` y paquete run `51899631667` están en curso sobre ese SHA. En headless run `51899631719` (SHA `66371096...`) pasaron importación, apertura/microcinemática, device/prompt, funcional/UI, diagnóstico de navegación/recursos y audio estricto, pero la fase de captura visual falló. Paquete run `51899631667` terminó success sobre SHA `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`: importación, pruebas dirigidas, input/prompt, funcional/UI, diagnóstico de recursos, audio estricto, ZIP y manifiesto pasaron. Artifact `17893076663`; ZIP interior 278 archivos fuente, SHA-256 `849814af646bdade423e7cf903272bffdc0ea8054aeb5789d479c4f86ad9df47`; SHA-256 exterior `61284de112f98fde3b48f24d1c350f7ac37aa15b52748219d6ddf6f823fd8caf`. Ambos ZIP verificados sin cachés ni archivos temporales. No declarar verde hasta que ambos runs finalicen y se inspeccione el artefacto visual.

### Referencia visual del PO
Se buscó el vídeo de referencia mencionado en conversaciones anteriores en la Biblioteca/archivos disponibles, pero no apareció un vídeo coincidente. Por tanto, no se afirma haberlo inspeccionado. El diseño actual se basa en la descripción del PO y la auditoría de código. Si se requiere una comparación fiel con el vídeo, será necesario volver a adjuntarlo.

### Estado exacto
- **Idea y plan:** documentados.
- **Código:** implementación inicial en PR #66, aún en validación.
- **CI:** una ejecución preliminar falló; corrección aplicada; nueva ejecución pendiente.
- **Revisión visual de la nueva colisión:** pendiente de artefacto renderizado actualizado.
- **Prueba manual/física/auditiva:** pendiente.
- **Aceptación del PO:** pendiente.
- **Integración:** no fusionado; PR #62, #63, #65 y #67 siguen abiertas; PR #66 queda abierta solo como historial sustituido y no debe fusionarse.
- **010B/Entrada 011:** bloqueadas hasta que 010A cumpla sus puertas y el PO la acepte.


## 12. Corrección de la base de trabajo y evidencia visual histórica (26-dic-2026)

La revisión de referencias confirmó que la rama `feature/consola-admin-pruebas-20261226` no era el HEAD de PR #65. Su archivo `juego/scripts/nucleo/partida.gd` no incluía `modo_pruebas`, mientras que la rama real `chatgpt/ORIGIN001-admin-consola-pruebas-20261226` sí incluía el bloqueo de guardado y la versión corregida de comandos en memoria. Se creó PR #66 sobre la rama antigua por error; no se fusiona ni se borra. El trabajo se trasladó y adaptó a PR #67, basada directamente en el HEAD real de PR #65. La guía de prueba también se amplió con el uso de la consola Admin y su bloqueo de guardado por sesión.

### Artefacto visual anterior
Se descargó e inspeccionó el artefacto histórico `origin001-visual-review-1280x720.zip` de la revisión anterior. Las capturas 23–31.5 s confirman el problema original: no se identifica con claridad el contacto entre objetivo e impactor, la eyección no se lee como transferencia de material y el planeta parece aparecer aislado tras el encuentro. Este artefacto es anterior a PR #67 y solo sirve como evidencia del defecto; no valida la nueva implementación.

### CI de la rama vigente
- PR #66 (base obsoleta), SHA `daea635a...`: headless `51897936274` y paquete `51897936265` terminaron success.
- PR #67, base correcta PR #65, HEAD `57e48a8f...`: todavía no hay run confirmado al corte.
- El workflow headless de PR #67 se amplió para producir capturas renderizadas 1280×720 (menú, carga, apertura y microcinemática) además de las suites headless. La ejecución y revisión del artefacto siguen pendientes.


### Continuidad orbital refinada (rama vigente PR #67, 26-dic-2026)
- El impactor principal tiene una órbita excéntrica y un periastro planificado cerca de la órbita del mundo objetivo al final de la fase de sistema joven.
- Al pasar a la toma de colisión, el sistema captura la posición relativa real entre impactor y objetivo **antes** de mover los nodos de su raíz orbital a la raíz de colisión. Esto evita teletransportar el impactor a una posición arbitraria.
- La aproximación utiliza una curva de Bézier cuadrática con aceleración visual progresiva hasta el punto de contacto.
- Las trayectorias orbitales se dibujan como cintas triangulares finas y translúcidas (ancho acotado), calculadas con los mismos parámetros de excentricidad, inclinación y nodo ascendente que gobiernan el movimiento.
- La prueba ahora avanza 7.5 s de órbita, comprueba que el inicio de la aproximación está a una distancia coherente del contacto y valida continuidad de identidad y reparto de masa.
- HEAD actualizado de PR #67 al corte: `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`. La revisión de código detectó y corrigió una declaración duplicada de `cuerpo_central` antes de ejecutar la validación final.


### CI exacto sobre el HEAD vigente (26-dic-2026)
- Se añadió un trigger `pull_request` a los workflows en la base PR #65 y se alinearon ambos archivos en PR #67. Los checkouts usan `github.event.pull_request.head.sha` para validar el commit de la PR, no el merge ref.
- HEAD probado: `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`.
- Headless + visual: run `51899631719`; targeted tests de apertura/microcinemática y device/prompt pasaron; funcional/UI sigue en curso, después recursos/audio/capturas.
- Paquete fuente: run `51899631667`; importación de proyecto en curso.
- El run de paquete `51899492070` usó el SHA previo `d52f6f6...` y no cuenta como validación final.


### Paquete fuente exacto validado
- Run `51899631667`: success.
- Artefacto Actions `17893076663` (exterior `ecos-del-cosmos-origin001-010a-source-9af886231ea0fdac19cedb6f723330e05fb99986`).
- Archivo interior `Ecos-del-Cosmos-ORIGIN001-010A-66371096e2a6.zip`, 278 archivos fuente.
- SHA-256 interior: `849814af646bdade423e7cf903272bffdc0ea8054aeb5789d479c4f86ad9df47`.
- SHA-256 exterior: `61284de112f98fde3b48f24d1c350f7ac37aa15b52748219d6ddf6f823fd8caf` (coincide con digest de artefacto).
- `unzip -t` en ZIP exterior e interior: OK. No contiene `.git`, `.godot`, `.import`, temporales ni cachés. Es solo fuente; no ejecutable ni APK.
- Headless/visual run `51899631719`: suites headless, navegación/recursos y audio estricto pasaron; captura visual 1280×720 todavía en curso.


### Auditoría visual de la primera captura y correcciones (26-dic-2026)
- Run `51899631719` sobre SHA `66371096...`: todas las suites headless y audio estricto pasaron, pero el paso de capturas falló.
- Error repetido: `Trying to assign invalid previously freed instance` en `_animar_acrecion` al asignar un `MeshInstance3D` tipado antes de validar la referencia. Corregido usando una referencia `Variant`, validación `is_instance_valid` y casteo posterior.
- Revisión de `diagnostico_cap_19_0.png`: el sistema joven era demasiado oscuro y no se distinguían pistas orbitales; el polvo dominaba y los cuerpos eran demasiado pequeños. El material de pista y escala se ajustaron; se redujo la densidad/brillo del disco de polvo y se ampliaron cuerpos.
- Revisión de `apertura_cap_25_0.png`: el cascarón local de impacto crecía a escala 8 y ocultaba el planeta; el material fundido alcanzaba alpha 0.8 y el disco era demasiado grueso/opaco. Se redujo la onda a escala 3.5/0.85 s, alpha de material fundido a 0.28 y el disco a un anillo más fino/translúcido; se reforzó la compresión del remanente.
- Se añadieron capturas en 24.0 y 24.45 s para ver la aproximación final antes del contacto.
- HEAD actual `5f7b43103405e9fd7dce710b9d8547b05ff444b0`: headless+visual run `51900302809` y paquete `51900302800` pendientes. No declarar corregido hasta inspeccionar el nuevo artefacto y obtener runs verdes.


### Paquete fuente exacto HEAD 5f7b431 (26-dic-2026)
- Run de paquete `51900298555`: success sobre SHA `5f7b43103405e9fd7dce710b9d8547b05ff444b0`.
- Artefacto `17893650625`, digest exterior `94257c342c29ef0ad9b4478bfb6a76c0f42bb71e87d371296b56c57dbc5c0a79`.
- ZIP interior `Ecos-del-Cosmos-ORIGIN001-010A-5f7b43103405.zip`, 278 archivos fuente; SHA-256 `031edae65eaac8d5983f580429a73ac26e9f29056090a621bb5eceac3a9256c1`.
- Integridad ZIP exterior/interior: OK; no contiene `.git`, `.godot`, `.import`, temporales ni cachés.
- Headless+visual run `51900290609` sobre el mismo SHA: todas las suites headless y audio estricto pasaron; capturas renderizadas siguen en curso.


### Plano de impacto más cercano y validación unificada (26-dic-2026)
- La revisión visual del artefacto anterior mostró las órbitas diferenciadas y el sistema joven legible, pero el plano de impacto seguía demasiado lejos y el contacto dejaba un pequeño hueco visual.
- Se acercó la cámara durante fase 3, se ajustó el punto de contacto a `radio_objetivo + 0.95 × radio_impactor`, se añadió captura exacta en 24.5 s y pruebas para geometría/material orbital, cámara cercana y llegada al radio de contacto.
- La prueba documenta que el factor 0.95 calibra la diferencia entre radio nominal y silueta renderizada.
- PR #67 se actualizó con la base vigente de PR #65 mediante merge commit; comparación actual: ahead 33 / behind 0, PR mergeable/clean. No se fusionó ninguna PR.
- Se consolidó la validación final en `.github/workflows/010a-package-review.yml`, que ahora ejecuta todas las suites, audio, capturas renderizadas y empaquetado en un mismo run/SHA.
- HEAD vigente: `0e6f7bfdd20b0b544f6ec02805d2a8e85f81ee95`.
- Run unificado: `51901269163` (pendiente). Debe terminar success y el artefacto visual debe inspeccionarse antes de declarar 010A.5 validada.


### Corrección del arnés de pruebas y revalidación (26-dic-2026)
- Run unificado anterior `51901269163` sobre `0e6f7bf...` falló en el test `prueba_cinematica_fases.gd`: el test crea un `Node3D` con script fuera de una escena, por lo que no se ejecuta `_ready()`; el `WorldEnvironment.environment` y la `Camera3D` quedaban nulos. La prueba intentaba cambiar `background_color` y mover la cámara, y agotó su timeout.
- Corrección del arnés: llamada explícita a `_crear_ambiente()` antes de preparar las fases, para inicializar cámara, luces y entorno como en el juego.
- HEAD actual `4c6339cadbbd461f5b4e47ec4c8a3db26b91328f`.
- Targeted tests de apertura/orbitas/impacto/traspaso/microcinemática: success en run `51901547939`.
- Headless visual run `51901547939` sigue con funcional/UI, diagnósticos, audio y capturas pendientes.
- Paquete run de PR `51901547915` y run push `51901543926` están en curso; ambos usan el mismo HEAD. No declarar validación final hasta revisar todos los pasos y artefactos.


### Revisión visual aprobada en CI y refinamiento final (26-dic-2026)
- HEAD `4c6339cadbbd461f5b4e47ec4c8a3db26b91328f`: paquete run PR `51901637900` y headless+visual run PR `51901637952` terminaron success. Se generaron capturas y ZIP fuente en el mismo SHA.
- Revisión humana de las capturas: sistema joven legible con pistas orbitales diferenciadas; aproximación y contacto en 24.5 s visibles; fragmentos y reacreción aparecen. Deuda restante: el disco de escombros y el cascarón todavía dominaban el encuadre.
- Refinamiento posterior en HEAD `3d26e2d8b05cf49cc7f811500be18f76281c5b79`: FOV de cámara más cerrado durante el impacto, disco más fino y menos opaco, cascarón local menor y menos intenso; el plano de enfriamiento abre ligeramente el encuadre.
- Validación actual de HEAD `3d26e2d8b05cf49cc7f811500be18f76281c5b79`: headless+visual PR run `51902038067` y paquete PR run `51902038075` pendientes; package push run `51902034322` también se inició. Inspeccionar artefactos nuevos antes de decidir si la deuda visual está resuelta.


### Banda de escombros temporal y última comprobación (26-dic-2026)
- La revisión visual del HEAD `3d26e2d...` confirmó que la cámara de impacto se acercó, el contacto era legible y había eyección de fragmentos; aun así, el disco orbital permanecía demasiado marcado en tomas posteriores.
- El disco de escombros ahora es una banda más fina (`outer-inner = 0.15`), con transparencia y alpha inicial 0.18; se desvanece a cero y se oculta tras 3.5 s. Los fragmentos individuales siguen representando material ligado/escape.
- Se añadieron aserciones para verificar geometría/transparencia del disco y FOV de impacto cercano.
- HEAD actual de PR #67: `fbe0f7ed7a898de4e786f64c3db621589d6ff4ed`.
- Validación unificada final: paquete run `51902526287` (en curso), que ejecuta importación, pruebas dirigidas, suites funcionales/UI, diagnósticos, audio, capturas renderizadas y ZIP fuente en un mismo SHA.


### Corrección de ámbito del callback y reintento (26-dic-2026)
- El run `51902526287` sobre `f4a373e...` detectó error de parseo: `fade_disco` se declaraba dentro del bloque `if` pero el callback de ocultación estaba fuera de su ámbito. No fue un fallo de la lógica física ni de las pruebas visuales.
- Corrección: el callback ahora queda dentro del mismo bloque de validez y comprueba que el nodo siga válido antes de ocultarlo.
- Se retiraron las aserciones directas sobre la clase/recurso TorusMesh para mantener el contrato de prueba centrado en el comportamiento visible; se conserva la aserción de zoom FOV y contacto. La transparencia y el fade se verifican en captura.
- El workflow aplica timeout con terminación forzada tras el margen de gracia para que un test bloqueado no consuma indefinidamente el runner.
- HEAD actual `fbe0f7ed7a898de4e786f64c3db621589d6ff4ed`; paquete unificado run `51902877444` pendiente.


## Continuidad — revisión del 26-dic-2026, corte 07:37 (Bogotá)

- Se revisó el trabajo interrumpido. El HEAD que falló fue `f4a373e...`: el test descubrió un error de sintaxis en la llamada de ocultación del disco temporal (`fade_disco`). Se corrigió el callback usando `Callable(disco_escombros, "hide")`.
- Antes de esa corrección se eliminó una aserción que asumía que el nodo opcional `DiscoEscombros` siempre existía en una fase en la que todavía no se había creado; esa prueba era inválida por orden de preparación, no evidencia de un fallo de la cinemática.
- HEAD `fbe0f7ed7a898de4e786f64c3db621589d6ff4ed` superó importación, pruebas dirigidas de cinemática/traspaso/microcinemática, entrada, colección funcional/UI, diagnósticos, audio estricto, capturas 1280×720 y empaquetado (runs PR `51902883322` y `51902883337`). Se inspeccionó el conjunto de capturas: órbitas diferenciadas y aproximación/contacto visibles; la eyección se percibe, pero el cascarón de choque sigue siendo un recurso visual circular bastante notorio en 24.5–28 s. La banda/disco posterior queda más discreta.
- El callback se corrigió después en HEAD `50ded94179a45464b901f728d12a0cafaa52d941`; el paquete push run `51948872535` está en curso. No se debe atribuir a este HEAD el éxito de los runs de `fbe0f7e...` hasta que finalice la nueva ejecución.
- Estado de revisión: la continuidad orbital, el contacto y la dispersión se entienden mejor que en la versión anterior; todavía se debe evaluar si reducir aún más el cascarón circular mejoraría la lectura sin perder claridad del impacto. No añadir más cambios visuales hasta inspeccionar el artefacto de `50ded94...` salvo que la nueva captura revele una regresión.
- No se ha hecho prueba en el equipo físico del PO. El ZIP de CI es fuente Godot, no ejecutable instalable. 010A no está aceptada; 010B/Entrada 011 siguen bloqueadas.


## Continuidad — segundo corte del 26-dic-2026 (07:42 Bogotá)

- HEAD `50ded94179a45464b901f728d12a0cafaa52d941`: runs PR `51948877096` (Godot headless + visual) y `51948877170` (paquete) terminaron success. Pruebas dirigidas, importación, input, funcional/UI, recursos, audio estricto, capturas y ZIP fuente completaron sin errores.
- Artefactos del SHA `50ded941...`: visual `origin001-visual-review-1280x720-50ded94179a45464b901f728d12a0cafaa52d941`, ID `17912476881`, digest del artefacto `afc57e2e46e331563fe513a81a71bb9b689bf34cd8af7b7c759b9ff66aa82cc2`; paquete `ecos-del-cosmos-origin001-010a-source-50ded94179a45464b901f728d12a0cafaa52d941`, ID `17911689750`.
- ZIP interno `Ecos-del-Cosmos-ORIGIN001-010A-50ded94179a4.zip`: 278 archivos fuente; hash SHA-256 `830c1f8faf0755ee306b588bca62cb7ffcd636b08cd5c4297d4c1a2e86edab08`; `unzip -t` pasó. No es un ejecutable: se abre/importa en Godot 4.7.2.
- Inspección de captura `apertura_cap_24_5.png`: la aproximación y contacto se distinguen, pero persiste un halo naranja circular excesivo (capa fundida a escala amplia, luz de rango global y onda local grande). No se considera resuelto solo porque CI esté verde.
- Corrección posterior en rama: capa fundida reducida a escala 1.12 del radio del objetivo; opacidad máxima 0.14; luz de choque limitada a rango 24 y energía 4.5; cascarón de onda local reducido a escala 1.55 y alpha 0.16 con duración menor.
- Se añadieron aserciones que impiden reintroducir halo fundido mayor que 1.2 radios, alpha superior a 0.15 o luz con rango mayor a 24.
- HEAD actual `9229b95930c626102b015cf9634cec00fe56e333`; validación exacta pendiente: PR headless+visual `51949320503`, PR paquete `51949320584`, push headless+visual `51949316586`, push paquete `51949316592`.
- El PO aún debe realizar prueba física/auditiva en Windows/Radeon y Moto G54 y aceptar 010A expresamente. No iniciar 010B/011.


### Revisión del halo de choque y segunda reducción (26-dic-2026, 07:46 Bogotá)
- La captura `apertura_cap_24_5.png` del HEAD `9229b959...` confirmó que, aunque el cuerpo impactor y el contacto eran más claros, el anillo/halo naranja aún dominaba la escena. Por tanto, el criterio visual anterior no se consideró satisfecho.
- Se identificó la contribución de tres elementos: capa fundida sobredimensionada, luz de choque de alcance amplio y cascarón local de onda.
- Segunda reducción: capa fundida a 0.92× radio del objetivo, alpha máximo 0.10; onda local a escala 0.92, alpha 0.09 y 0.5 s; luz local se mantiene con rango 24 y energía 4.5.
- Las aserciones de regresión se endurecieron: capa fundida ≤0.95× radio, alpha ≤0.11 y luz ≤24.
- HEAD actual `7a497d802ac2ae9d1e783f818919b6f5e7ba0f7d`; validación push `51949853566` (paquete) y `51949853640` (headless+visual) pendiente. Revisar las nuevas capturas antes de más cambios.


## 12. Revisión ampliada solicitada por el PO: eventos probabilísticos, destrucción real y morfología planetaria (26-dic-2026)

**Auditoría detallada:** [AUDITORIA_BRECHAS_DESTRUCCION_EVENTOS_PROBABILISTICOS_Y_MORFOLOGIA_PLANETARIA_2026-12-26.md](../auditorias/AUDITORIA_BRECHAS_DESTRUCCION_EVENTOS_PROBABILISTICOS_Y_MORFOLOGIA_PLANETARIA_2026-12-26.md).

El PO aclaró que el objetivo no es simplemente corregir el halo naranja: la cinemática debe poder presentar sucesos distintos según probabilidad y semilla, y mostrar destrucción/reconstrucción cuando el suceso lo requiera. Se amplía por tanto el alcance funcional y los criterios de aceptación de 010A.5.

### 12.1 Estado honesto del código inspeccionado
En HEAD `7a497d802ac2ae9d1e783f818919b6f5e7ba0f7d`:
- Existe una coreografía básica de impacto; no hay todavía destrucción/reconstrucción planetaria completa.
- El impactor se reduce a escala cero y se elimina; no se fractura ni se convierte en nube de fragmentos.
- El planeta objetivo ya está construido intacto antes del impacto; solo se comprime/deforma brevemente y recupera escala.
- Se crean hasta 64 partículas, una marca y 12 fragmentos pequeños por evento. Estos gestos no equivalen a fractura extensa del planeta.
- La clase de resultado actual solo distingue fusión/acreción e impacto rasante según ángulo. No hay todavía catálogo probabilístico con impactos menores, lluvia de cuerpos, hit-and-run, disrupción, encuentro cercano y ausencia de colisión gigante.
- Las proporciones de masa son aproximaciones para coreografía, no una simulación física exacta.
- `FormasPlaneta` contempla algunas formas, pero la mayoría de cuerpos de la cinemática siguen siendo esferas; la forma irregular es de baja resolución y no equivale a relieve geológico. No hay atmósfera independiente en esta clase.

### 12.2 Nuevo alcance obligatorio
**A. Selección procedural de eventos:** catálogo ponderado por precondiciones, arquitectura orbital, masas, composición y semilla. La misma semilla debe reproducir el mismo suceso; distintas semillas pueden elegir sucesos diferentes. Debe existir la posibilidad de no tener colisión gigante.

**B. Familias de eventos:** acreción/impacto de embriones; impacto rasante; asteroide/meteorito con cráter y eyección local; lluvia de cuerpos menores; disrupción/fragmentación; encuentro cercano sin colisión; acreción del disco/bombardeo residual. Las catástrofes estelares/galácticas y anomalías se mantienen en escalas narrativas/físicas apropiadas, no como impactos planetarios gigantes.

**C. Destrucción/reconstrucción legible:** aproximación → contacto → deformación → fractura/eyección → dispersión/disco → remanente → reacreción parcial → enfriamiento/diferenciación. Los restos deben tener destinos visibles distintos: reincorporados, ligados orbitalmente o escapados. No se debe sustituir una colisión por un destello y un cambio de color.

**D. Morfología de mundos:** relieve geométrico procedural, cráteres, cuencas, montañas, grietas y dorsales; formas diferenciadas para cuerpos menores/embriones/planetas; achatamiento por rotación cuando proceda; superficie sólida, océano, nubes y atmósfera como capas separadas. La atmósfera afecta al contorno aparente con bruma/limbo, pero no es la causa de que el cuerpo sea redondo: la gravedad y el equilibrio hidrostático son la explicación física principal.

**E. Consecuencias persistentes:** la forma final debe conservar cicatrices y cambios de corteza/relieve; lunas/anillos solo aparecen cuando el evento y la masa ligada lo permiten.

### 12.3 Puertas y orden
1. Completar el catálogo y el contrato de evento con pruebas deterministas/estadísticas.
2. Construir morfología procedural de cuerpos y capas atmosféricas dentro del presupuesto Compatibility/móvil.
3. Implementar una coreografía de destrucción y reacreción con identidad de cuerpos, fragmentos y destinos.
4. Añadir eventos secundarios y variedad por semilla.
5. Ajustar cámara/sonido, capturar y revisar cada tipo de evento.
6. Actualizar guía, paquete y manifiesto; pruebas físicas y aceptación del PO.

No se debe declarar 010A.5 cerrada ni aceptar 010A mientras la cinemática siga presentando el impactor desapareciendo sin causa, el planeta intacto desde antes del choque o la ausencia del catálogo de sucesos acordado. La documentación de estos bloques no cuenta como implementación.

### 12.4 Vídeo de referencia
La búsqueda en archivos disponibles recuperó la conversación que confirma que el PO compartió un vídeo, pero no localizó el archivo audiovisual. No se afirma haberlo inspeccionado. Si no puede recuperarse de la conversación original, se necesitará volver a adjuntarlo para contrastar encuadre, secuencia y estilo. No se copiarán literalmente recursos del vídeo.


## 12.5. Corte de implementación verificable — 26-dic-2026 (HEAD `008d9b05af8053dcb47027e43d99e7274ce22c26`)

### Avances de código confirmados
- Se creó `CatalogoEventosCosmicos` y se integró al guion de apertura. Tres resultados están activos: impacto de protoplanetas, encuentro cercano y ausencia de gran colisión.
- El encuentro cercano usa una trayectoria que mantiene separación y una deformación reversible; no produce contacto falso.
- El camino de impacto real llega al contacto y oculta temporalmente la superficie intacta mientras se dispersan 10–16 fragmentos low-poly; el remanente reaparece. Los impactos ordinarios ya no muestran el aro circular perfecto.
- Se reforzó la prueba de cinemática para seleccionar una semilla de impacto y recorrer la ruta real hasta `_impacto`, no limitarse a llamar el helper de fractura.

### Validación exacta
- SHA: `008d9b05af8053dcb47027e43d99e7274ce22c26`.
- Visual/headless run `51973619368`: success.
- Paquete run `51973619405`: success.
- Las pruebas del catálogo validan determinismo, variedad entre tres resultados en una muestra de 200 semillas y elegibilidad de un sistema con un único cuerpo. Las suites completas, recursos y audio automatizado terminaron sin fallos.
- Captura reproducible: semilla `741`, evento `impacto_protoplanetario`. Se inspeccionó la secuencia: aproximación, contacto/fractura, dispersión y remanente. No aparece el halo circular naranja dominante de versiones previas.
- Artifact visual `17921757728`; artifact de paquete `17921453471`.
- ZIP fuente interno: 280 archivos, SHA-256 `22e383740f2ce0c3b685235b73966fedd17e446af6588ea766f98058a5772f1d`; integridad y manifiesto comprobados.

### Deudas y secuencia que sigue
- Los pesos `prototipo_no_calibrado` no representan probabilidades astrofísicas medidas; deben calibrarse/explicitarse como pesos de diseño bajo condiciones planetarias plausibles.
- El impactor no se fragmenta todavía: se retira/reduce. Los fragmentos actuales son una coreografía estilizada del objetivo, no destrucción planetaria estructural ni reparto material real por pieza.
- Implementar primero cráter y eyección para asteroides/meteoritos; después lluvia de cuerpos menores, hit-and-run explícito, disrupción y acreción residual.
- Añadir respuesta geológica persistente en el planeta final, morfología específica de cuerpos menores y pruebas por evento.
- Ejecutar perfil de rendimiento físico y prueba PO en el PC Radeon y Moto G54; la prueba de audio automatizada Dummy no sustituye una escucha real.
- PR #67 sigue abierta y en borrador. 010A no se acepta ni se cierra; 010B/Entrada 011 siguen bloqueadas hasta prueba y aceptación expresas del PO.
