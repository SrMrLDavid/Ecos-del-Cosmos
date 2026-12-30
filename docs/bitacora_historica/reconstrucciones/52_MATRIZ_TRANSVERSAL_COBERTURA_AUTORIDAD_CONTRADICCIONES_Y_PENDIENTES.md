
# Reconstrucción 52 — Matriz transversal de cobertura, autoridad, contradicciones y pendientes de las seis consolidaciones

**Fuente primaria:** Texto pegado.txt, seis consolidaciones independientes (líneas 1788–1793).
**Hash de la fuente:** SHA-256 3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c (856.213 bytes).
**Alcance:** reconciliación transversal posterior a las Reconstrucciones 46–51. No sustituye los documentos temáticos, ni certifica todos los datos científicos, los binarios, runtime o aceptación.

**Navegación de la red:** [Grafo micelial documental](../GRAFO_MICELIAL_DOCUMENTAL.md) explica las relaciones entre fuentes y destinos; [Reconstrucción 53](53_INDICE_GRANULAR_COBERTURA_TEMAS_FUENTE_Y_DESTINOS.md) localiza temas por fuente; [Colmena](../../COLMENA.md) es el índice principal.

## 11. Actualización de cobertura del Documento Maestro 1.0, anexos y QA — 29-dic-2026

### Cobertura estructural del Maestro 1.0

La Reconstrucción 53 incorpora una tabla de las 25 secciones numeradas del Documento Maestro 1.0 (corte 11-oct-2026). Se verificó que existen 25 filas únicas, sin secciones omitidas, y cada una tiene al menos un destino documental. La ampliación conceptual previa (líneas 203–1105) se conecta a Reconstrucciones 01 y 38. Esta matriz de rutas no equivale a lectura semántica exhaustiva de cada claim ni a implementación.

### Dos diferencias semánticas del concepto temprano

Reconstrucción 38 fue afinada con inspección directa de las fuentes:
- «Mapa compartido con otros animales»: el concepto temprano lo formula como sensación comunitaria; Maestro 1.0 conserva universo social compartido y encuentros entre jugadores, pero no especifica si se trata de avatares animales, fauna autónoma o ambas cosas. Permanece como ambigüedad histórica, no como requisito cerrado.
- Cuidado de criaturas y producción de recursos: Maestro 1.0 §5 describe corrales con alimento/espacio/seguridad/enriquecimiento, obtención de notas u otros recursos según biología y relación con investigación/bienestar/asentamiento/defensa. La idea está preservada a nivel conceptual; métodos, cantidades, rendimientos, costes y balance siguen por especificar.

### Custodia comprobada de los 14 anexos

- Los 14 cuerpos textuales están preservados dentro del Registro Maestro v1.6.
- Anexos 02–04: transcripciones en Reconstrucciones 09 y 07.
- Anexos 05–14: transcripciones cotejadas con los rangos del registro en Reconstrucciones 17–26; coincidencia textual exacta tras normalizar saltos/espacios.
- Anexo 01: su cuerpo (8.716 tokens) aparece en el mismo orden dentro del concepto temprano; no es identidad binaria. El SHA histórico declarado `8fc779...` difiere del archivo adjunto del PO (`3ce53c...`).
- Búsqueda viva 30-dic: cero coincidencias exactas por basename para los 14 archivos individuales en el árbol recursivo de `main` (14.417 entradas, árbol completo) y en los archivos cambiados de PR #1/#14/#33/#63/#69. Esto no demuestra ausencia en todos los commits/ramas/ZIP/LFS/bibliotecas/equipos locales.
- Ningún SHA-256 histórico de los 14 originales independientes se ha recalculado contra un binario independiente disponible. No recrear esos originales bajo su nombre/hash.

### QA local con alcance explícito

