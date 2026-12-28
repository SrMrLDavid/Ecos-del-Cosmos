# Reconciliación documental 27 — M-01–M-04, biología y criterios de continuidad

**Estado:** cotejo documental de fuentes históricas completado; verificación del runtime actual pendiente.  
**Rama de trabajo:** `archivo/bitacora-maestra-2026-12-28`.  
**No modifica:** `main`, código de Godot, datos jugables ni aceptación de diseño.

## 1. Fuentes y alcance

1. Anexo 06 del Registro Maestro v1.6, líneas 2875–2932, blob del contenedor `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`; transcrito en [Reconstrucción 18](18_RECONSTRUCCION_CIENCIA_ELEMENTOS_Y_RECURSOS_PLANETARIOS.md).
2. Documento de diseño de protocélula, snapshot PR #63, ruta original `docs/DISENO_PROTOCELULA.md`, blob original `e3a4de4613c74ae685168a4dd8c7e3838c267cbe`; snapshot `fuentes_pr63_complementarias/DISENO_PROTOCELULA_SNAPSHOT.md`.
3. Documento científico CC-01–CC-55 de PR #1, blob original `f6ebc45c0378c48730f808e02d17b04f898f10cd`; snapshot `fuentes_cientificas/CONTENIDO_CIENTIFICO_CC01_CC55_SNAPSHOT.md`.
4. Auditoría M-01–M-04 del 21-dic-2026, fuente PR #63, blob original `2d71450c98a23160ec2a8edde4e442fee0117ada`; snapshot `fuentes_auditorias/AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21_SNAPSHOT.md`.
5. Matriz CC-01–CC-55, blob original `a1afd8b3f305239531f2c177042eeda2a8514176`, y puntos de control científicos preservados en `fuentes_cientificas/`.

