# Matriz histórica de evidencias, pruebas y aceptación

**Propósito:** centralizar los resultados de prueba mencionados en la bitácora y los registros maestros, diferenciando revisión estática, CI, importación, paquete, ejecución manual, revisión visual/auditiva, dispositivo y aceptación del PO.  
**Regla:** toda evidencia debe asociarse al archivo/versión/commit/seed exactos. Una prueba no se extiende a escenarios que no observó.

## 1. Puertas de verificación — no son equivalentes

| Puerta | Qué demuestra | Qué no demuestra |
|---|---|---|
| Revisión documental/estática | Consistencia aparente de archivos, JSON, rutas, scripts o paquetes | Que Godot importe, ejecute o dibuje correctamente |
| Parseo / validación de datos | Que el JSON o esquema puede leerse con la herramienta utilizada | Que el juego lo consuma o que la mecánica funcione |
| CI | Que los pasos automatizados pasaron sobre un SHA y entorno concretos | Prueba física, escucha real, calidad visual, estabilidad en todos los dispositivos o aceptación PO |
| Importación en Godot | Que el proyecto/recursos importan con la versión/renderer probados | Que el flujo jugable completo funcione |
| Paquete ZIP/build | Que el artefacto fue construido o exportado | Que todas las rutas funcionen al jugar ni que corresponda a otro SHA |
| Ejecución manual | Que la ruta observada funcionó en esa sesión | Que las rutas no observadas, seeds, dispositivos o combinaciones funcionen |
| Prueba visual | Que una escena/animación/efecto se observó visualmente | Que se vea bien en todos los tamaños, cámaras, FPS o dispositivos |
| Prueba auditiva | Que el sonido fue percibido y evaluado en la salida usada | Que la mezcla sea correcta para todos los dispositivos o perfiles |
| Prueba de dispositivo | Que el flujo probado funcionó en el hardware/entrada/renderer concretos | Que funciona en todo el rango de hardware objetivo |
| Aceptación del PO | Que el usuario acepta el entregable según criterios explícitos | No sustituye los registros técnicos ni demuestra otras rutas no evaluadas |

## 2. Evidencias de entradas históricas

| Entrada / sistema | Evidencia reportada | Resultado limitado | Pendiente / límite |
|---|---|---|---|
| Entradas 001–004 | Recorrido 2D, nave, planetas, superficie, Resonador Primario, Eco Naciente y cuaderno en etapas sucesivas | Prototipo 2D y descubrimiento documentados por etapas | Las primeras versiones tenían persistencia solo de sesión y no implementaban reproducción, genética o necesidades del Eco |
| Entrada 011 | Módulo `fantasma_construccion.gd` descrito; uso de función de evaluación compartida | Previsualización verde/roja y validación de colocación como diseño | No hay prueba exhaustiva de todas las piezas/superficies |
| Entrada 012 | Audio procedural mediante AudioStreamGenerator a 22050 Hz; perfiles por planeta | Carga/funcionamiento básico reportado en Entrada 016 | La mezcla/sonido final requiere escucha real; audio no se valida por el nombre del módulo |
| Entrada 013 | Ocho especies definidas, Ecos silvestres generados por seed, canto/vínculo | Interacción básica reportada en Entrada 016 | No demuestra ecología autónoma, genética completa ni reproducción funcional |
| Entrada 014 | 9 recetas, 11 tecnologías, RP y cuaderno | Carga de módulos y descubrimientos reportados | No prueba árbol científico universal ni balance final |
| Entrada 015 | Ciclo de día/noche y variables oxígeno/energía/salud/estrés | Abstracción jugable inicial | No es fisiología completa; condiciones atmosféricas requieren balance |
| Entrada 016 | Ejecución del creador en Godot 4.7.2, Windows, GL Compatibility, Radeon HD 4300/4500; nueve módulos cargados; 42 nodos naturales por planeta; hallazgos, recolección, RP, escaneo/vínculo de Ecos | Prueba básica manual del creador para la sesión descrita | No certifica rendimiento global, todas las combinaciones, balance, audio final ni estabilidad general; se reportó relleno de cavidad por bloques |
| Entrada 017 | Revisión estática de regla granular, mensajes y examinación de aire; ZIP/JSON revisado | Cambios preparados y parseo/revisión estática | La fuente marca pendiente la prueba del creador en Godot 4.7.2 |
| Entrada 018 | Cuatro comprobaciones positivas reportadas por el creador: túnel corto, tramo largo con derrumbe, arena/grava con flujo parcial y escáner con balizas que desaparecen al agotarse depósito | Resultado positivo en esas cuatro rutas del prototipo | No valida geometría no cúbica, todos los suelos, geotecnia real ni FPS; audio de crujido quedó inconcluso |
| Entrada 019 | Mensajes de CRUJIDO y DERRUMBE PREVISTO, aviso 1,45 s, daño y derrumbe ejecutados | Lógica de aviso/programación activada en esa ejecución | No confirma percepción audible, animación completa ni medición de FPS |
| Entrada 020 | Escena de demostración aislada de control de acceso con doce puestos ficticios, entrada manual, salida e historial de sesión | Prototipo/escena demo independiente | No era un sistema empresarial, no DB, cámara, OCR, autenticación real ni el proyecto académico C.I.S.P.P.H. |
| Entrada 021 | Extracción del HUD; el creador confirmó que funcionó como esperaba y una consola mostró módulos/transiciones/avisos | Funcionamiento reportado en las rutas observadas | No certifica todos los paneles ni que el crujido se oyera claramente |
| Entrada 022 | Misión Protocolo de Umbral, tres casos UM-01/02/03 guionizados, JSON y diálogo | Revisión inicial de archivos y flujo diseñado | En el bloque inicial no se declaró ejecución completa; no IA conectada ni dispositivos/cámaras/DB reales |
| Entrada 023 | Selección obligatoria de puesto U-01–U-06; registro dice que el creador comunicó «funciona bien» | Confirmación manual general del creador | No inventar capturas, consola ni resultados por cada caso; asignación temporal, no persistencia/servicio real |

