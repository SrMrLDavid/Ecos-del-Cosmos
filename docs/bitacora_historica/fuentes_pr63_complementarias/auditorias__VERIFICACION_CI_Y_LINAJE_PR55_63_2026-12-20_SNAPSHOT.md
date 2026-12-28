<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/VERIFICACION_CI_Y_LINAJE_PR55_63_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e152ad1a5310c7bd5531533136f2aa10c85ec46b. Copia preservada sin cambiar su estado de autoridad. -->

# Verificación de CI y linaje de PR #55–#63 — 20-dic-2026

## 1. Linaje de la cadena ORIGIN 010A

La consulta de GitHub confirma esta secuencia de bases:

`#39 → #46 → #55 → #57 → #58 → #59 → #60 → #61 → #62`.

- #39: base `claude/origin001-e010p-microbio-sensorial`, head `chatgpt/ORIGIN001-010A-artesanal-v2`.
- #46: base #39, UI artesanal.
- #55: base #46, reconciliación 010A.3.
- #56: rama alternativa de 010A.4 basada también en #55; no es la continuación seleccionada.
- #57: otra rama 010A.4 basada en #55; esta es la que enlaza con #58.
- #58: base #57, apertura/continuidad.
- #59: base #58, microcinemática.
- #60: base #59, integración de entrada multiplataforma.
- #61: base #60, audio/shutdown y paquete de revisión.
- #62: base #61, revisión renderizada/cinemática y paquete de aceptación.
- #63: documentación Colmena, base main, no forma parte de la cadena de código ORIGIN.

Todos los PR consultados siguen abiertos y en borrador al corte; ninguno está fusionado. La cadena es una propuesta de integración escalonada, no un estado aceptado por el PO. #56 debe permanecer como alternativa histórica y no combinarse a ciegas con #57.

## 2. Estado de checks de los HEAD consultados

| PR | HEAD | Checks publicados | Resultado visible |
|---|---|---:|---|
| #55 | `05a7b42b07890fa140d4203a6725a57b4b854ea3` | 2 | 2 completados con éxito |
| #56 | `1978cb5da57779f1396d1565f5672455a37661da` | 1 | éxito |
| #57 | `481944fa32af56baf3da40f4209aeb3855bb9974` | 0 | sin checks publicados |
| #58 | `00df0ef2332674870f4cb5ca8d1f10c71aa82e48` | 0 | sin checks publicados |
| #59 | `d255592204708e430434bca5501d98b41eb8f641` | 1 | éxito |
| #60 | `9cbc9f81f67c02c1caa6ddf2e1a56d63705036da` | 1 | éxito |
| #61 | `59a3800b480e20aabc944e340af8fc42be10bf60` | 0 | sin checks publicados |
| #62 | `3833f25f2619e2467560fdba80bf8ec293d66744` | 1 | **fallo** |
| #63 | `535de8d3df5a257b81f00f5294a2c05a75c14e9e` | 0 | sin checks publicados |

**Aclaración adicional PR #61:** el HEAD actual `59a3800b480e20aabc944e340af8fc42be10bf60` no tiene check-runs publicados. Sin embargo, la CI #50570018140 pasó sobre el HEAD de código `8ca05be029abcc0e2c9a221c8e311f17ad1a24e7`; la comparación de commits confirma que los dos commits posteriores hasta 59a3800 solo cambiaron documentación, sin cambios de código. La evidencia valida el código, no un check nuevo sobre el HEAD documental.

**PR #63:** HEAD actual `535de8d3df5a257b81f00f5294a2c05a75c14e9e`, 91 commits, 18 archivos, solo documentación, sin check-runs. No confundir mergeable/clean con CI aprobado.
El estado combinado de commit aparecía como `pending` con 0 status contexts para varios HEAD. Eso no equivale a éxito ni a CI aprobado. La existencia de checks completados se debe reportar por run/check, no inferirla del estado combinado.

## 3. Fallo reproducido en PR #62

Run: [GitHub Actions 50663620548](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50663620548)  
Job: 156331733427 — `Verify exact revision and package complete Godot source`.  
Check: completado con conclusión `failure`, 20-dic-2026 18:32:39 UTC.

