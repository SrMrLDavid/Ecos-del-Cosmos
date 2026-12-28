<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_ARCHIVOS_HISTORICOS_Y_REPOS_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e84e23b8a31161f8d87b8318841ba252be4b8737. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de archivos históricos y repositorios relacionados — 20-dic-2026

## 1. Alcance y clasificación

Se inspeccionó el árbol recursivo de los repositorios relacionados y se leyeron muestras concretas de documentación, datos y scripts. Los inventarios de rutas son exhaustivos para las ramas indicadas, pero la lectura semántica de todos los archivos binarios/documentos no está terminada.

| Repositorio / rama | Árbol | Lectura y criterio |
|---|---:|---|
| `Ecos-del-Cosmos/main` | 240 archivos / 273 entradas | Base ORIGIN actual; auditorías estáticas por módulos en informes separados |
| `Ecos-del-Cosmos/eon-respaldo` | 214 archivos / 242 entradas | Snapshot histórica anterior; comparar con main, no asumir que es idéntica |
| `ArchivosUtilesDeSporeParaEcosDelCosmos/main` | 49.996 archivos / 50.565 entradas | Archivo de recursos de terceros; inventario estructural, no lectura manual completa |
| `CISPPH/main` | 137 archivos / 155 entradas | Proyecto académico independiente; preservar separación total |

## 2. GENESIS — Entrada 023 archivada

En `archivo/GENESIS/proyecto_entrada_023` hay una snapshot de Godot 4.7 con scripts, escenas, datos y módulos de la generación GENESIS. Su registro describe un prototipo 3D de exploración espacial, planeta/superficie, criaturas, supervivencia, construcción, fabricación, recolección, misiones y audio.

Se inspeccionaron `principal.gd`, `planeta_procedural.gd`, `superficie_planeta.gd`, y módulos `industria`, `recoleccion`, `refugios`, `derrumbes`, `ecos_3d`, `ciclo_supervivencia`, `fantasma_construccion`, `audio_notas`, además de datos JSON de perfiles planetarios, elementos, materiales, vegetación, ecos, tecnología, refugios, recetas y suelos.

### Sistemas históricos que merecen comparación, no incorporación automática

- Ecos 3D con especies, grupos, huevos/cría, domesticación, comunicación por cantos, zonas de Estática y estados por planeta.
- Ciclo de supervivencia con oxígeno, energía, salud, estrés térmico, refugio y atmósfera del planeta.
- Recolección procedural con nodos naturales, rebrote y persistencia por planeta.
- Industria con recetas, investigación, tecnologías y efectos.
- Refugios de varios niveles, sellado atmosférico y protección térmica.
- Geología de suelo con cohesión, ángulo de reposo, flujo, soportes, excavación y derrumbes limitados por ciclo.
- Fantasma de construcción que valida colocación y muestra si la ubicación es posible.
- Audio procedural por notas/capas, con 22.050 Hz, voces y control de Estática.
- Cuaderno, misiones y terminal de expediciones, descritos en el árbol de escenas.

**Advertencia:** estos sistemas pertenecen a GENESIS/E023 y sus reglas/datos no son necesariamente compatibles con ORIGIN 001 ni con la etapa celular. Deben convertirse en fichas de función, requisito y pruebas, con decisión del PO y rediseño original. No copiar todo el proyecto archivado ni fusionar módulos directamente.

### Documentación de concepto histórica

El documento `Ecos_del_Cosmos_concepto_completo.txt` (683 líneas, 108.699 caracteres) es un registro histórico consolidado de 25 secciones, no solo un concepto 2D. Incluye visión de ecos, supervivencia, evolución, construcción, ciencia, paleontología, cataclismos, civilizaciones, multijugador, accesibilidad, economía, dirección artística, física, materiales, arquitectura, análisis de prototipo HTML/código, bitácora Entradas 001–010, pruebas, archivos y principios. Registra una base 2D temprana, prototipos 3D aislados y una visión que contempla 2D/2.5D/3D. Es histórico, no autoridad actual: la dirección posterior de 3D continuo y el registro ORIGIN vigente prevalecen. El documento distingue aspiraciones de funciones implementadas; no inferir que todo lo descrito existe en main. El objetivo de 2 GB de RAM y menos de 500 MB de instalación se presenta como aspiración no medida. El Registro de Desarrollo 001 clasifica el prototipo inicial como prueba de concepto y distingue lo implementado de lo no implementado.

