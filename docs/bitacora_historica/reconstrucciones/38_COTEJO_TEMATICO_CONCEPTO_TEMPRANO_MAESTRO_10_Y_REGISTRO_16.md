# Reconstrucción 38 — cotejo temático de concepto temprano, Documento Maestro 1.0 y Registro Maestro 1.6

**Corte de consulta:** 29-dic-2026.  
**Tipo de trabajo:** comparación documental de fuentes históricas existentes; no es una auditoría del runtime ni una aprobación de diseño.  
**Cambios de código/runtime:** ninguno.

## 1. Fuentes cotejadas e identidad

| Fuente | Ruta | Blob SHA | Extensión | Función documental |
|---|---|---|---:|---|
| Concepto temprano | `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt` | `f84617a4e58154bfdf438ff85c0447de5409400d` | 62.636 caracteres / 904 líneas | Primera visión amplia y exploratoria del videojuego |
| Documento Maestro 1.0 | `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt` | `47b011a1125433421a1c202402821e50bcff4705` | 108.699 caracteres / 683 líneas | Reorganización temática y registro histórico con corte 11-oct-2026 |
| Registro Maestro 1.6 | `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt` | `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b` | 398.450 caracteres / 3.795 líneas | Continuidad de Entradas 001–023 y anexos con corte 14-oct-2026 |

La copia `docs/Ecos_del_Cosmos_concepto_completo.txt` comparte el mismo blob SHA que el Documento Maestro 1.0; son dos rutas para un mismo contenido, no dos fuentes independientes.

