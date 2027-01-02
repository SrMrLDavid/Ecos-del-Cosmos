# INV-04I — Revisión del registro CI #288 y seguimiento de limpieza de recursos

> Fecha: 02-ene-2027
> Repositorio: `SrMrLDavid/Ecos-del-Cosmos`
> PR: #70, rama `auditoria/inventario-integracion-recursos-2026-12-29`
> Commit examinado: `9868f24e6154a92b4891f9b9e3ef8460fe06e980`
> Run: #288 / `53236374844`; job `validate` / `164861263938`
> Alcance: lectura del resumen de ejecución y del registro completo del job. No se modificó runtime.

## 1. Resultado de ejecución

El run #288 terminó con `status=completed`, `conclusion=success`. El job `validate` también terminó con `success`. Los 20 pasos ejecutados o de cierre aparecen completados con éxito; la descarga de Godot se omitió porque la caché fue restaurada correctamente.

Pasos principales confirmados:
- Importación de recursos y tabla de traducciones.
- Pruebas de cinemática, idioma y controles.
- Smoke test de arranque.
- Instalación del renderer de software.
- Capturas de apertura, menú, opciones, Protocélula, administración, pausa, carga, cuatro dioramas y primera división.
- Verificación de 50 PNG.
- Construcción, integridad ZIP, SHA-256, extracción, reimportación y pruebas seleccionadas del paquete fuente.

Esto certifica el resultado del workflow en Ubuntu 24.04, Godot 4.7.2 y renderer software Compatibility. No certifica ejecución en Windows, AMD Radeon HD 4300/4500, Android, consola ni escucha humana.

## 2. Mensajes de traducción al comienzo de importación

En el paso `Import game resources and translation table` aparecen errores iniciales al intentar abrir:
- `res://localizacion/ecos_del_cosmos.es.translation`
- `res://localizacion/ecos_del_cosmos.en.translation`
- `res://localizacion/ecos_del_cosmos.zh_CN.translation`

Los mensajes aparecen antes del inicio visible de `first_scan_filesystem` y se repiten durante el arranque del importador. Más adelante, el registro muestra la carga completada de los tres recursos remapeados. El paso termina con éxito y los tests de idioma pasan.

**Lectura prudente:** el orden observado es compatible con intentos de cargar recursos generados antes de que la importación haya terminado de producirlos, seguidos por carga correcta. El log no demuestra un fallo persistente de traducciones, pero tampoco justifica ocultar los mensajes. Conviene comprobar una importación limpia desde cero y separar los mensajes esperables del primer escaneo de cualquier carga prematura desde autoload/escena.

## 3. Errores intencionales de pruebas negativas

Durante `prueba_persistencia.gd` aparecen:
- `Decompression failed.`
- `Could not create directory: '/proc/no_se_puede_escribir'.`

En el mismo bloque se registran comprobaciones satisfactorias de que un archivo corrupto produce un error claro, una ruta no escribible no permite guardar y la operación no reemplaza una ranura ocupada sin confirmación. Estos mensajes son coherentes con casos negativos deliberados; no se deben contabilizar como fallos inesperados de la suite.

También aparecen avisos de IDs inexistentes y materiales desconocidos en pruebas que comprueban que la API responde de forma legible. No se deben suprimir sin preservar la cobertura negativa.

## 4. Recursos pendientes al cerrar procesos

Se detectaron mensajes de limpieza en procesos concretos:

| Contexto del log | Mensaje | Interpretación |
|---|---|---|
| Tras el bloque de prueba de perfil de entorno/HDRI, que termina con `Fallos: 0` | 1 instancia ObjectDB y 1 RID de tipo `RendererSceneCull::Instance` | La prueba funcional pasó, pero el proceso cerró con al menos un objeto/instancia de render sin liberar. |
| Tras las capturas de carga y cuatro dioramas | 5 instancias ObjectDB y 2 recursos aún en uso | Incidencia de cierre del proceso de captura; no invalida por sí sola las PNG, pero requiere localizar referencias retenidas. |
| Tras la captura de microcinemática | 6 instancias ObjectDB y 2 recursos aún en uso | Segundo contexto de captura con recursos pendientes. La prueba reporta `fallos=0`, pero no una limpieza perfecta. |