## 3. EON — Snapshot de respaldo

La rama eon-respaldo tiene 214 archivos / 242 entradas, frente a 240 archivos / 273 entradas en main. Comparación exhaustiva por ruta y SHA:
- 155 rutas comunes; 11 blobs con SHA distinto.
- 85 rutas solo en main; 59 rutas solo en EON.
- Bajo juego/: main 119 archivos, EON 109; 109 rutas comunes, 8 blobs distintos, 10 archivos adicionales en main y 0 exclusivos de EON.
- Bajo docs/: main 42, EON 35; 35 rutas comunes, 2 blobs distintos, 7 documentos nuevos en main y 0 exclusivos de EON.
- Bajo archivo/: main 74, EON 65; las diferencias de ruta incluyen archivos trasladados/renombrados, no necesariamente contenido perdido.

### 3.1 Los 11 archivos cuyo contenido cambió

1. README.md — EON habla del reinicio/Entrada 001; main identifica ORIGIN 001 y el archivo GENESIS/EON.
2. docs/ARQUITECTURA.md — main añade convenciones de separación simulación/UI/entrada, acceso a archivos, catálogos JSON y esquemas.
3. docs/PLAN_MAESTRO.md — main lo marca sustituido por HOJA_DE_RUTA.md y ORIGIN_001.md.
4. juego/project.godot — main añade config/version="origin-001-prototype".
5. juego/scripts/etapas/celula/decorado_micro.gd — main obtiene perfil de hábitat desde Datos JSON; EON usaba MundoMicro.HABITATS hardcodeado.
6. genoma.gd — main carga PARTES desde datos/partes.json; EON las define en una constante local.
7. mundo_micro.gd — main lee perfiles desde datos/habitats.json; EON mantiene los cinco perfiles dentro del script.
8. sim_celula.gd — cambio de comentario/contrato de acceso a locomoción; requiere revisión de diff completa antes de atribuir cambio funcional.
9. escala.gd — main lee niveles y locomoción desde JSON; EON los define como constantes.
10. pausa.gd — main añade el texto de versión.
11. menu.gd — main actualiza novedades a ORIGIN 001 y muestra Version.texto(); EON muestra Entrada 012/versión de pruebas.

### 3.2 Contenido trasladado, no perdido

Se comprobó que las 55 rutas de archivo/ecos_023 en EON coinciden 55/55 por Git blob SHA con archivo/GENESIS/proyecto_entrada_023 en main. Además, los tres scripts EON (origen_vida.gd, sim_origen.gd y criatura_sdf.gd) coinciden por SHA con las mismas rutas bajo archivo/EON/ en main. El registro maestro de 001–023 en la raíz del archivo EON coincide por SHA con la copia fechada bajo archivo/GENESIS/documentos/ en main.

Por tanto, las 59 rutas exclusivas de EON son copias de contenido reubicadas en main (55 archivos E023 + 3 scripts EON + 1 registro maestro), no código perdido. Las seis rutas comunes restantes son los scripts de referencia C.I.S.P.P.H. y conservan el mismo SHA.

### 3.3 Conclusión

main es una evolución posterior de EON: su carpeta juego/ conserva todos los 109 archivos EON, añade 10 archivos (Datos, versión, cuatro catálogos JSON, prueba de arquitectura y UIDs) y cambia ocho blobs para hacer la etapa celular más data-driven y actualizar interfaz/versión. La documentación main añade siete documentos ORIGIN/continuidad/calidad/protocélula/hoja de ruta/recursos/versiones. EON sigue siendo respaldo histórico, no rama para reemplazar main. La auditoría de los 11 diffs estáticos identifica el sentido de los cambios, pero no sustituye revisar el linaje de commits y ejecutar pruebas.

## 4. Repositorio de referencias Spore

