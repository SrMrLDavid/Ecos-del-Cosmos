# Reconciliación de fuentes maestras y líneas de progreso

**Corte de inspección:** 28-12-2026. Comparación directa de archivos presentes en main; no se modifica ninguna fuente original.

## Inventario verificado

| Fuente | Ruta | Blob SHA | Tamaño textual / líneas | Corte y función |
|---|---|---|---|---|
| Concepto temprano | archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt | f84617a4e58154bfdf438ff85c0447de5409400d | 62.636 chars / 904 líneas | Visión amplia anterior: supervivencia, vida, evolución, construcción, ciencia, exploración y multijugador |
| Concepto consolidado 1.0 | archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt | 47b011a1125433421a1c202402821e50bcff4705 | 108.699 chars / 683 líneas | Documento Maestro, corte 11-10-2026 22:32; Entradas 001–010 |
| Copia publicada de 1.0 | docs/Ecos_del_Cosmos_concepto_completo.txt | 47b011a1125433421a1c202402821e50bcff4705 | 108.699 chars / 683 líneas | Mismo blob que el concepto consolidado; dos rutas, un mismo contenido |
| Registro Maestro 1.6 | archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt | 2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b | 398.450 chars / 3.795 líneas | Corte 14-10-2026 tras confirmación Entrada 023; incorpora 14 anexos |
| Registro de Desarrollo 001 | archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md | f07e2a3f13d4679d77b7cf81065535a8acc592e6 | 7.822 chars / 115 líneas | 11-10-2026; primera célula y alcance de prueba |
| Progreso raíz | PROGRESO.md | d7615c17e10101500d53744087f300c3dd4a4887 | 25.721 chars | Entradas 001–011 desde 07-12; universo/cinemática/célula y actualizaciones al 27-12 |
| Progreso docs | docs/PROGRESO.md | 58a7ef1a90b3340d5bffe730597202a686f826c7 | 8.330 chars | Entrada 012 y actualizaciones 27–28-12: pausa, cimientos, integración, escenarios, recursos, supervivencia y CI |

## Cronología y función

### Concepto temprano
Es una declaración de visión amplia y exploratoria. Las referencias y aspiraciones no son decisiones técnicas ni funciones realizadas. Conserva formulaciones anteriores que pudieron cambiar después.

### Documento Maestro 1.0 — 11 de octubre
Distingue confirmado por prueba del desarrollador, preparado/pendiente, idea/objetivo futuro y prototipo aislado. Declara que la base 2D era el proyecto funcional en ese corte y que Entrada 010 estaba preparada pero pendiente de prueba. No describe el runtime de diciembre.

### Registro Maestro 1.6 — 14 de octubre
No borra ni reemplaza semánticamente la versión 1.0: conserva la base anterior, amplía Entradas 011–023 y agrega 14 anexos. Los anexos mezclan fuentes completas, informes de traspaso, propuestas y referencias; conservar el estado particular de cada uno.

### Registro de Desarrollo 001
Es un registro separado del concepto y explícitamente no sustitutivo. Documenta el bucle nave → aproximación/interacción → superficie procedural → regreso, confirmado por el creador en esa etapa. No describe el reinicio de diciembre.

### PROGRESO raíz — línea del universo procedural
Comienza el 07-12 con reinicio del juego desde cero. Entradas 001–011 documentan universo/cinemática/célula y actualizaciones posteriores. Su numeración no corresponde a las Entradas 001–023 del Registro Maestro 1.6.

### docs/PROGRESO — continuación de arquitectura y cimientos
Contiene Entrada 012 y registros del 27–28-12: pausa, reconstrucción de cimientos, integración total, escenarios GENESIS, recursos, supervivencia, reconciliación de PR, inventario visual y CI. Es complementario, no duplicado ni reemplazo del progreso raíz.

## Diferencias críticas

1. Dos secuencias Entrada 001–023 y Entrada 001–012 pertenecen a líneas históricas distintas.
2. Base 2D de octubre y reinicio de diciembre son hechos válidos en cortes distintos; el reinicio no borra la historia 2D.
3. Entrada 010 en octubre estaba preparada y pendiente de prueba; no se vuelve probada retrospectivamente por avances de otros sistemas.
4. Los 14 anexos conservan contenido, pero no prueban que cada archivo individual original y su hash histórico estén disponibles.
5. Las rutas docs/Ecos_del_Cosmos_concepto_completo.txt y archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt comparten blob SHA: son el mismo contenido.
6. Concepto temprano y Documento Maestro 1.0 no son duplicados: difieren en longitud, estructura y función.
7. PROGRESO raíz y docs/PROGRESO tienen tamaños y secuencias diferentes; deben conservarse y enlazarse, no fusionarse destructivamente.
8. C.I.S.P.P.H. permanece como proyecto académico independiente.

## Autoridad de consulta

| Pregunta | Fuente primaria |
|---|---|
| Visión original | Concepto temprano |
| Qué se pensaba/probaba al 11-10 | Documento Maestro 1.0 y Registro Desarrollo 001 |
| Qué se añadió al 14-10 | Registro Maestro 1.6 y anexos |
| Qué se hizo en la línea reiniciada en diciembre | Ambos PROGRESO, código y CI asociados a SHA |
| Qué aceptó el PO | Instrucción expresa y evidencia del entregable concreto |
| Qué falta recuperar | Anexos, ZIP, ramas, commits, artefactos y hashes originales |

## Pendientes

- Comparar párrafo a párrafo concepto temprano, 1.0 y 1.6.
- Extraer decisiones del Registro 1.6 y verificar vigencia frente a instrucciones posteriores.
- Verificar los 14 archivos originales contra hashes declarados; no renombrar reconstrucciones como originales.
- Completar el análisis commit por commit de ambos PROGRESO; Reconstrucción 47 ya verifica la función de sus líneas y commits de origen.
- Comparar afirmaciones de progreso con runtime/CI y pruebas manuales, asociando SHA.
- Recuperar el paquete exacto Entrada 038 v2, si está disponible, y contrastarlo con el informe histórico (Reconstrucción 47).
- Transferir el raw de bitácora del PO con SHA-256 3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c. El hash histórico del Anexo 01 (8fc779...) requiere identificación independiente.

**Estado:** primera reconciliación completada. La función de los dos archivos PROGRESO y una primera cronología de PR/generaciones se verificaron en Reconstrucción 47. Permanecen pendientes el diff semántico completo, historia detallada por commit, paquete Entrada 038 v2, hashes de anexos originales y pruebas asociadas.


## Addendum — verificación de cronología y PR (29-dic-2026)

La Reconstrucción 47 contrasta los archivos actuales de progreso y su historial Git: raíz = ORIGIN Entradas 001–011 desde el reinicio del 07-dic; `docs/PROGRESO.md` = registros EON Entrada 012 y addenda posteriores. Corrige una atribución que aparecía en un corte anterior. También registra qué PR son paralelas, cuáles derivan de otras bases y cuáles son líneas independientes. Este mapa inicial no equivale a una inspección completa de todos los diffs ni a recuperación del paquete 038 v2.
