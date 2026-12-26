# Documento Colmena — Ecos del Cosmos

> **Estado:** versión inicial de coordinación y auditoría; no es todavía un inventario exhaustivo ni una declaración de que todo el contenido esté validado.
> **Fecha de corte:** 2026-12-23.
> **Propósito:** ser la semilla/centro de navegación de la enredadera documental del proyecto. Conecta documentos especializados, código, versiones, decisiones, investigaciones, ramas, PR, pruebas y tareas; no duplica sus contenidos.
>
 > **Protocolo operativo para todos los agentes:** [PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md](PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md). Define planificación viva, desarrollo y documentación simultáneos, autoridad del PO, reglas de ramas/PR, verificación, relevo y sincronización Trello.\n> **Plantilla de planificación:** [PLANTILLA_PLAN_TRABAJO.md](PLANTILLA_PLAN_TRABAJO.md), para definir objetivo, alcance, responsable, archivos, dependencias, pasos, pruebas, evidencia y relevo.

## 1. Principio de organización

El proyecto no tendrá un único documento gigantesco que copie todo. La Colmena mantiene un mapa de dónde está cada pieza, cuál es su autoridad, qué estado tiene y con qué otras piezas se relaciona.

Capas de trabajo:

1. **GitHub — fuente de verdad versionada:** documentos completos, código, datos, decisiones aceptadas, fuentes, pruebas, historial y propuestas mediante ramas/PR.
2. **Documento Colmena — índice y coordinación:** relaciones, autoridad, estado, dependencias, contradicciones y rutas de navegación.
3. **Trello — tablero operativo:** tareas, responsables, prioridades, dependencias y estado de flujo. No almacenar aquí el contenido completo de informes.
4. **Repositorios de referencia:** se consultan con límites claros; no se mezclan sus identidades ni se copian materiales sin derechos.

## 2. Repositorios y límites