El repositorio privado declara su propósito de archivo e investigación separada. El árbol main consultado contiene 49.996 archivos bajo `Spore (Game & Graphics)`, además de README y configuración Git LFS. Extensiones principales: PROP_T 11.989; PFX 9.016; PNG 8.851; DDS 5.130; RW4 4.295; GMSH 2.422; ANIM_T 2.223; LOCALE 1.955; BLOCKDATA 1.549.

El README de main describe `originales/` como estructura prevista y pide almacenar ZIP con Git LFS, pero el árbol main observado no contiene la carpeta `originales/` ni los ZIP originales. No afirmar que los contenedores P1/P2 estén archivados en main. Los estudios previos están en ramas separadas y analizan muestras por categorías; el inventario de 50k archivos no equivale a inspección funcional de todos ellos.

**Límite legal:** ser privado no concede derechos de redistribución o uso. La biblioteca sirve para análisis técnico/funcional; no copiar modelos, texturas, audio, código ni composiciones protegidas al juego o al repositorio público. Crear recursos originales y registrar licencias.

## 5. C.I.S.P.P.H. — separación obligatoria

El README confirma que C.I.S.P.P.H. es un proyecto académico de control de ingreso/salida de parqueaderos. Su árbol main contiene 137 archivos: 70 bajo docs, 40 simulador, 13 sistema Python, 10 prototipo Arduino, 2 web, y documentación de entrega/diagramas.

Incluye documentos académicos, BPMN/UML/PlantUML, simulador Godot, sistema Python y prototipo Arduino. Nada de su lógica de parqueaderos, narrativa, datos, código ni historia debe incorporarse a Ecos del Cosmos. Las seis piezas bajo `archivo/cispph_referencias` dentro de Ecos son referencias históricas aisladas; mantenerlas en cuarentena documental y nunca tratarlas como módulos del juego.

## 6. Próximas acciones

1. Comparar funcionalmente módulos GENESIS con requisitos ORIGIN y clasificar como recuperable, rediseñar, histórico o descartado.
2. Auditar en profundidad los 11 archivos divergentes EON/main y reconstruir su linaje.
3. Continuar los estudios Spore por lotes y completar procedencia/manifiestos sin redistribuir recursos.
4. Mantener C.I.S.P.P.H. separado; no crear enlaces de dependencia técnica entre proyectos.
5. No integrar código histórico ni copiar recursos sin una decisión explícita del PO.

## 7. Límite de esta entrega

Este informe no afirma haber leído cada uno de los 49.996 archivos Spore, cada documento binario de C.I.S.P.P.H. ni cada recurso de GENESIS. Separa con precisión el inventario exhaustivo de rutas de la inspección semántica por muestras y deja las tareas de lectura profunda registradas.


## Addendum — separación correcta de C.I.S.P.P.H. y la misión de juego dentro de GENESIS/E023

La snapshot GENESIS/E023 contiene dos elementos relacionados temáticamente con control de acceso, pero de distinta pertenencia:
- `scenes/demostraciones/cispph_control_parqueaderos.gd/.tscn`: demostración autónoma C.I.S.P.P.H., explícitamente identificada como demo académica aislada.
- `scenes/misiones/terminal_expediciones.gd` y `data/misiones/puerta_umbral.json`: misión ficticia de Ecos del Cosmos, conectada desde el panel planetario y coordinada por la escena principal. Los expedientes usan personajes, hábitats y reglas ficticias; no implementan el producto académico.

El registro maestro raíz v1.6 aclara que «Expedición: Protocolo de Umbral» es una traducción ficticia de ideas generales de inspección/registro al contexto espacial, no sustituye C.I.S.P.P.H. ni copia sus reglas de negocio. La escena demo permanece separada en `scenes/demostraciones/`.

**Clasificación corregida:** solo la escena demo y su script son C.I.S.P.P.H.; la misión y sus datos pertenecen al videojuego. No trasladar requisitos, modelos ni reglas académicas a Ecos. Mantener la demo aislada; no borrar archivos ni ZIP durante la auditoría.


## Addendum — comparación de main y rama de estudio del repositorio Spore

