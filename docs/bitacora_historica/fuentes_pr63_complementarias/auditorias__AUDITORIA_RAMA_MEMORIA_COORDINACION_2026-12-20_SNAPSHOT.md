<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_RAMA_MEMORIA_COORDINACION_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: b72e5e1b45ac6e2f5b2c257295309c25eedf6b60. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de la rama docs/memoria-y-coordinacion — 20-dic-2026

**Rama:** docs/memoria-y-coordinacion  
**Estado:** documentación histórica, no integrada en main.  
**Alcance:** lectura de sus documentos de coordinación, decisiones, historia, diseño, tareas, ciencia, herramientas e inventario.

## 1. Inventario leído

| Archivo | Función | Estado |
|---|---|---|
| docs/00_INICIO.md | Rutina de inicio/cierre y reglas de veracidad | Sigue siendo una guía útil; no afirma vigilancia continua |
| docs/CONTEXTO_MAESTRO.md | Visión, pilares, límites técnicos y generaciones | Base histórica; contrastada con decisiones posteriores |
| docs/DECISIONES.md | D-01–D-23 | Fuente histórica de decisiones; distinguir aprobadas explícitamente, implícitas y propuestas |
| docs/TAREAS.md | Plan de entradas y tareas R/T | Actualizado 12-dic; histórico y obsoleto como tablero operativo |
| docs/COORDINACION.md | Reglas entre IA, GitHub, roles y permisos | Actualizado 12-dic; parte del procedimiento sigue vigente, otras partes fueron supersedidas |
| docs/ESTADO.md | Estado del proyecto al 12-dic | Snapshot histórica; no usar como estado actual |
| docs/HISTORIA.md | GENESIS/EON/ORIGIN y contradicciones C-01–C-10 | Fuente clave para autoridad histórica y separación C.I.S.P.P.H. |
| docs/GUIA_CHATGPT.md | Guía de veracidad y relevo | Principios siguen vigentes |
| docs/DISENO_EDITOR_CRIATURA.md | I-019 y decisión de editor | Concepto aprobado; no implementado |
| docs/CONTENIDO_CIENTIFICO.md | CC-01–CC-49 y mecánicas futuras | Validación preliminar; no tratar como ciencia ya verificada |
| docs/INVENTARIO_ARCHIVOS_ANTIGUOS.md | ZIP del PO entregado 13-dic | Inventario documental; no byte-a-byte comparado |
| docs/RECURSOS_EXTERNOS.md | Herramientas, licencias y flujo | Estudio 12–13 dic; no pruebas ni recursos aprobados |
| docs/IDEAS.md | I-001–I-020 | Libro histórico de ideas; recuperado y leído íntegramente |

## 2. Decisiones y hechos de autoridad

- D-09: entradas ≠ versiones; una versión solo cierra con todas las entradas integradas y probadas.
- D-10: GENESIS y EON se conservan como respaldos independientes; EON como rama eon-respaldo.
- D-11: GitHub era el canal compartido inicial y no se usaba GitHub Projects ni mensajería adicional. **Actualización posterior:** el PO pidió expresamente usar Trello para planificación visual; Trello queda autorizado como tablero operativo, GitHub sigue siendo fuente de verdad y GitHub Projects continúa sin uso.
- D-12/D-15/D-22: ramas independientes, PR en borrador, nadie integra a main; la integración y configuración del repo requieren autorización del PO. Estas reglas siguen vigentes.
- D-13: C.I.S.P.P.H. no se mezcla con el juego; GENESIS-E020 a E023 se conservan como historia relacionada, sin borrar, renumerar ni convertir en sistemas de Ecos.
- D-14: visibilidad del repositorio no cambia sin decisión del PO; el repo sigue público.
- D-16: pruebas Moto g54 comunicadas por el PO se conservan como «comunicadas por el PO, evidencia pendiente de archivar/verificar», no se degradan a «no probadas».
- D-17: herramientas gratuitas/open source; nada de pagos ni contratos sin autorización; Tripo de pago descartado por ahora.
- D-18: PR #1, Issue #2 y nueve etiquetas deben conservarse; no borrar.
- D-19 y TAREAS/COORDINACION: la división inicial decía Claude implementa y ChatGPT investiga/revisa. **Actualización posterior:** el PO dio un turno explícito a ChatGPT para asumir entregas previas a Entrada 011 cuando Claude quedó pausado. Esa autorización es específica del alcance 010A acordado; no es permiso permanente para cambiar código fuera de ese turno.
- D-23 y docs/DISENO_EDITOR_CRIATURA.md: concepto de editor inmersivo aprobado por el PO el 13-dic y opción A elegida (entrada propia 012 en el esquema histórico de aquel documento). No está implementado; las propuestas de modo creativo, colores/patrones avanzados y otras funciones fuera de ORIGIN 001 no están aprobadas.

## 3. Diferencias entre la documentación histórica y la coordinación actual

