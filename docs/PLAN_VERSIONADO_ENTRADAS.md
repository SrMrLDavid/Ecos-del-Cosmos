# Convención de versiones y entregas de entradas

**Estado:** propuesta operativa para trazabilidad; requiere que el Product Owner (PO) la confirme o ajuste.  
**Fecha:** 2026-12-18.

## 1. Tres conceptos distintos

Para no confundir el tamaño de una tarea con sus revisiones, el proyecto separará:

1. **Entrada:** identificador permanente de un bloque de trabajo, por ejemplo `010A`.
2. **Subentrega:** parte concreta y pequeña de esa entrada, por ejemplo `010A.1`, `010A.2`, etc.
3. **Versión aceptada:** estado de madurez del conjunto completo, por ejemplo `010A v1.0`, `010A v1.1`, `010A v2.0`.

Una subentrega no significa que la entrada completa ya tenga esa versión. `010A.1` no es lo mismo que `010A v1.0`.

## 2. Regla de versión

| Identificador | Significado |
|---|---|
| `010A.1` | Primera subentrega de 010A. |
| `010A.2` | Segunda subentrega de 010A. |
| `010A.3` | Tercera subentrega de 010A. |
| `010A v0.1` | Primera iteración de trabajo, todavía en desarrollo y sin aceptación final del PO. |
| `010A v0.2` | Siguiente iteración mientras todavía no se ha aceptado la entrada completa. |
| `010A v1.0` | Primera versión completa, validada y aceptada por el PO. |
| `010A v1.1` | Mejora posterior compatible que no cambia sustancialmente el alcance aprobado. |
| `010A v2.0` | Revisión mayor que cambia de forma importante el diseño o alcance ya aceptado. |

Las subentregas pueden avanzar en paralelo solo cuando sus dependencias estén claras. La versión global de la entrada aumenta por aceptación del conjunto, no por cantidad de PR ni por cantidad de commits.

## 3. Estados obligatorios de una subentrega

Cada subentrega debe declarar exactamente su estado actual y no saltarse etapas:

- **Propuesta:** idea todavía no aprobada para implementación.
- **En investigación:** recopilación y comparación de fuentes.
- **En diseño:** decisiones y criterios todavía en preparación.
- **En implementación:** código/recursos en una rama.
- **Pendiente de pruebas:** implementación hecha, todavía no validada.
- **Probada técnicamente:** pruebas ejecutadas y resultados documentados.
- **Pendiente de aceptación del PO:** validación técnica completada; falta valoración del PO.
- **Aceptada por el PO:** el PO confirma que cumple lo esperado.
- **Integrada:** cambios aprobados e integrados en la base oficial.
- **Sustituida/descartada:** se conserva el historial y se explica por qué.

“Implementada” no significa “probada”; “probada” no significa “aceptada”; “aceptada” no significa “integrada”.

## 4. Identificadores de ramas, PR y commits

Formato recomendado:

- Rama: `chatgpt/ORIGIN001-010A-1-tema-ui`
- Rama de rediseño posterior: `chatgpt/ORIGIN001-010A-2-menu`
- PR: `[BORRADOR] ORIGIN 001 — 010A.1: tema UI artesanal`
- Informe: `docs/reportes/AAAA-MM-DD_ORIGIN001-010A.1-nombre.md`

Cada PR debe ser acotado, incluir informe, dependencias, pruebas, capturas cuando correspondan, limitaciones, licencia/procedencia y criterios de aceptación. La base del PR debe quedar explícita. Las ramas apiladas deben indicar de qué rama dependen.

## 5. Aplicación actual a 010A

La entrada 010A es el bloque amplio de identidad visual y experiencia. Se propone este desglose inicial:

| Subentrega | Alcance |
|---|---|
| **010A.1** | Fundamentos: paleta, materiales UI, tokens, paneles, botones, foco y controles compartidos. |
| **010A.2** | Menú principal: jerarquía, composición, navegación y presentación del universo. |
| **010A.3** | Opciones, partidas, confirmaciones, pausa, HUD y paneles compartidos. |
| **010A.4** | Pantallas de carga, láminas/dioramas y presentación del progreso real. |
| **010A.5** | Transiciones, cámara, lenguaje visual de cinemáticas y subtítulos. La historia se trata como una tarea narrativa relacionada, no se declara canon por implementar una cámara. |
| **010A.6** | Revisión global, accesibilidad, escalado, rendimiento, pruebas en dispositivos y aceptación. |

Este orden puede ajustarse según dependencias; no debe interpretarse como alcance cerrado.

## 6. Estado de 010A al 2026-12-18

- La primera subentrega `010A.1` tiene un borrador de implementación en [PR #39](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/39).
- El nombre de rama `chatgpt/ORIGIN001-010A-artesanal-v2` indica que es una segunda iteración del primer borrador visual previo; **no** significa que se haya completado `010A v2.0`.
- PR #39 está apilado sobre `claude/origin001-e010p-microbio-sensorial` para preservar funciones de esa rama. No se integra directamente en `main`.
- Godot 4.7.2 todavía no se ha ejecutado sobre esta subentrega; la prueba está escrita pero pendiente de correr.
- No se declara `010A.1` probada, aceptada ni integrada.
- La entrada completa 010A no está terminada. 010B no debe comenzar su implementación hasta la aceptación de 010A por el PO.

## 7. Regla para el historial

No borrar ni reescribir silenciosamente una versión anterior. Si una subentrega queda superada:
- conservar PR, rama y reporte como evidencia histórica;
- crear una versión sucesora con motivo y diferencias;
- marcar la anterior como sustituida cuando la sucesora esté revisada;
- mantener respaldos hasta aceptación del PO.

La lista de entradas no debe saltarse números para aparentar progreso. Las letras, sufijos y versiones se acuerdan antes de crear nuevas entradas oficiales.