Comparación de árboles por ruta y SHA:
- `main`: 49.996 archivos.
- `study/01-inventario-y-analisis-inicial`: 50.010 archivos.
- 14 archivos adicionales en la rama de estudio: `INDICE_MAESTRO.md`, dos estudios, README de manifiestos y diez CSV.
- No se detectaron rutas exclusivas de main ni blobs de recursos modificados entre ambas ramas; la diferencia es la capa de inventario/estudio.

Los diez CSV tienen estas columnas: `ruta, extension, tamano_blob_git_bytes, git_blob_sha, regla_lfs_por_extension`. No incluyen SHA-256 del contenido original. Para LFS, `tamano_blob_git_bytes` y `git_blob_sha` describen el puntero/blob Git, no el recurso binario real. El índice indica que el manifiesto fuente separado de P1/P2 debe preservarse, pero no aparece dentro del árbol de esta rama.

**Conclusión:** el inventario de rutas remotas está completo para el commit consultado; no constituye un manifiesto criptográfico de cada archivo LFS ni prueba la integridad individual de todos los objetos. AUD-032 debe recuperar o reconstruir los manifiestos SHA-256 originales desde los ZIP/entorno del PO si siguen disponibles.


## Addendum — rama privada con archivo de audio Spore

Se inspeccionó la rama `carga/referencias-spore-p1-p2` del repositorio privado:
- Árbol de la carpeta `Spore (Game & Graphics)`: SHA idéntico a main (`eadca021a78940b852ce83cca74d03bcb2a82c76`), 49.994 archivos.
- Carpeta adicional `Spore Audio`: SHA `50cc00dba111d97ffc0f0badb444edbc00d181ea`, 29.771 archivos y 4 directorios, árbol recursivo no truncado al consultarlo por separado.
- Extensiones de audio/definición: 20.411 `.snr`, 8.848 `.prop_t`, 289 `.pd`, 79 `.pdr`, 65 `.instrument`, 41 `.sns`, 10 `.eapdpixie`, 8 `.mp3`, 7 `.voice`, 6 `.snd`, 3 `.mrk`, 1 `.wav`, entre otras.
- Un ejemplo legible `0x061AD433/BARD_afraid_v2.prop.prop_t` contiene una curva `lipSyncAmplitudes` con valores temporales; un ejemplo `.snr` es binario y no se puede leer como texto UTF-8. No se reprodujeron sonidos ni se decodificaron bancos completos.

**Aplicación de estudio:** las definiciones de audio pueden aportar información sobre perfiles, lip-sync, categorías, eventos y vinculación entre metadatos y sonidos. No autorizan a copiar o extraer muestras, voces, música, bancos, archivos SNR ni metadatos protegidos para la build. La rama es un archivo privado de referencia; la identidad sonora final debe ser original, con licencias verificadas y escucha/aprobación del PO.

La auditoría de 29.771 archivos es estructural. No se ha inspeccionado cada audio ni se ha determinado la licencia individual de los recursos.


## Addendum — corrección de recuentos y estado de sonidos de menú

Al comparar directamente el árbol recursivo de `Spore (Game & Graphics)` se confirma que el número exacto de PNG es **8.851**, no 8.759 como aparece en la sección 13.1 del estudio `ESTUDIO_SPORE_AUDIO_ANIMACION_Y_SISTEMAS.md` de PR #38. El resto de extensiones principales coincide con el índice maestro. Debe corregirse en la siguiente actualización del estudio original, sin alterar su historial; este informe usa el recuento verificado 8.851.

La raíz de `Spore Audio` contiene cuatro subdirectorios (29.770 archivos) más `config.properties` en la raíz, total **29.771**. Esto explica la diferencia entre el inventario de audio~ (29.485) y el árbol completo.

**Aclaración sobre el menú:** en `main`, `menu.gd` carga `burbuja.ogg` para botones/hover y `pulso_eco.ogg` para un pulso ambiental automático cada 14–22 segundos. La rama PR #39 deja `_sonido()` temporalmente sin reproducción y elimina la reproducción periódica del pulso; PR #39 está abierto/no integrado. Por tanto, main todavía contiene clic de burbuja y pulso ambiental periódico. No se ha escuchado subjetivamente ninguno de estos sonidos.


