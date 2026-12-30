# Auditoría de reconciliación 010A.6.x, main, N1 y referencias — 27-dic-2026

**Estado:** auditoría de integración en curso. No certifica 010A ni autoriza 010B.
**Rama:** `main`.
**Respaldo anterior al lote:** `respaldo/main-antes-integracion-010A6X-N1-optimizacion-20261227`.
**HEAD al iniciar:** `e571f5d3e9fe64a79142be1c789e85eaddb21b71`.
**HEAD tras primera reducción de escaneo:** `6b40a702d657d1e5d9425faa984db7e79cf6db70`.

## 1. Recuperación exacta del trabajo 010A.6.x

La última subentrega identificable de la cadena reconciliada es **010A.6.2 — revisión renderizada de apertura, carga y primera división**:
- PR #62, rama `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`, HEAD `fb8315626f5396ea8c324c5870e4b14f566e598f`.
- La CI headless `51876815466`, paquete fuente `51876815501` y revisión visual `51876815519` terminaron en success sobre ese HEAD.
- El paquete interno descrito por la PR es fuente Godot, 274 archivos, sin ejecutable Windows ni APK verificados.
- PR #62 sigue abierta/en borrador. No equivale a 010A aceptada.

La cadena apilada más reciente de la parte orbital es:
- PR #65: Consola Admin, herramientas locales de pruebas.
- PR #67: órbitas, continuidad de cuerpos, impacto y reacreción; HEAD de trabajo registrado `008d9b05af8053dcb47027e43d99e7274ce22c26`.
- CI de la revisión orbital `51973619368` y paquete `51973619405`: success en ese SHA; artefacto fuente interno de 280 archivos, SHA-256 `22e383740f2ce0c3b685235b73966fedd17e446af6588ea766f98058a5772f1d`.
- Estas pruebas pertenecen a la rama apilada 010A, no al HEAD actual de main.

**No se asigna todavía un número oficial nuevo a la siguiente tarea.** El trabajo pendiente se denomina aquí `010A.6.x — reconciliación global y cierre`: integrar funcionalmente la cadena 010A con main, N1 y el inventario de referencias, cerrar brechas, optimizar y solo entonces preparar la Puerta A. No se fusionan PR automáticamente.

## 2. Main y 010A no son árboles intercambiables

Comparación de los árboles consultados:
- `main`: 13.453 blobs en el repositorio; 13.322 bajo `juego/`.
- PR #62: 336 blobs.
- Comparten las diez escenas principales de `juego/escenas/`.
- En rutas activas compartidas se detectaron diferencias en once archivos: `project.godot`, cinemática, menú, ajustes, cargador, partida, formas planetarias, escena celular y arneses de captura/prueba.
- Main contiene más archivos de pruebas, localización propia, Consola Admin y documentación de continuidad que no aparecen en la rama #62.

Ejemplos de por qué no se debe fusionar #62 a ciegas:
- Main ya declara el autoload `ConsolaAdmin`; la versión de #62 no lo conserva.
- Main registra traducciones es/en/zh_CN; la versión de #62 tiene rótulos codificados directamente en varios lugares.
- Las versiones de cámara, formas planetarias, simulación celular y pruebas difieren. La rama 010A contiene cambios valiosos, pero también código anterior a correcciones posteriores de main.

**Regla de reconciliación:** conservar la base funcional más reciente de main y portar por contrato cada capacidad 010A que falte. Mantener las pruebas y archivos exclusivos de main. No reemplazar `juego/`, `project.godot` ni scripts completos por el contenido de una rama apilada antigua. Comparar función, consumidores, escena, datos y pruebas antes de cada port.

## 3. Funciones de main que deben preservarse y comprobarse

