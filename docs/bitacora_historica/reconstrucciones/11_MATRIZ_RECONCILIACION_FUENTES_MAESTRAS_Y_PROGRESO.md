# Matriz de reconciliación de fuentes maestras, progreso y autoridad documental

**Propósito:** explicar cómo se relacionan las fuentes principales conservadas de Ecos del Cosmos y la nueva bitácora, sin convertir una versión en reemplazo automático de otra.  
**Estado:** primera reconciliación documental; las comparaciones semánticas detalladas siguen abiertas.  
**Regla:** el orden cronológico ayuda a interpretar cambios, pero la autoridad de una decisión depende de la instrucción del PO, la procedencia, fecha, alcance, aceptación y evidencia de implementación.

## 1. Jerarquía práctica de fuentes

Esta jerarquía no significa que una fuente antigua sea prescindible. Cada una responde preguntas distintas:

1. **Fuente primaria de conversación/bitácora:** preserva lo que el PO registró, los cambios de opinión, ideas olvidadas, investigaciones y contextos que no siempre llegaron a GitHub.
2. **Fuentes originales de concepto y de registro:** documentos fuente fechados/versionados que conservan propuestas, etapas, pruebas y anexos.
3. **Documentos de control actuales:** Colmena, AGENTS, CLAUDE, protocolo operativo y Plan de Integración; describen coordinación y decisiones vigentes de trabajo en su fecha de corte.
4. **Ramas y PR históricas:** contienen propuestas, auditorías y snapshots que no fueron integrados a main. Su contenido es recuperable, pero no se vuelve autoridad operativa por el solo hecho de existir.
5. **Reconstrucciones derivadas:** organizan y conectan información de las fuentes, sin fingir que son originales ni que fueron aprobadas.

## 2. Registro de las principales fuentes