El job ejecutó `prueba_cinematica_fases.gd` y registró:

- Error de Godot: asignación inválida de la propiedad `radial_segments` en un objeto `TorusMesh`.
- Archivo/ruta de la traza: `res://scripts/vista/cinematica_inicio.gd:251`, función `_crear_sistema_joven`.
- La prueba también falla en la aserción de que los cuerpos orbitales de la fase activa siguen registrados.
- El proceso termina con código 1.
- Al salir, Godot informa instancias/ObjectDB y RID de renderizado filtrados.

El script del workflow usa `set -euo pipefail` y ejecuta en orden `prueba_cinematica_fases.gd`, `prueba_traspaso_cinematica.gd` y `prueba_microcinematica.gd`. Como el primer test termina con código 1, la ejecución se detiene y no se obtiene evidencia de los dos tests siguientes en este run.

**Veredicto:** el paquete de PR #62 no está validado por ese check. No marcar como aceptado ni listo para integrar. La asignación de `TorusMesh.radial_segments` y el registro de cuerpos orbitales requieren corrección en la rama autorizada y volver a ejecutar el workflow completo. No se ha cambiado el código ni se ha reintentado el run en esta auditoría.

## 4. Límites de la evidencia

- Checks de #55, #56, #59 y #60: se observó una conclusión de éxito de su job headless, no prueba física ni aceptación del PO.
- #57, #58 y #61: sin check runs publicados en los HEAD consultados; no asumir que no se ejecutó nunca nada en commits anteriores.
- #62: el check de paquete/revisión consultado falla; no inferir resultado de pruebas que no llegaron a ejecutarse.
- #63: documentación únicamente; aún sin checks publicados. Mergeable/clean no significa CI ni revisión aprobados.

## 5. Acción pendiente

Actualizar AUD-015 y la coordinación de 010A con el fallo concreto, corregir solo cuando el PO autorice el turno de código, y exigir nueva ejecución de todos los pasos antes de presentar el paquete para aceptación.



## 6. Refresco del estado vivo de PR #63 — 20/21-dic-2026

La fila de PR #63 en la sección 2 conserva el corte anterior (**HEAD `535de8d3df5a257b81f00f5294a2c05a75c14e9e`, 91 commits y 18 archivos**). Ese valor ya no representa el HEAD consultado después de las nuevas entregas documentales y debe leerse como fotografía histórica, no como estado vivo.

Consulta posterior a los commits de reconciliación ZIP 009/010 y actualización de Colmena:
- PR: abierto, en borrador, base `main`, rama `docs/documento-colmena-auditoria-20261220`.
- HEAD consultado en ese corte: `92b53f997c28de2ccb5da5769c4fe4be3766502d`.
- 104 commits y 19 archivos modificados.
- Check-runs del HEAD consultado: 0; no hay CI publicado para ese HEAD.
- El PR sigue siendo documental; no forma parte de la cadena de código ORIGIN 010A.

Ese HEAD fue consultado inmediatamente después de los dos commits documentales de esta auditoría. Esta nota y futuras actualizaciones también pueden avanzar el HEAD; para cualquier decisión posterior se debe consultar el PR vivo y sus checks, no copiar una cifra fija de esta tabla. No interpretar `mergeable/clean` como CI aprobado, aceptación del PO o permiso de fusionar.



## 7. Corte vivo ampliado de PR y checks — 21-dic-2026

Se volvió a consultar GitHub después de las actualizaciones documentales. Los datos siguientes corresponden a los HEAD exactos consultados y no reemplazan la secuencia histórica de la sección 1.

