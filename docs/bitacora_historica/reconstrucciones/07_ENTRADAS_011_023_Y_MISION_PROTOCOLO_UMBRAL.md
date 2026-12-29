# Reconstrucción histórica — Entradas 011–023, arquitectura y misiones

**Naturaleza:** reconstrucción a partir del Registro Maestro v1.6 y la bitácora entregada el 28-dic-2026. No restaura los ZIP ni scripts fuente ausentes.  
**Fuente principal:** archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt (SHA-256 2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b, 398.450 caracteres, 3.795 líneas) y consolidaciones 1, 2, 4, 5 y 6 de la bitácora.  
**Corte histórico:** principalmente 12–14 de octubre de 2026; las consolidaciones posteriores añaden estado y observaciones de diciembre.  
**Regla:** cada entrada preserva su ID, su versión, la evidencia reportada y las limitaciones. No fusionar esta numeración con ORIGIN 001 / 010A.x.

## 1. Cómo leer los estados

- **Preparada / revisión estática:** los archivos, JSON o ZIP se inspeccionaron, pero no se declara que Godot los ejecutó.
- **Probada por el creador:** existe una afirmación directa o registro de ejecución compartido. Solo cubre los pasos observados.
- **Resultado parcial / inconcluso:** la lógica pudo activarse sin confirmar percepción visual o auditiva, estabilidad de todas las rutas o rendimiento general.
- **Propuesta:** diseño futuro sin implementación.
- **Demo guionizada:** flujo ilustrativo con datos ficticios, no un sistema empresarial ni una integración real.
- **Aceptación:** no se infiere a partir de CI, archivo preparado, log parcial o confirmación de una sola ruta.

## 2. Entradas 011–016: módulos de juego y primera expansión

### Entrada 011 — Vista fantasma de construcción

- Módulo nombrado: fantasma_construccion.gd.
- Muestra una previsualización verde si la pieza puede colocarse y roja si no puede, junto con el motivo de rechazo.
- Criterio de diseño: previsualización y acción real comparten evaluar_colocacion, evitando que el fantasma acepte una posición que luego la colocación rechaza.
- **Estado de evidencia:** el Registro Maestro indica que no se informó prueba exhaustiva de todas las piezas y superficies. Después, la prueba de Entrada 016 confirmó carga del módulo y acciones básicas del conjunto; eso no verifica todas las combinaciones de construcción.

### Entrada 012 — Audio procedural

- Módulo: audio_notas.gd.
- Datos: data/audio_notas.json.
- AudioStreamGenerator a 22050 Hz, pads por planeta, notas emitidas por el jugador, capas relacionadas con Ecos y capa de Estática.
- Los perfiles y escalas están definidos mediante datos separados de la lógica de presentación.
- **Estado:** la carga y funcionamiento básico aparecen en el registro de Entrada 016. El oído comparativo, la mezcla final por planeta y la calidad de la Estática deben considerarse pruebas aparte.

### Entrada 013 — Ecos 3D

- Módulo: ecos_3d.gd; datos: data/ecos.json.
- Se documentan ocho especies definidas y siete Ecos silvestres generados por planeta a partir de semillas reproducibles.
- Controles históricos: C para canto; teclas 1–7 para notas.
- Las criaturas tienen patrones, reaccionan al canto y pueden vincularse al repetir secuencias requeridas.
- Grupo con capacidad máxima de seis Ecos. H quedó reservado para criar Ecos vinculados con genes y mutación.
- Se nombran Sylvo, Luminar, Dunar y Cinder entre los Ecos catalogados/vinculados en la prueba de Entrada 016.
- **Estado:** interacción básica de canto/vínculo reportada. No equivale a ecología autónoma, reproducción genética completa ni evolución de especies.

### Entrada 014 — Industria e investigación

- Módulos: industria.gd y cuaderno.gd.
- Datos: data/recetas.json y data/tecnologia.json.
- Otorga puntos de investigación (RP) por descubrimientos de minerales, Ecos, materiales y piezas; incorpora recetas de fabricación, tecnologías con bonos aditivos y páginas científicas en el cuaderno.
- Recetas y tecnologías están separadas como datos para permitir ajustes de balance.
- **Estado:** el Registro Maestro reporta módulos cargados y hallazgos que otorgaron RP en Entrada 016. No debe confundirse con un árbol científico universal ya completado.

### Entrada 015 — Día/noche y supervivencia

- Módulo: ciclo_supervivencia.gd.
- Variables base: oxígeno, energía, salud, perfil atmosférico, estrés térmico, descanso y evaluación inicial del refugio.
- Z: dormir cuando existe refugio y es de noche. F3: activar/desactivar supervivencia durante pruebas.
- **Límite explícito:** abstracción jugable inicial; no es simulación fisiológica completa. El arranque en atmósferas tóxicas o sin oxígeno requería balance posterior.

### Entrada 016 — Materiales naturales, refugios por niveles y derrumbes experimentales

