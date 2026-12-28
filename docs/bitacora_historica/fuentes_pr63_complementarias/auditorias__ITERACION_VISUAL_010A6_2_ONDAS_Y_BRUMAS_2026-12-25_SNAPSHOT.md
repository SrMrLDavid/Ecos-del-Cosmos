<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/ITERACION_VISUAL_010A6_2_ONDAS_Y_BRUMAS_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 509719d17c9a5075ba42e0ab73812e3c0f28e4d4. Copia preservada sin cambiar su estado de autoridad. -->

# Iteración visual 010A.6.2 — ondas del sistema joven y brumas del mundo

**Fecha:** 2026-12-25  
**PR de desarrollo:** #62  
**Rama de desarrollo:** `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`  
**Estado:** cambios aplicados en rama; CI posterior y revisión de capturas pendientes.

## Motivo

La revisión manual del artefacto visual de 010A.6.2 identificó dos elementos que distraían: los cascarones esféricos de onda ocupaban demasiado encuadre y brillaban en exceso durante la toma del sistema joven; una bruma luminosa grande quedaba recortada en el borde izquierdo durante la toma del mundo. La mejora anterior de iluminación del planeta se conserva.

## Cambios aplicados

En `juego/scripts/vista/cinematica_inicio.gd`:

- El sistema joven pasa de tres a dos frentes de onda para reducir superposición.
- La velocidad de propagación del frente en el sistema joven baja de 26 a 10 unidades/s. La fuente está aproximadamente a 148 unidades del centro del sistema, por lo que la onda puede alcanzar la región central sin crecer de forma desproporcionada.
- La separación inicial de los frentes del sistema joven queda en 18 unidades.
- La amplitud visual del frente de onda del sistema joven se reduce mediante una atenuación específica; no se altera la atenuación de las demás fases.
- La bruma azul de la fase de impacto/mundo reduce su tamaño de 118 a 64 y su intensidad de 0.16 a 0.09; la bruma cobre reduce su tamaño de 94 a 58 y su intensidad de 0.11 a 0.07. Se mantienen como profundidad ambiental, no como focos protagonistas.
- Se conserva el renderizador Compatibility y no se añaden shaders, partículas ni dependencias nuevas.

En `juego/pruebas/prueba_cinematica_fases.gd`:

- Se añaden aserciones para el número de frentes del sistema joven.
- Se comprueba el radio aproximado de la onda a la marca temporal de 16 s y que su amplitud sea tenue.
- Se comprueba que las brumas no excedan los tamaños definidos para esta composición.

## Trazabilidad de código

- Commit de implementación: `6d1f911526ae240be82978673419e8bb6e4dcaf9`.
- Commit de pruebas: `2151bb82f05a61c736ae29088eda2907c5ae4ec5`.
- Ajuste de umbral de la aserción geométrica (radio esperado a 16 s): `7c98c0b86c35f5d66febcd42f1dfabbcc60157ef`.
- Ambos commits están en la rama de la PR #62; no se modificó `main`, no se fusionó ninguna PR.

## Validación pendiente y límites

La actualización de código y las nuevas aserciones aún deben pasar por la CI de Godot 4.7.2. Después se debe inspeccionar el artefacto renderizado, especialmente las marcas de 16–19 s (sistema joven) y 31.5 s (mundo). Reducir el tamaño de las brumas es una corrección dirigida a la forma luminosa recortada, pero no se declarará resuelta hasta comprobar la imagen resultante. La prueba Linux/Mesa no sustituye Windows, Radeon HD 4300/4500, Moto G54, escucha de audio ni medición de rendimiento.

## Estado de 010A

Esta iteración no declara 010A aceptada. Sigue pendiente la prueba física del PO sobre el paquete exacto y su aceptación expresa. 010B permanece bloqueada.