| PR | Head (SHA corto) | Estado | Commits | Archivos | Checks publicados en ese HEAD |
|---|---|---|---:|---:|---|
| #31 | `568b9a2` | abierto/borrador | 2 | 12 | 0 |
| #38 | `9a66e03` | abierto/borrador | 44 | 15 | 0 |
| #42 | `b2870a4` | abierto/borrador | 1 | 1 | 0 |
| #43 | `a76b4cd` | abierto/borrador | 4 | 1 | 0 |
| #44 | `e2e50f4` | abierto/borrador | 1 | 1 | 0 |
| #45 | `d42322c` | abierto/borrador | 3 | 3 | 0 |
| #54 | `b566dac` | abierto/borrador | 1 | 4 | 0 |
| #55 | `05a7b42` | abierto/borrador | 15 | 5 | 2 éxito |
| #56 | `1978cb5` | abierto/borrador | 40 | 6 | 1 éxito |
| #57 | `481944f` | abierto/borrador | 10 | 9 | 0 |
| #58 | `00df0ef` | abierto/borrador | 2 | 7 | 0 |
| #59 | `d255592` | abierto/borrador | 1 | 10 | 1 éxito |
| #60 | `9cbc9f8` | abierto/borrador | 3 | 17 | 1 éxito |
| #61 | `59a3800` | abierto/borrador | 12 | 21 | 0 |
| #62 | `3833f25` | abierto/borrador | 58 | 14 | 1 fallo |
| #63 | `46abdfd` | abierto/borrador | 117 | 21 | 0 |

PR #63 consulta completa: 117 commits, 21 archivos cambiados, +4.215/-0, base `main`, rama `docs/documento-colmena-auditoria-20261220`; documental. El HEAD está marcado mergeable por GitHub, pero no hay check-runs publicados. Esto no es aprobación CI, aceptación del PO ni autorización de fusión.

PR #38 tras el corrigendum §14 de su estudio Spore: 44 commits, 15 archivos, +1.962/-1, abierto/borrador, 0 check-runs en el HEAD consultado. No es código integrado.

PR #1 (memoria histórica) sigue abierto/borrador: base `main`, 17 commits, 23 archivos, HEAD `cce7b07e60b0ab397f04d849dda87ff69e55a15a`. PR #5 del repositorio privado Spore sigue abierto/borrador: base `main`, 16 commits, 14 archivos, HEAD `c91aa604ddc97ad4c1378fac1a20650d7c8a7e38`. Ambos son ramas documentales/estudio, no código del juego.

### Interpretación vigente

- Los éxitos de #55, #56, #59 y #60 solo validan el HEAD indicado y el tipo de prueba headless que ejecutaron.
- #57, #58 y #61 no tienen check-runs publicados en sus HEAD actuales. Para #61 se conserva la evidencia separada de que su código coincide con el HEAD histórico de CI #50570018140; no afirmar que el HEAD documental actual tenga check verde.
- #62 conserva un check de paquete fallido; la traza de `TorusMesh.radial_segments` y la aserción de cuerpos orbitales siguen bloqueando la aceptación.
- #31, #38, #42–#45 y #54 no tienen check-runs publicados en los HEAD consultados. Comentarios de autor o pruebas manuales reportadas no sustituyen un resultado verificable del HEAD.
- Ningún PR consultado aquí está fusionado. Todos siguen en borrador y abiertos.

El estado debe actualizarse consultando el HEAD vivo y sus checks antes de cualquier puerta de aceptación. No usar el número de commits o archivos de una instantánea anterior como dato actual.


## 8. Refresco posterior del HEAD documental #63 — 21-dic-2026

Después de ampliar la auditoría de PR #31 y #42–#45, inventario documental main y censo de ramas, se volvió a consultar PR #63:
- HEAD actual consultado: `7b0f4bf6cccace4e54c6bc5daec69bb1eab973e1`.
- Estado: abierto/en borrador, base `main`, rama `docs/documento-colmena-auditoria-20261220`.
- 123 commits, 23 archivos modificados, +4.557/-0.
- 0 check-runs publicados en ese HEAD.
- GitHub indica mergeable; no equivale a CI aprobado ni aceptación del PO.

El corte de §7 (HEAD `46abdfd`) queda como fotografía anterior. No interpretar sus 117 commits/21 archivos como estado vivo. La nueva revisión incluye §14.58 y §14.59 de la Colmena, los informes PR31/42–45 y el inventario de 45 fuentes textuales + hashes GENESIS.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.28, 14.56, 14.108. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
