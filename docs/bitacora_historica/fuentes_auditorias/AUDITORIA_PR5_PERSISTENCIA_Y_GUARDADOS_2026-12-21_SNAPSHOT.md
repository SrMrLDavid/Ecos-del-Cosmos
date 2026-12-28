<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_PR5_PERSISTENCIA_Y_GUARDADOS_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 9be76632c8eb63b2da4b1075afe5619c75952ec4. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría histórica PR #5 — persistencia y guardados

**Fecha:** 2026-12-21  
**Alcance:** metadatos, código de persistencia y prueba automatizada de ORIGIN001-E005.  
**Método:** inspección estática de GitHub; no se ejecutó Godot ni se probó almacenamiento físico.

## 1. Estado y linaje
- PR #5: `[BORRADOR] ORIGIN001-E005: Persistencia`.
- Estado abierto, borrador, no fusionado.
- Base: `claude/origin001-e004`, SHA `b559cb905863c43a920bc2169de718d72e0c8168`.
- Head: `claude/origin001-e005`, SHA `7e622753fee6758f4ea29c63863e953b696908c0`.
- 4 commits, 15 archivos.
- PR #18 usa exactamente el head de #5 como base; #19 continúa sobre #18, luego #20 y #31. La línea E005→E006→E006A→E007→E010p se encuentra apilada y no integrada en main.

## 2. Diseño de persistencia observado
El código separa `Partida` (estado en memoria y migración de versión de juego) de `Partidas` (archivos/ranuras y serialización).

- Tres ranuras, cada una con principal, copia `.bak` y temporal `.tmp`.
- Sobre serializado con versión de formato, fecha y SHA-256 de los datos.
- La suma se calcula después de pasar por JSON para normalizar los valores y evitar discrepancias de ida/vuelta.
- Escritura: temporal → cierre → relectura/verificación → rotación de principal válido a copia → renombrado del temporal.
- Si el principal es ilegible/futuro, se conserva como `.danada` antes de reemplazar; no se destruye silenciosamente.
- Lectura: principal primero, luego copia; se informa estado `ok`, `copia`, `danada`, `futura` o `vacia`.
- Migración del archivo legado: se copia a una ranura libre y solo se renombra el legado como `.migrada` tras verificar la copia. Si no se puede escribir, no se renombra.
- Las ranuras futuras no se pisan; si todas las ranuras son futuras, la nueva partida se bloquea.
- Importación/exportación con prefijo `ECOS1:`, compresión, límite de longitud/tamaño descomprimido, validación de suma y rechazo de reemplazo de una ranura ocupada salvo confirmación explícita.
- `Partida.guardar_ahora()` usa un recolector de la escena para obtener estado vivo antes de escribir al pausar o cerrar.

La suma SHA-256 detecta corrupción accidental, no es firma criptográfica ni protección contra edición deliberada; el propio código lo documenta.

## 3. Prueba de persistencia

`juego/pruebas/prueba_persistencia.gd` declara que opera en una carpeta temporal y no toca partidas reales. La prueba abarca:
- ranuras vacías, límites de índice y primera ranura libre;
- rotación de copia y ausencia de temporal huérfano;
- recuperación ante truncado, JSON alterado con suma incorrecta y archivos vacíos;
- clasificación de ranura dañada/futura;
- escritura sobre principal roto sin destruir una copia sana;
- checksum con decimales;
- creación de partidas en ranuras distintas y carga de ranura explícita;
- migración v1→v2 y preservación de formatos futuros;
- migración del guardado legado, incluida ruta de disco no escribible, ranura dañada y tres ranuras ocupadas;
- exportar/importar, Base64 inválido/cortado, código sobredimensionado, bomba de descompresión, suma falsa, ranura ocupada y versión futura;
- guardado de estado vivo mediante recolector;
- escenarios combinados de ranuras futuras, dañadas y válidas.

La descripción del PR declara 52 comprobaciones de persistencia y otras suites en cero fallos, ejecutadas por Claude en PC headless. El script contiene muchos contratos y mutaciones; la cifra declarada pertenece al reporte del PR. No se recuperó aquí una ejecución CI del head.

## 4. Riesgos y límites
- No se probaron cortes reales de energía, interrupciones del proceso, fallos de sistema de archivos ni almacenamiento Android.
- No se probó el ciclo de segundo plano/cierre en Moto G54.
- La interfaz de ranuras todavía no existía en E005; se añadió en E006 (#18).
- El checksum detecta alteración accidental, pero no autentica partidas.
- La prueba temporal no garantiza por sí sola atomicidad real del renombrado en todos los sistemas de archivos/plataformas.
- El código posterior #18 introdujo un fallback peligroso de Continuar → partida nueva cuando la carga fallaba; ese comportamiento fue identificado y corregido en la línea posterior #55. No atribuirlo al diseño de escritura de #5 ni reintroducirlo.

## 5. Conclusión operativa
1. La arquitectura de ranuras, respaldo, verificación y preservación de archivos dañados/futuros merece conservarse como base de persistencia.
2. Mantener las pruebas de corrupción, importación y migración; ampliar con interrupciones reales y pruebas en Android/Windows.
3. Mantener separadas las versiones del formato del archivo (`FORMATO`) y de la partida (`Partida.VERSION`).
4. Revisar cualquier cambio futuro que pueda pisar guardados o alterar selección de ranura; la confirmación debe ocurrir antes de cualquier escritura destructiva.
5. PR #5 sigue abierto/borrador/no fusionado; no hay aceptación final ni validación física.

**Estado:** revisión estática completada para los componentes y pruebas indicados; no es validación física ni aceptación del PO.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.76. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
