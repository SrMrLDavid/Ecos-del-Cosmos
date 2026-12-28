<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/Registro_de_Desarrollo_001.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: d6f53a775939ab08305b0ce555dcd553fdbf06c6. Copia preservada sin cambiar su estado de autoridad. -->

# Ecos del Cosmos — Registro de Desarrollo 001

**Fecha:** 11 de octubre de 2026  
**Estado:** Prototipo técnico inicial / prueba de concepto  
**Motor:** Godot 4.7.2 · Compatibility · Windows  
**Registro:** La primera célula

> Este documento registra lo construido hasta hoy. No sustituye ni modifica el documento de concepto original.

## 1. Propósito

Mantener una memoria clara del desarrollo real de *Ecos del Cosmos*, separada del documento de concepto. El concepto describe la visión a largo plazo; esta bitácora registra decisiones, avances verificables, pruebas, problemas, límites actuales y siguientes pasos.

La metáfora de esta etapa es la de una célula empezando a formarse: todavía no es el organismo completo ni una versión de lanzamiento. Es una primera estructura funcional sobre la que se podrán construir sistemas futuros.

## 2. Clasificación de la etapa

**Nombre recomendado:** Prototipo técnico inicial — prueba de concepto.

No se clasifica como pre-alpha, alpha, beta, demo pública ni prelanzamiento. La prioridad actual es verificar que algunos sistemas fundamentales pueden funcionar juntos antes de ampliar el alcance.

- **Qué es:** una construcción experimental ejecutable que permite probar movimiento espacial, planetas procedurales, interacción mediante menú y transición a una superficie explorable.
- **Qué demuestra:** que ya existe un pequeño recorrido de juego completo: volar, aproximarse, interactuar, entrar a una superficie y regresar al espacio.
- **Qué no demuestra:** no valida todavía el juego completo, el rendimiento objetivo, el guardado, el contenido de supervivencia ni la arquitectura multijugador.

## 3. Relación con el documento de concepto

El documento de concepto plantea un juego de gran alcance con supervivencia, evolución, ecología, criaturas llamadas Ecos, música y frecuencias, investigación científica, construcción, exploración espacial, colonización, amenazas como la Estática y multijugador. También contempla evaluar enfoques 2D, 2.5D o 3D.

El prototipo actual no implementa aún esa visión amplia. Solo empieza por una pequeña parte de exploración espacial. La dirección visual y técnica final permanece abierta; lo actual usa dibujo procedural 2D y nodos de Godot como base experimental, no como decisión artística definitiva.

## 4. Entorno técnico

- **Motor:** Godot 4.7.2 stable, según la consola compartida.
- **Renderizador:** Compatibility, con OpenGL ES 3.0 mediante ANGLE / Direct3D 11.
- **Equipo de referencia:** Windows con AMD/ATI Radeon HD 4300/4500 Series.
- **Objetivo de diseño:** el concepto prioriza equipos modestos; el uso de RAM, FPS y carga todavía debe medirse formalmente.

Haber ejecutado el prototipo en este equipo es una señal útil de compatibilidad inicial, pero no equivale a una prueba de rendimiento completa. Aún no se registran FPS medios, uso máximo de RAM, tiempos de carga ni estabilidad en sesiones largas.

## 5. Sistemas implementados y probados

| ID | Sistema | Funcionamiento actual | Estado reportado |
|---|---|---|---|
| P-01 | Campo estelar | Fondo espacial procedural. | Funciona según las pruebas reportadas. |
| P-02 | Nave | Nave controlable en el espacio. | Funciona según las pruebas reportadas. |
| P-03 | Cámara espacial | Acompaña a la nave. | Funciona según el estado confirmado. |
| P-04 | Planetas procedurales | Cinco planetas con nombres generados, colores, atmósfera visual y cráteres. | Inicialización e interacción probadas. |
| P-05 | Proximidad e interacción | Al acercarse aparece el aviso y E abre la interacción. | Funciona; consola confirmó interacción. |
| P-06 | Panel del planeta | Muestra nombre, descripción y botones; se corrigió la búsqueda y el centrado. | Funciona según la prueba reportada. |
| P-07 | Entrada a superficie | «Explorar planeta» oculta temporalmente el espacio y muestra una superficie generada. | Funciona según la prueba reportada. |
| P-08 | Movimiento en superficie | Explorador sencillo con movimiento lateral A/D o flechas. | Funciona según la prueba reportada. |
| P-09 | Regreso al espacio | Botón «Volver al espacio» o Esc. | Funciona según la prueba reportada. |