## Addendum — inspección de los cuatro ZIP GENESIS

Se parseó el directorio central ZIP de los cuatro archivos sin extraer ni modificar el repositorio. Recuento:

| Archivo | Bytes ZIP | Entradas ZIP | Archivos | Hallazgos |
|---|---:|---:|---:|---|
| Entrada 009 Estabilidad Soportes | 81.096 | 51 | 47 | 17 MD, 9 GD, 5 TSCN, 3 JSON; no contiene caché .godot |
| Entrada 010 | 731.705 | 143 | 106 | 18 MD, 9 GD, 5 TSCN, 3 JSON; 56 archivos de caché/editor/shader .godot |
| Entrada 023 Parqueadero Integrado Protocolo Umbral | 196.664 | 55 | 55 | 21 GD, 11 JSON, 9 UID, 7 TSCN; incluye demo C.I.S.P.P.H. y misión Puerta Umbral |
| Prototipo temprano octubre | 704.281 | 139 | 104 | 6 GD, 3 TSCN, 83 archivos de caché/editor/shader .godot |

### Verificación CRC32 del ZIP Entrada 023

Se compararon los 55 archivos del ZIP con los 55 archivos bajo `archivo/GENESIS/proyecto_entrada_023/` mediante CRC32 de contenido. **55/55 CRC coinciden**, y las rutas son idénticas tras quitar el prefijo `ecos-del-cosmos/`. Por tanto, el ZIP 023 es una copia exacta del árbol extraído en cuanto a rutas y contenido CRC32; no es una versión adicional independiente. Esta verificación no sustituye SHA-256, pero sí detecta diferencias accidentales de contenido con alta confianza.

Los ZIP 009, 010 y octubre se inventariaron por directorio central, pero no tienen una carpeta extraída equivalente en main para comparar contenido. El ZIP 010 y el prototipo de octubre incluyen cachés .godot que no deben formar parte de futuras entregas limpias salvo necesidad explícita; conservarlos en el archivo histórico intactos.

**Límite:** no se descomprimieron ni ejecutaron los ZIP 009/010/octubre. Sus listas de archivos y tamaños son evidencia estructural, no validación de ejecución.

## Addendum — comparación CRC32 de los proyectos ZIP 009/010/octubre con E023

Se compararon los CRC32 del directorio central de cada ZIP contra el contenido de los archivos correspondientes en `archivo/GENESIS/proyecto_entrada_023/`. Esto verifica igualdad exacta de bytes para los archivos de texto/escena consultados, sin extraer los ZIP completos.

| ZIP | Rutas comunes con E023 | Contenido idéntico | Diferencias detectadas |
|---|---:|---:|---|
| Entrada 009 | 30 | 26 | `project.godot`, `scenes/panel_planeta.gd`, `scenes/prueba_mineria_3d.gd`, `scenes/principal.gd` |
| Entrada 010 | 32 | 28 | `project.godot`, `scenes/panel_planeta.gd`, `scenes/prueba_mineria_3d.gd`, `scenes/principal.gd` |
| Prototipo octubre | 21 | 16 | `project.godot`, `scenes/fondo_espacial.gd`, `scenes/panel_planeta.gd`, `scenes/principal.gd`, `scenes/superficie_planeta.gd` |

Entre Entrada 009 y 010, dos de esos cuatro archivos tienen CRC distinto: `project.godot` y `scenes/prueba_mineria_3d.gd`; `panel_planeta.gd` y `principal.gd` mantienen el mismo CRC entre ambos ZIP. Esto demuestra que la entrega 010 no es una copia binariamente idéntica a 009, aunque comparten gran parte del proyecto.

### Documentos incluidos en los ZIP y que no aparecen como archivos separados en main

Entrada 009 contiene 17 Markdown: `DIRECCION_ARTISTICA_HIBRIDA_Y_REGLAS_MATERIALES.md`, `ARQUITECTURA_CIENCIA_Y_RECURSOS.md`, `PROPUESTA_HISTORIA_Y_CINEMATICA.md`, instrucciones de Entradas 002–007/009 y registros 005–007/009, además de `LEEME_PRIMERO.md`.

