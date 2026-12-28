<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_RAMAS_ALTERNATIVAS_Y_RESPALDOS_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: d9008a7810e0721182ee4dc1b0c9e0cd25d50951. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de ramas alternativas, respaldos y linaje de ORIGIN 001

> **Fecha de corte:** 22-dic-2026.
> **Ámbito:** ramas no asociadas a PR, comparación de variantes ORIGIN 001, ramas de respaldo, PR #63 y repositorios de referencia.
> **Regla de seguridad:** inspección documental/estructural. No se modificó código, no se movieron ni borraron refs, no se fusionó ni cerró ninguna PR y no se ejecutaron builds ni pruebas del juego.

[Documento Colmena](../COLMENA.md)

## 1. Resultado del censo vivo

Consulta directa de las colecciones completas de ramas y Pull Requests del repositorio principal:

- **97 ramas** y **62 Pull Requests**.
- Las **62 ramas head** de PR coinciden exactamente con 62 ramas existentes. No se encontró una rama head de PR ausente del inventario.
- Las **35 refs restantes** se desglosan en 25 respaldos, 8 alternativas de trabajo ChatGPT, 1 rama `eon-respaldo` y `main`.
- Las 25 refs de respaldo representan **16 commits head distintos**. Las refs que comparten SHA son alias del mismo punto histórico; esto no autoriza a borrar ninguna.
- La PR #63 permanece abierta/en borrador, base `main`, head `docs/documento-colmena-auditoria-20261220`. El head consultado fue `7c18d0ee7c15c7a2468a6187d509291ad782a5cd`; `main` fue `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.
- La comparación `main...head` registra **345 commits por delante y cero por detrás**. Es el historial acumulado de la rama, no el número de archivos del diff.
- Antes de añadir este informe, la PR tenía 93 archivos cambiados: 71 informes de auditoría, I-029, COLMENA y 20 documentos existentes de `docs/`. Los 93 caminos estaban bajo `docs/`; 10.747 adiciones y cero eliminaciones.
- No había estados/check-runs publicados en el head consultado; la lista de reviews y de hilos inline estaba vacía.

## 2. Ocho ramas ChatGPT sin PR propia

Los árboles se compararon mediante SHA de blobs, además de contrastar el historial de commits contra el head de las PR pertinentes. Una rama divergente no se considera duplicada ni se recomienda fusionar por separado.

| Rama | Comparación | Resultado estructural | Clasificación |
|---|---|---|---|
| `ORIGIN001-010A5.2-microcinematicas-20261218` | PR #59 | 311 archivos frente a 320; 9 rutas del head #59 no están en esta rama y 20 rutas tienen blobs distintos | Variante divergente; conservar |
| `ORIGIN001-010A5.2-microcinematicas-final-20261218` | PR #59 | 312 frente a 320; 8 rutas ausentes y 21 blobs distintos | Variante divergente; conservar |
| `ORIGIN001-010A5.2-microcinematicas-v2-20261218` | PR #59 | 312 frente a 320; 8 rutas ausentes y 20 blobs distintos | Variante divergente; conservar |
| `ORIGIN001-010A6-integracion-final-20261218` | PR #60 y línea previa #51 | 314 frente a 325; 11 rutas ausentes y 24 blobs distintos respecto de #60. Seis commits propios frente al head #51 | Variante de integración con cambios propios; conservar |
| `ORIGIN001-010A6-refinamiento-transiciones-20261219` | Base de PR #53 | Su head es exactamente el mismo SHA que la base de #53 (`b526d5b3…`), compartido también por dos respaldos | Alias del mismo punto histórico; conservar |
| `ORIGIN001-010A6.1-audio-reconciliada-20261220` | PR #61 | 325 frente a 330 archivos; cinco rutas posteriores no están en la rama y 16 blobs difieren. Historial: cero commits exclusivos y 13 commits por detrás de #61 | Antecedente dentro de la línea #61; conservar |
| `ORIGIN001-010A6.1-audio-sobre-PR60-20261220` | PR #61 | 328 frente a 330; dos rutas posteriores no están en la rama y 14 blobs difieren. Historial divergente: un commit propio y 13 por detrás | Alternativa de audio no equivalente; conservar |
| `ORIGIN001-010AB-rebuild-art-direction` | Base de PR #46 | Un único archivo exclusivo: `docs/reportes/2026-12-18_replanteamiento-010AB-inventario-P1-P2.md` (112 líneas); sin código exclusivo | Informe documental recuperable; conservar |