## 6. Recorrido funcional existente

1. Iniciar la escena principal.
2. Controlar la nave y acercarse a uno de los cinco planetas.
3. Pulsar E para abrir el panel del planeta.
4. Elegir «Explorar planeta».
5. Mover al personaje por la superficie.
6. Regresar con Esc o con el botón «Volver al espacio».
7. Confirmar que el escenario espacial vuelve a estar visible y utilizable.

Este recorrido es el primer circuito funcional del prototipo. Todavía no es un aterrizaje físico ni una simulación planetaria completa.

## 7. Sistemas de la visión que todavía no están implementados

- Ciclo celular, evolución del organismo y genética heredable.
- Hambre, sed, salud, energía, temperatura, oxígeno y supervivencia.
- Ecos con IA, necesidades biológicas, reproducción, cuidado y música reactiva.
- Inventario, recolección, recursos, fabricación, construcción y economía.
- Combate, depredadores, Estática, enfermedades y cataclismos.
- Superficies planetarias con biomas, geología, puntos de interés, estructuras, ruinas o ecosistemas.
- Guardado/carga, persistencia del universo y configuración de mundos.
- Historia, misiones, tecnología, ciencia, colonias y terraformación.
- Multijugador, servidores, sincronización, moderación y persistencia compartida.
- Pruebas sistemáticas de rendimiento, memoria y estabilidad.

## 8. Decisiones a conservar

- Construir en capas pequeñas y probar cada una antes de ampliar el alcance.
- Separar la visión de diseño de los hechos que el prototipo ya demuestra.
- No describir una función como terminada hasta haberla probado.
- Priorizar modularidad y recursos ligeros, considerando el hardware objetivo.
- Conservar sistemas funcionales al cambiar código y registrar modificaciones importantes.
- Mantener abierta la elección final entre 2D, 2.5D y 3D hasta que haya pruebas y una decisión explícita.

## 9. Próxima etapa recomendada

1. Crear una copia de seguridad del proyecto en su estado funcional actual.
2. Identificar visualmente el planeta explorado durante la transición.
3. Hacer que cada superficie tenga diferencias comprobables según la semilla o propiedades del planeta.
4. Añadir una primera interacción dentro de la superficie, por ejemplo un punto de interés.
5. Comprobar que entrar y salir repetidamente no deja nodos duplicados, cámaras desactivadas ni interfaces superpuestas.
6. Registrar una pequeña prueba de rendimiento antes de aumentar la complejidad.

Estos son pasos sugeridos; no significan que esas funciones ya estén programadas ni que se haya tomado una decisión irreversible.

## 10. Plantilla para la próxima entrada

- **Número y fecha:**
- **Objetivo:**
- **Cambios realizados:** escenas, scripts, nodos, recursos o ajustes.
- **Pruebas:** pasos ejecutados y resultado observado.
- **Errores / riesgos:** mensajes, fallos visuales, regresiones o dudas.
- **Estado final:** confirmado, parcial, bloqueado o pendiente de verificar.
- **Siguiente paso:** una tarea pequeña y verificable.

## 11. Resumen histórico

Durante esta etapa se pasó de una escena espacial con nave, cámara y planetas procedurales a un flujo básico de interacción. Se corrigió la detección del panel por su nombre real y se ajustó la interfaz para centrarla. Después se conectó el botón de exploración con una superficie procedural sencilla, movimiento lateral y una salida que permite regresar al espacio. El desarrollador confirmó que la entrada, el movimiento y el regreso funcionan.

**Resultado:** existe una primera célula funcional de *Ecos del Cosmos*. Es pequeña, incompleta y experimental, pero puede ejecutarse y permite recorrer un bucle de juego verificable. Ese es el punto de partida de las siguientes entradas.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