Entrada 010 contiene 18 Markdown: conserva los tres documentos anteriores, añade `REFERENCIA_CONSTRUCCION_PROTOTIPO_HTML.md`, instrucciones 002–007/010 y registros 005–007/010, y `LEEME_PRIMERO.md`.

El prototipo temprano de octubre no contiene Markdown en el ZIP. Los documentos de 009/010 son fuentes históricas potencialmente valiosas, pero todavía no se han podido leer por dentro del ZIP ni se ha demostrado que su contenido esté completamente migrado a los documentos actuales. Deben quedar como recuperación documental prioritaria, no como archivos perdidos confirmados.

### Interpretación

- E023 conserva la mayor parte del árbol de escenas y datos de 009/010, pero hay cuatro archivos comunes con contenido diferente; la prueba CRC no permite determinar por sí sola qué cambio funcional hubo.
- Octubre es más temprano: 5 de 21 archivos comunes difieren de E023, incluyendo fondo espacial, panel de planeta, principal, superficie y configuración.
- `project.godot` cambia en cada snapshot comparada, por lo que debe revisarse la configuración por versión cuando se recupere cualquiera de estos ZIP.
- Los archivos `.godot/` de 010/octubre son cachés locales; no tratarlos como código ni como requisitos para reconstrucción.
- Antes de rescatar, comparar documentación de instrucciones/registros con GENESIS/EON/ORIGIN y registrar qué decisiones siguen vigentes. No copiar proyectos completos ni reemplazar main.

**Límite:** los CRC se calcularon contra el contenido de las entradas ZIP del directorio central y los archivos extraídos correspondientes de E023; no se extrajeron ni ejecutaron los ZIP 009/010/octubre. Las diferencias de contenido están identificadas, pero no caracterizadas línea por línea.
### Matriz preliminar de migración documental 009/010

Los títulos de los Markdown de los ZIP no aparecen como rutas independientes en main (búsqueda de repositorio sin resultados), pero el registro maestro histórico 001–023 incluye apartados de temática equivalente. Evidencia localizada en `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`:

| Documento del ZIP | Evidencia en el registro maestro | Estado provisional |
|---|---|---|
| `DIRECCION_ARTISTICA_HIBRIDA_Y_REGLAS_MATERIALES.md` | Secciones 15, «Dirección visual propuesta», «Identidad visual» y «ANEXO 05. DIRECCIÓN ARTÍSTICA Y REGLAS DE MATERIALES» (líneas 382–430, 2796–2857) | Probable migración/reformulación parcial; no comprobada párrafo a párrafo |
| `ARQUITECTURA_CIENCIA_Y_RECURSOS.md` | «Diseño técnico — ciencia, elementos y recursos planetarios» y catálogo de planeta (líneas 2911 en adelante) | Probable migración parcial; documento original no leído |
| `PROPUESTA_HISTORIA_Y_CINEMATICA.md` | La sección de Entrada 010 cita el archivo fuente `Ecos_del_Cosmos_Propuesta_Historia_Cinematica.md`; luego hay propuesta narrativa y secuencia de control (líneas 2979–3016) | Contenido temático representado; exactitud y versión no verificadas |
| `REFERENCIA_CONSTRUCCION_PROTOTIPO_HTML.md` (solo ZIP 010) | «Referencia: construcción del prototipo HTML compartido» (líneas 3036–3054) y «Integración gradual del prototipo HTML/JavaScript» (líneas 1029–1032) | Probable migración sustancial de referencia; falta contraste del documento original |
| `INSTRUCCIONES_ENTRADA_009.md` / `REGISTRO_ENTRADA_009.md` | Sección «ENTRADA 009 — ESTABILIDAD EXPERIMENTAL Y SOPORTES DE MINA» y resultados comunicados por el creador (líneas 606–612, 640–641) | El resultado de pruebas está resumido en el registro; detalles completos de instrucciones no comprobados |
| `INSTRUCCIONES_ENTRADA_010.md` / `REGISTRO_ENTRADA_010.md` | Sección «ENTRADA 010 — CONSTRUCCIÓN MODULAR 3D» con estado preparado/pendiente de prueba y tareas de validación (líneas 615–624, 643–677) | Alcance/estado representados; contenido íntegro no comprobado |

