# Reconstrucción 49 — Cuarta consolidación: archivo Spore, continuidad, microhábitats, escala y controles

**Fuente:** `Texto pegado.txt`, cuarta consolidación (línea 1791; 57.184 caracteres).
**Integridad de fuente:** 856.213 bytes; SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`.
**Corte GitHub:** 29-dic-2026, hora local Colombia.
**Naturaleza:** reconciliación de procedencia, repositorios y decisiones abiertas. No supone auditoría individual de cada activo ni pruebas de ejecución en dispositivos.

## 1. Qué contiene la cuarta consolidación

La conversación tuvo como objetivo resolver pérdida de contexto y de adjuntos, conservar y estudiar dos paquetes de referencia Spore, mantener un repositorio privado separado del videojuego, y convertir el conocimiento aprovechable en trabajo comprobable para 010A y 010B. La prioridad acordada fue no seguir modificando el videojuego durante la preparación inicial del archivo de referencias y, después, trabajar primero 010A antes de iniciar 010B.

La parte también recoge:
- Procedimiento de clonación y carga con Git LFS en Windows/GitHub Desktop.
- Historial de P1/P2 y sus manifiestos.
- Diferencia entre ZIP originales, archivos extraídos, datos preparados localmente y contenido efectivamente subido.
- Reglas de derechos, privacidad y reconstrucción independiente.
- Semillas reproducibles, selección de planeta/hábitat y ubicación inicial.
- Preguntas todavía abiertas sobre vida acuática/terrestre, microhábitats, escala y desplazamiento.
- Error detectado de controles táctiles que aparecían en PC.
- Necesidad de separar Entrada oficial, subentrega técnica y versiones de iteración.
- Corte truncado de una respuesta sobre historias geológicas previas a la vida.

## 2. Repositorio privado de referencia Spore — estado actual revalidado

Repositorio: [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos).

### Confirmaciones vivas

| Verificación | Resultado del 29-dic-2026 |
|---|---|
| Visibilidad y rama predeterminada | Repositorio privado; rama principal `main`. |
| Tamaño reportado por GitHub | 1.811.449 KB. |
| Árbol recursivo de `main` | 50.565 entradas; API no truncó el resultado. |
| Directorio archivado | `Spore (Game & Graphics)/`. |
| Contenido de ese directorio | 50.562 rutas: 49.994 blobs/archivos y 568 árboles/directorios. |
| PR privada #4 | Cerrada y fusionada el 18-dic-2026; 49.994 archivos cambiados; base `main`; cabeza `carga/referencias-spore-p1-p2`. |
| Ramas existentes al corte | `main`, `carga/referencias-spore-p1-p2`, `Spore-(Game-&-Graphics)`, `setup/git-lfs-extraidos-p1-p2`, `setup/git-lfs-referencias-spore`, `study/01-inventario-y-analisis-inicial`. |

El conteo del árbol confirma que los 49.994 archivos extraídos están presentes como rutas versionadas dentro del repositorio privado. No significa que se hayan inspeccionado visual o semánticamente los 49.994 archivos, que todos los objetos LFS estén descargables en cualquier entorno, ni que se haya validado la integridad binaria de cada objeto en este turno.

### Estructura real frente a la estructura prevista

La raíz actual de `main` contiene `.gitattributes`, `README.md` y el directorio `Spore (Game & Graphics)/`. El README describe como estructura prevista `originales/`, `manifiestos/`, `estudios/`, `reconstrucciones_independientes/` y `docs/`, pero esas carpetas separadas no aparecen como estructura efectiva en la raíz al momento de la consulta.

La búsqueda recursiva del árbol no encontró los archivos `manifiesto_completo_P1.csv` ni `manifiesto_completo_P2.csv`, ni otros CSV de manifiesto. Por ello:
- La existencia histórica de manifiestos generados se conserva como antecedente.
- No se afirma que los dos CSV estén actualmente publicados en este repositorio.
- La extracción archivada sí está visible como estructura de 49.994 archivos.
- La clasificación por estudios, selección de muestras y reconstrucciones propias todavía requiere un índice/estructura que permita navegar el contenido sin alterar los archivos de referencia.

### PR #4 del repositorio privado vs PR #37 del repositorio del juego

Estos son PR de repositorios distintos y no deben confundirse:

- **Repositorio privado, PR #4:** `[Archivar contenido extraído de Spore P1 y P2](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/pull/4)`; estado actual cerrado/fusionado a `main` el 18-dic-2026; 49.994 archivos cambiados.
- **Repositorio público Ecos del Cosmos, PR #37:** `[Archivo maestro verificable de referencias Spore P1/P2](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/37)`; al corte sigue abierta, en borrador y sin fusionar; base `chatgpt/ORIGIN001-010AB-rebuild-art-direction`, cabeza `chatgpt/archivo-maestro-spore-p1-p2`, 2 archivos y 154 adiciones.

La PR privada #4 conserva los archivos extraídos. La PR pública #37 contiene documentación/reporte de referencia y no es el paquete de 49.994 archivos ni sustituye los manifiestos ausentes.

### Cifras históricas que se deben conservar

La cuarta consolidación reportó:
- P1: 492 MB y 15.413 archivos regulares.
- P2: 343 MB y 34.581 archivos regulares.
- Total comprimido: 835 MB.
- Total inspeccionado: 50.562 entradas ZIP, 49.994 archivos y 568 directorios.
- Bytes descomprimidos: 1.837.181.758.
- Manifiestos generados: rutas, tamaños, CRC32 y SHA-256 por archivo regular.

La Reconstrucción 45 conserva el contexto de carga LFS y el conteo de objetos. En esta pasada solo se revalidaron el árbol, las ramas, el tamaño reportado, PR #4 y la estructura raíz; no se recalcularon CRC32/SHA-256 ni se descargaron/abrieron todos los objetos LFS.

## 3. Procedencia, derechos y uso permitido como referencia

La fuente separa los repositorios por función:
- Repositorio público del juego: código y recursos originales de Ecos del Cosmos, decisiones, investigación y documentación propia.
- Repositorio privado Spore: materiales de terceros aportados por el PO como referencia local de estudio.

El hecho de que el repositorio sea privado no concede derechos para redistribuir los archivos ni incorporarlos como assets propios del juego. Las referencias deben utilizarse para estudiar principios técnicos y visuales (por ejemplo, estructura de esqueletos, jerarquías, animación, materiales, UI, efectos y organización), no para publicar modelos, texturas, código, sonidos o contenido de Spore como si fueran originales.

La salida para Ecos del Cosmos debe ser una reconstrucción independiente, con procedencia, licencias y transformaciones registradas. No se deben copiar scripts de Spore ni convertir formatos protegidos en assets del juego por simple extracción.

## 4. Proceso histórico de carga y diferencias entre estados

La cuarta parte explica que “detectado localmente”, “preparado para LFS”, “transferido”, “visible en GitHub”, “fusionado” y “verificado” son estados distintos.

En la secuencia descrita:
1. En una fase inicial GitHub solo mostraba `.gitattributes` y `README.md`; los archivos estaban detectados en el PC, pero aún no publicados.
2. Se preparó primero la configuración LFS de ZIP y formatos binarios; se distinguió el aviso LF/CRLF del almacenamiento LFS.
3. El usuario integró el PR #3 del repositorio privado, y se reportó que `main` ya tenía las reglas LFS.
4. Se recomendó actualizar el clon mediante Pull origin y no confirmar accidentalmente 49.994 archivos en Git normal.
5. Finalmente, la PR privada #4 cargó el contenido extraído y se fusionó el 18-dic.

La bitácora reportó que 22.820 archivos habían sido preparados para LFS y que 21.366 objetos LFS se transfirieron; ambos números describen estados/conjuntos diferentes y no deben hacerse equivalentes al total de 49.994 archivos. La cifra de 49.994 archivos se confirma ahora en el árbol Git, pero el conteo histórico de objetos LFS no se ha recalculado en esta pasada.

## 5. Semillas, mundo y ubicación inicial

La cuarta consolidación refuerza un principio: la semilla debe producir un mundo causalmente coherente, no solo una selección aleatoria de escenario. La semilla se conserva en la partida para que cargarla no cambie planeta ni ubicación; una partida nueva genera otra semilla.

La cadena de coherencia incluye:
- estrella y tipo de energía;
- sistema, órbita y condiciones de irradiación;
- planeta, gravedad, atmósfera, presión y temperatura;
- geología, agua, química y disponibilidad de nutrientes;
- hábitats, microhábitats, corrientes y ubicación de inicio;
- organismos y tolerancias compatibles con las condiciones locales.

La ubicación inicial debe ser aleatoria, pero dentro de un microhábitat que tenga sentido para la semilla. Los ejemplos de planeta oceánico-templado y planeta frío con océano bajo hielo son ejemplos de posibilidades, no diseños finales del generador.

La propuesta de una semilla raíz con subsemillas y causalidad aparece en 005F y está conectada en Reconstrucciones 13/43. La existencia de esa especificación no prueba que todo el generador actual esté conectado a runtime ni que las semillas sean estables entre versiones del algoritmo.

## 6. Origen acuático/terrestre y geografía microscópica: preguntas abiertas

La conversación plantea, pero no resuelve:
- si la vida temprana pudo surgir o mantenerse fuera del agua en determinados ambientes;
- qué tipos de microhábitats permitirían esas alternativas;
- cómo representar zonas hidrotermales, agua bajo hielo, corrientes, películas, sedimentos y gradientes químicos;
- si cápsulas o estructuras minerales/orgánicas podrían liberar recursos útiles;
- qué distancia y velocidad son razonables para un organismo microscópico;
- cómo evitar que el jugador atraviese instantáneamente regiones con temperaturas extremas;
- cómo representar un planeta gigantesco desde una escala microscópica sin destruir la sensación de escala.

El movimiento debería depender de tamaño, medio, corrientes, gradientes y barreras. Las condiciones ambientales deben cambiar gradualmente según la geografía local; una transición instantánea entre agua congelada y agua hirviendo sería incoherente salvo que exista un mecanismo explícito. La reconstrucción 44 preserva estas preguntas y el límite de no inventar respuestas científicas.

## 7. Detección de dispositivo, controles táctiles y tutoriales

La fuente registra un defecto observado por el PO: al ejecutar en PC aparecían controles táctiles/touchpad que no correspondían al dispositivo activo. No basta con definir acciones abstractas; el juego debe decidir qué presentación de controles mostrar.

La propuesta histórica pide:
- identificar teclado/ratón, mando o pantalla táctil;
- cambiar los iconos cuando se use realmente otro dispositivo;
- no cambiar a interfaz de mando solo por conectarlo si no se ha usado;
- evitar controles táctiles en PC sin uso táctil;
- cubrir portátiles táctiles, monitores táctiles, equipos todo-en-uno, tabletas, celulares y televisores táctiles;
- mantener tutoriales discretos, sin cubrir al organismo ni bloquear el juego;
- ofrecer ayuda gradual (indicación corta, resaltado, pestaña de controles y registro explicativo);
- guardar progreso de tutoriales para no repetir explicaciones al cambiar de dispositivo.

Este tema tiene relación con las correcciones de UI y arquitectura de entrada posteriores. Reconstrucción 32 conserva la arquitectura ORIGIN y el requisito de detección dinámica; esta reconstrucción preserva la observación directa del defecto en PC. Sigue siendo necesaria una prueba en el PC real y en dispositivos táctiles/mando físicos; el análisis documental no confirma que el problema esté resuelto.

## 8. Nomenclatura: Entrada 004.1 frente a Entrada 010 y versiones A/B

La fuente recoge una confusión legítima del PO:
- encontró `ORIGIN 001 — Entrada 004.1`;
- entendía que el proyecto estaba en `ORIGIN 001-PROTOTYPE - Entrada 010v2 - 010Av1`, o posiblemente `010Av2`.

La aclaración histórica fue que Entrada 004.1 era una subentrega técnica de entrada adaptable, no una sustitución ni retroceso de Entrada 010. La documentación debe mostrar:
1. generación y Entrada oficial ORIGIN;
2. subentrega complementaria (por ejemplo 010A.x/010B.x);
3. iteración/versionado de esa subentrega (v0.x/v1.x/v2.x);
4. PR y commit exactos a los que corresponde;
5. si está propuesta, preparada, implementada, probada, aceptada o integrada.

La Reconstrucción 47 ya separa Entrada/subentrega/DB/PR, y esta Reconstrucción 49 conserva el ejemplo concreto 004.1. No se debe llamar 004.1 a una nueva Entrada oficial, ni usar 010Av1/010Av2 sin mapa de versiones y SHA.

## 9. Orden de trabajo 010A antes de 010B

La cuarta parte confirma una regla de secuencia que también aparece en la memoria actual del proyecto: terminar y probar 010A antes de comenzar 010B. El usuario no quería trabajar dos entregas de forma paralela porque eso dificultaba saber qué probar, qué falló y qué debía aceptarse.

La regla no es solo de numeración; exige una entrega cerrada con:
- alcance y criterios de aceptación;
- artefacto exacto y SHA;
- instrucciones sencillas de prueba;
- lista de resultados esperados y problemas conocidos;
- pruebas de código/CI diferenciadas de prueba real del PO;
- aceptación expresa antes de abrir el siguiente bloque.

Esta secuencia debe aplicarse a los bloques vigentes, no confundirse con el orden histórico en que se crearon las ramas/PR antiguas.

## 10. Fragmento truncado y límite de recuperación

El adjunto histórico de la cuarta conversación se describió como 102.400 bytes y termina exactamente con la frase incompleta: **«Un planeta que se forma por acumulación de material y colisione»**.

La fuente disponible no contiene la continuación. Se conserva la frase y se marca como truncada. No se debe completar una lista de historias geológicas por inferencia, ni atribuir al usuario una aprobación de una clasificación que no llegó en el archivo. Reconstrucción 44 ya preserva este hueco; esta nota añade su relación con la cronología y el archivo de referencias de esta parte.

## 11. Estado y tareas pendientes

**Confirmado en esta pasada:**
- El repositorio privado existe y es privado; `main` contiene 49.994 archivos versionados bajo `Spore (Game & Graphics)/`.
- PR privada #4 está fusionada y cerrada.
- PR pública #37 del videojuego sigue abierta/draft/no fusionada y es diferente.
- El árbol actual no muestra manifiestos CSV separados ni la estructura de carpetas de estudios descrita como prevista en README.
- Las preguntas de microhábitat, escala y controles se mantienen como requisitos/observaciones históricas, no como pruebas actuales.

**Pendiente:**
1. Recuperar o regenerar los manifiestos CSV desde los archivos fuente disponibles, comparando CRC32/SHA-256 con los manifiestos históricos si se localizan.
2. Verificar objetos LFS descargables y recalcular el inventario LFS actual; no inferirlo del conteo de blobs.
3. Crear un índice de navegación y estudios que apunte a los archivos sin alterar ni redistribuir el material de Spore.
4. Registrar qué categorías/muestras se han inspeccionado realmente, separando muestreo de revisión individual completa.
5. Investigar el origen de vida acuático/terrestre y traducir microhábitats a reglas de juego sin presentar hipótesis como hechos.
6. Definir una representación jugable de escala y desplazamiento microscópico que respete gradientes y barreras.
7. Reprobar entrada dinámica y ocultación de controles táctiles en PC, así como cambios reales de dispositivo.
8. Mantener los números ORIGIN/Entrada/subentrega/versión/PR alineados y 010A antes de 010B, con aceptación del PO.
9. Obtener la continuación del fragmento truncado solo si existe en la fuente original; no rellenarlo desde memoria.

## 12. Conclusión

La cuarta consolidación se ha reconciliado con dos hallazgos nuevos verificables: el repositorio privado contiene efectivamente los 49.994 archivos extraídos en su rama `main`, y la PR #4 que los incorporó está fusionada; a la vez, los manifiestos CSV y la estructura de estudios que el README describe como prevista no aparecen en el árbol actual. La PR #37 del repositorio del juego continúa separada y pendiente.

El resto de la parte 4 deja preguntas abiertas valiosas sobre microhábitats, origen de vida, escala, movilidad y controles. **No se cierra la integración de la bitácora** ni se certifica el análisis individual del archivo Spore. Las partes 5 y 6, así como los pendientes de binarios/manifiestos/pruebas, requieren sus propias pasadas.


## Addendum correctivo — ubicación de manifiestos/estudios en el repositorio público (29-dic-2026)

La consulta inicial de esta reconstrucción se limitó al árbol del repositorio privado. La sexta consolidación y la consulta del árbol de main del repositorio público Ecos confirman una distinción importante:

- El repositorio privado mantiene los originales extraídos y LFS; su raíz efectiva contiene .gitattributes, README y Spore (Game & Graphics). No aparecieron allí carpetas separadas de manifiestos/estudios ni CSV.
- El repositorio público Ecos contiene la centralización documental bajo docs/referencias/spore/: índice maestro, README, estudios 001–005, diez CSV de inventario Game & Graphics, cinco CSV de Spore Audio, README de inventario y dos resúmenes de familias.
- referencias/spore-archivo es el submódulo que apunta al repositorio privado. La documentación pública no duplica los binarios privados ni incorpora esos archivos al runtime.
- El inventario público declara 49.994 rutas Game & Graphics y 29.771 rutas Spore Audio, más una entrada Player Creations. Las columnas Git/LFS no validan individualmente el SHA del contenido binario LFS.

Por tanto, la frase de la conclusión inicial que podía leerse como ausencia total de manifiestos se corrige: **no se encontraron CSV en el árbol privado; sí existen CSV e informes en el repositorio público del juego**. El hueco pendiente es verificar los objetos LFS/CRC/SHA y ampliar el análisis de muestras, no volver a crear los índices ya centralizados.


## Aclaración precisa de ramas y árbol fijado por el submódulo — 29-dic-2026

La consulta anterior de esta reconstrucción miró la rama main del repositorio privado, donde la carpeta Game & Graphics contiene 49.994 archivos (y 568 directorios). Eso no es el snapshot completo que el repositorio principal del juego fija como submódulo.

El submódulo apunta al commit 37da35485aece7c86ed9af4385b83730414a808d de la rama carga/referencias-spore-p1-p2. Se consultó ese SHA y luego los tres subárboles por separado para evitar el límite de truncamiento del árbol recursivo raíz:

| Carpeta dentro del snapshot fijado | Archivos | Directorios |
|---|---:|---:|
| Spore (Game & Graphics) | 49.994 | 568 |
| Spore Audio | 29.771 | 4 |
| Player Creations | 1 | 0 |
| **Total de archivos** | **79.766** | **572** |

La suma corresponde a blobs/rutas del árbol fijado; no certifica descarga de cada objeto LFS ni hashes CRC/SHA de los bytes finales. El tree recursivo raíz se truncó por tamaño; las consultas separadas de cada subtree sí devolvieron resultados completos y sin truncamiento.

Por tanto, la descripción exacta es:
- Repo privado main/PR #4 fusionada: 49.994 archivos Game & Graphics.
- Rama privada carga/referencias-spore-p1-p2, commit fijado por el submódulo: 49.994 Game & Graphics +29.771 Spore Audio +1 Player Creations.
- Repo público Ecos: manifiestos CSV y estudios 001–005, centralizados bajo docs/referencias/spore/.
- PR privada #5: documentación adicional de estudios/inventario, abierta/draft/no fusionada en el corte; la copia pública centralizada no significa que esa PR privada se fusionara.

El corte inicial de Reconstrucción 49 sigue siendo correcto para main del repositorio privado, pero incompleto si se interpreta como el total del snapshot de referencia. Esta aclaración sustituye cualquier ambigüedad sobre dónde están Audio y Player Creations.


## Addendum — cotejo íntegro de manifiestos y estado actual LFS — 29-dic-2026

La [auditoría del repositorio privado Spore](../../auditorias/AUDITORIA_REPOSITORIO_SPORE_PRIVADO_2026-12-29.md) completó un cotejo más profundo que la verificación de existencia de carpetas:

- En el commit fijado por el submódulo `37da35485aece7c86ed9af4385b83730414a808d`, los diez CSV de Game & Graphics contienen 49.994 filas únicas y coinciden exactamente con el subárbol: cero rutas ausentes, duplicados, errores de parseo, diferencias de Git blob SHA o tamaños.
- Los cinco CSV de Audio centralizados en `docs/referencias/spore/manifiestos/` contienen 29.771 filas únicas y coinciden exactamente con el subárbol Audio: cero rutas ausentes, duplicados, errores de parseo, diferencias de SHA o tamaños.
- Esto resuelve la ausencia de manifiestos en la raíz de `main` privado sin contradecir la observación histórica: los manifiestos de navegación están centralizados en el repositorio público de Ecos, mientras que `main` privado sigue conteniendo solo Game & Graphics.
- La rama fijada por el submódulo sí contiene tres familias: 49.994 Game & Graphics, 29.771 Audio y 1 Player Creations. No es el mismo alcance que `main` privado.
- 22.820 rutas Game & Graphics coinciden con extensiones cubiertas por LFS, correspondientes a 21.366 punteros Git únicos por contenido compartido. La carga histórica reportó 21.366 objetos, pero GitHub solo validó una muestra de 10.000; no se afirma que todos se hayan validado individualmente.
- Los 20.411 SNR de Audio son blobs Git normales, no punteros LFS; `.gitattributes` no declara `*.snr`. Esto queda como decisión de almacenamiento, no como migración automática.

No se copiaron binarios ni activos al runtime. PR privada #5 permanece abierta/en borrador/no fusionada; la centralización documental pública no cambia ese estado.

## Navegación a documentos especializados

- [Procedencia y límites del archivo Spore](45_REFERENCIAS_SPORE_P1_P2_PROCEDENCIA_Y_LIMITES.md)
- [Índice del archivo central Spore](../../referencias/spore/README.md)
- [Índice maestro Spore](../../referencias/spore/INDICE_MAESTRO.md)
- [Arquitectura de entrada multiplataforma](32_RECONCILIACION_ARQUITECTURA_ORIGIN001_CINEMATICA_CI.md)
- [Semillas, sistemas y dependencias](13_MATRIZ_SISTEMAS_DEPENDENCIAS_Y_TRAZABILIDAD.md)
- [Matriz transversal](52_MATRIZ_TRANSVERSAL_COBERTURA_AUTORIDAD_CONTRADICCIONES_Y_PENDIENTES.md)
