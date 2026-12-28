# Reconstrucción histórica 23 — Anexo 11 — Traspaso Entrada 016 completa

**Tipo:** reconstrucción derivada con transcripción literal del bloque fuente. La sección analítica está separada de la fuente y no modifica su contenido.
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
**Rango:** líneas 3256–3466 (rango de extracción del Registro Maestro v1.6).
**Archivo independiente declarado en el Registro:** se conserva dentro de la transcripción; su existencia independiente no se presume.

## Alcance

Describe el paquete 016 A–D, módulos, persistencia, controles, limitaciones y protocolo de prueba.

## Transcripción literal del bloque fuente

> La transcripción se mantiene tal como aparece en el contenedor. Se preservan nombres, fechas, controles, cifras, estados y advertencias históricas.

```text
ANEXO 11. INFORME DE TRASPASO — ENTRADA 016 COMPLETA
Archivo fuente: INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_016_completa.txt
SHA-256 de la fuente local al consolidar: 89cb3c11de7fd4ca7dec0dc533c481078142ca41aa466e5d917100e07a20bf40
---------------------------------------------------------------------

=====================================================================
ECOS DEL COSMOS — INFORME DE TRASPASO ACTUALIZADO
Fecha del informe: 12/10/2026
Motor objetivo: Godot 4.7.2, Windows, GL Compatibility
Idioma: español (Colombia)
=====================================================================

0. ESTADO HONESTO — LEER ANTES DE CONTINUAR

- La versión 2D original sigue siendo la base funcional y NO debe sobrescribirse.
- Las Entradas 006–010 fueron prototipos 3D separados. El creador confirmó que 006 permite moverse/interactuar; 007 corrigió la visibilidad y permite excavar; 008 conserva cambios del terreno y recursos; 009 mostró el cálculo experimental de estabilidad y colocación de soportes.
- Entrada 010 (construcción modular inicial) se entregó como ZIP, pero el creador todavía no reportó una prueba específica completa de esa entrada.
- El creador probó el lote 011–015 en Godot y reportó que las funciones básicas de carga de módulos, canto/vínculo de Ecos, RP, cambio de planeta, supervivencia y minería funcionan. Dijo que no había podido probar toda la construcción por falta de materiales; por ello no afirmar que cada combinación de 011–015 está cerrada.
- Entrada 016 completa (A, B, C y D) está implementada en archivos y revisada estáticamente. En este entorno no hay binario de Godot ni linter GDScript: no se ha probado aquí el análisis de scripts ni la ejecución. La persona creadora debe probarla en Godot 4.7.2 y devolver resultados.
- Los archivos JSON de datos se comprobaron sintácticamente con parser JSON externo; eso no valida su integración en el motor.
- El paquete usa guardados de Entrada 016 separados y puede migrar leyendo partidas anteriores para escribir una copia propia. No sobrescribir carpetas de proyecto ni guardados anteriores.

1. PRINCIPIOS QUE DEBEN MANTENERSE

1. Entregar archivos/proyectos completos y scripts completos, no fragmentos aislados cuando se solicite implementar una entrada.
2. Nunca declarar validada una mecánica hasta que el creador la haya probado en Godot.
3. Nunca reemplazar ni modificar destructivamente el proyecto 2D funcional.
4. Mantener proyectos y guardados aislados por entrada, con migración de solo lectura desde archivos antiguos.
5. Priorizar una estética original, nostálgica y extraña, pero coherente con materiales y reglas creíbles; no permanecer cúbico para siempre.
6. Mantener el código modular, datos JSON separados de presentación, trabajo acotado por cuadro y pruebas en equipo modesto.
7. Las metas de unos 2 GB RAM y menos de 500 MB de instalación son objetivos; no garantizarlos sin medición de FPS/RAM y tamaño exportado.
8. El creador se emociona y desea llegar pronto al resultado final. Responder con empatía, ordenar la hoja de ruta y cerrar lotes pequeños sin reducir la visión grande.

2. ARQUITECTURA Y ARCHIVOS PRINCIPALES

Proyecto de trabajo empaquetado:
- `project.godot`
- Escena experimental 3D: `res://scenes/prueba_mineria_3d.tscn` (F6)
- Escena principal 2D: se mantiene como escena principal del proyecto (F5)
- Script host 3D: `scenes/prueba_mineria_3d.gd`
- Módulos: `scenes/modulos/`
- Reglas/datos: `data/*.json`
- Instrucciones: `INSTRUCCIONES_ENTRADA_016.md`
- Registro: `REGISTRO_ENTRADA_016.md`
- Bloque de concepto: `docs/BLOQUE_CONCEPTO_011_016.md`