El registro maestro lista explícitamente los tres documentos de diseño complementarios en su línea 659 y contiene anexos temáticos. Por tanto, no se deben tratar como faltantes confirmados ni reconstruir desde cero. Se deben conservar los ZIP, recuperar el texto en un entorno temporal cuando sea posible y comparar por secciones para clasificar: migrado íntegro, migrado parcialmente, vigente único, obsoleto o en conflicto.

**Límite adicional:** los hallazgos anteriores provienen de títulos, referencias y secciones temáticas del registro maestro. No demuestran identidad literal ni transferencia completa del contenido de los Markdown internos.

## Addendum posterior — lectura real de los Markdown internos de ZIP 009/010 (20–21-dic-2026)

La matriz preliminar anterior queda actualizada por la auditoría detallada [AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md](AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md).

Se recuperaron los dos ZIP mediante lectura base64 de los blobs de GitHub y se extrajeron en memoria los Markdown; no se escribieron archivos extraídos ni se alteraron los ZIP originales. Los 17 Markdown del ZIP 009 y los 18 del ZIP 010 pasaron verificaciones de tamaño y CRC32. Quince documentos compartidos tienen contenido idéntico; los exclusivos son dos de Entrada 009 y tres de Entrada 010.

La comparación de texto con el registro maestro 001–023 permite precisar la matriz:
- **Conservación íntegra en anexos:** cuatro documentos (dirección artística/reglas de materiales, arquitectura científica/recursos, propuesta narrativa/cinemática y referencia de construcción HTML).
- **Resumen parcial / fuente operativa dentro del ZIP:** los otros 16 documentos. El registro maestro refleja el alcance y resultados de las entradas, pero no copia íntegramente las guías de controles, instrucciones paso a paso y procedimientos de prueba.
- **Conflicto entre paquetes:** no se encontró divergencia en los 15 Markdown comunes, pues son idénticos.

Esto resuelve la incertidumbre documental de esta tarea: no se deben duplicar los cuatro anexos ya completos ni reconstruir los otros 16 desde cero. Se conservan sus ZIP como fuentes operativas originales. La comparación CRC de código/proyecto contra E023 sigue siendo independiente; no se han caracterizado línea por línea todos los archivos binarios/diferentes ni se han ejecutado los proyectos en Godot.

El límite antiguo que decía que el contenido Markdown aún no se había leído queda **superado para los ZIP 009/010** por esta extracción y lectura. Sí se mantiene el límite de que no se hizo una extracción completa a disco ni validación runtime de los proyectos, y el prototipo ZIP de octubre sigue sin revisión interna equivalente.


## Addendum — verificación directa del subárbol Spore Audio y truncamiento de árbol raíz (21-dic-2026)

Al actualizar el inventario se observó que una consulta recursiva de todo el repositorio `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` devolvía `truncated: true`. Ese resultado contenía solo 5.946 blobs bajo la ruta `Spore Audio/` y no podía utilizarse como recuento completo.

Se verificó el árbol específico enlazado por la entrada `Spore Audio` de la rama `carga/referencias-spore-p1-p2`:
- SHA del subárbol: `50cc00dba111d97ffc0f0badb444edbc00d181ea`.
- Consulta directa recursiva del subárbol: `truncated: false`.
- 29.771 blobs y 4 directorios, confirmando el recuento de las secciones 14.12/14.37.
- Directorios: `0x061AD433`, `audio_mouthmap~`, `audio~`, `extra~`.

La distribución exacta por extensión del subárbol es:
- 20.411 `.snr`
- 8.848 `.prop_t`
- 289 `.pd`
- 79 `.pdr`
- 65 `.instrument`
- 41 `.sns`
- 10 `.eapdPixie`
- 8 `.mp3`
- 7 `.voice`
- 6 `.snd`
- 3 `.mrk`
- 1 `.0x05BAD11C`
- 1 `.log`
- 1 `.properties`
- 1 `.wav`

