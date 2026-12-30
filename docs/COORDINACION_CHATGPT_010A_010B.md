# Coordinación de trabajo de ChatGPT antes de la Entrada 011

**Aclaración del Product Owner — 2026-12-18.** El PO ha indicado expresamente que Claude permanece pausado y que ChatGPT es responsable de continuar las entregas pendientes previstas antes de que Claude retome ORIGIN 001 / Entrada 011. Esto incluye cambios de código, scripts, escenas, animación, UI, escenarios y documentación, no solo investigación.

## 1. Alcance de responsabilidad

ChatGPT trabaja, en orden y con entregas separadas, en:
1. **010A — sistema global de identidad visual y experiencia**, con subentregas internas 010A.1–010A.6.
2. **010B — organismos, anatomía, materiales, animación y editor**, solo después de completar 010A y someterla a revisión/aceptación del PO.
3. Correcciones acotadas y verificables que sean necesarias para que ORIGIN 001 / E010 v2 y sus dependencias no contradigan decisiones científicas o de experiencia ya confirmadas por el PO.

Claude no debe iniciar la Entrada 011 ni avanzar sobre las áreas reservadas a ChatGPT hasta que se entregue el informe de relevo y el PO indique que puede continuar.

## 2. No confundir los dos esquemas de numeración

El plan principal ORIGIN_001.md mantiene sus entradas numéricas:
- 010 = Mundo celular.
- 011 = Célula y etapa.

El plan PLAN_010A_010B.md define dos líneas de trabajo de ChatGPT:
- 010A = identidad visual y experiencia global.
- 010B = organismos, anatomía, materiales, animación y editor.

010A/010B son etiquetas de subentregas/áreas de trabajo del plan visual-biológico; **no sustituyen ni renumeran las entradas oficiales 010 y 011 de ORIGIN_001.md**. Los bloques 010A.1–010A.6 son fases internas de 010A, no nuevas entradas principales.

## 3. Estado de los PR y ramas a 2026-12-18

| PR | Alcance | Estado y dependencia |
|---|---|---|
| #31 | Microbio sensorial E010p | Borrador de Claude; implementación acotada de base en 568b9a2. No se reescribe a ciegas. |
| #34 | Preparación documental E010 v2 | Borrador documental de Claude; no implementa el mundo celular completo. |
| #38 | Plan/documentación de 010A → 010B, investigación y dirección artística | Borrador documental sobre main; contiene el plan secuencial que guía estas entregas. |
| #39 | 010A.1 — primera capa visual artesanal | Borrador inicial en rama chatgpt/ORIGIN001-010A-artesanal-v2, base claude/origin001-e010p-microbio-sensorial. 010A.1 no está aceptada ni validada. |
| #42 | Universo canónico compartido | Documento complementario; no cambia código ni numeración. |
| #43 | Planetas vírgenes, catástrofes y renovación ecológica | Documento complementario con auditoría estática; no cambia código. |
| #44 | Evolución ramificada y prioridades del bucle jugable | Documento complementario con auditoría estática; no cambia código. |
| #45 | Corrección fotorreceptor/fototrofia | Borrador independiente; el mismo cambio se incorpora a la nueva rama 010A.2 para mantener coherencia. |
| #46 | 010A.2 — componentes UI reutilizables | Borrador abierto sobre #39, con la iteración visual actualizada de #39 integrada en `b7025bd722c48f5b4095970aa9867cb012cc24ad`. CI #50559946043: importación y pruebas funcionales correctas; audio informa `Fallos: 0` pero Godot aborta al salir con 134. Revisión PC/Moto G54 pendiente. |
| #47 | 010A.3 histórico | GitHub lo marcó cerrado/merged al entrar temporalmente su commit en la base durante una reconciliación en dirección incorrecta. La rama #46 se restauró al SHA anterior; el trabajo se conservó en el PR sustituto #55. |

Los PR siguen como borradores mientras no se validen y el PO los acepte. Ningún PR se fusiona automáticamente. Los PR #35 y #36 son borradores históricos de 010A/010B y no se consideran aceptados.

## 4. Reglas de ejecución

