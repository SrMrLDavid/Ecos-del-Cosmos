<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/REVISION_AMPLIADA_PAQUETE_Y_CAPTURAS_PR62_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: a8b2ea3dea148a75d63e18ade5004c0d7f4e0f86. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión ampliada del paquete de aceptación y capturas PR #62

**Fecha:** 2026-12-21  
**Rama:** `chatgpt/ORIGIN001-010A6.2-revision-visual-cinematica-20261220`  
**Base declarada:** HEAD de PR #61.  
**Estado:** inspección estática ampliada; no ejecución propia, no aceptación PO.

## 1. Workflow de paquete fuente

Se leyó completo `.github/workflows/010a-package-review.yml` en `refs/pull/62/head`.

Verificado en el workflow:
- Descarga Godot 4.7.2 y comprueba SHA-256 del binario.
- Importa el proyecto exacto.
- Ejecuta contratos de apertura/microcinemática, detector de entrada y batería de pruebas funcional/UI.
- Ejecuta diagnóstico estricto de recursos/cierre en navegación, pantalla, pausa y menú.
- La validación de audio no oculta el código 134: usa `set -u`, registra el código de salida y falla si hay timeout, aserciones no cero, falta el mensaje Fallos:0 o el proceso termina con cualquier código distinto de cero.
- Verifica que el checkout coincida con el SHA del evento, crea un paquete solo de fuentes, excluye cachés/capturas y produce SHA-256 del ZIP.

Esto confirma que el workflow está diseñado para fallar ante cierre anómalo de audio; no prueba que haya pasado en el HEAD actual. La prueba reportada por #61 pertenece a un SHA concreto anterior de la cadena.

## 2. Captura de apertura y primera división

### Apertura
`captura_apertura_visual.gd` abre la escena real `inicio.tscn`, usa semilla 731 y avanza el proceso hasta marcas temporales para capturar imágenes y estado interno de cámara/fases/raíces/transiciones. Se conserva evidencia diagnóstica incluso cuando una captura no supera la validación. Es un arnés visual útil, pero la inspección de fotogramas no sustituye juicio del PO sobre continuidad, emoción, claridad o dirección artística.

### Microcinemática
`captura_microcinematica_visual.gd` abre `origen.tscn`, cambia el detector a modo táctil simulado y prepara el estado de división para capturar la secuencia. Punto importante: el arnés asigna directamente `simulacion.divisiones = 1` y llama `escena._hijas()` para construir las dos hijas. Por tanto, la captura revisa el integrador visual y sus estados UI/cámara alrededor de dos hijas preparadas; **no demuestra que la acción real de división, su validación biológica, herencia, autonomía ni contribución al linaje funcionen de extremo a extremo**.

## 3. Microbios: variación visual individual

PR #62 añade escala y pigmento por individuo generados con el RNG del parche, más getters y pruebas de determinismo/variación. Es un avance visual reproducible y de bajo coste de nodos, pero el código leído no demuestra selección natural, herencia entre generaciones, adaptación ambiental ni comportamiento autónomo. No debe registrarse como evolución biológica completa.

## 4. Cinemática: límites de aceptación

El informe de #62 declara 13 marcas temporales para la apertura, capturas a 1280×720 y pruebas de continuidad. La evidencia sigue siendo CI virtual. La observación del PO de que el impacto necesita fragmentación, transferencia/acreción de material, remodelación de silueta/corteza y enfriamiento legible permanece vigente. Carriles orbitales y fondo estelar no sustituyen esos criterios.

El parche de cinemática contiene el uso de `TorusMesh.radial_segments`, que está asociado al fallo de importación/paquete Godot 4.7.2 reportado para #62. El workflow no debe considerarse superado mientras ese fallo del HEAD no se corrija y se repita.

## 5. Veredicto

- El workflow de paquete tiene controles estrictos razonables y no transforma código de salida 134 en éxito.
- Los arneses visuales aportan evidencia diagnóstica reproducible, pero parte del estado de división se construye manualmente para captura.
- La variación de microbios es fenotípica visual, no prueba de evolución.
- No hay aceptación PO, pruebas físicas en hardware objetivo ni demostración completa de evolución/división autónoma.
- PR #62 sigue sin ser candidata aceptada mientras persista el fallo de Godot 4.7.2.

## 6. Conexiones

Conectar con:
- PR #62 y PR padre #61.
- Informe general de diffs #39/#54/#61/#62.
- Informe de reconciliación de audio #54/#61.
- Observaciones PO sobre evolución, descendencia, colisión/acreción y órbitas.
- Tarjetas de aceptación 010A, cinemática, microbios y evolución.

No se modificó código, ramas de implementación ni `main`; no se fusionó PR.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.69. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