Módulos: recoleccion.gd, refugios.gd, derrumbes.gd, además de los módulos anteriores.

- Recolección de ramas, hojas, fibra, piedras y materiales obtenidos al excavar; el hacha de piedra permite acceder a troncos.
- Cuatro niveles de refugio: cobertizo de ramas, cabaña de troncos, casa de piedra/adobe y módulo sellado.
- Los niveles básicos emplean materiales naturales. La tecnología avanzada habilita protección térmica y sellado de oxígeno.
- Los perfiles geológicos contienen cohesión, peso, ángulo de reposo, aptitud para soportes y flujo granular.
- El sistema utiliza reglas de bloques acotadas para equipos modestos; no es simulación física de partículas real.
- Sonido por planeta con notas sintetizadas y tres modos de Estática: apagada, reducida y normal. N cambia el modo; M silencia.

#### Resultado de prueba del creador en Entrada 016 — 12/10/2026

El creador compartió ejecución en Godot 4.7.2, Windows, GL Compatibility y Radeon HD 4300/4500. Nueve módulos aparecieron cargados: audio_notas, industria, cuaderno, ciclo_supervivencia, ecos_3d, fantasma_construccion, recoleccion, refugios y derrumbes.

Perfiles del log:
- Oryos: océano/viento, 98.0 Hz, 58 BPM.
- Iriion: hielo/cristal, 110.0 Hz, 50 BPM.
- Velos: drone tóxico, 82.4 Hz, 72 BPM.
- Zarion: desierto seco, 87.3 Hz, 66 BPM.
- Oryeth: bosque luminoso, 104.8 Hz, 62 BPM.

La sesión registró 42 nodos naturales por planeta, hallazgos de Hematita, Cuarzo, Resonita y Azufre nativo; recolección de Tierra, Ramas, Hojas, Fibra vegetal y Piedra; puntos RP; escaneo y vínculo de varios Ecos. El margen de adaptación atmosférica reportado fue de 12 segundos. En Iriion, Velos y Zarion la atmósfera no se marcó como respirable. La línea O2 0.0% describía la composición atmosférica, no el oxígeno restante en la barra del jugador.

**Problema principal observado:** ciertos bloques parecían reaparecer en la cavidad o rellenarla de inmediato, especialmente suelo orgánico. También aparecía Bloque desconocido al examinar celdas vacías. Esto motivó Entrada 017.

**Límite:** Entrada 016 fue confirmada en pruebas básicas del creador, no certificada en rendimiento general, balance final, estabilidad de todas las piezas o todas las combinaciones.

## 3. Entradas 017–020: geología, variedad del terreno y replanificación

### Entrada 017 — Corrección del flujo de excavación

La revisión estática encontró que derrumbes.gd permitía fluir tanto materiales suelto: true como cualquier material con flujo > 0. Suelo orgánico y sedimentos cohesivos tenían valores pequeños pero podían desplazarse hacia el hueco y ocupar la celda recién minada. Además, examinar aire podía mostrar una geología engañosa.

Cambios preparados:
- Solo perfiles suelto: true participan en el movimiento granular.
- Máximo cinco movimientos por paso y dieciocho por evento de excavación.
- Mensaje de aviso al iniciar movimiento granular, diferenciando desplazamiento real de bloques de una supuesta duplicación.
- Menos mensajes repetidos de estabilidad al reconstruir malla.
- Examinar aire devuelve Cavidad excavada: no hay material sólido en esa celda.
- Guardado propio de Entrada 017 y migración por copia desde 016/015, sin sobrescribirlas.

**Estado de corte:** preparado y comprobado estáticamente; la fuente dice expresamente pendiente de prueba del creador en Godot 4.7.2. Los JSON parseados, el ZIP inspeccionado y el código revisado no son validación del motor.

### Entrada 018 — Representación no cúbica / prueba del terreno

En la hoja de ruta se propone experimentar con una región pequeña de un planeta, con representación suave o low-poly por chunks, manteniendo los datos de materiales editables y el guardado por regiones. Surface Nets o Marching Cubes aparecen como alternativas de investigación, no como tecnología ya adoptada.

Una actualización de Registro Maestro v1.6 dice que el creador comunicó cuatro comprobaciones positivas para la versión identificada como Entrada 018:
1. túnel corto en roca coherente con mayor estabilidad;
2. tramo largo sin soporte con riesgo/derrumbe;
3. arena/grava con flujo y relleno parcial de cavidad;
4. escáner F con balizas rotuladas que desaparecen al agotarse el depósito.

La señal auditiva del crujido previo quedó inconclusa: no se confirmó con claridad que se oyera. El creador planteó lag como posibilidad, pero no se midió ni demostró que fuera la causa.

**Límite:** el resultado positivo se refiere a cuatro comprobaciones concretas del prototipo; no prueba terreno no cúbico, geotecnia real, todos los suelos o rendimiento global. La representación suave seguía como experimento/objetivo separado.

