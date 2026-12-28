<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/VALIDACION_010A6_2_CI_REVISION_VISUAL_Y_PAQUETE_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 4d6bebbc05ae07227edeb5c4020d7ace4157e4bc. Copia preservada sin cambiar su estado de autoridad. -->

# Validación automatizada y revisión visual de 010A.6.2 — 25-dic-2026

## Propósito
Registrar la corrección de iluminación de la apertura, los resultados de CI y la inspección humana de las capturas del paquete candidato. Este registro no equivale a aceptación formal de 010A por parte del PO.

## Revisión de código
- PR de desarrollo: https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/62
- Rama: `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`
- Commit validado: `03db0cab30cd7bb6f20e14b580afdf8f0e49f42a`
- Cambio: añade `LuzRellenoMundo` desde el lado de cámara durante las fases de impacto/enfriamiento para evitar que el planeta quede como silueta casi negra.
- `main` no se modificó; PR no fusionada.

## Resultados automatizados para el mismo SHA
Los tres workflows finalizaron con `success` para el mismo commit:
- Godot 4.7.2 headless: run `51835775795` — importación, pruebas dirigidas de apertura/microcinemática, detección de dispositivo, UI/funcionalidad y aserciones estrictas de apagado de audio.
- Revisión visual renderizada: run `51835775799` — menú, opciones, protocélula, pausa, carga, dioramas, apertura completa y microcinemática.
- Empaquetado: run `51835775807`.

## Evidencia visual inspeccionada
- Artefacto de revisión visual: `17868291158`, SHA-256 `aab72d93cfab2480f4d11feca324479ae25df87381e40e37c1041821c73d58ec`.
- La captura de `31.5 s` vuelve a mostrar el cuerpo central iluminado y distinguible; ya no reproduce la condición de captura casi negra que hizo fallar el intento anterior.
- La inspección visual también detecta deuda de presentación: en la toma del sistema joven (`19.0 s`) los cascarones de onda ocupan una parte excesiva del encuadre y se leen como grandes anillos brillantes. En la toma del mundo (`31.5 s`) aparece una forma luminosa muy grande recortada por el borde izquierdo, que distrae del planeta central. Aunque la revisión automática pasa, esto no debe considerarse visualmente resuelto ni aceptado por el PO.
- Esta observación conecta con ECO-001 y §14.132: rediseñar los ecos como perturbaciones del medio, reducir la presencia de anillos decorativos y privilegiar respuestas del entorno. No se debe esconder el problema bajando umbrales de pruebas.

## Paquete candidato
- Artefacto de empaquetado: `17866624985`, SHA-256 del ZIP exterior `e65d7d0ae1543ca6f36e9f3ac7547adbe08ea74212c44d6d03acd79410763207`.
- ZIP interno: `Ecos-del-Cosmos-ORIGIN001-010A-03db0cab30cd.zip`.
- Revisión: `03db0cab30cd7bb6f20e14b580afdf8f0e49f42a`.
- Archivos fuente declarados: 274.
- SHA-256 ZIP interno: `fcf802f78221d05af621d5eb8696cc591fb8ae2634d7a56d5efdd8265cf1e5aa`.
- `unzip -t`: correcto, sin errores. No se encontraron carpetas `.git`, `.godot`, `.import`, `tmp` o `__pycache__` en el archivo.
- El paquete es fuente Godot; no contiene ejecutables Windows ni APK.

## Límites y pasos pendientes
1. El éxito de CI y la inspección en renderizado software no sustituyen la prueba física en Windows/Radeon HD 4300/4500 ni en Moto G54.
2. El PO debe probar el ZIP en Godot 4.7.2: abrir, importar, recorrer menú/opciones/pausa, probar controles y audio, guardar/cargar, y observar rendimiento y errores.
3. La experiencia sonora real no se ha escuchado/validado en el hardware del PO; el test estricto solo verifica aserciones técnicas de apagado/limpieza.
4. Corregir o rediseñar el encuadre/ondas brillantes antes de considerar cerrada la presentación cinematográfica. Mantener ECO-001 como trabajo separado y conectado.
5. 010A sigue pendiente de aceptación explícita. 010B no debe comenzar antes de esa aceptación.

## Estado
**Candidato de prueba entregable; CI verde; revisión visual automática verde; revisión visual humana con deuda pendiente; validación física y aceptación del PO pendientes.**
