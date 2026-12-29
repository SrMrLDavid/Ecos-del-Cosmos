## 0. Clasificación de recuperación: qué significa que un archivo «se haya recuperado»

No todos los nombres de archivo citados en la bitácora tienen el mismo nivel de conservación. En este expediente se usan estas categorías:

| Categoría | Qué existe realmente | Qué puede afirmarse |
|---|---|---|
| **Fuente íntegra en main** | Archivo completo localizado en main con ruta y blob SHA | El documento está conservado en el repositorio; no implica que sea vigente |
| **Texto íntegro dentro de un anexo** | El archivo original se incorporó completo como anexo de otro documento, pero su copia independiente no está verificada | Su contenido textual puede consultarse en el contenedor; no se debe afirmar que el original independiente está presente |
| **Snapshot de rama/PR** | Copia textual de un documento histórico con ruta, branch y blob SHA | El contenido queda disponible en el expediente; conserva el estado de esa fuente en el corte y no se convierte en estado operativo |
| **Fragmento o descripción parcial** | Solo quedan fragmentos de código, especificaciones, resultados, nombres de funciones o resumen | Puede documentarse qué hacía o proponía; no puede reconstruirse el código exacto ni atribuirle pruebas inexistentes |
| **Mencionado por nombre** | Aparece filename/path/título, pero no contenido íntegro recuperado | Se conserva el nombre y se busca; no se inventa el contenido |
| **Reconstrucción derivada** | Documento nuevo redactado desde la información disponible | Sirve para organizar y enlazar; no reemplaza el original ni hereda su autoría/hash |
| **Referencia externa** | Repositorio, artículo, herramienta o recurso citado | Debe revisarse fuente, licencia, versión y aplicabilidad antes de reutilizar |
| **Sin evidencia suficiente** | La bitácora no ofrece detalle para reconstruir con fidelidad | Se registra como hueco; se solicita la fuente o se deja explícitamente sin reconstruir |

### Ejemplos verificados en este expediente

