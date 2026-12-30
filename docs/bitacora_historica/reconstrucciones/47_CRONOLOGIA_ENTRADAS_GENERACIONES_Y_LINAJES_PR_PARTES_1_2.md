# Reconstrucción 47 — Cronología de entradas, generaciones y linajes de PR (partes 1–2)

**Fuente:** `Texto pegado.txt`, consolidaciones 1 y 2 (líneas 1788–1789; 125.755 y 103.548 caracteres).
**Integridad de la fuente:** 856.213 bytes; SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`.
**Corte de verificación GitHub:** 29-dic-2026 (zona horaria del registro de actividad UTC).
**Naturaleza:** reconstrucción cronológica y de relaciones documentales. No es una aprobación de hitos, una revisión completa de todos los diffs, ni una verificación de que las funciones estén activas en runtime.

## 1. Por qué se crea este documento

Las dos primeras consolidaciones reúnen varias líneas temporales que usan números parecidos, pero que significan cosas distintas:

- Entradas históricas de GENESIS, EON u ORIGIN.
- Subentregas complementarias como 005A–005F y 010A.x.
- Compilaciones internas o Development Builds (DB).
- Builds numeradas de Claude/ChatGPT.
- Pull Requests de GitHub.
- Versiones de documentos maestros y paquetes ZIP.

No se debe deducir que una Entrada existe porque exista una PR con el mismo número, que una PR herede todo el contenido de otra o que una compilación interna cierre una Entrada. Este documento separa esas capas y registra las relaciones que sí se pudieron comprobar.

## 2. Reglas de lectura cronológica

1. **Entrada oficial:** unidad de trabajo dentro de una generación y versión. Su número y estado deben proceder del registro aplicable y no de una PR.
2. **Subentrega complementaria:** etiquetas como 005A–005F y 010A.x agrupan revisiones o trabajo complementario. No renumeran automáticamente las Entradas oficiales.
3. **Build/DB:** paquete de prueba intermedio. Puede contener varias correcciones o dejar cosas pendientes; no equivale a una Entrada aceptada ni a una versión cerrada.
4. **Pull Request:** propuesta aislada con una rama base, una rama de trabajo y un diff. Una PR abierta o en borrador no está integrada.
5. **Prueba:** debe indicarse qué se ejecutó, en qué entorno y en qué commit/paquete. CI, headless, render por software, captura, recorrido automatizado, prueba física y aceptación del PO no son equivalentes.
6. **Corte histórico vs estado actual:** las fechas, conteos y estados narrados en una consolidación son una fotografía de aquel momento. El estado vivo de GitHub consultado el 29-dic-2026 se registra aparte.
7. **Proyecto separado:** se excluye el material específico de C.I.S.P.P.H. de este mapa de Ecos del Cosmos. La fuente original contiene ambos contextos, pero este documento solo trata la línea del videojuego.

## 3. Generaciones y líneas de progreso

### GENESIS — primera generación

El Registro de Versiones identifica GENESIS como la primera generación, con Entradas 001–025. Su proyecto histórico y el Registro Maestro 001–023 preservan un alcance amplio: célula, superficie, exploración, cuaderno, excavación, estabilidad, construcción, refugios, geología, ecos, industria y misión de umbral, entre otros sistemas.

Las Entradas 001–010 del Documento Maestro 1.0 describen prototipos y experimentos progresivos. La Reconstrucción 03 conserva esa secuencia, mientras que la Reconstrucción 07 desarrolla Entradas 011–023. La numeración histórica no debe confundirse con el nuevo reinicio de ORIGIN en diciembre.

### EON — segunda generación

El Registro de Versiones marca EON como generación cerrada, con Entradas 001–012. El archivo `PLAN_MAESTRO.md` se declara sustituido por `HOJA_DE_RUTA.md` y `ORIGIN_001.md`, pero se conserva como antecedente de EON.

La rama de progreso `docs/PROGRESO.md` conserva dos registros históricos titulados Entrada 012: primero la pausa (H1, primera parte) y después la reconstrucción de cimientos (H1+H2). No se deben renumerar ni fusionar esas dos anotaciones solo porque compartan el número.

### ORIGIN — tercera generación

ORIGIN reinicia el videojuego con identidad propia y preserva GENESIS/EON como archivo de capacidades, referencias y antecedentes, no como código que se copia automáticamente.

La documentación actual declara ORIGIN 001 en fase PROTOTYPE y sin terminar. Su objetivo es una experiencia integrada desde el arranque hasta la etapa Protocélula. La hoja de ruta reserva la formación planetaria multicuerpo completa para ORIGIN 002 y las siguientes etapas biológicas para versiones posteriores.

La reconstrucción histórica recoge planes de ORIGIN 001 que cambiaron con el tiempo (primero nueve entradas, después trece y luego catorce en un documento de planificación). Esos cortes deben leerse como versiones sucesivas del plan, no sumarse como si fueran una única lista simultánea. Para el alcance vigente se consulta `docs/ORIGIN_001.md`, `docs/HOJA_DE_RUTA.md` y `docs/REGISTRO_DE_VERSIONES.md`, no el plan antiguo aislado.

### Dos archivos PROGRESO con funciones distintas

El cotejo del contenido vivo y del historial Git permite precisar lo siguiente:

| Archivo | Qué registra | Evidencia del historial |
|---|---|---|
| `PROGRESO.md` (raíz) | Reinicio de ORIGIN: Entradas 001–011, iniciado el 07-dic-2026; después recibe actualizaciones de trabajo y auditoría de finales de diciembre. | El commit de Entrada 001 es `98242b0afd48` (07-dic); el archivo contiene las Entradas ORIGIN 001–011. |
| `docs/PROGRESO.md` | Conserva EON Entrada 012 (pausa y reconstrucción de cimientos) y añade informes de integración/CI de finales de diciembre. | Los dos commits históricos de Entrada 012 son `3b13599e591d` y `5f9839deb7c6` (11–12 dic). |

Una afirmación anterior de la bitácora decía que el archivo raíz era EON 001–011 y que docs/PROGRESO era EON 012. El contenido actual e historial Git consultados muestran otra lectura: raíz = nueva línea ORIGIN 001–011; docs/PROGRESO = continuación histórica EON 012 más addenda de diciembre. La diferencia se registra como corrección del diagnóstico previo; no se borra la observación histórica.

## 4. Entradas históricas que no deben convertirse en hitos artificiales

### Entradas 001–023 y revisión de Entrada 021

La primera consolidación conserva referencias a las antiguas Entradas 001–023, con especial atención a las capacidades de excavación, estabilidad, construcción y misión. En el corte que describe la bitácora, el PO señaló que su referencia vigente de trabajo era Entrada 021 y rechazó aceptar automáticamente un salto de numeración como si cada número posterior representara una entrega completa.

### Entradas 024–038 y el archivo 038 v2

La fuente describe una inconsistencia en `REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-038v2_19-10-2026.txt`: portada marcada como versión consolidada 1.5 y corte del 14-oct, pero incluye una sección Entrada 038 v2 fechada 19-oct; además, el índice no incorporaba todas las secciones.

También menciona `INFORME_PARA_CHATGPT_Entradas_024-038v2.md`, que atribuía a una segunda versión corregida 78 scripts compilados, 127 comprobaciones satisfactorias y ocho pruebas automáticas. En ese corte el PO aún no había probado esa segunda versión en su PC y no había un ZIP completo disponible para auditoría independiente. Por tanto:

- Se preserva el informe como afirmación histórica atribuida a su fuente.
- No se registran quince Entradas 024–038 como hitos independientes aceptados.
- No se da por recuperado ni auditado el paquete 038 v2.
- No se declara que la cifra de 127 pruebas o 78 scripts sea reproducible en el estado actual.
- La búsqueda del archivo/ZIP original, su SHA-256, estructura y aceptación física sigue pendiente.

### Entrada 100

La fuente menciona Entrada 100 como posible umbral simbólico para salir de pruebas y entrar a una fase posterior. La misma conversación aclara que el número no cambia por sí solo la fase de desarrollo. El criterio válido sigue siendo cumplir condiciones de contenido, estabilidad, rendimiento, guardados, controles, dispositivos y pruebas; la fase PROTOTYPE/PRE-ALPHA/ALPHA/BETA/RC/RELEASE se determina por criterios, no por contar entradas.

## 5. Subentregas, builds y entradas oficiales

### 005A–005F

La política descrita en la primera consolidación permite a ChatGPT preparar revisiones complementarias con letras, sin alterar el número oficial de ORIGIN. Las PR #10–#14 fueron creadas sobre la misma base documental `docs/memoria-y-coordinacion`; no forman una cadena de herencia automática:

| PR | Propósito descrito | Relación de rama comprobada |
|---|---|---|
| #10 | 005B: ciencia de protocélulas, nutrición y evolución | Base `docs/memoria-y-coordinacion`. |
| #11 | 005C: atlas visual y ambiental de cinco hábitats | Misma base. |
| #12 | 005D: biota, alimentos y ecosistemas tempranos | Misma base. |
| #13 | 005E: dirección visual, menús, HUD y animación | Misma base. |
| #14 | 005F: generación procedural y trazabilidad; también recupera I-021–I-024 | Misma base; rama independiente, no continuación automática de #10–#13. |

La PR #9 contiene el plan cerrado para el bloque 005A–005F y también parte de la línea documental de ChatGPT. La PR #8 contiene la primera revisión complementaria 005A. La fuente registra que la PR #8 detectó riesgos P1 de persistencia que después fueron confirmados y corregidos por Claude; atribuir el hallazgo y la corrección por separado conserva la procedencia.

### E007–E010, biología y documentación previa

| PR | Tema histórico | Dependencia declarada/visible |
|---|---|---|
| #25 | Nota del PO sobre identidad ORIGIN y mecánicas E007–E010 | Documento complementario de dirección. |
| #27 | Respuesta de Claude a la nota del PO | Rama documental propia, misma línea de coordinación. |
| #29 | Auditoría de herencia EON y propuestas | Base `docs/memoria-y-coordinacion`. |
| #30 | Decisiones del PO del 16-dic, comparación y E008 guion v1 | Base = rama de #29. |
| #31 | Microbio sensorial acotado (E010p) | Base = rama E007 `claude/origin001-e007`; implementación limitada, no sistema ecológico autónomo. |
| #32 | Revisión y documentación previa a E010 v2 | Base = rama de #30; 8 archivos, 884 adiciones y 1 eliminación en el corte vivo consultado. |
| #33 | Análisis de referencias Spore P1/P2 e ideas I-025–I-028 | Base = rama de #32. |
| #34 | Preparación/clasificación documental E010 v2 | También parte de la base de #32; no es implementación completa del mundo celular. |
| #38 | Investigación de fuentes, herramientas, dirección artística y plan 010A→010B | PR de investigación; **no es la Entrada 038 v2**. |
| #39 | Sistema visual artesanal compartido, subentrega 010A.1 | Base = rama de #31; no es una integración de todos los sistemas biológicos. |

La PR #31 implementó un microbio mínimo: respuesta limitada a pulsos y escape simplificado, sin alimentación, reproducción, ataque, persecución, guardado autónomo ni población. No equivale a descendientes autónomos ni a la IA ecológica completa. Las PR #32 y #34 son documentación/preparación; la PR #33 es estudio/documentación. No elevarlas a funcionalidades de runtime.

## 6. Linaje de 010A y ramas divergentes

La metadata actual de GitHub confirma estas relaciones:

| PR | Propósito | Rama base → rama de trabajo | Interpretación |
|---|---|---|---|
| #53 | 010A.6.1: cierre limpio de prueba de audio | `chatgpt/ORIGIN001-010A6-integracion-global-20261218` → `chatgpt/ORIGIN001-010A6.1-cierre-audio-20261218` | Corrección/revisión dentro de la línea 010A. |
| #54 | Revisión independiente A (audio) y B (dirección) | Base = rama de #53 → `claude/revision-independiente-20261219` | Revisión paralela; no solución de audio por sí sola. |
| #55 | 010A.3: menú y partidas reconciliados | Base `...010A2-componentes-ui-artesanal...` → `...010A3-reconciliada...` | Hito de la línea 010A, con base propia. |
| #56 | 010A.4: dioramas y progreso de carga | Base `...010A3-reconciliada...` → `...010A4-carga-reconciliada...` | Variante de carga. |
| #57 | 010A.4: láminas artesanales y progreso real | La misma base de #56 → `...010A4-reconciliada...` | Rama paralela y divergente respecto de #56; no sumar sus diffs como si fueran una secuencia. |
| #60 | 010A.6: integración global y entrada multiplataforma | Base `...010A5.2-reconciliada...` → `...010A6-reconciliada...` | Línea posterior. |
| #61 | 010A.6.1: cierre de audio y mezcla fija | Base = head de #60 → rama de audio sobre #60 | Continuación directa de #60. |
| #62 | 010A.6.2: revisión renderizada de apertura y primera división | Base = head de #61 → rama de revisión visual | Continuación directa de #61. |

La fuente describe #56 y #57 como divergentes: ambas nacieron de la misma base y sus archivos/scripts no eran idénticos. Deben compararse por contenido antes de decidir qué se conserva. La cadena #60→#61→#62 sí es visible en las bases de las PR. Aun así, esa relación no significa que estén fusionadas.

### Colmena y preparación de capacidades: líneas separadas

- PR #63 es una línea documental de Colmena/auditoría con base `main`, no es continuación de la cadena 010A. Los 128 archivos y 501 commits reflejan el estado reportado en el corte actual, no integración.
- PR #68 es preparación separada de capacidades: base `main`, 58 archivos y 93 commits en el corte verificado. Contiene contratos y datos declarativos; no se debe describir como runtime integrado.
- PR #69 es esta recuperación documental: base `main`, 195 archivos cambiados, 411 commits, +24.298/-11 líneas en el corte vivo. Sigue abierta, en borrador y sin fusionar.

## 7. Estado vivo de PR consultadas el 29-dic-2026

Se consultaron los metadatos REST de las PR enumeradas arriba. Todas las PR incluidas en las tablas ( #1, #3, #6–#14, #18–#20, #25, #27, #29–#34, #38–#39, #53–#57, #60–#63 y #68–#69 ) aparecían **abiertas, en borrador y sin fusionar** en el corte de consulta. El estado puede cambiar después.

Datos dinámicos principales del corte:

| PR | Archivos | Commits | Adiciones | Eliminaciones |
|---|---:|---:|---:|---:|
| #1 | 23 | 17 | 1.061 | 23 |
| #3 | 18 | 2 | 431 | 18 |
| #14 | 3 | 4 | 1.038 | 0 |
| #20 | 24 | 4 | 1.286 | 48 |
| #31 | 12 | 2 | 311 | 3 |
| #32 | 8 | 8 | 884 | 1 |
| #33 | 7 | 16 | 786 | 0 |
| #39 | 12 | 55 | 1.219 | 121 |
| #56 | 6 | 40 | 840 | 119 |
| #57 | 9 | 10 | 1.083 | 124 |
| #62 | 14 | 77 | 1.565 | 23 |
| #63 | 128 | 501 | 14.843 | 0 |
| #68 | 58 | 93 | 2.998 | 0 |
| #69 | 195 | 411 | 24.298 | 11 |

Los conteos representan el diff que GitHub reportó para cada PR al momento de consulta; no son medidas de trabajo funcional, ni deben sumarse (las ramas comparten antecesores y contienen contenido heredado).

### PR #69 — corte actual

- Estado: abierta, draft, no fusionada; base `main`.
- Rama: `archivo/bitacora-maestra-2026-12-28`.
- HEAD verificado: `8f579b80c2788e051bd9eb1dfe6728292bbae4a1`.
- Diff: 195 archivos; 24.298 adiciones y 11 eliminaciones.
- Comparación contra `main`: divergente, 411 commits ahead, 1 behind.
- El cuerpo descriptivo de la PR conserva cortes anteriores (162 archivos / 19.808 adiciones / HEAD antiguo). Debe leerse como historial, no como el estado vivo. Este documento y los comentarios recientes registran el corte actualizado.
- No se ha fusionado ni cambiado `main`; la divergencia requiere reconciliación antes de cualquier integración.

## 8. Qué se puede afirmar y qué no

**Confirmado en esta pasada:**
- La separación entre GENESIS, EON y ORIGIN está recogida en el Registro de Versiones.
- Las dos ramas PROGRESO tienen contenido y cronología diferentes.
- La numeración de subentregas 005A/010A está expresamente separada de las Entradas oficiales.
- Los metadatos actuales confirman las bases/heads de las relaciones #29→#30, #32→#33/#34, #53→#54, #56/#57 como paralelas y #60→#61→#62.
- Las PR consultadas no estaban fusionadas al momento de la consulta.
- PR #38 es una PR de investigación y no una Entrada histórica 038.

**No confirmado por esta pasada:**
- El contenido de cada commit, cada comentario/review y cada ejecución CI de todas las PR enumeradas.
- Que la Entrada 038 v2 esté disponible, íntegra, importable o aceptada.
- Que las 78 scripts, 127 comprobaciones y ocho pruebas reportadas en el informe histórico puedan repetirse.
- Que todas las Entradas 024–038 existieran como paquetes independientes o hitos aprobados.
- Que las capacidades históricas estén presentes o integradas en el runtime actual.
- Que una PR abierta/draft llegue a integrarse, o que su contenido no esté heredado de otra rama.

## 9. Pendientes priorizados

1. Localizar el paquete, ZIP o respaldo exacto de Entrada 038 v2 y verificar SHA-256, estructura, importación y pruebas antes de compararlo con el último paquete 023 disponible en aquel corte.
2. Resolver la cronología 024–038 sin aceptar saltos numéricos como entregas independientes: cada hito necesita fuente, fecha, archivos, rama/commit/ZIP y estado del PO.
3. Obtener y comparar diffs completos de las PR relevantes, principalmente #1/#14/#33, #29–#34, #53–#57 y #60–#62; documentar contenido propio frente a cambios heredados.
4. Recuperar los comentarios, revisiones formales, workflows, artefactos y logs citados en la bitácora; no usar los conteos históricos como estado actual.
5. Verificar la existencia y contenido de ZIP/builds sin confundir nombres de archivo con paquetes recuperados; hacer CRC/SHA y comparación binaria cuando los bytes estén disponibles.
6. Mantener abierta la auditoría de aceptación de 010A: el PO debe probar la candidata concreta; no comenzar 010B por el hecho de que la CI o una PR estén verdes.
7. Reconciliar esta cronología con las partes 3–6 de la bitácora y con los archivos maestros del repositorio, sin duplicar ni eliminar fuentes.

## 10. Conclusión y alcance de la reconstrucción

Esta pasada deja una primera cronología verificable de generaciones, entradas, subentregas y linajes de PR para las partes 1 y 2. Corrige una lectura previa de los archivos PROGRESO y muestra por qué las PR no pueden tratarse como una lista lineal.

**No cierra la integración documental de la bitácora.** Faltan el cotejo completo de las partes 3–6, la búsqueda y verificación del paquete 038 v2, diffs históricos y evidencias de ejecución, ZIPs y fuentes, y la conciliación final con los documentos maestros. Esta reconstrucción es un mapa de relaciones y pendientes, no una certificación del juego ni una aceptación del PO.


## Navegación a registros de autoridad

- [Registro de versiones](../../REGISTRO_DE_VERSIONES.md)
- [Hoja de ruta](../../HOJA_DE_RUTA.md)
- [ORIGIN 001](../../ORIGIN_001.md)
- [Progreso raíz](../../../PROGRESO.md)
- [Progreso histórico en docs](../../PROGRESO.md)
- [Matriz de decisiones históricas](39_MATRIZ_DECISIONES_HISTORICAS_Y_VIGENCIA_PO.md)
- [Vigencia de ideas I-001–I-032](42_RECONCILIACION_VIGENCIA_IDEAS_I001_I032_2026-12-29.md)
- [Matriz transversal de las seis consolidaciones](52_MATRIZ_TRANSVERSAL_COBERTURA_AUTORIDAD_CONTRADICCIONES_Y_PENDIENTES.md)

**Nota:** ambos archivos PROGRESO tienen rutas y funciones distintas; el enlace de la línea histórica debe consultarse como docs/PROGRESO.md, no como el progreso raíz. Esta lista de enlaces mantiene visible esa diferencia.