### Entrada 019 — Conducta social, amenazas y señales

La hoja de ruta propone un organismo hostil con estados interpretables, motivaciones, distancia de detección, advertencias y reacción al contexto; posteriormente una variable de confianza y una vía difícil de tolerancia/alianza cuando la biología lo permita. La IA de minería/construcción autónoma queda para etapas posteriores, tras validar navegación, materiales y terreno.

El Registro Maestro incorpora un resultado de ejecución del 14/10/2026: se observan mensajes CRUJIDO, DERRUMBE PREVISTO con aviso de 1,45 segundos, daño recibido y derrumbes ejecutados. Esto confirma la activación de la lógica de aviso/programación en esa ejecución, **no** que el crujido se oyera, que toda la animación se viera bien o que hubiera FPS medidos.

### Entrada 020 — Demostración aislada de C.I.S.P.P.H. y auditoría modular

La planificación cambió: el primer bucle jugable se aplazó temporalmente mientras se protegía el recorrido 2D, se auditaban scripts y se preparaba una escena demostrativa aislada. El Registro Maestro menciona:

- res://scenes/demostraciones/cispph_control_parqueaderos.tscn
- res://scenes/demostraciones/cispph_control_parqueaderos.gd

La escena demo contenía doce puestos ficticios, entrada manual de placa, tipo de registro provisional, selección manual de puesto, registro de entrada, historial en sesión y salida. Datos en memoria únicamente; no DB, login, autorización empresarial, OCR/lectura automática, cámaras, tarifas, minutos de gracia, facturación ni dispositivos reales.

Los rótulos Residente (demo), Visitante (demo) y Personal (demo) eran ejemplos de interfaz, no reglas de cliente aprobadas. F5 seguía ejecutando res://scenes/principal.tscn; la escena demo se lanzaba aparte con F6.

La auditoría nombra como componentes del juego 2D scenes/principal.tscn, scenes/principal.gd, scenes/fondo_espacial.tscn, panel_planeta.tscn, nave_jugador.gd, planeta_procedural.gd, superficie_planeta.gd y eco_naciente.gd; y como laboratorios separados prueba_mundo_3d.tscn y prueba_mineria_3d.tscn. El anfitrión prueba_mineria_3d.gd tenía unas 2.367 líneas y prueba_mundo_3d.gd unas 772 en aquel corte. El propio registro advierte que tamaño no es razón para borrar: primero hay que trazar escenas, preload/load, señales y llamadas dinámicas.

**Frontera indispensable:** esto fue una escena demo experimental dentro del repositorio del videojuego para representar un flujo manual. No era ni sustituía el proyecto académico C.I.S.P.P.H. ni trasladaba al juego sus reglas reales.

## 4. Entrada 021 — Primera extracción del subsistema HUD

- Preparada el 14/10/2026 como copia independiente de Entrada 020.
- Se creó scenes/modulos/interfaz_hud.gd para construir paneles HUD secundarios y mostrar avisos.
- El script anfitrión mantiene wrappers compatibles aviso() y nuevo_panel_hud() para que industria.gd y ecos_3d.gd no requieran cambiar todas sus llamadas a la vez.
- interfaz_hud debía cargarse antes de industria y Ecos.
- Guardados/progreso propios de Entrada 021; la migración leía entradas anteriores mediante copia lógica y sin sobrescribirlas.
- Se mantuvo res://scenes/principal.tscn como escena de arranque, y la demo académica continuó separada.

El registro inicial marca preparación y revisión estática, pendiente de prueba en Godot. Una actualización posterior dice que el creador confirmó que Entrada 021 funcionó como se esperaba; una consola compartida muestra carga de interfaz_hud, módulos previos, transiciones por cinco planetas, vínculo de Ecos y activación de avisos de crujido/derrumbe.

**Límite de la confirmación:** el éxito reportado no certifica todas las rutas de HUD ni la percepción auditiva del crujido. Mantener separada la prueba de carga del módulo, el funcionamiento de cada panel y la escucha real.

## 5. Entrada 022 — Expedición «Protocolo de Umbral»

Preparada el 14/10/2026 como copia independiente de Entrada 021, inicialmente con revisión estática y pendiente de ejecución del creador.

Archivos:
- res://scenes/misiones/terminal_expediciones.tscn
- res://scenes/misiones/terminal_expediciones.gd
- res://data/misiones/puerta_umbral.json

La misión se abre como opción desde panel_planeta.gd; se pausa el espacio mientras se ejecuta y se vuelve al panel del mismo planeta al cerrar. project.godot no cambia de escena principal.

