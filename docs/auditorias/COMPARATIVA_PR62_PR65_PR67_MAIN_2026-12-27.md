# Comparativa de integración — PR #62, #65, #67 y main

**Corte:** 28-dic-2026 UTC / noche local del 27-dic. **Propósito:** registrar qué se conservó, qué se portó selectivamente y qué no se debe perder. Ninguna PR se fusiona por este informe.

## PR #62 — 010A.6.2 revisión renderizada

- Rama/HEAD inspeccionada: `fb8315626f5396ea8c324c5870e4b14f566e598f`; PR permanece abierta.
- Sus documentos de coordinación, guía PO, protocolo de aceptación y dos informes de observaciones se incorporan a `docs/` como memoria histórica con addenda actuales.
- Sus arneses `captura_apertura_visual.gd`, `captura_microcinematica_visual.gd`, `captura_revision_visual.gd` y `captura_carga_visual.gd` están presentes en main. Antes solo se ejecutaba la captura de apertura; el workflow ampliado ejecutará las cuatro familias y exigirá 50 PNG 1280×720.
- La rama #62 genera varios impactores secuenciales con `formacion["masas"]` y `t_llegada`, pero los diccionarios visuales de proyectil no incluyen una masa individual para el modelo físico y no se encontró un cálculo agregado por colisión. No se copia como física validada; se conserva como referencia de puesta en escena.
- Su workflow de paquete se reemplaza por el flujo integrado de main: archivos no ignorados, documentación, manifiesto, checksum, extracción e importación de verificación. Las carpetas excluidas permanecen en el repositorio.

## PR #65 — consola de administración

- Rama/HEAD inspeccionada: `604b121ed78c6b949c911c22c8beb33191af53d3`; PR permanece abierta.
- `consola_admin.gd`, `prueba_consola_admin.gd` y `escena_celula.gd` son idénticos en main y PR #65: el contenido ya fue portado a main, sin fusionar la PR.
- Riesgo detectado: el autoload construía y mostraba el botón Admin también en builds de distribución cuando la escena estaba en `admin_objetivo`. Se añade compuerta `OS.is_debug_build()` o variable explícita `ECOS_ADMIN_TOOLS=1`; en build normal no se crea UI ni se procesan entradas. CI usa el override solo para capturar la consola de desarrollo.
- El modo de pruebas sigue bloqueando guardados normales para proteger partidas.

## PR #67 — formas planetarias, eventos y colisión

- Rama/HEAD inspeccionada: `008d9b05af8053dcb47027e43d99e7274ce22c26`; PR permanece abierta.
- `formas_planeta.gd` y `catalogo_eventos_cosmicos.gd` son idénticos en main y PR #67. La prueba `prueba_cinematica_fases.gd` en main es más extensa que la versión de PR #67.
- Main selecciona el cuerpo de mayor masa como impactor principal, mantiene el resto del sistema joven en órbitas diferenciadas y añade un único proyectil a la secuencia de choque. `ModeloColisionCosmica.calcular_reparto` recibe `masa_objetivo` y `[masa_impactador]`.
- El modelo matemático admite una lista de varias masas (la prueba pura usa más de una), pero la escena no pasa todavía todas las masas de `formacion`. `proyectiles` es una colección y el animador itera sobre ella, pero en main solo se agrega el impactor principal.

## Estado real de la cinemática

- Hay dos cuerpos participantes en el impacto actual: el objetivo y un impactor principal. No es correcto llamarlo una colisión multicuerpo completa.
- La CI visual confirma contacto y eyección breve; el planeta queda casi intacto tras el evento. El modelo aún no produce una destrucción planetaria de gran escala ni un nuevo mundo compuesto por materiales de todos los participantes.
- La reacreción visual actual es limitada. El número de satélites calculado por el modelo de colisión no gobierna todavía la creación de lunas derivadas de los restos; las lunas del sistema joven proceden de los datos de formación.
- El diseño completo de múltiples cuerpos, conservación de masa/composición, destinos de fragmentos (lunas/anillos/asteroides/cometas) y evolución geológica/biológica del remanente queda planificado para ORIGIN 002. El objetivo visual del PO se conserva; no se copia la estética voxel del vídeo.

## Decisiones

1. No fusionar PR #62/#65/#67 ni cerrar sus ramas históricas.
2. Portar documentos de #62 como memoria y ejecutar sus capturas desde el workflow principal.
3. Mantener la consola #65 como herramienta de desarrollo, invisible por defecto en builds de distribución.
4. Mantener en main los avances #67 ya idénticos; diseñar multicuerpo como modelo agregado antes de portarlo.
5. No declarar 010A aceptada ni abrir 010B/Entrada 011 hasta que el PO pruebe el paquete exacto y lo acepte.


## Revisión visual del vídeo y de main — 28-dic-2026

El vídeo del PO se inspeccionó como referencia visual: muestra fragmentación de cuerpos planetarios, dispersión de material y un remanente. No se copian bloques ni assets. En la captura actual de main, el impactor toca el objetivo y aparecen fragmentos, pero el planeta permanece casi intacto; es una colisión de dos cuerpos, no una destrucción multicuerpo. La secuencia objetivo y sus pruebas quedan documentadas en `docs/DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md`.

La revisión de 50 PNG confirma que menú/opciones/pausa funcionan a 1280×720, pero siguen con paneles planos; la protocélula y las hijas son demasiado lisas/azules; la división se entiende, pero requiere animación de membrana/orgánulos más orgánica. No se declara terminado el estilo stop-motion ni el menú dinámico de universo.
