# Documento Colmena — Ecos del Cosmos

> **Estado:** versión inicial de coordinación y auditoría; no es todavía un inventario exhaustivo ni una declaración de que todo el contenido esté validado.
> **Fecha de corte:** 2026-12-20.
> **Propósito:** ser la semilla/centro de navegación de la enredadera documental del proyecto. Conecta documentos especializados, código, versiones, decisiones, investigaciones, ramas, PR, pruebas y tareas; no duplica sus contenidos.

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
- Archivo Spore: 50.565 entradas (49.996 archivos, 569 carpetas).
- CISPPH: 155 entradas (137 archivos, 18 carpetas).

Estos conteos describen árboles de Git consultados, no validan el contenido interno de cada archivo ni garantizan que cada recurso sea utilizable.

## 3. Autoridad documental y mapa de navegación

### 3.1 Documentos de referencia actuales en main

| Documento | Función / autoridad | Estado de lectura |
|---|---|---|
| `README.md` | Entrada pública al repositorio | Identificado; revisar coherencia con decisiones posteriores |
| `docs/ORIGIN_001.md` | Contrato y alcance de ORIGIN 001 PROTOTYPE; define objetivo, entradas y criterios de cierre | Leído parcialmente; autoridad para alcance de la versión |
| `docs/HOJA_DE_RUTA.md` | Mapa de versiones ORIGIN 001+ y etapas posteriores | Leído; plan de alto nivel |
| `docs/REGISTRO_DE_VERSIONES.md` | Semántica de generación, versión, entrada, build y criterios de fase | Leído; autoridad para nomenclatura y cierre |
| `docs/ARQUITECTURA.md` | Organización técnica y reglas de separación simulación/vista/datos | Leído; describe reconstrucción EON/ORIGIN de main |
| `docs/AUDITORIA.md` | Veredictos de sistemas heredados, pruebas y limitaciones conocidas | Leído; fechado 12-dic-2026 |
| `docs/DISENO_PROTOCELULA.md` | Experiencia, verbos, necesidades, alimentación, locomoción y diseño de etapa | Leído parcialmente |
| `docs/PROGRESO.md` | Registro de progreso de la reconstrucción EON, incluye Entrada 012 | Leído parcialmente; no confundir con el progreso raíz |
| `PROGRESO.md` | Registro de la línea ORIGIN más reciente en main | Leído parcialmente; reconciliar contra PR/commits |
| `docs/PLAN_MAESTRO.md` | Documento histórico/plan previo; comprobar migración de contenido | Identificado; lectura pendiente |
| `docs/ESTUDIO_REPOSITORIOS.md` | Evaluación de repositorios externos y reutilización | Identificado; lectura pendiente |
| `docs/INVENTARIO_RECURSOS.md` | Inventario y veredictos de recursos heredados | Identificado; lectura pendiente |
| `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md` | Criterios visuales, presupuestos y degradación | Identificado; lectura pendiente |
| `docs/DISENO_CONTINUIDAD_ESCALAS.md` | Continuidad causal y transición de escalas | Identificado; lectura pendiente |
| `docs/Registro_de_Desarrollo_001.md` | Registro histórico complementario | Identificado; lectura pendiente |
| `docs/CREDITOS.md`, `docs/ESTILO_Y_PORTABILIDAD.md`, `docs/NECESIDADES_CELULARES.md` | Procedencia, portabilidad y necesidades de diseño | Identificados; lectura pendiente |

### 3.2 Documentación histórica y ramas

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

En el momento de la consulta se observaron 96 ramas y 61 PR en el historial consultado. El árbol requiere una matriz completa de base, head, commits, archivos, merge y estado; los números no representan tareas independientes.

### PR que forman una secuencia reciente de ORIGIN 001
- #55 010A.3 reconciliada.
- #56 y #57 son dos líneas de 010A.4 sobre una misma base; no integrar ambas por separado.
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
  
La matriz completa de PR debe registrar para cada uno: número, título, estado, draft, base, head, commits, archivos cambiados, PR padre/hijo, duplicidad, evidencia CI, artefactos, aprobación del PO y recomendación (conservar, reconciliar, cerrar por supersesión o mantener pendiente). No ejecutar cierres ni fusiones como parte de la auditoría.

## 7. Ideas con IDs persistentes

- `docs/IDEAS.md` existe en `docs/memoria-y-coordinacion`, no se confirmó en main.
- I-001–I-020 están en ese documento; la lectura confirma principios de continuidad 3D, escalas, ciencia, rendimiento Moto g54, sonido, flujo open source, animación y editor de criatura.
- I-019: editor anatómico libre aprobado como concepto por el PO el 13-dic; es propuesta no implementada y requiere decidir arquitectura/ubicación. No reducirlo a una lista de mejoras comprables.
- I-021–I-024, confirmadas en el diff de PR #14: catástrofes naturales multiescala; fenómenos estelares/galácticos/cosmológicos futuros; especies inteligentes/civilizaciones no necesariamente humanoides; trazabilidad de ideas, búsquedas, pruebas y decisiones.
- I-025–I-028, descritas por PR #33: editor anatómico basado en rasgos y conectores; generador paramétrico de apéndices por curvas; recetas originales de efectos; catálogo visual de descubrimientos y recursos.
- Los estados de estas ideas deben verificarse contra sus documentos y decisiones del PO; no convertir propuestas en requisitos aprobados por inferencia.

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

## 10. Registro de contradicciones y riesgos detectados

| ID | Hallazgo | Estado | Acción de auditoría |
|---|---|---|---|
| C-001 | `PROGRESO.md` raíz y `docs/PROGRESO.md` registran líneas/generaciones distintas | Confirmado | Mantener ambos; definir su alcance y enlaces cruzados |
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
3. **A-003 — Grafo de PR:** revisar los 61 PR y las 96 ramas; detectar cadenas, experimentos, respaldos, duplicados y material recuperable.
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
