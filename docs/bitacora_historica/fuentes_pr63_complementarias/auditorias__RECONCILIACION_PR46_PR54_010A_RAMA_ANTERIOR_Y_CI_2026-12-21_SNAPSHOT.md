<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_PR46_PR54_010A_RAMA_ANTERIOR_Y_CI_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 148ee7d2757e5084d590848702705fb9ba2b3aa1. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación PR #46–#54 — primera cadena 010A.2–010A.6.1 y evidencia CI

**Fecha:** 2026-12-21  
**Alcance:** PR #46–#54, bases/head SHA, merges a ramas no-main, pruebas CI, versiones sustituidas y relación con la cadena reconciliada #55–#62.  
**Método:** inspección de metadatos GitHub, compare commits, informes y ejecuciones Actions. No se ejecutó Godot localmente.

## 1. Resultado ejecutivo

PR #46–#54 forman la primera ola de trabajo 010A.2–010A.6.1, pero no son una cadena lineal completamente vigente:
- #46 aporta componentes UI y es base directa de la reconstrucción #55.
- #47 fue marcado como **merged** hacia la rama no-main de #46, con merge commit cuyos padres son #46 head y #47 head. No se fusionó a main. El merge commit no es el head actual de la rama #46; #48 se basó en el head de #47.
- #48 implementa carga/dioramas y tiene CI verde en un SHA cuyo delta hasta el head es solo documental; su línea posterior fue reconciliada en #57. #56 es una alternativa divergente de carga.
- #49 se declara expresamente histórico y sustituido por #58; no se encontró CI final para su head.
- #50 microcinemáticas tiene CI verde en su head exacto, pero su base corresponde a un punto intermedio de la rama #49, no al head final de #49.
- #51 integra la primera versión A6; su CI verde corresponde a un SHA anterior, y el delta al head actual es solo documental. Esta línea no es la cadena reconciliada #55–#62.
- #52 es un experimento paralelo explícitamente marcado «no integrar por separado»; sus mejoras útiles se portaron a #51.
- #53 contiene una corrección de audio validada en Linux/headless/Dummy; el head actual añade solo documentación respecto al SHA probado. Sin embargo, parte de una base antigua de #51 y es un diagnóstico/solución de la cadena anterior; #61 aplica la corrección sobre la línea reconciliada #60.
- #54 es informe independiente, no implementación ni padre de #61.

## 2. Linaje y estado por PR

| PR | Estado consultado | Base / head | Resultado operativo |
|---|---|---|---|
| #46 | Abierto/borrador | #39 head `1bf2c365` → `b7025bd7` | Componentes UI; CI #50559946043 success en head exacto |
| #47 | Cerrado/merged | #46 base `49e4bab4` → `4e5c1dc4` | Menú/ranuras; merge a rama no-main, no a main |
| #48 | Abierto/borrador | #47 head `4e5c1dc4` → `09461267` | Carga/dioramas; CI #50432049509 success, solo docs después |
| #49 | Abierto/borrador, declarado histórico | base antigua #48 `95e3c1aa` → `e4c14232` | Sustituido por #58; sin CI final hallada |
| #50 | Abierto/borrador | base intermedia #49 `4e30275f` → `87f14fb8` | Microcinemáticas; CI #50411172701 success en head exacto |
| #51 | Abierto/borrador | #50 head `87f14fb8` → `8f372b79` | Integración A6; CI #50434648327 en `0255a0f4`, solo docs después |
| #52 | Abierto/borrador, experimento paralelo | #48 head `09461267` → `af77a0be` | No integrar por separado; CI #50433488819 y solo docs después |
| #53 | Abierto/borrador | base antigua #51 `b526d5b3` → `cf5789d9` | Audio; CI #50480866412 en `1fcc6554`, solo docs después |
| #54 | Abierto/borrador | rama de revisión independiente | Informe diagnóstico, no código |