- 13 documentos de entrada/expediente/matriz: 508 apariciones de enlaces Markdown locales, 117 destinos únicos, cero destinos ausentes en el árbol de la rama al HEAD `92b740d09e397e886bcc273e9eb0621705b2bfdf`.
- Reconstrucciones 46–51: 55 apariciones, 34 destinos únicos, cero destinos ausentes.
- Reconstrucción 53: 74 destinos locales únicos, cero destinos ausentes; 25/25 filas del Maestro 1.0.
- No incluye validación de URLs externas, anchors remotos o cada documento del repositorio. El QA global permanece abierto.

Estos resultados amplían la cobertura y corrigen cortes obsoletos; no cierran BIT-001 ni certifican los archivos binarios, la ciencia, las licencias, las PR históricas o el runtime.


## 1. Objetivo

Las seis partes contienen mezclas de ideas, decisiones, problemas, preguntas, cambios de numeración, informes técnicos, referencias, PR, commits, pruebas y conversaciones sobre otros proyectos. Esta matriz no las copia juntas. Identifica:
- qué aporta cada parte;
- a qué documento especializado se destinó;
- qué documentos sirven como fuente de autoridad por tema;
- qué conflictos ya fueron reconciliados;
- qué temas siguen sin decisión o evidencia;
- qué necesita verificación adicional antes de declarar la recuperación completa.

La matriz es el puente de navegación. El contenido detallado permanece en los documentos enlazados y no en un nuevo archivo monolítico.

## 2. Mapa de las seis fuentes

| Consolidación | Contenido dominante | Reconstrucción principal | Estado de esta pasada |
|---|---|---|---|
| Parte 1 (125.755 caracteres) | Concepto, universo, prototipos, entradas históricas, sistemas iniciales, fundamentos y límites de evidencia. | [46](46_COTEJO_SEMANTICO_PARTES_1_Y_2_ALCANCE_PROTOTIPOS_Y_PARIDAD.md) + [47](47_CRONOLOGIA_ENTRADAS_GENERACIONES_Y_LINAJES_PR_PARTES_1_2.md) | Cotejo semántico inicial y cronología inicial; faltan artefactos/diffs y cobertura fina por claim. |
| Parte 2 (103.548) | Evolución de líneas GENESIS/EON/ORIGIN, herramientas, PR, licencias, pruebas, decisiones y prototipos. | [46](46_COTEJO_SEMANTICO_PARTES_1_Y_2_ALCANCE_PROTOTIPOS_Y_PARIDAD.md) + [47](47_CRONOLOGIA_ENTRADAS_GENERACIONES_Y_LINAJES_PR_PARTES_1_2.md) | Primera reconciliación y mapa de relaciones; no es inspección completa de todas las ramas/PR. |
| Parte 3 (108.537) | R-01/R-02, evolución, muerte/linaje, IA ecológica, Ecos, filogenia, reproducción, catástrofes y curiosidad. | [48](48_RECONCILIACION_PARTE3_ECOLOGIA_FILOGENIA_REPRODUCCION_EXPERIENCIA.md) | Reconciliación temática; contratos y validación primaria pendientes. |
| Parte 4 (57.184) | Archivo Spore, continuidad, microhábitats, escala, movimiento, entrada dinámica y numeración. | [49](49_RECONCILIACION_PARTE4_ARCHIVO_SPORE_MICROHABITATS_ESCALA_CONTROLES.md) + addenda en [45](45_REFERENCIAS_SPORE_P1_P2_PROCEDENCIA_Y_LIMITES.md) | Repos privados/públicos diferenciados; preguntas científicas y pruebas físicas pendientes. |
| Parte 5 (96.051) | Aceptación 010A, mundo celular, observaciones del PO, evolución/editor 010B, cinemática, Admin, I-029/30/31 y Colmena. | [50](50_RECONCILIACION_PARTE5_ACEPTACION_010A_CINEMATICA_ADMIN_COLMENA.md) | Reconciliación y condiciones de aceptación; 010A aún no aceptada. |
| Parte 6 (87.786) | Reinicio cósmico, Poincaré, main/N1/Spore, arquitectura, protocolos, cinemática y lotes de capacidades 001–009. | [51](51_RECONCILIACION_PARTE6_REINICIO_COSMICO_MAIN_N1_SPORE_Y_CAPACIDADES_001_009.md) | Primera reconciliación temática con addenda de detalles; preparación PR #68 no integrada. |