- **Fuente íntegra en main:** `REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.
- **Texto íntegro dentro de anexos:** los 14 anexos dentro del Registro Maestro v1.6; los textos completos están entre líneas 1786–3795, pero no se ha verificado que los 14 archivos independientes estén disponibles con los hashes declarados.
- **Snapshot de rama/PR:** documento científico CC-01–CC-55, matriz científica, Colmena PR #63, auditorías y fichas de ideas preservadas en `fuentes_ideas/`, `fuentes_cientificas/`, `fuentes_auditorias/`, `fuentes_colmena/` y `fuentes_pr63_complementarias/`.
- **Fragmento o descripción parcial:** los tres fragmentos GDScript PlanetaProcedural, CriaturaJugador y GestorFrecuenciasEcos, cuyo análisis sí se preservó, pero no el código literal.
- **Mencionado por nombre / sin evidencia suficiente:** varios ZIP, capturas y scripts que el texto cita sin que el archivo binario se haya localizado en este expediente.
- **Reconstrucción derivada:** los documentos 01–11 de esta carpeta.
- **Referencia externa:** repos Spore, Thrive, bibliotecas, recursos científicos y demos; la existencia del enlace no autoriza a copiar activos/código.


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
- 12_MAPA_ANEXOS_Y_RECONSTRUCCIONES.md: correspondencia de los 14 anexos y vacíos de reconstrucción especializada.
- 13_MATRIZ_SISTEMAS_DEPENDENCIAS_Y_TRAZABILIDAD.md: relaciones entre sistemas y dependencias.
- 14_MATRIZ_EVIDENCIAS_PRUEBAS_Y_ACEPTACION.md: pruebas históricas y puertas de aceptación.
- 15_RECONCILIACION_DE_FUENTES_MAESTRAS_Y_LINEAS_DE_PROGRESO.md: cotejo de concepto, registros maestros y progreso.
- 16_ESTADO_RECUPERACION_14_ANEXOS.md: cotejo de nombres individuales en main y estado de reconstrucción.
- [17_RECONSTRUCCION_DIRECCION_ARTISTICA_Y_REGLAS_MATERIALES.md](17_RECONSTRUCCION_DIRECCION_ARTISTICA_Y_REGLAS_MATERIALES.md): transcripción íntegra del Anexo 05 y reconciliación editorial.
- [18_RECONSTRUCCION_CIENCIA_ELEMENTOS_Y_RECURSOS_PLANETARIOS.md](18_RECONSTRUCCION_CIENCIA_ELEMENTOS_Y_RECURSOS_PLANETARIOS.md): transcripción íntegra del Anexo 06, modelo elemento/material/depósito/alias y pendientes de datos deterministas.
- [19_RECONSTRUCCION_GUIA_DIRECCION_VISUAL.md](19_RECONSTRUCCION_GUIA_DIRECCION_VISUAL.md): transcripción íntegra del Anexo 07, gramática visual, presupuesto gráfico y reconciliación con dirección artesanal posterior.
- [20_RECONSTRUCCION_PROPUESTA_NARRATIVA_PRIMER_DESPERTAR.md](20_RECONSTRUCCION_PROPUESTA_NARRATIVA_PRIMER_DESPERTAR.md): transcripción íntegra del Anexo 08, apertura temprana y preguntas de misterio; se conserva como borrador no canónico.
- [21_RECONSTRUCCION_REFERENCIA_CONSTRUCCION_HTML.md](21_RECONSTRUCCION_REFERENCIA_CONSTRUCCION_HTML.md): transcripción íntegra del Anexo 09 y límites de recuperación del prototipo.
- [22_RECONSTRUCCION_TRASPASO_ENTRADAS_010_016_PARCIAL.md](22_RECONSTRUCCION_TRASPASO_ENTRADAS_010_016_PARCIAL.md): transcripción literal del Anexo 10 (líneas 3053–3255), corte 010–016 parcial.
- [23_RECONSTRUCCION_TRASPASO_ENTRADA_016_COMPLETA.md](23_RECONSTRUCCION_TRASPASO_ENTRADA_016_COMPLETA.md): transcripción literal del Anexo 11 (líneas 3256–3466), Entrada 016 A–D implementada/revisión estática, pendiente de prueba.
- [24_RECONSTRUCCION_TRASPASO_ENTRADA_017.md](24_RECONSTRUCCION_TRASPASO_ENTRADA_017.md): transcripción literal del Anexo 12 (líneas 3467–3578), corrección de flujo granular e ideas futuras.
- [25_RECONSTRUCCION_TRASPASO_ENTRADA_018.md](25_RECONSTRUCCION_TRASPASO_ENTRADA_018.md): transcripción literal del Anexo 13 (líneas 3579–3648), resultados reportados, prioridades visuales y bucle jugable.
- [26_RECONSTRUCCION_ARQUITECTURA_MODULAR_RUTA_JUGABLE_Y_SEPARACION_CISPPH.md](26_RECONSTRUCCION_ARQUITECTURA_MODULAR_RUTA_JUGABLE_Y_SEPARACION_CISPPH.md): transcripción literal del Anexo 14 (líneas 3649–3795), arquitectura, ruta jugable y frontera C.I.S.P.P.H.
- [27_RECONCILIACION_M01_M04_CIENCIA_Y_CONTINUIDAD.md](27_RECONCILIACION_M01_M04_CIENCIA_Y_CONTINUIDAD.md): cotejo documental de las cuatro mecánicas biológicas con el Anexo 06, el diseño de protocélula, CC-01–CC-55 y la auditoría histórica PR #63; el runtime actual sigue pendiente de reauditoría.
- [28_RECONCILIACION_MATERIALES_RECURSOS_CATALOGOS.md](28_RECONCILIACION_MATERIALES_RECURSOS_CATALOGOS.md): separa catálogo geoquímico histórico, biblioteca PBR de arquitectura, materialidad artesanal de UI y perfiles biológicos preparados en PR #68; quedan pendientes los datos originales de 17 materiales y el inventario completo de los ocho JSON runtime.
- [29_RECONCILIACION_NARRATIVA_PRIMER_DESPERTAR_MANZANA_ORIGEN_COSMICO.md](29_RECONCILIACION_NARRATIVA_PRIMER_DESPERTAR_MANZANA_ORIGEN_COSMICO.md): compara Anexo 08, misterio del recipiente, replanteamiento cósmico y diseño de colisiones; conserva las hipótesis como no canónicas y respeta el límite ORIGIN 001/002.
- [30_REAUDITORIA_M01_M04_MAIN_2026-12-28.md](30_REAUDITORIA_M01_M04_MAIN_2026-12-28.md): reauditoría estática de M-01–M-04 contra el HEAD actual, ocho catálogos JSON y pruebas; confirma metabolismo/endosimbiosis ausentes y brechas de locomoción/linaje.
- [31_INVENTARIO_Y_RECUPERACION_PROTOTIPOS_HTML.md](31_INVENTARIO_Y_RECUPERACION_PROTOTIPOS_HTML.md): separa el artefacto HTML5, ZIP editable, HTML/JS, Entrada 010 Godot y referencia Anexo 09; funciones descritas preservadas, binarios originales no localizados en Biblioteca/repos/PR accesibles.
- [32_RECONCILIACION_ARQUITECTURA_ORIGIN001_CINEMATICA_CI.md](32_RECONCILIACION_ARQUITECTURA_ORIGIN001_CINEMATICA_CI.md): coteja Anexo 14, arquitectura actual, flujo ORIGIN 001/002 y CI #94; confirma contacto/fractura por semilla, separa prueba geométrica de aceptación visual y registra brechas de arquitectura.
- [33_RECONCILIACION_HISTORIA_ORIGINAL_18DIC_Y_MANZANA.md](33_RECONCILIACION_HISTORIA_ORIGINAL_18DIC_Y_MANZANA.md): recupera la dirección aceptada «Del universo a una pequeña vida» (Big Bang→protocélula jugable) y la relaciona con el primer despertar y el misterio posterior de la manzana; los 14 planos no están detallados.
- [34_VERIFICACION_EXTERNA_FUENTES_CC44_CC52.md](34_VERIFICACION_EXTERNA_FUENTES_CC44_CC52.md): verificación puntual de fuentes para LUCA, fotosíntesis oxigénica, GOE, eucariogénesis, multicelularidad y raíz animal; CC-01–CC-55 aún no está cerrado.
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


## Actualización — reconstrucción 35

- [35_VERIFICACION_EXTERNA_CC53_CC55_DIFERENCIACION_EDIACARA_CAMBRICO.md](35_VERIFICACION_EXTERNA_CC53_CC55_DIFERENCIACION_EDIACARA_CAMBRICO.md): verificación externa dirigida de las fuentes S53–S55 para CC-53–CC-55. No cierra el documento científico ni aprueba mecánicas.


## Actualización — recuperación de catálogos GENESIS

- [36_RECUPERACION_CATALOGOS_GENESIS_17_MATERIALES_21_ELEMENTOS.md](36_RECUPERACION_CATALOGOS_GENESIS_17_MATERIALES_21_ELEMENTOS.md): localiza en `archivo/GENESIS/proyecto_entrada_023/data/` los JSON originales de 17 materiales y 21 elementos, junto con otros ocho catálogos/datasets de GENESIS; incluye rutas, blob SHA y límites de portado. Son archivos originales recuperados, no reconstrucciones de contenido.


- [37_INVENTARIO_JSON_RUNTIME_Y_CONTINUIDAD_GENESIS.md](37_INVENTARIO_JSON_RUNTIME_Y_CONTINUIDAD_GENESIS.md): inventario estático de los diez JSON de `juego/datos/`, ocho esquemas centrales, vías de carga de microbios/sonidos y cotejo de igualdad semántica de los cinco perfiles planetarios GENESIS históricos/runtime. No declara ejecución ni conexión de la geoquímica al runtime.