Los módulos activados son `audio_notas`, `industria`, `cuaderno`, `ciclo_supervivencia`, `ecos_3d`, `fantasma_construccion`, `recoleccion`, `refugios` y `derrumbes`. Se cargan al iniciar el host y cada uno tiene su propio script. Si un módulo falla, debe revisarse el primer error rojo y puede desactivarse temporalmente en `MODULOS_ACTIVOS` para aislarlo.

Guardado Entrada 016:
- Mundo/excavación/inventario/construcciones: `user://ecos_del_cosmos_excavacion_entrada016.json`
- Progreso de módulos (Ecos, RP, tecnologías, audio, ciclo, recolección, derrumbes): `user://ecos_del_cosmos_progreso_entrada016.json`
- Se lee como fuente posible `entrada015`, `entrada010`, `entrada009`; al migrar, se escribe un nuevo archivo 016 sin sobrescribir el anterior.

3. RESUMEN CRONOLÓGICO DE ENTRADAS

Entradas anteriores 001–005:
- Prototipo 2D top-down funcional de exploración espacial, cinco planetas, viaje de nave, superficies, interacción con resonador/Eco y cuaderno de descubrimientos.
- Guardado persistente del prototipo 2D probado por el creador. Preservarlo.

Entrada 006 — prototipo de mundo 3D:
- Movimiento, cámara e interacción en una escena experimental 3D; fue probado por el creador en su equipo.

Entrada 007 — excavación voxel:
- Terreno editable por bloques y minería por clic. Se corrigió un problema donde las caras del terreno parecían transparentes/desaparecían al acercarse. El creador confirmó que se veían bien y que podía excavar.

Entrada 008 — persistencia de excavación:
- El creador confirmó que las excavaciones, vetas reveladas, inventario y cambio de planeta se guardan/cargan correctamente en la prueba.

Entrada 009 — estabilidad experimental y soportes:
- El creador confirmó en el registro que la estimación de estabilidad cambia tras minar y colocar soportes.
- Los soportes son visuales y afectan la heurística; no tienen colisión física propia todavía.

Entrada 010 — construcción modular inicial:
- Se entregó construcción de cimientos, columnas, vigas, paredes y techos, con costes y colisión. La prueba completa del creador sigue pendiente en el informe disponible.

Entrada 011 — fantasma de construcción:
- Previsualización verde/roja y un motivo de rechazo compartidos entre la vista fantasma y la colocación real.

Entrada 012 — audio procedural:
- AudioStreamGenerator, notas, capas por Eco y sonido de Estática. La persona creadora informó que la música para vincular Ecos es agradable, pero que los planetas sonaban muy parecidos y la Estática a veces resultaba molesta sin amenazas visibles.

Entrada 013 — Ecos 3D:
- Ecos definidos por datos, canto de notas, respuesta mediante patrones, vínculo por resonancia, grupo limitado y crianza/genética experimental.

Entrada 014 — industria e investigación:
- RP por descubrimiento, recetas y tecnología, fabricación y cuaderno.

Entrada 015 — ciclo y supervivencia:
- Día/noche, oxígeno, energía, salud, refugio/dormir y controles de prueba. El creador confirmó que el núcleo básico funciona; faltan pruebas exhaustivas combinadas.

Entrada 016 — cuatro partes incluidas en el ZIP nuevo:
A) Audio por planeta y modos de Estática (apagada/reducida/normal; reducida por defecto).
B) Recolección natural, botín geológico, nombres legibles en inventario, hacha de piedra y RP por primera recolección.
C) Cuatro refugios progresivos que van de ramas/fibra a un hábitat sellado. Supervivencia reconoce el nivel, regeneración, protección térmica y oxígeno sellado; añade gracia temporal de 12 s al entrar a atmósfera hostil.
D) Suelos con propiedades de cohesión/flujo/aceptación de soportes; parches de grava real dentro del generador actual; flujo granular local limitado y derrumbes de techo con aviso/crujido/daño básico.