## 3. Mapa de autoridad documental

Un documento especializado puede ser fuente de autoridad para un aspecto, mientras la reconstrucción histórica conserva procedencia y el estado de la conversación original. No hay una única fuente para todo.

| Tema | Documento de destino / fuente de autoridad actual | Regla |
|---|---|---|
| Colmena e índice general | docs/COLMENA.md | Índice central; enlaza, no duplica contenido. |
| Bitácora y procedencia | docs/bitacora_historica/README.md; MAPA_SEIS_CONSOLIDACIONES.md; HALLAZGOS_HISTORICOS_Y_HUECOS.md; Reconstrucciones 46–52 | Preservan historia, cortes y huecos; no reemplazan requisitos vivos. |
| Generaciones y Entradas | docs/REGISTRO_DE_VERSIONES.md; docs/ORIGIN_001.md; docs/HOJA_DE_RUTA.md; PROGRESO.md y docs/PROGRESO.md | Interpretar cada archivo según su línea temporal; no mezclar GENESIS/EON/ORIGIN. |
| Decisiones/ideas I-001–I-032 | Reconstrucciones 39, 42; docs/IDEAS.md cuando la versión/branch sea la fuente aplicable | Las fichas llevan ID, procedencia y estado; propuesta no es decisión. |
| Biología/evolución | Reconstrucción 02; Reconstrucciones 48, 50, 51; estudios científicos de CC-01–CC-55 | Diferenciar ciencia, extrapolación ficticia y mecánica jugable; claims se validan por separado. |
| Sistemas y dependencias | Reconstrucción 13; matrices de integración funcional y documentos de arquitectura | El consumidor, entradas/salidas y contrato importan más que el nombre del archivo. |
| Evidencia/pruebas/aceptación | Reconstrucción 14; docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md | Asociar prueba con SHA/entorno/acciones; CI ≠ prueba física ≠ aceptación. |
| 010A/010B y orden de trabajo | docs/COORDINACION_CHATGPT_010A_010B.md; docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md; docs/GUIA_PRUEBA_PO_010A.md; docs/MANIFIESTO_PAQUETE_010A.md | 010A debe cerrarse y aceptarse antes de comenzar 010B/Entrada 011. |
| Dirección visual/audio | Reconstrucción 05; Reconstrucciones 48/50; reportes de revisión visual/audio | Dirección actual artesanal stop-motion, audio original/orgánico; calidad requiere inspección/escucha. |
| Colisiones/catástrofes | docs/DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md; docs/DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md; plan/auditorías de cinemática | Diferenciar impacto, sobrevuelo, acreción y evento multiescala; persistencia y evidencia por seed. |
| Spore | docs/referencias/spore/README.md; INDICE_MAESTRO.md; estudios 001–005; manifiestos; submódulo privado | Originales privados; índices/estudios públicos; no copiar recursos protegidos. |
| N1/Thrive y código externo | docs/ESTUDIO_N1_THRIVE_BIBLIOTECAS_Y_PATRONES.md; INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md; DECISION_TECNICA_LENGUAJES_Y_RUST_GODOT_2026-12-26.md | Estudiar patrones y licencias; material aislado no es runtime. |
| PR #68 lotes 001–009 | PR #68; Reconstrucciones 43 y 51 | Contratos/datos preparados fuera de runtime, pendientes de parseo, integración y benchmark. |
| Tareas y estado | Trello BIT-001, ARQ-001 y auditorías enlazadas; PR/Issues correspondientes | La tarjeta refleja realidad del juego; no convertir existencia de informe en cierre de función. |
| Proyecto académico | Frontera de separación CISPPH_SEPARADO.md | No importar requisitos, nombres o datos de ese proyecto a documentación pública del juego. |

