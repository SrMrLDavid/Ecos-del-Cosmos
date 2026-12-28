<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/DIAGNOSTICO_Y_CORRECCION_PRUEBA_ONDAS_010A6_2_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 38c18380e17d4e10fd41f9b515c20f313314733c. Copia preservada sin cambiar su estado de autoridad. -->

# Diagnóstico de CI y corrección de prueba visual — 010A.6.2

**Fecha:** 2026-12-25  
**Desarrollo:** PR #62  
**Documentación:** PR #63  
**Estado:** corrección aplicada; validación posterior en curso.

## Fallo detectado

Las ejecuciones #51845665592 (headless) y #51845665601 (paquete) detectaron un defecto en la prueba nueva, no en la compilación/importación del proyecto:

1. La prueba asignaba manualmente `fase = 2`, pero no activaba la fase mediante `_mostrar_fase(2)`. Por eso los nodos de la fase podían permanecer ocultos y `_animar_ondas()` no actualizaba sus escalas.
2. La prueba llamaba `float(...)` como constructor. Esa forma no es válida en GDScript 4.7.2 y producía `Invalid call. Nonexistent 'float' constructor`.
3. La ejecución de la prueba no llegaba a su cierre normal y el job terminaba agotando el límite de 120 segundos.

## Corrección aplicada

En `juego/pruebas/prueba_cinematica_fases.gd` se reemplazó la asignación artificial de fase por la llamada al flujo real `_mostrar_fase(2)`, que prepara y hace visible la fase. Se sustituyó la conversión inválida por una asignación tipada `var alfa_onda: float = material_onda.get_shader_parameter("alfa")`. Se mantienen las aserciones de radio y amplitud; no se rebajaron sus criterios.

Commit de corrección: `2e1452610c4fb9f992305a2787b83a00a27a2bc8`.

## Nueva validación

Sobre el SHA de corrección se lanzaron:
- Headless #51873729513.
- Revisión visual #51873729472.
- Paquete de fuente #51873729471.

Los tres estaban en ejecución al registrar este informe. No se declara éxito hasta comprobar sus conclusiones y revisar el artefacto visual.

## Alcance

Este arreglo corrige el arnés de prueba para que reproduzca el flujo real de visibilidad de la cinemática. No demuestra por sí solo que la composición de ondas/brumas sea visualmente correcta ni sustituye pruebas en Windows, Radeon HD 4300/4500, Moto G54, escucha de audio o medición de rendimiento. 010A continúa pendiente de aceptación física del PO; 010B permanece bloqueada.
