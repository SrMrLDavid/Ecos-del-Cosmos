<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_RECONCILIACION_MEMORIA_Y_AUTORIDAD_PO_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 455142ccf88f398a8e54659f198ff9d14c14b994. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación de memoria histórica y autoridad de decisiones — Ecos del Cosmos

**Fecha de corte:** 20–21 de diciembre de 2026  
**Rama histórica examinada:** `docs/memoria-y-coordinacion`  
**PR histórico:** [#1](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/1)  
**Rama de auditoría:** `docs/documento-colmena-auditoria-20261220`  
**Alcance:** lectura cruzada de la memoria histórica A–G, decisiones PO 15–17 dic, coordinación 18 dic, ORIGIN actual, plan 010A/010B, PR posteriores y tablero Trello. No se modificaron fuentes históricas ni código.

## 1. Resultado ejecutivo

La memoria de `docs/memoria-y-coordinacion` contiene contexto que no está integrado en `main` y debe conservarse. Su paquete incluye visión, decisiones D-01–D-23, tareas, coordinación, estado al 12-dic, historia, guía de ChatGPT, diseño del editor, contenido científico CC-01–CC-49, inventario de ZIP antiguos, recursos externos e ideas I-001–I-020.

El PR #1 permanece abierto/en borrador, base `main`, cabeza `docs/memoria-y-coordinacion`, 17 commits y 23 archivos modificados. La rama no se fusionó y no se debe borrar ni sustituir. La auditoría anterior ya había leído los documentos principales; esta reconciliación precisa qué reglas siguen vigentes, cuáles fueron supersedidas y qué ambigüedades se deben mantener como pendientes.

**Conclusión clave:** no existe una sola fuente plana que pueda sustituir todas las demás. La autoridad se determina por tema y cronología: el PO decide; los documentos de decisión posteriores corrigen las propuestas anteriores; `ORIGIN_001.md` vigente conserva la numeración oficial; la coordinación 18-dic asigna a ChatGPT el alcance específico 010A; Trello es el tablero vivo; GitHub conserva fuentes, ramas y evidencia.

## 2. Fuentes examinadas

| Fuente | Corte y contenido | Tratamiento |
|---|---|---|
| `docs/00_INICIO.md` | Rutina y reglas de veracidad | Principios aplicables, aunque sus supuestos de herramientas/roles son históricos |
| `docs/CONTEXTO_MAESTRO.md` | Visión, pilares, hardware, generaciones | Contexto de alto nivel; contrastado con ORIGIN actual |
| `docs/DECISIONES.md` | D-01–D-23 | Registro histórico; no todas tienen aprobación PO explícita |
| `docs/IDEAS.md` | I-001–I-020 | Libro histórico de ideas, no integrado en main |
| `docs/TAREAS.md` | Plan y tareas al 12-dic | Snapshot histórica; Trello es el tablero vivo |
| `docs/COORDINACION.md` | Coordinación inicial, permisos y roles | Reglas de preservación continúan; reparto inicial de roles fue actualizado |
| `docs/ESTADO.md` | Estado al 12-dic | Snapshot histórica, no estado actual |
| `docs/HISTORIA.md` | GENESIS/EON/ORIGIN y C-01–C-10 | Fuente central para la separación histórica y el estado de pruebas comunicadas |
| `docs/GUIA_CHATGPT.md` | Guía de sesión y veracidad | Principios útiles; advertencias de escritura fueron superadas por las pruebas posteriores |
| `docs/DISENO_EDITOR_CRIATURA.md` | I-019 y D-23 | Concepto aprobado, implementación no existente; algunas cabeceras quedaron desactualizadas |
| `docs/CONTENIDO_CIENTIFICO.md` | CC-01–CC-49 | Clasificación preliminar; requiere verificación con fuentes |
| `docs/INVENTARIO_ARCHIVOS_ANTIGUOS.md` | ZIP históricos aportados el 13-dic | Referencia de inventario, no sustituto de comparación semántica |
| `docs/RECURSOS_EXTERNOS.md` | Herramientas, licencias y flujos | Investigación; no equivale a instalaciones o recursos aprobados |
| PR #32 `DECISIONES_DEL_PO.md` | Decisiones explícitas 15–17 dic | Fuente posterior para el alcance biológico, editor, sonido y ciencia |
| PR #38 `PLAN_010A_010B.md` y coordinación posterior | Plan 010A/010B | Subentregas internas, no renumeración oficial |
| PR #62 `COORDINACION_CHATGPT_010A_010B.md` | Instrucción explícita de 18-dic | Autoridad operativa más reciente para el turno 010A |

## 3. Jerarquía de autoridad y cronología

1. **Decisión expresa del PO sobre el asunto concreto.** Si cambia una decisión, conservar el registro anterior y añadir la decisión nueva con fecha/procedencia.
2. **Documento posterior que registra esa decisión** (por ejemplo, `DECISIONES_DEL_PO.md` de PR #32 o la coordinación del 18-dic en PR #62).
3. **Plan oficial vigente en `main`** para numeración ORIGIN y alcance de entradas (`ORIGIN_001.md`, `HOJA_DE_RUTA.md`, `REGISTRO_DE_VERSIONES.md`).
4. **Especificaciones complementarias en PR abiertos**: son propuestas/documentación de trabajo y no se consideran integradas ni implementadas.
5. **Memoria histórica de PR #1**: conserva el porqué y el estado anterior; no es automáticamente la regla vigente cuando fue actualizada por una instrucción posterior.

Una propuesta aceptada como concepto no implica que el código exista, que el contrato detallado esté cerrado ni que el PO haya aceptado una entrega.

## 4. Reconciliación de contradicciones relevantes

### 4.1 Coordinación, turno de código y responsabilidades

- `DECISIONES.md` D-19, `TAREAS.md` y `COORDINACION.md` describían inicialmente a Claude como implementador y a ChatGPT como investigador/revisor.
- El 17-dic, la decisión del PO todavía decía que ChatGPT no modificara código hasta que Claude entregara E010 v2 y el PO declarara el turno.
- La instrucción expresa del PO del 18-dic, registrada en `docs/COORDINACION_CHATGPT_010A_010B.md` del PR #62, actualizó ese reparto: Claude permanece pausado y ChatGPT asume las entregas 010A.1–010A.6, incluyendo código, escenas, UI, animación, escenarios y documentación.
- **Límite:** esta autorización es específica al alcance 010A y a sus dependencias acordadas. No es permiso general para cambiar cualquier área, empezar 010B o alterar el plan. 010B solo puede comenzar después de que el PO pruebe y acepte expresamente 010A.

Durante esta sesión se ha continuado la auditoría documental; no se ha editado código ni recursos de juego.

### 4.2 Trello y memoria histórica

- D-11 y la coordinación del 12-dic decían no usar aplicaciones adicionales y que el PO trasladaría informes manualmente.
- Posteriormente el PO autorizó Trello para planificación visual. El tablero Ecos del Cosmos con ocho listas es el tablero operativo vivo.
- GitHub sigue siendo la fuente de verdad para documentos, ramas, PR y commits. GitHub Projects no se convierte en fuente operativa por ello.
- `TAREAS.md` del 12-dic es historia y referencia de intención; no reemplaza las 56 tarjetas abiertas ni sus dependencias actuales.

### 4.3 Editor de criatura: concepto, desbloqueo y número oficial

Se deben separar cuatro decisiones/estados:

1. **I-019/D-23 (13-dic):** el concepto de editor inmersivo y libre fue aprobado; la elección histórica fue la opción A. Esto no implementó el editor.
2. **Primera redacción de D-23 / `DISENO_EDITOR_CRIATURA.md`:** proponía abrirlo con botón de ADN al reunir suficiente recurso y lo asociaba a una renumeración histórica de la entrada 012. Ese texto ya no puede tratarse como contrato actual completo.
3. **Decisión PO del 16-dic en PR #32:** el editor es de libertad guiada: la reproducción genera variaciones automáticas; el jugador orienta su selección entre variaciones disponibles según linaje y condiciones; las partes tienen costes, ventajas, desventajas y requisitos; el editor se desbloquea tras la primera división exitosa, no por llenar una barra de ADN, y no obliga a editar cada generación.
4. **Numeración oficial vigente:** `ORIGIN_001.md` en `main` conserva 010 Mundo celular, 011 Célula y etapa, 012 Integración y 013 Validación. 010A/010B son subentregas internas de trabajo, no equivalencias ni nuevas entradas oficiales.

Por tanto:
- **Aprobado:** concepto general de editor, libertad guiada y progresión ligada a descendencia/linaje.
- **No implementado:** editor jugable integrado y su flujo real.
- **Pendiente:** contrato detallado de esculpido, conectores, selección, costes exactos, requisitos, controles, persistencia y pruebas.
- **Pendiente de resolver por el PO/documentación:** ubicación oficial del tema en el plan ORIGIN actual. AUD-028 y AUD-029 permanecen abiertas; no renumerar ni asignar Entrada 012 por inferencia.

### 4.4 Decisiones D-01–D-08 no deben elevarse a aprobación explícita

El propio `DECISIONES.md` aclara que D-01 a D-08 se sembraron a partir de auditoría/arquitectura y que la aprobación explícita individual sigue pendiente de comprobar. D-09/D-10 y decisiones posteriores sí tienen procedencia explícita del PO. La auditoría no transforma una decisión técnica heredada en aprobación expresa.

### 4.5 Pruebas Moto G54 y evidencia

D-16/C-08 dicen que pruebas anteriores del Moto G54 comunicadas por el PO deben registrarse como **comunicadas por el PO, evidencia pendiente de archivar/verificar**. No deben borrarse ni degradarse a «no probadas». Para las nuevas funcionalidades 010A, no obstante, sigue faltando la validación física de esa candidata exacta. Son dos hechos distintos: historial de pruebas anteriores y verificación de una nueva revisión.

### 4.6 Ciencia, muerte, herencia y microbio

- `CONTENIDO_CIENTIFICO.md` declara expresamente que CC-01–CC-49 tienen clasificación preliminar y que la revisión original carecía de fuentes primarias. AUD-030 sigue pendiente.
- La protocélula aprobada es estilizada e inspirada en escenarios plausibles; no afirma reconstruir la primera vida.
- Fagocitosis, seudópodos, cilios y flagelos no son capacidades iniciales obligatorias: deben emerger por evolución del linaje.
- Percibir luz no equivale a fototrofia.
- Gotas atmosféricas se conservan como hábitat infrecuente; separar fenómeno físico, reactor prebiótico hipotético y hábitat con vida como extrapolación.
- Muerte definitiva, descendencia viable y continuidad del linaje deben distinguirse de dormancia y rescate ficticio. Los porcentajes de pérdida, el rescate y la política de nuevo linaje siguen pendientes de decisión del PO según R0–R6 v2.
- PR #31 es un experimento abierto/no integrado; su estado de código y sus pruebas no deben confundirse con la decisión de estudiarlo ni con aceptación de teléfono.

### 4.7 Ideas I-001–I-029

Los libros de ideas siguen teniendo procedencias distintas:
- PR #1 / `docs/memoria-y-coordinacion`: I-001–I-020.
- PR #14: I-001–I-024.
- PR #33: I-001–I-020 + I-025–I-028; omite I-021–I-024 por partir de otra base.
- PR #63: I-029 — Ventana viva al universo.

No reemplazar una versión por otra. La reconciliación de ideas requiere libro canónico I-001–I-029 con estado, autoría, origen, dependencias y vínculos, conservando los PR originales. I-029 es una propuesta registrada en Trello en Bandeja, no autorización de implementación.

### 4.8 Historia, archivo y privacidad

- GENESIS 001, EON 001 y ORIGIN 001 son generaciones separadas. `PROGRESO.md` raíz (EON 001–011) y `docs/PROGRESO.md` (continuación EON 012) no son dos líneas paralelas; se corrigió la interpretación en Colmena §14.10.
- C.I.S.P.P.H. y los experimentos históricos GENESIS-E020–E023 se preservan como historia relacionada, no como sistemas del juego.
- C-10 (posible correspondencia de serie 000–022 con GENESIS 001–023) continúa sin confirmación; no renumerar.
- D-14: el PO no autorizó cambiar la visibilidad del repositorio. No cambiar la configuración de GitHub sin instrucción expresa.
- Los ZIP históricos y las referencias Spore se preservan. La documentación de herramientas no implica instalar, pagar, conectar ni integrar herramientas o recursos.

## 5. Estado operativo y tareas Trello relacionadas

| Tarjeta | Estado al corte | Trabajo restante |
|---|---|---|
| AUD-027 | Por investigar | Aceptar/revisar esta reconciliación de la memoria y las fuentes de autoridad |
| AUD-028 | Por decidir | Especificación del contrato del editor; no implementación |
| AUD-029 | Por decidir | Ubicación oficial del editor en ORIGIN; no renumerar |
| AUD-030 | Por investigar | Validación científica CC-01+ |
| AUD-050 | Por investigar | Libro canónico I-001–I-029 preservando procedencias |
| AUD-051 | Por investigar | Matriz de decisiones PO 15–17 dic frente a E010/E011 y PR |
| AUD-055 | En revisión tras este addendum | Revisión del PO de la memoria y de la jerarquía temporal |
| AUD-013 | Por investigar | Mapear entradas oficiales frente a 010A/010B sin equivalencias inventadas |
| DEC-001 | Por decidir | Resolver discrepancias arquitectónicas por fuente autorizada |

El tablero completo mantiene 56 tarjetas abiertas y 10 archivadas; ocho listas configuradas. Se actualizaron descripciones de coordinación para reflejar el corte vivo, pero no se cerró ninguna tarea por inferencia.

## 6. Límites de esta reconciliación

- Se ha leído la memoria histórica A–G relevante, pero este informe no sustituye la lectura/verificación futura de cada CC científico ni cada herramienta externa citada.
- No se ha resuelto el libro canónico completo de ideas.
- No se ha fijado el número oficial de ORIGIN para el editor.
- No se ha decidido la política cuantitativa de muerte/ADN/rescate.
- No se ha hecho prueba física de Moto G54 ni de PC antiguo en esta sesión.
- No se ha escuchado el audio.
- No se modificó `main`, código, configuración de repositorio ni ramas históricas; no se fusionó ni cerró ningún PR.

**Conclusión:** PR #1 debe conservarse como memoria histórica y fuente de procedencia. Las instrucciones posteriores del PO corrigen el reparto de trabajo, el uso de Trello y los detalles del editor, mientras que el plan ORIGIN oficial mantiene su numeración. Las decisiones aprobadas, propuestas, sistemas implementados y pruebas reales siguen siendo estados distintos.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.52. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