## 4. Contradicciones y ambigüedades reconciliadas

| Tema/conflicto | Lecturas encontradas | Resolución registrada | Evidencia/estado |
|---|---|---|---|
| Entrada, subentrega, DB y PR | Números parecidos se usaron en escalas distintas. | Mantener capas separadas: generación/Entrada oficial, letra/subentrega, iteración, build, PR y commit. | Reconstrucción 47; no renumerar automáticamente. |
| GENESIS/EON/ORIGIN | Mismo número puede aparecer en generaciones distintas. | GENESIS y EON son generaciones históricas; ORIGIN es tercera generación y reinicia el proyecto/hilo de desarrollo. | Registro de Versiones y Reconstrucción 47. |
| Dos PROGRESO | Una lectura previa atribuía EON 001–011 a raíz. | Raíz registra ORIGIN 001–011 desde reinicio 07-dic; docs/PROGRESO mantiene EON Entrada 012 (dos anotaciones) y addenda. | Contenido e historial Git verificados en Reconstrucción 47. |
| Entradas 024–038 / 038 v2 | El registro 1.5 contiene contradicción entre portada/fecha/índice; informes citan 78 scripts, 127 checks y 8 pruebas. | No convertir 024–038 en quince hitos aceptados. 038 v2 se mantiene informe/paquete histórico no recuperado ni probado por el PO. | Reconstrucciones 46/47. |
| Entrada 100 | Apareció como umbral para cambiar de fase. | El número no cambia fase de desarrollo; se requieren criterios de estabilidad/calidad/alcance. | Reconstrucción 47. |
| 004.1 vs 010v2/010A.x | Subentrega técnica y número de Entrada parecían chocar. | 004.1 es subentrega de entrada adaptable; 010 es Entrada; 010A.x iteración complementaria. | Reconstrucción 49. |
| 005A–005F | PR #10–#14 se numeran como serie, pero usan base común. | Son subentregas con ramas paralelas sobre base documental, no secuencia de herencia automática. | Reconstrucciones 43/47. |
| 010A/010B y 010C–010G | La fuente histórica usa letras y planes más amplios. | 010A/010B son subentregas; 010C–010G solo propuestas provisionales, no entregas ni permiso vigente. | Reconstrucciones 48/50. |
| Main vs ramas 010A | PR #61/#62/#65/#67 y cambios posteriores en main divergen. | Comparar por commit/diff; no sumar conteos ni asumir que una PR abierta está integrada. | Reconstrucciones 47/50/51. |
| PR #56/#57 y #66 | Ramas paralelas o propuesta sustituida. | Conservar cada historia; no fusionar/eliminar por número; #66 se conserva como sustituida. | Reconstrucciones 47/51. |
| Spore manifiestos | Recon49 no halló CSV en raíz privada. | CSV e informes están en el repo público Ecos docs/referencias/spore; privado conserva originales; submódulo conecta. | Addenda Recon45/49/51 y tree Git. |
| Conteo PR #68 | Recon43 registró 12+12; el listado actual es 24+24. | Conservar ambos como cortes distintos: antiguo 12+12; inventario vivo 24 GDScript +24 JSON, 58 rutas totales. | PR #68/files list y Recon43/51. |
| N1/Thrive | Bibliotecas están en juego/. | .gdignore/estudio las identifican como externas/experimentales, fuera del runtime; patrones sí pueden adaptarse independientemente. | Estudio N1 e inventario externo. |
| Hijas celulares | División visible pudo interpretarse como reproducción funcional. | Crear hijas visuales no equivale a metabolismo/autonomía/linaje persistente. | Observación PO y Recon50/51. |
| Impacto planetario | Algunas escenas eran casi-acierto/sobrevuelo. | Impacto debe contactar; sobrevuelo debe etiquetarse; un seed no valida todos. | Recon50/51 y auditorías. |
| I-030/I-031 | Descripciones sobre planeta con biosfera y sucesos cósmicos se ampliaron. | I-030 historia de biosfera/mundo; ampliación multiescala registrada; I-031 historia cósmica; ambas siguen propuesta/teoría, no canon. | Recon42/48/50/51. |
| Manzana/Poincaré | Analogía popular prometía reconstrucción/Big Bang. | Poincaré bajo condiciones matemáticas; manzana como símbolo, no garantía de física. | Recon33/50/51. |
| Recursos y limpieza | “Optimizar” podía interpretarse como borrar. | Preservar, inventariar, comparar, reparar o sustituir con prueba de equivalencia/mejora; cuarentena no es eliminación. | Recon39/51 y plan main. |