### 2.1 Hallazgos concretos de las variantes

- Las tres ramas de microcinemáticas comparten gran parte del conjunto de rutas, pero mantienen blobs distintos en scripts, pruebas, informes y workflow. Entre la primera y la variante `final` aparece el informe de apertura/continuidad 010A.5.1; entre `final` y `v2` cambia únicamente el blob de `juego/scripts/vista/cinematica_inicio.gd`. No son equivalentes a PR #59.
- La variante `010A6-integracion-final` conserva seis commits propios frente a PR #51. Sus cambios incluyen `juego/scripts/nucleo/detector_entrada.gd` y modificaciones en `juego/datos/controles.json`, `juego/project.godot`, `entrada.gd`, `pausa.gd` y `menu.gd`. Es una línea experimental que no debe descartarse ni incorporarse sin revisión.
- `010A6-refinamiento-transiciones` no introduce un punto de commit independiente: apunta exactamente al commit que PR #53 usa como base. Sus dos refs de respaldo homónimas son snapshots del mismo SHA.
- `010A6.1-audio-reconciliada` es un ancestro de la línea de PR #61 y no tiene commits exclusivos frente a ella. La rama `audio-sobre-PR60`, en cambio, está divergida y conserva una variación propia; no debe sustituir a la reconciliación actual ni borrarse.
- `010AB-rebuild-art-direction` añade un informe, no una reconstrucción implementada.

**Límite:** la comparación de rutas y blobs no prueba que las variantes compilen, se ejecuten bien o sean mejores. No se selecciona ninguna como ganadora ni se autoriza integración.

## 3. Revisión de las 25 ramas de respaldo

Las 25 refs se agrupan en 16 commits head. Los siguientes grupos comparten exactamente el mismo SHA:

| SHA abreviado | Número de refs |
|---|---:|
| `cce7b07e…` | 7 |
| `8f6cffa3…` | 2 |
| `568b9a26…` | 2 |
| `b526d5b3…` | 2 |
| Otros 12 commits | 12 |

Se compararon los 16 heads distintos contra `main`. Todos aparecen divergentes: cada uno conserva entre 8 y 168 commits propios y está cuatro commits detrás de `main` respecto de su base común. La comparación devolvió entre 23 y 101 rutas por head, con archivos añadidos y modificados. Ninguno de estos resultados permite afirmar que el respaldo sea prescindible. Algunas rutas pueden estar recuperadas o supersedidas en PR posteriores, pero esa equivalencia debe probarse por archivo antes de cualquier limpieza.

**Conclusión operativa:** conservar las 25 refs. El inventario de duplicidad por SHA queda separado de una decisión de eliminar snapshots. No se borró, renombró ni movió ninguna rama.

## 4. Corrección del inventario de PR #63

El addendum anterior de `INVENTARIO_RAMAS_Y_PR_2026-12-20.md` todavía describía un corte de 73 rutas: COLMENA, 71 informes e I-029. Ese listado quedó atrás cuando se incorporaron enlaces de retorno en 20 documentos existentes de `docs/`.

El corte verificado inmediatamente antes de agregar este informe era:

- 93 archivos: 20 documentos existentes de `docs/`, `docs/COLMENA.md`, 71 informes y la ficha I-029.
- Todos los archivos dentro de `docs/`; cero cambios en `juego/`, escenas, datos o recursos.
- 10.747 adiciones y cero eliminaciones.
- 345 commits por delante de `main`; no confundir commits con archivos.
- Sin checks publicados ni reviews registradas al head consultado.