Tres casos guionizados:
- **UM-01:** residente ficticio con perfil, placa y autorización coincidentes; el protocolo didáctico permite autorizar después de revisar.
- **UM-02:** técnica con lectura de identidad no concluyente y placa distinta/habitual; el jugador consulta orden laboral y confirma vehículo temporal. Solo tras ambas verificaciones puede autorizar con observación; de lo contrario mantiene revisión.
- **UM-03:** entrega no preregistrada sin confirmación de unidad; preguntar motivo y contactar unidad; si no se confirma, dejar en revisión/espera, sin declarar al personaje culpable.

El resumen se guardaba separadamente en user://ecos_del_cosmos_misiones_entrada022.json. La interacción era datos JSON y diálogo guionizado; no era IA conectada, no leía rostro o placa real, no accedía a cámaras ni DB, y no fijaba reglas reales de parqueadero.

**Omisión reconocida:** la misión 022 no integraba la asignación de espacio físico/ficticio al autorizar. El flujo manual de la escena demo separada existía, pero no era parte de esta misión. El creador identificó la omisión y la Entrada 023 la reincorporó.

## 6. Entrada 023 — Recuperación de asignación de puesto en Protocolo de Umbral

Fecha de registro: 14/10/2026. Motivo: recuperar la selección de puesto que faltaba en la misión 022, sin eliminar ni reemplazar la escena demo independiente.

Cambios preparados:
- Seis puestos ficticios U-01 a U-06.
- Para autorizar, seleccionar un puesto libre; el sistema registra placa y puesto en la bitácora.
- Puestos ocupados se deshabilitan para evitar duplicados durante la sesión.
- Revisión/espera y no autorización no reservan puesto.
- Repetir la expedición reinicia las asignaciones temporales.
- Guardado separado: user://ecos_del_cosmos_misiones_entrada023.json.
- La escena manual independiente scenes/demostraciones/cispph_control_parqueaderos.tscn se conserva.

Pruebas planeadas incluían F5 principal, UM-01 con selección obligatoria de puesto, UM-02 tras dos verificaciones, UM-03 en espera, reset y mantenimiento de la escena demo. El paquete se inspeccionó estáticamente; una prueba completa en Godot no se declaró en ese bloque.

Una adición del mismo Registro Maestro registra que el creador comunicó: «funciona bien». Eso se clasifica como **confirmación manual general del creador para Entrada 023**, sin inventar capturas, consola ni resultado por cada caso individual.

**Límite:** la asignación es simulación temporal en una misión de ficción, no un servicio real de parqueaderos, DB, cámara, OCR, persistencia externa, ni la aplicación académica C.I.S.P.P.H.

## 7. Progresión narrativa de largo plazo registrada junto a estas entradas

El Registro Maestro formula esta progresión como propuesta de largo plazo, no como estado implementado:
1. Origen celular: movimiento, alimentación, detección de riesgos, energía e interacciones químicas.
2. Organismo/ecosistema: anatomía, biomas, especies y comunicación por señales.
3. Vida social: vínculos, familias, manadas y colonias según biología.
4. Cultura y tecnología: herramientas, refugios, agricultura, investigación y máquinas.
5. Era espacial: vehículos, estaciones, sistemas, exploración, ciencia y comercio.
6. Colonias/hábitats: energía, oxígeno, especies, suministros, permisos, visitantes y riesgos.
7. Misiones y editor de escenarios: relatos opcionales y, más adelante, creación de retos por el jugador.

Las misiones deben complementar la evolución, no reemplazar el comienzo biológico ni convertir todo el juego en una secuencia de misiones lineales. terminal_expediciones.gd era el comienzo de un sistema sencillo basado en datos, no un editor completo.

## 8. Referencias externas, licencias y C.I.S.P.P.H.

El Registro Maestro también estudió mecánicas genéricas de inspección y administración para una posible misión/hábitat. Entre los referentes citados:
- Godot Procedural Space Generation: https://github.com/thetornadotitan/godot-procedural-space-generation — la fuente histórica dice CC0, útil como referencia algorítmica de semillas; no significa que el juego o sus recursos se hayan integrado.
- Zylann/solar_system_demo: https://github.com/Zylann/solar_system_demo — demo de navegación/planetas/terreno vóxel con Voxel Tools; se señaló que la configuración descrita excedía el hardware objetivo.
- Zylann/godot_voxel licencia: https://github.com/Zylann/godot_voxel/blob/master/LICENSE.md — la bitácora registra revisión de MIT para el módulo, pero dependencias/activos siguen necesitando revisión.
- Human Please: https://github.com/lamnguyenkhoa/human-please — referencia de inspección documental en Godot; licencia no confirmada en el corte histórico.
- parking_management_system: https://github.com/risabhmishra/parking_management_system — referencia de clases/asignación/pruebas; licencia no localizada en el ZIP.
- Parking-2D: https://github.com/Salman-F/Parking-2D — registro señala MIT para código de proyecto y licencias independientes para assets.
- AI-Parking-Unity: https://github.com/VanIseghemThomas/AI-Parking-Unity — ejemplo Unity/ML-Agents, no base directa para Godot; licencia no clara en el material revisado.
- MinPapers: https://github.com/EndeyshentLabs/MinPapers — GPL-3.0 indicada en el registro.

