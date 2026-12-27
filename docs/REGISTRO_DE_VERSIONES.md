# Registro de versiones y entradas

## Cómo se organiza el trabajo
- **Generación** = una ronda de desarrollo con arquitectura propia: **GENESIS** (1.ª), **EON** (2.ª), **ORIGIN** (3.ª, actual).
- **Versión** = hito completo y reconocible de una generación (ORIGIN 001, 002…). Solo se declara terminada cuando **todas** sus entradas están implementadas, integradas, probadas y documentadas, y existe una compilación entregable.
- **Entrada** = unidad de trabajo planificada dentro de una versión. Una entrada no está terminada porque el código exista: debe estar integrada y comprobada.
- **Compilación interna** (Development Build #N, DB) = ZIP para probar avances mientras se construye una versión. Se entrega cuando hay algo probable, **no** cierra versión ni equivale a terminar una entrada.
- **Fase de desarrollo real** (no se adelanta): PROTOTYPE → PRE-ALPHA → ALPHA → BETA → RC → RELEASE. **Hoy: PROTOTYPE.**
- Una entrada se cierra con: implementación + prueba automática (headless) + integración en el flujo del juego + documentación + nota de qué se probó y dónde (PC / Moto g54) y qué no.

## Criterio para pasar de PROTOTYPE a PRE-ALPHA
Se declarará cuando se cumpla todo esto, comprobado:
1. Partida completa jugable desde "Nueva partida" hasta el final de la segunda etapa de la escalera de vida, con guardado y carga.
2. Menús (inicio, opciones, pausa, carga) y transiciones estables en PC y Moto g54.
3. Núcleo (escalas, etapas, guardado, ajustes) sin cambios de arquitectura previstos.
4. Rendimiento medido en el teléfono, con objetivos escritos.
5. Ningún sistema en el flujo principal marcado como "provisional" sin plan.

## Respaldos independientes
| Generación | Dónde está | Contenido |
|---|---|---|
| GENESIS | `archivo/GENESIS/` (+ SHA256.txt) | Proyecto de la Entrada 023 completo, entregas 009, 010 y 023 en ZIP, prototipo temprano de octubre, registro maestro 001-023, conceptos y bitácora |
| EON | rama de git `eon-respaldo` (instantánea exacta del cierre, commit 5f9839d; la etiqueta `EON-012` no se pudo subir a GitHub desde este entorno) + `archivo/EON/` (piezas descartadas) | Todo el código, pruebas y documentos de EON 001-012 |

Pendiente de GENESIS: solo tengo los archivos hasta la Entrada 023 (las 024-025 no están en mis archivos). Si existen, pásalos y se añaden al respaldo.

## GENESIS (1.ª generación) — Entradas 001-025
Detalle completo en `archivo/GENESIS/documentos/`. Resumen de lo que se conserva en archivo: juego 2D de espacio y planetas, mundo 3D de excavación (minería, derrumbes, refugios), Ecos (criaturas con canto por notas y Estática), industria/investigación/cuaderno, ciclo día-noche y supervivencia, audio procedural sin archivos, catálogos de datos en JSON y una demostración CISPPH aparte. Entregas conservadas: 009, 010, 023 y el prototipo temprano. Ver `docs/INVENTARIO_RECURSOS.md` para lo que se recupera.

## EON (2.ª generación) — Entradas 001-012 (cerrada)
| EON | Qué fue | Estado al cierre |
|---|---|---|
| 001 | Universo procedural y cinemática de inicio | Núcleo `Universo/Ciencia` conservado en ORIGIN |
| 002 | Cinemática revisada | Se rehará en ORIGIN (formación del planeta) |
| 003 | Primer mundo jugable (superficie) | Archivado como prototipo de la etapa final |
| 004 | Partidas, origen de la vida | Partida v1 migrada; origen 2D archivado en `archivo/EON/` |
| 005 | Célula 3D volumétrica y HUD | HUD conservado; célula SDF descartada |
| 006 / 006b | Cargas, menú, calidad y protección contra cierres | Conservado (probado en el Moto g54) |
| 007 | Cuerpo blando y movimiento | Conservado |
| 008 | Planeta procedural y gelatina | Planeta conservado; célula SDF archivada en `archivo/EON/` |
| 009 | Célula gelatinosa v2 | Conservada (probada en el Moto g54) |
| 010 | Inercia, onda de rebote y comer | Conservado; sin probar en teléfono |
| 011 | Estudio de repositorios y plan maestro | Documentos conservados; ningún código copiado |
| 012 | Pausa y reconstrucción de cimientos (arquitectura, Escala, Etapas, Partida v2, mundo celular periódico) | Base de ORIGIN; **sin probar en el Moto g54** |

## ORIGIN (3.ª generación)

### ORIGIN 001 — PROTOTYPE — en curso (NO terminada)
Objetivo, sistemas, dependencias y verificación de cierre: `docs/ORIGIN_001.md`. Diseño de la etapa: `DISENO_PROTOCELULA.md`; de la continuidad de escalas: `DISENO_CONTINUIDAD_ESCALAS.md`; de calidad y rendimiento: `CALIDAD_VISUAL_Y_RENDIMIENTO.md`. Siguientes versiones: `docs/HOJA_DE_RUTA.md`.

| Entrada | Estado | Reutiliza |
|---|---|---|
| 001 Recuperación y respaldo | **Hecha** | — |
| 002 Arquitectura, convenciones y datos | **Hecha en PC** (headless, render por software; no probada en el Moto g54): catálogos JSON `habitats`, `partes`, `escalas`, `locomocion` + `Datos` + `prueba_arquitectura`. Sin cambio de comportamiento. | EON 012 |
| 003 Núcleo | Pendiente (Escala, Etapas, Partida existen: se validan y completan) | EON 012 |
| 004 Plataforma (entrada, UI adaptable, calidad) | Pendiente | EON 006, 012 |
| 005 Persistencia (ranuras, recuperación) | Pendiente | EON 012 |
| 006 Navegación y menús | Pendiente | EON 006, 012 |
| 007 Audio | Pendiente | GENESIS 012/016 |
| 008 Narrativa y cinemáticas | Pendiente | EON 001-002 |
| 009 Escalas y transiciones | Pendiente | EON 001, 008, 012 |
| 010 Mundo celular | Pendiente (la simulación de EON 012 es el punto de partida) | EON 009-012 |
| 011 Célula y etapa | Pendiente | EON 007-010 |
| 012 Integración y pruebas | Pendiente | todo |
| 013 Validación en dispositivos y cierre | Pendiente | todo |

| Compilación interna | Tras la entrada | Estado |
|---|---|---|
| DB #1 | 001 | Entregada |
| DB #2 | 003 | Prevista (línea base de rendimiento en el Moto g54) |
| DB #3 | 006 | Prevista |
| DB #4 | 008 | Prevista |
| DB #5 | 009 | Prevista |
| DB #6 | 011 | Prevista |
| DB #7 | 012 | Prevista (candidata a cierre) |

ORIGIN 001 solo se cierra al pasar la lista de verificación del apartado 5 de `ORIGIN_001.md`. Después empieza ORIGIN 002.


## Nota de continuidad 010A.6.x — 27-dic-2026

`010A.6.x` es una subentrega técnica de integración/aceptación que se trabaja en paralelo sobre el proyecto ORIGIN; no es una nueva numeración de Entrada oficial ni cambia las entradas definidas en `ORIGIN_001.md`. La última subentrega recuperada es 010A.6.2. Su cierre exige reconciliar main, ramas apiladas, pruebas, paquete fuente y validación del PO. 010B queda bloqueada hasta la aceptación expresa de 010A. La formación planetaria multicuerpo completa sigue en ORIGIN 002.
