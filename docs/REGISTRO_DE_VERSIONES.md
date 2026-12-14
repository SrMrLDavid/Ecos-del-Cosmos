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

Nota sobre GENESIS: el PO confirmó (12-dic-2026) que GENESIS llega hasta la Entrada 023; las menciones anteriores a «024-025» eran un error. Ver `HISTORIA.md` C-01.

## GENESIS 001 PROTOTYPE (1.ª generación) — 023 entradas. Identificadores internos `GENESIS-E001` a `GENESIS-E023`
Detalle completo en `archivo/GENESIS/documentos/`. Resumen de lo que se conserva en archivo: juego 2D de espacio y planetas, mundo 3D de excavación (minería, derrumbes, refugios), Ecos (criaturas con canto por notas y Estática), industria/investigación/cuaderno, ciclo día-noche y supervivencia, audio procedural sin archivos, catálogos de datos en JSON y una demostración CISPPH aparte. Entregas conservadas: 009, 010, 023 y el prototipo temprano. Ver `docs/INVENTARIO_RECURSOS.md` para lo que se recupera.

## EON 001 PROTOTYPE (2.ª generación) — 012 entradas (cerrada). Identificadores internos `EON-E001` a `EON-E012`
| Entrada | Qué fue | Estado al cierre |
|---|---|---|
| 001 | Universo procedural y cinemática de inicio | Núcleo `Universo/Ciencia` conservado en ORIGIN |
| 002 | Cinemática revisada | Se rehará en ORIGIN (formación del planeta) |
| 003 | Primer mundo jugable (superficie) | Archivado como prototipo de la etapa final |
| 004 | Partidas, origen de la vida | Partida v1 migrada; origen 2D archivado en `archivo/EON/` |
| 005 | Célula 3D volumétrica y HUD | HUD conservado; célula SDF descartada |
| 006 / 006b | Cargas, menú, calidad y protección contra cierres | Conservado (prueba **comunicada por el PO** en el Moto g54; evidencia pendiente de archivar, ver `HISTORIA.md` C-08) |
| 007 | Cuerpo blando y movimiento | Conservado |
| 008 | Planeta procedural y gelatina | Planeta conservado; célula SDF archivada en `archivo/EON/` |
| 009 | Célula gelatinosa v2 | Conservada (prueba **comunicada por el PO** en el Moto g54; evidencia pendiente de archivar, C-08) |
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
| 003 Núcleo | **Hecha en PC** (headless, render por software; no probada en el Moto g54): `Eventos`, `Registro`, mejoras a `Etapas`/`Escala`/`Partida`. Rama `claude/origin001-e003`, PR #3 borrador, **no integrada**. Entregada como DB #2 | EON 012 |
| 004 Plataforma (entrada, UI adaptable, calidad) | **Hecha en PC** (headless; táctil, escala 3D y laboratorio **sin probar en el Moto g54**). Rama `claude/origin001-e004`, PR #4 borrador, **no integrada**. Compilación interna #3; toque mínimo 48 dp aún no aplicado a botones | EON 006, 012 |
| 005 Persistencia (ranuras, recuperación) | **Hecha en PC** (headless; sin probar en el Moto g54; sin interfaz de ranuras: es la 006). Rama `claude/origin001-e005`, PR #5 borrador, **no integrada**. Compilación interna #4 | EON 012 |
| 006 Navegación y menús | Pendiente | EON 006, 012 |
| 007 Audio | Pendiente | GENESIS 012/016 |
| 008 Narrativa y cinemáticas | Pendiente | EON 001-002 |
| 009 Escalas y transiciones | Pendiente | EON 001, 008, 012 |
| 010 Mundo celular | Pendiente (la simulación de EON 012 es el punto de partida) | EON 009-012 |
| 011 Célula y etapa | Pendiente | EON 007-010 |
| 012 Editor de criatura (añadida 13-dic, D-23) | Pendiente | 011 |
| 013 Integración y pruebas | Pendiente | todo |
| 014 Validación en dispositivos y cierre | Pendiente | todo |

| Compilación interna | Tras la entrada | Estado |
|---|---|---|
| DB #1 | 001 | Entregada |
| DB #2 | 003 | Prevista (línea base de rendimiento en el Moto g54) |
| DB #3 | 006 | Entregada como compilación interna #6 (`ecos_e006.zip`, PR #18 en borrador); probada solo en PC headless, pendiente de prueba del PO en teléfono |
| DB #4 | 008 | Prevista |
| DB #5 | 009 | Prevista |
| DB #6 | 011 | Prevista |
| DB #7 | 012 | Prevista (editor de criatura; añadida 13-dic) |
| DB #8 | 013 | Prevista (candidata a cierre) |

**Compilaciones internas vs DB (para no confundirlas):** `Version.COMPILACION` cuenta *todas* las compilaciones internas; «DB #n» son solo las entregas programadas de arriba.
| Compilación | Entrada | ¿Es DB programada? |
|---|---|---|
| #1 | 001 | Sí: DB #1 |
| #2 | 003 | Sí: DB #2 |
| #3 | 004 | No (interna) |
| #4 y #5 | 005 (#5 = con las correcciones de la revisión 005A) | No (interna) |
La DB #3 es la que sigue a la entrada 006 y llevará el número de compilación que corresponda en ese momento.

ORIGIN 001 solo se cierra al pasar la lista de verificación del apartado 5 de `ORIGIN_001.md`. Después empieza ORIGIN 002.

## Plantilla de entrega de cada compilación interna (DB)
Cada DB se entrega como **ZIP completo del proyecto Godot** con un archivo `LEEME_DB_N.md` y capturas. El archivo dice:
1. **Qué es:** nombre (p. ej. «ORIGIN 001 PROTOTYPE · Development Build #N»), rama y commit, fecha, entradas incluidas. No cierra la versión.
2. **Cómo abrirlo:** en Godot 4.7.2 (PC o editor de Android) y escena de arranque.
3. **Qué puedes probar ahora** (lista concreta) y **qué debes comprobar** (qué mirar, qué debería pasar).
4. **Qué NO está implementado todavía.**
5. **Qué se probó y dónde** (quién y en qué equipo; «solo PC headless» si es el caso) y **qué no se probó**.
6. **Problemas conocidos.**
7. **Cómo reportar** lo que veas (captura, consola, pasos).
Se informa siempre de lo que funciona, lo no probado y lo no hecho, sin marcar nada como probado sin evidencia.