- Cada bloque comienza desde un SHA concreto y mantiene una rama de respaldo.
- Se conserva la base funcional de Claude; no se sustituyen navegación, guardados, entrada o audio sin auditoría y pruebas.
- No se cambia main ni se integra un PR sin aprobación del PO.
- Código, arte, recursos y escenas se prueban automáticamente cuando sea posible y se documenta lo que no pudo ejecutarse.
- No se declara una prueba pasada por el hecho de que el test exista.
- Las pruebas headless no reemplazan revisión visual, rendimiento en PC antiguo ni comprobación en Moto G54.
- Cualquier recurso externo debe registrar procedencia, licencia y coste de plataforma.
- La ciencia y la experiencia deben estar conectadas, pero cada sistema se limita al alcance que necesita la etapa actual.

## 5. Secuencia antes del relevo a Claude

### 010A
- 010A.1: biblia visual, tokens y auditoría.
- 010A.2: biblioteca de componentes UI compartidos.
- 010A.3: menú, opciones, pausa y flujo de partida.
- 010A.4: fondos, carga y transiciones.
- 010A.5: cámara, cinemática y puesta en escena; el guion no se declara definitivo sin decisión del PO.
- 010A.6: integración, pruebas, capturas y validación.

### 010B
Tras aceptación de 010A por el PO:
- anatomía y planes corporales;
- partes/capacidades con restricciones y contrapartidas;
- herencia, desarrollo y variación;
- materiales biológicos;
- rig y animación procedural;
- comportamientos con presupuesto;
- catálogo y herramientas/editor con previsualización.

### Relevo
Solo al terminar y documentar las entregas acordadas:
- entregar a Claude un resumen completo de arquitectura, archivos, APIs, datos, escenas, pruebas, limitaciones y decisiones;
- identificar qué queda disponible para ORIGIN 001 / Entrada 011;
- establecer compatibilidad y contratos para que 011 no reescriba sistemas de 010A/010B;
- el PO autoriza la reanudación de Claude.

**Estado:** coordinación actualizada por instrucción expresa del PO. El progreso de cada subentrega debe mantenerse en sus propios PR y reportes.

## Reconciliación 010A.3 sobre el sistema visual actualizado — 2026-12-20
- PR activo: #55 — `chatgpt/ORIGIN001-010A3-reconciliada-20261220`.
- Base correcta: PR #46 / 010A.2, SHA `b7025bd722c48f5b4095970aa9867cb012cc24ad`.
- Head: `39381845a33b8f7a4a69684c028150eb9f32efb7`.
- CI #50560315085: importación y suite funcional completadas con éxito. `prueba_navegacion.gd` terminó con `Fallos: 0`, incluida la lista de ranuras desplazable, los cuatro buses en Opciones y Pausa, y Continuar seguro.
- La prueba de audio registró `Fallos: 0`, pero el proceso Godot abortó con código 134 al salir. No se considera cierre limpio; se mantiene como pendiente asociado a la corrección de #53.
- PR #47 queda como registro histórico porque GitHub lo marcó automáticamente como merged al detectar ancestry durante un intento temporal de integración en dirección incorrecta. La rama #46 se restauró al SHA anterior y este PR #55 contiene el trabajo funcional de 010A.3 sobre la base correcta.
- La dirección visual cálida, la opacidad del panel, el ajuste dinámico del pie, la célula decorativa de flagelo corto y la desactivación temporal de tonos genéricos del menú se conservan.
- Pendiente: inspección física en Windows/PC antiguo y Moto G54; la CI virtual no sustituye esas pruebas.


