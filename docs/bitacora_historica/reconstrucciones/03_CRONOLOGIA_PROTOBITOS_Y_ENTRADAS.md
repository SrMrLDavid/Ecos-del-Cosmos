# Reconstrucción histórica de prototipos, entradas y pruebas — Ecos del Cosmos

**Naturaleza:** reconstrucción de registros técnicos a partir de la bitácora y de nombres de archivos mencionados. No equivale a restaurar ZIP ni scripts faltantes.  
**Fuentes existentes:** Documento Maestro 1.0, Registro Maestro 001–023 v1.6, PROGRESO.md y docs/PROGRESO.md.

## 1. Convenciones de estado

- **Probado por el usuario:** la bitácora afirma ejecución y describe resultado o consola.
- **Preparado / pendiente de prueba:** se preparó código, proyecto o ZIP, pero falta confirmación de ejecución del corte específico.
- **Prototipo aislado:** escena de experimento separada del proyecto principal o de otra etapa.
- **Propuesta:** diseño futuro, no implementación.
- **Integrado:** requiere commit y consumidor actual verificable.
- **Aceptado por PO:** requiere aprobación explícita.

Un éxito de una entrada no valida versiones posteriores. Un log no certifica el paquete completo ni prueba visual, auditiva o de dispositivo más allá de los pasos descritos.

## 2. Contexto técnico temprano

Documento Maestro 1.0 señala prototipos en Godot 4.7.2, Windows y renderizador Compatibility. Los registros de consola muestran OpenGL ES 3.0 / ANGLE, AMD Radeon HD 4300/4500 y D3D11. El equipo se utilizó como referencia real de compatibilidad; no representa certificación de rendimiento para todas las computadoras objetivo.

La visión temprana apuntaba a 2D top-down, recursos ligeros, carga por chunks y referencia de 2 GB RAM; posteriormente se crearon pruebas 3D aisladas. No tratar estos cortes como una única arquitectura estable: documentan una transición y experimentos diferentes.

## 3. Entradas 001–010 del Documento Maestro 1.0

### Entrada 001 — universo y cinemática
La bitácora inicial registra universo procedural y cinemática de inicio como hito temprano. El alcance exacto del paquete debe cotejarse con Registro Maestro 1.6 y el repositorio; esta entrada no debe renumerarse para hacerla coincidir con ORIGIN 001.

### Entradas 002–004 — sistemas tempranos
El Documento Maestro histórico organiza estos hitos antes del sistema de guardado 2D y el prototipo planetario 3D. Sus títulos y alcance deben cotejarse con el Registro 001–023 v1.6; no se completan por inferencia.

### Entrada 005 — memoria persistente del juego 2D
Extiende guardado JSON con estado por semilla de planeta y fragmentos resonantes. Registra descubrimientos del Resonador, observaciones de Eco, posición del explorador, energía, oxígeno, temperatura, Estática, recursos y elementos retirados; autoguardado periódico y al recoger recursos/registrar hallazgos/salir de superficie; compatibilidad básica con guardados antiguos.

Límites expresos: no guardaba posición de nave en espacio, no era nube ni multijugador. El registro afirma que la base 2D funcionaba y tenía campo estelar, nave/cámara, cinco planetas procedurales, acceso a superficie, resonadores, Ecos y cuaderno científico. Un log reportó cinco resonadores analizados, cinco observaciones de Eco, tres visitas de superficie y 37 fragmentos al cargar; al volver a Oryos se restauraron siete fragmentos. Es dato de prueba histórica, no garantía de cortes futuros.

### Entrada 006 — prototipo planetario 3D aislado
Escena 3D separada para probar terreno procedural, agua, vegetación instanciada, movimiento, cámaras y escaneo de depósitos. El usuario confirmó caminar e interactuar tras corregir colisiones. No era el universo 3D completo.

Correcciones mencionadas: movimiento bloqueado, transparencia/caras, spawn al cambiar planeta, materiales de doble cara, colisión de superficie, ajustes CharacterBody3D, spawn seguro, recuperación ante caída, reinicio de velocidad/interpolación y agua opaca.