ESTADO DE ENTRADA 016: implementada y revisada estáticamente, pendiente de correr y probar por el creador. Usar F6 en la escena 3D, no F5.

4. FEEDBACK NUEVO DEL CREADOR QUE DEBE CONSERVARSE

AUDIO:
- La música para vincular Ecos le gusta.
- Desea que cada planeta tenga sonido reconocible.
- La Estática debe ser mucho más suave y molestar de verdad cuando haya Estática cerca; tener opciones de apagarla/reducirla.

REFUGIOS/PROGRESIÓN:
- Un refugio básico no debe exigir hierro ni minerales avanzados.
- Empezar con ramas, hojas, fibras, paja y troncos; refugios avanzados pueden usar piedra/adobe y luego metal/vidrio.
- Debe haber varios niveles conforme progresa el jugador.

EXCAVACIÓN/TERRENO:
- Quiere minería y excavación profundas, inmersivas y mejores que simples huecos de construcción.
- Los túneles en roca cohesionada deben poder derrumbarse si no están asegurados; el jugador debe recibir avisos y puede sufrir aplastamiento.
- Los soportes no estabilizan arena, grava, lodo, nieve ni suelos sueltos/ficticios. Los materiales deben cambiar según planeta.
- No quiere que el aspecto sea cúbico para siempre. Voxel es una representación de prototipo; una superficie más suave es una meta futura.

ARTE/IDENTIDAD:
- Fusionar nostalgia de tecnología/juegos antiguos con tecnología visual moderna, mezclas 2D/2.5D/3D, retro, creepypasta, cute/uncanny, espacios liminales, Dreamcore, Weirdcore, onirismo y surrealismo.
- La estética debe ser propia y a la vez materialmente creíble; no depender de hiperdetalle costoso.
- Se prioriza un área cercana interactiva y el resumen de sistemas lejanos para cuidar RAM/CPU.

PROCESO:
- El creador probó pedir a una IA que avanzara el proyecto hacia algo terminado; reconoce que la escala es demasiado grande para una sola pasada. No interpretar esto como abandonar la visión, sino como motivo para usar hitos verificables.
- Los archivos HTML sirven como fuente de ideas de construcción, recursos, accesibilidad y audio, pero la implementación principal solicitada es Godot/GDScript.

5. DESCRIPCIÓN TÉCNICA DE ENTRADA 016

A. Audio:
- `data/audio_notas.json`: cinco perfiles de planeta con raíz, BPM, escala, forma de onda, acorde y ambiente.
- `audio_notas.gd`: síntesis procedural a 22050 Hz, capas de Ecos, nota jugador, estática, crujido y retumbo.
- N cambia modo de Estática; M silencia.
- Pendiente: escuchar en los cinco planetas, confirmar que la estática no es molesta y ajustar volumen según feedback.

B. Recolección:
- `data/vegetacion.json`: ramas, tronco, fibra, hoja, piedra y arcilla con cantidades y rebrote.
- `data/suelos.json`: botín por bloque. Grava es bloque 13, aparece en parches sobre terreno de superficie arenosa y entrega grava.
- `recoleccion.gd`: G recolecta nodos, troncos requieren hacha_piedra, estado por semilla se serializa. Se suman materiales geológicos al inventario al minar.
- RP por primera recolección de cada material mediante `industria.gd`.

C. Refugios:
- `data/refugios.json`, `refugios.gd`, `ciclo_supervivencia.gd`.
- Nivel 1 cobertizo ramas/fibra; nivel 2 cabaña de troncos+hacha; nivel 3 piedra/adobe+Mampostería; nivel 4 lingote de hierro/vidrio/cobre+Hábitats sellados.
- El cuarto nivel sella oxígeno; los inferiores no lo hacen.
- Prefabs tienen colisiones básicas. No equivalen aún a sistema constructivo completamente libre.