Los SHA abreviados se expanden en los metadatos de cada PR. Ninguna de estas PR está fusionada en `main`; el único merge de este grupo, #47, tiene como base una rama de trabajo de ChatGPT.

## 3. PR #46 — 010A.2 componentes UI

- Añade tarjeta de contenido, insignia, pestaña exclusiva con ButtonGroup y separador reutilizables.
- Integra tarjeta/insignia en menú y pausa, con pestañas de calidad.
- Incluye corrección de etiqueta fotorreceptor≠fototrofia y prueba.
- CI [#50559946043](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50559946043), SHA exacto `b7025bd7`: success. Importación Godot 4.7.2 y batería funcional/UI correctas; audio aserciones 0 pero código 134 al cerrar.
- No prueba visual física ni Moto G54.
- Permanece abierto/borrador y no aceptado. Es base directa de PR #55; conservar como dependencia histórica de la línea reconciliada.

## 4. PR #47 — 010A.3 menú/ranuras y merge no-main

El PR mejora selector de partidas, scroll, opciones/pausa, navegación en pantallas estrechas y, de forma importante, corrige el fallback de «Continuar»: si falla la carga, muestra aviso y conserva archivos; no crea partida nueva.

- CI [#50398654205](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50398654205), SHA `bc8632da`; la comparación hasta el head `4e5c1dc4` solo muestra cambios de documentación, por lo que el código probado coincide.
- El estado GitHub es `merged=true`, con merge commit `90ebccd4` cuyos padres son #46 head `b7025bd7` y #47 head `4e5c1dc4`.
- El destino de #47 era la rama `chatgpt/ORIGIN001-010A2-componentes-ui-artesanal-20261218`, no `main`. #48 se basó en el head de #47.
- El merge commit no es el head actual #46; no declarar que #47 está integrado en main ni que la rama actual #46 contiene necesariamente ese merge.
- PR #55 vuelve a construir 010A.3 desde la base #46; usar #57/#55 para la línea reconciliada actual, no mezclar a ciegas el merge histórico #47.

## 5. PR #48 — 010A.4 carga y dioramas

La propuesta implementa cuatro láminas artesanales, semilla reproducible, geometría preparada/caché, progreso de carga real, error seguro y continuidad de entrada. La prueba de carga verifica determinismo, fundido cruzado, tamaños, progreso y error.

- CI [#50432049509](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50432049509), SHA `41d92f95`; compare hasta el head `09461267` muestra solo documentación, por lo que el código probado coincide.
- La batería declarada fue 18 pruebas funcional/UI y prueba de carga, success. Audio: aserciones 0, pero aborto 134 al cierre; no se valida apagado.
- Sin inspección visual física ni hardware objetivo.
- Esta primera rama no debe confundirse con la entrega reconciliada: #57 es la ruta activa de carga sobre #55; #56 es la alternativa divergente y no se asume integrada.

## 6. PR #49 y #50 — apertura y microcinemáticas

### #49 (A5.1)
El cuerpo actual del PR lo declara expresamente histórico y sustituido por #58, que reconcilia la continuidad de apertura sobre la carga actualizada (#57). El informe antiguo dice CI final pendiente; no se encontró una ejecución de Actions para su head `e4c14232`. No usar #49 como base ni como versión vigente.

### #50 (A5.2)
- Añade gestor de microcinemáticas de 2–8 s, opcionales/omitibles, con cámara/FOV restaurados y conexión real solo a primera división celular.
- CI [#50411172701](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50411172701), SHA exacto `87f14fb8`: success. Las pruebas dirigidas y la batería funcional/UI pasaron; audio conserva warning 134.
- Su base `4e30275f` es un punto intermedio de la rama #49: #49 head `e4c14232` está 19 commits por delante de esa base. No afirmar que #50 contiene la versión final de #49.
- #51 sí se apila sobre el head #50 y amplía la integración, pero la línea reconciliada posterior #59 retoma microcinemáticas sobre #57/#58. La prueba de #62 demuestra un flujo visual con hijas preconfiguradas, no autonomía/selección/herencia.

## 7. PR #51 y #52 — integración A6 y experimento paralelo

### #51
Integra menú/ranuras, carga, apertura, microcinemáticas y detector de entrada. CI [#50434648327](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50434648327) en SHA `0255a0f4`; la comparación al head `8f372b79` solo añade/modifica dos documentos, por lo que el código probado es el mismo.

Límites del propio informe:
- pruebas headless Linux, no PC Windows ni Moto G54;
- detector de dispositivo por eventos/nombre de mando; prompts solo en menú/pausa/protocélula;
- ayuda contextual persistente y accesibilidad completa no implementadas;
- no hay backend, cuentas, red ni crossplay;
- audio abortaba 134 en esa ejecución.

#51 se conserva como integración histórica, no como aceptación global. La línea reconciliada #55–#62 vuelve a integrar A3–A6 desde la base #46 y sus dependencias, con nuevos informes y pruebas.

### #52
Es una variante paralela de transición/cámara sobre #48. El documento actual lo marca «SUPERSEGUIDO» y dice no integrar por separado. CI [#50433488819](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50433488819) en SHA `1d9fc1ad`; el delta al head `af77a0be` solo añade documentación. Las mejoras portadas se atribuyen a #51; la continuidad correcta de cámara se atribuye a #49 en la rama vieja y a #58 en la reconciliada. Mantener #52 abierto como historia, sin integrarlo.

## 8. PR #53 — audio de la línea anterior y su relación con #61

El diagnóstico y la corrección son técnicamente valiosos:
- la doble llamada a `Sonido.preparar()` podía borrar IDs de tareas activas del WorkerThreadPool;
- `precargar_efectos()` se vuelve idempotente;
- tareas pasan a métodos estáticos enlazados con `bind`;
- el workflow exige `Fallos: 0` y código de salida 0;
- buses estáticos, bancos de voces y baliza con reproductor no espacial reducen exposición a riesgos de audio de Godot 4.7.2.

CI [#50480866412](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50480866412) en SHA `1fcc6554`: success. La comparación hasta el head `cf5789d9` muestra solo cambios documentales; el código probado coincide.

**Límite de linaje:** #53 parte de base #51 SHA `b526d5b3`, que es anterior al head final #51 `8f372b79`; la comparación muestra ramas divergentes. No es padre de #61. #61 aplica una corrección de audio sobre la cadena reconciliada #60, con su propia causa y evidencia (#54/#61). No intentar fusionar #53 en la cadena #55–#62 como si fuera un ancestro directo; extraer solo las mejoras confirmadas tras comparar diffs y pruebas.

## 9. Reglas para futuras integraciones

1. Mantener #46–#54 abiertos/cerrados según su estado histórico; no reabrir ni fusionar automáticamente.
2. #47 está merged a una rama no-main, no a main. No usar su estado «merged» como aceptación del PO.
3. #48/#49/#50/#51/#52/#53 son antecedentes; la cadena vigente a evaluar es #55→#57→#58→#59→#60→#61→#62, con #56 como alternativa divergente y #54 como informe independiente.
4. Reutilizar el arreglo de «Continuar no crea partida nueva» y preservar la lógica de ranuras/backups.
5. La CI verde solo cubre el SHA/entorno declarado; audio 134, warnings de recursos, inspección visual y hardware deben mantenerse separados.
6. No iniciar 010B ni declarar 010A aceptada sin ZIP de SHA exacto, guía de pruebas y aceptación explícita del PO según `PROCESO_ACEPTACION_Y_PAQUETE_010A.md`.

**Estado:** reconciliación estática de PR #46–#54 completada. No se modifica código, no se fusiona nada y no se declara aceptada 010A.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.86. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
