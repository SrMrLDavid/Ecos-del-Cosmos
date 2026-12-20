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