Estos materiales se mencionan como investigación histórica, no como autorización para copiar activos/código. C.I.S.P.P.H. conserva su alcance, requisitos, documentos y aceptación académica propios. El uso de una idea genérica de inspección en una misión espacial es una adaptación de ficción y no importa las reglas del proyecto académico.

## 9. Relaciones y tareas de reconciliación

Relacionar esta reconstrucción con:
- 03_CRONOLOGIA_PROTOTIPOS_Y_ENTRADAS.md — Entradas 001–010, 016 y guardados históricos.
- 01_CONCEPTO_Y_SISTEMAS.md — sistema de vida, Ecos, Estática, construcción, ciencia y progresión.
- 02_BIOLOGIA_EVOLUCION_Y_CRITERIOS_CIENTIFICOS.md — autonomía, evolución, herencia y conducta.
- 05_DIRECCION_ARTISTICA_AUDIO_Y_ACCESIBILIDAD.md — perfiles sonoros, identidad planetaria, alertas y geometría no cúbica.
- Registro Maestro fuente v1.6, secciones 26–51 y anexos.
- PROGRESO.md y docs/PROGRESO.md — cortes posteriores; mantener los registros independientes mientras se compara su procedencia.

Pendiente: localizar ZIPs/manifiestos de entradas 011–023, cotejar hashes, revisar scripts/escenas, obtener pruebas visuales/auditivas si existen y contrastar la confirmación manual de Entrada 023 con artefactos originales. No crear commits, SHA, archivos fuente ni pruebas inexistentes.


## 9. Addendum de cobertura — detalles recuperados de los Anexos 03 y 04

El cotejo de los rangos originales 2724–2838 del Registro Maestro v1.6 detectó detalles que no estaban suficientemente explícitos en el resumen anterior. Se añaden aquí sin convertirlos en capacidades actuales ni reemplazar los rangos fuente.

### Entrada 011 — vista fantasma y evaluación de colocación

La previsualización y la acción de construcción debían compartir una misma evaluación. El fantasma verde/rojo no solo muestra si una pieza puede colocarse, sino también por qué se acepta o rechaza. La evaluación histórica consideraba apoyos, solapamientos, distancia al jugador y materiales disponibles. El reporte posterior del creador indicaba que el conjunto básico funcionaba, pero debía volver a probarse junto con los refugios nuevos.

### Entradas 012–013 — audio procedural y Ecos 3D

- El sintetizador histórico usa AudioStreamGenerator, escalas y capas generadas por código; el jugador puede emitir notas, los Ecos vinculados aportan capas y la Estática puede deformar la música.
- Entrada 016 amplía los perfiles para que cinco planetas tengan raíces, ritmos, escalas, timbres y ambientes diferenciados. N alterna la Estática apagada/reducida/normal; M silencia todo.
- Los Ecos 3D usan especies y patrones de notas definidos en datos. El jugador escucha el patrón de un Eco y trata de reproducirlo para vincularlo.
- Se mencionan grupos limitados, crianza y variación genética experimental. La vinculación básica fue reportada como funcional en la prueba de Entrada 015; crianza, persistencia y casos límite requieren verificación más amplia.

La existencia de AudioStreamGenerator no certifica calidad auditiva, mezcla por planeta ni reproducción en hardware real.

### Entradas 014–016 — industria, supervivencia y refugios

- **Industria/investigación:** puntos RP, recetas, tecnologías con requisitos/efectos, fabricación y cuaderno; recetas y tecnologías en JSON. Entrada 016 añade materiales naturales y botín geológico; el primer descubrimiento de un material puede aportar RP y se menciona un hacha de piedra para obtener troncos.
- **Día/noche/supervivencia:** variables simplificadas de oxígeno, energía y salud; dormir de noche en refugio y desactivar supervivencia para pruebas. Los refugios influyen gradualmente en descanso, regeneración y protección térmica; solo el nivel 4 sella oxígeno. Se añadió una gracia temporal al entrar en una atmósfera no respirable para permitir reacción durante la prueba.
- **Recolección:** nodos por semilla para ramas, troncos, fibras, hojas, piedras y arcilla; algunos rebrotan. Bloques excavados pueden dar tierra, piedra, arena, nieve, arcilla o grava según el perfil. Nodos y tiempos de recolección se serializan por planeta.
- **Refugios:** nivel 1 cobertizo de ramas/fibra; nivel 2 cabaña de troncos con hacha; nivel 3 piedra/adobe con investigación de mampostería; nivel 4 hábitat sellado con metales/vidrio/tecnología.
- **Suelos y derrumbes:** perfiles con cohesión, flujo, aceptación de soportes, peso y límite de luz. Materiales cohesivos pueden avisar y derrumbarse cuando la luz sin soporte excede el límite; grava, arena, ceniza, nieve y lodo pueden fluir y no aceptar soportes convencionales. El cálculo es una regla de bloques acotada, no geotecnia real; los soportes eran visuales y lógicos, sin colisión propia.