## Reconciliación de 010A.3 y 010A.4 — 2026-12-20
- PR #55 es el seguimiento activo de 010A.3, basado en #46: rama `chatgpt/ORIGIN001-010A3-reconciliada-20261220`, head `05a7b42b07890fa140d4203a6725a57b4b854ea3`.
- PR #47 se conserva como registro histórico y no debe usarse como base de los siguientes bloques.
- PR #57 es el seguimiento activo de 010A.4, basado en #55: rama `chatgpt/ORIGIN001-010A4-reconciliada-20261220`.
- #57 conserva los dioramas artesanales, progreso real de ResourceLoader y precalentamiento, semillas derivadas, fundido cruzado seguro, estados de error no destructivos, soporte ratón/teclado/mando/táctil y las pruebas correspondientes.
- La pantalla de carga no es una cinemática narrativa. Las transiciones/cámara siguen dentro de 010A.5.
- PR #57: head `0cd283b1f856ee5ebe223816311f5aa6732324e6`, base #55 SHA `05a7b42b07890fa140d4203a6725a57b4b854ea3`, abierto/en borrador y sin fusionar.
- CI funcional #50562286835: éxito, todas las suites con `Fallos: 0`; advertencia de audio exit 134 y recursos/RID retenidos en algunas pruebas.
- CI visual #50562286677: éxito; seis capturas 1280×720 generadas y abiertas. Se corrigieron la textura de mosaico, la placa del aviso y el z-order de las dos láminas.
- Pendiente revisión real en Windows/PC antiguo y Moto G54, además de aceptación explícita del PO.
- Ningún PR se fusiona; 010B sigue bloqueada.


## Reconciliación de 010A.5.1 sobre 010A.4 actualizada — 2026-12-20
- PR #49 original se conserva como registro sobre la antigua rama #48, base `95e3c1aad486843fef811623b4bb75fe7c4cf804`.
- El seguimiento activo de 010A.5.1 se prepara en la rama `chatgpt/ORIGIN001-010A5.1-reconciliada-20261220`, basada en PR #57, head de base `481944fa32af56baf3da40f4209aeb3855bb9974`.
- Se trasladan `cinematica_inicio.gd`, `Partida` (estado efímero de transferencia), `escena_celula.gd`, y las pruebas de fases/traspaso.
- Se conserva la pantalla de carga y los dioramas ya validados en PR #57; no se copia la implementación antigua de 010A.4 ni se altera la transición funcional de carga.
- La apertura es técnica/procedural y en tiempo real. No fija guion, voces, duración definitiva ni canon narrativo; E008 «Escucha» sigue siendo candidata no final.
- CI propio pendiente sobre la base #57; la validación histórica #50408190761 no se toma como validación del nuevo branch.


## Reconciliación de 010A.5.2 sobre 010A.5.1 actualizada — 2026-12-20
- PR #50 se conserva como registro histórico sobre PR #49.
- Seguimiento activo: PR #59, rama `chatgpt/ORIGIN001-010A5.2-reconciliada-20261220`, basada en PR #58 SHA `00df0ef2332674870f4cb5ca8d1f10c71aa82e48`.
- Se trasladan gestor `Microcinematica`, componente `MicrocinematicaDivision`, integración de primera división en `escena_celula.gd`, eventos, pausa, prueba específica y workflow con timeout.
- Se conserva el traspaso de cámara/semilla de #58; no se reemplaza por la versión anterior de 010A.4.
- CI propia #50564169349 terminó en success sobre el head de #59. Las pruebas `prueba_cinematica_fases.gd`, `prueba_traspaso_cinematica.gd` y `prueba_microcinematica.gd` reportaron `RESULTADO fallos=0`; la batería funcional/UI también terminó sin aserciones fallidas. El paso de audio informa `Fallos: 0`, pero el proceso termina con código 134; persisten avisos de ObjectDB/RID en pruebas antiguas.
- No se conectan disparadores ficticios ni se canoniza el guion.


## Reconciliación de 010A.6 sobre la cadena #55 → #57 → #58 → #59 — 2026-12-20

- PR #51 queda como implementación histórica sobre PR #50 (base antigua).
- PR #60 es el seguimiento reconciliado: rama `chatgpt/ORIGIN001-010A6-reconciliada-20261220`, hija de PR #59 con base SHA `d1f0be8e0f97321a07b897759f5f0e99d810d3ec`.
- Se trasladan el detector global de dispositivo, prompts de menú/pausa/protocélula, stick derecho, filtrado de entradas emuladas, shader de transición de 1/3/4 muestras y curva de cámara gradual.
- La escena de protocélula mantiene la transferencia de cámara/semilla de #58 y la microcinemática de #59; la tarjeta de ayuda se esconde completa durante la microcinemática.
- Se incorporan pruebas de detección de entrada (34 aserciones) y transición visual/cinemática. La batería de #60 debe ejecutarse sobre esta base nueva; las CI históricas de #51 no sustituyen la nueva ejecución.
- Pendiente: CI propia, capturas renderizadas de los flujos integrados, pruebas con mando real, PC Windows, PC antiguo y Moto G54.
- El sistema de entrada adapta la presentación, no altera la simulación ni reinicia la escena al cambiar de dispositivo.


