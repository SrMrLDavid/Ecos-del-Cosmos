<!-- Snapshot histórico de auditoría/diseño. Fuente exacta: docs/auditorias/RECONCILIACION_CAUSA_CIERRE_AUDIO_PR54_PR61_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e8bdb6eb035301997f348b71be6982a2c0f63580. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Reconciliación de la causa raíz del cierre de audio: PR #54 frente a #61

**Fecha:** 2026-12-21  
**Proyecto:** Ecos del Cosmos  
**Estado:** revisión documental/estática ampliada; no ejecución propia ni aceptación PO.

## 1. Fuentes comparadas

- PR #54: `docs/diagnosticos/audio_cierre_20261219/README.md`, reproductor mínimo y los informes Claude A/B.
- PR #61: `docs/reportes/2026-12-18_ORIGIN001-010A.6.1-audio-shutdown.md`, `docs/reportes/2026-12-20_ORIGIN001-010A.6-integracion-global.md`, `juego/scripts/nucleo/sonido.gd`, `juego/pruebas/prueba_audio.gd`, `juego/default_bus_layout.tres` y pruebas/workflows relacionados.

## 2. Causa raíz documentada en PR #54

El informe Claude A identifica una causa más específica que la hipótesis inicial de streams/reproductores:
1. El autoload `Cargador._ready()` llama `Sonido.preparar()` y `precargar_efectos()` lanza tareas `WorkerThreadPool` con lambdas.
2. La prueba de audio vuelve a llamar `Sonido.preparar()`.
3. La segunda preparación borra `_pre_tareas` antes de que las tareas de la primera llamada hayan terminado.
4. Se pierden los identificadores de las tareas en vuelo y `_exit_tree()` ya no puede esperarlas.
5. En Godot 4.7.2, el reproductor mínimo sin audio reproduce el aborto 134 con lambda no esperada; método o método con `bind` sin esperar termina 0. Una lambda esperada también termina 0.

El informe registra una corrección mínima experimental: hacer idempotente `precargar_efectos()` con una guarda antes de limpiar/recrear tareas. En su copia temporal, la guarda sola produjo rc=0 y Fallos=0 en 3/3 ejecuciones. También documenta que cambiar lambdas por métodos estáticos con `bind` funcionó por separado. No afirma haber subido esos cambios desde Claude.

**Importante:** la explicación interna exacta del motor (destrucción de Callable/singleton y mutex) permanece como hipótesis; el diferencial lambda/método y la pérdida de IDs son la evidencia experimental reportada.

## 3. Qué implementa PR #61

El parche de #61 incorpora defensa en profundidad:
- `_precarga_iniciada` impide repetir la precarga y perder identificadores.
- Las dos tareas de síntesis se pasan de lambda a métodos estáticos con `bind`.
- `_exit_tree()` espera tareas y limpia referencias.
- Se añaden buses declarados en `default_bus_layout.tres`, bancos de voces con bus fijo, fundidos por bus y cierre explícito del arnés de prueba.
- `prueba_audio.gd` vuelve a llamar `Sonido.preparar()` y comprueba que los identificadores de precarga se conservan.

La evidencia del reporte de PR #61 declara que en el SHA `8ca05be029abcc0e2c9a221c8e311f17ad1a24e7` la CI Godot 4.7.2 #50570018140 terminó success; el test de audio reportó Fallos:0 y código 0. También informa de seis capturas virtuales. Esto es evidencia histórica atribuida a ese SHA y al reporte, no validación propia de esta auditoría ni evidencia del HEAD actual, Windows, Android o hardware objetivo.

## 4. Reconciliación técnica y de alcance

- La causa probada es la pérdida de identificadores de tareas de WorkerThreadPool, causada por preparación no idempotente en un contexto de doble llamada; no es un fallo de AudioServer/buses.
- La sustitución de lambdas por Callables de método con `bind` evita la clase de aborto observada en el reproductor mínimo y hace más explícita la captura de datos de tareas.
- Los buses adicionales y el sistema de voces/fundidos son una ampliación arquitectónica separada. Pueden tener utilidad para control de capas, pero no deben describirse como necesarios para corregir el aborto 134.
- La limpieza del arnés de prueba es importante para no confundir fugas/recursos retenidos con la causa raíz.
- La CI no debe aceptar el código 134 como advertencia; el contrato de aceptación citado por Claude exige código 0. La ejecución documentada de #61 afirma que el test de audio terminó 0.
- No hay base para concluir que la escucha, mezcla, panoramización o calidad orgánica del audio final estén aceptadas. La prueba usa audio Dummy y no escucha los OGG.

## 5. Estado y pendientes

**Conclusión:** la documentación de #54 corrige/refina la hipótesis inicial y #61 parece implementar tanto el arreglo mínimo (idempotencia) como una defensa adicional (métodos con bind), además de cambios de arquitectura de buses. La cadena reporta una CI limpia en un SHA concreto. No se declara aceptado el subsistema.

Pendiente:
1. Revisar el resto del código de #61 y workflow para confirmar que cualquier salida no nula/134 falla estrictamente.
2. Verificar los checks y el HEAD actual de #61/#62 y su relación de commits.
3. Confirmar el comportamiento en una ejecución actual de Godot 4.7.2; no se ha ejecutado en este turno.
4. Prueba de cierre real en Windows y PC Radeon objetivo, además de Moto G54 si disponible.
5. Escuchar los siete OGG y revisar diseño sonoro con el PO.
6. Confirmar que no hay regresión en carga, cambios de escena, pausa, música/ambiente y bancos de voces.

## 6. Conexiones

Relacionar con:
- PR #54 (diagnóstico reproducible e informes independientes).
- PR #61 (implementación/CI de la cadena 010A.6.1).
- PR #62 (revisión renderizada posterior).
- AUD-001, AUD-020, AUD-055 y tarjetas de audio/aceptación que correspondan.
- `docs/COLMENA.md` §14.68 y el informe general de diffs #39/#54/#61/#62.

No se modificó código, `main`, configuración del proyecto ni ninguna rama de implementación. No se fusionó ningún PR.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.68. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
