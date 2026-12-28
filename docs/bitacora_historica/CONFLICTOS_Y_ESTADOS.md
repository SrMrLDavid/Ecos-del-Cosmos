# Conflictos, estados y reconciliación histórica

## Estados canónicos

| Estado | Criterio |
|---|---|
| `vigente` | La instrucción más reciente del PO o documento canónico actual lo mantiene |
| `histórica` | Describe con fidelidad una etapa anterior |
| `propuesta` | No se ha aprobado explícitamente |
| `pendiente` | Falta trabajo, decisión, revisión o prueba |
| `recuperable` | La fuente está identificada en rama, PR, ZIP o almacenamiento, pero aún no integrada |
| `en_conflicto` | Dos fuentes de autoridad comparable discrepan |
| `obsoleta_pendiente_de_autorización` | Probablemente sustituida, pero no se elimina ni modifica sin autorización |
| `sin_verificar` | Mención o afirmación sin evidencia actual revisada |

Estados de implementación separados: propuesta, aprobada por PO, planificada, implementada en commit, integrada en main, CI sobre SHA, revisión visual/auditiva, prueba física/de dispositivo y aceptación PO.

## Matriz de conflictos

### 1. Direct main vs «main intacta»

- `AGENTS.md`, `CLAUDE.md` y `docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md` en main registran autorización expresa del PO a ChatGPT y Claude para trabajar directamente en main desde 27-dic-2026, con salvaguardas.
- El tablero Trello (descripción general) y GOV-001 todavía dicen no modificar main; GOV-001 continúa en la lista «En revisión» y la PR #63 sigue abierta/draft/no fusionable.
- Resolución provisional: la autorización directa de main está documentada en los archivos canónicos actuales, pero los textos de Trello/GOV-001 no se han reconciliado y conservan una regla anterior. Para esta tarea se eligió una rama de archivo independiente y PR draft: no requiere resolver el conflicto ni altera main.

### 2. PR #63 y Colmena histórica

- PR #63: 128 archivos, 14.843 adiciones, 0 eliminaciones; abierta/draft/no fusionable en el estado consultado 28-dic-2026.
- La rama contiene una Colmena histórica muy extensa (263.331 caracteres en el archivo consultado) y un conjunto amplio de auditorías.
- Main tiene otra Colmena actual (41.708 caracteres), con adiciones de lotes y estado del 28-dic.
- Resolución: ninguna se trata como sustituto automático de la otra. Se conserva la rama PR #63 como fuente de auditoría histórica recuperable, y main como índice vigente. Se debe reconciliar por secciones/autoridad antes de cualquier integración.

### 3. Cobertura distribuida del libro de ideas I-001–I-032 vs main

