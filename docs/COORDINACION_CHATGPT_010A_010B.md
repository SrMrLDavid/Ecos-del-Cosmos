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
| #46 | 010A.2 — componentes UI reutilizables | Borrador abierto, apilado sobre #39. CI Godot 4.7.2: importación y 17 pruebas funcionales/UI correctas; `prueba_componentes_artesanales` y `prueba_genoma_dieta` con 0 fallos. Diagnóstico audio: aserciones 0 fallos, pero aborto al salir (código 134), advertencia documentada. Revisión visual PC/Moto G54 pendiente. |
| #47 | 010A.3 — menú, partidas, opciones y pausa | PR borrador apilado sobre #46. Selector de ranuras en tarjetas con dos filas y scroll; protege Continuar ante fallos; cuatro buses de audio en menú/pausa; opciones/pausa desplazables. CI Godot 4.7.2 #50398654205: éxito, incl. 800×360. Audio conserva aviso de cierre 134. Revisión visual física pendiente. |
| #48 | 010A.4 — láminas de carga y progreso real | [PR #48](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/48), borrador abierto sobre #47. Dioramas procedurales artesanales, geometría cacheada por semilla, fundido cruzado corregido, progreso ResourceLoader/precalentamiento y salida segura. CI #50432049509: 18 pruebas funcionales/UI, test de carga 0 fallos. Audio mantiene advertencia 134; revisión visual PC/Moto G54 pendiente. El shader de salto se retiró de esta subentrega y pertenece a refinamientos de transición en A6. |
| #49 | 010A.5.1 — apertura y continuidad de cámara | [PR #49](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/49), borrador abierto sobre #48. Construcción progresiva de fases y traspaso de cámara/escala a protocélula con vínculo a la semilla y limpieza al cargar/crear partida. CI #50408190761: pruebas de fases/traspaso y batería funcional/UI correctas. **Estado de integración:** GitHub informa `mergeable=false`; la base registrada (95e3c1a) quedó detrás del head actual de #48 (0946126). Requiere sincronización/revisión del diff antes de integrar. |
| #50 | 010A.5.2 — microcinemáticas de acontecimientos raros | [PR #50](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/50), borrador abierto y apilado sobre el head de #49 (87f14fb como base/head de referencia). Gestor reutilizable y componente MicrocinematicaDivision; solo la primera división está conectada. CI #50410166470: importación, 3 pruebas dirigidas y 18 funcionales/UI con éxito; pruebas dirigidas 0 fallos. Audio: advertencia de cierre 134 y algunos recursos/RID retenidos. |
| #51 | 010A.6 — integración global y entrada multiplataforma | [PR #51](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/51), borrador abierto, apilado sobre #50; `mergeable=true`. Detector global de dispositivo, mirada con stick derecho, filtrado de eventos emulados y prompts adaptativos en menú/pausa/protocélula. Refinamiento incluido: shader de transición con parámetro explícito de 1/3/4 muestras, curvas de cámara smoothstep y botón Omitir con material artesanal. CI #50434648327: importación; apertura/traspaso/microcinemática; detector 34/34; 19 pruebas funcionales/UI y `prueba_transicion_visual` 0 fallos. Audio mantiene warning 134 y hay avisos de ObjectDB/recursos/RID en pruebas antiguas. Sin validación física PC/Moto G54. |
| #52 | Exploración paralela de 010A.5 — transición/cámara | [PR #52](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/52), borrador abierto sobre #48. **No integrar por separado**: duplicaba el traspaso con un contexto temporal de Cargador, mientras #49 ya aporta un traspaso más completo asociado a semilla/Partida; el shader adaptativo ya estaba en la rama acumulada de #51. Las mejoras útiles (muestras explícitas y smoothstep/botón artesanal) se portaron a #51. Se conserva PR/rama por trazabilidad, no forma parte de la cadena canónica. |

| #53 | 010A.6.1 — cierre headless de audio y mitigación Godot 4.7.2 | [PR #53](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/53), borrador apilado sobre #51. Layout estático, buses de fundido dedicados, voces en buses fijos, retirada de AudioStreamPlayer3D de balizas y cierre explícito. Diagnóstico independiente de Claude: `Cargador` preparaba audio y la prueba repetía `Sonido.preparar()`; `_pre_tareas.clear()` podía descartar IDs de tareas WorkerThreadPool activas. Corrección en `cd51d46` (precarga idempotente y métodos estáticos con `bind()`); regresión en `1fcc655`. CI #50480866412: **success**, importación, apertura/microcinemáticas, entrada, funcional/UI y audio completados con salida 0. El aborto 134 queda resuelto en Linux/headless/Dummy para esta revisión; no implica validación auditiva ni Windows/PC antiguo/Moto G54. Recorrido de las tres balizas y escucha física siguen pendientes. Informe actualizado en `docs/reportes/2026-12-18_ORIGIN001-010A.6.1-audio-shutdown.md`. |

