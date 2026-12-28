<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/ANCLAJE_HISTORICO_ENTRADA_021_GENESIS_Y_DISTINCION_ORIGIN_2026-12-23.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 2f243eb115f2367cd2745ddd8a167912b7cfc479. Copia preservada sin cambiar su estado de autoridad. -->

# Anclaje histórico de Entrada 021 (GENESIS) y distinción frente a ORIGIN

**Fecha de corte:** 23-dic-2026.
**Alcance:** identificar la fuente versionada de la Entrada 021 histórica que faltaba localizar en la reconciliación de autoridad y diferenciarla de la numeración de ORIGIN y del seguimiento actual comunicado por el PO.

[Documento Colmena](../COLMENA.md) — §14.120.

## 1. Fuente primaria localizada

Se localizó en `main` el documento:

- Ruta: `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.
- SHA de blob: `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
- Versión declarada: **1.6**, actualización documental posterior a la Entrada 023.
- Corte declarado: **14 de octubre de 2026**, después de que el creador confirmara que Entrada 023 funcionaba bien.
- El propio documento explica que conserva la base maestra anterior y añade la información posterior a Entrada 023; los cierres históricos «hasta Entrada 021/022» son marcas de cortes anteriores, no el estado vigente del documento.

El índice del documento incluye:
- §44 (línea 71): Entrada 021 — primera extracción del subsistema HUD.
- §47 (línea 74): Entrada 022 — primera expedición de control de acceso a un hábitat.
- §50 (línea 77): Entrada 023 — recuperación de asignación de parqueadero y flujo de misión.
- §51 (línea 78): confirmación del creador posterior a Entrada 023 y estado operativo.

El documento también se conserva dentro de `archivo/GENESIS/` con su hash listado en `archivo/GENESIS/SHA256.txt`. La copia consolidada 1.5 está en `archivo/GENESIS/proyecto_entrada_023/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt` (SHA de blob `0b041e7c3ce530cf7156156fdc7be328afeeb320`); la 1.6 posterior la amplía y no la reemplaza como fuente histórica.

## 2. Qué fue la Entrada 021 histórica

En las líneas 1287–1337 del maestro 1.6, Entrada 021 se define como la primera extracción del subsistema de interfaz HUD a partir de Entrada 020:

1. Añade `scenes/modulos/interfaz_hud.gd`, responsable de paneles HUD secundarios y avisos.
2. Conserva `aviso()` y `nuevo_panel_hud()` en `prueba_mineria_3d.gd` como wrappers de compatibilidad para que `industria.gd` y `ecos_3d.gd` sigan llamándolos.
3. Registra `interfaz_hud` como módulo activo y lo carga antes de los módulos consumidores.
4. Limita la extracción al HUD, sin dividir de forma indiscriminada el anfitrión ni cambiar deliberadamente minería, construcción, inventario, Ecos, supervivencia o guardado.
5. Cambia los nombres de guardado/progreso a rutas propias de Entrada 021 y lee rutas anteriores mediante migración por copia lógica, sin sobrescribir intencionadamente los archivos fuente.
6. Mantiene `scenes/principal.tscn` como arranque y la demostración C.I.S.P.P.H. en una ruta independiente.

El estado de preparación se describe con precisión: extracción preparada y comprobada estáticamente; el propio bloque pedía ejecutar Godot 4.7.2 y regresiones en el equipo del creador. El documento enumera pruebas solicitadas para F5/F6, HUD, avisos, Ecos, cuaderno, fabricación, minería, derrumbes y persistencia.

## 3. Evidencia posterior y límites de prueba

El mismo maestro 1.6, en el bloque de Entrada 022 (líneas 1427–1435), indica que el creador confirmó que Entrada 021 funcionó como se esperaba. Resume un registro de consola con `MODULO CARGADO: interfaz_hud`, carga de módulos anteriores, transiciones por cinco planetas y vínculo de Ecos.

El documento limita expresamente lo que esa confirmación demuestra: la consola verifica avisos/crujidos en lógica, pero no demuestra que el crujido sonoro se escuchara con claridad. El bloque de Entrada 022 sigue marcado como preparado/revisado estáticamente y pendiente de ejecución en Godot 4.7.2. No debe convertirse una confirmación general del creador en una batería de pruebas físicas no descrita.