- I-001–I-020 se conservan en docs/IDEAS.md de la rama docs/memoria-y-coordinacion (PR #1). Las mismas filas fueron documentadas como idénticas en las copias de PR #14 y #33.
- I-021–I-024 aparecen en docs/IDEAS.md de chatgpt/005f-procedural-trazabilidad (PR #14).
- I-025–I-028 aparecen en docs/IDEAS.md de chatgpt/spore-archive-analysis-20261217 (PR #33); esa rama omite I-021–I-024 porque parte de otra base, no porque esas ideas hayan sido retiradas.
- I-029 está en una ficha independiente de PR #63; I-030–I-032 también se conservan como fichas separadas en esa rama.
- PR #1 continúa abierta/draft/no fusionada (23 archivos, 1.061 adiciones, 23 eliminaciones); PR #14 y #33 también siguen abiertas/draft/no fusionadas. PR #63 sigue abierta/draft/no fusionada y no fusionable en el estado consultado.
- Resolución: no existe un único IDEAS.md canónico integrado en main. Los snapshots recuperados y su matriz están en reconstrucciones/10_MATRIZ_Y_COBERTURA_IDEAS_I001_I032.md y fuentes_ideas/. Mantener cada fuente original, la divergencia de cobertura y los estados declarados. Ninguna idea se convierte automáticamente en requisito, implementación o aceptación.

### 4. PR #62 y CI de Entrada 010A.6.2

- La bitácora describe un fallo de empaquetado y pruebas en un corte anterior.
- PR #62 hoy continúa abierta/draft y GitHub la marca fusionable; eso no acredita CI verde, ni prueba visual, ni paquete del HEAD actual, ni aceptación del PO.
- Resolución: conservar la incidencia histórica y consultar checks/artefactos del SHA actual antes de afirmar estado de CI.

### 5. Dos archivos de progreso

- `PROGRESO.md` en raíz contiene un registro de ORIGIN y un corte reciente.
- `docs/PROGRESO.md` contiene bloques EON/Entradas y otro registro de evolución.
- Resolución: conservar ambos; no fusionar ni borrar sin inventario de entradas, fechas, hashes y autoridad de cada registro.

### 6. Documentos maestros de octubre

- La fuente adjunta incluye concepto/registro histórico con corte 14-oct-2026, y también documento maestro versión 1.0 con corte 11-oct-2026.
- Main conserva `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`, versión 1.6.
- Resolución: son snapshots y consolidaciones diferentes. Mantener las versiones y comparar por secciones; no declarar que la versión 1.6 reemplaza el contenido no repetido de la versión 1.0 o de las seis conversaciones posteriores.

### 7. Trello 66 vs 77 tarjetas

- Auditorías antiguas registran 66 tarjetas (56 abiertas + 10 archivadas); la lectura viva del tablero el 28-dic encuentra 77.
- Resolución: 66 es un corte histórico; 77 es el recuento actual consultado. No reescribir cifras antiguas.

### 8. P1/P2, archivos LFS y números de inventario

- En distintas fuentes aparecen cifras de archivos extraídos, objetos Git LFS, archivos preparados para LFS y archivos de audio/gráficos.
- Resolución: preservar etiquetas y contexto de cada cifra. No sumar ni intercambiar «archivos», «objetos LFS», «blobs», «familias» y «entradas ZIP».

### 9. ORIGIN, GENESIS, EON y numeración

- La fuente incluye numeraciones históricas y posteriores, y advierte de desacuerdos por renumeración de entradas.
- Resolución: mantener el número original y un alias solo si existe trazabilidad documental. No renumerar Entradas 001–023, ORIGIN 001, 010A.x, EON o GENESIS por inferencia.

### 10. Visión 2D, 2.5D y 3D

- La visión temprana prioriza 2D top-down/pixel art y recursos mínimos.
- En conversaciones posteriores el PO orienta el juego a experiencia 3D continua, sin que la fase microbiana se convierta en el único estándar visual.
- Resolución: registrar la evolución histórica y mantener la decisión posterior junto con sus razones y pruebas de hardware; no eliminar la aspiración de portabilidad.

### 11. Licencia y referencias externas

- El proyecto estudia Spore, Thrive, Godot demos y otros repositorios, pero observar una capacidad no concede permiso para copiar código/activos.
- La licencia final de Ecos no aparece como decidida en la fuente.
- Resolución: toda implementación final necesita origen/licencia, autoría, etapa de destino y prueba. No copiar archivos propietarios de Spore.

### 12. Reproducción actual vs diseño futuro

- El prototipo tiene una división y dos representaciones hijas; se reportó en prueba que las hijas seguían al jugador y carecían de autonomía.
- El diseño futuro contempla herencia, variación, parentesco, reproducción múltiple y ciclos vitales.
- Resolución: no tratar descendencia visual como población funcional ni reproducción genética implementada.

### 13. Impactos vs sobrevuelo

- En una parte se informa que una semilla mostró contacto; otras pruebas anteriores muestran rozamiento o tangencia.
- Resolución: una semilla exitosa no universaliza la física. La colisión debe probarse en múltiples seeds y masas, y el sobrevuelo debe presentarse como categoría diferente.

### 14. Código de referencia, runtime y cuarentena

- Las carpetas externas, demos y `.gdignore` no son prueba de código inútil.
- El plan vigente exige estudiar procedencia, dependencia, consumidor y fase destino.
- Resolución: recuperar capacidad mediante portado original o alternativa funcional y no borrar ni mover hasta tener paridad.

## Estados de los PR consultados el 28-dic-2026

| PR | Tema | Estado |
|---:|---|---|
| #1 | Memoria y coordinación | Abierta, draft, no fusionada, no fusionable |
| #14 | 005F generación procedural | Abierta, draft, no fusionada |
| #33 | Análisis/reconstrucción Spore | Abierta, draft, no fusionada |
| #41 | Entrada 004.1 detección/input | Abierta, draft, no fusionada |
| #54 | Revisión independiente audio/dirección | Abierta, draft, no fusionada |
| #61 | 010A.6.1 audio | Abierta, draft, no fusionada |
| #62 | 010A.6.2 revisión renderizada | Abierta, draft, no fusionada; fusionable no significa CI o aceptación |
| #63 | Colmena y auditorías | Abierta, draft, no fusionada, no fusionable |
| #65 | Consola Admin | Abierta, draft, no fusionada |
| #67 | ORIGIN 001 010A.5 | Abierta, draft, no fusionada |
| #68 | Preparación de capacidades lotes 001–009 | Abierta, draft, no fusionada |

Estos datos describen el momento de consulta; no sustituyen futuras verificaciones.
