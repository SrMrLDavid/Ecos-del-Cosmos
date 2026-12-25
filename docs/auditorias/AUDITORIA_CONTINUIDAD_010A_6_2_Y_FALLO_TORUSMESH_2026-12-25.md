# Auditoría de continuidad 010A.6.2 y corrección de TorusMesh — 25-dic-2026

**PR evaluada:** [#62 — 010A.6.2, revisión renderizada](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/62).  
**Rama evaluada:** `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`.  
**Rama de este informe:** `docs/documento-colmena-auditoria-20261220`.  
**Alcance:** reconstrucción del head vigente, revisión de la evidencia CI, diagnóstico del fallo de empaquetado, corrección acotada en la rama de PR y seguimiento de CI. No se fusiona nada ni se toca `main`.

[Documento Colmena](../COLMENA.md) — §14.127.

## 1. Cadena de trabajo y estado de aceptación

PR #62 es hija de PR #61, que a su vez continúa la cadena reconciliada desde PR #60. #62 sigue abierta y en borrador, con base `chatgpt/ORIGIN001-010A6.1-audio-sobre-PR60-corregido-20261220`. Su head previo a la corrección era `3833f25f2619e2467560fdba80bf8ec293d66744`; el head corregido es `1026faf5b7d56404571c13288be01ac642357c8f`.

PR #62 modifica 14 archivos: dos workflows, documentación de coordinación/guía/proceso/informe, cuatro arneses/pruebas y dos scripts de la etapa celular más el script de cinemática. No se modifica `main`. La puerta 010A no está aceptada y 010B sigue bloqueada hasta la prueba del PO sobre un paquete exacto y su aceptación expresa.

## 2. Fallo reproducido en el paquete fuente

La ejecución de empaquetado anterior [run 50663620548](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50663620548) terminó en fallo durante el paso «Run opening and microcinematic contract tests», después de importar el proyecto correctamente.

El registro mostró:
- `Invalid assignment of property or key 'radial_segments' ... on a base object of type 'TorusMesh'` en `juego/scripts/vista/cinematica_inicio.gd:251`.
- La prueba de fases falló después al comprobar que los cuerpos orbitales permanecían registrados, porque la excepción interrumpió la construcción de los planetas.
- Se reportaron asignaciones RID y objetos del renderer Dummy sin liberar al salir del proceso que había sufrido la excepción. No se consideran una fuga confirmada independiente hasta repetir la prueba sin la excepción inicial.

## 3. Verificación de API y corrección aplicada

La documentación oficial de Godot 4.x para `TorusMesh` enumera `inner_radius`, `outer_radius`, `ring_segments` y `rings`; no enumera `radial_segments`. Fuente: https://docs.godotengine.org/es/4.x/classes/class_torusmesh.html.

Se corrigió únicamente la asignación del carril orbital en `juego/scripts/vista/cinematica_inicio.gd`:
- Antes: `anillo.radial_segments = 96`.
- Después: `anillo.ring_segments = 96`.

Commit: `1026faf5b7d56404571c13288be01ac642357c8f`. La modificación está en la rama de PR #62, no en `main`. No se cambió la cantidad de segmentos, el radio, la orientación, la órbita ni el diseño visual.

## 4. CI activada sobre el head corregido

Tras el commit se iniciaron tres workflows sobre el mismo SHA:
- [Godot 4.7.2 headless checks — run 51800065764](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51800065764).
- [ORIGIN 001 rendered visual review — run 51800065793](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51800065793).
- [ORIGIN 001 010A source review package — run 51800065830](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/51800065830).

En la última consulta de este informe:
- El import de Godot 4.7.2 concluyó con éxito en los tres workflows.
- Las pruebas dirigidas de apertura/microcinemática y detección de entrada concluyeron con éxito en el workflow headless y en el workflow de paquete.
- La batería funcional/UI del workflow headless y del paquete seguía ejecutándose.
- La revisión renderizada había terminado la importación y estaba pendiente de las capturas.
- Diagnósticos estrictos, audio estricto, empaquetado y subida del artefacto aún no habían concluido.

**No se declara verde la CI completa ni se presenta todavía un ZIP para el PO.** Deben actualizarse este informe y la Colmena con los resultados finales, incluyendo SHA, artefacto, hash y limitaciones.

## 5. Revisión de límites y riesgos

- Las capturas renderizadas usan Ubuntu/Xvfb/Mesa a 1280×720; no prueban la Radeon HD 4300/4500, Windows ni Moto G54.
- El arnés táctil simula un evento; no certifica pantalla táctil física ni multitáctil.
- El audio headless con driver Dummy valida cierre/contratos, no la calidad auditiva. Sigue pendiente escucha real.
- La guía del PO identifica correctamente que la entrega prevista es código fuente y no un ejecutable Windows/APK verificado.
- La revisión de la apertura no canoniza su historia ni diálogos.
- La etapa jugable sigue siendo la protocélula; las etapas posteriores no deben describirse como implementadas.

## 6. Próximas acciones de auditoría

1. Esperar los tres workflows del SHA corregido y leer el resultado final de cada job.
2. Si aparece otro fallo, recuperar el log del job y corregirlo en la misma rama de PR #62 con un cambio acotado; no modificar `main`.
3. Si la batería completa pasa, verificar diagnósticos de recursos y cierre estricto de audio.
4. Inspeccionar las capturas del artefacto visual, no solo su estado de CI.
5. Si el workflow de paquete termina correctamente, verificar que el ZIP, el manifiesto, el SHA-256 y el resumen correspondan exactamente al head final.
6. Actualizar la guía y el informe de entrega con el SHA exacto. Solo entonces ofrecer el paquete al PO.
7. Mantener 010B bloqueada hasta la aceptación expresa del PO.

## 7. Veredicto provisional

Se identificó y corrigió una incompatibilidad real de API de Godot 4.7.2 que bloqueaba la prueba de órbitas y el empaquetado. Las pruebas dirigidas ya pasan sobre el head corregido. La batería completa, el render, el cierre de audio y el ZIP siguen pendientes de resultado. **010A continúa sin aceptación.**