Entrada 022 se presenta como una misión opcional de control de acceso a un hábitat, no como comienzo canónico del juego; el documento declara que C.I.S.P.P.H. sigue siendo un proyecto académico independiente y que sus escenas demostrativas deben permanecer separadas. Entrada 023 recupera la asignación de puesto en la misión; el creador comunica «funciona bien» de forma general, sin capturas ni consola por caso.

## 4. Qué resuelve y qué no resuelve

**Resuelve:** la ausencia de una fuente versionada para una Entrada 021 histórica. Se puede citar como **GENESIS Entrada 021 — extracción del HUD, corte 14-oct-2026**, con relación explícita a Entrada 020, 022 y 023.

**No resuelve:** la referencia que el PO ha comunicado posteriormente como seguimiento oficial actual «Entrada 021». El ancla recién localizada pertenece a GENESIS y a un corte de octubre de 2026; no demuestra que la Entrada 021 mencionada en el seguimiento posterior sea esa misma unidad, ni la convierte en Entrada 021 de ORIGIN. No se encontró en los documentos vigentes de `main` un acta/registro de diciembre que defina esa referencia actual con generación, versión, alcance, SHA y criterio de cierre.

Por tanto, se mantienen dos etiquetas separadas hasta que exista evidencia que las conecte:

| Identificador | Fuente / periodo | Interpretación |
|---|---|---|
| **GENESIS Entrada 021** | Maestro consolidado 1.6, corte 14-oct-2026 | Extracción HUD desde Entrada 020; antecede a Entrada 022 y 023. Fuente primaria localizada. |
| **Entrada 021 del seguimiento posterior del PO** | Continuidad comunicada después del reinicio/generaciones posteriores | Referencia del PO que aún necesita un ancla versionada específica. No asignar automáticamente a GENESIS ni a ORIGIN 001. |

## 5. Relación con otros documentos

- `archivo/README.md` identifica `archivo/GENESIS/` como archivo de la primera generación y remite a `docs/INVENTARIO_RECURSOS.md` para recuperar elementos; no reemplaza el contenido de los registros maestros.
- `archivo/GENESIS/SHA256.txt` lista el archivo maestro 1.6, la versión 1.5, los documentos conceptuales y los ZIP históricos. Los archivos deben conservarse como versiones distintas, no consolidarse por nombre parecido.
- `docs/REGISTRO_DE_VERSIONES.md` define GENESIS como primera generación y ORIGIN como tercera. Su numeración de ORIGIN 001 no deriva automáticamente de la numeración histórica GENESIS.
- `docs/HISTORIA.md` C-10 ya señalaba que había varias series antiguas de entradas (000–022 y 001–023) y que la correspondencia necesitaba confirmación. El hallazgo de Entrada 021 de GENESIS no autoriza a normalizar todas las series: hay que mantener cada fuente con su propia nomenclatura.
- `docs/ORIGIN_001.md` y `docs/REGISTRO_DE_VERSIONES.md` regulan las entradas de ORIGIN 001 (13 en `main`; 14 en la rama histórica por D-23). No se debe sumar ni insertar GENESIS Entrada 021 en ese contrato.

## 6. Acciones documentales

1. Añadir `GENESIS Entrada 021 — extracción HUD (14-oct-2026)` al índice histórico con enlace directo al maestro 1.6 y su SHA.
2. Mantener una casilla de reconciliación separada para el `Entrada 021` de seguimiento posterior comunicado por el PO; no declararla resuelta solo por encontrar la homónima histórica.
3. En cualquier tabla de versiones, mostrar siempre la generación junto al número cuando pueda existir ambigüedad: `GENESIS-E021`, `EON-E012`, `ORIGIN 001 / Entrada 012`, etc.
4. Preservar la copia 1.5 y la copia 1.6, más `SHA256.txt`; no sobrescribir ni fusionar los registros históricos.

## 7. Límites

- Se revisaron los segmentos pertinentes del maestro GENESIS 1.6 y 1.5, el índice del archivo y los documentos de autoridad ORIGIN citados. No se repitió la ejecución del proyecto histórico ni se revalidaron todas las afirmaciones técnicas del registro.
- La confirmación del creador se conserva como confirmación general reportada, no como prueba independiente realizada en esta auditoría.
- No se altera código, archivos de proyecto ni respaldos; no se modifica `main` ni se reabre ninguna generación.

---
**Índice central:** [Documento Colmena](../COLMENA.md) — §14.120.