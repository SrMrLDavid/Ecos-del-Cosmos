<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_PR54_REVISION_INDEPENDIENTE_Y_AUDIO_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f40c5353090cf8a8a64e313dd40b6b48f22b5154. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de la revisión independiente PR #54 y corrección técnica de audio — 20-dic-2026

**PR #54:** Claude, revisión independiente de 010A.6.  
**Base:** PR #53 / rama 010A.6 de ChatGPT.  
**Estado:** abierto/en borrador, sin cambios de código; incluye dos informes técnicos y un diagnóstico reproducible.

## 1. Hallazgo técnico de audio

El informe Claude A identifica una condición de carrera/uso incorrecto de tareas en WorkerThreadPool:
- se programaban tareas GDScript con lambdas/Callables que no garantizaban una finalización observable;
- la inicialización podía repetirse y limpiar el registro de tareas antes de que todas terminaran;
- el cierre del nodo podía ocurrir con tareas pendientes, provocando el aborto/exit 134 que el CI anterior trataba como warning.

Claude aporta un proyecto mínimo reproducible y recomienda hacer la precarga idempotente y esperar tareas antes de liberar el nodo.

### Estado posterior en PR #61

Se verificó la rama de PR #61:
- sonido.gd usa guardia _precarga_iniciada para que Sonido.preparar() no programe de nuevo la precarga;
- las tareas usan métodos estáticos (_tarea_efecto, _tarea_ambiente) y Callable con argumentos;
- _exit_tree() espera a que el grupo de tareas termine antes de liberar el nodo;
- prueba_audio.gd llama a Sonido.preparar() dos veces y verifica que los IDs precargados no cambien; los fallos devuelven código 1.

La CI #50570018140 terminó correctamente sobre el commit 8ca05be029abcc0e2c9a221c8e311f17ad1a24e7. El HEAD actual de PR #61 es 59a3800b480e20aabc944e340af8fc42be10bf60, dos commits por delante; la comparación confirma que esos dos commits solo modifican documentación (COORDINACION_CHATGPT_010A_010B.md, PROCESO_ACEPTACION_Y_PAQUETE_010A.md y reportes), sin cambios de código. Por tanto, la CI valida el mismo código, aunque el HEAD documental no volvió a ejecutar checks.

**Límite:** esto valida el cierre técnico del arnés Linux/headless/Dummy, no la calidad auditiva, mezcla, espacialización ni escucha en PC/Moto g54.

## 2. Hallazgos de dirección visual (Claude B)

El informe visual señala, en la versión examinada:
- botones demasiado rectangulares/planos para la identidad artesanal buscada;
- logo y acentos neón demasiado saturados;
- célula con brillo/transparencia excesiva;
- botón «Salir» con riesgo de solaparse con el pie;
- jerarquía y composición que necesitan una dirección propia más cohesionada.

Estos puntos deben contrastarse con la línea artesanal de PR #39 y la revisión renderizada de PR #61/#62. No son defectos confirmados del HEAD actual hasta inspeccionar sus capturas correspondientes; se conservan como observaciones históricas del estado revisado por Claude.

## 3. Incidente de escritura directa en main

El historial de GitHub registra dos pares de commits directos a main, todos con autor/committer SrMrLDavid:
- 77345ba: añadió temporalmente docs/reportes/2026-12-19_CLAUDE_A_informe-tecnico-audio-cierre.md; 1f4bba7 lo revirtió.
- d64ed28: añadió docs/GUIA_PRUEBA_PO_010A.md (178 líneas); adb730f lo retiró seis minutos después con mensaje de reversión accidental y conservó la guía en la rama PR #62.

No se modificó código de juego en esos cuatro commits y ninguno de los dos documentos permanece en el árbol actual de main. La API registra la cuenta del usuario como autor/committer; no se puede determinar desde el historial si fueron acciones manuales o automatizadas. El episodio refuerza la conveniencia de protección de rama, pero no autoriza a cambiar configuración.

## 4. Recomendaciones

1. Mantener la solución técnica de PR #61 como referencia, sin copiar el código experimental de PR #53/#54 por separado.
2. Conservar los informes de Claude como revisión independiente; no confundir su diagnóstico con aceptación del PO.
3. Comparar visualmente las observaciones de Claude B con PR #39 y capturas de PR #61/#62.
4. Evaluar con el PO si desea activar protección de main (PR obligatoria, bloqueo de pushes directos, checks requeridos). No cambiar configuración sin autorización.
5. Mantener separadas tres puertas: cierre técnico del arnés, aprobación artística/auditiva y validación física en hardware.

## 5. Estado

El fallo de inicialización/cierre de audio identificado por Claude A está corregido en la línea de código PR #61 y su CI histórica pasó. El audio no está aprobado artísticamente. Los hallazgos visuales requieren comparación con capturas actuales. La protección de main es una decisión pendiente del PO.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.47. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