Semillas y gravedades del log:
- Oryos: 731; gravedad 9.2.
- Iriion: 2048; gravedad 7.4.
- Velos: 1883; gravedad 11.4.
- Zarion: 4201; gravedad 10.7.

Depósitos examinados: Ferrita solar asociada a hematita (Fe2O3), Resonita vitrificada (material ficticio, fórmula desconocida) y Yeso salino asociado a yeso (CaSO4·2H2O). No excavaba bloques y no estaba conectado al guardado principal.

### Entrada 007 — excavación voxel 3D
La escena experimental fue res://scenes/prueba_mineria_3d.tscn. Incluía capas de cubierta biológica, suelo orgánico, sedimentos, roca común, roca profunda/geotérmica, cavidades y magma visual para mundos calientes.

Permitía extraer bloques, reconstruir malla/colisión, exponer vetas, examinar materiales y escanear marcadores aproximados. El estado temporal se mantenía en memoria por semilla; todavía no había guardado en disco.

Se registra un parser error en generar_geologia() por indentación incorrecta del else (línea 493 en una copia), corregido en el script completo; el usuario confirmó que podía caminar e interactuar y que extrajo doce bloques. Un fallo visual de caras/transparencia fue tratado con material opaco y doble cara.

### Entrada 008 — persistencia de excavación
Añadió guardado local user://ecos_del_cosmos_excavacion.json; conserva matrices modificadas por semilla, depósitos revelados, inventario y contador acumulado. Autoguardaba al minar, revelar, cambiar planeta y salir; tenía versión de formato y protección básica ante archivo ilegible/desconocido.

El usuario confirmó que los bloques se veían correctamente y que pruebas de persistencia y acciones salieron bien. Controles registrados: WASD, ratón, clic izquierdo extraer, E examinar, F escáner, V cámara, P planeta. No nube ni multijugador.

El log reporta Oryos 731 / gravedad 9.2, luego Iriion 2048 / 7.4 y Velos 1883 / 11.4. En una prueba el acumulado llegó a 55 bloques extraídos. Resonita de ceniza mantiene fórmula desconocida; no convertir material ficticio en compuesto real.

### Entrada 009 — estabilidad experimental y soportes
La heurística detectaba tramos horizontales de cuatro o más celdas bajo techo, mostraba indicador y permitía colocar marco visual con R. Soportes gratuitos en pruebas, guardados por planeta; no tenían colisión física ni provocaban derrumbes. El usuario confirmó la prueba del aviso, la colocación y la actualización de estimación.

Log histórico: un planeta con estado, 275 bloques extraídos acumulados; Oryos 731, gravedad 9.2. Se observaron tramos máximos 6–8, conteos de techo sin soporte y reducción de estimación local al colocar soportes. La bitácora advierte que algunos contadores de soportes varían y deben verificarse en el código antes de asumir un total acumulado exacto.

Interpretación: heurística local experimental, no cálculo real de resistencia estructural.

### Entrada 010 — construcción modular 3D
Se preparó Ecos_del_Cosmos_Entrada_010_Construccion_Modular.zip y un script de construcción; el registro dice pendiente de prueba de usuario. Heredaba terreno editable, guardado, geología, inventario, escáner, estabilidad y soportes de Entrada 009.

Modo B y cinco piezas: cimiento (1), columna (2), viga (3), panel de pared (4), panel de techo (5); Q cambia orientación de viga. Clic izquierdo coloca; clic derecho desmonta y devuelve parcialmente material. Usa StaticBody3D, BoxShape3D, BoxMesh, colisiones y raycast; reglas preliminares de soporte.

Guardado por planeta con archivo separado y migración por copia del estado anterior sin sobrescribirlo. Costes usaban recursos geológicos provisionales; no había madera real, refinado ni cadenas completas. Pendientes: ghost preview, mejor snap, resistencia estructural real, cargas complejas y derrumbes. No afirmar que Entrada 010 funcionó sin prueba.

## 4. Entrada 016 y evolución posterior