| Fuente | Ubicación | Corte/procedencia conocido | Qué conserva | Cómo debe usarse |
|---|---|---|---|---|
| Concepto temprano | `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt` | Documento histórico anterior al Documento Maestro 1.0 | La formulación inicial amplia del juego y sus propuestas | Fuente histórica primaria; preservar sin sobrescribir y comparar sus ideas que no sobreviven en versiones posteriores |
| Documento Maestro de concepto 1.0 | `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt` | Corte 11-oct-2026, 25 secciones y Entradas 001–010 | Concepto desarrollado, sistemas, primeros prototipos, pruebas y límites | Fuente histórica versionada; no reemplazar por la v1.6 ni por esta reconstrucción |
| Registro Maestro v1.6 | `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt` | Actualización 14-oct-2026; SHA-256 `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`; 3.795 líneas | Entradas 001–023, pruebas, cambios y 14 anexos íntegros entre líneas 1786–3795 | Principal contenedor histórico encontrado en main; consultar anexos por el índice 08 |
| Bitácora extensa recibida 28-dic-2026 | Adjunto `Texto pegado.txt`; SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c` | 856.213 bytes, 1.793 líneas; secciones históricas y seis consolidaciones | Contexto temprano, ampliación conceptual, Documento Maestro 1.0 y seis consolidados | Fuente entregada por el PO; raw aún pendiente de transferencia a GitHub |
| Progreso raíz | `PROGRESO.md` | Registro de seguimiento en raíz; en el corte revisado contiene cronología ORIGIN | Avances, decisiones, entradas y pruebas bajo su propio linaje | No fusionar con docs/PROGRESO.md solo por el nombre |
| Progreso en docs | `docs/PROGRESO.md` | Documento de progreso distinto; conserva bloques EON/GENESIS y otras entradas | Seguimiento histórico/documental con otro linaje y corte | Mantener independiente hasta cotejar cada entrada y su autoridad |
| Colmena principal | `docs/COLMENA.md` en main | SHA main verificado `1876f6a5672d99701a00d8d815fb1c612c426a8b` | Índice de control vigente en main a ese corte | No se modificó durante este expediente |
| Colmena histórica amplia | `docs/COLMENA.md` en rama `docs/documento-colmena-auditoria-20261220` | Colmena de PR #63; blob SHA `a7f8e03199955bef8a1894ed5fd55d86a4f05ed3`; ~263.331 caracteres | Auditorías, fuentes, ideas, mapas de trazabilidad y trabajos de diciembre | Snapshot preservado; no sustituye automáticamente la Colmena main |
| Libro de ideas | `docs/IDEAS.md` en ramas PR #1/#14/#33 | Cobertura distribuida I-001–I-028 | Ideas, estados, relaciones y procedencias | Snapshots unidos por matriz I-001–I-032; no hay un único IDEAS.md canónico integrado en main |
| Fichas nuevas de ideas | `docs/ideas/I-029...` a I-032 en PR #63 | Fichas individuales de diciembre | Menú de universo vivo, memoria de biosferas, historia cósmica y consola Admin | Snapshot independiente por ficha; respetar estado de cada idea |
| Plan de integración | `docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md` | Documento actual de main | Regla de analizar procedencia, dependencias, consumidores y capacidades antes de portar/reorganizar | Aplicar para futuras integraciones; no mover ni borrar por similitud de nombre |

## 3. Hallazgos de reconciliación

### 3.1 El concepto temprano, Documento Maestro 1.0 y Registro v1.6 no son versiones intercambiables

- El concepto temprano conserva ideas originales de una etapa previa y debe revisarse por información que haya desaparecido de las versiones posteriores.
- El Documento Maestro 1.0 organiza 25 secciones, describe el diseño temprano y documenta Entradas 001–010.
- El Registro v1.6 amplía el recorrido hasta Entradas 001–023 y anexa catorce documentos completos. Es una actualización con nueva información, no una garantía de que cada idea exclusiva de la v1.0 haya sido reemplazada o descartada.
- La bitácora de diciembre incorpora las seis consolidaciones, que complementan ambos registros y registran decisiones posteriores; no son seis transcripciones literales completas.

**Tratamiento:** mantener los tres archivos fuente y crear comparaciones por secciones, identificando adiciones, omisiones, contradicciones, decisiones sustituidas y propuestas aún válidas. No deducir que «más nuevo» equivale a «contiene todo lo anterior».

### 3.2 Los dos archivos PROGRESO no se deben fusionar por nombre

- `PROGRESO.md` raíz conserva un recorrido ORIGIN.
- `docs/PROGRESO.md` es otra cronología/documento de progreso que conserva bloques y entradas EON/GENESIS.
- Sus identificadores y fechas pueden parecer similares, pero pertenecen a contextos de trabajo distintos y sus contenidos no son copias.

**Tratamiento:** crear una tabla de correspondencia que preserve ID original, sistema de numeración, fecha, commit/PR de referencia, evidencia y estado. Solo crear un registro transversal de navegación; no consolidar los archivos originales ni renumerar entradas.

### 3.3 Las familias de numeración son distintas

La fuente histórica contiene referencias a:
- Entradas del Documento Maestro y Registro 001–023;
- EON;
- GENESIS;
- ORIGIN 001 y sus subentregas 010A.x/010B;
- PR, issues, ideas I-xxx y códigos científicos CC-xx.

Una coincidencia de número no es una identidad. Por ejemplo, Entrada 010 del Documento Maestro antiguo no es lo mismo que ORIGIN 001 / 010A.6. No sustituir una secuencia por otra.

### 3.4 La Colmena de main y la Colmena histórica PR #63 tienen funciones diferentes

La Colmena main es el índice que estaba vigente en main al corte verificado. La Colmena de PR #63 es una auditoría extensa de diciembre con mucha documentación complementaria. Ambas se conservan:
- main no se reemplaza por el snapshot histórico;
- el snapshot no se ignora por no estar fusionado;
- la nueva Colmena de la rama de archivo enlaza ambos contextos y sus expedientes.

### 3.5 El contenido de PRs históricas se preserva, pero no se convierte en decisión

PR #1/#14/#33 contienen snapshots del libro de ideas; PR #63 contiene auditorías, propuestas, la Colmena amplia, matrices científicas y fichas. La PR #69 conserva snapshots de las 128 rutas de PR #63 y referencias seleccionadas de otras PR.

**Tratamiento:** los documentos de PR conservan la etiqueta de fuente histórica; el estado de su idea/propuesta/prueba debe revisarse por separado. No se infiere que algo esté implementado en main por aparecer en una auditoría de PR.

## 4. Reglas para resolver contradicciones

Para cada discrepancia se registra:
1. ID de conflicto y tema.
2. Fuente A: archivo, rama, blob SHA, líneas, fecha y autoría si consta.
3. Fuente B: los mismos datos.
4. Tipo de diferencia: cambio de diseño, versión, dato técnico, numeración, alcance, estado o autoridad.
5. Evidencia disponible: código, prueba, captura, CI, log, paquete o decisión explícita.
6. Determinación: vigente, histórico, propuesta, pendiente, en conflicto o sin verificar.
7. Decisión del PO requerida, si no se puede resolver documentalmente.
8. Documentos/índices que deben actualizarse después de la resolución.

No borrar la fuente que pierde autoridad; marcarla como histórica/sustituida y enlazar la decisión posterior que la reemplaza.

## 5. Próxima reconciliación documental

| Prioridad | Acción | Resultado esperado |
|---|---|---|
| 1 | Comparar concepto temprano vs Documento Maestro 1.0 vs Registro v1.6 | Mapa de ideas únicas, añadidas, omitidas y sustituidas |
| 2 | Primera pasada de cronología Entradas/generaciones/PR y cotejo de las dos ramas PROGRESO | Realizada en [Reconstrucción 47](47_CRONOLOGIA_ENTRADAS_GENERACIONES_Y_LINAJES_PR_PARTES_1_2.md); queda pendiente el cotejo por commits y el paquete 038 v2 |
| 3 | Contrastar seis consolidaciones con las fuentes anteriores y snapshots PR1/14/33/63 | Huecos y complementos específicos, con procedencia |
| 4 | Cruzar ideas I-001–I-032 con decisiones PO, Colmena, código y auditorías | Estado de cada idea y dependencia real |
| 5 | Relacionar auditorías históricas con consumidores del runtime actual | Qué sigue vigente, ya existe, se sustituyó, está en conflicto o no se ha implementado |
| 6 | Verificar ZIP, scripts, capturas, CI, comentarios y pruebas mencionadas | Evidencia comprobable por versión y SHA |
| 7 | Transferir el raw de bitácora a GitHub y comprobar SHA de descarga | Fuente primaria íntegra en el repositorio |

## 6. Estado

- Índices y reconstrucciones de esta matriz están en la rama `archivo/bitacora-maestra-2026-12-28`.
- El contenido original de las fuentes de main no se modifica.
- La cronología inicial de las partes 1–2 y la función de los dos archivos PROGRESO ya fueron revalidadas en Reconstrucción 47.
- Sigue pendiente el cotejo semántico completo de las seis consolidaciones con los documentos maestros, el detalle de cada diff/commit, artefactos y paquete 038 v2.
- El PO conserva autoridad para resolver estados de diseño y aceptar resultados.
- Esta matriz no implica que la tarea documental esté terminada.


## Actualización 29-dic-2026 — Reconstrucción 47

La primera pasada del linaje cronológico ya está documentada. Se verificó que `PROGRESO.md` raíz recoge ORIGIN 001–011 desde el reinicio del 07-dic; `docs/PROGRESO.md` conserva EON Entrada 012 (dos anotaciones de H1/H2) y addenda de fin de diciembre. El historial Git de ambos paths respalda esta separación. También se mapearon relaciones de bases entre PR clave: #29→#30, #32→#33/#34, #53→#54, #56/#57 paralelas y #60→#61→#62. Las PR consultadas siguen draft/no fusionadas en el corte vivo. La revisión no inspecciona todos sus commits, comentarios ni artefactos; el paquete Entrada 038 v2 continúa sin verificar.