## 5. Estados que no se deben confundir

| Evidencia disponible | Qué demuestra | Qué no demuestra |
|---|---|---|
| Documento/idea | La idea/decisión fue registrada. | Que esté aprobada, implementada o probada. |
| Archivo en una rama/PR | El archivo existe en ese commit. | Que sea parte de main/runtime o que compile. |
| JSON sintácticamente válido | Estructura parseable por validador utilizado. | Que esquema, referencias y comportamiento sean correctos. |
| GDScript en PR | Código preparado. | Que Godot 4.7.2 lo importe/ejecute sin error. |
| Workflow SUCCESS | El conjunto de pasos de ese workflow pasó en ese SHA/entorno. | Prueba física, calidad visual/audio, rendimiento en hardware del PO o aceptación. |
| Captura renderizada | Se vio una salida en un entorno concreto. | Interactividad, estabilidad, todas las semillas o otros dispositivos. |
| ZIP extraído/verificado | Integridad según el método y manifiesto asociado. | Que incluya ejecutable, Android, o la misma revisión si SHA difiere. |
| Prueba física del PO | Comportamiento observado en ese dispositivo/paquete. | Que todas las plataformas/semillas se comporten igual. |
| Aprobación explícita del PO | La versión/alcance probado fue aceptado. | Que futuros cambios permanezcan aceptados sin revalidación. |
| PR merged | Contenido integrado en la rama destino. | Que esté desplegado/funcione en todos los entornos. |

## 6. Decisiones vigentes y propuestas que siguen abiertas

### Decisiones que se conservan como aprobadas o directrices del PO
- Dirección visual artesanal: plastilina, papel, cartón, madera, telas/materialidad física y stop-motion sutil; no el antiguo estilo retro/dreamcore como prioridad.
- Audio original, orgánico, variado, no repetitivo; no recrear casi idénticamente audio de referencias.
- 010A antes de 010B; aceptar 010A con paquete y prueba del PO.
- Mundo cósmico/planetario por semilla coherente; conservar continuidad entre historia/cinemática/juego.
- Detección de entrada por dispositivo real y no mostrar controles táctiles en PC sin uso táctil.
- Ecos como comunicación con efectos perceptibles en el mundo; no solo ondas decorativas.
- Autonomía/evolución deben respetar etapas; no simular criaturas grandes con sistemas de microbios.
- I-019 editor inmersivo de criatura está aprobado conceptualmente por el PO; falta implementarlo y mantener pruebas/costes/linaje.
- Preservar ideas/capacidades históricas antes de reemplazarlas; reusar/fusionar solo con dependencias conocidas y pruebas.
- Repositorio CISPPH separado.

### Propuestas/teoría que siguen sin canon o implementación acreditada
- I-030/031 y memoria cósmica multiescala.
- Manzana como misterio narrativo (historia original del PO aún por recuperar).
- Catástrofes y eventos universales como mecánica procedural completa.
- IA ecológica avanzada por etapas, civilizaciones y sociedades autónomas.
- Modelo universal de linaje/HGT/filogenia reticulada.
- Catálogo y animación de reproducción avanzada.
- Menú/observatorio universal completo I-029.
- Admin como herramienta interna final, protegida y excluida de distribución.
- Los contratos de PR #68 y sus presupuestos LOD hasta parseo/integración/benchmark.
- ORIGIN 002 para colisión multicuerpo detallada.