El archivo adjunto `Texto pegado.txt` que originó este expediente es otra fuente: tiene 856.213 bytes, 838.144 caracteres y SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`. Sus rangos y seis consolidaciones están descritos en `REGISTRO_LECTURA_E_INTEGRIDAD.md`. No confundirlo con los tres documentos históricos de esta comparación.

## 2. Evolución de la función de cada fuente

### 2.1 Concepto temprano

Es una exposición continua de la visión. Presenta un juego de supervivencia, simulación de vida, evolución, construcción, ciencia, colonización y multijugador; combina referencias explícitas a otras obras con la exigencia de convertirlas en sistemas originales. Plantea un mundo persistente y dinámico, progresión desde formas diminutas hasta civilizaciones y exploración espacial, biomas, Ecos, música/frecuencias, Estática, enfermedades, cataclismos, terraformación y accesibilidad.

En este corte, la base técnica se expresa principalmente como 2D top-down con arte de píxeles, mientras 2.5D/3D aparecen como posibilidades o extensiones. El objetivo de 2 GB de RAM y la aspiración de una instalación menor de 500 MB se presentan como metas de diseño, no como mediciones conseguidas. La ambición multijugador tampoco demuestra que exista infraestructura online.

**Uso correcto:** fuente de visión y procedencia de ideas tempranas. No utilizarla por sí sola para decidir arquitectura, estado actual o canon narrativo.

### 2.2 Documento Maestro 1.0 — 11-oct-2026

Transforma el concepto continuo en un documento organizado en 25 secciones. Su guía de lectura establece cuatro distinciones fundamentales: confirmado por prueba del desarrollador, preparado/pendiente de prueba, idea/objetivo futuro y prototipo aislado. También indica que se eliminaron menciones nominales a videojuegos usados como referencias, conservando las mecánicas y sensaciones buscadas.

Amplía y organiza, entre otros temas:
- identidad del universo, ciclo de vida, Ecos, frecuencias y Estática;
- supervivencia, evolución, IA, reproducción y herencia;
- construcción, agricultura, crianza, fabricación e industria;
- ciencia, química, biología, paleontología, arqueología y epidemiología;
- cataclismos, civilizaciones, terraformación, multijugador y accesibilidad;
- dirección artística retro/dreamcore/liminal;
- excavación, estabilidad, soportes y construcción inmersiva;
- criterios de ciencia y materiales, arquitectura y rendimiento;
- análisis del prototipo HTML y de tres fragmentos GDScript;
- cronología de Entradas 001–010, pruebas, archivos y siguiente sesión.

La versión 1.0 describe la base 2D como el proyecto funcional de aquel corte y mantiene la prueba planetaria 3D como experimento aislado. Entrada 010 está expresamente preparada y pendiente de prueba; no se puede convertir retrospectivamente en una entrada validada por el hecho de que existan prototipos posteriores.

**Uso correcto:** fuente para comprender cómo se formalizó la visión, qué se registró como probado o pendiente en octubre y cómo se relacionaban los prototipos de aquella etapa.

### 2.3 Registro Maestro 1.6 — 14-oct-2026

Amplía el registro hasta Entradas 001–023 y contiene 14 anexos completos dentro del mismo archivo (rango histórico documentado: líneas 1786–3795). Conserva tanto el hilo de desarrollo como documentos complementarios, propuestas, instrucciones, análisis y traspasos. Entre los hitos que aparecen en el registro están construcción con vista fantasma, audio procedural, Ecos 3D, industria/investigación, ciclo día/noche y supervivencia, materiales/refugios/derrumbes, estabilización de minería, terreno no cúbico, conducta social y base de rendimiento.

El Registro 1.6 no reemplaza la función del concepto temprano ni la guía de lectura del Documento 1.0. Es una fuente histórica posterior y más extensa. Sus afirmaciones siguen sujetas a los estados y límites que cada sección/anexo declara: una entrada documentada no significa que todos sus sistemas estén en el runtime actual, que el paquete completo esté recuperado o que cada prueba siga siendo reproducible.

**Uso correcto:** fuente primaria para la cronología histórica de Entradas 001–023 y para localizar los anexos; contrastar cada afirmación de implementación con ZIP, scripts, datos, commits y pruebas de la versión correspondiente.

## 3. Diferencias que deben preservarse

| Tema | Concepto temprano | Documento 1.0 | Registro 1.6 | Tratamiento |
|---|---|---|---|---|
| Perspectiva | Predominio 2D/top-down | 2D como base, con posibilidades 2.5D/3D | Registra prototipos 3D y experimentos separados | No convertir el experimento 3D en reemplazo automático de la base 2D ni resolver la visión posterior sin decisiones del PO |
| Referencias externas | Menciona franquicias/obras por nombre | Declara que retira nombres y conserva mecánicas/sensaciones | Conserva historial de referencias y entregas | Mantener referencias como procedencia; el diseño final debe ser original y respetar licencias |
| Rendimiento | 2 GB RAM y menos de 500 MB como objetivos | Repite metas y exige medición | Registra restricciones y pruebas de etapas | Son objetivos, no garantías; exigir mediciones en hardware acordado |
| Evolución y vida | Gran visión de evolución, reproducción y ecosistemas | Organiza los sistemas por tema y etapa | Registra módulos/hitos y límites de prototipos | Separar visión, contratos de diseño, código y comportamiento validado |
| Construcción/geología | Ambición de construcción y mundo editable | Expande excavación, soportes, estabilidad y física | Registra entradas/prototipos y sus resultados | Las heurísticas antiguas no equivalen a geomecánica ni a física estructural completa |
| Ciencia | Ciencia integrada a la jugabilidad | Añade criterios de materiales y simulación educativa | Amplía sistemas, recursos y anexos | Vincular cada afirmación científica con su fuente y distinguir simplificación/ficción |
| Estado del proyecto | Visión, sin inventario de implementación por sí sola | Distingue probado, preparado, futuro y aislado | Añade más entradas y pruebas históricas | Ninguna fuente histórica sustituye la verificación del HEAD y la aceptación actual |

## 4. Jerarquía de consulta por pregunta

| Pregunta | Consultar primero | Complementar con |
|---|---|---|
| ¿Cuál era la visión inicial? | Concepto temprano | Documento 1.0 para ver cómo se reorganizó |
| ¿Cómo se formalizó la visión en octubre? | Documento Maestro 1.0 | Concepto temprano y anexos pertinentes del Registro 1.6 |
| ¿Qué se registró en las Entradas 001–023? | Registro Maestro 1.6 | ZIP/archivos de cada entrada y matriz de evidencias |
| ¿Qué está realmente en el juego actual? | HEAD actual de `main`, escenas, scripts, datos y pruebas | Informes históricos solo como pistas/procedencia |
| ¿Qué decidió el PO y sigue vigente? | Instrucción explícita más reciente del PO y registro de decisiones | Fuentes históricas para entender el contexto |
| ¿Qué se puede reutilizar? | Código/recursos reales y sus dependencias/licencias | Inventarios de capacidades y matrices de integración |

## 5. Destino correcto dentro del sistema documental

- **Colmena:** conserva el índice, la autoridad de consulta, los enlaces entre las tres fuentes, sus estados y las advertencias de interpretación. No copia los textos completos.
- **Archivo histórico GENESIS/EON:** mantiene los documentos originales y las versiones históricas sin reescritura.
- **Reconstrucciones 01–37:** conservan las síntesis temáticas, cronologías, matrices, anexos, inventarios, verificaciones y auditorías derivadas ya realizadas.
- **Ideas I-001–I-032:** permanecen en el registro de ideas con su procedencia y estado; no se convierten en requisitos por aparecer en los conceptos.
- **Decisiones del PO:** solo reciben decisiones aprobadas expresamente; las formulaciones antiguas se conservan como antecedentes cuando fueron modificadas.
- **Ciencia CC-01–CC-55:** mantiene su matriz y fuentes propias; las menciones generales de ciencia en los conceptos no sustituyen la verificación de cada afirmación.
- **Arquitectura y diseño de sistemas:** reciben requisitos y relaciones extraídos, cada uno etiquetado como visión, propuesta, aprobado, prototipo o implementado.
- **Pruebas y progreso:** conservan el SHA/paquete/fecha/entorno/semilla/procedimiento y el alcance exacto de cada resultado.
- **Trello:** refleja bloques de trabajo y puertas de revisión; no debe convertirse en copia del archivo histórico.

## 6. Conflictos y límites que siguen abiertos

1. **2D frente a 2.5D/3D:** los textos representan etapas distintas de la visión. La existencia de experimentos 3D no decide por sí sola la perspectiva definitiva ni permite descartar capacidades 2D.
2. **Entradas homónimas:** las Entradas 001–023 del Registro GENESIS/EON no deben confundirse con la numeración de ORIGIN 001 iniciada posteriormente. El número solo tiene significado con su línea, fecha y fuente.
3. **Entrada 010:** su estado de octubre era preparado/pendiente de prueba. Las entregas posteriores de ORIGIN/010A son otra línea de trabajo y deben vincularse, no fusionarse nominalmente.
4. **Prototipo HTML:** el Documento 1.0 describe funciones y límites; eso no demuestra que el ZIP ejecutable o su código fuente estén actualmente disponibles.
5. **Rendimiento y tamaño:** los objetivos de RAM/tamaño requieren mediciones reproducibles.
6. **Multijugador persistente:** es visión de largo plazo, no una función demostrada por estos documentos.
7. **Ciencia y ficción:** los Ecos, la Estática y fenómenos extraordinarios pueden ser ficción interna; no atribuirles evidencia científica terrestre.
8. **Anexos:** el texto íntegro dentro del Registro 1.6 no demuestra que cada archivo individual original y su hash independiente estén disponibles.

## 7. Próximos cotejos, por prioridad

1. Completar la comparación de decisiones del Registro 1.6 frente a las instrucciones posteriores del PO, asignando estado vigente/histórico/sustituido/pendiente.
2. Reconciliar ZIP 009, 010 y 023 con los manifiestos y el código actual, archivo por archivo; no inferir equivalencia por nombre o número.
3. Recuperar o localizar el prototipo HTML ejecutable y los tres fragmentos GDScript originales; mientras no estén disponibles, conservar solo el análisis textual.
4. Verificar CC-01–CC-55 por afirmación y fuente, sin considerar una matriz completa como validación científica completa.
5. Revalidar ramas, PR, comentarios, revisiones, CI y artefactos citados frente al estado vivo de GitHub.
6. Mantener separadas las pruebas históricas del runtime actual y la aceptación expresa del PO.

## 8. Dictamen

El concepto temprano, el Documento Maestro 1.0 y el Registro Maestro 1.6 son fuentes complementarias de generaciones distintas. No son duplicados exactos ni deben colapsarse en una sola narración. El primero preserva la visión inicial; el segundo formaliza temas y estados de prototipo; el tercero extiende la historia y sus anexos. La Colmena debe hacer visible esta jerarquía y dirigir a la fuente correcta según la pregunta, mientras las reconstrucciones conservan el análisis y los documentos originales mantienen su identidad histórica.

Este cotejo es temático y estructural. No afirma haber completado una comparación palabra por palabra de los tres documentos ni una auditoría de cada archivo binario, commit o prueba que mencionan.


## 7. Cotejo literal de las secciones 1–25 del Documento Maestro 1.0 frente al Registro 1.6

**Comprobación reproducible realizada el 29-dic-2026:** se compararon los textos de las secciones numeradas 1–25, delimitando cada sección por sus encabezados principales en ambos archivos.

- Secciones **1–24**: el texto completo de cada sección coincide exactamente entre el archivo Ecos_del_Cosmos_concepto_completo29.txt (Documento Maestro 1.0) y el Registro Maestro 1.6.
- Sección **25 — Registro de cierre de la jornada**: el contenido textual coincide; el Registro 1.6 añade después un separador de sección para continuar el documento.
- El Registro 1.6 conserva así la base conceptual y cronológica del Documento 1.0 sin reescribir sus secciones 1–24. La ampliación sustantiva del registro aparece después del cierre 25.
- El Registro 1.6 añade las secciones **26–56** (31 bloques numerados), que extienden la cronología, decisiones, pruebas y anexos. Entre ellas se encuentran: Entradas 011–023; prueba reportada de Entrada 016/018/019/023; inteligencia social, lenguaje acústico y geometría; arquitectura modular y organización de escenas/scripts; integración gradual del prototipo HTML; dirección visual/legibilidad; relación separada con C.I.S.P.P.H.; referencias/licencias; guía para Claude; lista de comparación con versiones anteriores; y el bloque de 14 anexos íntegros.
- La sección 56 tiene 116.160 caracteres según el conteo del contenido descargado de GitHub; su índice específico y los rangos de anexos están documentados en la reconstrucción 08.

**Límites:** esta comprobación no compara todavía el Concepto temprano de 62.636 caracteres contra las secciones 1–24 ni hace una extracción semántica exhaustiva de cada adición. Tampoco determina que las 31 secciones añadidas estén vigentes hoy: siguen siendo registros históricos sujetos a las instrucciones posteriores del PO, la evidencia de archivos/pruebas y las reconciliaciones 39–42. La igualdad textual entre 1.0 y 1.6 tampoco significa que los metadatos, la guía de lectura, los índices o el estado operativo completo sean idénticos.


## 8. Cotejo textual preliminar del Concepto temprano frente al Documento Maestro 1.0

Se hizo una comparación computacional adicional entre el concepto temprano (62.636 caracteres; 904 líneas) y el Documento Maestro 1.0 (108.699 caracteres; 683 líneas), ambos conservados en main.

- Al segmentar el texto por oraciones, el concepto temprano produjo 243 unidades comparables; 214 aparecen exactamente en el Documento Maestro 1.0 después de normalizar mayúsculas, tildes y puntuación.
- Las 29 unidades no idénticas no equivalen automáticamente a contenido perdido. La revisión de sus coincidencias más cercanas muestra tres patrones: frases reescritas o integradas en secciones temáticas; referencias nominales a juegos/obras que la guía de 1.0 dice haber retirado deliberadamente, conservando mecánicas y sensaciones; y formulaciones compactadas o repartidas entre varias secciones.
- Como métrica auxiliar, una subsecuencia común más larga conserva 8.389 de 8.779 tokens del concepto temprano en el mismo orden (95,56 %). Los bloques consecutivos de cinco palabras conservados alcanzan 8.155 de 8.756 (93,14 %).

**Interpretación limitada:** estos porcentajes miden coincidencia textual tras normalización, no equivalencia semántica ni cobertura de ideas. No demuestran que cada matiz, ejemplo, restricción o intención del concepto temprano esté conservado. Tampoco permiten llamar «pérdida» a cada oración reformulada. Las 29 unidades no idénticas quedan como lista de revisión semántica: comprobar si su función está preservada, transformada, deliberadamente retirada o realmente ausente.

**Siguiente paso:** revisar esas 29 unidades una por una y registrar su destino en una matriz de trazabilidad, sin duplicar contenido que ya esté en 1.0/1.6 y sin eliminar la formulación original del concepto temprano.