### Entrada 016 — alcance de prueba reportado

El Anexo 04 dice que el creador probó Entrada 016 en Godot 4.7.2 y vio cargar los módulos de audio, industria, cuaderno, supervivencia, Ecos, fantasma, recolección, refugios y derrumbes. Se exploraron cinco planetas con perfiles acústicos distintos, se detectaron vetas y se vincularon Ecos.

Esto valida únicamente el funcionamiento básico observado en aquella versión, no todos los escenarios, rendimiento universal, balance final ni la integración con el runtime actual. Debe mantenerse separado de las entregas posteriores.

### Entrada 017 — corrección del flujo granular

El problema descrito era que bloques cohesivos con un valor de flujo bajo podían desplazarse y rellenar el hueco recién excavado. La corrección preparada limitó el movimiento granular a perfiles con `suelto: true`, con máximo de cinco bloques por paso y dieciocho por evento de excavación; redujo logs redundantes y distinguió una cavidad vacía de material desconocido.

El Anexo 04 declara pendiente la prueba real de esa versión. La existencia de una corrección preparada no demuestra que se haya ejecutado o aceptado.

## 10. Ideas futuras que deben permanecer diferenciadas de la implementación

### Inteligencia social y aliados

Las criaturas hostiles podrían tolerar o aceptar al jugador cuando la especie y su experiencia lo permitan. Variables propuestas: confianza, miedo, curiosidad, estrés, hambre, territorialidad, memoria limitada, señales y respuesta contextual. La progresión de autonomía se describía desde fauna reactiva y grupos sociales hasta agentes recolectores/fabricantes, comunidades y civilizaciones. No se afirma conciencia real. Excavación/construcción por NPC debe respetar herramientas, estabilidad y propiedades del suelo; las entidades lejanas pueden usar simulación resumida.

### Lenguaje sonoro original

Timbre, ritmo, intervalos, duración, intensidad, distancia y contexto podrían comunicar alarma, curiosidad, dolor, amenaza, hambre, pertenencia o cooperación. Cada individuo podría tener firma acústica y cada especie reglas propias; postura, movimiento y bioluminiscencia complementarían el sonido. La idea requiere diversidad, escucha humana y accesibilidad visual, no solo un generador que emita notas.

### Geometría planetaria variable

No todos los mundos deben representarse con cubos. Se plantean perfiles voxel/cúbicos, facetados low-poly, suaves/orgánicos, cristalinos o 2.5D. La lógica de terreno (celdas, materiales, vetas, excavación y guardado) debe separarse de la representación. Surface Nets/Marching Cubes aparecen como investigación/prototipo futuro, no como tecnología adoptada ni implementada en aquel corte.

### Orden de trabajo histórico propuesto

1. Probar Entrada 017 y sus reglas de suelo suelto/cohesivo.
2. Investigar Entrada 018 como prueba independiente de terreno suave/facetado por chunks y rendimiento.
3. Preparar Entrada 019 con un organismo hostil de comportamiento legible y sistema pequeño de confianza/amenaza.
4. Ampliar autonomía y lenguaje sonoro cuando movimiento, recursos, herramientas, construcción y suelo sean suficientemente estables.

Este orden es histórico y no sustituye la hoja de ruta ORIGIN vigente ni la puerta de aceptación 010A.


## 11. Transcripción literal de los Anexos 03 y 04

### Anexo 03 — Bloque de concepto y bitácora, Entradas 011–016