## Reconciliación 010A.6.1 — Audio sobre la versión corregida de PR #60 (2026-12-20)

- La corrección de cámara/entrada de PR #60 está en el head `9cbc9f81f67c02c1caa6ddf2e1a56d63705036da`.
- CI #50566665611 terminó globalmente en success: importación, pruebas de apertura/traspaso/microcinemática, detector de entrada y batería funcional/UI pasaron.
- La prueba de audio registró `Fallos: 0`, pero Godot terminó con código 134. El workflow heredado lo dejó como warning; no acredita cierre limpio.
- PR #61 es el seguimiento reconciliado de audio, basado en el head corregido de #60. Incluye una CI de audio estricta: timeout 120 s, `Fallos: 0` y código de salida 0 obligatorios; ante fallo se intentará recoger backtrace GDB.
- PR #53 queda como referencia histórica; su CI antigua no valida la nueva base.


## Resultado de CI de audio reconciliado PR #61 — 2026-12-20

- CI [#50566960442](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50566960442), head `a39ab9911dcda6ae79710d1df8ae3861f3a850ba`: **success global**.
- Importación, pruebas dirigidas de apertura/traspaso/microcinemática, detector, batería funcional/UI y audio estricto: completados.
- El paso de audio reportó `Fallos: 0`, confirmó que los reproductores terminaron antes de cerrar y que el nodo persistente se liberó; el proceso Godot terminó normalmente. El paso GDB se omitió porque no hubo fallo.
- En otras pruebas funcionales aún aparecen avisos de recursos/ObjectDB/RID retenidos. No son una señal de aborto del test de audio y quedan como deuda de limpieza separada.
- Validación auditiva real, mezcla espacial de balizas y hardware objetivo siguen pendientes.


## Consolidación de 010A.6 / 010A.6.1 tras CI y revisión renderizada — 2026-12-20

**Seguimiento:** PR #60 (integración global) + PR #61 (audio reconciliado).  
**Head de PR #61 validado:** 8ca05be029abcc0e2c9a221c8e311f17ad1a24e7.

### CI integrada
[Godot 4.7.2 — #50570018140](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50570018140) terminó en **success**:
- importación de recursos y clases correcta;
- apertura, transferencia y microcinemática: suites dirigidas correctas;
- detector de entrada: 34 comprobaciones y cero fallos;
- batería funcional/UI: cero aserciones fallidas;
- diagnóstico verbose de navegación, pantalla, pausa y menú 1280: código 0 y sin reportes de ObjectDB, recursos, RIDs o streams retenidos;
- audio estricto: Fallos: 0, reproductores terminados, nodo persistente liberado y cierre normal con código 0; GDB omitido porque no hubo aborto.

### Revisión renderizada
[Capturas OpenGL 1280×720 — #50570018124](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50570018124) · [Artefacto ZIP de seis capturas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50570018124/artifacts/17343250513).

La revisión confirma:
- menú con la criatura decorativa presente y la identidad cálida de papel/cartón;
- opciones capturadas en la parte superior y en la sección de sonido desplazada;
- aviso de protocélula dentro de la vista;
- flechas ▲/▼ ocultas en teclado y visibles al entrar en modo táctil;
- pausa con el modo activo y el prompt Atrás actualizado.

### Límites pendientes
La captura se hizo en CI con Xvfb/Mesa llvmpipe a 1280×720. No certifica el PC antiguo, Windows, Moto G54, mando físico, táctil real ni rendimiento en esos equipos. El audio no se ha escuchado ni calibrado en hardware objetivo; la espacialización de balizas sigue siendo aproximada. 010A no está aceptada ni lista todavía para ZIP de entrega al PO.

No se fusionó ninguna PR y no se modificó main. 010B continúa bloqueada hasta que se cumpla el proceso de aceptación del PO.


## 10. Verificación de la cadena canónica de integración — 2026-12-20

Se comprobaron los SHA base/head de los PR abiertos. La cadena reconciliada es continua y cada descendiente toma exactamente el head de su predecesor como base:

| Paso | PR | Head que pasa al siguiente |
|---|---:|---|
| 010A.1, identidad visual artesanal | #39 | `1bf2c3658a37fbb6848fca16b53ed126a6f3b220` |
| 010A.2, componentes UI | #46 | `b7025bd722c48f5b4095970aa9867cb012cc24ad` |
| 010A.3, flujos de menú y partidas reconciliados | #55 | `05a7b42b07890fa140d4203a6725a57b4b854ea3` |
| 010A.4, láminas/carga reconciliadas | #57 | `481944fa32af56baf3da40f4209aeb3855bb9974` |
| 010A.5.1, apertura/cámara | #58 | `00df0ef2332674870f4cb5ca8d1f10c71aa82e48` |
| 010A.5.2, microcinemáticas | #59 | `d255592204708e430434bca5501d98b41eb8f641` |
| 010A.6, integración global | #60 | `9cbc9f81f67c02c1caa6ddf2e1a56d63705036da` |
| 010A.6.1, audio reconciliado | #61 | `8ca2dc156bf3a5f067bdb3bc6eaae545adbe68f4` (head actual, documentación añadida tras el head de código validado `8ca05be`) |

Por tanto, **el head vigente de #46 ya estaba basado directamente en el head actual de #39**, y la continuidad se mantiene hasta #61. La iteración visual artesanal más reciente de #39 no necesita copiarse de nuevo ni integrarse por separado en #60/#61.

Las ramas históricas #47/#48, la rama experimental #52, el camino antiguo #49–#51 y el audio original #53/#54 se conservan como historial y antecedentes; no deben confundirse con la cadena canónica reconciliada anterior ni integrarse otra vez sin una auditoría específica.

No hay merge pendiente autorizado. Todos los PR de la cadena actual siguen como borradores abiertos; PR #47 figura históricamente cerrado/merged, y no se intenta revertir ni reescribir ese registro.


## Reanudación de 010A.6.2 — 2026-12-20

- PR #62: `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`, hija de #61, sin fusionar.
- Añade captura renderizada de la apertura completa, arnés de primera división, validación de contenido de imágenes y logging de fase/transición/cámara.
- Incidencias de arnés corregidas durante la revisión: el autoload Cargador se resuelve por ruta desde SceneTree, se limpia el velo que el arranque normal retira, el viewport se calienta antes de capturar, los tiempos cinematográficos no se miden por cantidad fija de frames y la luminancia se calcula con `Image.get_pixel()`.
- La prueba de apertura identificó que las marcas 23/26/28 s pertenecen a fase 3 con transición apagada; las capturas eran oscuras pero tenían planeta y escombros. El umbral se cambió a detalle central más luminancia media.
- Cambios visuales actuales: campo estelar determinista de 900 puntos y dos brumas suaves en la fase de colisión, reutilizados al enfriar el mundo.
- La prueba `prueba_cinematica_fases.gd` cubre el fondo procedural y su persistencia.
- CI headless #50574412845 y #50574788522 concluyeron en éxito global, incluida validación estricta de audio (Fallos: 0 y código de salida 0).
- CI #50575112627 y revisión renderizada #50575112633 están comprobando la última revisión sobre el SHA que incorpora el campo estelar.
- Sigue pendiente la aceptación de 010A, el paquete fuente verificable y la guía. No iniciar 010B ni reanudar Claude.


## Estado de 010A.6.2 y relevo a 010B — 2026-12-20

- PR #62 / rama `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220` sigue abierto y en borrador, hija exacta de PR #61.
- SHA validado de código: `a59359ddd41358f6d0f68fb40b074c1164ed2f9e`.
- CI headless #50575463888 y revisión renderizada #50575463857 terminaron ambas en success.
- El test de fases comprueba el fondo estelar procedural, brillo mínimo, dos brumas y persistencia; la revisión visual confirmó las 13 marcas de apertura y las cuatro capturas de microcinemática.
- Guía de pruebas del PO añadida: `docs/GUIA_PRUEBA_PO_010A.md`.
- Siguiente trabajo: empaquetar proyecto fuente completo, verificar ZIP/hash y confirmar que el manifiesto referencia el SHA exacto; después terminar Puerta A y ofrecer el paquete al PO.
- No hay ejecutable Windows/Android configurado; no hay pruebas físicas ni escucha real de audio; deben figurar como límites.
- Claude sigue pausado. No integrar #62, no modificar `main` y no iniciar 010B antes de la aceptación explícita del PO.


## Incidencia de documentación en main — 2026-12-20

La creación inicial de `docs/GUIA_PRUEBA_PO_010A.md` omitió el parámetro de rama y GitHub usó `main` por defecto. Se detectó por la ausencia de la guía en el workflow de empaquetado. El archivo se copió a la rama PR #62 y se retiró de `main` en `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`. La eliminación afectó solo ese documento; los commits de añadir/eliminar permanecen en el historial, sin reescritura. El contenido de la guía en PR #62 se corrigió después para eliminar 12 escapes Markdown indebidos en `8004e68162ce0e9c00e990e04e0afeae646d81ee`. El árbol actual de `main` no contiene el documento ni recibió código del juego en esta incidencia.


## Replanificación por observaciones del PO — 2026-12-20

Informe detallado: `docs/reportes/2026-12-20_observaciones_PO_evolucion_colision_orbitas_y_planificacion.md`.

El PO confirma que el modo Evolución sigue prácticamente como lo dejó Claude, que las hijas de «Dividir» se mantienen pegadas al jugador sin autonomía/contribución, y que aún no hay editor de criaturas integrado como herramienta jugable. También observa que los impactos de la apertura no muestran la acreción/transformación planetaria y que los planetas del sistema joven no comunican órbitas independientes.

Decisiones:
- No se inventa una Entrada oficial 010C: 010 = Mundo celular; 011 = Célula y etapa. 010A/010B son subentregas internas.
- 010A sigue siendo la prioridad y no está aceptada. Su cierre debe incluir corrección y revisión visual del sistema orbital y la transformación por impactos de la cinemática, además de continuidad, identidad sonora, paquete y guía.
- 010B sigue bloqueada hasta la aceptación explícita de 010A. Su alcance biológico/editor se amplía en criterios verificables: linaje con hijas autónomas y útiles, herencia/variación, consecuencias funcionales de rasgos, editor integrado con previsualización y evolución que conecte genotipo, fenotipo, comportamiento y supervivencia.
- La simulación planetaria persistente y los contratos de sistema orbital/lore deben quedar documentados antes del relevo a Entrada 011, evitando que Claude tenga que rehacerlos.
- Claude sigue pausado; no se modifica main ni se fusiona ningún PR.
- CI #50642955775 (headless), #50642955679 (renderizado) y #50642976664 (paquete fuente) terminaron en success en la rama #62. Esto valida el código/paquete de esa revisión, no resuelve las nuevas observaciones ni sustituye las pruebas del PO.


## Addendum de continuidad — 28-dic-2026

La regla histórica de esta coordinación que indicaba no modificar `main` queda supersedida por la autorización expresa posterior del PO para que ChatGPT trabaje directamente en `main`, con lectura del HEAD antes de cada lote, commits pequeños, respaldo y actualización de Colmena/Trello. La autorización no permite fusionar PR históricos, borrar ramas ni avanzar a 010B sin aceptación.

Estado actual: PR #62/#65/#67 siguen abiertos y no se fusionan. Sus contenidos se comparan y portan selectivamente. El alcance temporal 010A.6.x no se convierte en una Entrada oficial nueva. La aceptación de 010A sigue siendo del PO.


## Reconciliación con la quinta consolidación — Reconstrucción 50

La Reconstrucción 50 preserva los criterios y problemas históricos de 010A y refuerza que la clasificación de ramas/PR no equivale a aceptación. Los paquetes de 273/274 archivos tienen hashes distintos y cada ZIP debe vincularse al SHA/commit exacto. La prueba física del PO observó hijas sin autonomía; una prueba visual que prepare hijas manualmente no resuelve ese defecto. La revisión de apertura/orbitas y el trabajo Admin en PR #65 son ramas diferentes, no evidencia de aceptación integral de 010A. 010B y el relevo a Entrada 011 permanecen bloqueados hasta la aceptación expresa del PO.
