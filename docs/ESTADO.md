# Estado actual (B)

**Actualizado:** 2026-12-12 · por Claude · tras `13623c4` (ORIGIN 001, Entrada 002).
**Generación / versión / fase:** ORIGIN 001 · PROTOTYPE. Compilación interna vigente: Development Build #1 (entregada tras la Entrada 001; no incluye la Entrada 002).

## Entradas de ORIGIN 001 (plan completo en `ORIGIN_001.md`)
| Entrada | Estado real |
|---|---|
| 001 Recuperación y respaldo | Hecha. |
| 002 Arquitectura, convenciones y datos | Hecha y **probada solo en PC** (headless, render por software). 8 suites en 0 fallos. Moto g54: sin probar. |
| 003 | **Hecha en PC** (PR #3 borrador, no integrada); entregada como DB #2. |
| 004 | **Hecha en PC** (PR #4 borrador, no integrada); compilación interna #3; táctil y laboratorio sin probar en el Moto g54. |
| 005 | **Hecha en PC** (PR #5 borrador, no integrada); compilación interna #4; sin probar en el Moto g54. |
| 006-014 | Pendientes (la 012 «Editor de criatura» es nueva, D-23). Siguiente: 006 Navegación y menús (DB#3), cuando el PO lo indique. |

## Qué funciona (con evidencia)
- Suites en PC headless, 0 fallos el 12-dic: `arquitectura`, `celula`, `fisica`, `universo`, `criatura`, `planeta`, `jugable`, `pausa`. Ejecutadas por Claude en la nube con el binario Godot 4.7.2 (comandos en `ARQUITECTURA.md`).
- Capturas de escritorio por software en `docs/capturas/`.
- **Comunicado por el PO** como probado en el Moto g54, con **evidencia pendiente de archivar o verificar** (C-08 en `HISTORIA.md`): carga, menú, calidad, célula gelatinosa de EON hasta E009.

## Implementado pero NO probado en el teléfono
Pausa (EON-E012), inercia/rebote/comer (EON-E010), mundo celular periódico, `Partida` v2, `Datos`/JSON, capa de escala, HUD de escala.

## Falta o es parcial
- Audio nunca escuchado por Claude (no hay salida de audio en la nube); el sonido del Eco y los efectos están sin evaluar por una persona.
- Rendimiento real del teléfono: no medido (solo software renderer).
- Mecánicas de la protocélula (energía, estreses, partes nuevas, descendencia): diseñadas en `DISENO_PROTOCELULA.md`, **no existen en el código**.
- Los 7 niveles de descenso: diseño en `DISENO_CONTINUIDAD_ESCALAS.md`; no implementados.

## Problemas conocidos
Costas del planeta facetadas y cráteres poco visibles; transiciones de bioma duras; el «Continuar» del menú siempre va a la etapa celular; `buscar_mundo_inicial` solo alcanza 3 de 5 hábitats y usa atmósfera N₂/O₂ (científicamente incorrecta para el origen de la vida; se corrige en las entradas 009/010); `ESTUDIO_NAME` en `aviso.gd` es un marcador; punta de la fumarola sin ver tras el arreglo de niebla (`disable_fog`, sin verificar visualmente); `MultiMesh` en la célula es un punto a vigilar.

## Siguientes objetivos
Ver `TAREAS.md`. Tarea en curso aparte: la documental (este sistema).

## Ramas
`main` (estable), `eon-respaldo` (respaldo EON congelado, no tocar), `docs/memoria-y-coordinacion` (esta tarea).
