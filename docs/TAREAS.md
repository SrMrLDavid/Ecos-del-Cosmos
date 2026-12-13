# Tareas, problemas y riesgos (F)

Actualizado: 2026-12-12. Prioridad: P0 bloquea / P1 siguiente / P2 después. **«Dueño sugerido» es una propuesta; nada está asignado hasta que el PO lo revise** (ver `COORDINACION.md → Propuesta inicial de reparto`).

## Plan ya aprobado: ORIGIN 001 (detalle y criterios en `ORIGIN_001.md`)
| Id | Tarea | Prio | Depende de | Riesgo principal | Dueño sugerido |
|---|---|---|---|---|---|
| T-003 | Entrada 003 Núcleo (bus de eventos, registro de acciones, uso de `Escala`/`Etapas`) | P1 | 002 ✔ | Bajo | Claude |
| T-DB2 | Compilación DB #2 + línea base de rendimiento en Moto g54 | P1 | T-003 | Medición real solo la puede hacer el PO | Claude construye, PO mide |
| T-004 | Plataforma (entrada única, táctil, UI adaptable) | P1 | T-003 | Android no probado | Claude; prueba PO |
| T-005 | Persistencia (3 ranuras, exportar/importar) | P1 | T-003 | Bajo | Claude |
| T-006 | Navegación y menús | P2 | T-004, T-005 | Botón atrás de Android | Claude; prueba PO |
| T-007 | Audio (buses, ambiente por hábitat) | P1 | T-003, T-004 | Nadie ha oído el audio generado | Claude + ChatGPT (investigación), **escucha: PO** |
| T-008 | Narrativa y cinemáticas como datos | P2 | T-003, T-007 | — | Claude; guion: ChatGPT/PO |
| T-009 | Escalas y transiciones (7 niveles, hábitat desde el sitio) | P1 | T-003, T-008 | Memoria y rendimiento | Claude |
| T-010 | Mundo celular (5 hábitats con mecánica) | P1 | 002, 003, 007, 009 | Ciencia: validar supuestos | Claude; revisión científica: ChatGPT |
| T-011 | Célula y etapa (mecanismos, partes, descendencia) | P1 | T-010, T-007 | Complejidad | Claude |
| T-012 | Integración y pruebas (bot de punta a punta) | P1 | todas | — | Claude |
| T-013 | Validación y cierre en PC + Moto g54 | P0 al final | T-012 | Solo el PO puede cerrar | PO decide |

## Documental y de coordinación (tarea independiente, en curso)
| Id | Tarea | Estado |
|---|---|---|
| T-D1 | Sistema de memoria A-G, historia, guía ChatGPT | Hecho en rama `docs/memoria-y-coordinacion`; pendiente de revisión del PO |
| T-D2 | Verificar si Claude puede crear Issues/etiquetas por la API de GitHub | Ver `COORDINACION.md` (resultado de la prueba) |
| T-D3 | Confirmar con el PO: nomenclatura EON, C-04, C-08 | **Hecho** (12-dic 22:38); aplicado en `HISTORIA.md`. Falta: archivar la evidencia de las pruebas en el Moto g54 (C-08) cuando el PO la recupere |
| T-D5 | Prueba controlada de escritura de ChatGPT en rama `chatgpt/prueba-escritura` | Propuesta; **requiere autorización del PO** |
| T-D6 | Decidir visibilidad del repositorio | Pendiente del PO (`COORDINACION.md`) |
| T-D4 | Unificar `PROGRESO.md` raíz y `docs/PROGRESO.md` | Propuesta; no se hace sin aprobación |

## Investigación y revisión (candidatas para ChatGPT o Claude; sin asignar)
| Id | Tarea | Notas |
|---|---|---|
| R-01 | Revisar la ciencia de `DISENO_PROTOCELULA.md §13` (establecido vs hipótesis) con fuentes | Entregable: informe con referencias |
| R-02 | Atmósfera y química primordiales por tipo de planeta (para corregir `buscar_mundo_inicial`) | Bloquea T-009/T-010 en la parte científica |
| R-03 | Revisión de código de `scripts/etapas/celula/` y `nucleo/` | Solo lectura; informe en PR o `docs/reportes/` |
| R-04 | Investigación de audio: síntesis procedural vs muestras; licencias | Antes de T-007 |
| R-05 | Revisión de los documentos de diseño: huecos, contradicciones | Solo lectura |
| R-06 | Evaluar herramientas externas (ver `RECURSOS_EXTERNOS.md`) | Investigado con fuentes oficiales salvo lo marcado «no se pudo leer»; nada aprobado ni probado |
| R-07 | Aclarar derechos del plan gratuito de Tripo y leer FAQ vigente de Mixamo / precios de Tripo | Pendiente (requiere acceso que Claude no tuvo) |

## Necesitan al PO
Pruebas en el Moto g54 (rendimiento, cierres, botón atrás), **escuchar el audio**, juicio visual, aprobar el reparto, decidir gasto o cuentas en herramientas externas, aprobar la integración a `main`, y la lista de verificación de cierre.

## Riesgos transversales
1. Sin medición real en el teléfono, el rendimiento es una suposición. 2. Repositorio público: nada de claves ni datos personales. 3. Dos IA editando a la vez: ver reglas de bloqueo. 4. Que la documentación se vuelva el producto: se mantiene corta y se actualiza solo con cambios reales.