El proyecto activo es `juego/project.godot`, Godot 4.7.2 Compatibility, escena inicial `res://escenas/aviso.tscn`. El árbol consultado contiene diez escenas principales; 180 entradas bajo `scripts/` (56 GDScript, 32 C#, 87 archivos `.uid` y otros); y 39 archivos GDScript bajo `pruebas/` (28 pruebas, 8 capturadores y 3 herramientas/demos).

Capacidades propias visibles en el árbol y el historial `PROGRESO.md`:
- universo determinista, astronomía aproximada y catálogos científicos;
- galaxias, estrellas, sistemas, planetas y formas planetarias;
- generación procedural de superficie/atmósfera y laboratorio de planetas;
- menú, partidas, persistencia, carga, opciones, pausa y calidad adaptable;
- localización propia, detector de entrada, teclado/ratón, mando y táctil;
- etapa de origen celular 3D, química, alimentación, división, genoma y evolución inicial;
- célula gelatinosa, flagelo/cilios y microcinemáticas;
- audio sintetizado y mezcla por buses;
- cinemática cósmica, catálogo inicial de sucesos y Consola Admin de desarrollo;
- laboratorio de rendimiento y pruebas de universo, planeta, física, persistencia, entrada, interfaz y cinemática.

La existencia de un script o entrada histórica no prueba que todo el recorrido sea funcional en el HEAD actual. La integración final exige recorrer escenas y consumidores, ejecutar la batería actual y verificar regresiones.

## 4. Commit N1 identificado

[Commit N1](https://github.com/SrMrLDavid/Ecos-del-Cosmos/commit/ed660b10c9b0a54e4ac6a5457e7e685297f3b273), mensaje: “Cambios por hacer, Cosas por arreglar y hacer limpieza, optimizar y mejorar codigo”.

El commit añade 246 archivos C# bajo `juego/EquipoSinNombre/` (más configuración y plantillas de herramientas). El subárbol contiene bibliotecas de Thrive:
- `ScriptsBase` y `SharedBase`;
- `DevCenterCommunication`;
- `FeedParser`;
- `LauncherThriveShared`;
- proyectos de pruebas.

La licencia MIT aparece en el subárbol. No es una implementación de sistemas biológicos/cósmicos lista para conectar al runtime. Posibles aprendizajes: separación de herramientas de desarrollo, validación de datos, empaquetado, serialización, comunicación y pruebas. No activar .NET ni copiar la arquitectura completa solo por estar presente.

## 5. Referencia de vídeo del PO

Se inspeccionó el vídeo adjunto `1000081245.mp4` (67,4 s, vertical 1080×1920). Es una referencia visual de una secuencia Minecraft/voxel con cuerpos planetarios, choque, destello, fractura, eyección de bloques, dispersión y un remanente planetario con superficie incandescente. No es una simulación científica que debamos copiar literalmente.

La intención expresada por el PO:
- en un sistema con varios cuerpos grandes, dos o más planetas/embriones/asteroides pueden colisionar;
- la gravedad del conjunto reúne parte de la masa y forma un remanente/nuevo planeta;
- material ligado puede formar lunas, anillos o satélites;
- material que escapa puede permanecer como asteroides/cometas u otros cuerpos;
- el resultado depende de las condiciones del sistema y del algoritmo;
- si el mundo tenía vida, la catástrofe debe mostrar consecuencias ecológicas; si era virgen/estéril, la historia puede abrir una nueva oportunidad de origen de vida tras enfriamiento y evolución química.

La traducción visual para Ecos debe ser original: materialidad artesanal, cuerpos con relieve y capas planetarias, fragmentos legibles y reacreción, no bloques de Minecraft ni activos copiados.

## 6. Referencias privadas de Spore

Repositorio privado: `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`.
- Árbol consultado: 49.996 archivos, ~102,7 MiB de blobs en HEAD.
- Categorías destacadas: 10.613 archivos en `animations~`, 8.896 en `gameEffects_3~`, 3.705 en `editor_rigblock~`, además de rigblocks de criatura/vehículo/célula, plantillas de editores, habilidades, propiedades, shaders y materiales.
- La raíz visible contiene `README.md`, `.gitattributes` y `Spore (Game & Graphics)/`. El README describe `originales/`, `manifiestos/`, `estudios/` y reconstrucciones, pero esas carpetas/manifiestos no aparecen en el árbol actual consultado. Registrar esa brecha; no afirmar que el archivo maestro y los manifiestos estén terminados.
- El archivo conserva datos extraídos de Spore; privacidad no equivale a licencia de redistribución.

Rutas útiles para estudio conceptual: `CreatureAbilities/`, `CellEditorTemplates/`, `CreatureEditorTemplates/`, `AnimationRemapping/`, `creature_rigblock~/`, `editor_rigblock~/`, `gameEffects_3~/`, `gameEffects_pfx~/`, `materials_shaders~/`, `planetTerrainScripts_gamePlay~/` y `space_conversations~/`.

Se estudiarán contratos y comportamientos (capacidades, montaje modular, locomoción, estados, objetivos, VFX, materiales, editores y progresión). Se reimplementarán con código y recursos originales de Ecos. No copiar modelos, animaciones, texturas, sonidos, shaders ni código protegido de Spore.

## 7. Permiso y protección de main

El PO autorizó expresamente a **ChatGPT y Claude** a modificar directamente `main`, incluida `juego/`. Esta autorización individual no permite fusionar PR, cerrar PR, borrar ramas, reescribir historia, cambiar la numeración oficial ni eliminar referencias. Ambos agentes deben:
1. leer el HEAD antes de cada lote;
2. verificar un respaldo;
3. hacer cambios pequeños y reversibles;
4. detenerse si main cambia inesperadamente;
5. validar el SHA exacto y actualizar Colmena/Trello;
6. separar pruebas CI, revisión visual/auditiva, pruebas físicas y aceptación del PO.

## 8. Próximos lotes

1. Reconciliar contratos 010A.6.1/.6.2 (audio, entrada, UI, carga, apertura, primera división) con main sin sobrescribir mejoras de main.
2. Revisar las diez escenas principales y el inventario de funciones: marcar presente, funcional probado, incompleto, solo referencia o sin verificar.
3. Desarrollar el catálogo ampliado de catástrofes y un modelo determinista de masa/energía simplificado con conservación de masa, remanente, material ligado y material de escape.
4. Crear resultados distintos para mundo virgen/estéril y mundo con biosfera; no generar vida instantánea tras una colisión.
5. Auditar y aislar recursos externos no usados para reducir importación y tamaño de entrega, sin borrar fuentes.
6. Extender el laboratorio de rendimiento para medir memoria, carga, CPU, GPU, draw calls y p95 en configuraciones reproducibles.
7. Reutilizar ideas de Spore mediante implementaciones originales: capacidades modulares, comportamiento autónomo, animación sensible al entorno, edición y ecología.
8. Solo después de cerrar Puerta A, preparar la entrega exacta de 010A y guía; esperar pruebas y aceptación expresa del PO antes de 010B.

## 9. Límites de esta auditoría

- No se ha compilado Thrive, OpenSpore, Unity ni la demo voxel como parte de Ecos.
- No se ha demostrado que todo recurso de `juego/` esté referenciado o sin uso; el aislamiento por `.gdignore` se hace por lotes tras revisión.
- No se ha medido aún el consumo real de RAM/CPU/GPU ni el tamaño de una build exportada del HEAD actual.
- La inspección del vídeo aporta una referencia visual, no especificaciones físicas cuantitativas.
- El análisis del repositorio privado identifica categorías y rutas; no equivale a estudiar individualmente los 49.996 archivos.


## 10. Resultado de aislamiento inicial en main

Tras añadir seis `.gdignore`, el árbol `main` quedó en 13.462 blobs (~305,4 MiB). Bajo `juego/` hay 13.328 blobs (~299,5 MiB). El proyecto activo queda con 35 directorios ignorados: 11.369 archivos (~185,6 MiB) excluidos del escaneo de Godot y 1.959 archivos (~113,8 MiB) elegibles para escaneo/importación. La cifra es una estimación del árbol Git y reglas `.gdignore`, no una medición del tiempo real de importación.

Workflow main `52171461963` terminó en **success** sobre SHA `6b40a702d657d1e5d9425faa984db7e79cf6db70`. Esto confirma que la configuración y pruebas automatizadas de main siguen pasando tras el aislamiento documental/demo. No mide RAM ni certifica PC/Moto G54.

El índice de estudio por sistemas del repositorio privado Spore quedó creado en `docs/ESTUDIO_REFERENCIAS_SPORE_POR_SISTEMAS.md`.


## 11. Jerarquía documental y contradicciones que deben conservarse visibles

- `ORIGIN_001.md` y `HOJA_DE_RUTA.md` son la definición activa de alcance ORIGIN; sitúan la formación completa del planeta por acreción/colisiones en ORIGIN 002.
- `DISENO_Origen_Eco.md` mantiene el Eco como misterio/origen narrativo de la vida. La colisión puede preparar condiciones, no sustituir el Eco ni depositar vida automáticamente.
- `DISENO_CONTINUIDAD_ESCALAS.md` exige una cadena única semilla → estrella → planeta → historia de formación → sitio → hábitat → célula, con atmósfera primordial y sin oxígeno libre de partida.
- `CALIDAD_VISUAL_Y_RENDIMIENTO.md` conserva los presupuestos de Compatibility, política de degradación y la regla de que optimizar no significa empobrecer el juego.
- `ESTUDIO_REPOSITORIOS.md`, `INVENTARIO_RECURSOS.md`, `CREDITOS.md` y el nuevo estudio Spore definen qué puede adaptarse y qué debe permanecer aislado.
- `Ecos_del_Cosmos_concepto_completo.txt` es un archivo histórico consolidado de octubre 2026. Contiene una visión antigua de juego 2D y metas de largo plazo; no debe sobrescribir la arquitectura 3D actual. Se conservan ideas compatibles (cataclismos raros, avisos, ecosistemas persistentes, población resumida, accesibilidad, ciencia, música/Eco), no su implementación 2D.
- `PLAN_MAESTRO.md` declara estar sustituido por `HOJA_DE_RUTA.md`; usarlo solo como referencia histórica.
- Hay colisiones de numeración entre registros GENESIS/EON, entradas ORIGIN 001 y el flujo de entregas `010A.6.x`. No renumerar ni asumir que una Entrada 011 histórica equivale a la Puerta 010A/010B.

## 12. Estado del primer modelo de colisión

El modelo puro de reparto de masa está en main y la cinemática lo usa para el impacto actual. La CI `52172138494` terminó SUCCESS sobre `e25055f982d293f8015c02f184bd520ffb7e80d6`; se revisaron las 16 capturas. El artefacto confirma contacto y fractura para semilla 741, pero sigue mostrando un único impactor y una fragmentación breve/estilizada. El presupuesto de fragmentos/satélites del modelo aún no gobierna toda la coreografía visual. El siguiente paso de código es conectar ese presupuesto y preparar la secuencia de dos o más cuerpos sin alterar los encuentros cercanos ni los eventos sin gran colisión.


## Addendum: comprobación de multiplicidad de impactos

La escena principal no implementa aún varios impactos en cadena: `_crear_colision()` crea un único proyectil; `_activar_colision()` solo configura `proyectiles[0]`; `T_ENTRE_CHOQUES` está declarado pero no se usa; y el llamador del modelo envía `[masa_impactador]`. La función de reparto y su prueba admiten varias masas, pero eso todavía no está conectado al montaje visual. La PR #67 también tiene un solo proyectil real en el constructor. Por ello se clasifica la colisión actual como **impacto individual con eyección/reacreción estilizadas**, no como formación planetaria multicuerpo.


## 13. Primer portado del núcleo de supervivencia GENESIS — 28-dic-2026

### Cambios comprobados
- Commit `abbc9f36919f7efe6c62f49d2c112a4a73835211`: añade `juego/scripts/simulacion/sim_supervivencia.gd` (341 líneas) y `juego/pruebas/prueba_supervivencia_ambiental.gd`.
- Commit `472165e0d24274664839fb8a59b593c2126ffc21`: corrige el test de refugio abierto. El primer run `52196889501` falló porque el test esperaba que el oxígeno no cambiara en una atmósfera sin presión; el comportamiento correcto es que el refugio no sellado no reponga oxígeno. La aserción se corrigió, sin cambiar el modelo.
- CI exacta `52197059831` SUCCESS sobre `472165e0d24274664839fb8a59b593c2126ffc21`: importación, suite de pruebas, smoke test, captura Compatibility y subida de 16 capturas 1280×720. Artefacto `18009044808`.

### Capacidades que ya cubre el núcleo
Presiones parciales y mezcla de gases, presión total, umbrales fisiológicos, hipoxia/hiperoxia/toxicidad, estrés térmico gradual, gasto y recuperación de O₂/energía, salud, ciclo día/noche, descanso, refugio pasado como datos, colapso y serialización/restauración versionada. El modelo no usa nodos, entrada ni E/S.

### Brechas que siguen abiertas
- No existe consumidor en `mundo_jugable.gd`, `jugador.gd` ni `Partida`; la escena actual no activa supervivencia jugable.
- El perfil GENESIS no proporciona presión total validada ni temperatura física Kelvin. El modelo marca presión no disponible y no inventa habitabilidad.
- La evaluación geométrica de refugios de `ciclo_supervivencia.gd::calcular_refugio()` no está portada al árbol activo; el núcleo recibe un diccionario de refugio y no calcula paredes/techo/aislamiento.
- `crear_interfaz`, `crear_fila`, `actualizar_ui`, `procesar_tecla`, `actualizar_luces`, `colapso`/reaparición y `texto_depuracion` deben reasignarse a HUD, Entrada, ciclo solar, flujo de reaparición y diagnóstico. `serializar/restaurar` del núcleo no están conectados a `Partida`/guardados.
- Deben agregarse perfiles fisiológicos por especie/etapa, validación de duplicados/rangos de gases y pruebas de refugio con protección tóxica, no solo sellado de O₂. Los valores de test actuales son sintéticos y no se presentan como umbrales científicos universales.

### Evidencia visual de apertura
Las capturas de `52197059831` confirman contacto visible y fragmentación breve del impactor entre 24,45 y 25,0 s. A 28,0 s el cuerpo central permanece casi intacto y quedan algunos fragmentos. Esto no satisface aún la referencia del PO de destrucción/reacreción de varios cuerpos; sigue siendo impacto individual estilizado. No cambiar el alcance ORIGIN 001 para fingir que el sistema multicuerpo de ORIGIN 002 ya está implementado.

### Siguiente integración
Portar el adaptador de supervivencia a la escena 3D y conectar datos/fisiología/refugio/persistencia/HUD con pruebas separadas. Mantener la simulación pura y los sistemas de presentación separados. No iniciar 010B/011 sin aceptación formal de 010A.


## 14. Reconciliación de PRs y revisión visual ampliada — 28-dic-2026

- PR #62 (HEAD `fb8315626f5396ea8c324c5870e4b14f566e598f`) incluye varios impactores secuenciales, arneses de captura y documentos de coordinación/aceptación/observaciones. Los documentos se conservan en main con addenda. Sus arneses de menú, carga/dioramas y microcinemática ya estaban en main pero no se ejecutaban desde el workflow; se añaden al flujo principal. El loop multi-impactor de esa rama no pasa masas individuales al modelo agregado, por lo que se conserva como referencia visual, no como física lista para integrar.
- PR #65 (HEAD `604b121ed78c6b949c911c22c8beb33191af53d3`): consola, prueba y escena celular coinciden con main. Se detectó que el botón Admin podía aparecer en builds de distribución. Se limita a builds debug o a override explícito `ECOS_ADMIN_TOOLS=1`; el workflow usa el override solo en captura.
- PR #67 (HEAD `008d9b05af8053dcb47027e43d99e7274ce22c26`): `formas_planeta.gd` y `catalogo_eventos_cosmicos.gd` coinciden con main; la prueba de fases de main es más extensa.
- Main crea el sistema joven con varios cuerpos/orbitas, pero solo añade el impactor principal a `proyectiles` y pasa una masa al modelo. El animador acepta una lista, pero la escena actual solo la llena con un cuerpo. El impacto actual es objetivo + impactor (dos cuerpos), no multicuerpo agregado.
- El modelo calcula masa total relativa y fracciones de material, pero la escena no usa todas las masas de la formación para el resultado, y el número de satélites del modelo no gobierna lunas formadas desde restos. Las lunas actuales vienen del generador de sistema joven.
- La CI visual existente muestra contacto y eyección breve; el planeta conserva casi toda su forma. La destrucción y reacreción multicuerpo del PO sigue pendiente, planificada para ORIGIN 002 sin copiar estética ni assets del vídeo.
- El workflow ampliado ejecutará cuatro familias de capturas y exige 50 PNG; también corre `prueba_jugable.gd`. El paquete incluye documentación y checksum, excluye capturas temporales y las áreas .gdignore.
- No se fusionan PRs ni se avanza a 010B/011 sin aceptación del PO.


## Addendum de verificación del conteo — 28-dic-2026

Run `52199669298`: todos los capturadores finalizaron correctamente; falló únicamente la aserción que esperaba 34 archivos. El inventario real es 50 PNG 1280×720 (16 capturas + 16 diagnósticos de apertura, 8 revisión, 6 carga/dioramas, 4 microcinemática). Se corrige la aserción, no se reduce la evidencia.


## 15. Resultado de revisión renderizada completa — 28-dic-2026

- Run `52200553840` SUCCESS en main SHA `be8f6650700fdf9eaab455421fe5844cdcf45681`. La descarga de Godot 4.7.2 fue validada por SHA; se añadió caché y reintento usando el endpoint oficial tras un 403 transitorio en el run anterior.
- Batería completa de pruebas y smoke test SUCCESS. Se ejecutaron apertura, revisión de menú/opciones/protocélula/admin/pausa, carga/dioramas y primera división.
- Se publicaron 50 PNG, todos 1280×720 (16 capturas principales de apertura, 16 diagnósticos duplicados, 8 de revisión, 6 de carga/dioramas y 4 de microcinemática).
- Revisión visual: el impactor sí llega a contactar con el planeta en el montaje actual; aparecen fragmentos/eyección breve, pero el planeta conserva casi toda su forma. Por tanto, el fallo de casi-acierto se corrige en esta semilla, pero la destrucción planetaria espectacular y la reacreción multicuerpo del PO siguen pendientes.
- Menú, opciones y pausa se renderizan; siguen siendo prototipos de paneles planos. La protocélula y las hijas de primera división se ven demasiado lisas/azules y la división aún necesita una lectura orgánica más clara. Los dioramas de carga varían, pero conservan el overlay de carga. No se declara completado el estilo artesanal stop-motion ni el menú dinámico de universo.
- El diseño del vídeo se preserva en `docs/DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md`; la referencia es visual, no una fuente de assets.
- ZIP fuente verificado: 26.865.124 bytes, 1.918 archivos, 47.945.004 bytes sin comprimir; SHA-256 `9303d0a4a07aa7a988f5708d816a3d1b508caca134ef989a632534d5f3358ccc`. No incluye ejecutable ni APK.


## Addendum de continuidad documental — Reconstrucciones 51/52

La sexta consolidación recupera además el núcleo ambiental de supervivencia GENESIS añadido a main en el commit histórico abbc9f3 y el workflow 52197059831, código 472165e0d24274664839fb8a59b593c2126ffc21, artefacto visual 18009044808. Aunque importación/pruebas/capturas se reportaron SUCCESS, el informe dice que el núcleo no estaba conectado todavía a mundo_jugable.gd, jugador.gd o Partida. Clasificarlo como núcleo matemático probado, no como supervivencia jugable integrada. Al reorganizarlo deben conservarse refugios geométricos, protección por paredes/techos, HUD, ciclo solar, entradas, colapso/reaparición y guardados.

La Reconstrucción 52 integra esta diferencia en la matriz general de evidencias: código/test/CI no equivalen a consumidor activo ni experiencia aceptada. También mantiene los conteos de main/PR como snapshots fechados y no como estado dinámico actual.