**Conclusión:** la cifra 29.771 sigue siendo la correcta. El valor parcial de 5.946 procede del árbol raíz truncado y queda expresamente descartado. Para futuros inventarios de subdirectorios voluminosos, consultar el SHA del árbol hijo directamente y registrar `truncated`; no sumar un resultado parcial como si fuese completo.

El resultado es estructural: no se escucharon ni decodificaron los 29.771 recursos, no se determinó la licencia individual y no se autoriza copiarlos al juego.


## Addendum adicional — reconciliación con el estudio Spore de PR #38 (21-dic-2026)

Se leyó íntegramente el documento `docs/investigacion/ESTUDIO_SPORE_AUDIO_ANIMACION_Y_SISTEMAS.md` del PR #38 (rama `chatgpt/investigacion-fuentes-aprovechamiento-20261218`). Sus dos inventarios no tienen el mismo alcance: §2.1 cuenta el subdirectorio `audio~` (29.485 archivos) y §13.1 cuenta la carpeta `Spore Audio` completa (29.771 archivos). No se deben intercambiar ni sumar como bibliotecas distintas.

Se detectó que §13.1 conservaba un valor antiguo de **8.759 PNG**, aunque §2.2 y una nota del informe posterior ya habían corregido el inventario a **8.851**. Se añadió §14 (corrigendum) al documento de PR #38, manteniendo el texto histórico y haciendo explícita la corrección.

Verificación directa de árboles hijo:
- Game & Graphics SHA `eadca021a78940b852ce83cca74d03bcb2a82c76`: 50.562 entradas, 49.994 blobs, `truncated=false`, 8.851 PNG.
- Spore Audio SHA `50cc00dba111d97ffc0f0badb444edbc00d181ea`: 29.775 entradas, 29.771 blobs y 4 directorios, `truncated=false`.
- La consulta recursiva de la raíz del repositorio sí marca `truncated=true` y mostró solamente 5.946 blobs en el prefijo Spore Audio; ese recuento parcial queda descartado.

La cifra de 29.771 de §14.12/14.37 era correcta; se documenta el método de verificación para evitar futuras confusiones. La investigación es de estructura y metadatos, no de escucha, decodificación, licencia individual ni autorización de copia.


## Addendum — comparación semántica dirigida de código de ZIP 009/010/Octubre (21-dic-2026)

Informe específico: [AUDITORIA_COMPARACION_SEMANTICA_ZIP_009_010_OCTUBRE_E023_2026-12-21.md](AUDITORIA_COMPARACION_SEMANTICA_ZIP_009_010_OCTUBRE_E023_2026-12-21.md), enlazado también desde Colmena §14.55.

Se revisaron seis rutas seleccionadas y sus funciones relevantes:
- `project.godot`, `panel_planeta.gd`, `principal.gd`, `prueba_mineria_3d.gd`, `fondo_espacial.gd`, `superficie_planeta.gd`.
- En el script de minería, 009 tiene 52 funciones/1.315 líneas; 010, 69/1.730; E023, 97/2.338.
- 009 incorpora soporte visual/heurística local; 010 añade construcción con cinco piezas y migración por copia de guardado; E023 amplía el sistema con refugios, costes, evaluación de colocación, vista fantasma, módulos y persistencia posterior.
- El «Protocolo de Umbral» aparece como desarrollo posterior en `panel_planeta.gd`/`principal.gd`; dos de las rutas seleccionadas coinciden exactamente con E023.
- 010 tiene un nombre de proyecto heredado «Entrada 009 (experimental)»; E023 contiene rótulos internos 021/022 en una carpeta 023. Documentado como problema de metadatos, no como razón para renumerar.

Esto reduce la incertidumbre sobre la evolución de las mecánicas principales, pero no cierra AUD-056: sigue pendiente estudiar las demás rutas divergentes, recursos y escenas, comparar el linaje Git completo y distinguir el código de las cachés del editor. No se ejecutó ni modificó ningún proyecto.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.26, 14.30, 14.48, 14.50. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