```text
ANEXO 03. BLOQUE DE CONCEPTO Y BITÁCORA — ENTRADAS 011–016
Archivo fuente: Ecos_del_Cosmos_Bloque_Concepto_011_016.md
SHA-256 de la fuente local al consolidar: 0f6a74ecca915994922fbb1adb0361532f84ca3486eb0ef05bcce963ad842a57
---------------------------------------------------------------------

# Bloque de concepto y bitácora — Entradas 011–016

Este texto complementa el documento maestro. Distingue entre los componentes informados como probados por el creador, las implementaciones recientes que faltan probar y las ideas que siguen siendo propuestas.

## Entrada 011 — Vista fantasma de construcción

Se añadieron una vista previa de construcción y una evaluación de colocación compartida entre la previsualización y la acción real. El fantasma se muestra verde o rojo y comunica por qué una ubicación es válida o se rechaza. La evaluación considera apoyos, solapamientos, distancia al jugador y materiales disponibles.

**Estado:** incluido en el lote 011–015. El creador informó posteriormente que el conjunto básico de la Entrada 015 funciona, pero debe volver a probarse en combinación con los nuevos refugios.

## Entrada 012 — Audio procedural

El sintetizador usa `AudioStreamGenerator`, escalas de notas y capas generadas por código en lugar de depender de archivos grandes. El jugador puede emitir notas; los Ecos vinculados aportan capas musicales y la Estática puede deformar la música.

En Entrada 016 se amplían los perfiles sonoros para que los cinco planetas tengan raíces, ritmos, escalas, timbres y ambientes diferenciados. N permite apagar, reducir o normalizar el audio de la Estática; M silencia todo.

**Estado:** la creación procedural existía antes; el nuevo carácter sonoro por planeta y los cambios en el nivel de Estática necesitan prueba auditiva.

## Entrada 013 — Ecos en el mundo 3D

Los Ecos poseen especies y patrones de notas definidos por datos. El jugador activa canto, escucha el patrón emitido por un Eco e intenta reproducirlo para vincularlo. Se incluyen grupos limitados, crianza y variación genética experimental.

**Estado:** según el reporte del creador, la vinculación y la respuesta musical funcionan en la prueba básica de Entrada 015. Crianza, persistencia y casos límite requieren una verificación más amplia.

## Entrada 014 — Industria e investigación

Se añadieron puntos de investigación (RP), recetas, tecnologías con requisitos y efectos, fabricación y un cuaderno. Los datos de recetas y tecnologías están en JSON para separar reglas de presentación.

Entrada 016 amplía el inventario con materiales naturales y botín geológico; descubrir por primera vez un material puede aportar RP. Se incorpora un hacha de piedra que permite obtener troncos y no requiere tecnología avanzada.

**Estado:** la progresión básica fue probada por el creador; el flujo completo de obtención, fabricación y refugios necesita pruebas nuevas.

## Entrada 015 — Día, noche y supervivencia

Se añadió un ciclo de iluminación/horario y variables simplificadas de oxígeno, energía y salud. Los controles incluyen dormir por la noche en un refugio y desactivar la supervivencia en pruebas.

Entrada 016 hace que los refugios influyan de forma gradual en descanso, regeneración y protección térmica; solamente el hábitat de nivel 4 sella oxígeno. Se añade una gracia inicial temporal al entrar a una atmósfera no respirable para que el jugador tenga oportunidad de reaccionar durante la prueba.

**Estado:** el creador reportó que las funciones básicas del lote 011–015 funcionaban. El balance de oxígeno inicial, especialmente en atmósferas hostiles, sigue necesitando ajuste.

## Entrada 016 — Materiales naturales, refugios y geología inestable

### A. Identidad sonora planetaria

Perfiles JSON definen ambiente, onda, acorde, raíz, escala y tempo para Oryos, Iriion, Velos, Zarion y Oryeth. El audio de Estática tiene tres modos y está reducido por defecto.

### B. Recolección y botín

Nodos generados por semilla proporcionan ramas, troncos, fibras, hojas, piedras y arcilla. Algunos rebrotan tras un intervalo. Los bloques del terreno pueden dar tierra, piedra, arena, nieve, arcilla o grava según el tipo. Los nodos y sus tiempos de recolección se serializan por planeta.

### C. Refugios progresivos

- Nivel 1: cobertizo de ramas y fibra; descanso y protección modestos.
- Nivel 2: cabaña de troncos; requiere hacha de piedra.
- Nivel 3: casa de piedra/adobe; requiere investigar Mampostería.
- Nivel 4: hábitat sellado con metales/vidrio y tecnología; puede reponer oxígeno en atmósfera hostil.

Las recetas y propiedades se definen en `data/refugios.json`; las estructuras visuales actuales son prefabs geométricos simples con colisiones básicas.

### D. Suelos sueltos y derrumbes

Se definieron propiedades relativas de cohesión, flujo, aceptación de soportes, peso y límite de luz del techo. Los túneles en material cohesivo pueden dar avisos de crujido y derrumbar bloques si la luz sin soporte supera el límite. Grava, arena, ceniza, nieve y lodo pueden fluir y no aceptan soportes convencionales. La grava superficial aparece en parches de regiones arenosas. Hay perfiles de suelos ficticios definidos para futura ampliación, aún no generados en el mapa actual.

El sistema de derrumbe está limitado por paso para mantener el coste acotado. No es física geotécnica real; los soportes aún son visuales y afectan la lógica, pero no tienen colisión propia.

**Estado global de Entrada 016:** implementación en código y revisión estática; pendiente de ejecución en Godot 4.7.2 y validación del creador. El ZIP debe probarse con F6 en `res://scenes/prueba_mineria_3d.tscn`; F5 conserva la escena principal 2D.

## Dirección artística y técnica que no debe perderse

La identidad debe ser propia, nostálgica y extraña, pero también creíble en los materiales, formas y consecuencias. El objetivo es combinar pixel art y lenguaje visual retro con volúmenes 2.5D/3D, surrealismo, espacios liminales, Dreamcore/Weirdcore, tonos cute/uncanny y detalles ambientales reactivos. El terreno actual sigue siendo vóxel como representación interna provisional. Una malla más suave por chunks está propuesta para una entrada futura, no está implementada.