## 7. Requisitos funcionales históricos que deben permanecer recuperables

No se debe reducir la visión del videojuego a los sistemas del prototipo microbiano actual. El historial GENESIS 001–023 contiene una visión más amplia que debe permanecer indexada para reevaluación:
- construcción modular/vista fantasma;
- industria, investigación, materiales, refugios y supervivencia;
- geología, derrumbes y terrenos no cúbicos;
- ecos 3D, comunicación por señales e identidad planetaria;
- audio procedural;
- comportamiento social, amenazas interpretables y aliados;
- geometría planetaria variable;
- ecosistemas/cadenas alimentarias, migración y poblaciones;
- etapas multicelulares, sociedades, civilizaciones y exploración cósmica;
- accesibilidad y optimización para hardware modesto.

Preservar no significa prometer que todas estén implementadas en ORIGIN 001; significa que no deben perderse por una limpieza del prototipo.

## 8. Fuentes y referencias que todavía requieren verificación

1. Reconstrucción 41 y matrices CC-01–CC-55 contienen 56 referencias bibliográficas y 86 URLs únicas en el índice de fuentes, pero esas cantidades no prueban que cada URL haya sido abierta o que cada claim esté validado.
2. La sexta parte contiene títulos de páginas sin URL completa. Reconstrucción 51 los guarda como títulos de búsqueda, sin inventar enlaces.
3. Algunas referencias fueron títulos citados en resúmenes o conversaciones, no lecturas directas de fuente primaria.
4. Fuentes de ciencia planetaria/cosmología deben verificar el claim concreto, fecha, autoría y contexto; una noticia no sustituye al paper.
5. Licencias de repositorios/código/recursos deben comprobarse por versión, directorio y archivo; un README o LICENSE superior no garantiza cada asset.
6. No redistribuir Spore; los CSV Git/LFS no prueban hash del contenido LFS.
7. Búsquedas de herramienta/asset deben dejar URL exacta, fecha, versión, licencia, alcance y decisión de uso. No fabricar URL cuando la exportación solo conserva el título.

## 9. Archivos/artefactos y pruebas aún no recuperados o no certificados

- Paquete/ZIP/respaldos independientes de Entrada 038 v2 y aceptación física.
- CRC32/SHA-256 verificables de los ZIP antiguos cuando se disponga de los bytes; no confundir manifiesto histórico con archivo recuperado.
- Verificación individual de objetos LFS y activos Spore; inventario de rutas no basta.
- Diffs completos, revisiones, comentarios, workflows, artefactos y logs para PR históricas de las partes 1–6.
- Pruebas físicas de 010A en el PC objetivo, móvil/mando/táctil y mediciones RAM/CPU/FPS/carga.
- Pruebas auditivas humanas de mezcla y sonido orgánico.
- Revisión de semillas y cinemáticas de impacto/sobrevuelo/acrección más allá de los seeds del informe.
- Parseo/ejecución Godot 4.7.2 de los contratos GDScript de PR #68; pruebas y benchmark de LOD.
- Verificación de persistencia de identificadores, linaje, reproducción y migración.
- Mantener la diferencia temporal: la sexta parte decía que I-021–I-024 no se habían localizado en aquel momento; Reconstrucción 42 recupera después su procedencia en PR #14. El pendiente es comprobar el contenido íntegro/actualización si cambia su autoridad, no buscar fichas inexistentes ni crear duplicados.
- Recuperación de la historia original de la manzana del PO, si existe en un adjunto/chat no accesible.
- Inspección de referencias por claim y derechos de uso.
- Estado actual de ramas/backups/Trello/PR, actualizado en cada corte; snapshots históricos no deben reutilizarse como inventario vivo.

## 10. Proyecto separado y límites de privacidad