**Límite temporal esencial:** la auditoría M-01–M-04 inspeccionó el código de `main` en SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`. Es un corte histórico del 21-dic-2026. No demuestra por sí solo el estado del código de main posterior ni el runtime al 28-dic. Sus dictámenes se conservan como línea base, no como diagnóstico actual certificado.

## 2. Matriz reconciliada

| ID | Propuesta original | Corrección/precisión científica | Hallazgo de la auditoría histórica | Requisito documental antes de implementar |
|---|---|---|---|---|
| M-01 Energía | Progresión desde químicos a fototrofia y respiración con oxígeno | No son peldaños obligatorios. Separar fuente de energía, donador de electrones, aceptor terminal y fuente de carbono. Fototrofia anoxigénica no libera O₂; fotorrecepción no equivale a conversión fotoquímica. Respiración aerobia no es fotosíntesis oxigénica. | En el SHA auditado no había variable/flujo de energía, ATP ni química redox. Luz y fotorreceptor tenían funciones distintas a producir energía; recoger moléculas aumentaba carga y ADN. | Especificar rutas, reactivos, productos, gradientes, límites ambientales y coste. Diseñar un árbol ramificado y no una escalera universal. Relacionar con CC-36–48 y la historia de oxigenación sin confundir fotosíntesis oxigénica con acumulación atmosférica de O₂. |
| M-02 Endosimbiosis | Asimilar organismos/componentes para adquirir funciones | Simbiosis, incorporación y transición a orgánulo integrado no son equivalentes. La integración implica dependencia, reducción genómica, transferencia de genes y coordinación funcional; la secuencia histórica conserva incertidumbres. | En el SHA auditado no había simbiontes, transferencia genética, integración celular ni orgánulos funcionales. Comprar partes con ADN no era endosimbiosis. | El PO debe distinguir entre (a) evento de origen organelar del linaje, (b) simbiosis ecológica recurrente sin integración, y (c) concesión de juego repetible para linajes alienígenas. Mantener [C] para la repetibilidad cuando corresponda; no narrarla como repetición habitual del origen mitocondrial terrestre. |
| M-03 Locomoción | Corrientes, cilios, flagelos y colonias | Flagelos bacterianos, archaella arqueales y cilios/flagelos eucariotas son máquinas distintas. Pili tipo IV, seudópodos y colonias tienen funciones/organización diferentes; colonia no es apéndice locomotor. | En el SHA auditado había deriva y modificadores escalares para cilios/flagelo, sin biomecánica, acoplamiento hidrodinámico ni coste energético. Pseudópodos y pili no estaban implementados. | Definir mecanismo por linaje/etapa, entorno, sustrato, escala, energía y limitaciones. Separar locomoción, adhesión y organización colonial/multicelular. |
| M-04 Evolución | Cambios anatómicos, metabólicos, conductuales y de supervivencia | Evolución poblacional requiere variación heredable y cambios de frecuencias entre generaciones; la selección natural depende de diferencias de supervivencia/reproducción. La elección del jugador puede ser una interfaz [C], no el mecanismo evolutivo subyacente. | En el SHA auditado, ADN era moneda de progreso; la compra de partes era manual; la división clonaba el genoma y las hijas eran representaciones visuales sin autonomía, herencia ni selección. | Separar información genética de moneda/recurso, variación heredable, reproducción, autonomía, supervivencia, selección, linaje, extinción y control del descendiente. Conservar la agencia del jugador como concesión explícita si se aprueba. |

## 3. Reglas que deben quedar conectadas

- **Elemento ≠ material ≠ depósito ≠ alias local.** El Anexo 06 fija identidades distintas: elemento con identidad química universal; material con composición/estructura/propiedades; depósito con ubicación, profundidad, abundancia y riesgos; nombre local como alias cultural. No crear una tabla periódica distinta por planeta.
- **Perfil planetario reproducible.** La misma semilla y la misma versión de reglas deben reproducir los mismos datos base. Las excavaciones, agotamientos y descubrimientos del jugador se guardan como modificaciones persistentes separadas.
- **Geoquímica ≠ taxonomía biológica.** Catálogos de organismos (especies, rasgos, adaptaciones, relaciones y tolerancias) se conectan con el entorno químico mediante dependencias explícitas, pero no se mezclan en una sola tabla.
- **Ciencia ≠ concesión ≠ ficción.** Marcar cada mecánica como basada en evidencia, simplificación de juego [C], hipótesis o ficción. No presentar el Eco como fenómeno científico real.
- **Propuesta ≠ implementación.** Los verbos «existe hoy» del diseño de protocélula son afirmaciones del corte de ese documento; deben volver a cotejarse contra el HEAD actual, consumidores en runtime y pruebas.
- **Prueba automatizada ≠ aceptación.** La auditoría del 21-dic fue estática y declaró expresamente que no ejecutó Godot. No acredita comportamiento de runtime ni aceptación del PO.

## 4. Contradicciones y riesgos que se resuelven documentalmente

1. La etiqueta «mixótrofo (moléculas + luz)» asociada solo a un fotorreceptor puede ser científicamente incorrecta si no existe pigmento y conversión fotoquímica. Distinguir sensor de luz, fotoprotección y metabolismo fototrófico.
2. «Químico → luz → oxígeno» no debe convertirse en árbol obligatorio ni secuencia que cada linaje recorra. Las rutas pueden ramificarse y usar aceptores distintos.
3. «Colonias» no debe permanecer como locomoción: es organización de múltiples células. Puede cooperar con movimiento colectivo, pero requiere eje propio.
4. La compra de partes y el ADN como moneda no deben describirse como mutación, herencia o selección natural.
5. La hija visual pegada al jugador no cumple el requisito de descendencia autónoma. La continuidad de linaje exige individuos identificables, descendientes vivos y reglas explícitas para lisis/extinción/elección.
6. Las necesidades celulares listan carbono, nitrógeno, fósforo, azufre, micronutrientes, agua, equilibrio osmótico, temperatura, pH y gases; el corte de código auditado solo recogía tres clases abstractas de moléculas. No confundir la tabla de necesidades con sistemas implementados.

## 5. Estado de recuperación y siguientes pasos

<badge>Completado en esta rama</badge> Se ha enlazado la auditoría histórica M-01–M-04 con el Anexo 06, el diseño de protocélula y el archivo científico CC-01–CC-55; se han explicitado las correcciones y los requisitos previos a implementación.

<badge color="warning">Pendiente</badge> Antes de convertir esta matriz en especificación vigente:
1. Reauditar M-01–M-04 contra el HEAD actual de main (no contra el SHA histórico del 21-dic), incluyendo archivos, datos, escenas, consumidores y pruebas.
2. Revisar CC-01–CC-55 y sus subafirmaciones según los pendientes del índice científico; R1/R2/R3 describen revisión documentada, no cierre total ni aprobación del PO.
3. Cotejar el catálogo de materiales real del runtime y la BibliotecaMaterialesArquitectura con los catálogos históricos GENESIS/EON y el modelo del Anexo 06. No crear otro catálogo paralelo ni poblar propiedades sin fuente.
4. Definir los puntos de decisión del PO para M-02 y para el grado de agencia en M-04 antes de implementar.
5. Diseñar pruebas deterministas para metabolismo, locomoción, herencia, autonomía y continuidad de linaje; ejecutar en Godot y dispositivos objetivo cuando el trabajo se autorice.

No se propone reescribir la arquitectura ni retirar capacidades existentes. Esta matriz es un puente de trazabilidad y un contrato de preguntas pendientes, no una orden de implementación.

## 6. Procedencia

- Reconstrucción 18, Anexo 06, líneas 2875–2932 del Registro Maestro v1.6.
- Snapshot de diseño de protocélula PR #63: `fuentes_pr63_complementarias/DISENO_PROTOCELULA_SNAPSHOT.md`.
- Snapshot de auditoría M-01–M-04 PR #63: `fuentes_auditorias/AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21_SNAPSHOT.md`.
- Índice científico y snapshots CC-01–CC-55: `fuentes_cientificas/README.md`.

**No se han modificado código, datos de juego, main ni estados de PR. C.I.S.P.P.H. permanece fuera de este expediente funcional.**