## 3. Evidencias de biología y microbios

### Primera división celular / autonomía de hijas
La bitácora registra una prueba manual en la que las dos hijas permanecían pegadas al jugador y carecían de autonomía. El resultado invalida la suposición de que el sistema ya tuviera población autónoma. Mantener como requisito abierto: separación física, steering, conducta/needs, existencia persistente y pruebas de varias semillas.

### Deriva microbiana / PR #31
La historia técnica registra una comparación de deriva en la que una prueba a 60 Hz y una a 20 Hz detectaban distinto el pulso y la deriva local. La cifra conservada en el informe es 0.000 frente a 0.075 µm/10 s para los dos casos comparados. Debe asociarse al SHA/test del informe y a las condiciones descritas; no universalizar como rendimiento o exactitud científica del motor.

### Ciencia CC-01–CC-55
La existencia del documento base, matriz y revisiones queda preservada en `fuentes_cientificas/`. R1/R2/R3 describen revisión documental; no prueban automáticamente cada afirmación ni que una mecánica basada en ella esté implementada.

## 4. Evidencias cósmicas, colisiones y cinemática

- En la historia se registran casos de sobrevuelo/rozamiento en lugar de impacto real.
- Otra ejecución con seed 741 reportó contacto/fragmentación. Ese caso no demuestra que el modelo universal de gravedad/colisión sea correcto.
- Las auditorías de diciembre detectan brechas de destrucción, probabilidad de eventos y morfología. Las copias se encuentran en `fuentes_auditorias/`.
- La prueba de colisión debe registrar seed, masa, posición/velocidad, geometría, umbral de contacto, resultado, fragmentos, reacreción, captura visual y dispositivo.
- La cinemática de origen debe verificar contacto geométrico y trayectoria, no solo que dos cuerpos pasen cerca.
- Diferenciar impacto, roce, sobrevuelo, captura orbital, disrupción, fragmentación y reacreción; no narrarlos como el mismo evento.

## 5. Audio, visuales y dispositivos

- Entrada 016 registró perfiles sonoros por planeta y cambios de modo Estática; requiere escucha comparativa.
- Entrada 018 dejó inconclusa la audición del crujido; el lag fue una hipótesis, no una causa probada.
- 010A.6.1 y 010A.6.2 incluyen gates específicos de audio/renderizado/paquete; cada resultado debe enlazarse al SHA exacto del paquete.
- El informe de CI #61/run `50567852903` aparece en el historial como resultado favorable de pruebas automatizadas de audio/importación/cinemática/dispositivo/UI. Es una afirmación histórica que debe volver a comprobarse en GitHub y asociarse a su commit/run antes de tratarla como estado actual.
- Las capturas, la ejecución en PC de baja gama, mandos/táctil y otras resoluciones son pruebas separadas; la emulación de entrada no sustituye el dispositivo real.

## 6. Registro mínimo de una prueba futura

Cada prueba debe registrar:
1. ID de prueba, fecha, responsable y objetivo.
2. Rama, commit SHA, versión Godot, renderer, sistema operativo y hardware.
3. Seed, escena, datos de partida y precondiciones.
4. Pasos ejecutados y rutas realmente observadas.
5. Resultado esperado / resultado real / desviaciones.
6. Evidencia: log, captura, vídeo, audio, ZIP, checksum y/o reporte CI.
7. Qué no se probó.
8. Estado separado: estática, CI, importación, paquete, manual, visual, auditiva, dispositivo.
9. Aceptación PO y fecha, si existe.
10. Relación con el sistema/Entrada/ORIGIN/PR/I-xxx/CC-xx afectado.

## 7. Criterio de aceptación de una entrega

Una entrega solo pasa a aceptada cuando:
- el PO confirma explícitamente los criterios acordados;
- el artefacto aceptado está identificado por SHA;
- las pruebas ejecutadas corresponden a ese mismo SHA;
- las limitaciones restantes están declaradas;
- se verifica la experiencia en los dispositivos/entradas acordados.

**Estado:** matriz documental creada desde evidencias históricas. No es una certificación de runtime. Requiere cotejar logs, capturas, paquetes y CI originales en cada caso.
