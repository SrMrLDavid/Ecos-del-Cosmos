# Auditoría y corrección de alineación de cámara en el impacto — main (27-dic-2026)

**Estado:** corrección implementada en `main`; CI y revisión de capturas automatizadas superadas sobre el SHA exacto `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`. No es aceptación de 010A.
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
- Workflow `52165093817` — **success** sobre SHA `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`. Importación, ocho pruebas dirigidas, smoke test, render Compatibility, captura y subida de artefacto completados.
- Log: `APERTURA_EVENTO_COSMICO: semilla=741 evento=impacto_protoplanetario`; `APERTURA_VISUAL_OK: 16 capturas 1280x720; 1995 fotogramas renderizados`; `RESULTADO apertura fallos=0`. Las suites de prueba registraron `RESULTADO fallos=0`.
- Artefacto visual: [17998590444](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52165093817), 16 capturas, 2.911.998 bytes; SHA-256 del ZIP `a3ddf78a7052b939df29cb5aa1b78b660cd627275e474342d4d7dedd95d35f34`.
- Revisión manual de capturas del artefacto: `23.0` muestra la aproximación; `24.45` muestra el impactor superpuesto en el hemisferio visible; `24.5` muestra la fractura y fragmentación; `26.0` muestra el remanente y los restos dispersos. La secuencia ya no presenta el paso por detrás observado en la incidencia original para la semilla 741.
- La inspección también confirma el límite visual: la destrucción es estilizada y acotada; los fragmentos no equivalen a una simulación física completa ni resuelven aún el destino detallado del impactor.

**Aún no se ha demostrado** que todas las semillas/eventos produzcan impactos legibles. La prueba del PO en Windows/Radeon y Moto G54, escucha real y rendimiento siguen pendientes.

## 7. Estado de documentación y coordinación

- Colmena de `main`: debe apuntar a esta auditoría y al SHA de validación final cuando el workflow termine.
- Colmena de PR #63: contiene los apartados extensos 14.144 (impactos/acreción) y 14.145 (Consola Admin), pero PR #63 continúa abierta/en borrador y no está integrada. No se trató su contenido como parte de `main`.
- Trello: AUD-053 continúa En progreso; actualizar con los commits y el resultado final de CI.
- PR #61, #62, #63, #65 y #67 siguen abiertas/en borrador; #66 está sustituida y no debe fusionarse. No se fusionó ni cerró ninguna PR.
- CISPPH y la biblioteca privada de referencias Spore se mantuvieron separados y sin cambios.

## 8. Próximos pasos

1. Probar múltiples semillas que seleccionen impacto, encuentro cercano y ausencia de gran colisión; no confundir un sobrevuelo intencional con un impacto fallido.
2. Completar la ampliación del catálogo (asteroide/meteorito con cráter, lluvia de cuerpos menores, hit-and-run y disrupción) sin perder el determinismo.
3. Continuar la localización de HUD/pausa/diálogos y la auditoría/perfilado; no migrar masivamente a Rust.
4. Solicitar al PO la prueba física/auditiva en Windows/Radeon y Moto G54 cuando el bloque 010A esté listo para entrega.
5. Mantener 010B y Entrada 011 bloqueadas hasta la aceptación expresa del PO de 010A.


**Nota de importación:** el log de la primera inicialización limpia muestra mensajes `Cannot open file` para los tres `.translation` antes de que Godot complete el import. La etapa de importación posterior, las pruebas de idioma y el workflow completo pasan. Registrar como ruido de primer import a revisar, no como fallo de la corrección de cámara.