Los 20 documentos preexistentes modificados para incorporar el backlink son:

```
docs/ARQUITECTURA.md
docs/AUDITORIA.md
docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md
docs/CREDITOS.md
docs/DISENO_CONTINUIDAD_ESCALAS.md
docs/DISENO_Movimiento_Origen_y_Escala.md
docs/DISENO_Origen_Eco.md
docs/DISENO_Origen_Vida.md
docs/DISENO_PROTOCELULA.md
docs/ESTILO_Y_PORTABILIDAD.md
docs/ESTUDIO_REPOSITORIOS.md
docs/Ecos_del_Cosmos_concepto_completo.txt
docs/HOJA_DE_RUTA.md
docs/INVENTARIO_RECURSOS.md
docs/NECESIDADES_CELULARES.md
docs/ORIGIN_001.md
docs/PLAN_MAESTRO.md
docs/PROGRESO.md
docs/REGISTRO_DE_VERSIONES.md
docs/Registro_de_Desarrollo_001.md
```

Con este informe incorporado, el total de auditorías pasa de 71 a 72 y el número de archivos de la PR pasa de 93 a 94. El total de adiciones debe leerse desde los metadatos vivos después del commit, no extrapolarse desde el corte anterior.

## 5. Repositorios de referencia — contraste vivo

### 5.1 Archivo privado de Spore

Se confirmaron seis ramas y cinco PR: cuatro PR cerradas y una abierta/en borrador (#5, estudios 001–002 e inventario maestro). `main` tiene 50.565 entradas (49.996 archivos y 569 carpetas). La rama `study/01-inventario-y-analisis-inicial` contiene los manifiestos y estudios de PR #5, todavía no integrados.

La rama `carga/referencias-spore-p1-p2` conserva `Spore Audio` fuera de `main`. La consulta recursiva del árbol completo se marcó como truncada; por ello no se usó ese conteo parcial. Consultado aisladamente, el subárbol `Spore Audio` devuelve 29.775 entradas: 29.771 archivos y cuatro directorios, sin truncamiento. `Player Creations` devuelve un solo archivo: `config.properties`.

La privacidad del repositorio no concede derechos de reutilización. No se decodificó ni escuchó el audio de Spore, no se copiaron assets y no se modificó ese repositorio.

### 5.2 C.I.S.P.P.H.

Se confirmó una sola rama (`main`) y cero PR en el repositorio académico. Su árbol tiene 155 entradas (137 archivos y 18 carpetas). Se mantiene completamente separado: no se trasladan sus requisitos, código, documentos ni prototipos a Ecos del Cosmos. GENESIS E020–E023 conserva el límite de alcance establecido por el PO y no se reincorpora código a ORIGIN.

## 6. Decisiones y pendientes

1. Mantener todas las ramas de respaldo y alternativas; ninguna se elimina por coincidencia de nombre, SHA parcial o similitud de propósito.
2. Tomar las PR reconciliadas #55–#62 como líneas de comparación, no como aceptación final ni permiso para fusionar.
3. Revisar manualmente los cambios de las variantes de microcinemáticas, integración y audio antes de rescatar cualquier fragmento.
4. Revisar la PR #63 completa: el historial de 345 commits requiere una lectura deliberada aunque el diff actual sea documental.
5. Mantener pendientes la validación ejecutable, visual, auditiva, de portabilidad y la aprobación del PO. Esta auditoría no ejecutó Godot ni pruebas de hardware.

**Veredicto:** el hueco explícito del inventario —las ocho ramas ChatGPT sin PR propia— queda comparado y clasificado. Se corrige el conteo de archivos de PR #63. La auditoría de ramas y respaldos queda cubierta a nivel de refs, commits y árboles; la evaluación semántica/ejecutable de cada versión de código y de cada binario histórico continúa pendiente.

---
**Índice central:** [Documento Colmena](../COLMENA.md), §14.115.