El equipo objetivo es modesto; por eso el trabajo debe mantenerse modular, con archivos de datos para reglas, límites a las entidades procesadas por cuadro, guardados por entrada y mediciones de FPS/RAM reales. Los objetivos de 2 GB de RAM y menos de 500 MB de instalación son metas de diseño, no garantías sin pruebas.


---------------------------------------------------------------------
```

### Anexo 04 — Bloque de concepto, Entradas 016–017 y nuevas ideas

```text
ANEXO 04. BLOQUE DE CONCEPTO — ENTRADAS 016–017 Y NUEVAS IDEAS
Archivo fuente: Ecos_del_Cosmos_Bloque_Concepto_016_017.md
SHA-256 de la fuente local al consolidar: b98802bf6fadf00b7fae1eb274bbdacf5f616db0ec52f989581b6bbddc5758de
---------------------------------------------------------------------

# BLOQUE DE CONCEPTO — Entradas 016–017 y nuevas ideas

## Estado confirmado de Entrada 016
El creador probó la versión Entrada 016 en Godot 4.7.2. El registro mostró carga de los módulos de audio procedural, industria, cuaderno, supervivencia, Ecos, vista fantasma, recolección, refugios y derrumbes. Se exploraron cinco planetas con parámetros acústicos distintos, se detectaron vetas y se vincularon Ecos. Esto valida el funcionamiento básico observado, no todos los escenarios ni el rendimiento universal.

## Corrección central de Entrada 017
En Entrada 016, los bloques no sueltos con un valor `flujo` bajo podían descender y rellenar el agujero recién excavado. Entrada 017 restringe el flujo granular a materiales que tienen `suelto: true` en `data/suelos.json`, limita el movimiento a cinco bloques por paso y dieciocho por excavación, reduce logs redundantes de estabilidad y muestra una respuesta especial al examinar una celda vacía. Pendiente de prueba real.

## Inteligencia social y aliados
Las criaturas hostiles podrán llegar a tolerar o aceptar al jugador cuando su especie y experiencia lo permitan. Las relaciones usarán confianza, miedo, curiosidad, estrés, hambre, territorialidad, memoria limitada de sucesos, señales biológicas y respuestas al contexto. No se promete conciencia real; se diseñará una conducta autónoma coherente, observable y limitada por el presupuesto de CPU/RAM.

La autonomía debe crecer por niveles: fauna reactiva; grupos sociales; agentes que recolectan/transportan/fabrican; comunidades que planifican; civilizaciones avanzadas. Los NPC capaces de excavar o construir deben seleccionar herramientas apropiadas y respetar la estabilidad y las propiedades del suelo. Las entidades lejanas usarán simulaciones resumidas.

## Lenguaje sonoro original
El sonido será lenguaje ecológico y social, no solo una selección de emotes. Timbre, ritmo, intervalos, duración, intensidad, distancia y contexto transmitirán señales de alarma, curiosidad, dolor, amenaza, hambre, pertenencia o cooperación. Cada individuo podrá tener una firma acústica; cada especie, reglas propias. El jugador observará, registrará, imitará o responderá a patrones y tendrá que interpretar la respuesta. Sonidos mal elegidos pueden asustar o atraer peligro. Postura, movimiento y bioluminiscencia complementarán el audio. Se mantendrán controles de volumen y señales visuales accesibles.

## Geometría planetaria variable
No todos los mundos deben tener cubos. Algunos pueden ser voxel/cúbicos; otros, facetados low-poly, de superficies suaves u orgánicas, cristalinas o 2.5D. La lógica del terreno (celdas, materiales, vetas, excavación, guardado) debe separarse del renderizado; cada perfil de planeta podrá elegir la representación. El terreno suave mediante chunks y Surface Nets/Marching Cubes es un prototipo futuro, sujeto a medición en el equipo objetivo.

## Identidad visual
Nostalgia retro, pixel art, cute, neón, bioluminiscencia, liminal, Dreamcore/Weirdcore, onirismo, realismo mágico, surrealismo y horror ambiental. El estilo puede cambiar por planeta sin perder la marca visual original. Las sensaciones buscadas no justifican copiar melodías, criaturas, iconos, interfaces o secuencias de obras ajenas.

## Orden de trabajo
1. Probar Entrada 017: excavación cohesiva permanece abierta; terreno marcado suelto se desplaza de forma limitada; los logs y guardados son coherentes.
2. Entrada 018: prototipo independiente de terreno suave/facetado por chunks y evaluación de rendimiento.
3. Entrada 019: primer organismo hostil con comportamiento legible y un sistema pequeño de confianza/amenaza. Más adelante se integra el lenguaje sonoro.
4. Expandir la autonomía de NPC solo cuando los recursos, movimiento, herramientas, construcción y evaluación de suelo sean suficientemente estables.


---------------------------------------------------------------------
```
