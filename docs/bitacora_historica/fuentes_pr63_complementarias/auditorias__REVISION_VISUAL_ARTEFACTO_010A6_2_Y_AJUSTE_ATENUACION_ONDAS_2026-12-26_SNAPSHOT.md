<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/REVISION_VISUAL_ARTEFACTO_010A6_2_Y_AJUSTE_ATENUACION_ONDAS_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 0ff9d2917bd0226c24df1563cb5854b8767f843c. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión visual del artefacto 010A.6.2 y ajuste de atenuación de ondas

**Fecha:** 2026-12-26  
**PR de desarrollo:** #62  
**Rama:** `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`  
**Estado:** segundo ajuste aplicado; CI nueva en ejecución. No se acepta 010A.

## Artefactos inspeccionados

- Revisión visual del commit `2e1452610c4fb9f992305a2787b83a00a27a2bc8`: artifact `17882678762`, ZIP de 8,304,522 bytes, SHA-256 declarado por GitHub `d17b0566dc2c3e7e8616c3fc63cfa22955aa970a6090c96822e6a9257b39aea1`.
- Paquete fuente del mismo commit: artifact `17881739195`, ZIP de 4,276,036 bytes, SHA-256 declarado por GitHub `c56c78241945c0d88a7804a33be4d061547a81110fddffbf402cf9e72b4fb690`.
- Ambos ZIP se descargaron e inspeccionaron; `unzip -t` no encontró corrupción. El paquete fuente contiene un ZIP interno de 4,341,089 bytes con 294 entradas, `project.godot` presente y SHA-256 coincidente con `SHA256SUM.txt`: `30ea065f93bea319a21d21dcbf32edd4f5e8e51250d2d6b12bc55d5a8692cb1e`. El manifiesto declara 274 archivos fuente; las 294 entradas del ZIP incluyen directorios y sidecars de importación de Godot. No contiene `.git` ni caché `.godot`.

## Hallazgo visual real

Las capturas `apertura_cap_16_0.png` y `apertura_cap_19_0.png` muestran que la iteración anterior redujo velocidad y número de ondas, pero el cascarón esférico seguía cruzando gran parte de la pantalla. La atenuación numérica previa (hasta 0.24) no era suficientemente discreta en el encuadre real. Por tanto, no se declaró resuelto el problema solo por tener CI verde.

## Segundo ajuste

En `juego/scripts/vista/cinematica_inicio.gd`, la amplitud específica del sistema joven cambia de:

`clampf(5.5 / (radio * 0.18 + 10.0), 0.0, 0.24)`

a:

`clampf(0.45 / (radio * 0.18 + 10.0), 0.0, 0.045)`

Esto reduce aproximadamente diez veces la amplitud y limita el máximo a 0.045. No se elimina la propagación lógica ni se cambia la velocidad/alcance del frente. En `juego/pruebas/prueba_cinematica_fases.gd`, el test ahora exige `alfa_onda < 0.05`, más estricto que el umbral previo de 0.16.

Commits:
- Código: `504087f1ff1ce96574c9a096b15a2475eeb3dcf6`.
- Prueba: `b62a5ebc6f615556d34b73c59dcfae8bf3247158` (HEAD actual).

## Validación nueva

Ejecuciones sobre el nuevo HEAD:
- Visual #51875915132.
- Headless #51875915119.
- Paquete #51875915204.

Estaban en ejecución al redactar este informe. Se inspeccionarán las capturas nuevas de 16 y 19 segundos antes de cerrar el hallazgo.

## Límites y aceptación

La revisión automatizada y el paquete fuente no sustituyen la prueba manual en Godot 4.7.2 sobre Windows/Radeon HD 4300/4500, Moto G54, escucha de audio y medición de rendimiento. El paquete es fuente Godot, no ejecutable Windows ni APK. 010A permanece pendiente de prueba física y aceptación expresa del PO. No se fusiona PR ni se modifica `main`; 010B permanece bloqueada.


## Hallazgo ampliado: galaxia e impactos

La inspección del resto de las capturas del mismo artefacto encontró que el problema no estaba limitado al sistema joven: la onda de la galaxia (7.35 s) y los tres cascarones de la fase de impactos (23–25 s) también ocupaban demasiado encuadre. Se amplía la corrección para todas las fases con frentes de onda:

- En galaxia e impactos, la amplitud pasa a `clampf(0.55 / (radio * 0.18 + 6.0), 0.0, 0.06)`.
- El sistema joven conserva su atenuación más baja, con máximo 0.045.
- La fase de impactos pasa de tres a dos frentes.
- Las pruebas ahora verifican amplitud discreta en galaxia, sistema joven e impactos, además de comprobar dos frentes en impactos.

Commits adicionales:
- Atenuación compartida y pruebas de galaxia/impactos: `bc37f69c448ee60feb891912837aa451a6d0ca9d`.
- Dos frentes en impactos: `bb4576c1f858346188454950e1ad47ac3cc042aa`.

El HEAD actual de PR #62 es `bb4576c1f858346188454950e1ad47ac3cc042aa`. Las ejecuciones de CI y revisión visual deben corresponder a este SHA, no a los anteriores.