| Repositorio | Función | Regla |
|---|---|---|
| [Ecos-del-Cosmos](https://github.com/SrMrLDavid/Ecos-del-Cosmos) | Proyecto principal: código, diseño, documentación, historial | Fuente de verdad del videojuego |
| [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos) | Archivo de referencia para estudiar Spore P1/P2 | Estudiar funciones y conceptos; no copiar ni redistribuir assets protegidos |
| [CISPPH](https://github.com/SrMrLDavid/CISPPH) | Proyecto independiente | Mantener completamente separado; no importar su historia, código o sistemas como contenido de Ecos |

**Inventario estructural consultado en esta auditoría (rama main):**
- Ecos del Cosmos: 273 entradas en el árbol recursivo (240 archivos, 33 carpetas).
- Archivo Spore main: 50.565 entradas (49.996 archivos, 569 carpetas). La rama `carga/referencias-spore-p1-p2` añade además `Spore Audio` (29.771 archivos); no está en main.
- CISPPH: 155 entradas (137 archivos, 18 carpetas).

Estos conteos describen árboles de Git consultados, no validan el contenido interno de cada archivo ni garantizan que cada recurso sea utilizable.

## 3. Autoridad documental y mapa de navegación

### 3.1 Documentos de referencia actuales en main

| Documento | Función / autoridad | Estado de lectura |
|---|---|---|
| [README.md](../README.md) | Entrada pública al repositorio | Leído; revisar coherencia con decisiones posteriores |
| [docs/ORIGIN_001.md](ORIGIN_001.md) | Contrato y alcance de ORIGIN 001 PROTOTYPE; define objetivo, entradas y criterios de cierre | Leído; autoridad para alcance de la versión |
| [docs/HOJA_DE_RUTA.md](HOJA_DE_RUTA.md) | Mapa de versiones ORIGIN 001+ y etapas posteriores | Leído; plan de alto nivel |
| [docs/REGISTRO_DE_VERSIONES.md](REGISTRO_DE_VERSIONES.md) | Semántica de generación, versión, entrada, build y criterios de fase | Leído; autoridad para nomenclatura y cierre |
| [docs/ARQUITECTURA.md](ARQUITECTURA.md) | Organización técnica y reglas de separación simulación/vista/datos | Leído; describe reconstrucción EON/ORIGIN de main |
| [docs/AUDITORIA.md](AUDITORIA.md) | Veredictos de sistemas heredados, pruebas y limitaciones conocidas | Leído; fechado 12-dic-2026 |
| [docs/DISENO_PROTOCELULA.md](DISENO_PROTOCELULA.md) | Experiencia, verbos, necesidades, alimentación, locomoción y diseño de etapa | Leído; requisitos contrastados con main |
| [docs/PROGRESO.md](PROGRESO.md) | Continuación de la bitácora EON, Entrada 012 (reconstrucción de cimientos) | Leído; completa la secuencia del progreso raíz |
| [PROGRESO.md](../PROGRESO.md) | Bitácora histórica EON, Entradas 001–011 | Leído íntegramente; no es el progreso ORIGIN actual |
| [docs/PLAN_MAESTRO.md](PLAN_MAESTRO.md) | Documento histórico/plan previo; comprobar migración de contenido | Leído; rotulado como sustituido por HOJA_DE_RUTA y ORIGIN_001 |
| [docs/ESTUDIO_REPOSITORIOS.md](ESTUDIO_REPOSITORIOS.md) | Evaluación de repositorios externos y reutilización | Leído; estudio histórico de 18 repositorios, licencias a revalidar |
| [docs/INVENTARIO_RECURSOS.md](INVENTARIO_RECURSOS.md) | Inventario y veredictos de recursos heredados | Leído; inventario histórico, contrastado con árbol y auditorías |
| [docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md](CALIDAD_VISUAL_Y_RENDIMIENTO.md) | Criterios visuales, presupuestos y degradación | Leído; presupuestos provisionales, no benchmark físico |
| [docs/DISENO_CONTINUIDAD_ESCALAS.md](DISENO_CONTINUIDAD_ESCALAS.md) | Continuidad causal y transición de escalas | Leído; contiene hallazgos 3/5 hábitats y atmósfera primordial |
| [docs/Registro_de_Desarrollo_001.md](Registro_de_Desarrollo_001.md) | Registro histórico complementario | Leído; histórico, no autoridad ORIGIN actual |
| [docs/CREDITOS.md](CREDITOS.md), [docs/ESTILO_Y_PORTABILIDAD.md](ESTILO_Y_PORTABILIDAD.md), [docs/NECESIDADES_CELULARES.md](NECESIDADES_CELULARES.md) | Procedencia, portabilidad y necesidades de diseño | Leídos; créditos incompletos, portabilidad sin benchmark, necesidades metabólicas parcialmente no implementadas |
| [docs/DISENO_Movimiento_Origen_y_Escala.md](DISENO_Movimiento_Origen_y_Escala.md), [docs/DISENO_Origen_Eco.md](DISENO_Origen_Eco.md), [docs/DISENO_Origen_Vida.md](DISENO_Origen_Vida.md) | Hipótesis de origen, locomoción y narrativa | Leídos; separar hipótesis científicas de ficción y propuesta narrativa |
| [docs/Ecos_del_Cosmos_concepto_completo.txt](Ecos_del_Cosmos_concepto_completo.txt) | Registro histórico consolidado de visión, sistemas, prototipos, Entradas 001–010 y principios | Leído por secciones/índice y contrastado; 683 líneas, aspiraciones y prototipos históricos, no autoridad ORIGIN actual |


### 3.2 Documentación recuperada en ramas y PR abiertos

| Fuente | Contenido | Autoridad/estado |
|---|---|---|
| `docs/IDEAS.md` en `docs/memoria-y-coordinacion` | I-001–I-020 | Histórico recuperado; no está en main |
| PR #1 / `docs/memoria-y-coordinacion` — fuentes documentales complementarias | `CONTENIDO_CIENTIFICO.md`, `CONTEXTO_MAESTRO.md`, `COORDINACION.md`, `DECISIONES.md`, `DISENO_EDITOR_CRIATURA.md`, `ESTADO.md`, `HISTORIA.md`, `00_INICIO.md`, `GUIA_CHATGPT.md`, `INVENTARIO_ARCHIVOS_ANTIGUOS.md`, `RECURSOS_EXTERNOS.md`, `TAREAS.md` (además de archivos comunes con main) | Fuentes históricas/decisionales no integradas; consultar auditoría §14.108 y conservar su procedencia |
| PR #14 / `chatgpt/005f-procedural-trazabilidad` | `docs/propuestas/005F-sistema-procedural-y-presupuesto-de-rendimiento.md` y `docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md` | Propuesta e informe históricos; no sustituyen decisiones posteriores |
| Cadena PR #29 → #30 → #32 → #33 | El árbol acumulado de la rama head de #33 contiene DECISIONES_DEL_PO.md, 9 propuestas y 4 informes; los diffs exclusivos son: #29 (1 informe), #30 (DECISIONES_DEL_PO + 3 propuestas + 1 informe), #32 (actualiza DECISIONES_DEL_PO + 4 propuestas + 1 informe), #33 (2 propuestas + 1 informe y cambios de coordinación/ideas/recursos/tareas) | Consultar §14.113; no atribuir a #33 archivos heredados de su base |

**Navegación directa a fuentes históricas fuera de main:**
- PR #1 — [00_INICIO](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/00_INICIO.md), [CONTENIDO_CIENTIFICO](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/CONTENIDO_CIENTIFICO.md), [CONTEXTO_MAESTRO](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/CONTEXTO_MAESTRO.md), [COORDINACION](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/COORDINACION.md), [DECISIONES](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/DECISIONES.md), [DISENO_EDITOR_CRIATURA](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/DISENO_EDITOR_CRIATURA.md), [ESTADO](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/ESTADO.md), [GUIA_CHATGPT](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/GUIA_CHATGPT.md), [HISTORIA](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/HISTORIA.md), [IDEAS](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/IDEAS.md), [INVENTARIO_ARCHIVOS_ANTIGUOS](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/INVENTARIO_ARCHIVOS_ANTIGUOS.md), [RECURSOS_EXTERNOS](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/RECURSOS_EXTERNOS.md), [TAREAS](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/TAREAS.md).
- PR #14 — [propuesta 005F](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/chatgpt/005f-procedural-trazabilidad/docs/propuestas/005F-sistema-procedural-y-presupuesto-de-rendimiento.md), [bitácora 005A–005F](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/chatgpt/005f-procedural-trazabilidad/docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md).
- Cadena documental — [PR #29](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/29), [PR #30](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/30), [PR #32](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/32), [PR #33](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/33); [DECISIONES_DEL_PO](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/chatgpt/spore-archive-analysis-20261217/docs/DECISIONES_DEL_PO.md), [propuestas acumuladas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/chatgpt/spore-archive-analysis-20261217/docs/propuestas), [informes acumulados](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/chatgpt/spore-archive-analysis-20261217/docs/reportes).
- Variantes de ideas — [I-001–I-020 en PR #1](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/docs/memoria-y-coordinacion/docs/IDEAS.md), [I-001–I-024 en PR #14](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/chatgpt/005f-procedural-trazabilidad/docs/IDEAS.md), [I-001–I-020 + I-025–I-028 en PR #33](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/chatgpt/spore-archive-analysis-20261217/docs/IDEAS.md). El archivo CONTENIDO_CIENTIFICO.md tiene el mismo SHA blob en PR #1/#14/#33.
- Árboles acumulados de la cadena — [documentos en PR #29](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/claude/auditoria-herencia-eon-20261216/docs), [documentos en PR #30](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/claude/e008-evaluacion-y-guion-v1/docs), [documentos en PR #32](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/chatgpt/revision-integral-pre-E010v2-20261217/docs), [documentos en PR #33](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/chatgpt/spore-archive-analysis-20261217/docs).
| PR #14 | I-001–I-024, trazabilidad y decisiones | Abierto/borrador; no integrado |
| PR #33 | I-001–I-020 + I-025–I-028, análisis Spore y protocolo clean-room | Abierto/borrador; omite I-021–I-024 por divergencia de base |
| PR #32 | Decisiones del PO 15–17 dic, R0–R6, E008, microbio, dirección sonora/artística | Abierto/documental; decisiones deben cruzarse con estado actual |
| PR #38 | Dirección artística, plan 010A/010B, estudios Spore, herramientas, matriz de fuentes | Abierto/borrador; propuestas no integradas |
| PR #42–#44 | Universo canónico, planetas vírgenes/catástrofes, evolución ramificada | Abiertos/borradores; especificaciones, no implementación |
| PR #45 | Etiqueta fotorreceptor/fototrofia y prueba escrita | Abierto/borrador; prueba no ejecutada |
| `docs/RECURSOS_EXTERNOS.md` en `chatgpt/spore-archive-analysis-20261217` | Evaluación de recursos y herramientas | Rama de investigación, no main |
| `docs/investigacion/*` en PR #38 | Estudios de audio/animación, herramientas, procedencia y reconstrucción original | Muestras y propuestas; no aprobación de recursos |
| `docs/ideas/I-029_...` y auditorías | Documento Colmena y auditoría actual | Rama PR #63, abierta/en borrador |

### 3.3 Documentación histórica y ramas

- `archivo/GENESIS/`: respaldos y documentos de la generación GENESIS; contiene registros, conceptos, ZIP de entregas y una instantánea de proyecto. No equivale al estado activo.
- `archivo/EON/`: piezas descartadas/archivadas de EON; conservar como historial recuperable, no reincorporar automáticamente.
- `docs/memoria-y-coordinacion`: rama histórica con `docs/IDEAS.md`, `COORDINACION.md` y materiales de coordinación que no deben suponerse presentes en main.
- `chatgpt/spore-archive-analysis-20261217`: rama de investigación de Spore; incluye el estudio de recursos externos y protocolo de reconstrucción original. No consolidada en main.
- Otras ramas `chatgpt/*`, `claude/*` y `backup/*`: revisar como propuestas, experimentos, respaldos o secuencias; nunca tratarlas como canon solo por existir.

## 4. Reglas de estado y autoridad

Cada elemento del índice debe usar una categoría explícita:

- **Vigente:** referencia aplicable al estado actual y confirmada.
- **Histórico:** conserva decisiones o sistemas de una generación anterior.
- **Pendiente:** requiere lectura, investigación, decisión o prueba.
- **En conflicto:** contradice otra fuente o no coincide con la implementación.
- **Recuperable:** está en una rama, PR, respaldo o archivo que puede rescatarse.
- **Obsoleto propuesto:** podría reemplazarse, pero no se elimina sin decisión del PO.
- **Sin verificar:** existe una afirmación, archivo, build o prueba que no se ha podido comprobar.

Jerarquía de autoridad:
1. Decisión explícita y fechada del Product Owner (PO), con procedencia.
2. Documento vigente aprobado por el PO y su historial de PR/commit.
3. Código/datos integrados en main, con pruebas correspondientes.
4. PR abierto: propuesta no integrada, incluso si CI pasa.
5. Ramas experimentales, documentos históricos y archivos: evidencia o material recuperable, no autoridad automática.
6. Resúmenes conversacionales: pistas de navegación que deben contrastarse con fuentes persistentes.

Una idea documentada no es una función implementada. Una PR abierta no es una entrega integrada. CI headless no sustituye inspección visual ni prueba en el hardware objetivo.

## 5. Estado de generaciones y versiones

- **GENESIS:** generación histórica, con registros 001–023 y recursos de varias etapas. No asumir que todo su contenido sigue vigente.
- **EON:** generación anterior; el registro indica entradas 001–012 y cierre de esa generación. Conservar su código/documentos como antecedente.
- **ORIGIN:** generación actual. `docs/REGISTRO_DE_VERSIONES.md` define PROTOTYPE → PRE-ALPHA → ALPHA → BETA → RC → RELEASE.
- **ORIGIN 001:** sigue marcado como PROTOTYPE/en curso y no debe declararse cerrado por terminar una entrada.
- La hoja de ruta asigna ORIGIN 002 al origen/formación del planeta y ORIGIN 003+ a la evolución unicelular y etapas siguientes. No adelantar contenido ni renumerar entradas sin aprobación.
- Las subentregas 010A.x son internas a la coordinación de ORIGIN 001; no crear una Entrada 010C por conveniencia.

## 6. Árbol de PR y ramas — primera reconstrucción

El inventario API paginado del 20-dic-2026 devuelve **97 ramas** (25 backup, 56 chatgpt, 12 claude, 2 docs, 1 eon-respaldo y main) y **62 PR** (61 abiertas, 1 cerrada/fusionada). La cifra anterior de 96 ramas/61 PR quedó desactualizada al incorporar el trabajo de Colmena. El árbol requiere una matriz completa de base, head, commits, archivos, merge y estado; los números no representan tareas independientes.

### PR que forman una secuencia reciente de ORIGIN 001
- #55 010A.3 reconciliada.
- #56 y #57 son dos líneas de 010A.4 sobre la misma base reconciliada de #55; #57 es la línea activa de reconciliación, #56 conserva una iteración alternativa. No integrar ambas por separado.
- #58 010A.5.1 reconciliada.
- #59 010A.5.2 reconciliada.
- #60 010A.6 reconciliada.
- #61 010A.6.1 audio reconciliada.
- #62 010A.6.2 revisión renderizada/cinemática; abierta en borrador al consultarla, hija de #61 según metadatos de PR.
- #53/#54 y #48–#52 son líneas previas/alternativas; requieren clasificación como supersedidas, experimentales o referencia. No cerrar ni fusionar automáticamente.

### PR documentales y de investigación destacados
- #14 — 005F procedural y trazabilidad; borrador abierto, no integrado. Añade I-021–I-024.
- #33 — análisis de archivo Spore P1/P2 y protocolo de reconstrucción original; borrador abierto, no integrado. Añade I-025–I-028 y R-25/R-26/R-27.
- #38 — investigación de fuentes, herramientas, dirección artística y plan 010A → 010B.
- #42 — universo canónico compartido.
- #43 — planetas vírgenes, catástrofes y renovación ecológica.
- #44 — evolución ramificada y prioridades del bucle jugable.
- #1 — documentación de memoria y coordinación.
- #63 — Documento Colmena; borrador abierto, base main, rama docs/documento-colmena-auditoria-20261220. Último HEAD debe consultarse en GitHub; sin checks publicados al corte.
  
La matriz completa de PR debe registrar para cada uno: número, título, estado, draft, base, head, commits, archivos cambiados, PR padre/hijo, duplicidad, evidencia CI, artefactos, aprobación del PO y recomendación (conservar, reconciliar, cerrar por supersesión o mantener pendiente). No ejecutar cierres ni fusiones como parte de la auditoría.

## 7. Ideas con IDs persistentes

`docs/IDEAS.md` existe en `docs/memoria-y-coordinacion`, no en main. La comparación exacta de filas I-001–I-020 y la cobertura I-021–I-029 se documenta en §14.109.
- I-001–I-020: filas idénticas entre PR #1, #14 y #33. I-010 conserva una frase histórica desactualizada: PR #6 demostró escritura documental controlada en una sesión; no valida escritura de código ni permisos generales. I-019 es un concepto aprobado por D-23, refinado el 16-dic como libertad guiada por historia/herencia; no está implementado ni tiene contrato final de interacción.
- PR #14 añade I-021–I-024 (catástrofes multiescala, fenómenos cosmológicos, civilizaciones no humanoides, trazabilidad).
- PR #33 añade I-025–I-028 (editor por rasgos/conectores, apéndices por curvas, recetas originales de efectos, catálogo visual), pero su copia de `IDEAS.md` omite I-021–I-024 porque parte de otra base.
- I-029 — Ventana viva al universo — está registrada en `docs/ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md` en la rama de Colmena.
- PR #14 y #33 siguen abiertos/no integrados. Crear, si el PO lo autoriza, un índice derivado de I-001–I-029 con variantes, procedencia, estado y enlaces; no sustituir ni aplanar las fuentes originales ni convertir propuestas en decisiones.

## 8. Referencias Spore: protocolo de aprovechamiento original

El repositorio de archivo contiene un árbol de 50.565 entradas. Los estudios documentales son muestras y categorías de análisis, no inspección funcional exhaustiva de cada recurso.

Proceso requerido:
1. Inventariar por lotes y registrar ruta, formato, función aparente, relaciones y riesgo de derechos.
2. Analizar el problema de diseño que resuelve el recurso, sin trasladar sus assets o código.
3. Redactar una especificación propia para Ecos del Cosmos.
4. Diseñar e implementar geometría, datos, animaciones, UI, sonidos y efectos originales.
5. Revisar originalidad, licencia y procedencia.
6. Probar rendimiento, accesibilidad e integración en Godot.
7. Registrar evidencia, responsable, commit/PR y decisión del PO.

Áreas de estudio: anatomía modular/conectores, capacidades y contrapartidas biológicas, locomoción/animación, materiales/piel, efectos/LOD, editores/catálogos/controles e interfaz. No copiar ni modificar cosméticamente activos protegidos. No subir ZIP ni activos protegidos al repositorio público.

## 9. Tablero Trello — contrato operativo

Tablero: [Ecos del Cosmos](https://trello.com/b/roFfrwMo/ecos-del-cosmos).

Listas de flujo:
1. Bandeja de entrada
2. Por investigar
3. Por decidir
4. Planificado
5. En progreso
6. En revisión
7. Terminado
8. Archivado

Cada tarjeta debe contener:
- ID estable (por ejemplo `DOC-COLMENA-001`, `R-028`, `I-019`, `OR1-010A-6.2`).
- Objetivo y motivo.
- Responsable y prioridad.
- Estado y tipo de trabajo.
- Dependencias y bloqueos.
- Enlaces a documento(s), archivo(s), issue/PR, rama y commit de GitHub.
- Criterios de aceptación y pruebas requeridas.
- Evidencia y decisión del PO cuando corresponda.

Trello muestra trabajo y estado; GitHub conserva el contenido y la trazabilidad completa. Mover a **Terminado** solo cuando se cumplan los criterios y pruebas y exista la aprobación requerida. No usar etiquetas genéricas de plantilla como única fuente de estado.

**Fotografía histórica al 20-dic-2026:** 51 tarjetas abiertas: Bandeja 1; Por investigar 40; Por decidir 7; En progreso 2; En revisión 1; Planificado 0; Terminado 0; Archivado 0. Este corte quedó supersedido por la consulta viva §14.53 (21-dic) y el refresco §14.108: 66 tarjetas totales, 56 activas y 10 archivadas. OPS-001 sigue en progreso; no archivar ni borrar tarjetas durante la auditoría.

## 10. Registro de contradicciones y riesgos detectados

| ID | Hallazgo | Estado | Acción de auditoría |
|---|---|---|---|
| C-001 | `PROGRESO.md` raíz (EON 001–011) y `docs/PROGRESO.md` (EON 012) se habían interpretado erróneamente como dos líneas distintas | Corregido | Mantener ambos como una secuencia histórica EON, con enlace cruzado; ORIGIN se registra en `REGISTRO_DE_VERSIONES.md`, PR y reportes ORIGIN |
| C-002 | `docs/IDEAS.md` está en rama histórica, no se confirmó en main | Confirmado | Reconciliar ubicación sin perder historial |
| C-003 | `PLAN_MAESTRO.md` aparece en main y la hoja de ruta/ORIGIN también | Confirmado | Comparar qué contenido fue migrado y qué falta |
| C-004 | Múltiples PR 010A.x comparten bases y hay ramas alternativas | Confirmado | Construir grafo padre/hijo y matriz de supersesión |
| C-005 | Documentación de Spore está en rama de estudio, no consolidada en main | Confirmado | Mantener como investigación hasta revisión |
| C-006 | `docs/AUDITORIA.md` declara explícitamente pruebas no realizadas en Moto g54 y audio no escuchado | Confirmado | No convertir CI/llmppipe en validación física |
| C-007 | PR #62 y su secuencia son propuestas abiertas; no aceptación del PO | Confirmado al consultar | Registrar prueba del PO como puerta de aceptación |
| C-008 | README y documentos de visión podrían no expresar la misma decisión de representación 3D | Pendiente | Comparar historial y decisiones antes de etiquetar conflicto |

## 11. Pendientes priorizados de auditoría

1. **A-001 — Inventario de documentos:** leer íntegramente los documentos clave de main y las ramas históricas relevantes; registrar SHA, fecha, autoridad y relaciones.
2. **A-002 — Reconciliación documental:** comparar `PLAN_MAESTRO`, `HOJA_DE_RUTA`, `ORIGIN_001`, ambos progresos, ideas y decisiones.
3. **A-003 — Grafo de PR:** inventario estructural de 62 PR y 97 ramas; revisar semánticamente cadenas, experimentos, respaldos, duplicados y material recuperable. El censo no equivale a revisar cada diff, comentario, review, CI y artefacto.
4. **A-004 — Código y datos:** inventariar árbol `juego/`, módulos, escenas, catálogos, pruebas y recursos; enlazar sistemas a documentos y entradas.
5. **A-005 — Spore P1/P2:** estudiar por categorías y lotes; revisar los estudios ya existentes y ampliar cobertura sin extraer ni distribuir assets protegidos.
6. **A-006 — Trello:** sustituir tarjetas de plantilla por tareas reales trazables; añadir dependencias, etiquetas y enlaces; conservar ejemplos históricos en Archivado.
7. **A-007 — Mapa visual:** crear diagramas editables de arquitectura documental, versiones y dependencias cuando estén respaldados por evidencia.
8. **A-008 — Validación:** separar pruebas automatizadas, inspección renderizada, prueba física en PC, prueba Moto g54 y revisión auditiva.
9. **A-009 — Actualización Colmena:** incorporar hallazgos con fecha, fuente y nivel de confianza; no borrar ni declarar obsoleto sin decisión.

## 12. Política de cambios

- Esta Colmena se propone en una rama y PR; no modifica `main`.
- No fusionar PR ni cerrar ramas/issues sin autorización expresa.
- No eliminar documentos o recursos durante la auditoría.
- No modificar código de juego como parte de esta tarea documental.
- Toda corrección de contenido debe indicar fuente, motivo, alcance y qué documento anterior conserva el historial.
- Si dos fuentes discrepan, registrar ambas y elevar la decisión; no elegir silenciosamente.

## 13. Próxima actualización

La versión 1.0 de esta Colmena será considerada completa solo cuando A-001 a A-009 hayan sido revisadas o cada pendiente tenga alcance, evidencia y razón de aplazamiento. Esta versión inicial sirve para navegar y coordinar el trabajo, no certifica que todos los repositorios estén completamente auditados.


---

## 14. Actualización de auditoría — 2026-12-20 (segunda pasada)

Esta sección amplía y corrige la primera lectura. La Colmena se mantiene como índice acumulativo: no reemplaza los informes originales ni convierte PR abiertos en canon.

### 14.1 Autoridad y alcance de ORIGIN: precisión del registro de versiones

La lectura completa de `docs/REGISTRO_DE_VERSIONES.md` (blob `e2ef7a3cd3857a814851609576f83ac64c015d9c`) establece:

- Una **generación** es una ronda con arquitectura propia (GENESIS, EON, ORIGIN).
- Una **versión** (ORIGIN 001, 002…) solo se termina cuando todas sus entradas están implementadas, integradas, probadas y documentadas y existe una compilación entregable.
- Una **entrada** no se cierra solo porque exista código: requiere implementación, prueba automática, integración en el flujo, documentación y nota de entorno real (PC/Moto g54) y límites.
- La fase actual documentada es **PROTOTYPE**.
- PRE-ALPHA exige una partida jugable desde Nueva partida hasta el final de la segunda etapa, guardado/carga, menús y transiciones estables en PC y teléfono, núcleo estable, rendimiento medido y ningún sistema principal provisional sin plan.
- GENESIS se conserva hasta Entrada 023; el documento indica que 024–025 no están en el respaldo disponible.
- EON 001–012 figura cerrado, con diferencias de validación física entre entradas.
- ORIGIN 001 continúa en curso; el registro oficial enumera las entradas 001–013. Las 010A.x son subdivisiones internas, no nuevas entradas oficiales.

**Corrección importante de auditoría:** el primer inventario describió el progreso como parcialmente leído, pero la revisión ampliada confirma que el registro de versiones y `PROGRESO.md` contienen veredictos de prueba muy detallados. Deben leerse en conjunto, no resumirse como un único estado global.

### 14.2 Progreso ORIGIN y evidencia de 010A

Los PR #55–#62 contienen una cadena reconciliada y evidencias posteriores a la auditoría fechada 12-dic. No se debe repetir que toda la parte visual/audio está sin validar; hay pruebas internas nuevas. Tampoco se debe confundir CI renderizada con validación física.

**Cadena de linaje documentada por PR #61:**

`#39 (1bf2c365) → #46 (b7025bd7) → #55 (05a7b42b) → #57 (481944fa) → #58 (00df0ef2) → #59 (d2555922) → #60 (9cbc9f81) → #61`.

- #56 fue una línea inicial de 010A.4 basada en #55; #57 es la reconciliación activa sobre la cadena actual. #48 es una línea histórica previa y #56 conserva otra iteración. No se integran en paralelo.
- #58: transferencia de cámara/semilla y fases de apertura (010A.5.1).
- #59: primera división/microcinemática (010A.5.2).
- #60: entrada multiplataforma, detección de entrada y UI adaptable (010A.6).
- #61: audio y mezcla fija, hijo de #60.
- #62: revisión renderizada de apertura/primera división y paquete de revisión de 010A, hijo exacto de #61.

**Evidencia registrada por #61 y por versiones anteriores de #62:**
- CI #50570018140 sobre el HEAD histórico de #61: éxito global; importación, pruebas dirigidas, 34 comprobaciones de detección de entrada, batería funcional/UI, diagnósticos de recursos y audio estricto con cero fallos/código de salida 0.
- Revisión renderizada #50570018124: seis capturas 1280×720; menú, opciones, protocélula, pausa y controles táctiles simulados.
- En un HEAD anterior de #62, CI #50575463888 y revisión renderizada #50575463857 completaron con éxito; artefacto 17344812958 incluía menú, opciones, protocélula, pausa, carga/dioramas, 13 fases de apertura y cuatro capturas de primera división.
- En un HEAD anterior de #62, empaquetado #50576833973 tuvo éxito sobre SHA `b42f17f1a99c7ad09fe4d69debfd1bc54e649a43`; artefacto 17345772513 contenía ZIP fuente de 273 archivos, manifiesto y SHA-256 `4be88b2d6fef484e9f55de60f8d31541224cb641460e475d21bddad9ce8b2257`.
- **Corrección al corte actual (20-dic):** el HEAD actual de #62 es `3833f25f2619e2467560fdba80bf8ec293d66744`. Su check de paquete #50663620548 falla en `prueba_cinematica_fases.gd` por asignación inválida de `radial_segments` en `TorusMesh` (`cinematica_inicio.gd:251`) y por aserción orbital. El workflow se detiene antes de ejecutar los dos tests posteriores. Por tanto, el ZIP del HEAD anterior no valida el HEAD actual; debe reconstruirse después de corregirlo.

**Límites que siguen vigentes:**
- Los éxitos anteriores son de HEADs históricos, no del HEAD actual de #62.
- No es build ejecutable Windows/Android; no se verificó un export preset.
- No hay prueba física en Windows, PC Radeon antiguo ni Moto g54.
- No hay prueba física de mando ni tacto real; el toque visual se simuló.
- No hay escucha auditiva real de ambientes, efectos ni espacialización.
- La revisión visual es un render virtual Linux/Xvfb/Mesa; no garantiza equivalencia en los dispositivos objetivo.
- Avisos ObjectDB/RID en pruebas antiguas quedan como deuda independiente.

Enlaces de evidencia:
- [PR #61 — audio integrado](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/61)
- [PR #62 — revisión renderizada y paquete fuente](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/62)
- [CI headless #50575463888 (HEAD anterior)](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50575463888)
- [CI render #50575463857 (HEAD anterior)](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50575463857)
- [Paquete #50576833973 (HEAD anterior)](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50576833973)
- [CI paquete #50663620548 (HEAD actual, fallido)](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50663620548)

### 14.3 Ideas I-001–I-028: procedencia corregida

La rama `docs/memoria-y-coordinacion` contiene un `docs/IDEAS.md` con I-001–I-020. El diff completo de PR #14 confirma I-021–I-024:

- **I-021:** catástrofes naturales multiescala (terremotos, lluvias de meteoros/impactos, ciclones, tsunamis y fenómenos geológicos, atmosféricos y oceánicos), representadas según lo que la criatura puede percibir en su etapa. Dirección futura aceptada, no implementada ni asignada a entrada.
- **I-022:** fenómenos estelares, galácticos y cosmológicos en etapas futuras de exploración espacial. Visión futura aceptada, sin etapa/mecánica definida.
- **I-023:** especies inteligentes/sapientes capaces de formar grupos, fabricar objetos, construir refugios, desarrollar tecnología/naves y explorar el espacio; no necesariamente humanoides ni con anatomía terrestre. Visión de largo plazo; progresión pendiente.
- **I-024:** trazabilidad en GitHub de ideas, investigación, búsquedas, cambios, pruebas y decisiones con procedencia, fuente, responsable, estado y enlaces. Directriz aprobada; procedimiento iniciado.

PR #33 confirma:
- **I-025:** editor anatómico basado en rasgos y conectores.
- **I-026:** generador de apéndices paramétricos mediante curvas/perfiles.
- **I-027:** recetas originales de efectos.
- **I-028:** catálogo visual de descubrimientos y recursos.

I-025–I-028 son propuestas, no decisiones de implementación ni sistemas existentes. R-25/R-26/R-27 describen el análisis por lotes, briefs originales y revisión de licencias/procedencia; T-ARCH-01 permanece bloqueada hasta turno expreso de código del PO. Esta restricción de coordinación debe prevalecer sobre cualquier interpretación del contenido técnico de los PR.

### 14.4 PR de diseño y decisiones importantes posteriores

Se inspeccionaron los metadatos, descripciones y diffs de #38, #42, #43 y #44. Todos permanecen como PR abiertos en borrador; su documentación no está en main y no equivale a integración. Sin embargo, sus cuerpos registran aclaraciones del PO y hallazgos de auditoría estática que deben permanecer visibles en Colmena.

**PR #38 — investigación y dirección artística**
- Consolida investigación, fuentes, herramientas, protocolos de aprovechamiento, dirección artística y plan 010A → 010B.
- La dirección artística descrita como aprobada por el PO es materialidad artesanal/stop-motion, semi-realista estilizada/cartoon: plastilina, arcilla, papel/cartón, madera, tela, vidrio artesanal y materiales biológicos.
- Historia, menús y cinemáticas actuales no se consideran definitivos.
- Mantener como fuente de investigación no integrada, pendiente de reconciliar con documentos actuales.

**PR #42 — universo canónico compartido**
- Aclaración del PO del 18-dic: existe un único universo compartido; los jugadores no generan un universo, galaxia, sistema ni planeta diferente por partida.
- Cada partida selecciona una ubicación de inicio dentro de ese universo; IDs estables y la historia planetaria no se vuelven a sortear por jugador.
- Distinguir semilla maestra del universo y selección de punto de inicio.
- Estado: especificación documental en PR abierto; no implementa servidores, red, persistencia online ni crossplay.
- Requiere reconciliar `docs/DISENO_CONTINUIDAD_ESCALAS.md`, que en main describe una galaxia fija, con la aclaración posterior del PO sobre múltiples galaxias dentro del universo canónico.

**PR #43 — planetas vírgenes, nacimiento y catástrofes**
- Regla del PO: partida nueva comienza en planeta biológicamente virgen, sin vida previa en ninguna región; excepción futura: nacer como descendiente real de una criatura de un amigo en planeta habitado.
- Incluye estados de elegibilidad, reserva de planetas, jerarquía de catástrofes y simulación ecológica por proximidad/LOD.
- Auditoría estática detectó que el selector actual pasa galaxia 0; el filtro de inicio exige atmósfera N₂/O₂ (incompatible con atmósfera primordial); solo acepta planetas rocosos/oceánicos y excluye rutas de hábitats bajo hielo/gotas; la etapa de estrella se sortea independiente de masa/edad.
- Estos son hallazgos estáticos del alcance descrito, no una auditoría exhaustiva de todos los consumidores ni prueba ejecutada.
- No implementa catástrofes, multijugador, LOD ecológico ni red.

**PR #44 — evolución ramificada**
- Principio confirmado por el PO: la evolución de cada planeta tiene historia propia y no debe conducir obligatoriamente a primates, humanos o formas humanoides.
- Evolución ramificada debe incluir variación heredable, reproducción, selección, deriva, contingencia, simbiosis, aislamiento, migración y extinción.
- Auditoría estática del prototipo identificado en el PR encontró: tres contadores convertidos en ADN/puntos de compra; ausencia de reserva energética metabólica general; movimiento activo sin flagelo/cilios; etiqueta de fotorreceptor que indica mixotrofia sin producción de energía por luz; espinas antes de amenazas ecológicas; hijas visuales sin autonomía ni variación heredable efectiva; lisis reinicia el organismo; estrés ambiental agregado; panel final sugiere una ruta lineal bacteria → célula compleja.
- El documento divide prioridades P0/P1/P2/P3. No ejecutó Godot ni midió hardware; no autoriza implementación automática. Debe coordinarse con la entrega E010 v2/E011 y con la autorización del PO.

### 14.5 Spore P1/P2: qué está realmente verificado

El índice maestro de Spore consultado en la rama de estudio (commit `654c775177044faa5a523bb6a4bef4caeb1b66f2`) confirma:
- P1: 15.413 archivos regulares; 1.094.948.714 bytes descomprimidos.
- P2: 34.581 archivos regulares; 742.233.044 bytes descomprimidos.
- Total: 49.994 archivos; 1.837.181.758 bytes descomprimidos.
- Los ZIP no se guardaron como contenedores en el repositorio; se subió contenido extraído.
- El repositorio registra 21.366 objetos LFS transferidos (~1,7 GB); la validación del proveedor fue por muestra aleatoria de 10.000 objetos, no inspección individual de cada recurso.
- El árbol contiene 50.565 entradas incluyendo directorios y blobs raíz.
- Familias destacadas: animaciones, efectos, editor rigblock, criaturas, pintura de piel, modelos LOD, UI y shaders.

Estudio 001 inspeccionó una muestra de archivos de texto:
- Clips de animación y eventos de sonido/VFX; unidades temporales no confirmadas.
- Datos gait con parámetros de paso, amplitud y orientación; interpretación de unidades pendiente.
- Metadatos de piezas que conectan función/capacidad, complejidad, simetría, malla, escala, huesos y mapas.
- Plantillas de editor con conectores bola/socket, colisión, LOD, paleta, miniatura, orientación y feedback.
- Efectos con parámetros, contexto, distancia y LOD.
- Localización del navegador de recursos; no es evidencia del layout visual completo.
- No se decodificaron binarios .rw4/.gmsh/.dds/.spui ni se renderizaron modelos/texturas.

**Arquitectura propia sugerida, no copiada:** rasgo biológico separado de geometría, rig, animación, material y UI; conectores anatómicos tipados; locomoción contextual; animación por eventos; efectos con presupuestos y LOD; catálogo de rasgos con compatibilidad/coste biológico. Relacionar con I-019 e I-025–I-028.

Enlaces:
- [Índice maestro Spore](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/blob/study/01-inventario-y-analisis-inicial/INDICE_MAESTRO.md)
- [Estudio 001](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/blob/study/01-inventario-y-analisis-inicial/estudios/2026-12-18_ESTUDIO_001_primera_lectura.md)
- [PR #33 — análisis y protocolo de reconstrucción original](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/33)

### 14.6 Correcciones a la primera versión de la Colmena

1. **No describir la cadena #55 → #57 como si #56 no existiera.** #56 es la primera línea de 010A.4; #57 es la reconciliación que continúa la cadena activa. #48 es una línea anterior. Registrar los linajes por separado.
2. **No declarar que 010A carece de evidencia visual/audio reciente.** #61/#62 tienen CI, capturas y artefactos; los límites son las pruebas físicas y la escucha real, además de la aceptación del PO.
3. **No usar el estado de `docs/AUDITORIA.md` de 12-dic como el último estado de pruebas.** Actualizar su veredicto con los PR posteriores sin borrar el histórico.
4. **No tratar PR #42–#44 como canon integrado.** Sus decisiones y hallazgos tienen procedencia PO, pero las especificaciones siguen abiertas y no integradas.
5. **No presentar la inspección de Spore como exhaustiva.** El estudio cubre muestras y estructuras de carpetas; faltan binarios, renderizado y análisis temático por lotes.
6. **No mezclar el registro GENESIS/EON con el progreso ORIGIN.** Cada generación conserva su archivo y su función documental.

### 14.7 Nuevas tareas de auditoría derivadas

| ID | Tarea | Dependencia | Estado |
|---|---|---|---|
| AUD-010 | Reconciliar continuidad de escalas con universo canónico compartido (PR #42) | Aclaración PO 18-dic | Pendiente |
| AUD-011 | Convertir hallazgos estáticos de PR #43 en matriz de verificación de código y requisitos | #42/#43 | Pendiente |
| AUD-012 | Reconciliar auditoría evolutiva de #44 con E010 v2/E011 y la autorización vigente | PO/Claude | Pendiente; no implementar aún |
| AUD-013 | Añadir evidencias de #61/#62 al mapa de verificación 010A | #61/#62 | Documentado aquí; falta reconciliar documentos de progreso |
| AUD-014 | Estudio temático por lotes de animación, anatomía, efectos, piel y UI de Spore | Estudio 001 | En curso documental |
| AUD-015 | Verificar físicamente ZIP de revisión, Windows, PC antiguo, Moto g54, mando/tacto y audio | Entrega PO | Pendiente del PO |
| AUD-016 | Reconciliar PR #38 con inventario actual de herramientas/licencias y dirección artística | #38 | Pendiente |

### 14.8 Próximo bloque de trabajo

1. Completar la matriz de los PR #1–#63 y paginar las ramas restantes, registrando relaciones y no solo títulos.
2. Leer el resto de `PROGRESO.md` por entradas y reconciliar cada estado con commits/PR y evidencias.
3. Revisar archivos de `juego/` para relacionar cada módulo con la entrada oficial, pruebas y PR que lo introdujo; no modificar código.
4. Leer el contenido completo de las ramas `chatgpt/*` de investigación, en especial #38 y documentos 010A/010B.
5. Completar Trello con las tareas reales, dependencias y enlaces a PR/archivos; no marcar tareas como terminadas sin aceptación.
6. Mantener 010B bloqueada y no iniciar cambios de código hasta una autorización expresa posterior del PO.


### 14.9 Inventario paginado completo de ramas y PR (corte 20-dic-2026)

La consulta paginada del endpoint de ramas devuelve 97 ramas:
- 25 `backup/*`: respaldos previos a cambios o reconciliaciones. Conservar.
- 56 `chatgpt/*`: investigación, documentación, prototipos y líneas ORIGIN 010A.
- 12 `claude/*`: entradas y entregas de Claude, más revisión independiente.
- 2 `docs/*`: memoria/coordinación y Documento Colmena.
- 1 `eon-respaldo`: respaldo de la generación EON.
- `main`: rama principal.

El endpoint de PR devuelve 62 PR en total: 61 abiertas y una cerrada/fusionada (#47). No significa que las 61 abiertas sean activas ni que todas deban integrarse; hay borradores históricos, líneas alternativas, propuestas documentales y cadenas de implementación.

**Precisión sobre PR #47:** GitHub la registra cerrada/fusionada el 20-dic-2026 con merge commit `90ebccd40dfafca30927f944264dc34651c87729`, pero su base era la rama `chatgpt/ORIGIN001-010A2-componentes-ui-artesanal-20261218`, no `main`. Por tanto, el merge no equivale a integración en main ni a aceptación de 010A. La cadena reconciliada actual parte de #46 y continúa por #55/#57; #47 se conserva como evento histórico de una línea antigua.

**PR #63:** abierto/en borrador, base `main`, rama `docs/documento-colmena-auditoria-20261220`. Contiene Colmena, inventarios, auditorías estáticas, matriz ORIGIN, verificación de CI/linaje e I-029. Solo documentación; no modifica código del juego. El SHA y los recuentos vivos se consultan en GitHub porque esta rama documental sigue recibiendo actualizaciones; no fijar un HEAD obsoleto dentro del propio índice. GitHub lo marca mergeable/clean, pero no tiene status checks ni check-runs publicados; esto no equivale a CI aprobado.

El inventario completo de nombres de ramas y metadatos básicos de las 62 PR se ha generado en [docs/auditorias/INVENTARIO_RAMAS_Y_PR_2026-12-20.md](auditorias/INVENTARIO_RAMAS_Y_PR_2026-12-20.md), en esta misma rama de trabajo. Incluye las 97 ramas, familias, PR, base/head, commits, archivos y fecha de actualización. La revisión individual de diffs, comentarios, aprobaciones, CI y artefactos sigue pendiente en AUD-017.


### 14.10 Lectura completa de documentos base: veredictos y contradicciones

Se han leído íntegramente en `main` los siguientes documentos y se contrastaron con los PR recientes:

| Documento | SHA consultado | Veredicto documental |
|---|---|---|
| `docs/PLAN_MAESTRO.md` | `9fda2fe8717c57c724a351b43129e0bc6881b9e8` | Explícitamente sustituido por HOJA_DE_RUTA y ORIGIN_001; conservar como historia EON/H1–H10, no usar como plan activo |
| `docs/ESTUDIO_REPOSITORIOS.md` | `e0e59773bedc16f5c7d40342893cfba7b5df5489` | Estudio de 18 repositorios; licencia y Compatibility; el propio documento dice que aún no se copió código de terceros |
| `docs/INVENTARIO_RECURSOS.md` | `eeb391514d8d55fa0b1774ecefb7539be2ff7155` | Inventario GENESIS/EON; distingue conservar/adaptar/reescribir/archivar; no equivale a integración actual |
| `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` | `0cc1c81a98fc81abc9206f97caec2dbdc5f4ba5c` | Presupuestos explícitamente provisionales; compatibilidad citada desde Godot 4.5 y pendiente de validar en 4.7.2/Moto g54 |
| `docs/DISENO_CONTINUIDAD_ESCALAS.md` | `36ef3cd77f2d8a2927d75a9d5eea4b5b86a46a20` | Cadena semilla→galaxia fija→sistema→planeta→sitio→hábitat; contradice parcialmente la aclaración posterior del universo canónico de #42 |
| `docs/DISENO_PROTOCELULA.md` | `7ad9de9d0f606fe0acdcf54488c84fb901e88c55` | Especificación funcional detallada, incluye muchos sistemas aún no implementados; no usarla como prueba de que existen |
| `docs/AUDITORIA.md` | `9311fa49eb0ee7b5627f7261263a0174ddc18d49` | Auditoría histórica del 12-dic, anterior a la cadena 010A. No es el estado de pruebas más reciente |
| `docs/ORIGIN_001.md` | `538a848e30617d98c629f307d192ad1240c6ae7b` | Contrato vigente de ORIGIN 001 y sus 13 entradas/criterios; debe contrastarse con los PR de subentregas |
| `docs/ARQUITECTURA.md` | `b28e99e54c200e423b2a3bf55a73f850b9dde715` | Arquitectura de reconstrucción EON Entrada 012; no confundir con todos los cambios ORIGIN posteriores |

#### Corrección C-001: secuencia EON de progreso

La lectura íntegra de ambos archivos y de `REGISTRO_DE_VERSIONES.md` permite corregir el error inicial:
- `PROGRESO.md` raíz contiene las Entradas EON 001–011.
- `docs/PROGRESO.md` continúa con EON Entrada 012 (reconstrucción de cimientos).
- `REGISTRO_DE_VERSIONES.md` identifica EON 001–012 como generación cerrada y ORIGIN como generación actual.
Por tanto, no son dos líneas de progreso paralelas ni una prueba de dos ramas de desarrollo. Son partes consecutivas del historial EON. No reescribirlas ni renumerarlas.

#### C-009: continuidad de escalas vs universo canónico compartido

- El diseño de continuidad en main afirma que la galaxia es fija y la semilla de partida genera/selecciona sistemas y planetas.
- La aclaración del PO registrada en PR #42 dice que existe un único universo compartido con múltiples galaxias, sistemas y planetas estables; cada partida elige una ubicación dentro de ese universo.
- La interpretación antigua debe actualizarse, pero el PR #42 sigue abierto/en borrador. La decisión del PO es la autoridad; el PR es el vehículo documental pendiente de integración. No alterar main sin autorización.
- Hay que definir cómo se selecciona un punto de inicio sin regenerar el universo, cómo se mantiene historia geológica/prebiótica fija por planeta y cómo se reserva un planeta virgen para evitar dos orígenes incompatibles.

#### C-010: estado de recursos externos

- `ESTUDIO_REPOSITORIOS.md` usa términos como «base para el planeta con LOD» y «partimos de Hoimar + GODS»; `ARQUITECTURA.md` aclara que en EON 012 solo se adoptó la jerarquía de escalas de GODS como diseño y no se copió código.
- `INVENTARIO_RECURSOS.md` dice que ningún código de terceros fue copiado.
- Interpretación segura: esos repositorios son referencias/candidatos; no afirmar que Hoimar/GODS ya están incorporados ni que el código esté aprobado. Antes de cualquier reutilización se exige licencia, revisión de dependencias, portabilidad, coste móvil y atribución.

#### C-011: presupuestos y renderer

- Los límites de 150.000 triángulos visibles en teléfono, 400.000 en PC, draw calls, luces y partículas son objetivos provisionales, no mediciones actuales.
- La tabla de Compatibility cita documentación Godot 4.5; el proyecto usa Godot 4.7.2. Deben revalidarse funciones, diferencias de versión y GPU objetivo antes de convertirlos en contrato técnico definitivo.
- El requisito de prueba en Moto g54 sigue vigente; las CI Linux y capturas renderizadas no lo sustituyen.

#### C-012: especificación de protocélula vs estado real

- `DISENO_PROTOCELULA.md` describe energía metabólica, cuatro fuentes/modos de nutrición, cinco mecanismos de locomoción, estreses separados, hijas con comportamiento, herencia, selección, lisis/linaje, cinco hábitats con mecánicas propias y sintonía del Eco.
- El documento distingue explícitamente lo que existe y lo que falta, pero sus tablas detalladas pueden confundirse con funciones implementadas si se extraen sin contexto.
- PR #44 añade una auditoría estática más reciente que detecta brechas entre diseño y código (reserva energética, flagelo/cilios, fototrofia real, autonomía/variación de hijas, muerte/linaje y estrés). Mantener ambas fuentes enlazadas: diseño deseado + auditoría del estado observado.

#### C-013: dirección artística y narrativa

- PR #38 contiene `DIRECCION_ARTISTICA_Y_EXPERIENCIA.md`, cuya dirección artesanal/stop-motion está marcada como aprobada por el PO como norte creativo; la implementación y la historia definitiva siguen pendientes.
- La misma dirección indica que el guion actual y «Escucha» no son canon; presentar varias propuestas narrativas sustancialmente distintas y esperar elección expresa del PO antes de fijar historia/cinemáticas finales.
- La dirección sonora general está en desarrollo; el criterio negativo del PO contra pitidos/blips genéricos repetitivos sí está aprobado. La calidad auditiva no queda certificada por CI.

#### C-014: plan maestro y ruta vigente

`PLAN_MAESTRO.md` queda como antecedente EON y está rotulado como sustituido. La autoridad de alcance actual está en `ORIGIN_001.md`, `HOJA_DE_RUTA.md` y `REGISTRO_DE_VERSIONES.md`. Si se recupera una idea histórica del plan maestro, se crea una referencia nueva con procedencia; no se reactiva el documento entero.

### 14.11 Nuevas tareas documentales

| ID | Tarea | Estado |
|---|---|---|
| AUD-018 | Reconciliar y actualizar el mapa del progreso EON/ORIGIN, sin reescribir el histórico EON | Pendiente |
| AUD-019 | Actualizar especificación de continuidad para universo canónico compartido y reserva de planetas vírgenes | Pendiente |
| AUD-020 | Verificar documentación técnica de Compatibility en Godot 4.7.2 y separar presupuestos provisionales de mediciones | Pendiente |
| AUD-021 | Crear matriz de brechas de la protocélula: diseño esperado vs código/PR/prueba real | Pendiente |
| AUD-022 | Reconciliar referencias externas y candidatos de integración con licencias/dependencias actuales | Pendiente |
| AUD-023 | Clasificar la narrativa actual como histórica/provisional y registrar la puerta de aprobación del PO | Pendiente |


### 14.12 Auditoría ampliada del repositorio de referencias Spore: ramas y audio

Se inspeccionaron las seis ramas del repositorio `ArchivosUtilesDeSporeParaEcosDelCosmos`, no solo `main`:

| Rama | Contenido estructural observado | Estado |
|---|---|---|
| `main` | README, .gitattributes y carpeta `Spore (Game & Graphics)` | Contiene la biblioteca gráfica extraída; no incluye el árbol de audio |
| `study/01-inventario-y-analisis-inicial` | Biblioteca gráfica, índice maestro, estudios y manifiestos | Rama de investigación; el índice/estudios se encuentran aquí |
| `carga/referencias-spore-p1-p2` | Biblioteca gráfica, carpeta `Spore Audio`, carpeta `Player Creations`, README y .gitattributes | Rama con la carga ampliada; no se debe asumir consolidada en main |
| `setup/git-lfs-extraidos-p1-p2` | README y .gitattributes en raíz | Rama de configuración LFS; no contiene árbol extraído en su raíz |
| `setup/git-lfs-referencias-spore` | README y .gitattributes en raíz | Rama de configuración LFS; no contiene árbol extraído en su raíz |
| `Spore-(Game-&-Graphics)` | README y .gitattributes en raíz | Rama de preparación/configuración; no contiene árbol extraído en su raíz |

**Inventario exacto por subárbol en `carga/referencias-spore-p1-p2`:**
- `Spore (Game & Graphics)`: 49.994 archivos, 568 carpetas; árbol recursivo completo y no truncado.
- `Spore Audio`: 29.771 archivos, 4 carpetas; árbol recursivo completo y no truncado.
- `Player Creations`: un único archivo `config.properties`; no se encontró un conjunto de creaciones exportadas dentro de ese árbol.
- Total de los dos grandes subárboles: 79.765 archivos, sin contar README, .gitattributes ni el config de Player Creations.

**Extensiones del subárbol Spore Audio:**
- `.snr`: 20.411
- `.prop_t`: 8.848
- `.pd`: 289
- `.pdr`: 79
- `.instrument`: 65
- `.sns`: 41
- `.eapdPixie`: 10
- `.mp3`: 8
- `.voice`: 7
- `.snd`: 6
- `.mrk`: 3
- además de un `.log`, un `.properties` y un `.wav`.

La diferencia entre el índice de audio de PR #38 (que informa 29.485 archivos en `audio~` más 275 definiciones vocales y recursos auxiliares) y el recuento total del subárbol (29.771) se explica por sus carpetas y archivos adicionales. No sumar ambos números como si fueran bibliotecas distintas.

**Hallazgos de estructura de audio, no de escucha:** el estudio en PR #38 identifica bibliotecas de variantes semánticas, perfiles de vocalización, mapas de boca, capas ambientales, patrones rítmicos probabilísticos, envolventes de instrumentos y eventos sincronizados con animación. Es arquitectura y metadatos estudiados; no se reprodujeron samples ni se incorporaron audios de Spore al juego.

**Diferencia de ramas:** la documentación de estudio de audio está en PR #38 (rama `chatgpt/investigacion-fuentes-aprovechamiento-20261218`) y el árbol fuente de audio está en la rama `carga/referencias-spore-p1-p2` del repositorio de referencias. No se confirmó que la carpeta Spore Audio esté presente en `main` del repositorio de referencias. Mantener esta distinción y no describir la biblioteca de audio como consolidada en main.

**Procedencia y derechos:** el README de la rama `carga` describe el repositorio como privado, pero la privacidad no concede licencia. Los recursos de Spore siguen siendo de terceros; no copiarlos a Ecos ni al repositorio público. El README también describe `originales/` como estructura prevista, pero no aparece en la raíz observada de la rama `carga`; por tanto, no afirmar que los ZIP originales estén almacenados en GitHub. El índice maestro de la rama de estudio confirma que se subió contenido extraído y que los ZIP originales no se guardaron como contenedores.

Enlaces:
- [Rama de carga ampliada](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/tree/carga/referencias-spore-p1-p2)
- [Rama de estudio e índice maestro](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/tree/study/01-inventario-y-analisis-inicial)
- [PR #38 — estudio de audio, animación, criaturas y herramientas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/38)

### 14.13 C.I.S.P.P.H.: límite de auditoría

El repositorio [C.I.S.P.P.H.](https://github.com/SrMrLDavid/CISPPH) se mantiene como proyecto académico independiente. La instrucción vigente del PO también establece que GENESIS E020–E023 deben conservarse como material histórico relacionado con C.I.S.P.P.H., no como código activo de Ecos; ver §14.114. Los informes históricos de Entrada 023 describen una misión ficticia de Ecos junto a una demo C.I.S.P.P.H. separada, por lo que la clasificación por archivo queda registrada como discrepancia y no autoriza rescatar ni integrar esos módulos. Sus [README](https://github.com/SrMrLDavid/CISPPH/blob/main/README.md) e [índice documental](https://github.com/SrMrLDavid/CISPPH/blob/main/docs/README.md) describen el simulador Godot, prototipo Arduino, sistema Python, web y documentos APA 7. El árbol principal consultado contiene 137 archivos y 18 carpetas (155 entradas). En esta auditoría solo se clasifica como repositorio separado y se verifica su estructura general; no se realiza una revisión funcional detallada de sus sistemas porque no pertenecen al videojuego.

El archivo de Ecos conserva un subdirectorio [archivo/cispph_referencias](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/main/archivo/cispph_referencias) con seis scripts GDScript de referencia; [archivo/README.md](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/main/archivo/README.md) declara explícitamente que ese material universitario se mantiene aparte de Ecos. No tratarlo como código activo ni integrarlo. No trasladar historias, scripts de parqueaderos, UML, requisitos o documentación de C.I.S.P.P.H. al videojuego.

La biblioteca privada [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos) se mantiene separada. Su [README de procedencia, estructura prevista, Git LFS y límites de derechos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/blob/main/README.md) declara que privacidad no equivale a licencia y que las soluciones para Ecos deben reconstruirse independientemente. Ver §14.111 para el contraste entre estructura prevista y árbol real.

### 14.14 Nuevas tareas derivadas de la biblioteca de audio

| ID | Tarea | Estado |
|---|---|---|
| AUD-024 | Reconciliar la rama de audio Spore `carga/referencias-spore-p1-p2` con los estudios PR #38 y el índice de referencia | Pendiente |
| AUD-025 | Crear especificación sonora original por eventos, capas, variaciones y sincronización, respetando la preferencia orgánica del PO | Pendiente |
| AUD-026 | Verificar ramas de referencia y estado de LFS/ZIP sin volver a subir ni redistribuir activos protegidos | Pendiente |


### 14.15 Memoria histórica y decisiones: documentos recuperados de `docs/memoria-y-coordinacion`

Se revisaron `CONTEXTO_MAESTRO.md`, `DECISIONES.md`, `HISTORIA.md`, `CONTENIDO_CIENTIFICO.md` y `TAREAS.md` en la rama `docs/memoria-y-coordinacion`. No se confirmaron en `main`; son memoria recuperable y deben conservar su procedencia.

- **CONTEXTO_MAESTRO:** confirma visión de un solo juego 3D continuo, ciencia con etiquetas de certeza, adaptaciones que cambian funciones reales, rendimiento medido en Moto g54, Godot Compatibility y separación total de C.I.S.P.P.H.
- **DECISIONES:** D-09/D-10 fijan diferencia entre entradas/versiones y respaldos GENESIS/EON; D-11–D-15 documentan GitHub como coordinación, trabajo por ramas/PR, no integrar a main, no cambiar configuración ni hacer pruebas de escritura sin autorización; D-17 prioriza flujo gratuito/open source y prohíbe pagos sin autorización; D-21 confirma Blender en otro equipo, especificaciones pendientes; D-23 registra el concepto del editor y una opción de diseño aprobada.
- **HISTORIA:** confirma que EON 001–012 es una generación cerrada y que `PROGRESO.md` raíz más `docs/PROGRESO.md` forman su secuencia histórica; ORIGIN es la generación actual. Registra también que las pruebas antiguas de Moto g54 fueron comunicadas por el PO y deben conservarse como tales, con evidencia pendiente de archivar/verificar.
- **CONTENIDO_CIENTIFICO:** es material de diseño con validación declarada preliminar; el propio documento dice que no se consultaron fuentes primarias en aquella sesión. Los contenidos CC-01 en adelante deben validarse antes de presentarlos como hechos confirmados o convertirlos en reglas del juego. El texto incluye la corrección de Theia como explicación predominante con detalles aún discutidos; no se debe confundir con un hecho cerrado.
- **TAREAS:** contiene una matriz antigua de responsabilidades e investigaciones R-01 a R-21. Su reparto inicial (Claude implementa, ChatGPT investiga) fue posteriormente modificado por la instrucción del PO del 18-dic: Claude pausado y ChatGPT responsable de 010A.1–010A.6 y después 010B solo con aceptación de 010A. La matriz histórica no prevalece sobre la instrucción posterior, pero sus tareas científicas y de recursos siguen siendo útiles para recuperar.

#### C-015: editor de criatura — libertad de forma vs evolución guiada

La memoria histórica contiene dos formulaciones que deben reconciliarse sin perder ninguna:
- I-019 / D-23 (13-dic): editor inmersivo y libre, moldeado y colocación de partes con presupuesto de ADN; el concepto y una opción de diseño fueron registrados como aprobados.
- DECISIONES del 16-dic: combinación de libertad guiada por historia y herencia; la reproducción genera variaciones automáticas y el jugador orienta el linaje escogiendo entre variaciones disponibles según condiciones; no todas las partes están disponibles para todos; el editor se desbloquea tras la primera división exitosa y se amplía con la evolución.
- **Lectura provisional:** la libertad de esculpir/colocar debe existir dentro de restricciones de desarrollo, anatomía, linaje, compatibilidad y presupuesto; la selección de variaciones heredables sigue siendo parte del proceso evolutivo. Falta un contrato de interacción que defina cuándo el jugador esculpe libremente, cuándo elige entre variantes y cómo se valida que la forma resultante sea biológicamente heredable.
- No reducir el concepto a una tienda de órganos ni a una selección lineal de mejoras.

#### C-016: ubicación/numeración del editor

- D-23 menciona una renumeración antigua de Entrada 012→013 y 013→014.
- `ORIGIN_001.md` actual en main enumera Entrada 011 como Célula y etapa, 012 como Integración y pruebas, y 013 como Validación y cierre.
- `PLAN_010A_010B.md` y `COORDINACION_CHATGPT_010A_010B.md` aclaran que 010A/010B son subentregas internas y no renumeran entradas oficiales.
- **Corrección de autoridad:** D-23 sí registra una decisión explícita del PO del 13-dic: concepto del editor y opción A aprobados, con Entrada 012 Editor y renumeración de Integración/Validación a 013/014. La rama `docs/memoria-y-coordinacion` refleja 14 entradas; `main` conserva 13 y no sincronizó ese cambio. La decisión del PO del 16-dic refina el editor como libertad guiada por historia/herencia. Por tanto, el conflicto no es una decisión conceptual sin resolver, sino una divergencia documental entre la fuente de decisión/PR histórica y main. Conservar ambas versiones y no fusionar PR #1 ni modificar main sin autorización expresa.

#### C-017: grado de aprobación de decisiones técnicas antiguas

`DECISIONES.md` advierte que D-01 a D-08 fueron sembradas desde auditoría/arquitectura y que su aprobación explícita individual está pendiente de comprobar; D-09/D-10 y decisiones posteriores sí tienen procedencia expresa del PO. La Colmena debe conservar el estado que declara cada fila, no elevar implícitamente todas las decisiones técnicas a aprobaciones explícitas.

### 14.16 Nuevas tareas derivadas de la memoria histórica

| ID | Tarea | Estado |
|---|---|---|
| AUD-027 | Recuperar y reconciliar CONTEXTO_MAESTRO, DECISIONES, HISTORIA, CONTENIDO_CIENTIFICO y TAREAS con documentos vigentes | Pendiente |
| AUD-028 | Especificar el contrato de interacción del editor libre guiado (I-019/D-23 y decisión 16-dic) | Pendiente |
| AUD-029 | Reconciliar la numeración/ubicación del editor con ORIGIN_001 vigente | Pendiente |
| AUD-030 | Validar las afirmaciones científicas CC-01 en adelante con fuentes primarias actuales y etiquetas [R]/[H]/[X]/[F] | Pendiente |


### 14.17 Reconstrucción de PR históricos de investigación y E010 v2 (#21–#38)

Se revisaron metadatos y cuerpos de PR, junto con los archivos cambiados de la secuencia #1–#63. Las PR #21–#38 no deben agruparse como una sola entrega:

| PR | Contenido principal | Estado/limitación |
|---|---|---|
| #21 | R-02: atmósferas primordiales y selección de hábitats | Solo informe; sin Godot ni código |
| #22 | R-01 protocélula + dossier de experiencia curiosa | Solo documentos; sin fuentes primarias nuevas en esa entrega |
| #23 | Directriz del PO sobre criaturas autónomas, comunicación y cierre significativo de ORIGIN | Directriz documentada; no implementación ni aprobación de cada mecánica |
| #24 | Reproducción, desarrollo y filogenia por planeta | Propuesta documental; no implementación |
| #25 | Nota del PO para experiencia y mecánicas E007–E010 | Documento de dirección; no cambia alcance automáticamente |
| #26 | Revisión científica R-01 de protocélula | Informe; no código ni prueba |
| #27 | Respuesta de Claude a la nota del PO | Documentación de evaluación; no implementación |
| #28 | R-22 herramientas gratuitas/open source y pipeline | Investigación documental; ninguna herramienta se instaló o probó |
| #29 | Auditoría de herencia EON y propuestas | Auditoría basada en historial de Git; no lectura línea por línea de todos los sistemas |
| #30 | Decisiones del PO 16-dic, comparación EON, E008 v1, muerte/linaje y microbio sensorial | Documentación; no implementar guion ni propuestas sin revisión |
| #31 | E010p microbio sensorial acotado | Código en rama de Claude, PR abierto; pruebas reportadas en PC con render software/audio Dummy, no Moto g54 ni hardware real |
| #32 | Revisión integral ChatGPT previa a E010 v2: ciencia, R0–R6, guion E008 v2, dirección sonora/artística | Solo documentación; su descripción indicaba que el turno de código aún esperaba secuencia PO/Claude |
| #33 | Análisis Spore P1/P2, protocolo y arquitectura clean-room | Investigación documental y propuesta; no integra recursos Spore |
| #34 | Preparación y clasificación documental E010 v2 | Solo documentos; no implementa R0–R6 ni guion |
| #35/#36 | Primeras propuestas de 010A/010B | Borradores iniciales históricos, apilados sobre Claude; no aceptación |
| #37 | Archivo maestro Spore: README + resumen de verificación | Documenta ZIP/manifiestos generados en sesión, pero los CSV completos no se incorporaron a GitHub |
| #38 | Investigación de fuentes, herramientas, dirección artística y plan secuencial 010A→010B | PR abierto en borrador; documento guía no integrado en main |

#### PR #31 y #45: código de prototipo vs corrección científica

- PR #31 implementa un microbio sensorial acotado con 3–8 agentes deterministas por semilla y estados DERIVA → SOBRESALTO → ALEJAMIENTO al recibir el pulso. No come, no se reproduce ni ataca. El informe dice que las pruebas pasaron en PC sin pantalla y audio Dummy; el coste por agente no se extrapola al Moto g54.
- PR #45 corrige una etiqueta científica: un fotorreceptor detecta luz, pero no implementa fototrofia. Cambia `Genoma.dieta()` y añade pruebas, pero el propio informe indica que Godot 4.7.2 no estaba disponible y no ejecutó la prueba. No afirma que la fototrofia exista.
- Ambos PR están abiertos/en borrador, sobre ramas distintas de la cadena 010A. No integrarlos automáticamente en main ni asumir que la corrección #45 está en el código de PR #62.

#### Secuencia de coordinación del PO

- La documentación de #32 y #34 refleja la coordinación previa a la autorización posterior del PO.
- El 18-dic el PO modificó expresamente el reparto: Claude pausado y ChatGPT responsable de completar 010A.1–010A.6 antes de ORIGIN 001 Entrada 011; 010B solo después de aceptación de 010A.
- Esa instrucción posterior prevalece sobre el reparto inicial de `TAREAS.md` y el texto de #32. No obstante, la autorización para código no implica que cada tarea documental actual autorice cambios de juego; la petición actual es Colmena/Trello y se mantiene sin modificar `juego/`.

### 14.18 Archivo maestro P1/P2: precisión de almacenamiento

PR #37 incluye un resumen verificable de los ZIP P1/P2:
- P1: SHA-256 `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb`, 15.413 archivos regulares, 1.094.948.714 bytes descomprimidos.
- P2: SHA-256 `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa`, 34.581 archivos regulares, 742.233.044 bytes descomprimidos.
- Total Game & Graphics: 49.994 archivos, 568 directorios y 1.837.181.758 bytes descomprimidos.
- Ambos ZIP pasaron `ZipFile.testzip()` en la sesión de generación del informe.
- Los CSV completos con SHA-256 por archivo se generaron en el entorno de esa sesión, pero el informe dice expresamente que aún no se habían subido a GitHub.
- El README de PR #37 no demuestra que los bytes de ZIP estén almacenados en GitHub; el repositorio de referencia confirma que se subió contenido extraído, no los ZIP como contenedores.
- PR #37 es un índice en el repositorio público, no una copia autorizada de los binarios ni de los CSV completos.

Enlace: [PR #37 — archivo maestro de referencia Spore](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/37).

### 14.19 Inventario de rutas modificadas por PR

El archivo [INVENTARIO_RAMAS_Y_PR_2026-12-20.md](auditorias/INVENTARIO_RAMAS_Y_PR_2026-12-20.md) se amplió con las rutas de archivos cambiados para las 62 PR consultadas, incluidas las PR #63 de Colmena. Esto permite navegar desde cada PR a su huella de archivos sin copiar su contenido. La lectura de nombres/rutas no equivale a una revisión semántica de cada archivo; la matriz de diffs, comentarios, CI y aceptación sigue siendo el trabajo de AUD-017.

### 14.20 Nuevas tareas derivadas de PR históricos

| ID | Tarea | Estado |
|---|---|---|
| AUD-031 | Revisar linaje documental y autoridad de PR #21–#38, incluidos R-01/R-02, E010 v2, PR #31/#45 y PR #37 | Pendiente |
| AUD-032 | Determinar si los CSV completos de P1/P2 siguen disponibles en archivos del PO y cómo conservar sus hashes sin redistribuir contenido propietario | Pendiente |
| AUD-033 | Reconciliar PR #31 microbio sensorial y #45 fotodetección con la base E010 v2 y los contratos actuales | Pendiente |


### 14.21 Inventario estructural exhaustivo de `main`

Se creó [docs/auditorias/INVENTARIO_ARCHIVOS_MAIN_2026-12-20.md](auditorias/INVENTARIO_ARCHIVOS_MAIN_2026-12-20.md), con las 240 rutas de archivos de `main`, agrupadas por área y extensión. El árbol consultado tiene 273 entradas (240 archivos, 33 carpetas), no está truncado.

Distribución:
- `juego/`: 119 archivos.
- `archivo/`: 74.
- `docs/`: 42.
- `herramientas/`: 2.
- raíz: 3.

Extensiones más frecuentes: 72 `.gd`, 51 `.uid`, 23 `.md`, 22 `.png`, 18 `.tscn`, 15 `.json`, 7 `.ogg`, 4 `.zip`, entre otras.

**Alcance actualizado 20-dic:** inventario de rutas completo para main. La lectura semántica de `juego/` cubre 42/42 scripts GDScript, 11/11 escenas TSCN, 4/4 JSON, `project.godot`, icono y licencia de fuente. Los 19 Markdown de `docs/` fueron revisados (lectura de documentos clave y contraste de estructura/secciones de los demás); el TXT histórico se revisó por índice, secciones y búsquedas temáticas, no línea por línea. Las 22 capturas fueron inspeccionadas visualmente (informe AUDITORIA_VISUAL_CAPTURAS_HISTORICAS); los 7 OGG no se escucharon; los 4 ZIP y binarios históricos no se extrajeron ni validaron byte a byte. `archivo/` sigue en auditoría parcial. Ver addendum de INVENTARIO_ARCHIVOS_MAIN y auditoría histórica. No borrar ni modificar recursos.


### 14.22 Primera auditoría estática del núcleo y la etapa celular

Se creó [docs/auditorias/AUDITORIA_ESTATICA_MODULOS_CELULA_2026-12-20.md](auditorias/AUDITORIA_ESTATICA_MODULOS_CELULA_2026-12-20.md), con SHA de cada archivo inspeccionado, arquitectura observada, fortalezas y hallazgos S-001–S-014.

Hallazgos prioritarios:
- S-001/S-002: selector de inicio limita a galaxia 0, estrellas de cierto rango, planetas rocosos/oceánicos y atmósfera N₂/O₂; no permite elegir los cinco hábitats ni respeta atmósfera primordial.
- S-003: el código genera el mundo por semilla dentro de galaxia 0; aún no representa el universo canónico compartido descrito por el PO en PR #42.
- S-004: fase evolutiva de estrellas se sortea independientemente de masa/edad.
- S-005: `Genoma.dieta()` en main sigue confundiendo fotorrecepción con fototrofia; la corrección #45 no está integrada.
- S-006–S-010: faltan energía metabólica general, descendencia autónoma/herencia, linaje real, estreses separados y mecánicas propias completas de los cinco hábitats; las partes disponibles tampoco coinciden con todo el diseño.
- S-011–S-014: las pruebas cubren una base útil, pero no verifican esos sistemas ni sustituyen validación física/auditiva.

Estas son observaciones estáticas sobre `main`, no una prueba nueva ni un diagnóstico de las ramas 010A. Se deben cotejar con PR #55–#62 y con la coordinación vigente antes de planificar cambios.


### 14.23 Auditoría estática de planeta, superficie, interfaz y audio

Se creó [docs/auditorias/AUDITORIA_ESTATICA_PLANETA_UI_AUDIO_2026-12-20.md](auditorias/AUDITORIA_ESTATICA_PLANETA_UI_AUDIO_2026-12-20.md), con SHA de los scripts revisados, rutas de renderizado, perfiles de calidad, UI, cinematics y los siete OGG.

Hallazgos destacados:
- `PlanetaProc` construye malla procedural en hilo y monta en hilo principal; `FormasPlaneta` ofrece una segunda ruta de geometría/materiales; `Terreno` es una tercera ruta de superficie jugable reducida.
- El laboratorio de planetas es una muestra de dos galaxias/160 sistemas, no cobertura estadística exhaustiva.
- La superficie jugable usa radio/relieve reducidos y gravedad 1.6× para sensación; es una concesión de prototipo.
- La calidad automática no consulta RAM/VRAM ni mide FPS; en móviles usa número de núcleos, no la GPU.
- El menú evita MultiMesh por un riesgo conocido en Compatibility, mientras la escena celular sí lo usa para las moléculas; requiere validación en Moto g54.
- Los siete OGG se generan con scripts propios y sin muestras externas, pero la síntesis usa campanas sinusoidales, tonos, barridos y chirridos. La identidad sonora no debe considerarse final; falta escucha del PO y rediseño orgánico.
- La cinemática de inicio conserva frases y una historia fija; PR #38 indica que la narrativa actual no es canon final.

Estas observaciones son estáticas. No se ejecutó Godot ni se reprodujo audio.


### 14.24 Nueva idea del PO: I-029 — Ventana viva al universo

Se registró [I-029 — Ventana viva al universo: menú, carga y transiciones a escala procedural](ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md). La propuesta transforma el menú en una cámara observadora que viaja por escalas cósmicas, estelares, planetarias, ecológicas y microscópicas; descubre fenómenos temporales y escenas tranquilas, luego continúa el viaje o vuelve a alejarse.

La propuesta también explora pantallas de carga con microescenas relacionadas con el destino y deja para una fase posterior el rediseño completo de la cinemática de inicio, que no es canon definitivo.

**Diferenciación:** tomar solo la inspiración general de contemplar un universo vivo; crear lenguaje visual, dirección de cámara, reglas de eventos, secuencias, audio, interfaz y recursos originales. No copiar composición, assets ni identidad de Spore.

**Reglas:** proceduralidad contextual y ponderada, variedad sin repetición evidente, plausibilidad física, equilibrio entre calma y sucesos extraordinarios, LOD/fallback y presupuestos compatibles con PC modesto y Moto g54. Decidir si cada evento es una viñeta decorativa o un acontecimiento persistente del universo; no fingir consecuencias en la partida si es solo ambientación.

**Estado:** idea registrada por solicitud del PO el 20-dic-2026. Pendiente de investigación, prototipo visual y decisión. No implementar aún ni modificar el menú actual.


### 14.25 Auditoría estática de escenas, sistemas auxiliares y pruebas

Se creó [AUDITORIA_ESTATICA_ESCENAS_SISTEMAS_PRUEBAS_2026-12-20.md](auditorias/AUDITORIA_ESTATICA_ESCENAS_SISTEMAS_PRUEBAS_2026-12-20.md), cubriendo configuración Godot, escenas, consejos, aviso, transición, SDF, decorado micro, versión y pruebas.

Hallazgos:
- X-001: revisar consejos de carga contra mecánicas reales y grado de incertidumbre científica.
- X-002: aviso inicial aún tiene nombre provisional y mensajes cuya correspondencia con guardado/opciones debe verificarse.
- X-003: transición radial es un efecto de salto reutilizable, no el lenguaje definitivo para cada escala.
- X-004/X-005: SDF y decorado micro son bases útiles, pero no editor de escultura ni simulación por sí mismos.
- T-001: varias pruebas imprimen fallos, pero terminan con `quit()` sin código de error condicionado; normalizar para que CI no dé falsos positivos.
- T-002–T-006: vitrinas no equivalen a aceptación visual; falta integración de flujo completo, cobertura de menús, validación física, táctil y auditiva, y tests científicos más amplios.

Esta es lectura estática, no se ejecutó Godot ni se inspeccionaron artefactos CI en esta pasada.


### 14.26 Auditoría de archivos históricos y repositorios relacionados

Se creó [AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md](auditorias/AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md), que compara el árbol de main y EON, describe la snapshot GENESIS/E023, verifica el inventario del archivo Spore y registra el límite de separación de C.I.S.P.P.H.

Hallazgos:
- GENESIS/E023 conserva sistemas valiosos para estudiar (Ecos 3D, supervivencia, recolección, industria, refugios, derrumbes, construcción fantasma, audio por notas/capas, misiones), pero son prototipos históricos; requieren fichas y rediseño, no integración directa.
- `Ecos_del_Cosmos_concepto_completo.txt` tiene 683 líneas y 25 secciones: recoge la visión histórica amplia, prototipo 2D inicial, pruebas 3D aisladas, metas de 2D/2.5D/3D, ciencia, arte, accesibilidad y bitácora 001–010. No es solo un concepto 2D; debe conservarse como historia y no autoridad actual frente a la dirección posterior de 3D continuo.
- `eon-respaldo` tiene 214 archivos frente a 240 en main: 155 rutas comunes, 11 blobs distintos, 85 rutas solo main y 59 solo EON. Las 59 rutas EON son copias reubicadas: 55/55 de `archivo/ecos_023` coinciden por Git blob SHA con `archivo/GENESIS/proyecto_entrada_023`; los tres scripts EON y el registro maestro también coinciden por SHA en las rutas nuevas de main. No se detectó contenido único de juego en EON que falte en main. En `juego/`, main conserva los 109 archivos EON, añade 10 y cambia 8; en `docs/`, añade 7 y cambia 2. Main es evolución posterior y más data-driven. Ver auditoría histórica §3.
- El repositorio Spore main tiene 49.996 archivos; el README describe ZIP originales previstos, pero no aparecen en el árbol main observado. Los estudios previos son muestreo, no inspección funcional total.
- C.I.S.P.P.H. tiene 137 archivos y sigue siendo proyecto académico independiente; no incorporar su código, datos, historia o sistemas a Ecos.

El informe distingue inventario exhaustivo de rutas y lectura semántica por muestras; no afirma haber leído todos los binarios ni los 49.996 archivos de Spore.


### 14.27 Auditoría de documentos complementarios de diseño, ciencia y portabilidad

Se creó [AUDITORIA_DISENO_CIENCIA_PORTABILIDAD_2026-12-20.md](auditorias/AUDITORIA_DISENO_CIENCIA_PORTABILIDAD_2026-12-20.md), con SHA y veredictos de siete documentos adicionales.

- D-001: el origen de la vida en fumarolas/charcas sigue siendo una familia de hipótesis, no un hecho resuelto.
- D-002: cinco hábitats están definidos, pero el selector no permite todos.
- D-003: locomoción del prototipo es una abstracción, no implementación de flagelo/pili/cilios/pseudópodos a nivel físico.
- D-004: el catálogo metabólico contempla C/N/P/S, energía, micronutrientes, osmolaridad y tipos de nutrición; el código solo tiene tres tipos de moléculas y ADN.
- D-005: el Eco narrativo es una propuesta; PR #38 deja guion y cinemática abiertos.
- D-006: los tres niveles de calidad son intención; falta benchmark en PC/Moto g54.
- D-007: `CREDITOS.md` solo registra DejaVu Sans; inventario de licencias incompleto.
- D-008: Registro 001 es histórico, no estado ORIGIN.

La matriz del informe distingue documento, propuesta, implementación y autoridad. No se sobrescribió ningún texto histórico.


### 14.28 Verificación de linaje y CI de PR #55–#63

Se creó [VERIFICACION_CI_Y_LINAJE_PR55_63_2026-12-20.md](auditorias/VERIFICACION_CI_Y_LINAJE_PR55_63_2026-12-20.md), con bases/heads y checks publicados.

Cadena verificada: #39 → #46 → #55 → #57 → #58 → #59 → #60 → #61 → #62. PR #56 es rama alternativa de 010A.4 basada en #55; no es la continuación de #57. PR #63 es documental y parte de main.

**Hallazgo crítico:** el check de paquete del PR #62 falla en `prueba_cinematica_fases.gd`: Godot 4.7.2 informa asignación inválida de `radial_segments` en `TorusMesh`, en `cinematica_inicio.gd:251`, y falla la aserción de cuerpos orbitales registrados. El proceso sale con código 1 y deja avisos de recursos de renderizado. Por el `set -e` del workflow, no se ejecutan los dos tests posteriores de ese job.

No corregí código ni reintenté el run. #62 sigue abierto/en borrador y no debe tratarse como paquete aceptado. El informe separa checks exitosos de headless de validación física y aprobación del PO.


### 14.29 Revisión del punto de partida para I-029

Se amplió el documento I-029 con evidencia del menú, carga y cinemática actuales:
- Menú: célula 3D procedural, partículas CPU, moléculas como nodos, destellos, cámara con paralaje leve y movimiento de célula; no recorre escalas cósmicas.
- Carga: cuatro láminas procedurales (célula, planeta, galaxia y microorganismos), alternadas con fundidos, más progreso real y consejos. Es una base reutilizable para evolucionar a microescenas contextuales.
- Cinemática: secuencia fija de 40,5 s y cinco escalas (universo, galaxia, sistema, colisión, origen celular); texto fijo y semilla fija. No es canon final y el check de PR #62 presenta fallo en el constructor de sistema orbital.

I-029 debe diseñarse como director procedural nuevo y desacoplado, no como aleatorizador de la cinemática existente. Puede reutilizar técnicas generales de cámara, transiciones y LOD, pero necesita composición, ritmo, eventos y recursos propios.


### 14.30 Material C.I.S.P.P.H. y misión de juego diferenciados dentro de GENESIS/E023

Addendum corregido en `AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md`: dentro de GENESIS/E023 solo `scenes/demostraciones/cispph_control_parqueaderos.gd/.tscn` es la demo C.I.S.P.P.H. La misión `terminal_expediciones` y `data/misiones/puerta_umbral.json` son contenido ficticio del videojuego, conectados desde el panel planetario. El registro maestro raíz v1.6 declara que la misión adapta ideas generales de inspección a un hábitat y no sustituye ni copia las reglas académicas.

**Clasificación corregida:** únicamente `scenes/demostraciones/cispph_control_parqueaderos.gd/.tscn` es una demo C.I.S.P.P.H. aislada. `scenes/misiones/terminal_expediciones.gd` y `data/misiones/puerta_umbral.json` pertenecen a la misión ficticia de Ecos del Cosmos; la asignación U-01…U-06 es una adaptación del juego, no una regla del producto académico. Mantener la demo académica separada; no mezclar requisitos ni código del proyecto C.I.S.P.P.H. con el juego.


### 14.31 Divergencia confirmada entre los libros de ideas de PR #14 y #33

Se leyeron íntegramente las versiones de `docs/IDEAS.md` en:
- rama base histórica `docs/memoria-y-coordinacion`: I-001–I-020;
- HEAD de PR #14 (`chatgpt/005f-procedural-trazabilidad`, base `docs/memoria-y-coordinacion`): I-001–I-024;
- HEAD de PR #33 (`chatgpt/spore-archive-analysis-20261217`, base `chatgpt/revision-integral-pre-E010v2-20261217`): I-001–I-020 + I-025–I-028, más protocolo de estudio Spore.

**Conflicto documental:** PR #33 no contiene I-021–I-024 porque su rama parte de otra base, no de PR #14. Los dos PR están abiertos/en borrador y no integrados. No se debe reemplazar un libro por el otro ni asumir que la fusión automática conservará todas las ideas.

Reconciliación requerida: crear una edición canónica que conserve I-001–I-028 con sus estados/procedencias y enlaces, añadir I-029 en la misma secuencia, respetar estados (decisión aprobada, propuesta, aplazada, en evaluación, autorizada no ejecutada) y mantener los documentos/PR originales como historial. No marcar todas las ideas como aprobadas ni implementadas.


### 14.32 Estado real de los manifiestos P1/P2

Comparación de ramas del repositorio privado Spore:
- `main`: 49.996 archivos.
- `study/01-inventario-y-analisis-inicial`: 50.010 archivos.
- La rama de estudio añade 14 documentos de índice/estudio/manifiestos; no cambia los 49.996 recursos.

Los CSV remotos incluyen ruta, extensión, tamaño de blob Git, SHA de blob Git y regla LFS; **no contienen SHA-256 del contenido original**. Para objetos LFS, el tamaño/SHA visible del blob Git corresponde al puntero, no al recurso binario. El índice dice que deben preservarse manifiestos fuente P1/P2, pero no están presentes en el árbol estudiado.

El inventario de rutas está completo para el commit consultado; la integridad individual de todos los binarios LFS y el SHA-256 de cada archivo siguen sin verificar. AUD-032 permanece pendiente.


### 14.33 Decisiones del PO de 15–17 dic y propuestas PR #32

Se creó [AUDITORIA_DECISIONES_PO_Y_PR32_2026-12-20.md](auditorias/AUDITORIA_DECISIONES_PO_Y_PR32_2026-12-20.md), que reconcilia el registro `DECISIONES_DEL_PO.md`, R0–R6 v2, la revisión del microbio, dirección sonora y dirección artística.

Puntos que deben gobernar las fichas de E010/E011:
- Protocélula estilizada, sin afirmar cómo fue la primera vida; membrana, intercambio, energía, percepción, crecimiento/división y variación heredable simplificada desde el inicio; órganos/estrategias complejas evolucionan después.
- Editor de libertad guiada: variación automática, elección orientada por linaje/hábitat, costes/ventajas/desventajas/requisitos; se desbloquea tras primera división exitosa y no obliga a editar cada generación.
- Individuo muere definitivamente; continuidad con descendiente viable. R0–R6 v2 separa herencia/genoma del recurso de juego, dormancia real de rescate ficticio [F] y extinción de memoria de descubrimientos. Porcentajes, rescate y nuevo linaje en mismo planeta siguen pendientes.
- Gotas atmosféricas son hábitat raro; distinguir fenómeno físico, hipótesis prebiótica y extrapolación de vida.
- Percibir luz ≠ obtener energía de luz.
- Los nueve audios de `Sonidos.zip` no son del PO y están expresamente excluidos de copia, edición, sampling, integración y subida a GitHub.
- Dirección sonora original y Cosmic Handcrafted Stop-Motion son propuestas en exploración, no identidades finales aprobadas.

PR #31 contiene microbio sensorial experimental abierto/no integrado. Claude reportó paso fijo 1/30 s, detección de frente barrido y pruebas headless en PC software; la corriente local se corrigió en documentación a agitación aleatoria. Moto G54, PC real y legibilidad en movimiento siguen sin validar. La mecanosensibilidad es [R]; la localización de fuente/huida direccional sigue [X].

PR #32 es documental; no implementa código. Las instrucciones históricas de turnos de código se reconcilian con la autorización posterior de 010A, pero esta auditoría no modifica juego.


### 14.34 Estado verificable de PR #31

El HEAD actual de PR #31 es `568b9a265df0f1b3872f95f217d1db024fa69956`, base `claude/origin001-e007`, abierto/en borrador y mergeable/clean. No tiene check-runs publicados en ese HEAD. Los resultados de pruebas descritos en el comentario de Claude son pruebas headless/manuales reportadas por el autor en PC de software, no CI verificable para ese HEAD. Moto G54 y revisión visual del PO siguen pendientes. Añadido al informe de decisiones PR #32.


### 14.35 Reconciliación de especificaciones PR #42–#45

Se creó [RECONCILIACION_PR42_45_2026-12-20.md](auditorias/RECONCILIACION_PR42_45_2026-12-20.md).

- #42 documenta el universo canónico único y compartido, IDs estables, semilla maestra separada de selección de inicio, StartContext, base determinista y estado mutable.
- #43 establece planeta completamente virgen para un origen nuevo; planeta con biosfera activa o extinta conserva historia. Excepción futura: incorporarse como descendiente real de una criatura amiga. Catástrofes no son limpieza de memoria; LOD/descarga/agregación son sistemas técnicos separados.
- #44 establece evolución ramificada por variación heredable y éxito reproductivo, etapas de juego distintas de filogenia y un bucle de descubrimiento de 3–5 minutos.
- #45 cambia solo las etiquetas de dieta para separar ingestión/percepción; no implementa fototrofia. Prueba escrita de cinco casos, no ejecutada; HEAD sin checks.

Los cuatro PR están abiertos/en borrador, no integrados. #42–#44 parten de main; #45 parte de la rama experimental #31. No fusionar automáticamente ni confundir especificación con implementación.


### 14.36 Estado real de la puerta de aceptación 010A

Se creó [ESTADO_PUERTA_ACEPTACION_010A_2026-12-20.md](auditorias/ESTADO_PUERTA_ACEPTACION_010A_2026-12-20.md).

- PR #61 tuvo CI headless exitoso y seis capturas renderizadas en Linux/Xvfb/Mesa; no son pruebas en Windows, PC antiguo ni Moto g54. Tacto fue simulado; escucha auditiva del PO pendiente.
- PR #62 sigue abierto/en borrador y su check de paquete falla por `TorusMesh.radial_segments` inválido en `cinematica_inicio.gd:251` y una aserción orbital. No hay paquete de aceptación validado.
- La guía del PO vive en la rama #62; un archivo fue añadido accidentalmente a main y luego retirado, dejando commits históricos. No está en main.
- Observaciones del PO: evolución conectada a función real; órbitas estables y separadas; planetas con identidad/historia fuera de cámara; colisiones con transferencia de masa y reacreción, sin repetir una historia universal.
- **010A no está aceptada; 010B sigue bloqueada hasta aceptación expresa del PO.** La auditoría no abre turno de código ni cambia la coordinación actual.


### 14.37 Rama privada de audio Spore

La rama `carga/referencias-spore-p1-p2` del repositorio privado contiene el mismo árbol Game & Graphics de main (SHA idéntico) y una carpeta adicional `Spore Audio` con 29.771 archivos: 20.411 `.snr`, 8.848 `.prop_t`, 289 `.pd`, 79 `.pdr`, 65 `.instrument`, 41 `.sns`, 8 MP3, 7 `.voice`, 6 `.snd`, 1 WAV, entre otros.

Se confirmó que algunos `.prop_t` son texto con curvas de amplitud/lip-sync; los `.snr` son binarios y no se han reproducido ni decodificado. Es un inventario estructural, no estudio auditivo de los 29.771 recursos. Estudiar arquitectura/metadatos si aporta; no copiar ni extraer voces, música, muestras o bancos. La identidad sonora de Ecos debe ser original y licenciada, con escucha del PO.


### 14.38 Corrección de recuentos y estado del sonido de menú

Addendum en la auditoría histórica:
- El árbol exacto de Game & Graphics tiene 8.851 PNG; PR #38 §13.1 dice 8.759, discrepancia de 92 que queda anotada para corregir sin reescribir el historial.
- `Spore Audio` contiene 29.770 archivos en cuatro subdirectorios y un `config.properties` raíz: 29.771 total.
- En main, el menú usa `burbuja.ogg` como clic/hover y reproduce `pulso_eco.ogg` automáticamente cada 14–22 s. PR #39 deja `_sonido()` sin reproducción y elimina el pulso periódico, pero sigue abierto/no integrado. Main aún conserva ambos sonidos; no se escucharon subjetivamente.


### 14.39 Investigación de herramientas: PR #28 frente a PR #38

Se recuperó el informe completo R-22 de PR #28 (`docs/reportes/2026-12-15_R-22-investigacion-herramientas-gratuitas-produccion.md`, 370 líneas) y se comparó con `docs/investigacion/HERRAMIENTAS_DE_PRODUCCION.md` de PR #38.

- PR #28 parte de `docs/memoria-y-coordinacion`, está abierto/en borrador; contiene evaluación extensa de Krita, GIMP, Inkscape, Pixelorama, Blockbench, Wings 3D, Blender condicionado al otro equipo, Material Maker, Poly Haven, ambientCG, Quaternius, Kenney, OpenToonz, Synfig, Mixamo, Penpot, Audacity, LMMS, Surge XT, Kdenlive, GdUnit4 y servicios IA.
- PR #38 parte de main y vuelve a organizar el flujo por prioridades 010A/010B, con Krita/Inkscape/GIMP, Penpot, Material Maker, Kdenlive/OpenToonz, Blockbench/Wings 3D, Blender condicionado al hardware, Godot y GdUnit4.
- Ambos prohíben instalar, descargar, pagar, conectar o integrar herramientas sin autorización expresa; los planes gratuitos/IA y licencias requieren verificación actualizada antes de producción.

**Conflicto de autoridad:** dos listas de herramientas con bases y fechas diferentes no deben copiarse juntas a un documento nuevo ni tratarse como stack aprobado. PR #38 es una reorganización posterior en main, pero también está abierto/no integrado. Se debe consolidar una única matriz de herramientas con propósito, alternativa ligera, sistema operativo, hardware mínimo, licencia comercial, costes/limites, formato de exportación, prueba realizada y autorización del PO. No instalar ni conectar nada durante esta auditoría.


### 14.40 Relación de I-029 con el trabajo visual 010A.1 / PR #39

PR #39 ya propone un menú artesanal: paneles papel/cartón con bordes irregulares, botones con espesor, paleta arcilla/terracota, célula decorativa mate y crecimiento parametrizado del flagelo. Tiene CI/capturas en Linux/Xvfb, pero sigue abierto/no integrado y no está validado en hardware físico. No es aún el viaje multiescala de I-029.

I-029 se plantea como evolución complementaria: conservar la interfaz artesanal y convertir el espacio visual detrás/en torno a ella en un observatorio procedural vivo, con cámara y eventos a escalas variables. No regresar a un menú genérico de galaxia ni copiar Spore.


### 14.41 PR #38 y autoridad de las fases 010A/010B

PR #38 (base main, abierto/en borrador) agrupa dirección artística, plan de experiencia, estudios Spore, protocolo de reconstrucción original, matriz de fuentes, herramientas y auditorías visuales. Su valor es como paquete de propuestas y fuentes; no se considera integrado ni canon aprobado por el mero hecho de existir.

El propio `PLAN_010A_010B.md` advierte que 010A/010B son etiquetas internas de organización del trabajo, no renumeran entradas ORIGIN/EON/GENESIS. No existe equivalencia aprobada entre 010B y E011/E012. Las definiciones oficiales se deben contrastar con el registro ORIGIN vigente y conservar sin sobrescritura.

Criterios de autoridad:
- entrada oficial y decisión explícita del PO prevalecen para numeración/canon;
- PR/documentos de ChatGPT o Claude son propuestas/entregas hasta revisión;
- cambios de código en rama no equivalen a integración;
- CI/capturas no equivalen a aceptación del PO;
- 010B solo puede comenzar tras aceptación explícita de 010A.


### 14.42 Matriz del contrato ORIGIN 001 frente a main

Se creó [MATRIZ_CUMPLIMIENTO_ORIGIN001_MAIN_2026-12-20.md](auditorias/MATRIZ_CUMPLIMIENTO_ORIGIN001_MAIN_2026-12-20.md), cruzando `ORIGIN_001.md`, `DISENO_PROTOCELULA.md`, continuidad, calidad y hoja de ruta con el código integrado en main.

Veredicto: main es una base de prototipo útil, pero no cumple aún el contrato completo de ORIGIN 001. Entre las brechas: 3/5 hábitats alcanzables; atmósfera inicial N₂/O₂; falta de energía metabólica; 4 mecanismos de locomoción definidos y solo parte aplicada; 6 partes frente a 10 previstas; hijas no autónomas; lisis reinicia; guardado de una ranura; input no unificado; audio global no contextual por hábitat; cinemática fija no ligada al contexto de partida; sin bot end-to-end ni validación física.

Esta matriz separa contrato, implementación en main, PR no integrados y aceptación. No modifica código ni reabre el turno de desarrollo.


### 14.43 Auditoría de la rama docs/memoria-y-coordinacion

Se creó [AUDITORIA_RAMA_MEMORIA_COORDINACION_2026-12-20.md](auditorias/AUDITORIA_RAMA_MEMORIA_COORDINACION_2026-12-20.md), que revisa el paquete histórico A–G: CONTEXTO_MAESTRO, DECISIONES D-01–D-23, TAREAS, COORDINACION, ESTADO, HISTORIA C-01–C-10, GUIA_CHATGPT, diseño I-019, contenido científico CC-01–CC-49, inventario de ZIP antiguos, recursos externos e ideas I-001–I-020.

Puntos de autoridad:
- D-13/C-04: C.I.S.P.P.H. y GENESIS-E020–E023 se conservan como historia relacionada, no como sistemas del juego.
- D-15/D-22: nadie escribe en main ni integra sin autorización del PO; ramas/PR se preservan.
- D-16/C-08: pruebas Moto g54 comunicadas por el PO siguen registradas con evidencia pendiente de archivar/verificar.
- D-17: herramientas gratuitas/open source; no pagar/instalar/conectar sin autorización.
- D-23: editor inmersivo I-019 aprobado como concepto; no implementado.
- TAREAS/ESTADO/COORDINACION están fechados 12-dic y son históricos; Trello fue autorizado posteriormente por el PO como tablero operativo, GitHub sigue siendo fuente de verdad.
- La división inicial Claude-implementa/ChatGPT-investiga fue modificada por instrucciones posteriores específicas que dieron a ChatGPT el turno de entregas 010A. No es permiso perpetuo fuera de ese alcance.
- CONTENIDO_CIENTIFICO declara clasificación preliminar sin fuentes primarias consultadas; CC-01–CC-49 no son hechos ya validados.
- C-10 mantiene pendiente la correspondencia de numeración ZIP 000–022 frente a GENESIS 001–023.


### 14.44 Revisión visual de las 22 capturas históricas

Se creó [AUDITORIA_VISUAL_CAPTURAS_HISTORICAS_2026-12-20.md](auditorias/AUDITORIA_VISUAL_CAPTURAS_HISTORICAS_2026-12-20.md). Se inspeccionaron 22/22 capturas de Entrada 006, 008, 009, 010, 012 y las entradas históricas 001–005.

Hallazgos: la pantalla de evolución histórica presenta una lista de partes/desbloqueos, no el editor inmersivo aprobado después; la captura de modelado solo compara dos formas, no prueba esculpido libre; las escenas de colisión son imágenes fijas y no demuestran transferencia de masa/reacreción; los hábitats tienen diferenciación visual, pero las capturas no prueban mecánicas distintas; la captura oceánica de laboratorio muestra 2,25 g, fuera del rango del selector inicial en main. Las capturas de tacto son representación visual, no prueba física.

Las imágenes son evidencia histórica, no validación del HEAD actual ni de PC/Moto g54. La revisión renderizada de PR #61/#62 es una puerta distinta.


### 14.45 Inventario de los cuatro ZIP GENESIS y verificación CRC

Se inspeccionó el directorio central de los cuatro ZIP archivados:
- Entrada 009: 51 entradas/47 archivos (17 MD, 9 GD, 5 TSCN, 3 JSON), sin caché .godot.
- Entrada 010: 143/106 (18 MD, 9 GD, 5 TSCN, 3 JSON) y 56 archivos de caché/editor/shader .godot.
- Entrada 023 Parqueadero: 55/55 (21 GD, 11 JSON, 9 UID, 7 TSCN); incluye demo C.I.S.P.P.H. y misión Puerta Umbral.
- Prototipo octubre: 139/104 (6 GD, 3 TSCN) y 83 cachés .godot.

**Verificación:** los 55 archivos del ZIP 023 coinciden en ruta y CRC32 con los 55 archivos extraídos bajo archivo/GENESIS/proyecto_entrada_023/ (55/55). Es copia exacta en rutas y contenido CRC32, no una versión independiente. ZIP 009/010/octubre solo tienen inventario central; no se descomprimieron ni ejecutaron. Conservar todo; no eliminar cachés de los ZIP históricos, pero excluirlas de futuras entregas limpias salvo necesidad.


### 14.46 Auditoría de módulos y datos de GENESIS Entrada 023

Se creó [AUDITORIA_GENESIS_E023_MODULOS_Y_DATOS_2026-12-20.md](auditorias/AUDITORIA_GENESIS_E023_MODULOS_Y_DATOS_2026-12-20.md), con clasificación de los 21 scripts y 11 JSON del snapshot.

Sistemas históricos identificados: audio por notas/capas, supervivencia del jugador, cuaderno, derrumbes/granularidad, ecos 3D y especies, construcción fantasma, industria/recetas/tecnologías, HUD, recolección (42 nodos/planeta), refugios (4 niveles), nave, planeta procedural y superficie. Son prototipos históricos, no sistemas que deban reactivarse automáticamente. Energía del jugador no equivale a metabolismo celular; catálogo de especies no equivale a evolución autónoma.

Los JSON declaran límites explícitos: 21 elementos (no 118), perfiles planetarios ilustrativos, recetas industriales como abstracciones, suelos relativos y 8 especies de prueba. `puerta_umbral.json` contiene expedientes ficticios de la misión del videojuego; la demo C.I.S.P.P.H. es otra escena autónoma y debe permanecer separada.


### 14.47 Revisión independiente PR #54 y cierre técnico de audio

Se creó [AUDITORIA_PR54_REVISION_INDEPENDIENTE_Y_AUDIO_2026-12-20.md](auditorias/AUDITORIA_PR54_REVISION_INDEPENDIENTE_Y_AUDIO_2026-12-20.md).

- Claude A identificó la condición de tareas asíncronas/WorkerThreadPool y cierre prematuro de audio en la línea PR #53. PR #61 incorpora precarga idempotente, métodos estáticos para tareas, espera en _exit_tree y prueba que llama a Sonido.preparar dos veces.
- CI #50570018140 pasó en el código HEAD 8ca05be. HEAD actual PR #61 (59a3800) está dos commits adelante, solo con documentación; no hay cambios de código posteriores, aunque no se volvió a ejecutar CI.
- Claude B dejó observaciones visuales históricas: paneles rectangulares, acentos neón, célula demasiado brillante y posible solapamiento del botón Salir. Contrastar con PR #39 y capturas actuales antes de tratarlas como defectos vigentes.
- El historial de main registra dos pares de commits directos atribuidos a la cuenta del PO: 77345ba/1f4bba7 añadió y revirtió el informe Claude A; d64ed28/adb730f añadió y revirtió la guía de prueba PO (178 líneas), que se conservó en la rama PR #62. Ninguno modificó código y los documentos no permanecen en main. No se puede inferir si fueron manuales o automatizados. Evaluar protección de rama como decisión, no activarla sin autorización.
- Cierre técnico del arnés de audio ≠ aprobación auditiva/artística ≠ prueba física en PC/Moto g54.

### 14.48 Comparación CRC de ZIP 009/010/octubre con la snapshot E023

El addendum de `AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md` comparó CRC32 de archivos comunes:
- Entrada 009: 30 rutas comunes; 26 idénticas y 4 distintas frente a E023.
- Entrada 010: 32 rutas comunes; 28 idénticas y 4 distintas frente a E023.
- Prototipo octubre: 21 rutas comunes; 16 idénticas y 5 distintas frente a E023.

En 009 y 010 difieren de E023 `project.godot`, `panel_planeta.gd`, `prueba_mineria_3d.gd` y `principal.gd`. Entre 009 y 010 cambian además `project.godot` y `prueba_mineria_3d.gd`; los otros dos mantienen CRC. En octubre difieren `project.godot`, `fondo_espacial.gd`, `panel_planeta.gd`, `principal.gd` y `superficie_planeta.gd`.

Los ZIP 009/010 contienen 17/18 documentos Markdown, respectivamente, con instrucciones y registros de entradas 002–010, además de tres estudios de arte/arquitectura/historia y una referencia a un prototipo HTML. No aparecen como archivos separados en main. No se ha leído el contenido interno ni se ha demostrado migración completa; quedan como fuentes históricas a recuperar y reconciliar, no como documentos perdidos confirmados.
### 14.49 Metadatos técnicos de los 7 OGG activos

Se añadió A-008 a `AUDITORIA_ESTATICA_PLANETA_UI_AUDIO_2026-12-20.md`: los 7 OGG son Vorbis a 32 kHz; cinco mono, dos estéreo; duran entre 0,22 y 40 s. El encoder reportado es Lavf60.16.100/Lavc60.31.102 libvorbis. Los comentarios no indican autor, título, fuente o fecha. Los `.import` marcan loop=false; `menu.gd` activa loop por código para ambiente_origen, y usa burbuja/pulso con volúmenes configurados. No se ha escuchado ningún archivo.

Esto cierra el inventario técnico del audio, no la aprobación auditiva, mezcla, clipping, espacialización ni procedencia/licencia. Hace falta escucha del PO y decisión de conservar/rehacer/reemplazar.
### 14.50 Cruce preliminar de documentos ZIP 009/010 con el registro maestro

El registro maestro 001–023 (archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt) contiene apartados temáticos equivalentes a varios Markdown que permanecen dentro de ZIP 009/010: dirección artística/reglas de materiales, arquitectura/ciencia/recursos, propuesta historia/cinemática y referencia al prototipo HTML. También recoge el resultado/estado de Entradas 009 y 010. Esto indica probable migración o resumen parcial, no ausencia confirmada.

El informe `AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md` incluye tabla de trazabilidad y líneas del registro maestro que sustentan cada relación. Sigue pendiente contrastar el contenido íntegro de los documentos originales desde los ZIP; no reconstruirlos desde cero ni declararlos idénticos.


### 14.51 Reconciliación completa de los Markdown internos de ZIP GENESIS 009/010

**Actualización posterior a §14.50:** se recuperaron y leyeron los Markdown de ambos ZIP directamente desde GitHub, con extracción en memoria y comprobación de tamaño/CRC32 de cada entrada. Los ZIP originales no se modificaron.

Informe detallado: [AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md](auditorias/AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md).

Resultados:
- ZIP 009: 51 entradas, 17 Markdown.
- ZIP 010: 143 entradas, 18 Markdown.
- 15 Markdown compartidos tienen contenido idéntico; no son versiones divergentes.
- ZIP 009 conserva 2 Markdown exclusivos: `REGISTRO_ENTRADA_009.md` e `INSTRUCCIONES_ENTRADA_009.md`.
- ZIP 010 conserva 3 exclusivos: `INSTRUCCIONES_ENTRADA_010.md`, `REGISTRO_ENTRADA_010.md` y `docs/REFERENCIA_CONSTRUCCION_PROTOTIPO_HTML.md`.
- Cuatro textos se conservan íntegramente en los anexos del registro maestro 001–023: dirección artística/reglas de materiales, arquitectura científica/recursos, propuesta narrativa/cinemática y referencia de construcción HTML.
- Los otros 16 son documentos operativos/históricos: sus temas y resultados están representados en la cronología del maestro, especialmente §§20–23, pero no se migraron íntegramente sus guías, controles y procedimientos. Se clasifican como **resumen parcial / fuente operativa histórica conservada en ZIP**, no como pérdida confirmada ni como migración completa.

La fuente cronológica es `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`, versión 1.6. Se mantiene el maestro como guía cronológica y los ZIP como fuentes primarias para las instrucciones originales.

**Estado de las entradas:** Entrada 009 tiene prueba básica de la heurística de estabilidad y colocación visual de soportes comunicada por el creador; esto no representa validación geotécnica ni estructural. Entrada 010 describe construcción modular con cinco piezas, costes, colisiones y guardado por planeta, pero el registro consultado no contiene una prueba completa del creador. No declararla aceptada.

**Trazabilidad y alcance:** AUD-058 pasa a revisión documental tras adjuntar este informe. La comparación CRC previa de archivos de proyecto frente a E023 (§14.48) permanece separada; esta lectura documental no valida el código ni ejecuta Godot. No se modificaron `main`, código del juego ni ZIP originales, y no se fusionó ningún PR. La §14.50 se conserva como el estado preliminar anterior y queda actualizada por esta sección.


### 14.52 Reconciliación de memoria histórica y autoridad de decisiones del PO

Informe ampliado: [AUDITORIA_RECONCILIACION_MEMORIA_Y_AUTORIDAD_PO_2026-12-20.md](auditorias/AUDITORIA_RECONCILIACION_MEMORIA_Y_AUTORIDAD_PO_2026-12-20.md).

La rama `docs/memoria-y-coordinacion` / PR #1 sigue abierta/en borrador, con 17 commits y 23 archivos cambiados. Conserva contexto y decisiones esenciales no integradas; debe preservarse como fuente histórica, no copiarse íntegramente ni sustituirse.

Jerarquía de autoridad documentada:
- Las decisiones expresas posteriores del PO actualizan registros antiguos sin borrarlos.
- El PO mantiene la autoridad final sobre visión, alcance, decisiones y aceptación.
- `ORIGIN_001.md` vigente conserva la numeración oficial (010 Mundo celular, 011 Célula y etapa, 012 Integración, 013 Validación). 010A/010B son subentregas internas, no entradas oficiales.
- La instrucción del 18-dic registrada en PR #62 asigna a ChatGPT el alcance acotado 010A.1–010A.6 mientras Claude permanece pausado; 010B sigue bloqueada hasta aceptación explícita de 010A.
- Trello fue autorizado posteriormente como tablero operativo; GitHub conserva las fuentes, ramas y PR.
- La memoria de 12-dic, incluidas `TAREAS.md`, `ESTADO.md` y parte de `COORDINACION.md`, se trata como snapshot histórica, no estado vivo.

**Editor:** I-019/D-23 conserva el concepto inmersivo aprobado; la decisión PO del 16-dic define libertad guiada, variación heredable y desbloqueo tras primera división. El texto anterior de D-23 que lo abría al reunir ADN y lo asociaba a renumeración histórica ya no constituye contrato vigente. El plan ORIGIN actual sitúa 012 como Integración; AUD-028/AUD-029 permanecen abiertas para el contrato y ubicación oficial. No implementar ni renumerar por inferencia.

**Otras reglas preservadas:** D-01–D-08 no tienen aprobación explícita individual demostrada; las pruebas históricas de Moto G54 se mantienen como comunicadas por el PO con evidencia pendiente, sin rebajarlas a «no probadas»; CC-01–CC-49 siguen siendo material de clasificación científica preliminar; C.I.S.P.P.H. permanece separado; C-10 sobre correspondencia 000–022/001–023 sigue pendiente; repositorio/configuración no se cambia sin autorización.

El PR #1, PR #14, PR #33, PR #32 y PR #38 no se sustituyen entre sí. Los libros de ideas todavía requieren reconciliación I-001–I-029. No se ha cerrado AUD-027/028/029/030/050/051; AUD-055 pasa a revisión del PO tras la actualización de su descripción. No se modificó código ni `main`.


### 14.53 Inventario vivo de Trello — corte 21-dic-2026

Se leyó la descripción de las 56 tarjetas abiertas y se inspeccionaron las 10 tarjetas archivadas; estas últimas son plantillas genéricas de Trello, no entregas del proyecto. El tablero tiene 66 tarjetas y 8 listas. Distribución viva: Bandeja 1, Por investigar 42, Por decidir 8, En progreso 2, En revisión 3, Planificado 0, Terminado 0, Archivado 10. Las 56 tarjetas abiertas tienen etiquetas.

Cambios en revisión: AUD-058 (reconciliación Markdown ZIP 009/010), AUD-055 (memoria histórica/autoridad PO) y DOC-COLMENA-001 (primera Colmena/PR #63). OPS-001 sigue En progreso y su checklist está en 5/8; permanecen pendientes los metadatos completos de descripciones, enlaces verificables de PR/rama/commit y clasificación de duplicados/históricos sin perder información única.

Las fichas AUD-001, AUD-034 y AUD-056 fueron corregidas para distinguir la extracción documental de Markdown 009/010 —terminada— de la inspección semántica del código histórico, del prototipo de octubre y de la ejecución de los proyectos —pendientes—. No se cerró ninguna tarjeta como terminada por haber creado o actualizado documentación.

La lista de descripciones no sustituye la revisión futura de comentarios o archivos adjuntos que no estén representados en la descripción de tarjeta; el estado de estas fuentes debe verificarse por sus enlaces concretos cuando la tarea lo requiera.


### 14.54 Verificación directa de los árboles privados de Spore y límite de truncamiento

La rama `carga/referencias-spore-p1-p2` se reexaminó mediante sus dos árboles hijo:
- `Game & Graphics`, SHA `eadca021a78940b852ce83cca74d03bcb2a82c76`: respuesta completa (`truncated=false`), 50.562 entradas, 49.994 archivos y **8.851 PNG**.
- `Spore Audio`, SHA `50cc00dba111d97ffc0f0badb444edbc00d181ea`: respuesta completa (`truncated=false`), 29.775 entradas, 29.771 archivos y cuatro directorios.

La consulta recursiva de la raíz del repo marca `truncated=true` y expone solo 5.946 rutas bajo `Spore Audio/`; ese resultado parcial queda descartado para recuentos de la carpeta. No contradice la cifra 29.771, que ya figuraba en §§14.12/14.37.

Se añadió §14 (corrigendum) al estudio de Spore en PR #38 porque su subsección 13.1 aún conservaba 8.759 PNG, aunque otras secciones tenían el valor corregido 8.851. El informe de archivos históricos incluye el procedimiento completo y las extensiones del árbol de audio.

Límite preservado: inventario estructural, no escucha ni decodificación de audio; sin licencias individuales verificadas y sin autorización de copiar activos propietarios.


### 14.55 Comparación semántica dirigida de código de ZIP 009/010/octubre frente a E023

Informe: [AUDITORIA_COMPARACION_SEMANTICA_ZIP_009_010_OCTUBRE_E023_2026-12-21.md](auditorias/AUDITORIA_COMPARACION_SEMANTICA_ZIP_009_010_OCTUBRE_E023_2026-12-21.md).

Se abrió la tabla central de los ZIP, se verificaron CRC32 de seis archivos dirigidos y se contrastaron sus contenidos extraídos con la snapshot E023:
- ZIP 009: 51 entradas (47 archivos no-directorio).
- ZIP 010: 143 entradas (106 archivos no-directorio, 56 en cachés `.godot/`).
- Prototipo octubre: 139 entradas (104 archivos no-directorio, 83 en cachés `.godot/`).
- Entre 009 y 010: 45 archivos comunes; 43 idénticos y 2 distintos (`project.godot`, `scenes/prueba_mineria_3d.gd`). 009 conserva dos Markdown propios y 010 añade tres Markdown y dos UID, además de cachés.
- Entrada 009: excavación persistente, heurística de estabilidad local y soportes visuales sin colisión.
- Entrada 010: cinco piezas de construcción, reglas locales de apoyo, desmontaje y migración por copia de un guardado 009 a un archivo 010 independiente.
- E023: evolución posterior del mismo script con refugios, costes, evaluación pura de colocación, vista fantasma, módulos y persistencia extendida.
- `panel_planeta.gd` y `principal.gd` integran el «Protocolo de Umbral» posteriormente en E023; `fondo_espacial.gd` y `superficie_planeta.gd` seleccionados coinciden exactamente entre 009/010 y E023.
- Octubre es un prototipo anterior con superficie más sencilla y otra estrategia de fondo.

Se observó además que `project.godot` de ZIP 010 conserva el nombre de presentación «Entrada 009 (experimental)», aunque sus scripts/guardados describen Entrada 010. La snapshot archivada bajo `proyecto_entrada_023` contiene rótulos mixtos (configuración Entrada 022, script de minería rotulado 021); conservarlo como asunto de trazabilidad, no renumerar por inferencia.

**Alcance:** comparación dirigida de seis rutas, no revisión exhaustiva de todos los archivos ni runtime. No se importó, corrigió ni ejecutó código. La tarea AUD-056 permanece abierta para el resto de diffs y archivos históricos.


### 14.56 Fotografía viva de PR y checks — 21-dic-2026

> **Vigencia:** fotografía histórica. Los datos de PR #63 (117 commits/21 archivos/HEAD `46abdfd...`) quedaron supersedidos por el corte actualizado de §14.108: 235 commits/66 archivos/HEAD `b75f56f...`.

La consulta de GitHub tras las últimas actualizaciones confirma:
- PR #63: abierto/borrador, base `main`, rama documental de Colmena, HEAD `46abdfd5d9aeb39d4e6c06a85b387cfe147320ac`, 117 commits, 21 archivos, +4.215/-0, 0 checks.
- PR #38: abierto/borrador, HEAD `9a66e03064a8b6546e2aa6dfae9e83b67fe4f800`, 44 commits, 15 archivos, 0 checks. Incluye el corrigendum de los inventarios Spore.
- PR #1: abierto/borrador, 17 commits/23 archivos; fuente histórica de memoria.
- PR #5 del repositorio Spore: abierto/borrador, 16 commits/14 archivos; investigación documental.

Checks de la cadena 010A: #55 dos éxitos; #56 un éxito; #57 sin checks; #58 sin checks; #59 un éxito; #60 un éxito; #61 sin checks en su HEAD documental actual (el código coincide con el SHA anterior validado por CI); #62 un fallo en el check de paquete. PR #31, #42–#45 y #54 también están sin checks publicados en sus HEAD consultados.

La matriz completa y los SHA están en [VERIFICACION_CI_Y_LINAJE_PR55_63_2026-12-20.md](auditorias/VERIFICACION_CI_Y_LINAJE_PR55_63_2026-12-20.md), §7. Ningún PR de este corte está fusionado. Un HEAD mergeable o checks históricos verdes no equivalen a aceptación del PO.


### 14.57 Inventario documental de main, relaciones de versiones y hashes GENESIS

Informe detallado: [AUDITORIA_INVENTARIO_DOCUMENTAL_MAIN_Y_SHA256_2026-12-21.md](auditorias/AUDITORIA_INVENTARIO_DOCUMENTAL_MAIN_Y_SHA256_2026-12-21.md).

El árbol main (240 blobs) está completo; 45 rutas son Markdown/TXT/CSV/JSON. Se detectaron dos pares de archivos idénticos por SHA de blob Git:
- `archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md` = `docs/Registro_de_Desarrollo_001.md`.
- `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt` = `docs/Ecos_del_Cosmos_concepto_completo.txt`.

Se distinguen del concepto temprano `Ecos_del_Cosmos_concepto_completo.txt`, que es otra etapa y no una copia exacta.

El registro maestro 1.5 (215.345 bytes) está archivado dentro de `proyecto_entrada_023`, conserva la bitácora hasta Entrada 016 y funciona como testimonio del corte de esa snapshot. El registro maestro 1.6 (405.687 bytes) declara conservarlo como base y ampliar la consolidación posterior a Entrada 023; son versiones sucesivas, no duplicados a fusionar.

Se calcularon hashes SHA-256 independientemente para los ocho elementos listados a continuación en `archivo/GENESIS/SHA256.txt`; los ocho coinciden: Registro de Desarrollo 001, concepto original, concepto consolidado 1.0, registro maestro 1.6 y ZIP de entradas 009, 010, 023 y prototipo de octubre. Los hashes completos aparecen en el informe.

Límite: inventario de todas las rutas documentales, lectura priorizada de fuentes principales, pero no lectura línea por línea de los 45 documentos ni comparación completa de los registros 1.5/1.6. No se borró ni movió ningún documento.


### 14.58 Revisión de PR #31 y propuestas #42–#45

Informe: [AUDITORIA_PR31_Y_PROPUESTAS_42_45_2026-12-21.md](auditorias/AUDITORIA_PR31_Y_PROPUESTAS_42_45_2026-12-21.md).

- **#31 microbio sensorial:** implementación acotada, estados DERIVA/SOBRESALTO/ALEJAMIENTO y respuesta a pulsos. Revisión previa de ChatGPT y respuesta de Claude en comentarios. Claude reportó paso fijo, detección por intervalo barrido, corrección de límites y suites headless sin fallos (PC software); también coste de ~8 µs/paso. Sin checks en HEAD y sin prueba de Moto G54, teléfono/visual en movimiento ni aprobación PO. No es reproducción/evolución.
- **#42 universo canónico compartido:** propuesta documental de IDs estables, semilla/versiones y separación de base canónica/estado mutable; backend, sincronización y escalas pendientes.
- **#43 planetas vírgenes/catástrofes:** reglas de diseño y LOD, no implementación. No resuelve automáticamente el carácter decorativo/persistente del menú I-029.
- **#44 evolución ramificada:** diseño de linajes/especies/clados y herencia; no implementa evolución. Relevante a la brecha de las hijas visuales en main.
- **#45 fotodetección/fototrofia:** corrección semántica de absorción/ingestión/percepción; no implementa metabolismo fototrófico. Sin checks y pendiente importación/pruebas en Godot.

Los cinco PR están abiertos/en borrador, no fusionados. No se modificaron sus ramas ni se añadieron reviews. Propuesta y código integrado deben seguir siendo estados separados.


### 14.59 Censo completo de ramas frente a PR

La consulta directa del inventario Git confirma 97 ramas y 62 PR:
- 62 ramas son exactamente las cabezas `head` de los 62 PR.
- 35 refs no tienen PR propio: 25 `backup/*`, 8 alternativas `chatgpt/*`, `eon-respaldo` y `main`.
- Ningún PR del corte quedó sin una rama head coincidente.

Las 8 ramas ChatGPT alternativas deben compararse árbol/commits frente a PR #55–#62 antes de considerarlas redundantes. Los 25 backups se conservan como snapshots; algunos comparten SHA, sin que eso autorice borrar refs. `eon-respaldo` tiene las 59 rutas aparentes que ya fueron identificadas como copias idénticas reubicadas. No se borró ni renombró ninguna rama.

Informe actualizado: [INVENTARIO_RAMAS_Y_PR_2026-12-20.md](auditorias/INVENTARIO_RAMAS_Y_PR_2026-12-20.md), addendum de 21-dic.


### 14.60 Procedencia preliminar del libro de ideas I-001–I-029

Informe: [AUDITORIA_PROCEDENCIA_LIBRO_IDEAS_I001_I029_2026-12-21.md](auditorias/AUDITORIA_PROCEDENCIA_LIBRO_IDEAS_I001_I029_2026-12-21.md).

Las fuentes difieren:
- PR #1 / `docs/memoria-y-coordinacion`: I-001–I-020.
- PR #14 / `chatgpt/005f-procedural-trazabilidad`: I-001–I-024.
- PR #33 / `chatgpt/spore-archive-analysis-20261217`: I-001–I-020 + I-025–I-028; no incluye I-021–I-024.
- PR #63: I-029 (ventana viva al universo/menú/carga).

La cobertura de PR #33 parte de otra base; la ausencia de I-021–I-024 no prueba que fueran retiradas. La coincidencia numérica no demuestra equivalencia semántica ni aprobación PO. I-029 sigue en Bandeja y mantiene abierta la distinción entre evento visual decorativo y evento real persistente.

Regla: no crear un único libro que reemplace las fuentes. Construir primero una matriz de procedencia/redacción/autoría/fecha/relaciones/decisión PO/estado y conservar todas las versiones. AUD-050 continúa abierta: falta comparación de cada ficha y sus variantes.


### 14.61 Auditoría audiovisual de menú, biblioteca, editores y gameplay (21-dic-2026)

Informe: [AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md](auditorias/AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md).

Se inspeccionaron los dos vídeos aportados (123,112 s horizontal 2400×1080; 169,947 s vertical 1080×2400 dentro de ZIP), GIF y dos imágenes. Se observaron: menú galáctico y puntos de navegación; lanzador radial de creadores con contexto; Sporepedia como biblioteca multiclase con categorías/búsqueda/orden/miniaturas; página de ajustes gráficos y categorías; gameplay celular con HUD/objetivos/progreso; editor celular con paleta y vista de organismo. El PO además informa de páginas de audio, controles/juego y ayuda; quedan por verificar visualmente.

La referencia se traduce a principios de UX, no a copia visual/funcional. Para Ecos debe investigarse una biblioteca persistente de organismos/estructuras/vehículos, creadores diferenciados, ajustes y ayuda integrados y HUD contextual. Se protege el objetivo del PO de experiencia 3D coherente en las etapas, sin asumir el 2.5D celular de Spore. I-029 (observatorio vivo) y PR #39 (identidad artesanal) son líneas que pueden convivir, pero no están aprobadas como un diseño unificado ni para implementación.

Se enlaza la auditoría con AUD-057, REF-001, AUD-014, AUD-020, AUD-025, AUD-028 e I-029. El análisis fue por fotogramas muestreados, no cuadro a cuadro; el repositorio privado tiene 50.581 entradas en la rama de estudio y queda pendiente la inspección funcional por familias UI/editores/opciones/ayuda. No se copiaron ni modificaron recursos protegidos.


### 14.62 Contraste de referencias UI con archivo Spore y main actual

Se amplió §14.61 al cruzar los vídeos con el Estudio 002 del repositorio privado y código actual de `main`. El árbol study contiene 50.581 entradas no truncadas: 138 configuraciones AssetBrowser, 36 categorías, 127 items, 11 feed lists, 18 plantillas de editor celular, 39 de criatura, 28 de edificios y 43 de vehículos. Se leyeron muestras de AssetBrowser.locale, GlobalTemplate, AssetBrowserTuning, categorías MyStuff/Library y spg_sporeguide.locale. Estudio 002 previo documenta muestras de iconos, layouts SPUI y mapas de piel; no equivale a decodificar los binarios SPUI.

Contraste main:
- `menu.gd`: célula 3D viva, niebla/luces/partículas/moléculas, paralaje y opciones limitadas a calidad + música/efectos; botones Continuar/Nueva partida/Laboratorio/Opciones/Salir.
- `carga.gd`/ `carga_lamina.gd`: cuatro láminas procedurales, consejos y progreso real de carga.
- `cinematica_inicio.gd`: cinemática 3D fija de 40,5 s y cinco fases; PR #62 mantiene fallo CI.
No aparece en el script del menú un lanzador general de creadores, galería ni ayuda. Esto es una brecha en el punto de entrada, no prueba de ausencia global en todos los scripts/escenas. Se requiere mapear el resto del árbol.

Informe actualizado: [AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md](auditorias/AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md).


### 14.63 Barrido de escenas y scripts de editor/HUD/biblioteca en main

El árbol main se volvió a inspeccionar (273 entradas, sin truncar). Las nueve escenas de juego incluyen `vitrina.tscn` y `vitrina_comer.tscn`; ambas son vitrinas automatizadas de prueba, no editores ni galerías persistentes. `Genoma` crea mallas SDF y añade rasgos por código, pero no se identificó una interfaz interactiva de edición anatómica/colocación/guardado. `Pausa` ofrece reanudar, calidad, volumen, volver al menú y telemetría; `Ajustes` persiste calidad/música/efectos/FPS. El menú actual no muestra biblioteca, lanzador general de creadores ni ayuda. No se identificó en main editor de edificios/vehículos.

Esta es una conclusión del árbol main y de los archivos examinados; no descarta código de ramas no fusionadas o prototipos históricos. Antes de crear equivalentes hay que rastrear esos orígenes y las decisiones del PO.

Informe: [AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md](auditorias/AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md), §§12–13.


### 14.64 Observaciones PO de evolución/editor/colisión y PR de UI

Se integró la lectura del documento de observaciones PO en PR #62: evolución sin identidad suficiente; división sin autonomía/contribución de hijas; ausencia de editor de criatura integrado; impacto sin acreción/remodelación geológica visible; órbitas que no comunican carriles estables e historia propia. El editor ya era una necesidad explícita del PO antes del vídeo; la referencia nueva aporta principios de UX, no alcance cerrado.

PR #39 es un tema artesanal de UI con CI visual Linux/Xvfb, pero no hace el menú multiescala ni añade biblioteca/creadores. PR #61 aporta detector de entrada/prompts adaptativos y seis capturas CI, pero no valida hardware físico ni aceptación. PR #62 añade arneses de captura y mantiene fallo de TorusMesh/aserción orbital. Los tres siguen abiertos/no integrados; la evidencia CI solo corresponde a SHAs concretos.

Informe actualizado: [AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md](auditorias/AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md), §§14–15.


### 14.65 Censo de repositorios conectados y separación C.I.S.P.P.H.

La búsqueda de repositorios instalados devuelve tres: Ecos-del-Cosmos (juego), ArchivosUtilesDeSporeParaEcosDelCosmos (referencias privadas) y CISPPH (proyecto académico independiente). Se leyó README y árbol completo de CISPPH/main (155 entradas, sin truncar): simulador Godot de parqueaderos, Arduino, Python, web y documentación; no es material del juego. La demo `cispph_control_parqueaderos.gd/.tscn` presente en archivo/GENESIS/Entrada 023 sigue clasificada como C.I.S.P.P.H. externa al juego; la misión `terminal_expediciones` y sus datos ficticios pertenecen a Ecos del Cosmos, como se corrige en §14.85. El repositorio Spore es fuente de estudio, no de copia de assets/código. Solo Ecos-del-Cosmos es destino de implementación del videojuego.

Informe: [AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md](auditorias/AUDITORIA_REFERENCIAS_AUDIOVISUALES_SPORE_MENU_GALERIA_EDITORES_2026-12-21.md), §16.


### 14.66 Estado de conexión de la Colmena y condiciones de cierre (21-dic-2026)

Informe de control: [ESTADO_CONEXION_COLMENA_Y_PLAN_CIERRE_2026-12-21.md](auditorias/ESTADO_CONEXION_COLMENA_Y_PLAN_CIERRE_2026-12-21.md).

Se formaliza el veredicto: la Colmena es un índice central parcial, **no una memoria integral ya cerrada**. Se especifica qué está conectado (gobernanza, procedencia histórica, inventarios, código y decisiones PO) y qué falta por bloque A-001–A-009: inventario y reconciliación semántica, diffs/linaje de PR, rastreo de código histórico y prototipos, estudio de recursos Spore, reconciliación de Trello, mapas editables y validación física/auditiva.

Se añade un protocolo obligatorio de trazabilidad para toda idea/investigación/decisión: ID, procedencia, fecha/SHA, autoridad, estado, relaciones, evidencia/límites, próximo paso, criterio de cierre y enlaces inversos a Colmena/Trello. El informe conserva expresamente que no se modificó main ni código y que no se fusionó PR #63.

**Estado:** Colmena 1.0 NO COMPLETA. No autoriza reanudar cambios del juego.

### 14.67 Revisión estática de diffs seleccionados PR #39/#54/#61/#62 (21-dic-2026)

Informe: [AUDITORIA_DIFFS_PR39_54_61_62_2026-12-21.md](auditorias/AUDITORIA_DIFFS_PR39_54_61_62_2026-12-21.md).

Se inspeccionaron parches representativos y se clasificaron alcance y límites:
- #39: tema artesanal y ajustes de menú/HUD, más corrección semántica de fotorreceptor; no equivale a observatorio, biblioteca ni editores.
- #54: diagnóstico reproducible de tareas WorkerThreadPool; no es por sí mismo corrección final.
- #61: cambios de buses/ciclo de vida de sonido y entrada; no acredita biblioteca sonora final, aceptación auditiva ni pruebas físicas.
- #62: ocultación de fases, carriles orbitales y fondo procedural; mantiene el problema reportado de `TorusMesh.radial_segments` en Godot 4.7.2, y sus pruebas estructurales no demuestran órbitas persistentes ni acreción física legible.

Esta fue una revisión **parcial de diffs seleccionados**, no lectura total de todos los archivos/comentarios, no ejecución runtime y no aceptación del PO. Los cuatro PR permanecen separados y no integrados. El informe se conectó al PR #63 y a DOC-COLMENA-001 en Trello.

**Estado:** evidencia documental añadida; comparación completa de linajes, revisión del resto de archivos, verificación de checks por SHA y pruebas siguen pendientes.


### 14.68 Reconciliación de causa raíz del cierre de audio: PR #54 y #61 (21-dic-2026)

Informe: [RECONCILIACION_CAUSA_CIERRE_AUDIO_PR54_PR61_2026-12-21.md](auditorias/RECONCILIACION_CAUSA_CIERRE_AUDIO_PR54_PR61_2026-12-21.md).

La lectura ampliada del informe independiente de PR #54 precisa que el aborto 134 no se debía al audio ni a los buses: el arnés repetía `Sonido.preparar()`; la segunda llamada borraba los identificadores de tareas WorkerThreadPool lanzadas con lambda, dejando tareas en vuelo que ya no podían esperarse al cerrar. El reproductor mínimo sin audio mostró el diferencial lambda no esperada (134) frente a método/método con bind (0); la guarda de idempotencia sola también reportó 0 en 3/3 pruebas temporales. La explicación interna exacta del motor sigue siendo hipótesis.

PR #61 implementa defensa en profundidad: precarga idempotente, métodos estáticos con `bind`, espera/limpieza de tareas y cambios de bus/voz/fundidos adicionales. El reporte de la cadena declara CI Godot 4.7.2 exitosa en SHA `8ca05be029abcc0e2c9a221c8e311f17ad1a24e7`, con test de audio Fallos:0 y código 0. Esta evidencia se atribuye a ese SHA y al reporte; no es ejecución propia ni validación de HEAD actual, Windows, Android o hardware objetivo.

Se distingue la corrección del aborto (idempotencia/vida útil de tareas) de la arquitectura ampliada de buses, que es una decisión técnica separada y no causa necesaria de la corrección. No se acredita calidad sonora final, escucha de OGG ni aceptación PO.

**Estado:** causa raíz documentada y cambio reportado como validado por CI en SHA concreto; aceptación del subsistema y pruebas físicas/auditivas pendientes.


### 14.69 Revisión ampliada del workflow, capturas y microbios de PR #62 (21-dic-2026)

Informe: [REVISION_AMPLIADA_PAQUETE_Y_CAPTURAS_PR62_2026-12-21.md](auditorias/REVISION_AMPLIADA_PAQUETE_Y_CAPTURAS_PR62_2026-12-21.md).

Se leyó el workflow `010a-package-review.yml` completo: valida SHA del binario Godot 4.7.2, importación, pruebas funcionales/UI, cierre de recursos, salida estricta de audio (incluido cualquier código distinto de cero) y empaquetado fuente con manifiesto/hash. Esto verifica el diseño del control, no que el HEAD actual haya pasado.

Se revisaron los arneses de apertura y microcinemática. La captura de primera división prepara manualmente `simulacion.divisiones = 1` y llama `_hijas()`; prueba el integrador visual/UI/cámara con hijas creadas, no el recorrido biológico completo de la acción de dividir. PR #62 añade escala/pigmento individual deterministas a microbios, pero eso es variación fenotípica visual, no selección natural, herencia, adaptación o autonomía.

Persisten el fallo Godot 4.7.2 de `TorusMesh.radial_segments`, las observaciones PO de colisión/acreción y la falta de pruebas físicas/aceptación. PR #62 no se declara aceptada.


### 14.70 Revisión ampliada del tema artesanal y menú PR #39 (21-dic-2026)

Informe: [REVISION_AMPLIADA_UI_ARTESANAL_PR39_2026-12-21.md](auditorias/REVISION_AMPLIADA_UI_ARTESANAL_PR39_2026-12-21.md).

La lectura completa de `tema_artesanal.gd` confirma cuatro texturas procedurales RGBA8 de 96×96, deterministas y cacheadas; no se cargan imágenes externas ni se genera textura por frame. `tema_hud.gd` cambia paneles/controles al lenguaje papel/cartón/madera y añade foco y respuesta animada. Se anota una posible incompatibilidad: `TemaHud.estilo()` conserva la firma, pero ignora radio y borde previos; falta barrer todos los call sites.

El menú conserva su escena ambiental 3D y navegación de partidas/opciones, con criatura decorativa mate y logo terracota. No añade I-029, biblioteca persistente, lanzador general de creadores ni ayuda completa. La retirada temporal de sonidos UI sintéticos no equivale a diseño sonoro final.

Las pruebas y workflow verifican estructura y capturas Linux/Xvfb a 1280×720, no hardware objetivo, mando físico, tacto real ni aceptación PO.


### 14.71 Reconciliación del linaje real PR #31/#39/#54/#60/#61/#62 (21-dic-2026)

Informe: [RECONCILIACION_LINAJE_PR31_39_54_60_61_62_2026-12-21.md](auditorias/RECONCILIACION_LINAJE_PR31_39_54_60_61_62_2026-12-21.md).

Se verificaron bases y heads exactos:
- #39 apila sobre #31 (E010p microbio sensorial), no directamente sobre main.
- #54 es un PR independiente de diagnóstico Claude, basado en el SHA histórico `4374607`; informa a la línea posterior, pero no forma parte de la cadena de bases #60/#61/#62.
- #60 → #61 → #62 sí es una cadena apilada exacta: #61 usa el head de #60 como base y #62 usa el head de #61.
- #39/#61/#62 comparten merge-base `13623c4` con main y el compare detecta cuatro commits posteriores en main; no se deben rebasar o fusionar automáticamente.
- Se corrige una comparación anterior que había usado una rama de audio antigua en vez del head real de PR #61.

La distinción importa para no atribuir a cada PR todo el código heredado de su padre. Todas siguen abiertas/borrador y sin aceptación PO.


### 14.72 Auditoría de linaje y deltas PR #55–#60 (21-dic-2026)

Informe: [AUDITORIA_LINAJE_Y_DELTAS_PR55_60_2026-12-21.md](auditorias/AUDITORIA_LINAJE_Y_DELTAS_PR55_60_2026-12-21.md).

Se verifica la cadena #55 → #57 → #58 → #59 → #60, y se identifica **#56 como rama alternativa divergente de carga**, no como antecesora de #57. Ambas tocan `carga.gd`/`carga_lamina.gd`, pero no se debe asumir que las mejoras de dioramas de #56 están incorporadas en #57. Se describen los cambios representativos de menú/pausa (#55), dioramas y temporización (#56), captura de carga (#57), preparación/liberación diferida de fases (#58) y microcinemática de primera división (#59).

Queda pendiente comparar #56/#57 por archivo y verificar carga en hardware lento, memoria al cambiar fases y evento real de primera división. Ninguna de estas PR se considera aceptada.



### 14.73 Reconciliación archivo por archivo PR #56/#57 — pantalla de carga (21-dic-2026)

Informe: [RECONCILIACION_ARCHIVO_POR_ARCHIVO_PR56_PR57_CARGA_2026-12-21.md](auditorias/RECONCILIACION_ARCHIVO_POR_ARCHIVO_PR56_PR57_CARGA_2026-12-21.md).

La comparación de heads confirma que #56 y #57 parten de la misma base 010A.3, pero divergen; #56 no es antecesora de #57. La revisión de `carga.gd`, `carga_lamina.gd` y `prueba_carga_artesanal.gd` confirma que #57 conserva el núcleo funcional de #56 y añade la placa de continuación, su ocultación en errores y comprobación específica. En las texturas de dioramas, #57 elimina repetición y reduce alfas para corregir el mosaico observado en la captura.

#57 incorpora además `captura_carga_visual.gd` y el workflow `010a4-carga.yml`. El informe reconciliado atribuye CI funcional #50562286835 y CI visual #50562286677 a SHA `0cd283b1f856ee5ebe223816311f5aa6732324e6`; el head actual `481944f` está un commit documental por delante y el compare muestra solo cambios en dos documentos, no en código de carga. Las capturas 1280×720 fueron generadas/inspeccionadas según el informe. Persisten limitaciones: Windows/Radeon antiguo, Moto G54, otros tamaños/orientaciones, audio con aborto 134 y aceptación PO.

**Conclusión:** #57 es la rama reconciliada que continúa la cadena #55→#57→#58→#59→#60; #56 queda como alternativa histórica divergente. No se fusiona ni se modifica main. 010A.4 sigue pendiente de validación física y aceptación explícita del PO.



### 14.74 Revisión histórica PR #20 (audio) y PR #31 (microbios sensoriales) — 21-dic-2026

Informe: [REVISION_PR20_AUDIO_Y_PR31_MICROBIOS_2026-12-21.md](auditorias/REVISION_PR20_AUDIO_Y_PR31_MICROBIOS_2026-12-21.md).

Se confirma que #31 apila directamente sobre el head de #20. #20 sigue abierto/borrador y sus pruebas Dummy validan propiedades numéricas de la síntesis, buses y reproducción, pero el propio catálogo, prueba y descripción indican que nadie había escuchado los resultados; el audio no está aprobado por oído. La herramienta `exportar_audio.gd` permite producir WAV para esa escucha, pero no demuestra que se haya realizado.

#31 fue autorizado por el PO como ampliación pequeña y acotada. El comentario de revisión identificó seis asuntos; la respuesta de Claude registra su corrección y el head contiene paso fijo, detección por intervalo barrido, tratamiento periódico, eliminación del parámetro sin uso y MultiMesh visual. La prueba incluye contratos de determinismo, delta grande, límites y coste. Sin embargo, no se recuperaron runs de GitHub Actions para el head #31; las pruebas descritas proceden del reporte de Claude en PC sin pantalla/software, y no sustituyen Moto G54, PC real ni aceptación visual.

Se mantiene separada la estabilidad técnica del ciclo de vida de audio (diagnóstico PR #54 y defensa #61, §14.68) de la calidad/identidad auditiva final, que requiere escucha del PO. Ambas PR permanecen abiertas/borrador/no fusionadas.

**Estado:** revisión estática documental añadida; audio y microbios no se declaran aceptados. No se modifica main ni se fusiona ningún PR.



### 14.75 Auditoría histórica PR #18/#19 — navegación y adaptación a pantalla (21-dic-2026)

Informe: [AUDITORIA_PR18_PR19_NAVEGACION_ADAPTACION_2026-12-21.md](auditorias/AUDITORIA_PR18_PR19_NAVEGACION_ADAPTACION_2026-12-21.md).

Se confirma el linaje #18→#19→#20→#31: #19 parte exactamente del head de #18; #20 parte del head de #19; #31 parte del head de #20. #18 aporta pila de navegación, menú/selector de ranuras, confirmaciones, importación/exportación ECOS1, entrada atrás unificada y persistencia segura de tres ranuras. #19 añade cálculo de tamaño táctil y escala/reencaje de paneles, con pruebas en cinco vistas simuladas.

Hallazgo de seguridad de guardado: el head histórico de #18 iniciaba una partida nueva si `Partida.cargar()` fallaba al pulsar Continuar. La línea reconciliada posterior #55 cambió ese fallback para no convertir un error de lectura en una nueva partida/reemplazo. No se debe restaurar el comportamiento antiguo.

Las pruebas descritas por Claude fueron headless/software y no validan teléfono real, botón atrás Android, portapapeles, tacto, mando, importación entre dispositivos, muescas ni HUD/laboratorios. PR #18 y #19 siguen abiertos/borrador/no fusionados; no hay aceptación PO registrada.

**Estado:** revisión estática añadida; conservar las mejoras con límites y correcciones posteriores. Sin cambios en main ni en código del juego.



### 14.76 Auditoría histórica PR #5 — persistencia y guardados (21-dic-2026)

Informe: [AUDITORIA_PR5_PERSISTENCIA_Y_GUARDADOS_2026-12-21.md](auditorias/AUDITORIA_PR5_PERSISTENCIA_Y_GUARDADOS_2026-12-21.md).

PR #5 (E005) sigue abierto/borrador/no fusionado y es base directa de #18; la cadena continúa #18→#19→#20→#31. La inspección de `Partida`/`Partidas` confirma tres ranuras, principal/`.bak`/`.tmp`, escritura temporal verificada, SHA-256 para corrupción accidental, conservación de archivos dañados/futuros, migración del legado solo después de verificar la copia, bloqueo de formatos futuros y exportación/importación ECOS1 con límites.

La prueba temporal cubre truncado, corrupción, copias, migración, Base64, límites de tamaño, versiones futuras y guardado de estado vivo. La descripción declara 52 comprobaciones de persistencia en PC headless; no se probaron cortes reales, almacenamiento Android ni Moto G54. Se enlaza el hallazgo histórico de #18 (Continuar iniciaba nueva partida ante error de carga) con la corrección posterior #55: no restaurar ese fallback.

**Estado:** revisión estática añadida; conservar el núcleo de persistencia con pruebas físicas pendientes. Sin cambios en main ni en código.



### 14.77 Reconciliación documental PR #17/#32 — referencias, decisiones y propuestas (21-dic-2026)

Informe: [RECONCILIACION_DOCUMENTAL_PR17_PR32_2026-12-21.md](auditorias/RECONCILIACION_DOCUMENTAL_PR17_PR32_2026-12-21.md).

PR #17 queda clasificada como investigación inicial de 25 referencias externas: no clonó ni ejecutó proyectos, no probó Godot/Compatibility/Android y no autoriza importar dependencias o assets. Se conservan los riesgos de licencias (GPL, sin licencia confirmada, discrepancia TerraForge) y la regla de no reutilizar recursos extraídos de Spore/Dark Injection.

PR #32 es un paquete documental, no implementación: revisión científica de E010p/protocélula/hábitats/herencia; propuesta R0–R6 v2; guion E008 v2; dirección sonora original; dirección artística Cosmic Handcrafted Stop-Motion. Las propuestas siguen pendientes de aprobación del PO. Se extraen por separado las decisiones explícitas del PO (protocélula estilizada, editor guiado por linaje, reglas de muerte pendientes en detalles, gotas raras, nutrición y distinción percepción/fototrofia, licencias, linaje).

Se reitera la secuencia obligatoria del PO: documentación → PO indica a Claude preparar E010 v2 → después de esa entrega el PO declara expresamente el turno de código de ChatGPT. No se modifica `juego/` ni se implementan propuestas en este trabajo documental.

**Estado:** reconciliación añadida; referencias y propuestas no se convierten en dependencias o decisiones automáticamente.



### 14.78 Reconciliación PR #4/#8/#29/#30 — plataforma, revisión y decisiones (21-dic-2026)

Informe: [RECONCILIACION_PR4_PR8_PR29_PR30_PLATAFORMA_Y_DECISIONES_2026-12-21.md](auditorias/RECONCILIACION_PR4_PR8_PR29_PR30_PLATAFORMA_Y_DECISIONES_2026-12-21.md).

PR #4 aporta entrada unificada, táctil, perfiles de calidad, degradación por FPS y laboratorio de Compatibility. La calidad automática se basa en nombre de adaptador/móvil/núcleos y FPS; no mide RAM/VRAM/temperatura ni garantiza el Moto G54 o el PC Radeon. El laboratorio mide efectos de una escena de referencia, no rendimiento total del juego. Las 64 comprobaciones declaradas son headless y no sustituyen hardware real.

PR #8 contiene la revisión 005A y dos riesgos P1 históricos de persistencia. La prueba/código de #5 contiene contratos que responden a ambos (ranuras futuras/dañadas y migración del legado verificada); no deben seguir listándose como defectos abiertos sin demostrar que persisten en el head actual.

PR #29 declara que su análisis de herencia se basa en historial Git, no diff línea a línea, y que no verificó fuentes ni jugó una sesión nueva. Su conclusión central es que la infraestructura era ORIGIN nueva, pero la experiencia visible/jugable seguía muy próxima a EON. PR #30 registra decisiones del PO del 16-dic y propuestas documentales; #32 las amplía, pero guion, R0–R6, arte y sonido siguen siendo propuestas hasta aprobación.

**Estado:** revisión estática añadida; no equivale a validación física, aceptación científica completa ni autorización de implementación. Sin cambios en main ni código.



### 14.79 Revisión PR #3/#7/#16 — núcleo ORIGIN y ciencia (21-dic-2026)

Informe: [REVISION_PR3_PR7_PR16_NUCLEO_Y_CIENCIA_2026-12-21.md](auditorias/REVISION_PR3_PR7_PR16_NUCLEO_Y_CIENCIA_2026-12-21.md).

PR #3 incorpora Eventos, Registro, Escala, Etapas y conexión con Cargador/pausa/menú; las pruebas declaradas son headless y no validan Moto G54, PC real, audio ni cierre con ventana real. Hallazgo de prueba: `prueba_nucleo.gd` modifica temporalmente `user://partida.*` y depende de restaurarlos al final; conviene aislar futuras pruebas en carpeta temporal, como ya hace `prueba_persistencia.gd`.

PR #7 es un informe de revisión R-01/R-02/R-03/R-05; no cambia código y declara que no verifica todas las fuentes. PR #16 valida exclusivamente CC-01–CC-03 de `CONTENIDO_CIENTIFICO.md`, con matices sobre el modelo ΛCDM, materia oscura, lente gravitacional y energía oscura; no valida el resto del documento. Esta pasada registró lo que dicen los informes, sin reabrir fuentes científicas ni reproducir sus consultas.

**Estado:** revisión estática añadida; no es validación física, científica independiente ni aceptación del PO.



### 14.80 Auditoría de documentos base PR #1 — frescura y autoridad (21-dic-2026)

Informe: [AUDITORIA_DOCUMENTOS_BASE_PR1_FRESCURA_Y_AUTORIDAD_2026-12-21.md](auditorias/AUDITORIA_DOCUMENTOS_BASE_PR1_FRESCURA_Y_AUTORIDAD_2026-12-21.md).

PR #1 sigue abierto/borrador/no fusionado. `00_INICIO.md` mantiene reglas útiles de veracidad, autoridad y preservación, pero remite a `ESTADO.md`, que está fechado 12-dic-2026 y ya no describe el estado actual de las entradas/PR. Debe leerse como snapshot histórico, no como estado vivo. `HISTORIA.md` también es una reconstrucción inicial hasta 12-dic; `CONTEXTO_MAESTRO.md` conserva los pilares y límites técnicos; `ORIGIN_001.md` es contrato de alcance, no prueba de ejecución.

`GUIA_CHATGPT.md` conserva una frase obsoleta que dice que la escritura de ChatGPT no está validada. PR #6 demuestra escritura documental en una sesión concreta (rama, archivo, PR y comentario Issue), con límite expreso de que no se generaliza a todas las sesiones/planes. PR #32 contiene la secuencia posterior: documentación → PO indica a Claude preparar E010 v2 → PO declara turno de código ChatGPT.

**Conclusión:** preservar documentos originales; resolver discrepancias con autoridad explícita y SHA concreto; usar Colmena/Trello como resumen operativo actual sin sustituir fuentes históricas. Sin cambios en documentos base, main ni código.



### 14.81 Auditoría del bloque 005A–005F y autorización PR #15 (21-dic-2026)

Informe: [AUDITORIA_BLOQUE_005A_005F_Y_AUTORIZACION_PR15_2026-12-21.md](auditorias/AUDITORIA_BLOQUE_005A_005F_Y_AUTORIZACION_PR15_2026-12-21.md).

Se confirma que 005A–005F son seis entregas documentales del plan #9, no entradas oficiales nuevas ni builds. PR #10–#14 siguen abiertas/en borrador/no fusionadas y comparten la misma base Git `docs/memoria-y-coordinacion` SHA `dcfceab...`; sus dependencias B→C→D→E→F son conceptuales, no una cadena de integración. El plan #9 especifica para 005B un nombre de archivo distinto del que realmente crea #10; queda pendiente reconciliar el enlace/nombre sin renombrar unilateralmente.

Se revisa el contenido: 005B ciencia y nutrición; 005C cinco hábitats; 005D biota/recursos/ecología; 005E arte/UI/animación y preservación del menú 3D existente; 005F semillas jerárquicas, coherencia causal, simulación por niveles y presupuestos de rendimiento provisionales. La memoria del juego queda «por medir»; los límites de triángulos/draw calls/luces/partículas no son benchmarks.

PR #14 añade I-021–I-024 en `IDEAS.md` como visión futura/directriz, no requisitos implementados. PR #15 amplía el permiso general de modificación con respaldo verificable, pero el comentario del PO aclara que el permiso no activa automáticamente el turno de código. PR #32 fija la secuencia específica vigente: documentación → PO indica a Claude preparar E010 v2 → PO declara expresamente el turno de código de ChatGPT.

**Estado:** reconciliación documental añadida; no modifica PR originales, main ni código y no autoriza implementación.



### 14.82 Reconciliación PR #21–#28 — ciencia, visión, evolución y herramientas (21-dic-2026)

Informe: [RECONCILIACION_PR21_PR28_CIENCIA_VISION_Y_HERRAMIENTAS_2026-12-21.md](auditorias/RECONCILIACION_PR21_PR28_CIENCIA_VISION_Y_HERRAMIENTAS_2026-12-21.md).

PR #21 detecta el requisito problemático de atmósfera `nitrogeno_oxigeno` en `buscar_mundo_inicial()`; PR #10/#11 desarrollan después criterios científicos/hábitats, pero los documentos no prueban que el código haya sido corregido. Confirmar por SHA y pruebas. PR #22 y #26 contienen versiones solapadas, no idénticas, de R-01; 005B (#10) sintetiza criterios posteriores del PO. No borrar ni fusionar automáticamente los informes.

PR #23 es visión del PO para autonomía y resonancias, no aprobación de implementación. PR #24 propone reproducción/filogenia y debe leerse con decisiones posteriores de muerte/descendencia/editor en #30/#32. PR #25 expresa insatisfacción con el prototipo sin ordenar detener o rehacer E007–E010; #27 es respuesta de Claude, no decisión PO. PR #28 es inventario de herramientas gratuitas con corte 15-dic, no stack aprobado, instalado ni probado.

`docs/TAREAS.md` de #28 está fechado 15-dic y conserva estados obsoletos (T-D5 «sin ejecutar» pese a PR #6; R-01/R-02 como abiertas tras 005B). Tratarlo como snapshot histórico hasta una reconciliación autorizada.

**Estado:** revisión documental añadida; sin ejecución Godot, instalación de herramientas ni cambios de código.



### 14.83 Reconciliación PR #33–#38 — Spore, E010 v2 y plan 010A/010B (21-dic-2026)

Informe: [RECONCILIACION_PR33_PR38_SPORE_E010V2_Y_PLAN_010A_010B_2026-12-21.md](auditorias/RECONCILIACION_PR33_PR38_SPORE_E010V2_Y_PLAN_010A_010B_2026-12-21.md).

Se reconcilian los conteos P1/P2: 49.994 archivos regulares + 568 directorios = 50.562 entradas ZIP. PR #37 solo sube README y JSON resumen; los CSV de manifiestos se generaron pero siguen sin incorporarse a GitHub, y no hay copia binaria persistente. PR #33 inspeccionó tres scripts y 60 miniaturas como muestra, no cada archivo.

PR #34 aclara que E010 v2 es la corrección acotada del microbio sensorial de #31, no el «Mundo celular» completo; #34 es documentación, #31 contiene el código. Pruebas físicas y aceptación PO siguen pendientes. E008 v3 «punto medio» sigue propuesta; «Escucha.» es la frase expresamente aprobada, no el guion completo.

El plan #38 establece 010A secuencial y bloquea 010B hasta aceptación expresa de 010A. 010A/010B son líneas internas, no equivalencias automáticas E011/E012. La dirección artesanal está aprobada como norte creativo, pero especificación e implementación siguen pendientes; el criterio de evitar pitidos sintéticos repetitivos está aprobado, no la mezcla final. Licencias de cada recurso deben verificarse individualmente.

**Estado:** reconciliación añadida; no se fusionan PR ni se declara aceptación de 010A/010B/E010 v2.



### 14.84 Reconciliación PR #40–#45 — narrativa, universo compartido y evolución (21-dic-2026)

Informe: [RECONCILIACION_PR40_PR45_NARRATIVA_UNIVERSO_Y_EVOLUCION_2026-12-21.md](auditorias/RECONCILIACION_PR40_PR45_NARRATIVA_UNIVERSO_Y_EVOLUCION_2026-12-21.md).

PR #40 registra dirección PO de apertura Big Bang→mundo→protocélula→control directo, pero guion/storyboard v0.1 no son canon ni guion aprobado. PR #41 añade detector de entrada y stick derecho en una rama aislada; la prueba está escrita, pero no ejecutada y no hay run de Actions para el SHA exacto. Tutoriales y microcinemáticas son solo especificación.

PR #42 confirma un universo canónico compartido con múltiples galaxias/objetos estables; la semilla de partida selecciona el lugar de inicio, no genera otro universo. Esto amplía la descripción anterior de 005F (galaxia fija). PR #43 requiere planeta globalmente virgen para nuevo origen independiente; un sitio vacío no basta si el planeta tiene vida en otra región, y la extinción no borra la historia. La excepción futura es incorporarse como descendiente de un amigo. PR #44 especifica evolución ramificada no humanoide, pero no implementa ni aprueba todas sus mecánicas.

PR #45 corrige etiquetas de fotodetección/fototrofia y añade prueba, pero no se ejecutó Godot ni hay run de Actions para su SHA exacto; la fototrofia metabólica no se implementa.

**Estado:** revisión estática añadida; no se integran ramas ni se declara probado el selector de origen, modo online, evolución ramificada o corrección de dieta.



### 14.85 Auditoría histórica ZIP Entrada 023 / Octubre y separación C.I.S.P.P.H. (21-dic-2026)

Informe: [AUDITORIA_HISTORICA_ZIP023_OCTUBRE_Y_SEPARACION_CISPPH_2026-12-21.md](auditorias/AUDITORIA_HISTORICA_ZIP023_OCTUBRE_Y_SEPARACION_CISPPH_2026-12-21.md).

Se inspeccionó el árbol `proyecto_entrada_023` disponible en GitHub (61 entradas). AUD-056 ya había verificado 55/55 rutas y CRC32 del ZIP 023 frente a esa carpeta. La escena principal contiene nave, cámara, cinco planetas y panel; la misión Protocolo de Umbral es módulo de juego separado. La escena C.I.S.P.P.H. es autónoma, no está instanciada en `principal.tscn` ni conectada al flujo de la misión; es una demo en memoria, sin base de datos/persistencia, y no sustituye el proyecto académico.

Discrepancia: el ZIP/carpeta se identifican como Entrada 023, pero `project.godot` todavía nombra Entrada 022. El registro maestro embebido es v1.5/snapshot anterior; el registro raíz es v1.6 posterior y recoge la confirmación general del creador («funciona bien»), sin captura ni resultados por caso. Se recomienda tratar el registro raíz v1.6 como referencia histórica más reciente.

Hallazgo estático de la misión: UM-02 se documenta como «solo autorizar tras las dos comprobaciones», pero `registrar_decision()` reserva puesto antes de calcular si la decisión es correcta; una autorización prematura puede reservar un puesto y luego contarse como incorrecta. El puesto asignado también aparece en bitácora de sesión, pero no en el objeto de decisión que se guarda en el JSON. Requiere aclaración/prueba futura; no se modificó código.

El ZIP Octubre está archivado con SHA-256. AUD-056 ya comparó 21 rutas comunes con E023 (16 CRC32 idénticas y 5 distintas) y el informe semántico revisó una muestra dirigida; falta la revisión semántica de todas las divergencias. Las dos muestras EON (origen 2D y criatura SDF 3D) son muestras concretas, no representación exhaustiva del ZIP.

**Estado:** carpeta 023 revisada estáticamente y ZIP023 con CRC32 55/55 verificado; Octubre con comparación CRC parcial y revisión semántica dirigida, con divergencias pendientes. C.I.S.P.P.H. permanece separado; la misión de hábitat es contenido del juego.


**Complemento §14.85:** el proyecto 023 también conserva dos escenas 3D aisladas (Entrada 006 y prueba de minería 3D/010–015/021), pero ninguna es la escena de inicio. `project.godot` sigue abriendo `principal.tscn` 2D. Son pruebas históricas, no evidencia de que el proyecto principal ya fuera 3D.


**Aclaración CRC §14.55:** la tabla semántica inicial de seis archivos mostraba 009/010/E023, no Octubre. La matriz complementaria separa las comparaciones: fondo_espacial.gd y superficie_planeta.gd coinciden entre 009/010/E023, pero son dos de las cinco diferencias de Octubre; prueba_mineria_3d.gd no aparece entre las 21 rutas comunes de Octubre. Véase la sección 7 del informe.



### 14.86 Reconciliación PR #46–#54 — primera cadena 010A.2–010A.6.1 (21-dic-2026)

Informe: [RECONCILIACION_PR46_PR54_010A_RAMA_ANTERIOR_Y_CI_2026-12-21.md](auditorias/RECONCILIACION_PR46_PR54_010A_RAMA_ANTERIOR_Y_CI_2026-12-21.md).

PR #46 tiene CI success en su head exacto; #47 está marcado merged hacia una rama no-main (no main), con merge commit cuyos padres son #46 head y #47 head; #48 tiene CI success y solo cambios documentales después; #49 se declara histórico y sustituido por #58, sin CI final hallada; #50 tiene CI success en head exacto, pero parte de un punto intermedio de #49; #51 tiene CI success en SHA anterior y solo cambios documentales posteriores; #52 está expresamente supersedido/no integrar por separado; #53 tiene CI success en SHA anterior y solo documentación posterior, pero diverge de #51 final y no es padre de #61; #54 es revisión independiente.

La cadena vigente que debe evaluarse es #55→#57→#58→#59→#60→#61→#62, con #56 como alternativa divergente y #54 como informe diagnóstico. Los PR #46–#54 son antecedentes útiles, no una secuencia que deba fusionarse entera.

**Estado:** revisión estática añadida; sin cambios de código, sin integración en main ni aceptación global de 010A.



### 14.87 Matriz de preparación y aceptación de 010A — corte 21-dic-2026

Informe: [MATRIZ_PREPARACION_ACEPTACION_010A_2026-12-21.md](auditorias/MATRIZ_PREPARACION_ACEPTACION_010A_2026-12-21.md).

La cadena candidata es #55→#57→#58→#59→#60→#61→#62. #59 y #60 tienen CI success; #61 tiene CI success en SHA `8ca05be` y el delta hasta su head actual es solo documental. #62 falla en el head exacto: asignación de `TorusMesh.radial_segments` no válida y aserción de cuerpos orbitales que siguen registrados. Por ello detector, batería completa, audio, paquete fuente y subida de hashes quedaron omitidos.

La captura de microcinemática configura `divisiones=1` y llama `_hijas()` directamente; no demuestra división biológica real, herencia, selección ni autonomía. La matriz enumera 14 puertas de aceptación, incluida revisión física PC/Moto G54, escucha real, ZIP+SHA, guía de prueba y aceptación expresa del PO.

**Estado:** 010A NO está lista para entregar al PO; 010B sigue bloqueada. No generar paquete ni anunciar fin hasta superar la matriz.



### 14.88 Auditoría de main: selector de mundos, universo compartido y planetas vírgenes (21-dic-2026)

Informe: [AUDITORIA_MAIN_SELECTOR_MUNDOS_UNIVERSO_COMPARTIDO_Y_PLANETAS_VIRGENES_2026-12-21.md](auditorias/AUDITORIA_MAIN_SELECTOR_MUNDOS_UNIVERSO_COMPARTIDO_Y_PLANETAS_VIRGENES_2026-12-21.md).

Base inspeccionada: main SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`. `Partida.mundo()` llama `buscar_mundo_inicial(0, 4000, semilla % 100000)`: siempre galaxia 0, sin ID canónico/reserva global. El filtro exige atmósfera `nitrogeno_oxigeno`, aunque PR #9/#10 establecen que anoxia puede ser referencia prebiótica y no regla universal. El selector solo acepta familias rocoso/oceánico, por lo que océano bajo hielo y gotas atmosféricas no son alcanzables desde nueva partida aunque existan en `entorno_origen()`.

El diccionario de planeta no guarda estado biológico/virginidad/historial de extinción ni reserva de origen. Semillas distintas desplazan la búsqueda, pero no garantizan planetas únicos. `Partida.mundo()` tampoco maneja `{}` si el selector no encuentra candidato. `prueba_universo.gd` comprueba determinismo/valores físicos y un único mundo encontrado; no prueba virginidad, unicidad, reserva, anoxia, los cinco hábitats ni galaxias múltiples.

**Conclusión:** PR #42/#43 son arquitectura/documentación, no implementación. La regla de planeta virgen y universo compartido sigue pendiente en main; el filtro de oxígeno es una brecha científica concreta. Sin cambios de código.



### 14.89 Auditoría de main: calidad, rendimiento y Compatibility (21-dic-2026)

Informe: [AUDITORIA_MAIN_CALIDAD_RENDIMIENTO_Y_COMPATIBILITY_2026-12-21.md](auditorias/AUDITORIA_MAIN_CALIDAD_RENDIMIENTO_Y_COMPATIBILITY_2026-12-21.md).

Base main SHA `adb730f`. Main solo contiene `Ajustes` como heurística: clasifica por cadenas del adaptador, móvil y núcleos. No mide RAM/VRAM/temperatura/FPS/frametime ni cambia calidad dinámicamente. Las clases `Calidad`, `VigilanteCalidad` y laboratorio de PR #4 no están en main. Compatibility está configurado para escritorio/móvil; la documentación visual aún pide validación Godot 4.7.2/hardware real.

Los presupuestos de FPS/geometría/draw calls/luces/partículas son provisionales y memoria sigue «a medir». No hay benchmark de main; pruebas física/jugable/arquitectura no son pruebas de rendimiento. Main crea buses de audio dinámicamente, mientras la corrección estática de #53/#61 sigue en ramas no fusionadas.

**Estado:** no se ha validado PC Radeon ni Moto G54; objetivo extremo de memoria no está medido. Sin cambios de código.



### 14.90 Auditoría de main: Continuar y persistencia frente a PR #5/#55 (21-dic-2026)

Informe: [AUDITORIA_MAIN_GUARDADO_CONTINUAR_Y_PERSISTENCIA_2026-12-21.md](auditorias/AUDITORIA_MAIN_GUARDADO_CONTINUAR_Y_PERSISTENCIA_2026-12-21.md).

En main SHA `adb730f`, `menu._continuar()` llama `_nueva()` cuando `Partida.cargar()` falla; si quedan archivos, abre un diálogo para reemplazarlos. El fallo de lectura no inicia silenciosamente, pero convierte Continuar en un camino hacia Nueva partida y permite sobrescribir el guardado que se quería recuperar. PR #55 corrige ese fallback, pero sigue sin fusionar.

Main usa `partida.json` + `.bak` + `.tmp`, sin checksum, relectura/verificación del temporal, tres ranuras, bloqueo de formato futuro ni importación/exportación. PR #5 aporta esas protecciones en una rama abierta/no fusionada. #5 y #55 son mejoras complementarias: persistencia robusta y comportamiento seguro del menú.

**Estado:** defecto de flujo y limitaciones de guardado confirmados estáticamente en main; sin cambios de código ni partidas.



### 14.91 Auditoría I-029 — menú como ventana viva al universo (21-dic-2026)

Informe: [AUDITORIA_IDEA_I029_MENU_UNIVERSO_VIVO_Y_ESTADO_MAIN_2026-12-21.md](auditorias/AUDITORIA_IDEA_I029_MENU_UNIVERSO_VIVO_Y_ESTADO_MAIN_2026-12-21.md).

I-029 es una propuesta del PO del 20-dic, no aprobada para implementación. Propone un director de cámara/escenas que viaje por múltiples escalas cósmicas, planetarias y biológicas, con sucesos procedurales, pausas contemplativas y memoria para evitar repetición. Distingue eventos decorativos de cambios persistentes del universo y prohíbe copiar composición/cámara/UI/recursos de Spore.

Main ya tiene un menú 3D con célula decorativa, una carga de cuatro láminas procedurales y una cinemática fija de 40,5 s; ninguno implementa el viaje multiescala. PR #39 aporta lenguaje artesanal, pero su cámara aún no recorre el universo. La cinemática debe rediseñarse por separado; #62 mantiene fallo de TorusMesh/orbita.

**Estado:** idea auditada, pendiente de diseño/prototipo/decisión PO; sin cambios de código.



### 14.92 Matriz de reconciliación de ideas I-001–I-029 (21-dic-2026)

Informe: [MATRIZ_RECONCILIACION_IDEAS_I001_I029_2026-12-21.md](auditorias/MATRIZ_RECONCILIACION_IDEAS_I001_I029_2026-12-21.md).

No existe un `IDEAS.md` canónico en main. PR #1 tiene I-001–I-020; PR #14 tiene I-001–I-024; PR #33 tiene I-001–I-020 + I-025–I-028 y omite las filas I-021–I-024; I-029 está en documento independiente. La referencia I-023 dentro de I-028 puede dar falso positivo si se cuentan IDs por regex en vez de filas.

La consolidación futura debe preservar todas las filas, procedencia y estado, con I-029 enlazada a su documento. No se modifican las fuentes originales ni se fusionan PR sin aprobación del PO.



### 14.93 Auditoría de manifiestos P1/P2 y Git LFS (21-dic-2026)

Informe: [AUDITORIA_MANIFIESTOS_P1_P2_Y_LFS_2026-12-21.md](auditorias/AUDITORIA_MANIFIESTOS_P1_P2_Y_LFS_2026-12-21.md).

Rama privada study `c91aa604...`, árbol completo/no truncado. Los 10 CSV contienen 49.994 filas únicas; todas las rutas, Git blob SHA y tamaños coinciden con el árbol GitHub (0 duplicados, 0 ausentes, 0 discrepancias). La rama añade 14 archivos documentales/manifiestos respecto a main y no cambia assets.

La columna LFS indica regla por extensión, no verificación individual del objeto. 22.820 rutas coinciden con regla; 21.366 blobs Git únicos entre ellas, consistente con los 21.366 objetos LFS reportados en el índice. Un puntero .dds confirma que el Git blob SHA/tamaño no es el SHA-256/tamaño del binario. Los CSV no contienen SHA-256 original, CRC32 ZIP ni procedencia P1/P2 por ruta, y no cubren la carpeta Spore Audio.

**Estado:** manifiestos completos y verificados estructuralmente; validación binaria individual/LFS y procedencia separada P1/P2 siguen pendientes.



### 14.94 Auditoría de rama Spore Audio — inventario y límites (21-dic-2026)

Informe: [AUDITORIA_RAMA_AUDIO_SPORE_INVENTARIO_Y_LIMITES_2026-12-21.md](auditorias/AUDITORIA_RAMA_AUDIO_SPORE_INVENTARIO_Y_LIMITES_2026-12-21.md).

Rama privada `carga/referencias-spore-p1-p2`, head `37da3548...`. El subárbol `Spore Audio/` tiene 29.771 archivos, 4 directorios, ≈2,06 GiB, 29.063 blobs Git únicos y 708 rutas duplicadas. Predominan 20.411 .snr y 8.848 .prop_t. La carpeta Game & Graphics mantiene exactamente el mismo SHA de árbol que main; la rama añade Audio y Player Creations. El README raíz no documenta esos subárboles.

Los .prop_t contienen curvas de lip-sync, no audio. Los .snr no se decodificaron ni escucharon. No copiar, samplear ni redistribuir sonidos Spore. Los siete OGG propios de Ecos requieren escucha independiente del PO; el inventario Spore no los valida.

**Estado:** inventario estructural confirmado; evaluación auditiva pendiente.



### 14.95 Punto de control científico dirigido — CC-01–03, CC-19, CC-30–31 y CC-36–48 (21-dic-2026)

Informe: [PUNTO_CONTROL_CIENTIFICO_CC01_CC03_CC19_CC30_CC31_CC36_CC48_2026-12-21.md](auditorias/PUNTO_CONTROL_CIENTIFICO_CC01_CC03_CC19_CC30_CC31_CC36_CC48_2026-12-21.md).

La revisión dirigida con NASA, ESA/Planck, PDG 2025, National Academies, Astrobiology y Nature confirma que las clasificaciones preliminares son prudentes en los temas revisados, pero `CONTENIDO_CIENTIFICO.md` no incluye bibliografía/URLs por fila y PR #16 solo valida CC-01–CC-03. El documento completo no debe presentarse como validado.

Hallazgos clave: Planck 2018 bajo ΛCDM da aproximadamente 4,93% bariones, 26,5% materia oscura fría y 68,5% energía oscura; CMB ≈380.000 años; Theia/gran impacto es modelo favorecido con variantes debatidas; atmósfera Hadeana probablemente anóxica y N₂/CO₂ dominante, con composición variable; Miller-Urey no prueba atmósfera global real; LUCA ≈4,2 Ga es estimación de un estudio, no fecha consensuada; producción local de O₂ puede preceder al GOE de 2,5–2,3 Ga.

La auditoría de main §14.88 confirma que el selector sigue exigiendo N₂/O₂, por lo que hay contradicción directa con la ciencia prebiótica y decisiones PO.

**Estado al crear este punto de control:** validación dirigida parcial. Actualizaciones posteriores: §§14.96–14.101 documentan los bloques temáticos restantes y la matriz CC-01–CC-55. No equivale a validación científica final; siguen pendientes fuentes/cifras por subclaim, S46 (GOE), precisión por fila y aprobación del PO.



### 14.96 Punto de control científico CC-04–CC-18 — estrellas y medio cósmico (21-dic-2026)

Informe: [PUNTO_CONTROL_CIENTIFICO_CC04_CC18_ESTRELLAS_Y_MEDIO_COSMICO_2026-12-21.md](auditorias/PUNTO_CONTROL_CIENTIFICO_CC04_CC18_ESTRELLAS_Y_MEDIO_COSMICO_2026-12-21.md).

Revisión dirigida con NASA, CSA, Chandra, National Academies, IAU OAE y Nature. Confirma en lo esencial protoestrellas/discos, enanas marrones (~13–80 MJ como banda convencional), límite Chandrasekhar (~1,4 M☉), púlsares como haces rotatorios, magnetar como estrella de neutrones de campo extremo, red cósmica, ISM/IGM, cuásares/blázares y FRB magnetar en al menos un evento. TŻO sigue hipotético y HV2112 es ambiguo. GRB largos/cortos son tendencias, no regla: existen GRB largos asociados a fusiones y uno corto asociado a colapso estelar.

**Estado al crear este punto de control:** CC-04–CC-18 revisados de forma dirigida. Los bloques CC-20–CC-29 y CC-33–CC-35 se documentan después en §14.98; CC-45–CC-55 en §14.99; la matriz global en §14.100 y sus refuerzos en §14.101. Persisten límites de fuentes/cifras por fila y aprobación del PO.



### 14.97 Actualización científica CC-32 / CC-39–41 — JWST Population III y Bennu (21-dic-2026)

Informe: [ACTUALIZACION_CIENTIFICA_CC32_POPIII_Y_CC39_BENNU_2026-12-21.md](auditorias/ACTUALIZACION_CIENTIFICA_CC32_POPIII_Y_CC39_BENNU_2026-12-21.md).

La fila CC-32 de `CONTENIDO_CIENTIFICO.md` quedó desactualizada: MNRAS (3-dic-2026) y NASA (18-dic-2026) reportan evidencia JWST en Hebe/z≈10,6 (He II, Hγ, sin líneas metálicas) interpretada como la evidencia más sólida hasta ahora de cúmulos con estrellas Population III. La observación es espectroscópica; la atribución Pop III y masas/fracciones estelares son inferencias de modelos, no resolución individual de cada estrella.

CC-39/41 también reciben actualización: muestras de Bennu contienen polifosfatos/trifosfato y enlaces organofosforados; junto con adenina/ribosa previas, completan componentes para formar ATP, pero ATP completo no se detectó. No es evidencia de vida en Bennu.

**Estado:** actualización científica de diciembre de 2026 documentada; integrar en la siguiente versión aprobada del contenido científico, sin cambiar el original ahora.



### 14.98 Punto de control científico CC-20–CC-29 y CC-33–CC-35 (21-dic-2026)

Informe: [PUNTO_CONTROL_CIENTIFICO_CC20_CC29_CC33_CC35_2026-12-21.md](auditorias/PUNTO_CONTROL_CIENTIFICO_CC20_CC29_CC33_CC35_2026-12-21.md).

Revisión dirigida de rayos cósmicos (partículas cargadas), neutrinos (interacción débil), ondas gravitacionales (no sonido), antimateria/asimetría, planetas errantes, lunas, sublunas hipotéticas, Centauros/TNO, polvo/micrometeoritos, nucleosíntesis s/r, discos protoplanetarios y agua terrestre. Matices: no mapear cada GRB por duración, no atribuir todos los elementos pesados a supernovas, no atribuir toda el agua terrestre a una sola fuente, y sublunas no confirmadas. CC-32 ya se actualizó en §14.97.

**Estado al crear este punto de control:** revisión dirigida completada para estos bloques. CC-45–CC-55 se revisa posteriormente en §14.99 y se organiza en §14.100. Persisten límites de fuentes especializadas y validación final por fila.



### 14.99 Punto de control científico CC-45–CC-55 — células complejas y animales (21-dic-2026)

Informe: [PUNTO_CONTROL_CIENTIFICO_CC45_CC55_CELULAS_COMPLEJAS_Y_ANIMALES_2026-12-21.md](auditorias/PUNTO_CONTROL_CIENTIFICO_CC45_CC55_CELULAS_COMPLEJAS_Y_ANIMALES_2026-12-21.md).

Se revisaron arqueas/bacterias, estromatolitos, fotosíntesis oxigénica, GOE, endosimbiosis, huésped eucariota, multicelularidad, coanoflagelados, especialización celular, Ediacara y explosión Cámbrica. Hallazgos: Asgard + alfaproteobacteria es el marco principal para eucariogénesis, pero el orden de eventos y aportes de otros microbios sigue en debate; fotosíntesis oxigénica probablemente antecede al GOE y existen proxies de producción local de O₂ hacia 2,9–2,8 Ga; estromatolitos requieren contexto tafonómico para distinguir biogénico/abiótico; multicelularidad evolucionó múltiples veces; coanoflagelados son parientes unicelulares cercanos, no ancestros directos; raíz animal esporíferas/ctenóforos sigue discutida; Ediacara/Cámbrico no son una escalera instantánea.

**Estado:** revisión temática CC-01–CC-55 realizada. Esto NO equivale a validar todas las filas ni a cerrar la ciencia: faltan fuentes verificables por fila, referencias precisas a ejemplos, consistencia de cifras, bibliografía y aprobación del PO.



### 14.100 Matriz de trazabilidad científica CC-01–CC-55 (21-dic-2026)

Informe: [MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md](auditorias/MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md).

Se construyó un índice por fila para las 55 entradas: tema exacto, estado de revisión (R1/R2/R3/P), informe previo, fuentes ancla y pendiente de precisión. Incluye bibliografía por clave S01–S55 y lista de correcciones que deben conservarse. La matriz distingue revisión dirigida de validación científica completa.

**Errata corregida:** CC-26 es Lunas; CC-27 posibles sublunas; CC-28 Centauros/TNO. La versión previa de §14.98 había desplazado esta numeración; se corrigió el informe base y el resumen de Colmena.
**CC-50:** añadida nota que reconcilia dos estudios de Nature 2026: ambos sitúan a Asgard como pieza central, pero difieren en peso/orden de otros socios bacterianos.

**Estado:** cobertura organizada para 55 filas; siguen pendientes fuentes especializadas para CC-46/53, subclaims/cifras por fila, corrección del documento original mediante PR aprobada y revisión independiente de M-01–M-04.



### 14.101 Refuerzo de fuentes para CC-26, CC-51 y CC-53 (21-dic-2026)

Se fortaleció la matriz §14.100:
- **CC-26 Lunas:** añadidas fuentes NASA sobre mareas y bloqueo por marea; aclarado que la presencia de una luna no implica automáticamente una poza de marea habitable.
- **CC-51 Multicelularidad:** añadida la revisión Nature de 7-oct-2026 sobre desafíos de las transiciones multicelulares, junto con la referencia de National Academies sobre orígenes múltiples.
- **CC-53 Especialización celular:** añadidas revisiones especializadas sobre evolución de tipos celulares y diferenciación.

Las fuentes permiten mejorar el anclaje académico, pero no validan automáticamente todas las cifras o mecánicas asociadas. S46 (revisión especializada del GOE) continúa como una de las brechas de fuentes específicas.



### 14.102 Auditoría M-01–M-04 — mecánicas biológicas frente a ciencia y main (21-dic-2026)

Informe: [AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21.md](auditorias/AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21.md).

La comparación de M-01–M-04 con `DISENO_PROTOCELULA.md`, `ORIGIN_001.md` y código main SHA `adb730f` detecta:
- **M-01:** no existe variable de energía ni rutas metabólicas; luz solo se usa como peligro/UV y la recolección suma recursos+ADN. `Genoma.dieta()` sigue etiquetando el fotorreceptor como mixotrofia aunque no convierte luz en energía. Además, quimiolitotrofia, fototrofia y respiración deben ser ejes metabólicos distintos, no tres escalones lineales.
- **M-02:** no hay simbiontes, transferencia genética ni organelos; la repetibilidad de la asimilación debe mantenerse como concesión [C] o decidirse como sistema diferente de simbiosis.
- **M-03:** deriva/cilios/flagelo tienen abstracciones de empuje, pero no biomecánica ni costes de energía; seudópodos y pili no existen. Colonias no son un tipo de locomoción.
- **M-04:** ADN es moneda, las partes se compran manualmente; las hijas son clones visuales sin autonomía, variación heredable, selección ni continuidad de linaje. El bucle actual no es evolución darwiniana.

La matriz de la auditoría separa texto de diseño, implementación, pruebas y decisiones pendientes. `DISENO_PROTOCELULA.md` enumera explícitamente muchos de estos elementos como futuros, pero los criterios de E010/E011 no están satisfechos por main.

**Estado:** auditoría estática M-01–M-04 añadida. No hay cambios de código ni mecánicas aprobadas; se requiere corregir la formulación de diseño antes de implementar.



### 14.103 Riesgos de prueba destructiva y cierre prematuro de protocélula (21-dic-2026)

Informe: [AUDITORIA_PRUEBA_CELULA_GUARDADOS_Y_CIERRE_PREMATURO_2026-12-21.md](auditorias/AUDITORIA_PRUEBA_CELULA_GUARDADOS_Y_CIERRE_PREMATURO_2026-12-21.md).

Se detectan dos bloqueadores nuevos:
1. `prueba_celula.gd` guarda datos de prueba en `user://partida.json`, rota el archivo anterior a `.bak` mediante `Partida.guardar()`, y después elimina ambos. No preserva ni restaura los guardados originales y no usa carpeta de pruebas aislada. Ejecutada en el entorno de usuario, puede borrar partida y respaldo.
2. `SimCelula` acumula pulsos desde el inicio. `dividir()` no reinicia ni separa los pulsos previos, y el siguiente `paso()` completa la fase si el total llega a 3. El cierre en `escena_celula` entonces guarda la etapa sin comprobar linaje vivo, tres adaptaciones/sensor, integridad >60 % ni tres pulsos posteriores a la división.

La suite actual prueba que se llega a `completo`, pero no prueba esta condición de carrera/contrato ni los criterios completos de cierre.

**Estado:** riesgos estáticos confirmados; prueba no ejecutada y guardados intactos. No se cambió código.



### 14.104 Auditoría de seguridad y portabilidad de los 11 scripts de prueba de main (21-dic-2026)

Informe: [AUDITORIA_SEGURIDAD_Y_PORTABILIDAD_DE_PRUEBAS_MAIN_2026-12-21.md](auditorias/AUDITORIA_SEGURIDAD_Y_PORTABILIDAD_DE_PRUEBAS_MAIN_2026-12-21.md).

Se revisaron los 11 scripts bajo `juego/pruebas/`. Solo `prueba_celula.gd` escribe en los archivos reales `user://partida.json` y `.bak`; los sustituye y después elimina ambos sin aislar ni restaurar. Este riesgo de pérdida de partida quedó ampliado en §14.103. Los otros diez scripts no muestran escritura en el perfil de partidas; `prueba_arquitectura.gd` usa E/S de lectura.

Tres scripts de captura guardan PNG en `/tmp/claude-0/` sin crear directorio ni configurar la ruta: `captura_pausa.gd`, `vitrina_comer.gd`, `vitrina_criatura.gd`. Son rutas dependientes del entorno y no portables a Windows por defecto.

La matriz distingue suites de simulación, contratos, capturas visuales y benchmarks. Las pruebas existentes no cubren selector anóxico/virginidad, economía energética, herencia/selección, pulsos post-división ni todo el contrato de cierre.

**Estado:** revisión estática de los 11 scripts completada; no se ejecutó la suite. Corregir primero el test destructivo y las rutas de captura.



### 14.105 Auditoría de arranque, carga, controles y guardado desde pausa en main (21-dic-2026)

Informe: [AUDITORIA_ARRANQUE_CARGA_CONTROLES_Y_GUARDADO_EN_PAUSA_MAIN_2026-12-21.md](auditorias/AUDITORIA_ARRANQUE_CARGA_CONTROLES_Y_GUARDADO_EN_PAUSA_MAIN_2026-12-21.md).

Se trazó la ruta aviso → menú → nueva partida/cinemática → carga → protocélula y la ruta Continuar → carga → protocélula. Hallazgos:
- La pantalla de carga muestra «No se pudo cargar» pero no ofrece reintentar, volver al menú o salir; `Cargador` tampoco comprueba los errores de cambio de escena y `carga.gd` no valida el PackedScene antes de entrar.
- **Guardado desde pausa puede ser obsoleto:** la protocélula sincroniza `SimCelula` con `Partida` cada 20 s o al completar etapa; el botón «Guardar y volver al menú» de `Pausa` llama directamente `Partida.guardar()` sin pedir snapshot actual a la escena.
- Main tiene WASD/flechas, E/Shift, Q/Ctrl y Space; touch con joystick izquierdo, mirada por arrastre derecho y botones verticales; ratón para mirar/zoom. No hay InputMap semántico ni manejo de joypad en main. PR #41 es rama futura no integrada y no prueba mando físico.
- `TemaHud.boton()` y `boton_menu()` fijan `FOCUS_NONE`; la navegación por foco de teclado/mando queda bloqueada. Aviso y menú tampoco implementan back/Escape; pausa sí controla Escape/back de Android.
- Sliders de pausa cambian el volumen en vivo, pero «Reanudar» no persiste esos cambios.
- Las fallas de carga, el guardado desde pausa, navegación por foco, Android back y controles físicos necesitan regresiones específicas en la matriz 010A.

**Estado:** auditoría estática añadida; no se ejecutó Godot ni se probó hardware. Sin cambios de código.



### 14.106 Auditoría de los 20 consejos de carga — código y ciencia (21-dic-2026)

Informe: [AUDITORIA_CONSEJOS_CARGA_VERACIDAD_Y_IMPLEMENTACION_2026-12-21.md](auditorias/AUDITORIA_CONSEJOS_CARGA_VERACIDAD_Y_IMPLEMENTACION_2026-12-21.md).

Se contrastaron los 20 consejos de `Consejos.LISTA` contra simulador, mundo micro, genoma, criatura, generador y pruebas. Los #1/#2/#4/#5/#11/#12/#14/#17 describen reglas o efectos que sí existen (con simplificaciones explícitas). Los #3/#13 requieren precisión; #6 no garantiza planeta único entre partidas; #7 anuncia hábitats que el selector actual no permite todos; #8 traduce una regla de generación (cualquier luna activa poza de marea) a una afirmación física demasiado general; #10 solo reduce velocidad de nado, no metabolismo; #18 exagera la certeza sobre el lugar de origen; #19/#20 requieren matices sobre condiciones abióticas y autoensamblaje de ciertos ácidos grasos.

Se proponen redacciones corregidas, sin modificar `consejos.gd`. Fuentes: National Academies/NCBI sobre falta de consenso del lugar de origen; NASA/NOAA sobre dependencia de mareas respecto a masa/distancia y geografía; literatura sobre vesículas de ácidos grasos y dependencia del pH/condiciones.

**Estado:** revisión estática de los 20 consejos completada; recomendaciones registradas, no aplicadas. Las etiquetas y textos deben revisarse con el PO antes de cambiar la experiencia.



### 14.107 Auditoría de etapas jugables, prototipos 3D aislados y reanudación (21-dic-2026)

Informe: [AUDITORIA_ETAPAS_JUGABLES_PROTOTIPOS_Y_CONTINUAR_MAIN_2026-12-21.md](auditorias/AUDITORIA_ETAPAS_JUGABLES_PROTOTIPOS_Y_CONTINUAR_MAIN_2026-12-21.md).

`Etapas.LISTA` define seis etapas, pero solo Protocélula tiene estado `jugable` y escena; las otras cinco son planeadas sin escena. La finalización de Protocélula solo permite seguir nadando o volver al menú, no avanzar a Procariota. Esto está alineado con el alcance escrito de ORIGIN 001 (un tramo que cierra con Protocélula), pero debe evitarse prometer las siguientes etapas como contenido actual.

Existe `juego.tscn` + `mundo_jugable.gd`, un prototipo 3D de superficie procedente de Entrada 003 con terreno, gravedad, día/noche, lunas y tres balizas. No figura en `Etapas.LISTA` ni en el flujo del menú; no se debe contar como etapa integrada. El botón «Laboratorio de planetas» abre `planeta_lab.tscn`, un visor/orbitador de planetas, no el mundo de superficie.

Además, `Partida.cargar()` acepta cualquier ID presente en `Etapas.LISTA`, incluso si está planeado, pero `menu._continuar()` carga siempre `origen.tscn` en vez de resolver la escena desde el ID guardado. Hoy solo existe una etapa jugable; cuando haya más, la reanudación debe volverse dinámica y cada etapa implementar snapshot/restore.

**Estado:** clasificación estática añadida; no se ejecutaron escenas ni se integró el prototipo de superficie.



### 14.108 Refresco de Colmena, fuentes documentales ausentes de main y discrepancias de vigencia (22-dic-2026)

> **Vigencia:** corte inicial del refresco, antes de la comparación línea por línea §14.109. Sus cifras de PR #63 (235 commits/66 archivos/HEAD `b75f56f...`) y 64 informes describen el momento de esa revisión; el corte más reciente está en §14.109 y el estado vivo de GitHub.

Informe: [AUDITORIA_REFRESCO_COLMENA_Y_RECONCILIACION_FUENTES_2026-12-22.md](auditorias/AUDITORIA_REFRESCO_COLMENA_Y_RECONCILIACION_FUENTES_2026-12-22.md).

Se refrescó el estado vivo de repositorios, PR y Trello. PR #63 sigue abierta/en borrador, base `main`, HEAD `b75f56f3f6b9882c200459adf3df8f6335dff6f6`, 235 commits, 66 archivos (+9.526/-0) y 0 check-runs publicados. La Colmena tiene 1.722 líneas, 172.827 caracteres, 14 secciones principales y 107 subsecciones; el árbol de PR incluye 64 informes, la Colmena y la ficha I-029. El censo general permanece en 97 ramas y 62 PR.

**Correcciones de vigencia:**
- §9 y el párrafo de Trello con 51 tarjetas son un corte histórico; §14.53/este informe reflejan 66 tarjetas (56 activas, 10 archivadas).
- §11 queda actualizado a 62 PR/97 ramas; AUD-017 sigue abierta para revisión semántica.
- §14.56 es una fotografía anterior de PR #63 (117 commits/21 archivos); este corte la supersede.
- La descripción de PR #63 debe incluir I-029 y evitar afirmar que el PR contiene un libro canónico que sustituye las fuentes.
- Los estados al final de §§14.95/14.96/14.98 se etiquetan como fotografías históricas; §§14.96–14.101 contienen la cobertura posterior CC-01–CC-55 y sus límites.

**Fuentes documentales que faltan del árbol main:** se compararon los árboles docs de main, PR #1, #14 y #33. PR #1 conserva 13 archivos documentales no presentes en main, incluidos `CONTENIDO_CIENTIFICO.md`, `CONTEXTO_MAESTRO.md`, `DECISIONES.md`, `DISENO_EDITOR_CRIATURA.md`, `IDEAS.md`, `HISTORIA.md`, `COORDINACION.md`, `TAREAS.md`, `RECURSOS_EXTERNOS.md`, `ESTADO.md`, `GUIA_CHATGPT.md`, `00_INICIO.md` e `INVENTARIO_ARCHIVOS_ANTIGUOS.md`. PR #14 añade una propuesta 005F y su bitácora; La cadena PR #29–#33 acumula `DECISIONES_DEL_PO.md`, nueve propuestas y cuatro informes en el árbol de la rama head de #33; el diff exclusivo de #33 son siete archivos (dos propuestas y un informe, además de actualizaciones documentales). PR #30 introduce la primera versión de DECISIONES_DEL_PO y tres propuestas; PR #32 la actualiza y añade cuatro propuestas y un informe. Ver §14.113. No atribuir al PR #33 los archivos heredados de su base.

**Discrepancia ORIGIN 001:** main enumera 13 entradas; PR #1 y su rama heredada por PR #33 documentan 14, con Editor de criatura en Entrada 012 e Integración/Validación en 013/014. D-23 registra aprobación del PO de la opción A el 13-dic; la decisión del 16-dic refina el editor como libertad guiada por historia y herencia. El desfase es documental y debe resolverse mediante actualización autorizada, no ignorando la decisión PO ni fusionando la PR histórica por inferencia.

**Trello:** AUD-001 y DOC-COLMENA-001 aún describen cortes anteriores (§§14.80/14.87); OPS-001 conserva checklist 5/8. La sincronización Trello↔GitHub sigue pendiente; no se modificaron tarjetas.

**010A:** PR #62 permanece abierta/en borrador en SHA `3833f25f2619e2467560fdba80bf8ec293d66744`, con check de paquete fallido por `TorusMesh.radial_segments` y aserción orbital. El paquete exitoso citado en el cuerpo de #62 pertenece a SHA anterior `b42f17f...`, 13 commits antes del HEAD actual; no valida el HEAD actual. 010A no está aceptada y 010B continúa bloqueada.

**Estado:** refresco y reconciliación parcial completados; Colmena 1.0 NO COMPLETA. No se modificó main ni código del juego; no se fusionó ni cerró PR.

### 14.109 Comparación exacta de ideas I-001–I-029 y cruce con decisiones (22-dic-2026)

**Corte documental:** este apartado completa la secuencia hasta 14.109; el directorio contiene 66 informes. Los metadatos vivos de PR #63 (HEAD, commits, archivos y checks) deben consultarse directamente en GitHub y no congelarse en este índice.

Informe: [AUDITORIA_COMPARACION_LINEA_POR_LINEA_IDEAS_I001_I029_2026-12-22.md](auditorias/AUDITORIA_COMPARACION_LINEA_POR_LINEA_IDEAS_I001_I029_2026-12-22.md).

La comparación de filas Markdown confirma que I-001–I-020 son idénticas, carácter por carácter, en PR #1, #14 y #33. Las diferencias de cobertura son: I-021–I-024 solo en PR #14; I-025–I-028 solo en PR #33; I-029 en una ficha independiente de PR #63. La ausencia de I-021–I-024 en PR #33 no implica retirada: esa rama parte de una base distinta.

**Correcciones de vigencia y autoridad:**
- I-010 y D-20 conservan el estado histórico «escritura de ChatGPT no validada/pendiente». PR #6 demuestra escritura documental controlada en una sesión concreta; no demuestra escritura de código ni permisos generales. No reescribir los originales: añadir evidencia posterior.
- I-019/D-23: el PO aprobó el concepto y la opción A el 13-dic. La decisión del 16-dic refina el editor como libertad guiada por historia/herencia, con variaciones automáticas, selección orientada por el jugador y desbloqueo tras la primera división. Concepto aprobado no significa implementación ni contrato de interacción cerrado.
- D-01–D-08 siguen con aprobación explícita individual pendiente de comprobar según DECISIONES.md; D-09/D-10 y decisiones posteriores tienen procedencia expresa del PO. D-19 es la asignación inicial del 13-dic y no prevalece por sí sola sobre instrucciones posteriores.
- I-021–I-024 son direcciones/visión/directriz del PO con sus estados declarados; I-025–I-028 son propuestas derivadas del estudio clean-room, no decisiones aprobadas; I-029 sigue pendiente de diseño/implementación.

**Estado:** comparación exacta de las filas y cobertura completada; AUD-050 continúa abierta para reconciliación semántica, relaciones, decisiones, dependencias y un posible índice derivado. No se modificaron las fuentes originales, PR históricas ni main.


### 14.110 Verificación de enlaces bidireccionales entre Colmena e informes (22-dic-2026)

Informe: [VERIFICACION_ENLACES_BIDIRECCIONALES_COLMENA_2026-12-22.md](auditorias/VERIFICACION_ENLACES_BIDIRECCIONALES_COLMENA_2026-12-22.md).

Se comprobó que los 66 informes de auditoría existentes antes de este barrido aparecen enlazados directamente desde Colmena y contienen el enlace de retorno exacto `[Documento Colmena](../COLMENA.md)`. El presente informe es el número 67 y también incorpora el retorno. El mapa central contiene enlaces directos a los documentos históricos recuperados de PR #1, #14 y #33. La comprobación de destinos locales encontró 74 enlaces Markdown y cero rutas locales ausentes.

**Límites:** la verificación es estática; no certifica disponibilidad de URLs externas, anclajes, exactitud semántica, aprobación del PO ni cobertura de adjuntos/ZIP/binarios. Un enlace válido no equivale a contenido validado.

**Estado:** conexión bidireccional de los 67 informes completada. La auditoría semántica integral y el cierre Colmena 1.0 siguen pendientes.

**Addendum 22-dic:** la tabla §3.1 enlaza directamente los 20/20 documentos de `main/docs`, además de README.md y PROGRESO.md raíz. Los 20 documentos de main ahora incluyen backlink a Colmena en la rama PR #63; main no se modificó y esos cambios esperan revisión/aprobación antes de integrarse. README.md y PROGRESO.md raíz siguen solo con navegación desde Colmena. Se verificaron 101 enlaces Markdown locales y cero destinos ausentes.


### 14.111 Auditoría de fronteras entre repositorios y archivos de referencia (22-dic-2026)

Informe: [AUDITORIA_FRONTERAS_REPOS_Y_ARCHIVO_REFERENCIAS_2026-12-22.md](auditorias/AUDITORIA_FRONTERAS_REPOS_Y_ARCHIVO_REFERENCIAS_2026-12-22.md).

Se contrastaron los árboles raíz y README de los tres repositorios:
- Ecos del Cosmos conserva GENESIS, EON y un directorio explícito de referencias C.I.S.P.P.H. en archivo; el README de archivo separa esos materiales.
- La biblioteca privada Spore declara carpetas previstas para originales, manifiestos, estudios, reconstrucciones independientes y docs; el árbol raíz real consultado muestra solo .gitattributes, README.md y Spore (Game & Graphics)/. No asumir que las carpetas previstas existen ni que los ZIP originales están almacenados.
- C.I.S.P.P.H. se identifica como proyecto académico independiente con simulador Godot, prototipo Arduino, sistema Python, web y documentación APA 7. No trasladar sus requisitos, código ni documentos al juego.

La privacidad del repositorio Spore no concede derechos de reutilización. Mantener los originales intactos y diseñar implementaciones propias. La auditoría de 50.565 entradas Spore sigue siendo estructural/muestral, no inspección funcional individual de todos los binarios.

**Conexión documental:** este informe es el número 68; enlaza de vuelta a Colmena. Tras incorporarlo, los 68 informes de auditoría aparecen enlazados desde Colmena y cada uno contiene su enlace de retorno. El chequeo local actualizado se registra en el barrido de enlaces §14.110 y en el inventario vivo de la rama.

**Estado:** fronteras y rutas de referencia documentadas; revisión funcional completa de Spore y C.I.S.P.P.H. fuera de alcance. No se modificó ninguno de esos repositorios ni main.

### 14.112 Repositorio privado Spore: PR #5, estudios 001–002 y manifiestos P1/P2 (22-dic-2026)

Informe: [AUDITORIA_REPOSITORIO_SPORE_PR5_ESTUDIOS_Y_LFS_2026-12-22.md](auditorias/AUDITORIA_REPOSITORIO_SPORE_PR5_ESTUDIOS_Y_LFS_2026-12-22.md).

El repositorio privado tiene seis ramas y cinco PR. PR #1/#2/#3/#4 están cerradas y fusionadas; PR #4 incorporó 49.994 archivos extraídos a main. PR #5 sigue abierta/en borrador, base main, rama `study/01-inventario-y-analisis-inicial`, 16 commits y 14 archivos (+50.390/-0), sin comentarios/reviews publicados al corte.

Comparación de ramas contra main: `study/01-inventario-y-analisis-inicial` está 16 commits adelante y aporta los 14 archivos de PR #5; `carga/referencias-spore-p1-p2` diverge 1/1 y conserva Spore Audio fuera de main (la API de comparación devuelve máximo 300 archivos, por lo que no es un total); `Spore-(Game-&-Graphics)` está 5 commits detrás sin diff de archivos; `setup/git-lfs-extraidos-p1-p2` está 3 commits detrás sin archivos exclusivos; `setup/git-lfs-referencias-spore` diverge 1 adelante/5 detrás con cero archivos reportados. No borrar ramas por estar detrás o por compartir árbol/historia.

PR #5 conserva `INDICE_MAESTRO.md`, dos estudios (animación/locomoción/partes/editor/VFX/UI y muestras visuales UI/editor/piel), README de manifiestos y diez CSV de inventario remoto. El índice registra P1/P2: 50.562 entradas ZIP, 49.994 archivos regulares, 1.837.181.758 bytes descomprimidos; 21.366 objetos LFS reportados transferidos, con validación aleatoria de 10.000 por GitHub, no verificación individual completa.

La rama de estudio no está integrada. Los estudios son muestras, no lectura de los 49.994 recursos ni prueba de rendimiento. Los CSV reflejan blobs Git/punteros LFS, no necesariamente hashes/tamaños del binario original. La estructura descrita como prevista en README no debe confundirse con carpetas existentes: main contiene `.gitattributes`, `README.md` y `Spore (Game & Graphics)/`; PR #5 añade estudios/manifiestos en su rama. La rama `carga/referencias-spore-p1-p2` contiene Spore Audio y Player Creations (este último muestra solo config.properties en el nivel inmediato); ninguno debe confundirse con main. El árbol de Spore Audio registra 29.771 archivos en inventario previo, sin inspección individual completa.

**Conexión documental:** este informe es el número 69. Tras incorporarlo, los 69 informes de auditoría están enlazados directamente desde Colmena y contienen enlace de retorno. §14.111 registra el corte previo de 68 informes.

**Estado:** PR #5 conectada como fuente de estudio pendiente; no fusionar sin revisión/aprobación del PO. No copiar ni redistribuir activos o código expresivo de Spore.

### 14.113 Linaje documental PR #29–#33: atribución de decisiones, propuestas e informes (22-dic-2026)

Informe: [AUDITORIA_LINAJE_DOCUMENTAL_PR29_PR30_PR32_PR33_2026-12-22.md](auditorias/AUDITORIA_LINAJE_DOCUMENTAL_PR29_PR30_PR32_PR33_2026-12-22.md).

La rama head de PR #33 acumula archivos heredados de la cadena #29 → #30 → #32 → #33. El árbol final tiene nueve propuestas, cuatro informes y DECISIONES_DEL_PO.md; no todos esos archivos fueron creados por PR #33. Diff exclusivo: #29 añade un informe; #30 añade DECISIONES_DEL_PO, tres propuestas y un informe; #32 actualiza DECISIONES_DEL_PO y añade cuatro propuestas y un informe; #33 añade dos propuestas, un informe y modifica COORDINACION/IDEAS/RECURSOS_EXTERNOS/TAREAS. PR #14 también hereda el árbol de PR #1 y su diff exclusivo son tres archivos.

**DECISIONES_DEL_PO.md:** PR #30 head conserva SHA blob `e4cc3b5...` (15–16 dic); PR #32 lo actualiza a `df068e0...` con la sección 17-dic; PR #33 hereda exactamente ese SHA y no lo modifica. La restricción de turno de código del 17-dic queda superada por la instrucción posterior del PO del 18-dic, que pausó a Claude y asignó a ChatGPT 010A.1–010A.6, dejando 010B condicionado a la aceptación de 010A (ver §14.15). La nota del 17-dic se conserva como historial, no como autoridad aislada actual.

**Conexión documental:** este informe es el número 70; enlaza de vuelta a Colmena. Los 70 informes del corte quedan enlazados en ambos sentidos.

**Regla:** distinguir árbol acumulado, base de PR y diff exclusivo. No atribuir a una PR los documentos heredados de su base, no confundir propuesta con decisión aprobada y no fusionar ninguna PR sin autorización del PO.

### 14.114 Alcance GENESIS E020–E023 y separación C.I.S.P.P.H. según instrucción vigente del PO (22-dic-2026)

Informe: [AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md](auditorias/AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md).

La instrucción vigente del PO es conservar GENESIS E020–E023 como material histórico relacionado con C.I.S.P.P.H., no como código activo del videojuego. Los documentos archivados de Entrada 023 (registro maestro v1.6 y auditorías estáticas) describen la misión «Expedición: Protocolo de Umbral» como ficción de Ecos y una demo C.I.S.P.P.H. autónoma separada. Se conserva esa discrepancia de alcance: el límite actual de desarrollo del PO prevalece para la reutilización, de modo que ningún código de E020–E023 se rescata ni integra en ORIGIN/main.

La demo `cispph_control_parqueaderos.gd/.tscn` permanece material académico aislado. La misión `terminal_expediciones.gd` y `puerta_umbral.json` permanecen dentro del snapshot histórico; cualquier idea que se desee recuperar debe reespecificarse desde cero y aprobarse. No mover ni borrar archivos, ZIP, registros ni hashes. La clasificación individual queda pendiente de confirmación del PO.

**Conexión documental:** este informe es el número 71; enlaza de vuelta a Colmena. Los 71 informes del corte quedan enlazados en ambos sentidos.

**Estado:** E020–E023 quedan fuera del código activo de Ecos; C.I.S.P.P.H. sigue siendo un proyecto independiente. La historia se conserva íntegra y no se mezclan requisitos ni código académico con ORIGIN.
### 14.115 Auditoría de ramas alternativas, respaldos y corrección del inventario PR #63 (22-dic-2026)

Informe: [AUDITORIA_RAMAS_ALTERNATIVAS_Y_RESPALDOS_2026-12-22.md](auditorias/AUDITORIA_RAMAS_ALTERNATIVAS_Y_RESPALDOS_2026-12-22.md).

El censo vivo confirma 97 ramas y 62 PR: las 62 ramas head coinciden con PR; las 35 refs restantes son 25 respaldos, ocho alternativas ChatGPT, `eon-respaldo` y `main`. Las 25 refs de respaldo se agrupan en 16 commits distintos. Los 16 heads de respaldo comparados con `main` son divergentes y contienen entre 8 y 168 commits propios; se preservan, sin limpieza automática.

Se completó la comparación pendiente de las ocho ramas ChatGPT sin PR propia frente a las líneas ORIGIN 001 correspondientes (#46, #51, #53, #59, #60 y #61):
- Las tres ramas 010A.5.2 comparten gran parte del árbol, pero mantienen blobs distintos en scripts, informes, pruebas y workflow; entre la primera y la variante final aparece el informe 010A.5.1, y entre final y v2 cambia el script `cinematica_inicio.gd`.
- `010A6-integracion-final` conserva seis commits propios frente a #51 y cambios de controles, menú y detector de entrada; no equivale al head reconciliado #60.
- `010A6-refinamiento-transiciones` apunta al mismo SHA que la base de #53 y dos respaldos; es un alias de ese punto histórico.
- `010A6.1-audio-reconciliada` es ancestro de #61 sin commits exclusivos; `audio-sobre-PR60` conserva una línea divergente con un commit propio.
- `010AB-rebuild-art-direction` añade un único informe documental, sin código exclusivo.

**Corrección de inventario:** el corte anterior de PR #63 listaba 73 archivos y estaba desactualizado tras añadir enlaces de retorno a 20 documentos de `docs/`. El head consultado tenía 93 archivos antes de este informe: 21 documentos bajo `docs/` raíz (COLMENA y 20 documentos existentes), 71 informes y la ficha I-029. Todos estaban bajo `docs/`; cero archivos fuera; 10.747 adiciones y cero eliminaciones. La rama estaba 345 commits por delante y cero por detrás de `main`; no había checks, reviews ni hilos inline publicados. Tras incorporar este informe, el total sube a 72 informes y 94 archivos; consultar los metadatos vivos de PR para el conteo exacto de adiciones.

Se revisaron también los tres repositorios instalados: el repositorio privado Spore mantiene su subárbol de audio fuera de `main` (29.771 archivos verificados en el árbol aislado); C.I.S.P.P.H. permanece como repositorio académico independiente con una sola rama y sin PR; Ecos conserva sus límites de generación y alcance. No se copiaron assets, no se modificaron repositorios de referencia ni código del juego.

**Estado:** el pendiente estructural de las ocho ramas alternativas y la actualización del inventario quedan atendidos a nivel de refs, commits y árboles. Esto no significa que todas las variantes estén validadas funcionalmente ni aprueba integración; siguen pendientes revisión semántica, ejecución de pruebas y aceptación del PO.
### 14.116 Actualización de fuente S46 para el Gran Evento de Oxidación (CC-48) (22-dic-2026)

Informe principal: [ACTUALIZACION_S46_GRAN_EVENTO_OXIDACION_2026-12-22.md](auditorias/ACTUALIZACION_S46_GRAN_EVENTO_OXIDACION_2026-12-22.md).

Se recuperó una revisión abierta y reciente: Crockford et al. (2026), *Revisiting the greatness of Earth’s great oxidation*, *Communications Earth & Environment* 7, 348, publicada el 17-abr-2026, DOI 10.1038/s43247-026-03518-8. El artículo resume un inicio de la primera subida atmosférica de O₂ estimado aproximadamente entre 2.501 y 2.426 Ma, con acumulación de oxígeno libre alrededor de 2,45 Ga; la magnitud, trayectoria y final del GOE siguen sin consenso y los registros locales no deben extrapolarse automáticamente a toda la atmósfera.

Se corrigió la asignación de la matriz: **S46 corresponde a CC-48 (GOE), no a CC-46**. CC-46 es estromatolitos/S44; CC-47 es fotosíntesis oxigénica/S45. Se actualizaron la matriz `MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md` y el informe temático CC-45–CC-55 para que reflejen la cronología y los límites de la revisión de 2026.

Fuentes complementarias: Ostrander et al. (2021), *Earth’s First Redox Revolution*, DOI 10.1146/annurev-earth-072020-055249; Fakhraee & Planavsky (2024), modelo dinámico de oxigenación, DOI 10.1038/s41467-024-51042-0.

**Estado:** S46 deja de estar pendiente de una cita especializada. La verificación de cifras/proxies concretos fila por fila, la revisión bibliográfica completa de CC-01–CC-55 y la aprobación del PO siguen pendientes. No se modifica `CONTENIDO_CIENTIFICO.md`, `main` ni el código del juego.
### 14.117 Auditoría de comentarios de PR #63 y sincronización de Trello (22-dic-2026)

Informe: [AUDITORIA_COMENTARIOS_PR63_Y_SINCRONIZACION_TRELLO_2026-12-22.md](auditorias/AUDITORIA_COMENTARIOS_PR63_Y_SINCRONIZACION_TRELLO_2026-12-22.md).

Se revisaron los 43 comentarios generales de PR #63: 43/43 del propietario, rango 21-dic-2026 05:15:43–16:56:31 UTC; seis URLs `github.com`; doce SHA completos, los doce válidos. No se encontraron imágenes ni adjuntos multimedia dentro de comentarios; cero reviews y cero hilos inline. El estado combinado del head consultado no devolvió check-runs.

El tablero Trello «Ecos del Cosmos» tiene 66 tarjetas: 56 abiertas, 10 archivadas, ninguna completada; listas: Bandeja 1, Por investigar 42, Por decidir 8, En progreso 2, En revisión 3 y Archivado 10. Se consultaron adjuntos en 66/66 tarjetas: cero adjuntos de Trello. El historial de actividad global contiene dos comentarios, ambos en DOC-COLMENA-001; las otras 65 tarjetas no tienen comentarios. Los documentos se referencian en descripciones y enlaces.

Se creó un registro de sincronización para corregir datos antiguos en ocho tarjetas: AUD-001, AUD-002, AUD-017, AUD-030, AUD-049, AUD-050, AUD-056 y DOC-COLMENA-001, preservando los bloques históricos y sus estados. Ninguna tarjeta fue cerrada, completada, movida ni archivada.

**Límites:** esto no equivale a revisar semánticamente los comentarios/reviews/artefactos de las 62 PR ni los adjuntos de todos los repositorios/ZIP históricos. El resto de la sincronización completa del tablero continúa abierta; A-006 no está cerrada. PR #63 sigue abierta/en borrador; no se modifica `main` ni código.
### 14.118 Auditoría global de comentarios, revisiones, CI y artefactos de PR #1–#63 (23-dic-2026)

Informe: [AUDITORIA_GLOBAL_COMENTARIOS_REVIEWS_CHECKRUNS_PR1_63_2026-12-23.md](auditorias/AUDITORIA_GLOBAL_COMENTARIOS_REVIEWS_CHECKRUNS_PR1_63_2026-12-23.md).

Se revisaron las 62 PR existentes (#1 y #3–#63). Hay 61 abiertas y una cerrada/fusionada (#47), que fue fusionada a una rama de trabajo y no a `main`. Las listas específicas devuelven **0 reviews formales y 0 hilos inline** en 62/62 PR.

El hilo general contiene **48 comentarios** en cinco PR: #9 (1), #15 (1), #25 (1), #31 (2) y #63 (43). Todos figuran publicados por `SrMrLDavid`. Se conserva especialmente la regla del PO en #15: una autorización general de escritura no activa la implementación de ChatGPT; hace falta el aviso explícito «ya es tu turno». #9 registra decisiones científicas R-01/R-02; #31 conserva la revisión ChatGPT y la respuesta/correcciones reportadas por Claude, con validación física/visual aún pendiente.

El barrido de check-runs sobre los 62 SHA heads encontró **14 check-runs en nueve PR**: 11 éxito, 2 cancelados y 1 fallo. Los heads con ejecución son #39, #46, #47, #50, #55, #56, #59, #60 y #62. Las otras 53 PR no tienen check-runs publicados en el head consultado. #61 no tiene check-run en su head actual; sí hay dos éxitos sobre el SHA de código anterior `8ca05be…`, y la comparación demuestra que los commits hasta `59a3800…` modificaron únicamente documentación.

El artefacto visual de #39 (`menu-visual-1280x720`, ID 17338871195) contiene `menu_1280x720.png` y `opciones_1280x720.png`; ambas son capturas estáticas. La pantalla de opciones identifica `llvmpipe`, renderizado por software. Esto no prueba rendimiento en Radeon/Moto G54, navegación, audio ni aceptación física.

#62 conserva un fallo de Actions en SHA `3833f25f…`: `TorusMesh.radial_segments` inválido en `cinematica_inicio.gd:251` y fallo de registro de cuerpos orbitales. El workflow omite pruebas posteriores y no genera paquete ni artefactos. Esta evidencia bloquea la puerta de aceptación 010A; 010B permanece bloqueada.

**Límites:** la auditoría cubre comentarios generales, listas de reviews/hilos inline, check-runs asociados a los SHA heads y el artefacto visual identificado. No equivale a una revisión semántica profunda de los 62 diffs, no convierte pruebas headless en validación física y no reemplaza la aceptación del PO. No se modifica `main`, código ni recursos.
### 14.119 Reconciliación de autoridad ORIGIN, numeración de entradas y fuentes históricas (23-dic-2026)

Informe: [RECONCILIACION_AUTORIDAD_ORIGIN_ENTRADAS_DOCUMENTOS_MAIN_PR1_PR33_2026-12-23.md](auditorias/RECONCILIACION_AUTORIDAD_ORIGIN_ENTRADAS_DOCUMENTOS_MAIN_PR1_PR33_2026-12-23.md).

Se contrastaron los documentos de autoridad de `main` con la rama histórica `docs/memoria-y-coordinacion`, PR #14 y el árbol acumulado de PR #33. Se confirma que `ORIGIN_001.md` y `REGISTRO_DE_VERSIONES.md` de `main` conservan 13 entradas (012 integración, 013 validación), mientras que la rama histórica registra 14 tras la aprobación PO D-23 del 13-dic: 012 editor, 013 integración, 014 validación. D-23 es una decisión explícita y no debe reducirse a una propuesta; sin embargo, PR #1 sigue abierta/en borrador y no está integrada. No se toca `main` ni se fusionan PR por inferencia.

El comentario del PO de 16-dic refina el editor como libertad guiada por variación heredable y linaje, desbloqueado tras la primera división exitosa. Concepto aprobado no equivale a implementación o contrato técnico cerrado.

También se vuelve a confirmar C-05: `README.md` de `main` aún dice que el juego combina 2D/2.5D/3D, mientras que `CONTEXTO_MAESTRO.md` histórico y `HOJA_DE_RUTA.md` describen un solo juego en 3D real. `HISTORIA.md` registró la necesidad de actualizar README, pero el texto actual no refleja esa nota; queda pendiente de sincronización autorizada.

Las bitácoras `PROGRESO.md` raíz (EON 001–011) y `docs/PROGRESO.md` (EON 012) forman una sola secuencia histórica EON; no son el progreso vivo de ORIGIN. `ESTADO.md`, `TAREAS.md` e `HISTORIA.md` de la rama histórica son snapshots de diciembre y no deben tratarse como estado actual sin contraste.

Al preparar este informe no se había localizado la fuente primaria de la referencia a Entrada 021 comunicada posteriormente por el PO. La búsqueda ampliada encontró una **GENESIS Entrada 021 histórica** en el maestro consolidado 1.6 (14-oct-2026), descrita como extracción del subsistema HUD. Ese hallazgo no demuestra que sea la misma Entrada 021 del seguimiento posterior ni la convierte en una entrada ORIGIN. La distinción se desarrolla en §14.120.

**Estado:** la divergencia 13/14 y la contradicción README/visión quedan reconciliadas como hallazgos con autoridad y procedencia identificadas; siguen pendientes la decisión del PO sobre sincronización a la fuente activa, la localización versionada de Entrada 021 y la actualización derivada de snapshots históricos. No se sobrescriben fuentes.
### 14.120 Anclaje histórico de Entrada 021 GENESIS y distinción frente a ORIGIN (23-dic-2026)

Informe: [ANCLAJE_HISTORICO_ENTRADA_021_GENESIS_Y_DISTINCION_ORIGIN_2026-12-23.md](auditorias/ANCLAJE_HISTORICO_ENTRADA_021_GENESIS_Y_DISTINCION_ORIGIN_2026-12-23.md).

Se localizó la fuente primaria histórica: `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`, SHA `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`, versión consolidada 1.6, corte 14-oct-2026 después de Entrada 023. El índice y el cuerpo identifican GENESIS Entrada 021 como «primera extracción del subsistema HUD» desde Entrada 020, con `interfaz_hud.gd`, wrappers de compatibilidad y pruebas solicitadas. Entrada 022 es una misión opcional; Entrada 023 recupera la asignación de parqueadero.

El maestro indica que Entrada 021 estaba preparada y revisada estáticamente; la confirmación posterior del creador se conserva como comunicación general, no como prueba física detallada ni validación auditiva. El documento de octubre distingue además la misión ficticia de la escena demo independiente C.I.S.P.P.H.

**Distinción obligatoria:** la GENESIS Entrada 021 histórica está anclada; el número 021 que el PO comunica en seguimiento posterior puede pertenecer a otra secuencia y no se ha demostrado que sea el mismo identificador. No sumarlo a ORIGIN 001 ni usarlo para renumerar sus entradas. En tablas futuras se debe mostrar la generación junto al número.

Las versiones 1.5 y 1.6 del maestro se conservan como fuentes separadas; `SHA256.txt` lista los artefactos. No se sobrescriben respaldos ni se modifica código.
### 14.121 Variantes de documentos maestros GENESIS, copias exactas y manifiesto SHA256 (23-dic-2026)

Informe: [INVENTARIO_VARIANTES_DOCUMENTOS_MAESTROS_GENESIS_HASHES_Y_COPIAS_2026-12-23.md](auditorias/INVENTARIO_VARIANTES_DOCUMENTOS_MAESTROS_GENESIS_HASHES_Y_COPIAS_2026-12-23.md).

Se compararon los registros maestros 1.5 y 1.6, las dos variantes del documento conceptual, el registro de desarrollo duplicado y `archivo/GENESIS/SHA256.txt`. El maestro 1.6 (SHA `2e1795b8…`) es el corte posterior a Entrada 023; la copia 1.5 (SHA `0b041e7c…`) se conserva como snapshot anterior. El v1.6 contiene la secuencia GENESIS 021 (extracción HUD), 022 (expedición) y 023 (asignación de puesto).

Se confirma una identidad que podía confundirse: `docs/Ecos_del_Cosmos_concepto_completo.txt` (SHA `47b011a1…`) es copia exacta de `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`, y **no** del archivo de igual basename `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt` (SHA `f84617a4…`). El archivo con sufijo `29` lleva encabezado interno de versión consolidada 1.0; el sufijo no se interpreta como versión 29. `docs/Registro_de_Desarrollo_001.md` y su copia bajo GENESIS también comparten SHA blob `f07e2a3f…`.

`archivo/GENESIS/SHA256.txt` lista cuatro documentos y cuatro ZIP históricos. Sus hashes SHA-256 son distintos del Git blob SHA; el manifiesto sirve para integridad de los artefactos archivados y no como prueba funcional. No se sobrescriben ni eliminan variantes.

**Acceso directo a las fuentes archivadas:**
- [Archivo de generaciones](../archivo/README.md)
- [Manifiesto SHA256 de GENESIS](../archivo/GENESIS/SHA256.txt)
- [Registro maestro GENESIS 1.6, posterior a Entrada 023](../archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt)
- [Registro maestro GENESIS 1.5, copia de proyecto Entrada 023](../archivo/GENESIS/proyecto_entrada_023/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt)
- [Concepto histórico, variante sin sufijo 29](../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt)
- [Concepto histórico, variante con sufijo 29](../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt)
- [Registro de Desarrollo 001 archivado](../archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md)
- [Copia de consulta del registro en docs](Registro_de_Desarrollo_001.md)
### 14.122 Mapa de trazabilidad entre documentos de diseño, requisitos ORIGIN 001 y evidencia (23-dic-2026)

Informe: [MAPA_TRAZABILIDAD_DOCUMENTOS_DISENO_REQUISITOS_ORIGIN001_2026-12-23.md](auditorias/MAPA_TRAZABILIDAD_DOCUMENTOS_DISENO_REQUISITOS_ORIGIN001_2026-12-23.md).

El mapa relaciona 16 documentos de diseño/plan/arquitectura/inventario con las entradas ORIGIN, requisitos, evidencia en `main` y auditorías de brechas. Entre los vínculos centrales: `DISENO_PROTOCELULA` + `NECESIDADES_CELULARES` → datos 002 y sistemas 010/011; `DISENO_CONTINUIDAD_ESCALAS` → cinemática/selector 008–010; `CALIDAD_VISUAL_Y_RENDIMIENTO` → puerta de plataforma 004 y calidad de cada entrada; recursos/repositorios/créditos → autorización, licencia y prueba antes de reutilizar.

Se destacan cuatro límites de autoridad: los rótulos «Entrada 004/007» de documentos antiguos no identifican por sí solos una generación; la lista gráfica de Compatibility en `CALIDAD_VISUAL_Y_RENDIMIENTO.md` se basa en documentación Godot 4.5 y declara pendiente su validación en 4.7.2/teléfono; `ESTILO_Y_PORTABILIDAD.md` mantiene una formulación visual anterior mientras la dirección artesanal de diciembre sigue siendo propuesta; e inventarios de recursos/repositorios no autorizan por sí mismos copiar archivos ni afirman que los sistemas estén implementados.

El grafo no sustituye las fuentes y no convierte requisitos de diseño en funciones completadas. La implementación, las pruebas por SHA, la validación física y la aceptación del PO permanecen como estados separados.
### 14.123 Auditoría de Compatibility en Godot 4.7 frente a la tabla antigua 4.5 (23-dic-2026)

Informe: [AUDITORIA_COMPATIBILITY_GODOT_45_VS_47_Y_VERSION_OBJETIVO_2026-12-23.md](auditorias/AUDITORIA_COMPATIBILITY_GODOT_45_VS_47_Y_VERSION_OBJETIVO_2026-12-23.md).

`CALIDAD_VISUAL_Y_RENDIMIENTO.md` citaba documentación Godot 4.5 y marcaba SSAO como no disponible en Compatibility. La tabla oficial de Godot 4.7 sí marca SSAO como soportado; la clasificación documental está obsoleta. El resto de capacidades comparadas (SSR, SDFGI, niebla volumétrica, DOF, subsurface, decals, FXAA/TAA, compute shaders y proyectores) coincide en lo esencial.

Godot 4.8 se publicó como estable el 10-dic-2026; el archivo oficial mantiene Godot 4.7.2 stable (18-ago-2026). El proyecto sigue fijado en 4.7.2: la auditoría no cambia versión ni código. SSAO debe corregirse como característica disponible en el renderer, pero su coste/calidad en la Radeon HD 4300/4500 y Moto G54 no está medido.
### 14.124 Revalidación final del grafo de enlaces y backlinks a los documentos principales (23-dic-2026)

Informe actualizado: [VERIFICACION_ENLACES_BIDIRECCIONALES_COLMENA_2026-12-22.md](auditorias/VERIFICACION_ENLACES_BIDIRECCIONALES_COLMENA_2026-12-22.md).

Se revalidó el árbol de PR #63 tras §§14.122–14.123. El árbol contiene 357 entradas/322 archivos y no está truncado. La Colmena enlaza **80/80 informes**; los 80 informes devuelven al índice; no hay enlaces fantasma ni informes huérfanos. Los enlaces locales de Colmena son **118 apariciones, 110 destinos únicos, cero destinos ausentes**.

Los **20/20 documentos principales bajo `main/docs`** contienen el backlink en la rama propuesta `docs/documento-colmena-auditoria-20261220`. En `main` se verificó **0/20** backlinks: esos cambios siguen siendo parte de PR #63, no están integrados ni aprobados. Los ocho enlaces del archivo GENESIS añadidos en §14.121 existen en las rutas exactas. `docs/COLMENA.md` tiene 1.965 líneas y 214.249 caracteres a este corte.

**Interpretación:** el grafo está completo en la rama documental propuesta, no en `main`. La verificación estática de rutas no sustituye lectura semántica, validación de fuentes externas, pruebas de runtime ni aceptación del PO.
### 14.125 Auditoría del tablero Trello: metadatos, estados y conexiones documentales (23-dic-2026)

Informe: [AUDITORIA_TABLERO_TRELLO_METADATOS_RELACIONES_2026-12-23.md](auditorias/AUDITORIA_TABLERO_TRELLO_METADATOS_RELACIONES_2026-12-23.md).

El tablero «Ecos del Cosmos» contiene 66 tarjetas: 56 abiertas y 10 archivadas, distribuidas en seis listas (Bandeja 1, Por investigar 42, Por decidir 8, En progreso 2, En revisión 3 y Archivado 10). Ninguna aparece completada. Las 56 tarjetas abiertas tienen etiqueta, pero ninguna tiene miembro asignado ni fecha límite; el tablero no define campos personalizados.

OPS-001 conserva una checklist con 5/8 criterios completos y 3/8 pendientes: completar prioridad/dependencias/aceptación, enlazar PR/rama/commit/archivo cuando exista y revisar duplicados/históricos sin borrar información única. Hay una checklist en OPS-001, cero adjuntos en 66/66 tarjetas y dos comentarios, ambos en DOC-COLMENA-001. Durante la revisión se añadieron enlaces fuente directos a 40 tarjetas.

**Estado:** inventario y conexiones documentales registrados; sincronización operativa de Trello incompleta. No se inventan responsables ni fechas y no se marcan tarjetas como terminadas por inferencia.

### 14.126 Refresco de Colmena, repositorios y tablero — 24-dic-2026

Informe: [AUDITORIA_REFRESCO_COLMENA_REPOS_TRELLO_2026-12-24.md](auditorias/AUDITORIA_REFRESCO_COLMENA_REPOS_TRELLO_2026-12-24.md).

Se reconsultaron los tres repositorios relacionados y sus árboles: Ecos-del-Cosmos/main (273 entradas; 240 archivos/33 carpetas), biblioteca Spore/main (50.565; 49.996/569), rama Spore study (50.581; 50.010/571) y CISPPH/main (155; 137/18). El árbol de `carga/referencias-spore-p1-p2` devolvió respuesta truncada (56.517 entradas visibles); no se certifica su total. Los conteos son estructurales, no lectura ni validación de todos los archivos.

Se confirmó el censo de 97 ramas y 62 PR del repositorio principal (61 abiertas y una cerrada/fusionada a una rama de trabajo, no a main). PR #63 sigue abierta/en borrador, base main. Antes de añadir este informe, PR #63 tenía 103 archivos modificados, 11.859 adiciones y cero eliminaciones; todos bajo `docs/`. Tras esta actualización, PR #63 tiene 104 archivos modificados, 11.971 adiciones y cero eliminaciones; todos siguen bajo `docs/`. No se modifica main ni código.

**Hallazgo corregido:** el árbol de la rama documental contenía 81 informes bajo `docs/auditorias/`, pero la Colmena enlazaba 80. Faltaba el índice hacia `AUDITORIA_TABLERO_TRELLO_METADATOS_RELACIONES_2026-12-23.md`, que ya tenía backlink y declaraba §14.125. Se incorpora §14.125 para ese informe y §14.126 para esta auditoría. La verificación posterior confirmó 82/82 informes enlazados desde Colmena, 82/82 con enlace de retorno, 121 enlaces locales fuera de ejemplos en código, 112 destinos únicos y cero rutas ausentes; se mantienen los 20/20 backlinks de los documentos principales en esta rama.

El tablero conserva 66 tarjetas (56 abiertas, 10 archivadas); ninguna abierta aparece completada. El informe §14.125 detalla etiquetas, responsables, fechas, checklist OPS-001 y conexiones. La sincronización operativa continúa incompleta.

**Límites y bloqueos:** la auditoría semántica completa de 62 diffs/97 ramas, estudio profundo de formatos Spore, validación científica fila por fila, pruebas físicas/auditivas y aceptación del PO siguen pendientes. 010A no está aceptada; 010B permanece bloqueada. No declarar Colmena 1.0 completa ni reanudar implementación por inferencia.


### 14.127 Auditoría de continuidad 010A.6.2 y corrección de TorusMesh (25-dic-2026)

Informe: [AUDITORIA_CONTINUIDAD_010A_6_2_Y_FALLO_TORUSMESH_2026-12-25.md](auditorias/AUDITORIA_CONTINUIDAD_010A_6_2_Y_FALLO_TORUSMESH_2026-12-25.md).

Se reanudó la revisión de PR #62, hija de #61. El empaquetado anterior (run 50663620548) falló en la prueba de fases por asignar `radial_segments` a `TorusMesh`; la documentación oficial enumera `ring_segments` como propiedad válida. Se corrigió la asignación en `cinematica_inicio.gd` dentro de la rama de PR #62 (commit `1026faf5b7d56404571c13288be01ac642357c8f`), sin tocar `main`.

Sobre ese head se iniciaron tres workflows: headless run 51800065764, render run 51800065793 y paquete fuente run 51800065830. Actualización: el workflow headless run 51800065764 terminó en success: importación, pruebas dirigidas, 34 comprobaciones de entrada, batería funcional/UI, diagnósticos estrictos y audio estricto pasaron; audio con Fallos: 0 y cierre normal. El workflow de paquete run 51800065830 terminó en success. ZIP fuente: 274 archivos, validación unzip -t correcta; SHA exacto `1026faf5b7d56404571c13288be01ac642357c8f`; SHA-256 del ZIP `0052ec18bcdaafebd1d10aa8c731449a45f6119c579637b222557ba185b7d670`; artefacto 17853657770 (expira 24-ene-2027). El render run 51800065793 había completado menú/carga y seguía con apertura/microcinemática; falta inspeccionar las capturas antes de ofrecer el ZIP al PO.

Límites: CI virtual no certifica Windows/Radeon antigua/Moto G54, tacto físico ni calidad auditiva. 010A sigue sin aceptación; 010B bloqueada.



### 14.128 Observación del PO sobre linaje microbiano y propuesta narrativa del recipiente (25-dic-2026)

Informe: [PROPUESTA_MISTERIO_ORIGEN_RECIPIENTE_Y_OBSERVACION_MICROORGANISMOS_2026-12-25.md](auditorias/PROPUESTA_MISTERIO_ORIGEN_RECIPIENTE_Y_OBSERVACION_MICROORGANISMOS_2026-12-25.md).

Tras probar la candidata 010A en Godot 4.7.2, el PO informa que la apertura y el recorrido general coinciden con lo esperado. Señala que los microorganismos/células que aparecen tras la división parecen permanecer pegados al organismo controlado y que su propósito no resulta claro. La inspección de `microbios.gd` aclara que la población ambiental implementada (3–8 individuos) solo deriva y reacciona a los pulsos; no come ni se reproduce. La inspección adicional de `escena_celula.gd` confirma que la división crea dos objetos `Criatura`, pero `_actualizar_visual_hijas()` los mantiene junto al jugador mediante posiciones calculadas desde `sim.pos` y desplazamientos sinusoidales; no tienen IA, objetivos ni autonomía. La observación del PO queda así explicada por el código, no solo como una impresión visual. Se proponen criterios de autonomía, linaje, herencia y conducta ecológica para diseño posterior, sin modificar la candidata 010A.

Se registra también la idea del PO de una manzana encerrada en un recipiente: tras una descomposición de duración inconcebible, al abrirlo aparece algo que parece una manzana completa. Se desarrolla como misterio del origen —ciclo, memoria de patrones o percepción incompleta— y se distingue expresamente de una afirmación científica literal. La propuesta queda **no canónica** hasta estudiar la historia antigua que el PO buscará y recibir su aprobación.

La prueba física general de 010A se considera reportada como satisfactoria, pero no equivale a aceptación formal. No se inicia 010B. La auditoría global de archivos, ramas, PR y referencias de los repositorios sigue abierta; esta conexión no se presenta como cierre de Colmena 1.0.


### 14.129 Reordenación de prioridades y matriz de aceptación 010A → 010B → Entrada 011 (25-dic-2026)

Informe: [2026-12-25_replanificacion_entrega_010A_010B_y_relevo_011.md](reportes/2026-12-25_replanificacion_entrega_010A_010B_y_relevo_011.md).

El PO propone priorizar el desarrollo del juego y mantener GitHub, Colmena y Trello como soporte continuo de segundo plano. Se adopta el principio: implementar/probar/corregir en primer plano; registrar cambios, decisiones, evidencias y tareas por hitos sin abandonar trazabilidad, backups ni aprobación del PO.

Se recupera el plan original: 010A.1 identidad visual; 010A.2 componentes UI; 010A.3 menú/opciones/pausa/partidas; 010A.4 fondos/carga/transiciones; 010A.5 cámara/cinemática; 010A.6 integración/pruebas/entrega. 010A.6.1 y 010A.6.2 son subdivisiones de integración. No existía una secuencia oficial 010C–010X; no se inventa. Entrada oficial 010 sigue siendo Mundo celular y 011 Célula y etapa; 010A/010B son subentregas internas.

La matriz de aceptación se amplía para incluir navegación y persistencia completa, carga/transiciones, apertura omitible, legibilidad orbital, impacto con transformación/acreción visible, protocélula, audio escuchado en hardware, compatibilidad/rendimiento físico y paquete reproducible. La CI verde y la revisión Linux/Xvfb no certifican Windows en Radeon antigua ni Moto G54. El PO ha abierto y recorrido el ZIP 010A y reporta funcionamiento general esperado, pero todavía no ha probado todos los bloques de la guía ni ha dado aceptación formal. La observación de descendientes sin autonomía se documenta como limitación biológica actual y requisito de 010B, sin iniciar esa entrega.

El plan anterior contemplaba un relevo, ahora ampliado con inventario de APIs/escenas/datos, contratos de guardado y compatibilidad, matriz de propiedad, sistemas terminados/parciales, pruebas por SHA, riesgos y tareas iniciales para Claude. Claude sigue pausado; 010B no comienza hasta la aceptación expresa de 010A y el relevo a Entrada 011 requiere autorización del PO. No se fusiona ni modifica main.


### 14.130 Investigación del editor de organismos y eje morfogenético (25-dic-2026)

Informe: [INVESTIGACION_EDITOR_ORGANISMOS_EJE_MORFOGENETICO_Y_LOCOMOCION_2026-12-25.md](auditorias/INVESTIGACION_EDITOR_ORGANISMOS_EJE_MORFOGENETICO_Y_LOCOMOCION_2026-12-25.md).

Se recupera la decisión previa I-019: editor inmersivo para esculpir cuerpo, colocar partes, usar ADN/presupuesto como restricción, probar capacidades físicas y observar generaciones, linaje y mutaciones ambientales. Se confirma que anatomía, genoma, locomoción, animación procedural, herencia y editor ya estaban previstos para 010B; la nueva propuesta no crea una fase oficial ni altera la puerta de aceptación de 010A.

Se registra el concepto provisional de **eje morfogenético**: una estructura abstracta para organizar forma, simetría, módulos, inserciones y movimiento, sin imponer columna vertebral a todos los seres. En microorganismos puede ser centro celular/polos/simetría; en organismos blandos una cadena flexible; en organismos rígidos ejes y articulaciones; en formas ramificadas o coloniales un grafo anatómico.

Se añaden como referencias externas los repositorios daniellochner/creature, Dev-Sona/Creature-Creator, Revolutionary-Games/Thrive, idlerunner00/procedural-pixel-creatures y BaconEggsRL/procedural-animation. Se corrige la atribución de licencias: daniellochner/creature muestra GPL-3.0, mientras el fork Dev-Sona muestra MIT; Thrive contiene licencias por componentes y no debe tratarse como una única licencia universal. Ningún código o activo externo queda autorizado para incorporación automática. Revisar licencia por archivo, dependencias, plataforma y coste antes de reutilizar.

Dirección de diseño: modo evolución/juego, modo editor/evolución, laboratorio de pruebas y modo linaje; cada rasgo debe tener capacidad, coste y contrapartida, y la anatomía debe alterar comportamiento real. Priorizar GDScript, Godot 4.7.2 y soluciones ligeras; C#/.NET o GDExtension solo tras justificar compatibilidad y rendimiento. Esta investigación es insumo futuro de 010B, no implementación actual ni canon cerrado.


## 14.131 — Replanteamiento de la cinemática de origen, acreción e impactos (25-dic-2026)

- Informe: [REPLANTEAMIENTO_CINEMATICA_ORIGEN_UNIVERSO_ACRECION_IMPACTOS_Y_HABITABILIDAD_2026-12-25.md](auditorias/REPLANTEAMIENTO_CINEMATICA_ORIGEN_UNIVERSO_ACRECION_IMPACTOS_Y_HABITABILIDAD_2026-12-25.md).
- El PO señala que la cinemática actual no deja distinguir qué cuerpos chocan, si hay destrucción real, cómo se transfiere la masa ni cómo el planeta final recupera su forma y adquiere condiciones ambientales.
- Diagnóstico del código: cuerpos ocultados al impacto, onda/partículas, escala del cuerpo central y capa fundida que se desvanece; la primera acreción de ocho fragmentos es solo una representación artística simplificada, no simulación planetaria.
- Ciencia: acreción de polvo/guijarros → planetesimales → embriones; los impactos pueden fusionar, erosionar, ser rasantes, formar discos de escombros o producir disrupción y reacreción. No todos los choques destruyen cuerpos; el impacto gigante es la hipótesis principal del origen de la Luna, con detalles aún investigados.
- Propuesta: separar modelo determinista de evento, presentación visual, contabilidad de masa simplificada y gravedad radial/orbital de escombros. Hacer legible el objetivo, impactor, contacto, deformación, destino de masa, reacreción, diferenciación y enfriamiento.
- Habitabilidad es potencial condicionado por masa, gravedad, composición, órbita, energía recibida, atmósfera, volátiles/agua, geología y evolución; no se determina por el color de superficie.
- Auditoría preliminar de Jummit Destruction Plugin, Terabase Voxel Destruction, ZachAR3 Destructibles-CSharp y Venorrak Gravity Fields. No se integra ningún addon todavía; preferencia por prototipo GDScript ligero y pruebas aisladas.
- La nueva apertura podrá mostrar universo/semilla distintos y sembrar pistas del misterio de la manzana encerrada sin canonizar su explicación.
- Estado: propuesta no canónica; PR #62 y 010A siguen en trabajo/validación; 010B permanece bloqueada hasta aceptación explícita del PO.



### 14.132 Ecos físicos, animación procedural e IK sensible al entorno (25-dic-2026)

Informe: [PROPUESTA_ECOS_FISICOS_ANIMACION_PROCEDURAL_IK_2026-12-25.md](auditorias/PROPUESTA_ECOS_FISICOS_ANIMACION_PROCEDURAL_IK_2026-12-25.md).

El PO informa que las ondas/sonidos actuales de los ecos resultan molestos en las pruebas: no basta con destellos y tonos estridentes/repetitivos. Solicita que el eco sea un fenómeno del mundo que interactúe con su medio y receptores. En aire, la onda de presión puede ser casi invisible y percibirse por polvo, partículas, vegetación, telas o membranas que reaccionan; en agua puede mostrarse mediante refracción, gradientes, partículas, reflexión y dispersión. Una distorsión transparente y tenue se reserva para eventos donde aporte legibilidad, no como aro brillante permanente.

En organismos, la perturbación debe propagarse por la membrana, deformarla localmente y recuperar su forma con amortiguación. La respuesta depende de elasticidad, tamaño, orientación, estado y sensibilidad; no debe ser un destello aislado ni desplazar al organismo sin justificación energética. La capa de simulación (fuente, propagación, medio, receptores e interacción) debe ser independiente de la presentación visual/sonora.

Se propone una arquitectura ligera y determinista para Godot 4.7.2 Compatibility: fuentes parametrizadas, frentes de onda de bajo coste, atenuación/reflexión simplificadas, consultas espaciales, respuestas locales, pooling, LOD y límite de eventos activos. La mezcla sonora debe evitar tonos puros repetidos, limitar concurrencia, variar de forma controlada y ofrecer reducción/atenuación accesible sin ocultar información jugable.

Se registra además la intención de desarrollar animación procedural sensible al entorno e IK según la anatomía: deformación de membrana/cilios/pseudópodos para microorganismos; cadenas flexibles para cuerpos blandos; IK de apoyos y contacto para organismos articulados; grafos para formas ramificadas/coloniales; movimiento de flotación para organismos acuáticos. Motion Matching se considera una técnica opcional futura, no punto de partida ni requisito universal.

Plan propuesto: laboratorio aislado de ondas; membrana reactiva; sistema de señales/mezcla; animación celular; IK en criatura articulada; integración por familias anatómicas. Cada etapa requiere criterios de legibilidad, pruebas con/sin audio, benchmark en Compatibility y validación en Radeon HD 4300/4500 y Moto G54 cuando sea posible. No se ha integrado addon ni código nuevo por esta propuesta.

**Estado:** propuesta de diseño e investigación no canónica; decisiones abiertas al PO. Se relaciona con §14.130 (eje morfogenético), §14.131 (impactos/acreción) y la futura 010B. No cambia el alcance de 010A ni autoriza iniciar 010B. El PO solicita que toda idea, decisión, implementación, error y prueba se registre en GitHub, se conecte con Colmena y se refleje operativamente en Trello. Este principio refuerza la trazabilidad de §1 y §14.129; Trello es índice de tareas, GitHub conserva fuentes y evidencia.


## 14.133 — Validación de 010A.6.2, evidencia visual y paquete candidato (25-dic-2026)

- Informe de auditoría: [VALIDACION_010A6_2_CI_REVISION_VISUAL_Y_PAQUETE_2026-12-25.md](auditorias/VALIDACION_010A6_2_CI_REVISION_VISUAL_Y_PAQUETE_2026-12-25.md).
- PR de desarrollo #62: https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/62; rama `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`.
- Commit validado: `03db0cab30cd7bb6f20e14b580afdf8f0e49f42a`. Se añade luz de relleno desde cámara para que el planeta no quede casi negro durante el enfriamiento.
- Los tres workflows pasan en el mismo SHA: headless run [51835775795](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51835775795), revisión visual run [51835775799](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51835775799), empaquetado run [51835775807](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51835775807).
- Artefacto visual [17868291158](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51835775799/artifacts/17868291158), SHA-256 `aab72d93cfab2480f4d11feca324479ae25df87381e40e37c1041821c73d58ec`. Inspección humana: la captura de 31.5 s vuelve a mostrar el planeta distinguible y no reproduce el fallo casi negro; sin embargo, las ondas esféricas son demasiado grandes/brillantes en la toma del sistema joven y una forma luminosa queda recortada en el borde izquierdo durante la toma del mundo. Esto queda como deuda visual conectada a §14.132/ECO-001, no como defecto ocultado por la prueba de píxeles.
- Paquete fuente: artefacto [17866624985](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51835775807/artifacts/17866624985). ZIP interior `Ecos-del-Cosmos-ORIGIN001-010A-03db0cab30cd.zip`, 274 archivos fuente declarados, SHA-256 `fcf802f78221d05af621d5eb8696cc591fb8ae2634d7a56d5efdd8265cf1e5aa`; `unzip -t` correcto y sin directorios de caché/Git/capturas temporales. Solo fuente, sin ejecutable Windows ni APK.
- El workflow headless incluye importación, pruebas de apertura/traspaso/microcinemática, entrada/dispositivo, funcional/UI, diagnósticos de recursos y aserciones estrictas de cierre de audio. No sustituye escucha real ni medición en hardware del PO.
- Estado: **candidato para prueba del PO; CI verde y ZIP verificado; deuda visual menor pendiente; pruebas físicas y aceptación explícita pendientes**. PR #62 sigue abierta/en borrador; `main` intacta; no fusionar ni iniciar 010B antes de aceptación.


## 14.134 — Iteración visual 010A.6.2: ondas y brumas (25-dic-2026)

- Informe: [ITERACION_VISUAL_010A6_2_ONDAS_Y_BRUMAS_2026-12-25.md](auditorias/ITERACION_VISUAL_010A6_2_ONDAS_Y_BRUMAS_2026-12-25.md).
- A partir de la revisión visual anterior, se reducen los frentes del sistema joven de tres a dos, su velocidad de 26 a 10 unidades/s y su amplitud visual. La intención es que la onda llegue a la región central del sistema sin dominar el encuadre.
- Las brumas de la toma de impacto/mundo reducen tamaño e intensidad para evitar que una forma luminosa periférica compita con el planeta o quede recortada de forma distractora.
- Se amplían las pruebas de `prueba_cinematica_fases.gd` para comprobar cantidad, radio y amplitud de las ondas, además del tamaño de las brumas.
- Commits de desarrollo en PR #62: `6d1f911526ae240be82978673419e8bb6e4dcaf9` (código), `2151bb82f05a61c736ae29088eda2907c5ae4ec5` (pruebas iniciales) y `7c98c0b86c35f5d66febcd42f1dfabbcc60157ef` (ajuste del rango geométrico de prueba).
- **Pendiente:** CI posterior y revisión manual del nuevo artefacto, especialmente 16–19 s y 31.5 s. No se declara resuelto el recorte hasta ver la captura. No cambia el alcance de 010A ni autoriza iniciar 010B; `main` sigue intacta y la aceptación física del PO continúa pendiente.


## 14.135 — Diagnóstico y corrección de la prueba de ondas 010A.6.2 (25-dic-2026)

- Informe: [DIAGNOSTICO_Y_CORRECCION_PRUEBA_ONDAS_010A6_2_2026-12-25.md](auditorias/DIAGNOSTICO_Y_CORRECCION_PRUEBA_ONDAS_010A6_2_2026-12-25.md).
- Las ejecuciones #51845665592 y #51845665601 revelaron dos defectos del test: se asignaba `fase=2` sin activar la visibilidad real con `_mostrar_fase(2)`, y se usaba `float(...)` como constructor inválido en GDScript 4.7.2.
- Corrección de prueba aplicada en PR #62: `2e1452610c4fb9f992305a2787b83a00a27a2bc8`. Se activa la fase mediante el flujo real y se lee el parámetro del shader con variable tipada; no se relajan los umbrales.
- Nuevas ejecuciones para el SHA corregido: headless #51873729513, revisión visual #51873729472 y paquete #51873729471. Estado pendiente al registrar.
- No aceptar 010A ni iniciar 010B hasta tener CI verde, artefacto visual inspeccionado y prueba física/aceptación del PO.


## 14.136 — Revisión del artefacto 010A.6.2 y segundo ajuste de ondas (26-dic-2026)

- Informe: [REVISION_VISUAL_ARTEFACTO_010A6_2_Y_AJUSTE_ATENUACION_ONDAS_2026-12-26.md](auditorias/REVISION_VISUAL_ARTEFACTO_010A6_2_Y_AJUSTE_ATENUACION_ONDAS_2026-12-26.md).
- Se inspeccionaron los artefactos visual y fuente del SHA `2e1452610c4fb9f992305a2787b83a00a27a2bc8`. Ambos ZIP pasan `unzip -t`; el paquete interno incluye `project.godot` y su SHA coincide con `SHA256SUM.txt`.
- La inspección humana de las capturas de 16 y 19 s mostró que el cascarón seguía dominando el encuadre aunque la CI estuviera verde. Se redujo aproximadamente diez veces la amplitud del frente del sistema joven, con máximo 0.045, y se endureció el test a `alfa_onda < 0.05`.
- Código en PR #62: `504087f1ff1ce96574c9a096b15a2475eeb3dcf6`; prueba y HEAD actual: `b62a5ebc6f615556d34b73c59dcfae8bf3247158`.
- Nuevas ejecuciones: visual #51875915132, headless #51875915119 y paquete #51875915204. Pendiente inspeccionar el artefacto nuevo y confirmar los tres resultados.
- No aceptar 010A ni iniciar 010B hasta completar revisión visual, CI y prueba física/aceptación del PO.


### Ampliación de §14.136 — ondas galácticas y de impactos

- La revisión de las capturas restantes detectó cascarones dominantes también en galaxia (7.35 s) e impactos (23–25 s), no solo en sistema joven.
- Se aplica atenuación común más estricta a galaxia e impactos (máximo 0.06), se conserva máximo 0.045 para sistema joven y se reducen los frentes de impactos de tres a dos.
- Pruebas ampliadas a las tres fases: commits `bc37f69c448ee60feb891912837aa451a6d0ca9d` (atenuación y pruebas) y `bb4576c1f858346188454950e1ad47ac3cc042aa` (dos frentes en impactos).
- HEAD actual de PR #62: `bb4576c1f858346188454950e1ad47ac3cc042aa`; validar solo los workflows y artefactos de este SHA antes de dar por resuelto el encuadre.


## 14.137 — Revisión visual y entrega de 010A.6.2 (26-dic-2026)

- Informe: [REVISION_VISUAL_010A6_2_WAVES_IMPACTS_AND_PACKAGE_2026-12-26.md](auditorias/REVISION_VISUAL_010A6_2_WAVES_IMPACTS_AND_PACKAGE_2026-12-26.md).
- Sobre HEAD `bb4576c1f858346188454950e1ad47ac3cc042aa` pasaron headless #51876080589, visual #51876080604 y package #51876080609.
- Artefacto visual #17884245403 íntegro. Paquete fuente #17883763142 íntegro; ZIP interno incluye 294 entradas, manifiesto 274 archivos fuente y SHA-256 interno coincidente con `SHA256SUM.txt`. Es fuente Godot, no ejecutable/APK.
- La inspección de las capturas 23 y 25 s detectó cascarones oscuros gigantes durante impactos pese a CI verde. Se corrigió después de esa inspección: las conchas esféricas de la fase de impactos no se dibujan; se mantiene propagación lógica y el evento se expresa mediante fragmentos, polvo y reacreción. Código `28ef9c5902d7f62964ba0f2cdf516301d1f9740d`; test/HEAD `fb8315626f5396ea8c324c5870e4b14f566e598f`.
- La corrección posterior requiere nueva CI y nuevas capturas sobre el SHA exacto; no atribuirle el éxito de workflows anteriores.
- Pruebas físicas de hardware, audio y rendimiento aún pendientes. 010A no aceptada; 010B bloqueada.


## 14.138 — Modo administrador y consola de pruebas (26-dic-2026)

- Informe: [PROPUESTA_E_IMPLEMENTACION_CONSOLA_ADMIN_PRUEBAS_2026-12-26.md](auditorias/PROPUESTA_E_IMPLEMENTACION_CONSOLA_ADMIN_PRUEBAS_2026-12-26.md).
- Primera integración en rama separada `chatgpt/ORIGIN001-admin-consola-pruebas-20261226`, basada en el HEAD de PR #62; no se mezcla con la revisión visual 010A.6.2.
- Autoload `ConsolaAdmin`, botón solo en escenas compatibles, atajo F10 vía catálogo de controles, clave de sesión y comandos por interfaz de escena.
- Protocélula: completar química, ADN, membrana, división, pulsos, desbloqueo de evolución y aplicación de partes. Cinemática: saltar a las fases 0–5 y omitirla.
- La clave `10127921` se compara mediante SHA-256; es solo una barrera local de comodidad, no seguridad anti-trampas. No usar para cuentas, multijugador ni economía.
- Las etapas futuras aparecen como planeadas y no se pueden abrir hasta tener escenas jugables.
- Prueba nueva: `juego/pruebas/prueba_consola_admin.gd`. Pendiente CI/importación y prueba real de interfaz/comandos. No cambia numeración ORIGIN, no inicia 010B y no toca `main`.

- PR de implementación: [#65](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/65), borrador apilado sobre #62. PR #64 cerrada sin fusionar por convención de ramas/CI. Se incorporó la rama a los workflows visual y de paquete y la prueba de consola al workflow headless; validar SHA final.

- Protección de partidas añadida: al desbloquear la consola se activa `Partida.modo_pruebas`; `Partida.guardar()` se niega a escribir en disco durante el resto de esa sesión, incluso al cerrar la consola. El modo se restablece al reiniciar el juego. Los comandos de progresión no guardan. La prueba verifica este bloqueo sin tocar ranuras.

- Refinamientos: `fase [0-5]` reconstruye fases ya liberadas para volver a inspeccionarlas; la captura visual incorpora acceso y consola desbloqueada; el botón Admin se reubicó para evitar solaparse con HUD/controles; el historial usa contador explícito; comandos de progreso garantizan descendientes visuales incluso en partidas cargadas como completas.

- Validación automatizada completada sobre SHA `9f500c91cf36c93c352b859305ca0ab439d06894`: headless #51886818413, visual #51886818434 y package #51886818411, todos success. Artefacto visual #17887134252 inspeccionado: acceso y consola desbloqueada visibles; botón ya no solapa HUD. Paquete #17887633445 íntegro, 278 archivos fuente, SHA interno `d9dd28b4e81dc69b98ba9cf959e809c2720ce10888064f9e047c395ac8e97411` coincidente con manifiesto. Falta ejecutar manualmente todos los comandos y probar en PC/Moto G54; PR #65 sigue borrador.


## 14.139 — Auditoría de integración: editor, órbitas, cataclismos, linajes y referencias Spore (26-dic-2026)

Informe: [AUDITORIA_INTEGRACION_EDITOR_ORBITAS_CATACLISMOS_LINAJES_Y_REFERENCIAS_SPORE_2026-12-26.md](auditorias/AUDITORIA_INTEGRACION_EDITOR_ORBITAS_CATACLISMOS_LINAJES_Y_REFERENCIAS_SPORE_2026-12-26.md).

El PO informa que continúa probando desde PC y teléfono, y que no ve integrados el editor de criaturas, la autonomía de descendientes, las órbitas claramente diferenciadas, la destrucción/reconstrucción planetaria ni los ecos físicos/ambientales. Se incorpora expresamente PC, móvil, consolas y otros dispositivos compatibles como requisito de arquitectura y aceptación, no como adaptación opcional posterior.

**Hallazgos de código en HEAD `9f500c91cf36c93c352b859305ca0ab439d06894` de PR #65 (rama apilada sobre #62, no main):**
- No existe editor anatómico integrado. `escena_celula.gd` contiene botones de mejoras que aplican partes automáticamente; no permite esculpir cuerpo, colocar/rotar/ajustar partes, simetría, conectores, previsualización y pruebas físicas.
- `_hijas()` crea dos objetos `Criatura` con el mismo genoma; `_actualizar_visual_hijas()` los desplaza con funciones sinusoidales alrededor del jugador. `sim_celula.gd` registra posiciones, no agentes independientes con metabolismo, objetivos, IA, reproducción ni linaje funcional. Son duplicados visuales, no población autónoma.
- `cinematica_inicio.gd` sí asigna a cada protoplaneta distancia, fase, velocidad, excentricidad e inclinación; el defecto percibido se explica por planos casi coplanares e inclinaciones muy pequeñas. Hay que hacer más legibles los planos y trayectorias sin simular N-body completo en móviles.
- El impacto actual crea primero el planeta final; los impactores se ocultan al contacto, hay destello/onda/partículas, el planeta aumenta de escala y se añaden marcas y fragmentos pequeños. No se fractura el cuerpo central ni se reconstruye a partir de restos; no hay contabilidad de masa. Por tanto, no es aún destrucción planetaria ni reacreción real.
- El sistema de ondas requiere una revisión funcional del medio, receptores y deformación de membranas; la presencia de una concha shader no equivale a ecos físicos integrados.

**Referencia visual del PO:** vídeo adjunto de 67,4 s. Se registra como guía de lectura para ruptura extensa, fragmentación, restos distribuidos y transición a un mundo reconstruido. No se copiará el estilo voxel ni recursos del vídeo.

**Catástrofes y origen de partidas:** se propone un catálogo ponderado por semilla y contexto que incluya eventos planetarios, estelares/sistema, galácticos, biológicos, anómalos y eventos de inteligencia/ciencia ficción (p. ej. flota desconocida). Diferenciar extinción parcial, colapso ecológico, esterilización, destrucción de planeta y pérdida de sistema. La materia de un planeta no forma por sí sola una galaxia. La limpieza de bots por rendimiento/LOD nunca debe presentarse como extinción real. Se identifica conflicto semántico pendiente con PR #43: el PO había fijado inicio en planeta sin vida previa; debe decidirse si un mundo sin vida actual puede haber albergado una biosfera remota ya destruida. Se proponen origen primario y renacimiento tras catástrofe como variantes, sin cambiar el canon aún.

**Recurrencia de Poincaré y recipiente:** se corrige la versión viral. El teorema requiere espacio de estados de medida finita y dinámica que preserve la medida; garantiza retorno arbitrariamente cercano para casi todos los estados bajo sus hipótesis, no reconstrucción exacta de una manzana ni un Big Bang dentro de una caja. Los cerebros de Boltzmann son discusiones especulativas de ciertos modelos cosmológicos. El misterio se conserva como ficción/anomalía no canónica hasta aprobación del PO.

**Extracción de referencias Spore:** se consultó el índice maestro, dos estudios y manifiesto de la rama privada `study/01-inventario-y-analisis-inicial`, además de rutas y archivos `.prop_t` concretos. La rama `main` contiene 49.994 archivos gráficos bajo `Spore (Game & Graphics)/`; la rama `carga/referencias-spore-p1-p2` contiene 56.517 entradas en el árbol consultado e incluye `Spore Audio` (5.946 entradas observadas). Se identifican plantillas de editor celular/criatura, rigblocks, conectores, capacidades, gait, animaciones por canales/eventos, VFX/LOD, miniaturas, layouts, mapas de piel y UI. El patrón funcional extraído es: definición de rasgo → plantilla/conectores → geometría/rig → capacidades → animación/gait → audio/VFX → miniatura/UI. No se copian ni importan activos o código propietarios; se reconstruyen sistemas originales y se verifica licencia por recurso.

**Orden y dependencias:** rediseñar primero cinemática/orbitas/impactos y ecos en el alcance 010A no aceptado; preparar especificación de editor y agentes autónomos para 010B sin iniciar esa implementación antes de aceptación formal de 010A; investigar catástrofes y memoria de biosferas como reglas de universo pendientes de decisión. La investigación Spore continúa por lotes, conectando hallazgos con los sistemas propios.

- PR #62: desarrollo 010A.6.2, revisión visual/cinemática, abierta en borrador.
- PR #65: consola Admin, abierta en borrador y apilada sobre #62; no implica editor ni autonomía.
- PR #63: rama documental actual; este §14.139 y el informe quedan conectados aquí.
- PR #38: conserva el estudio inicial de Spore y la matriz de fuentes, pero es documental y no representa integración de recursos.
- PR #43: catástrofes/planetas vírgenes; revisar con la nueva distinción de origen primario/renacimiento.
- PR #44 y §14.130: evolución ramificada, anatomía y editor; especificaciones, no implementación actual.

**Estado:** diagnóstico confirmado y propuesta documentada. No se ha modificado `main`, no se ha fusionado ninguna PR, no se han copiado activos Spore y 010B no se ha iniciado.


### 14.140 — Idea I-030: memoria de biosferas, cataclismos y renacimiento (26-dic-2026)

- Idea: [I-030_MEMORIA_DE_BIOSFERAS_CATACLISMOS_Y_RENACIMIENTO.md](ideas/I-030_MEMORIA_DE_BIOSFERAS_CATACLISMOS_Y_RENACIMIENTO.md).
- El PO propone que algunas partidas puedan comenzar en mundos que tuvieron vida antigua y fueron devastados por sucesos naturales, cósmicos, biológicos, tecnológicos o anómalos; tras grandes escalas temporales, podrían surgir nuevas condiciones y nuevas biosferas.
- La idea diferencia origen primario de renacimiento tras catástrofe, y conserva evidencias descubribles (fósiles, química, capas geológicas, restos orbitales, ruinas o anomalías).
- No se cambia la regla anterior de planeta virgen de PR #43: queda pendiente que el PO decida si “virgen” significa sin vida actual o sin vida en toda su historia.
- Los eventos se ponderan por semilla/contexto y respetan escalas de masa/energía; restos planetarios pueden formar discos, lunas, anillos, meteoritos o material de otros cuerpos, pero no una galaxia.
- Se separa extinción narrativa de LOD/pooling técnico. La optimización de agentes no borra organismos del canon ni genera recursos.
- La relación con el recipiente sellado/recurrencia se mantiene como misterio ficticio, no como afirmación de que una caja produzca un universo.
- Estado: idea en investigación, no canon y no implementada. Se relaciona con §14.139, I-021/I-022 y PR #43.


## 14.141 — Extracción de patrones de repositorios públicos para ecología, IA, animación y terreno (26-dic-2026)

Informe: [EXTRACCION_REPOS_PUBLICOS_ECOLOGIA_IA_ANIMACION_TERRENO_2026-12-26.md](auditorias/EXTRACCION_REPOS_PUBLICOS_ECOLOGIA_IA_ANIMACION_TERRENO_2026-12-26.md).

Se leyeron README, licencias y muestras de código (no solo descripciones) de seis repositorios:
- Artificial Evolution (MIT): energía/hambre/edad/muerte, IDs y linajes, genoma/rasgos, mutación, reproducción y diversidad. Su autoridad Python/NumPy + vista Godot no es portable tal cual; extraer patrones y reconstruir GDScript.
- Genesis (MIT): ejemplo GDScript 2D con energía, sensores, objetivos comida/presa, movimiento, gasto, reproducción y tradeoffs. Orientación Windows/4GB+, no base 3D.
- Beehave (MIT): árboles de comportamiento, blackboard, prioridades, SUCCESS/FAILURE/RUNNING, tick rate y métricas. Candidato a prototipo IA, comparar con FSM/utilidad y medir móvil.
- BaconEggsRL/procedural-animation (MIT): cadenas GDScript y FABRIK con restricciones/anclajes. Los renderizadores curvos dependen de GDExtension C++; binarios inspeccionados Windows x86-64/Web, Android no confirmado. Portar la matemática de cadena, no depender de extensión.
- Hoimar/Planet-Generator (MIT confirmado por LICENSE/README): quadtree esférico de seis caras, LOD, cola de trabajos y origen flotante; README declara pruebas Godot 3.x, requiere port y validación 4.7.2.
- TsokasGit/primitive-voxels-godot (CC0): Marching Cubes, chunks, streaming, densidad/material, cuevas y edición. Candidato futuro para terreno local, no para simulación de colisión planetaria.

No se instaló ni copió código/activos. Los seis candidatos quedan como fuentes de patrones y pruebas aisladas, no como dependencias integradas. Se conectan a §14.139, §14.140, PR #38 y tareas Trello AUD-052, AUD-053 y AUD-059–AUD-061. El objetivo multiplataforma requiere validar cada dependencia y exportación en PC/móvil/consola compatible.


## 14.142 — Historia cósmica procedural, recurrencia y nuevos comienzos (26-dic-2026)

- Estudio: [ESTUDIO_RECURRENCIA_POINCARE_DE_SITTER_Y_REINICIOS_COSMICOS_2026-12-26.md](investigacion/ESTUDIO_RECURRENCIA_POINCARE_DE_SITTER_Y_REINICIOS_COSMICOS_2026-12-26.md).
- Nueva idea: [I-031 — Historia cósmica procedural, catástrofes y nuevos comienzos](ideas/I-031_HISTORIA_COSMICA_PROCEDURAL_CATASTROFES_Y_NUEVOS_COMIENZOS.md).
- Ampliación relacionada: [I-030 — Memoria de biosferas, cataclismos y renacimiento](ideas/I-030_MEMORIA_DE_BIOSFERAS_CATACLISMOS_Y_RENACIMIENTO.md).
- El PO aclara que el “reinicio” no se limita a un planeta con vida antigua: una historia previa puede terminar por sucesos biológicos, planetarios, estelares, galácticos, tecnológicos o anómalos. La partida puede comenzar después de la destrucción, sin importar si había vida antes; la nueva vida puede surgir independientemente. “Resetear un PC” es metáfora de pérdida de organización/vida, no desaparición física de masa y energía.
- Se distingue origen primario, mundo con biosfera extinta, sistema transformado y nuevo sector tras catástrofe de mayor escala. No se fuerza una catástrofe en todas las partidas; la selección depende de semilla y contexto.
- Colisión de dos planetas: el resultado puede ser fusión/acreción, acreción parcial, hit-and-run, erosión, eyección, disco de escombros o disrupción. La masa se reparte entre remanente, material ligado/reacretable, lunas/anillos, restos en órbita estelar y material que escapa; algunos fragmentos pueden convertirse en meteoritos/asteroides o incorporarse a otros cuerpos. No todo vuelve al planeta principal.
- La animación requerida debe mostrar aproximación, contacto, deformación, fractura, eyección, dispersión, disco/nube, reacreción y remanente, con destinos distinguibles para los fragmentos. El planeta final no debe existir visualmente intacto desde el inicio del impacto. Referencia científica de resultados diversos: Gabriel & Cambioni (2023), Stewart & Leinhardt (2019) y Genda et al. (2015).
- Investigación conceptual: recurrencia de Poincaré requiere dinámica que preserve medida y espacio de medida finita; implica retorno a regiones/arbitrariamente cerca bajo hipótesis, no reconstrucción exacta de una manzana. La flecha del tiempo y la baja entropía del pasado son un problema distinto. El mono infinito trata secuencias aleatorias, no trayectorias dinámicas. Los escenarios de recurrencia en de Sitter y los cerebros de Boltzmann dependen de supuestos cosmológicos debatidos; no demuestran que el universo real vaya a reiniciarse ni que un recipiente genere un Big Bang.
- El misterio del recipiente/manzana sigue como ficción/anomalía abierta. No se canoniza una explicación científica.
- Arquitectura propuesta: historial por semilla + estado actual + evidencias descubribles + presentación visual. No simular miles de millones de años en tiempo real; generar un historial compacto determinista y reproducible. Separar el LOD/pooling de organismos de una extinción narrativa.
- Se reafirma el requisito multiplataforma desde el diseño: PC, móviles y consolas compatibles, perfiles de calidad, entradas táctiles/mando/teclado y pruebas físicas por plataforma.
- Estado: investigación e ideas registradas; no implementado. No se modifica la regla vigente de mundo inicial ni el canon hasta decisión expresa del PO. No se modifica `main`, no se fusionan PR y no se inicia 010B.
- Fuentes: Encyclopedia of Mathematics (Poincaré); Cambridge, *Foundations of Statistical Mechanics*; Arovas/UCSD (irreversibilidad y recurrencia); Boddy, Carroll & Pollack (de Sitter y fluctuaciones); Goheer, Kleban & Susskind (de Sitter); Annual Review (impactos gigantes); AGU (presupuestos energéticos); ApJ/IOP (discos de escombros). Enlaces completos en el estudio asociado.


## 14.143 — Protocolo operativo compartido: planificación viva y trazabilidad en paralelo (25-dic-2026)

- Documento canónico: [PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md](PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md).
- Plantilla reutilizable de planificación: [PLANTILLA_PLAN_TRABAJO.md](PLANTILLA_PLAN_TRABAJO.md).
- Aplica a ChatGPT, Claude y cualquier colaborador del proyecto; el PO conserva la autoridad final.
- Establece planificación obligatoria por bloque, responsable, alcance, archivos, dependencias, riesgos y criterios de aceptación; el plan se adapta ante nuevas ideas, investigaciones, errores, pruebas y decisiones sin renumerar entradas ni borrar historia.
- La documentación se produce durante el desarrollo: registrar hitos, cambios, decisiones, fuentes, errores, pruebas y pendientes; al cerrar cada bloque actualizar documento especializado, Colmena, Trello y relevo.
- Distingue idea, investigación, propuesta, decisión, planificación, implementación en rama, integración, prueba automática, revisión visual/auditiva, prueba física y aceptación del PO.
- Consolida reglas de autoridad y resolución de contradicciones, ramas/PR, preservación de `main` y respaldos, separación CISPPH/Spore/Ecos, propiedad intelectual, multiplataforma, criterios de cierre y relevo entre agentes.
- Revisión histórica: existían `GUIA_CHATGPT.md` y `COORDINACION.md` en una rama documental antigua; contenían reglas útiles pero también límites de rol y permisos fechados que ya no describen necesariamente el turno actual. Este protocolo conserva las salvaguardas y establece que prevalece la instrucción explícita más reciente del PO.
- Estado: creado en la rama de PR #63; pendiente de revisión del PO. No modifica código del juego ni `main`. La tarjeta Trello GOV-001 refleja su revisión y adopción operativa.


## 14.144 — Auditoría y plan de corrección 010A.5: órbitas, impactos y reacreción (26-dic-2026)

- Plan técnico y auditoría: [PLAN_REDISENO_010A5_ORBITAS_IMPACTOS_Y_CIERRE_010_2026-12-26.md](planes/PLAN_REDISENO_010A5_ORBITAS_IMPACTOS_Y_CIERRE_010_2026-12-26.md).
- PR de desarrollo afectada: [#62 — 010A.6.2](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/62), rama `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`; SHA de referencia auditado `03db0cab30cd7bb6f20e14b580afdf8f0e49f42a`. Confirmar HEAD antes de editar.
- Se inspeccionó `juego/scripts/vista/cinematica_inicio.gd`: órbitas tienen semiejes/excentricidades/velocidades individuales, pero inclinaciones pequeñas y pistas de presentación semejante; se perciben casi coplanares. Fase de colisión no conserva IDs de los cuerpos mostrados en el sistema joven.
- Impactos actuales son activados por tiempo, no por contacto geométrico. El impactor se oculta; el cuerpo final ya existe; el planeta crece de escala y aparecen partículas/marcas y ocho fragmentos temporales por impacto que regresan y desaparecen. No se ve fractura del planeta, disco de restos persistente ni reacreción del cuerpo principal. Las lunas se crean desde datos separados, no desde los restos del choque.
- Se confirma por código y por comentario de PR #62 que la corrección de ondas/iluminación no resuelve la claridad ni la reconstrucción del impacto. Se mantienen las correcciones previas; el rediseño debe corregir continuidad de cuerpos, legibilidad orbital, contacto, deformación, eyección, dispersión, reacreción parcial, remanente y enfriamiento.
- Plan de implementación con modelo determinista por semilla, IDs de cuerpos, parámetros orbitales, clase de resultado, fracciones aproximadas de masa y presupuesto Compatibility/móvil. No se propone hidrodinámica real ni simulación física pesada.
- Se auditó también [PR #65 — Consola Admin](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/65), rama correcta `chatgpt/ORIGIN001-admin-consola-pruebas-20261226`, HEAD `9f500c91cf36c93c352b859305ca0ab439d06894`, apilada sobre #62. Esta versión sí contiene `Partida.modo_pruebas` y el bloqueo de guardado durante la sesión de pruebas. La rama `feature/consola-admin-pruebas-20261226` era una base antigua y no debe confundirse con el HEAD de PR #65. No es editor anatómico ni IA de población.
- [PR #66](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/66) se creó por error sobre esa rama antigua; queda marcada **SUSTITUIDA — NO FUSIONAR**, conservada como historial.
- Implementación vigente: [PR #67 — 010A.5 órbitas elípticas, continuidad de cuerpos y reacreción](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/67), rama `chatgpt/ORIGIN001-010A5-impactos-reacrecion-20261226-v2`, apilada directamente sobre la rama correcta de PR #65 → PR #62. HEAD `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`.
- Cambios en PR #67: se conservan nodos objetivo/impactor entre fases; metadatos de cuerpos y cintas orbitales elípticas 3D calculadas con los mismos parámetros del movimiento; el periastro del impactor pasa cerca del objetivo al final de la fase orbital y la toma captura la posición relativa real antes del traslado, evitando teletransporte; aproximación con curva de Bézier y aceleración visual; balance determinista de masa en reacreción/restos ligados/escape; deformación, eyección, disco tenue y restos persistentes. La navegación de fases de Consola Admin se conserva y la guía PO se amplió con pruebas del modo de guardado.
- En la rama sustituida #66, headless run `51897936274` y paquete `51897936265` terminaron success. Son evidencia preliminar del código, pero no validan la base correcta de PR #65. En la rama vigente #67, headless + visual run `51899631719` y paquete run `51899631667` están en curso sobre el HEAD exacto `66371096e2a629c7f1db81c0e174d2d8e0ab7b56`. En run `51899631719` ya pasaron importación, apertura/microcinemática, device/prompt, funcional/UI, diagnósticos y audio estricto; capturas en curso. Paquete run `51899631667` terminó success sobre SHA `66371096...`: importación, pruebas, funcional/UI, diagnósticos, audio estricto, ZIP y manifiesto pasaron. Artefacto `17893076663`; ZIP interior 278 fuentes, SHA-256 `849814af646bdade423e7cf903272bffdc0ea8054aeb5789d479c4f86ad9df47`; ZIP exterior SHA-256 `61284de112f98fde3b48f24d1c350f7ac37aa15b52748219d6ddf6f823fd8caf`. Ambos ZIP se verificaron íntegros y sin cachés. Headless/visual run `51899631719` ya pasó suites headless y audio; capturas 1280×720 pendientes. El run `51899492070` corresponde a un SHA anterior y no cuenta.
- Se inspeccionó el artefacto visual anterior (antes de PR #67): las tomas 23–31.5 s confirman que el encuentro/impacto no se entiende, la eyección no se lee como transferencia de masa y el planeta aparece aislado. Ese artefacto es solo evidencia del defecto anterior, no validación de la nueva rama.
- Vídeo de referencia mencionado en conversaciones anteriores buscado en archivos disponibles sin coincidencia localizada; no se afirma inspección del vídeo.
- Estado: PR #67 contiene implementación inicial en validación; falta CI/paquete sobre SHA vigente, artefacto visual nuevo, prueba física/auditiva y aceptación PO. PR #62/#63/#65/#67 siguen sin fusionar; PR #66 queda sustituida; `main` intacta; 010B/Entrada 011 bloqueadas.


## 14.145 — Consola Admin y modo de pruebas local (26-dic-2026)

- Idea y requisitos: [I-032 — Consola Admin y modo de pruebas local, reversible y multiplataforma](ideas/I-032_CONSOLA_ADMIN_MODO_PRUEBAS_MULTIPLATAFORMA.md).
- Primera integración: [PR #65 — Consola Admin](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/65), rama `chatgpt/ORIGIN001-admin-consola-pruebas-20261226`, HEAD `9f500c91cf36c93c352b859305ca0ab439d06894`.
- La integración contiene acceso por F10/botón HUD, clave de prueba, comandos generales, navegación de fases de apertura y preparación de la protocélula. La protección `Partida.modo_pruebas` bloquea guardados normales durante la sesión de pruebas; los cambios se mantienen en memoria y reiniciar devuelve el modo normal.
- Guía PO: [GUIA_PRUEBA_PO_010A.md](GUIA_PRUEBA_PO_010A.md), ampliada en PR #67 con el procedimiento de consola, comandos y límites.
- Límites: no desbloquea etapas no implementadas ni sustituye el editor de criaturas, IA, anatomía o evolución autónoma. La clave en cliente es barrera de comodidad, no seguridad; la consola debe desactivarse en builds públicas.
- Validación automatizada de PR #65 se reportó en verde; faltan pruebas manuales del PO para bloqueo de guardados, comandos, interfaz táctil/PC y reinicio de sesión. El artefacto visual de CI muestra la interfaz, pero no sustituye la prueba física.
- Estado: implementado en rama/PR #65, documentación y plan de validación registrados; pendiente aceptación manual del PO. No modificar `main` ni fusionar PR sin autorización.
