# Catálogo de documentos, archivos y reconstrucciones históricas

**Propósito:** registrar materiales que la bitácora menciona, distinguir archivos efectivamente encontrados de los que solo se citan y crear documentos nuevos cuando el contenido se pueda reconstruir desde la fuente.  
**Regla:** nunca afirmar que un archivo fuente se recuperó físicamente si solo se recuperó su nombre, descripción o contenido resumido.

## 1. Documentos fuente ya presentes en el repositorio principal

| Documento | Ruta actual | Tratamiento |
|---|---|---|
| Concepto temprano | archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt | Fuente histórica conservada; no sobrescribir |
| Documento Maestro de concepto 1.0 | archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt | Fuente histórica conservada; no reemplazar |
| Registro Maestro / Entradas 001–023 v1.6 | archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt | Fuente histórica conservada; reconciliar con cortes anteriores |
| Progreso actual raíz | PROGRESO.md | Registro existente, distinto de docs/PROGRESO.md |
| Progreso por entradas | docs/PROGRESO.md | Registro existente, distinto del archivo raíz |
| Plan de integración total | docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md | Regla de conservación aprobada; aplicar por fases |
| Colmena actual | docs/COLMENA.md | Índice vivo; esta rama añade enlaces a reconstrucciones |
| Libro de ideas I-001–I-019 | Rama docs/memoria-y-coordinacion, docs/IDEAS.md | Recuperable; no integrado automáticamente |

## 1A. Libro de ideas recuperado desde varias ramas

La cobertura I-001–I-032 se conserva mediante [10_MATRIZ_Y_COBERTURA_IDEAS_I001_I032.md](10_MATRIZ_Y_COBERTURA_IDEAS_I001_I032.md) y snapshots en docs/bitacora_historica/fuentes_ideas/. No hay un único IDEAS.md canónico en main al corte revisado:
- I-001–I-020: PR #1; las filas aparecen también en PR #14 y #33.
- I-021–I-024: PR #14.
- I-025–I-028: PR #33.
- I-029–I-032: fichas separadas en PR #63.

## 2. Archivos históricos nombrados cuya presencia debe comprobarse

La fuente nombra estos artefactos, pero la mención no demuestra que el binario o versión indicada exista hoy:

- project.godot y juego/project.godot.
- sim_celula.gd, genoma.gd, cinematica_inicio.gd, carga.gd, carga_lamina.gd.
- IDEAS.md, DECISIONES.md, PLAN_MAESTRO.md, HOJA_DE_RUTA.md, ORIGIN_001.md, RECURSOS_EXTERNOS.md.
- COLMENA.md / docs/COLMENA.md, CONTENIDO_CIENTIFICO.md, CONTEXTO_MAESTRO.md, DISENO_EDITOR_CRIATURA.md, HISTORIA.md, COORDINACION.md, TAREAS.md.
- INVENTARIO_ARCHIVOS_ANTIGUOS.md, GUIA_CHATGPT.md, 00_INICIO.md, ESTADO.md, DECISIONES_DEL_PO.md, REGISTRO_DE_VERSIONES.md, ARQUITECTURA.md, AUDITORIA.md.
- SHA256.txt, GUIA_PRUEBA_PO_010A.md.
- PUNTO_CONTROL_CIENTIFICO_CC45_CC55_CELULAS_COMPLEJAS_Y_ANIMALES_2026-12-21.md.
- Ecos-del-Cosmos-ORIGIN001-010A.sha256, Ecos-del-Cosmos-ORIGIN001-010A-MANIFIESTO.txt, Ecos-del-Cosmos-ORIGIN001-010A-RESUMEN.txt, Ecos-del-Cosmos-ORIGIN001-010A.zip.
- Ecos-del-Cosmos-ORIGIN001-010A-1026faf5b7d5.zip, admin-source-9f500.zip, 010A_visual_review_contact.png, screen-20261220-234347.mp4, SporeIdeas.zip y otros paquetes históricos.

## 3. Código y prototipos mencionados

Se conserva referencia a prototipo HTML/JavaScript inicial (ecos-del-cosmos-editable.zip, index.html), tres fragmentos GDScript citados por Documento Maestro 1.0 y scripts/escenas de entradas tempranas. La bitácora permite reconstruir objetivos y parte de la conducta prevista, pero no recuperar literalmente código que no esté adjunto o en Git.

**Reconstrucciones elaboradas en esta carpeta:**
- 01_CONCEPTO_Y_SISTEMAS.md: visión y sistemas.
- 02_BIOLOGIA_EVOLUCION_Y_CRITERIOS_CIENTIFICOS.md: biología, evolución, decisiones del PO y CC.
- 03_CRONOLOGIA_PROTOTIPOS_Y_ENTRADAS.md: prototipos y entradas con estados de prueba.
- 04_CIENCIAS_CC_Y_REFERENCIAS_PENDIENTES.md: estado recuperado de investigación científica y vacíos.
- 05_DIRECCION_ARTISTICA_AUDIO_Y_ACCESIBILIDAD.md: historia de dirección visual, audio y accesibilidad.
- 07_ENTRADAS_011_023_Y_MISION_PROTOCOLO_UMBRAL.md: reconstrucción detallada del segundo tramo de entradas.
- 08_INVENTARIO_14_ANEXOS_DEL_REGISTRO_MAESTRO.md: índice de los catorce anexos completos ya preservados dentro del Registro Maestro v1.6.
- 09_ANALISIS_TRES_FRAGMENTOS_GDSCRIPT.md: análisis recuperado de los tres fragmentos de código iniciales.
- 10_MATRIZ_Y_COBERTURA_IDEAS_I001_I032.md: mapa de ideas distribuidas entre PR #1, #14, #33 y #63.
- 11_MATRIZ_RECONCILIACION_FUENTES_MAESTRAS_Y_PROGRESO.md: conciliación de fuentes maestras, documentos de progreso y linajes de numeración.
- fuentes_cientificas/README.md: índice de snapshots del documento CC-01–CC-55, matriz, cuatro puntos de control y actualización del GOE.
- fuentes_auditorias/README.md: índice de 27 snapshots de auditorías técnicas y propuestas desde PR #63.

Estas reconstrucciones se basan en la bitácora y llevan esa etiqueta. No sustituyen archivos fuente perdidos ni constituyen una nueva aprobación de diseño.

## 4. Regla de reconstrucción de archivos perdidos

Cuando una referencia histórica no exista en GitHub ni esté disponible como adjunto:
1. Conservar nombre original citado, fecha/versión si existe y contexto.
2. Buscar en adjuntos, ramas, PR, ZIP, logs y documentación.
3. Recuperar el contenido que sí aparece en la bitácora.
4. Crear un archivo nuevo con prefijo o etiqueta RECONSTRUCCION_HISTORICA, evitando reutilizar el nombre original como si fuera el mismo artefacto.
5. Añadir «reconstruido desde» con localización de fuente e indicar datos faltantes.
6. Asignar estado reconstruido_parcial, reconstruido_desde_bitacora, recuperable o sin_verificar.
7. Mantener el original como ausente/desconocido; nunca fabricar metadatos, SHA, commits, autoría o pruebas.

## 5. Prioridad de reconstrucción

1. Documentos transversales: biología/genética, editor, Ecos, resonancia, Estática, población/IA.
2. Ciencia CC-01–CC-55 y fuentes bibliográficas.
3. Arquitectura de universo, semillas, física, planetas, impactos y cinemática.
4. Arte, audio, UI y accesibilidad.
5. Entradas históricas y scripts/escenas de prototipos desaparecidos.
6. Inventarios de referencias, herramientas, licencias y recursos externos.