No se debe atribuir todavía cada fuga a una línea o recurso específico: el log estándar no incluye el detalle de objetos que ofrecería una ejecución con `--verbose` en el cierre. Tampoco se puede concluir que haya una fuga acumulativa durante una sesión normal; cada comando de CI se ejecuta como proceso independiente.

### Seguimiento técnico propuesto

1. Repetir de forma aislada la prueba de perfil HDRI con `--verbose` y capturar el cierre para identificar el objeto y RID.
2. Ejecutar por separado `captura_carga_visual.gd` y `captura_microcinematica_visual.gd` con diagnóstico de cierre detallado.
3. Revisar ciclos de vida de `WorldEnvironment`, cielos/texturas HDR, viewport, cámaras, nodos temporales y recursos retenidos por variables estáticas o señales.
4. Corregir únicamente cuando la traza identifique un propietario y una liberación segura; no introducir `free()` indiscriminados ni ocultar mensajes.
5. Añadir una verificación de limpieza o una tolerancia documentada solo después de distinguir fugas reales de objetos globales retenidos por el motor.

## 5. Avisos del entorno CI

El renderer software informa que no puede cambiar V-Sync. Es coherente con el entorno virtual/llvmpipe y no es una medición de la GPU del usuario.

Node también emite advertencias de dependencias obsoletas (`punycode` y `url.parse()`) durante acciones auxiliares del workflow. No son errores de Godot ni fallos del juego; su mantenimiento corresponde a las dependencias de las acciones/entorno CI.

## 6. Límites y decisiones

- No se modificó ningún script, escena, recurso, configuración de proyecto ni workflow.
- No se cambió `main`, no se fusionó ni se cerró la PR #70.
- CI #288 queda registrado como aprobado, con avisos de traducción de arranque y limpieza pendientes.
- Las pruebas de audio siguen usando Audio Dummy: los valores RMS y estructurales no sustituyen una escucha humana.
- La evidencia visual permanece limitada a 1280×720 y renderer software Compatibility.

## 7. Próximo paso

Investigar las tres familias de cierre (HDRI, capturas de carga/dioramas y microcinemática) con trazas detalladas, y revisar la secuencia de importación/localización desde un caché limpio. En paralelo, continuar el cruce de módulos recuperables con el flujo jugable sin reactivar carpetas completas ni cambiar runtime hasta disponer de una propuesta y pruebas acotadas.

## 8. Contraste estático de los tres scripts de prueba implicados

Se leyeron los scripts fuente que aparecen asociados temporalmente a los avisos:

- `prueba_perfil_entorno_planetario.gd` instancia `Environment.new()`, `DirectionalLight3D.new()` y `PerfilEntornoPlanetario.new(catalogo)`, realiza las comprobaciones y llama a `quit()`. No se observa una liberación explícita de los nodos creados antes de salir. Es un candidato concreto para investigar el aviso ObjectDB/RID posterior a esa prueba; no se declara causa demostrada.
- `captura_carga_visual.gd` instancia `carga`, genera las capturas y termina con `carga.free()` seguido de `quit()`, sin esperar fotogramas adicionales tras liberar la escena. Esto es un candidato para investigar los avisos de cierre del proceso de dioramas/carga.
- `captura_microcinematica_visual.gd` ya intenta una limpieza más extensa: hace `queue_free()` de la escena, espera dos fotogramas, detiene reproductores, limpia cachés y libera el nodo de audio. Aun así, el proceso registra objetos/recursos pendientes. Por tanto, no basta con recomendar genéricamente «añadir queue_free»; hace falta una traza detallada para identificar qué referencias sobreviven.

Este contraste permite priorizar el diagnóstico sin cambiar los scripts. La prueba HDRI es el candidato más directo para una primera reproducción aislada. Después deben compararse los cierres de ambos scripts de captura con `--verbose` y, si hace falta, con instrumentación temporal separada en una rama de trabajo apropiada.