La fuente contiene material de más de un proyecto. Solo se han organizado los contenidos del videojuego. C.I.S.P.P.H. permanece en repositorio separado y la documentación pública del juego solo contiene una nota de frontera; no se trasladan datos, nombres, requisitos ni documentos académicos. El archivo bruto no se sube a ninguno de los repositorios del videojuego porque mezcla contextos y no es una estructura documental adecuada.

## 11. Criterio para declarar BIT-001 completamente integrado

No basta con que existan seis reconstrucciones. BIT-001 podrá cerrarse cuando se cumplan y documenten todos estos puntos:

- [ ] Cada consolidación y sus subtemas tienen destino especializado y enlaces bidireccionales desde el mapa/Colmena.
- [ ] Cada afirmación histórica relevante conserva procedencia y fecha/versión, sin duplicar ni ocultar conflictos.
- [ ] Cada decisión del PO está distinguida de idea/propuesta/investigación/implementación.
- [ ] La cronología de entradas, versiones, builds, PR y commits está reconciliada; excepciones pendientes quedan identificadas.
- [ ] Los documentos maestros existentes están enlazados a fuentes históricas y no se han reemplazado por resúmenes.
- [ ] Las referencias científicas tienen claims/fuentes verificables o están etiquetadas como títulos incompletos/pedientes.
- [ ] Los ZIPs/manifiestos/recursos tienen existencia, SHA, alcance y límite de verificación explícitos.
- [ ] Las ramas/PR/checks/artefactos principales se cotejaron contra los commits exactos y se distinguen de main.
- [ ] Las propuestas de capacidades preparadas están enlazadas a consumidores, contratos, pruebas y fase de integración.
- [ ] Colmena y Trello representan el estado real y cada pendiente tiene responsable/relación.
- [ ] Proyecto académico separado no está mezclado.
- [ ] Se realizó una revisión final de enlaces, nombres de archivos, duplicados y contradicciones, sin tocar main ni borrar historia.
- [ ] El PO recibe un informe claro de lo incorporado y de los huecos que no se pudieron resolver.

## 12. Estado al cierre de esta matriz

Las seis partes tienen una primera reconstrucción específica:
- Partes 1–2: 46–47.
- Parte 3: 48.
- Parte 4: 49.
- Parte 5: 50.
- Parte 6: 51.

La matriz global queda preparada como mapa de autoridad y conflictos, pero **no se declara BIT-001 cerrado**. Hace falta un pase final de cobertura bidireccional, validación de enlaces, verificación de artefactos/hashes disponibles, reconsulta de estado vivo de PR/Trello y confirmación de que no se dejó un contenido relevante fuera de su documento de destino.


## Addendum de resolución cronológica — I-021–I-024 e I-019

La lista de pendientes original decía comprobar si I-021–I-024 seguían ausentes. Esa formulación se actualiza: Reconstrucción 42 ya recupera su procedencia en PR #14 y las distingue de I-025–I-028 de PR #33. La ausencia reportada en la sexta consolidación es un snapshot anterior, no un hueco documental actual.

I-019 se mantiene conceptualmente aprobado por el PO (13-dic-2026), pero la decisión sobre su ubicación estructural A/B/C y el diseño técnico seguía pendiente antes de E011. No confundir aprobación de concepto con aprobación de arquitectura o implementación.


## 13. Anexos históricos 01–14: contenido conservado frente a recuperación binaria

La bitácora y los expedientes históricos se apoyan en 14 anexos referidos durante conversaciones anteriores. Su contenido textual ha sido cotejado y preservado en los documentos de destino, pero eso no equivale a recuperar 14 archivos independientes con sus bytes, nombres originales y hashes:

| Anexo | Destino / cotejo | Qué se pudo afirmar |
|---|---|---|
| 01 | Registro Maestro v1.6 y Reconstrucción 38 | El contenido del anexo está dentro del registro maestro; Reconstrucción 38 compara la relación con el concepto temprano. No es identidad binaria del adjunto original. |
| 02 | Registro Maestro v1.6, líneas 2697–2723; Reconstrucción 09 | Transcripción comparada literalmente después de normalizar espacios/saltos. |
| 03 | Registro Maestro v1.6, líneas 2724–2803; Reconstrucción 07 | Cuerpo preservado y comparado. |
| 04 | Registro Maestro v1.6, líneas 2804–2838; Reconstrucción 07 | Cuerpo preservado y comparado. |
| 05–14 | Reconstrucciones 17–26 | Los diez cuerpos comparan exactamente tras normalizar espacios/saltos; el anexo 05 tenía una frase editorial previa, no parte del cuerpo. |

