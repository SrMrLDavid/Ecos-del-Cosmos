<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/REVISION_VISUAL_010A6_2_WAVES_IMPACTS_AND_PACKAGE_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: cbff15f2652e62620282b84c59109138f874830b. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión visual y paquete 010A.6.2 — ondas, impactos y entrega

**Fecha:** 2026-12-26  
**PR desarrollo:** #62  
**HEAD revisado:** `bb4576c1f858346188454950e1ad47ac3cc042aa`  
**Estado:** tres workflows correctos para ese SHA; hallazgo visual adicional corregido en un SHA posterior, pendiente de CI y capturas nuevas.

## Validación del SHA bb4576c

- Headless: #51876080589 — éxito.
- Revisión visual: #51876080604 — éxito.
- Paquete: #51876080609 — éxito.
- Artefacto visual #17884245403, SHA-256 del ZIP: `d29c1427677b01852d3c8994b74ed28c1517a2eb049c3c0f5ecdd1e0ccdb3982`. ZIP íntegro.
- Paquete fuente #17883763142, SHA-256 externo: `5f721cccc50f7bd0de6aefea6e85ddb1db23959c4ba7b4ac1cc41008251ee17e`. ZIP íntegro.
- El ZIP de proyecto interior contiene 294 entradas, incluye el proyecto Godot y no presenta corrupción. El manifiesto declara 274 archivos fuente. SHA-256 interno coincide exactamente con `SHA256SUM.txt`: `a771be9c79d111f47173d75e248d45bb35ecc8dacf50185026a795eb4761d3f5`.
- Es paquete de fuente Godot, no ejecutable Windows ni APK.

## Hallazgo visual posterior

La inspección humana de `apertura_cap_23_0.png` y `apertura_cap_25_0.png` mostró dos grandes cascarones oscuros atravesando buena parte del encuadre durante la fase de impactos. Aunque las aserciones de transparencia pasaban, la geometría esférica seguía siendo intrusiva en Compatibility. Esto demuestra que una prueba de alfa aislada no basta para validar composición.

## Corrección posterior a la inspección

En `juego/scripts/vista/cinematica_inicio.gd`, las conchas esféricas de la fase de impactos dejan de dibujarse (`visible = false`) mientras se conserva la lógica de propagación. La escena comunica el impacto con trayectorias, fragmentos, polvo, transferencia de material y reacreción, en línea con la decisión de que no toda onda necesita un frente visible. La prueba ahora exige que la concha de impacto no sea visible.

- Cambio de código: `28ef9c5902d7f62964ba0f2cdf516301d1f9740d`.
- Prueba: `fb8315626f5396ea8c324c5870e4b14f566e598f` (HEAD de PR #62 al redactar).
- Deben generarse nuevas capturas y ejecutar headless + visual + package sobre este HEAD antes de considerar resuelto el hallazgo.

## Límites y aceptación

No se ha probado físicamente en el PC Windows con Radeon HD 4300/4500 ni en Moto G54; no se ha hecho escucha humana del audio ni medición de FPS/temperatura/memoria en esos dispositivos. CI automatizada no sustituye esas pruebas. PR #62 y #63 siguen abiertas y sin fusionar; `main` intacta. 010A no está aceptada y 010B no comienza hasta aceptación expresa del PO.