D. Derrumbes:
- `data/suelos.json`, `derrumbes.gd`, llamadas desde el host al minar, movimiento de bloques y eventos de soporte.
- Roca cohesiva con luz de techo excesiva: aviso/retardo, caída acotada de bloques, retumbo y daño aproximado si el jugador queda debajo.
- Materiales sueltos: caen/fluyen en una zona local limitada y rechazan soporte. Grava/arena/ceniza/nieve son activos; sedimento húmedo puede actuar como lodo. Polvo cristalino y gel criogénico están definidos para futuras superficies, pero no se generan aún.
- Límites de rendimiento: máximo 5 movimientos granulares y 3 bloques de derrumbe por paso.
- Limitaciones: sin partículas geotécnicas; cálculo heurístico; los soportes son visuales, no tienen colisión física propia; la detección de daño es aproximada.

5.1 Controles Entrada 016

- WASD: mover; ratón: mirar; Espacio: saltar; Shift: correr.
- V: alternar cámaras; P: siguiente planeta.
- C: canto; 1–7: notas cuando proceda; H: criar dos Ecos vinculados; F: escanear; E: examinar; clic izquierdo: minar, o colocar en modo construcción; R: soporte.
- B: activar construcción; teclas 1–5: elementos estructurales; 6–9: refugios; Q: rotar; clic derecho desmonta en modo construcción.
- G: recolectar recurso natural; T: fabricación; K: cuaderno; Z: dormir de noche dentro de refugio; F3: supervivencia on/off.
- M: silencio de audio; N: modo Estática.
- F1: ayuda; F9: recursos de depuración; F10: +10 RP; F11: generar Eco; F12: panel depuración/FPS.

6. PROBLEMAS CONOCIDOS Y QUÉ DISTINGUIR

- Las advertencias `INTEGER_DIVISION` y `UNUSED_PARAMETER` mencionadas en la consola son advertencias, no prueba automática de un fallo fatal. Registrar si reaparecen.
- Mensaje del controlador de Windows sobre OpenGL de calidad baja y cambio a ANGLE es informativo; el creador ya ha ejecutado el renderizador Compatibility.
- No declarar la Entrada 016 compilada hasta ejecutar el motor Godot. Si falla, desactivar temporalmente el módulo indicado y resolver el primer error rojo real.
- No confundir “soporte aceptado por la regla de juego” con “soporte con colisión física”: en 016 los soportes siguen siendo visuales.
- No afirmar que el terreno es ya suave/no cúbico; todavía es una malla de caras voxel. La malla suavizada queda para un hito futuro.
- Balance del oxígeno: existe una gracia de 12 segundos al entrar a atmósfera no respirable, pero hace falta probar Iriion y otros planetas.
- Rendimiento de la generación de 42 nodos naturales/planeta y de la malla/colisión debe medirse con F12 en el equipo real.

7. PLAN EXACTO DE PRUEBA DE ENTRADA 016

1) Copia los guardados y la carpeta previa. Importa el ZIP nuevo. Ejecuta F6 en `res://scenes/prueba_mineria_3d.tscn`.
2) Confirma los nueve `MODULO CARGADO` sin error de análisis.
3) P cambia por los cinco planetas; audita audio por planeta. N debe ciclar los tres modos, M silenciar/restaurar.
4) G recoge ramas/fibra/hojas/piedras/arcilla. Mina superficie arenosa y busca grava; verifica inventario y RP inicial.
5) Fabrica el hacha de piedra con T y prueba obtener troncos.
6) B+6 coloca el cobertizo de ramas cuando tengas seis ramas y cuatro fibras. Intenta descansar con Z de noche. Confirma que no da oxígeno en atmósfera hostil.
7) Si tienes materiales/tecnologías, probar niveles 2, 3 y 4. El nivel 4 debe ser el único refugio que selle oxígeno.
8) Excava un pequeño túnel cohesivo hasta provocar aviso/crujido y comprueba la caída. Prueba soporte R en roca válida y en suelo suelto; espera rechazo en el segundo caso. Evita probar colapsos sobre el punto de inicio.
9) Deja una construcción y huecos excavados, abandona la escena, vuelve a iniciar y confirma persistencia.
10) Captura consola, errores rojos, FPS y cualquier resultado raro; anota planeto + paso que lo provocó.