Los PR siguen como borradores mientras no se validen y el PO los acepte. Ningún PR se fusiona automáticamente. Los PR #35 y #36 son borradores históricos de 010A/010B y no se consideran aceptados.

## 0. Política permanente de memoria y trazabilidad solicitada por el PO

GitHub es la fuente de continuidad del proyecto entre conversaciones y sesiones de IA. **Todo resultado útil para Ecos del Cosmos debe quedar registrado en el repositorio**, aunque todavía sea pequeño, provisional o no se convierta en código: ideas y propuestas, hipótesis de diseño, investigaciones, fuentes y enlaces, consultas relevantes, comparaciones, alternativas, criterios, decisiones y motivos, cambios de código/escenas/recursos, pruebas y resultados, capturas, errores, limitaciones, riesgos, descartes y pendientes.

Reglas prácticas:
- Antes de cerrar una tarea, dejar un informe o actualización en la rama de trabajo y enlazarlo desde el relevo/bitácora correspondiente.
- Distinguir expresamente hechos, hipótesis, propuestas, decisiones aprobadas y asuntos pendientes; no registrar una idea como función implementada ni una prueba como aprobada si no se ejecutó.
- Conservar fuentes y datos suficientes para repetir o verificar una investigación, sin copiar contenido protegido innecesario.
- Registrar conclusiones técnicas útiles en forma resumida y comprobable; no almacenar transcripciones de razonamiento privado ni pensamientos internos que no constituyan un resultado del proyecto.
- Mantener la trazabilidad mediante ramas, respaldos y PR; nunca integrar en `main` sin autorización del PO.
- Si una sesión termina o cambia de IA, el relevo debe indicar el estado exacto, la rama/PR, la evidencia, los riesgos y el siguiente paso.

Esta política amplía la rutina de `00_INICIO.md` y no autoriza a borrar, sobrescribir, fusionar PR ni cambiar la configuración del repositorio sin autorización expresa.

## 5. Puerta obligatoria de entrega, prueba del PO y cierre de 010A

El PO confirmó el 2026-12-19 que no aceptará 010A solo revisando PR o una afirmación de finalización. ChatGPT debe primero alcanzar y documentar preparación interna suficiente; después debe entregar un ZIP completo y verificable del juego junto con una guía paso a paso de pruebas; el PO ejecuta las pruebas y comunica incidencias; ChatGPT corrige y vuelve a empaquetar cuando corresponda. Solo tras pruebas satisfactorias y aceptación expresa del PO se puede declarar 010A cerrada.

Documento normativo: [`docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md`](PROCESO_ACEPTACION_Y_PAQUETE_010A.md).

Condiciones invariables:
- No pedir al PO que depure una versión todavía incompleta ni entregar como candidata final una rama que tenga errores de compilación, CI crítica fallida, dependencias ausentes o recorrido esencial roto.
- El ZIP debe provenir de un SHA exacto, incluir el proyecto fuente completo de Godot 4.7.2 y, cuando pueda exportarse/verificarse, build Windows del mismo SHA. Debe incluir manifiesto, licencias/atribuciones necesarias y hash SHA-256.
- Acompañar el paquete con instrucciones concretas y resultados esperados de menú, partidas, navegación, opciones, pausa, carga, cámara, cinemáticas, controles y revisión visual/rendimiento en dispositivos disponibles.
- Diferenciar evidencia de CI, inspección estática, ejecución real en PC y prueba física en Android. No declarar certificado un dispositivo no ensayado.
- Resolver las incidencias del PO y repetir el paquete hasta obtener aceptación.
- No iniciar implementación 010B hasta que el PO acepte explícitamente la revisión exacta de 010A y queden registrados SHA, ZIP y evidencia. La investigación/documentación preparatoria de 010B puede continuar separadamente, sin integración de código.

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

## 6.1. Dependencia visual 010A.1 actualizada — 2026-12-19

PR #39 avanzó desde su base anterior cf394ccc hacia c0e953d0 con correcciones de menú, bordes irregulares RGBA y pruebas automatizadas. CI #50485568226 (SHA 331749a1) terminó success: importación Godot 4.7.2, test de tema y test de menú a 1280×720, ambos con Fallos: 0; separación geométrica de 11 px entre columna y pie.

**Importante:** PR #46–#51 y esta rama #53 se crearon sobre versiones anteriores de la cadena 010A.1. Las mejoras visuales nuevas de PR #39 no deben darse por presentes en el código de #53 hasta reconciliar/rebasar la secuencia dependiente. No se han fusionado PR ni actualizado las ramas dependientes; la propagación queda pendiente para una operación controlada posterior. El PR #53 sigue dedicado al cierre de audio y no debe usarse como prueba de la última UI.
