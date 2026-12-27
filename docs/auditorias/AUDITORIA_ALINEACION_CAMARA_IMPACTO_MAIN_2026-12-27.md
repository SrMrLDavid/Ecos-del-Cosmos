# Auditoría y corrección de alineación de cámara en el impacto — main (27-dic-2026)

**Estado:** corrección implementada en `main`; validación automatizada del SHA final en curso al redactar esta bitácora. No es aceptación de 010A.
**Tarea relacionada:** AUD-053 — Rediseño de órbitas, impactos y reacreción planetaria.
**Plan activo:** `docs/PLAN_MAIN_REORGANIZACION_RUST_LOCALIZACION_Y_CINEMATICA_2026-12-26.md`.
**Respaldo:** `respaldo/main-antes-alineacion-camara-impacto-20261227`, creado antes de editar.
**SHA de partida:** `99cca62b7c38d5b9686601f551e152253e82b1a4`.

## 1. Alcance de la revisión

Se consultaron `AGENTS.md`, `CLAUDE.md`, `docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md`, `docs/PLANTILLA_PLAN_TRABAJO.md`, el plan activo, la Colmena de `main`, la Colmena de la PR documental #63, las PR #61/#62/#63/#65/#66/#67, el workflow Godot, la tarjeta Trello AUD-053 y los repositorios relacionados CISPPH y ArchivosUtilesDeSporeParaEcosDelCosmos.

La autorización vigente permite a ChatGPT editar directamente `main`, pero no fusionar PR, borrar ramas, reescribir historial ni cambiar la numeración oficial. Antes del lote se comprobó el HEAD y se creó el respaldo indicado.

## 2. Hallazgo técnico

En `juego/scripts/vista/cinematica_inicio.gd`, `_mostrar_fase(3)` invoca `_activar_colision(true)` antes de que el siguiente ciclo de `_process()` actualice la cámara mediante `_mover_camara()`. La función `_direccion_frontal_camara()` consultaba `camara.position` en ese momento, por lo que podía usar la pose heredada de la fase del sistema joven para orientar el punto de contacto.

Con la trayectoria de cámara vigente, el vector heredado y el vector de cámara previsto al contacto diferían aproximadamente 26,9 grados. El cuerpo podía penetrar geométricamente, pero el contacto quedaba desplazado respecto al encuadre final y podía leerse como roce/ocultación.

Este hallazgo se basa en el orden de llamadas del código y en el cálculo geométrico; no se presenta como prueba visual física del PO.

## 3. Corrección implementada

- `_direccion_frontal_camara()` calcula la posición prevista de la cámara en el instante `T_PRIMER_CHOQUE`, usando el mismo tramo de interpolación de la fase de impacto, en lugar de leer la posición antigua.
- El progreso temporal deriva de `T_FASES[3]` y `T_FASES[4]`, para no duplicar los tiempos de fase.
- Se mantiene la trayectoria de contacto existente, el solapamiento de diseño y la separación de los eventos sin contacto. No se convierte un sobrevuelo en impacto.
- No se modificaron el catálogo probabilístico, las masas, la física orbital ni los criterios narrativos.

## 4. Prueba de regresión añadida

En `juego/pruebas/prueba_cinematica_fases.gd`:
- Se posiciona la cámara como al final de la fase del sistema joven.
- Se cambia a la fase de impacto reproduciendo el orden real de preparación/transición.
- Se verifica que la pose heredada difiere de la prevista.
- Se verifica que la dirección calculada y el punto final de la trayectoria coinciden con el eje de visión previsto (producto punto > 0,999).
- Se eleva la comprobación de alineación efectiva en el instante previo al contacto de 0,90 a 0,98.

## 5. Commits del lote

| SHA corto | Cambio |
|---|---|
| `7c7e1f0` | Calcular la dirección de impacto con la pose futura de cámara. |
| `8263ec3` | Añadir regresión para la pose heredada de la fase orbital. |
| `d1645aa` | Corregir inferencia de tipo Variant en el test (Godot trata advertencias como errores). |
| `e97d0db` | Derivar tiempos de cámara de las constantes de fase. |
| `62d0f6e` | Verificar también que el punto final del impactor queda alineado con la cámara. |

## 6. Validación

- Workflow anterior `52160152235` — success sobre SHA `0747528...`; valida la versión anterior del arreglo de penetración, no los cambios de esta bitácora.
- Workflow `52164905057` — failure sobre SHA `8263ec3...`. Falló al cargar el test por una advertencia de inferencia de tipo Variant en la nueva variable `progreso_contacto`; la suite de pruebas no llegó a ejecutarse. La línea se corrigió declarando el tipo `float` explícitamente.
- Workflows intermedios `52165055086` y `52165089495` fueron cancelados por nuevos pushes mientras se actualizaba el test.
- Workflow `52165093817` — ejecutándose sobre SHA `62d0f6e...` en la última consulta. Debe confirmarse el resultado completo y revisar el artefacto visual antes de declarar el bloque validado.

**Aún no se ha demostrado** con esta bitácora que la corrección final haya pasado CI ni que todas las semillas/eventos produzcan impactos legibles. La prueba del PO en Windows/Radeon y Moto G54, escucha real y rendimiento siguen pendientes.

## 7. Estado de documentación y coordinación

- Colmena de `main`: debe apuntar a esta auditoría y al SHA de validación final cuando el workflow termine.
- Colmena de PR #63: contiene los apartados extensos 14.144 (impactos/acreción) y 14.145 (Consola Admin), pero PR #63 continúa abierta/en borrador y no está integrada. No se trató su contenido como parte de `main`.
- Trello: AUD-053 continúa En progreso; actualizar con los commits y el resultado final de CI.
- PR #61, #62, #63, #65 y #67 siguen abiertas/en borrador; #66 está sustituida y no debe fusionarse. No se fusionó ni cerró ninguna PR.
- CISPPH y la biblioteca privada de referencias Spore se mantuvieron separados y sin cambios.

## 8. Próximos pasos

1. Confirmar que el workflow `52165093817` termina sobre `62d0f6e...`.
2. Si pasa, inspeccionar las capturas del impacto y el artefacto de 16 cuadros del mismo SHA; si falla, corregir la causa antes de continuar.
3. Actualizar esta bitácora, el plan main, Colmena y Trello con el resultado real.
4. Probar múltiples semillas que seleccionen impacto, encuentro cercano y ausencia de gran colisión; no confundir un sobrevuelo intencional con un impacto fallido.
5. Continuar los lotes pendientes de localización y auditoría/perfilado sin migración masiva a Rust.
6. Mantener 010B y Entrada 011 bloqueadas hasta la aceptación expresa del PO de 010A.