La continuidad histórica asocia a Entrada 016 estos módulos:
- guardados user://ecos_del_cosmos_excavacion_entrada016.json y user://ecos_del_cosmos_progreso_entrada016.json;
- audio a 22050 Hz;
- audio_notas;
- industria con 9 recetas y 11 tecnologías;
- cuaderno;
- ciclo_supervivencia;
- ecos_3d con 8 especies;
- fantasma_construccion;
- recolección con 6 definiciones y 42 nodos en Oryos, semilla 731;
- refugios con 4 niveles;
- derrumbes con máximo 5 movimientos por ciclo.

Oryos: gravedad 9.2, día 330 segundos, O2 20 %, resonancia 5-1-5-3 y Sylvo Oxigenador. Son valores de un corte histórico; no configuración universal ni estado actual sin verificación.

## 5. Guardados y preservación

Nombres de guardado recogidos en Documento Maestro:
- user://ecos_del_cosmos_save.json — juego 2D;
- user://ecos_del_cosmos_excavacion.json — excavación persistente de Entrada 008;
- user://ecos_del_cosmos_excavacion_entrada009.json — Entrada 009;
- los dos archivos diferenciados de Entrada 016 indicados arriba.

La guía indica no borrar partidas de usuario para «arreglar» pruebas sin copia previa y no sobrescribir paquetes anteriores al probar entradas nuevas. Los nombres deben verificarse antes de migrar datos.

## 6. Archivos ZIP y evidencias nombradas

El texto histórico menciona:
- Ecos_del_Cosmos_Entrada_005_Persistencia.zip
- Ecos_del_Cosmos_Entrada_006_Corregida_Colisiones.zip
- Ecos_del_Cosmos_Entrada_007_Excavacion_3D_Corregida.zip
- Ecos_del_Cosmos_Entrada_007_Excavacion_3D_Correccion_Visual.zip
- Ecos_del_Cosmos_Entrada_008_Persistencia_Excavacion.zip
- Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip
- Ecos_del_Cosmos_Entrada_010_Construccion_Modular.zip
- Ecos_del_Cosmos_prueba_mineria_3d_Entrada_010_Construccion.gd
- ecos-del-cosmos-editable.zip e index.html del prototipo de navegador.

Otros nombres históricos están catalogados en RECUPERACION_Y_GRAFO_DOCUMENTAL.md y la fuente primaria. **Que un archivo sea citado no significa que el binario esté actualmente en GitHub.** La recuperación debe verificar existencia, hash, versión y contenido; si el archivo no aparece, se conserva el nombre y se reconstruye lo que el texto permita, con etiqueta de derivado.

## 7. Semillas y configuración planetaria

- Oryos 731.
- Iriion 2048.
- Velos aparece con 1883 en primeras pruebas y 3107 en otra parte del historial; conservar ambos cortes y resolver mediante referencias del código/ZIP, no eliminar uno.
- Zarion 4201.
- Oryeth 5932 en inventario posterior.
- Campo estelar histórico: 2000 × 1400, 350 estrellas, semilla 12345.

Semillas son identificadores de pruebas, no datos cosmológicos universales.

## 8. Numeración posterior

Entradas históricas, EON, GENESIS y ORIGIN tienen linajes de numeración diferentes. Una Entrada 010 antigua no es automáticamente ORIGIN 001 010A.6; una coincidencia numérica no autoriza renumerar ni sustituir. Conservar título, fecha, paquete, rama, SHA y contexto original.

## 9. Pruebas que deben recuperarse o repetirse

1. Comparar cada ZIP contra registros y manifiestos; no sumar conteos de formatos distintos.
2. Confirmar si los paquetes antiguos existen en archivo/GENESIS/entregas u otra ubicación.
3. Recuperar scripts completos, escenas y datos; el fragmento o nombre no basta para reconstruir lógica exacta.
4. Ejecutar versiones recuperadas en Godot 4.7.2 y distinguir prueba estática, CI, ejecución, prueba manual y aceptación.
5. Vincular cada resultado a fecha, semilla, hardware, versión, pasos y evidencia.