No se debe afirmar que se recuperaron los 14 archivos originales. La búsqueda de archivos independientes no obtuvo coincidencia exacta para los nombres declarados en las PR #1, #14, #33, #63 y #69, pero eso no prueba que nunca existieran o que no estén en otras ramas, commits, adjuntos, respaldos o repositorios. No se recalcularon SHA-256 individuales de cada adjunto.

La fuente original de la cuarta conversación describe un adjunto de 102.400 bytes truncado al final; se conserva su frase final en Reconstrucción 44/49 y no se inventa continuación. La fuente Texto pegado.txt sí tiene su propio SHA-256 y seis líneas/consolidaciones identificadas, pero no es el reemplazo de esos 14 archivos independientes.

Este punto importa para BIT-001: **contenido textual preservado**, **archivo original recuperado** e **integridad binaria verificada** son tres estados distintos.

## 14. Prueba de navegación y enlaces — alcance del control (29-dic-2026)

Se ejecutó comprobación local de destinos Markdown contra el árbol de la rama documental para:
- docs/COLMENA.md;
- README histórico, mapa de las seis consolidaciones y hallazgos;
- Reconstrucciones 43, 45, 46, 47, 48, 49, 50, 51 y 52;
- docs/referencias/spore/README.md e INDICE_MAESTRO.md.

Resultado: **cero destinos Markdown rotos en los 15 documentos revisados**. Se corrigió el enlace de Colmena a los lotes PR #68 para que apunte a la rama preparacion/integracion-capacidades-v1, y el enlace del progreso raíz para que no confundiera PROGRESO.md con docs/PROGRESO.md.

Este control no cubre todavía cada archivo del repositorio, cada link embebido en todos los snapshots de auditoría ni URLs externas. El control bidireccional global de todos los documentos históricos sigue pendiente.


## 15. Recursos heredados y protocolos operativos — precisión adicional

La sexta parte también contiene procedencia de iVoyager, un índice 3rd Party y el protocolo operativo de IA. Estos elementos quedan asignados así:
- `juego/IVOYAGER_ASSETS.md` + `docs/auditorias/AUDITORIA_PROCEDENCIA_IVoyager_Y_MODULOS_HEREDADOS_2026-12-27.md`: mapas planetarios iVoyager/USGS; conservar inventario y atribución, pero no asumir permiso de redistribución sin licencia específica por archivo.
- `juego/3RD_PARTY.md`: índice de plugins/addons/recursos de terceros; licencia de código no implica licencia de assets.
- `docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md`: autoridad del protocolo operativo actual; snapshot de PR #63 solo antecedente fechado.
- PlanetLOD y otros módulos LOD externos: referencia separada; validar API, licencia, versión, compatibilidad y rendimiento antes de integración.

Estos recursos no deben desaparecer en una limpieza ni pasar a runtime por aparecer en el inventario. Su estado se clasifica por procedencia/licencia/consumidor y evidencia.


## Siguiente nivel de navegación — Reconstrucción 53

La [Reconstrucción 53 — índice granular de cobertura](53_INDICE_GRANULAR_COBERTURA_TEMAS_FUENTE_Y_DESTINOS.md) desglosa por familias las seis consolidaciones: hardware, tablero, entradas, biología, PR31, audio, E008, Spore, microhábitats, aceptación 010A, cinemática, Admin, I-029–I-031, N1/Thrive, iVoyager, PR68 y protocolo operativo. Sirve para localizar cada tema y su destino, sin duplicar el contenido especializado.
