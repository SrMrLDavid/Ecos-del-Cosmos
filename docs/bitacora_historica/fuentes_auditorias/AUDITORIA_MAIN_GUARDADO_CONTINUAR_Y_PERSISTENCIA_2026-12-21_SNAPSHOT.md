<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_MAIN_GUARDADO_CONTINUAR_Y_PERSISTENCIA_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 586c93a7d23372ae018ca49b78778048a41d2b99. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de main: Continuar, guardado y persistencia frente a PR #5/#55

**Fecha:** 2026-12-21  
**Base inspeccionada:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Archivos:** `juego/scripts/nucleo/partida.gd`, `juego/scripts/vista/menu.gd`; contraste con PR #5 (E005 persistencia) y PR #55 (010A.3 menú/ranuras).  
**Método:** inspección estática; no se ejecutó Godot ni se alteraron partidas.

## 1. Comportamiento actual de Continuar en main

`menu.gd` implementa:
```gdscript
func _continuar() -> void:
    if not Partida.cargar(): _nueva(); return
    Cargador.ir_a("res://escenas/origen.tscn", true, "partida")
```

Si `Partida.cargar()` falla, llama a `_nueva()`. Esta función comprueba `Partida.hay_guardada()`; si existe el archivo principal o la copia, muestra un diálogo para empezar una nueva partida y reemplazar la anterior. No es una sustitución completamente silenciosa, pero desde el botón «Continuar» el error de lectura deriva a un flujo de nueva partida y permite que el usuario sobrescriba el estado que intentaba recuperar.

PR #18 introdujo históricamente este fallback; PR #55 lo corrige: el fallo de carga muestra un error, conserva los archivos y no transforma Continuar en Nueva partida. La corrección está en una PR abierta/borrador, no en main.

**Conclusión:** el defecto de flujo sigue presente en main. No asumir que la corrección de #55 está disponible para la build principal hasta que se integre y se valide.

## 2. Persistencia actual de main

`Partida` usa:
- una ruta principal `user://partida.json`;
- una copia `user://partida.bak`;
- un archivo temporal `user://partida.tmp`;
- `VERSION := 2`;
- serialización JSON sin sobre/checksum.

La escritura crea el temporal, pero no lo reabre ni verifica contenido/checksum antes de rotar archivos. Si existe principal, elimina la copia anterior, renombra principal a copia y renombra temporal a principal; no comprueba los códigos de retorno de `DirAccess.rename()`. La lectura intenta principal y copia, comprueba que el JSON sea diccionario y que tenga `semilla`, migra solo formatos anteriores a v2 y carga los campos.

Límites:
- no hay tres ranuras;
- no hay checksum para detectar corrupción accidental;
- no hay validación de esquema/campos por versión;
- no se bloquea explícitamente un formato futuro;
- no hay importación/exportación;
- no se confirma la escritura temporal mediante relectura;
- no se conserva un archivo dañado separado con su procedencia;
- no se prueba interrupción real del proceso/energía.

La copia `.bak` ofrece recuperación básica, pero no equivale al protocolo de persistencia de E005.

## 3. Diferencia con PR #5

PR #5 introduce arquitectura `Partida`/`Partidas` con tres ranuras, principal/`.bak`/`.tmp`, sobre versionado, SHA-256 de contenido normalizado, relectura/verificación de temporal, preservación de archivos dañados/futuros, migración del legado tras verificar copia e importación/exportación ECOS1 con límites.

La prueba de PR #5 usa carpeta temporal aislada y cubre corrupción, copias, migración, formatos futuros, importación y límites. La descripción del PR declara 52 comprobaciones de persistencia en PC headless; no se probaron cortes reales ni almacenamiento Android.

PR #5 permanece abierto/borrador/no fusionado. Por tanto, esos mecanismos no están en main.

## 4. Diferencia con PR #55 y la línea 010A

PR #55 corrige el flujo de Continuar para no convertir un error de carga en una invitación a crear/reemplazar partida. Esta corrección es independiente de la arquitectura robusta de guardado de PR #5:
- #5 mejora cómo se escriben/recuperan los archivos;
- #55 mejora cómo responde el menú cuando la lectura falla.

Ambas mejoras deben conservarse; integrar solo una no resuelve el riesgo completo. La cadena #55→#57→#58→#59→#60→#61→#62 está abierta/no fusionada y #62 actualmente falla su contrato de apertura.

## 5. Pruebas y riesgos que faltan

1. Probar con archivo principal válido/copia válida, principal dañado/copia válida, ambos dañados, archivo futuro, sin archivos y permiso de escritura denegado.
2. Confirmar que «Continuar» nunca llama a «Nueva» tras fallo; debe preservar archivos y mostrar acción de recuperación separada.
3. Probar interrupción durante temporal/renombrado y verificar recuperación en Windows/Android.
4. Verificar que el usuario puede exportar/copiar un guardado antes de una acción destructiva.
5. Probar múltiples ranuras y migración sin sobrescribir archivos futuros.
6. Probar cerrar/suspender Android y reanudar.
7. No declarar robustez por una prueba headless de carpeta temporal solamente.

**Estado:** riesgo de main confirmado estáticamente; PR #5 y #55 contienen mejoras, pero no están integradas. No se tocaron guardados ni código.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.90. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