| Tema | Documento antiguo | Estado actual / criterio |
|---|---|---|
| Tablero de producción | No usar aplicaciones extra; PO transporta informes | PO autorizó Trello; tablero Ecos del Cosmos tiene ocho listas y tareas etiquetadas |
| Escritura de ChatGPT | Escritura aún no validada | Hoy hay herramientas GitHub conectadas y autorización explícita para esta rama documental; nunca escribir main |
| Roles | Claude implementa; ChatGPT investiga/revisa | ChatGPT asumió 010A tras pausa de Claude según instrucción posterior; fuera de alcance no tocar código |
| Tareas operativas | TAREAS.md de 12-dic | Trello es el tablero vivo; GitHub conserva informes y PR |
| Estado | ESTADO.md 12-dic | Snapshot histórica, sustituida por auditorías/PR recientes |
| Documentación central | CONTEXTO_MAESTRO.md y múltiples archivos A–G | Documento Colmena como índice relacional; no copiar todos los documentos a uno solo |

## 4. Criterios científicos y de diseño conservados

- CONTENIDO_CIENTIFICO.md declara explícitamente que todas sus clasificaciones son preliminares y que no se consultaron fuentes primarias en su creación. CC-01–CC-49 deben validarse por tareas R-08–R-14; propuestas de juego no son hechos ni funciones implementadas.
- I-019/editor: esculpir cuerpo, colocar partes, ADN como presupuesto, probar locomoción/alimentación/supervivencia, fantasma de generación anterior, árbol de linaje, variaciones coherentes con el hábitat y reutilización del editor. Concepto aprobado; sistema no implementado.
- El documento del editor toma ideas de Spore/Thrive como referencias funcionales; no copiar código ni recursos. La descripción de Dark Injection fue pegada por el PO y el propio documento la marca como no verificada.
- El catálogo de herramientas tiene candidatas y licencias, pero no pruebas ejecutadas ni activos externos aprobados. Las especificaciones del segundo equipo y la muestra de quitafondos siguen pendientes.
- La política de sonido y recursos requiere licencia y procedencia; no usar muestras que no sean del PO.

## 5. Contradicciones históricas que siguen abiertas

- C-06: dos progresos EON separados (PROGRESO.md raíz y docs/PROGRESO.md). No unificar ni mover sin aprobación.
- C-07: duplicados del registro y concepto antiguo con SHA diferentes entre ubicaciones; conservar ambos.
- C-08: pruebas de Moto g54 comunicadas por el PO sin evidencia archivada.
- C-09: etiqueta local EON-012 no publicada; rama eon-respaldo sirve de respaldo.
- C-10: ZIP del PO contiene carpetas numeradas 000–021 y un registro 000–022; relación con GENESIS 001–023 parece desplazamiento +1, pero sigue sin confirmar. No renumerar ni mover.

## 6. Conclusión

La rama docs/memoria-y-coordinacion contiene conocimiento esencial y decisiones del PO que no están en main. Debe conservarse como fuente histórica enlazada por Colmena, no copiarse entera ni sustituirse. Las reglas de no tocar main, preservar archivos, mantener C.I.S.P.P.H. separado, no instalar/pagar herramientas y distinguir evidencia de afirmaciones siguen vigentes. Las referencias a Trello, roles y permisos se actualizan según las instrucciones posteriores del PO y el flujo actual.


## 7. Addendum de autoridad y decisiones posteriores — 20/21-dic-2026

La auditoría anterior debe leerse junto con [AUDITORIA_RECONCILIACION_MEMORIA_Y_AUTORIDAD_PO_2026-12-20.md](AUDITORIA_RECONCILIACION_MEMORIA_Y_AUTORIDAD_PO_2026-12-20.md) y Colmena §14.52.

Correcciones de interpretación:
- La regla inicial Claude-implementa/ChatGPT-investiga fue actualizada por la instrucción PO del 18-dic: ChatGPT asumió exclusivamente las subentregas 010A.1–010A.6 mientras Claude permanece pausado. No es permiso para 010B ni para cambiar áreas fuera del alcance.
- Trello fue autorizado después del 12-dic como tablero operativo. El antiguo TAREAS.md no es el tablero vivo.
- El editor sigue siendo concepto aprobado, pero la decisión del 16-dic establece libertad guiada y desbloqueo tras la primera división exitosa; el antiguo disparador de reunir ADN y la renumeración histórica no prevalecen. ORIGIN_001.md vigente conserva la numeración oficial 010–013; ubicación del editor pendiente en AUD-029.
- CC-01–CC-49 no son conocimiento científico ya validado; el documento original declara clasificación preliminar sin fuentes primarias.
- D-01–D-08 no tienen aprobación explícita individual demostrada; no elevarlas por inferencia.
- Las pruebas Moto G54 históricas comunicadas por el PO se conservan como comunicadas con evidencia pendiente; validación de la candidata 010A actual es una puerta aparte.
- El libro de ideas no es único aún: PR #14 contiene I-001–024; PR #33 contiene I-001–020 + I-025–028; PR #63 contiene I-029. Se requiere reconciliación sin perder procedencia.
- El PR #1 histórico no se integra ni se borra; su documentación sigue siendo fuente histórica. Ninguna decisión de esta auditoría cambia la configuración o visibilidad del repositorio.

No se modificó la rama histórica, main ni código de juego.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.43. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