8. RUTA SUGERIDA DESPUÉS DE 016

Entrada 017 — Correcciones según la prueba del creador; balance de oxígeno inicial, supervivencia, recogida, audio por planeta, refugios y derrumbes. No introducir nuevos sistemas grandes antes de cerrar errores bloqueantes.

Entrada 018 — Primer prototipo de terreno con malla de superficie más suave por chunks (Surface Nets u otro método), manteniendo datos voxel como base y colisión simplificada. Requiere perfilado en la Radeon HD 4300/4500 y 2 GB RAM; no es una sustitución inmediata del sistema validado.

Entrada 019 — Entidad/amenaza de Estática con presencia espacial real, audio de aproximación limitado y una primera secuencia narrativa/cinemática. Separar terror ambiental de ruido sin contexto.

Entrada 020 — Optimización, menú de opciones, volumen, accesibilidad, exportación Windows y medir tamaño real/RAM/FPS; la meta <500 MB no debe declararse lograda antes de exportar.

Hitos posteriores: arquitectura de construcción más natural, soportes físicamente representados, mejor estabilidad material, agua/huellas/nieve, simulación de fauna y evolución, biomas y sistemas procedurales más amplios, y conectividad/multijugador solo cuando la base local esté estable.

9. ARCHIVOS NUEVOS / IMPORTANTES ENTREGADOS

- `Ecos_del_Cosmos_Entrada_016.zip`: proyecto completo 016 para importar en una carpeta nueva.
- `INSTRUCCIONES_ENTRADA_016.md`: pruebas completas y controles.
- `REGISTRO_ENTRADA_016.md`: registro y limitaciones.
- `docs/BLOQUE_CONCEPTO_011_016.md`: resumen para TXT maestro.
- `data/audio_notas.json`, `data/vegetacion.json`, `data/refugios.json`, `data/suelos.json`, con actualización de recetas y tecnología.

=====================================================================
FIN DEL INFORME. PUNTO DE REANUDACIÓN: probar Entrada 016; no declarar validación hasta recibir el log/feedback de Godot del creador.
=====================================================================


---------------------------------------------------------------------
```

## Lectura y reconciliación

Este anexo corrige el corte anterior: declara Entrada 016 A–D implementada en archivos y revisada estáticamente, pero pendiente de ejecución y prueba del creador. La advertencia es esencial: revisión estática y validación de JSON no equivalen a compilación o runtime Godot.

El documento distingue cuatro bloques: audio por planeta y Estática configurable; recolección de recursos naturales; refugios progresivos; suelos, flujo granular y derrumbes. También deja explícitas limitaciones que no deben ocultarse: soportes visuales sin colisión propia, estabilidad heurística, daño aproximado, flujo y derrumbe acotados, malla todavía voxel y rendimiento pendiente de medición.

### Criterios de prueba recuperados
- Importar en carpeta separada y ejecutar escena 3D con F6.
- Confirmar carga de nueve módulos y revisar el primer error real.
- Probar audio de cinco planetas y controles N/M.
- Probar recolección, fabricación, los cuatro refugios, soporte en roca y rechazo en suelos sueltos.
- Confirmar persistencia y migración sin sobrescribir archivos anteriores.
- Registrar FPS, consola, planeta y paso reproducible.

### Reconciliación temporal
La Entrada 016 completa descrita aquí no debe mezclarse con el informe previo que llamaba parcial a 016. Son cortes sucesivos. El estado real posterior debe obtenerse de los informes 017 y 018 y de los artefactos/pruebas que el creador reportó, no por elegir arbitrariamente uno de los dos textos.

## Procedencia y límites

El texto anterior se extrajo del rango indicado del Registro Maestro v1.6. Los hashes que aparecen en el propio anexo son metadatos declarados por aquel documento; no certifican por sí solos que los archivos independientes originales hayan sido recuperados ni se han recalculado aquí. Las afirmaciones de prueba reflejan el reporte histórico del creador y no una ejecución independiente del motor. Las propuestas se conservan como propuestas y no se elevan automáticamente a decisiones vigentes.
