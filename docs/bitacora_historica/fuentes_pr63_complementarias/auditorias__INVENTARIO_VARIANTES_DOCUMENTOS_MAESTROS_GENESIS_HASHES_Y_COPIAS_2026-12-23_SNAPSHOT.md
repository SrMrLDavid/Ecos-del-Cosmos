<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/INVENTARIO_VARIANTES_DOCUMENTOS_MAESTROS_GENESIS_HASHES_Y_COPIAS_2026-12-23.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 785408fc22ec6af8992118e8c67a91610d380739. Copia preservada sin cambiar su estado de autoridad. -->

# Inventario de variantes de documentos maestros GENESIS, copias y hashes

**Fecha de corte:** 23-dic-2026.
**Alcance:** identificar el papel de los textos maestros históricos de GENESIS, versiones 1.5/1.6, documentos conceptuales con nombres parecidos, duplicados exactos y el manifiesto SHA256. No elimina ni renombra archivos.

[Documento Colmena](../COLMENA.md) — §14.121.

## 1. Resultado ejecutivo

En `main` hay varias fuentes históricas que comparten nombres o contenido conceptual, pero no son intercambiables:

- El registro maestro GENESIS 1.6 se ubica en `archivo/GENESIS/documentos/` y consolida el corte posterior a Entrada 023 (14-oct-2026). Es la fuente histórica localizada para GENESIS Entrada 021 (extracción HUD), Entrada 022 (expedición) y Entrada 023 (asignación de puestos).
- El registro maestro 1.5 se conserva dentro de `archivo/GENESIS/proyecto_entrada_023/` como copia de proyecto/estado anterior. No debe sustituirse por 1.6 ni borrarse.
- El archivo [`docs/Ecos_del_Cosmos_concepto_completo.txt`](../Ecos_del_Cosmos_concepto_completo.txt) tiene el mismo Git blob SHA que [`archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt), no que [`archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt).
- [`docs/Registro_de_Desarrollo_001.md`](../Registro_de_Desarrollo_001.md) es un duplicado exacto de [`archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md) (mismo Git blob SHA).
- [`archivo/GENESIS/SHA256.txt`](../../archivo/GENESIS/SHA256.txt) conserva un manifiesto de cuatro documentos y cuatro ZIP históricos; el manifiesto no sustituye el registro de qué versión representa cada archivo.

## 2. Inventario documental por identidad

| Fuente | SHA blob de Git | Extensión / corte | Interpretación |
|---|---|---|---|
| [`archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`](../../archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt) | `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b` | Maestro consolidado v1.6; 3.795 líneas; 14-oct-2026; posterior a Entrada 023 | Registro histórico consolidado más reciente localizado para GENESIS 001–023. Incluye el corte de Entrada 021/022/023 y aclara que notas antiguas «hasta 021/022» son marcas de cortes anteriores. |
| [`archivo/GENESIS/proyecto_entrada_023/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt`](../../archivo/GENESIS/proyecto_entrada_023/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt) | `0b041e7c3ce530cf7156156fdc7be328afeeb320` | Maestro v1.5; 1.545 líneas; 14-oct-2026 | Copia anterior que termina en el registro consolidado de Entrada 023; conservar como snapshot de comparación. |
| [`archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt) | `f84617a4e58154bfdf438ff85c0447de5409400d` | Concepto anterior; 904 líneas | Archivo conceptual de GENESIS con el mismo nombre base, pero no idéntico al que aparece bajo `docs/`. |
| [`archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt) | `47b011a1125433421a1c202402821e50bcff4705` | Concepto consolidado; 683 líneas; encabezado interno «Versión consolidada: 1.0» | Es la copia exacta de [`docs/Ecos_del_Cosmos_concepto_completo.txt`](../Ecos_del_Cosmos_concepto_completo.txt). El sufijo `29` forma parte del nombre histórico; el propio contenido se identifica como versión 1.0. |
| [`docs/Ecos_del_Cosmos_concepto_completo.txt`](../Ecos_del_Cosmos_concepto_completo.txt) | `47b011a1125433421a1c202402821e50bcff4705` | Copia de 683 líneas | Duplicado exacto de `concepto_completo29.txt`, no de `concepto_completo.txt` (sin sufijo). No renombrar por inferencia. |
| [`archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_Registro_de_Desarrollo_001.md) | `f07e2a3f13d4679d77b7cf81065535a8acc592e6` | Registro de desarrollo; 115 líneas; 11-oct-2026 | Duplicado exacto de [`docs/Registro_de_Desarrollo_001.md`](../Registro_de_Desarrollo_001.md). |
| [`docs/Registro_de_Desarrollo_001.md`](../Registro_de_Desarrollo_001.md) | `f07e2a3f13d4679d77b7cf81065535a8acc592e6` | Copia de 115 líneas | El mismo documento de registro archivado; mantener el vínculo a GENESIS y no tratarlo como progreso ORIGIN vivo. |

El número de líneas y los nombres de versión se usan para distinguir función y corte, no como prueba de exactitud de cada afirmación histórica.

## 3. Identidad de los dos documentos conceptuales

El principal riesgo de lectura está en el par de archivos con nombres casi iguales:

1. [`archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo.txt) tiene Git blob `f84617a…` y 904 líneas.
2. [`archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`](../../archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt) tiene Git blob `47b011a…`, 683 líneas y encabezado de versión consolidada 1.0 con corte del 11-oct-2026.
3. [`docs/Ecos_del_Cosmos_concepto_completo.txt`](../Ecos_del_Cosmos_concepto_completo.txt) tiene también Git blob `47b011a…`, por lo que es copia exacta del segundo archivo y no del primero.

El hecho de que ambos documentos contengan la visión del juego no autoriza a fusionarlos. La diferencia de extensión/contenido debe mantenerse como variantes históricas con procedencia.

## 4. Registro maestro v1.5 frente a v1.6

El maestro v1.5, dentro de `proyecto_entrada_023`, empieza con el corte de 14-oct-2026 después de la prueba comunicada de Entrada 021 y preparación de Entrada 022, y registra después Entrada 023. El maestro v1.6, en `documentos/`, se declara expresamente actualización posterior a Entrada 023 y añade notas de estado/continuidad; aclara que mantiene íntegro el material anterior en lugar de sustituirlo como si nunca hubiera existido.

En el v1.6:
- Entrada 021 es «primera extracción del subsistema HUD».
- Entrada 022 crea la primera expedición de control de acceso a un hábitat.
- Entrada 023 recupera la asignación de puesto dentro de la misión y conserva la escena C.I.S.P.P.H. independiente.
- La confirmación de Entrada 023 se registra como comunicación general del creador («funciona bien»), sin inventar captura ni consola no entregada.

Ver también [ANCLAJE_HISTORICO_ENTRADA_021_GENESIS_Y_DISTINCION_ORIGIN_2026-12-23.md](ANCLAJE_HISTORICO_ENTRADA_021_GENESIS_Y_DISTINCION_ORIGIN_2026-12-23.md).

## 5. Manifiesto SHA256 de GENESIS

[`archivo/GENESIS/SHA256.txt`](../../archivo/GENESIS/SHA256.txt) (Git blob `2896bfbad9da3c06ef6821de8ee3763735ecbd44`, nueve líneas) lista ocho artefactos:

- Cuatro documentos: `Ecos_del_Cosmos_Registro_de_Desarrollo_001.md`, `Ecos_del_Cosmos_concepto_completo.txt`, `Ecos_del_Cosmos_concepto_completo29.txt` y el registro maestro `...Actualizado_14-10-2026.txt`.
- Cuatro ZIP: Entradas 009, 010, 023 y el prototipo temprano de octubre.

El manifiesto proporciona los hashes de integridad del contenido archivado. No debe confundirse con los Git blob SHA mostrados en las tablas de este informe: son sistemas de hash distintos y no se comparan directamente. Los ZIP se mantienen como paquetes históricos separados; no se vuelven a empaquetar ni sobrescribir en esta auditoría.

## 6. Relación con el archivo general y C.I.S.P.P.H.

[`archivo/README.md`](../../archivo/README.md) (SHA `2167a731a65ece9d004b2b41d6f3a13d08a15ebd`) declara que:
- `GENESIS/` conserva la primera generación y remite a `SHA256.txt` para los ZIP/documentos.
- `EON/` conserva piezas descartadas; el código completo EON está en la rama congelada `eon-respaldo` (commit de cierre documentado como `5f9839d`).
- `cispph_referencias/` es material del proyecto universitario separado.

El árbol actual `archivo/GENESIS/proyecto_entrada_023/` contiene tanto módulos del juego GENESIS como una escena demostrativa `cispph_control_parqueaderos.gd/.tscn`. La escena sigue siendo un antecedente aislado, no una autorización para integrar sistemas académicos en Ecos. La misión `terminal_expediciones` y sus JSON ficticios deben evaluarse según el registro GENESIS y la decisión vigente del PO, no etiquetarse todos automáticamente como C.I.S.P.P.H.

## 7. Relaciones documentales que debe conservar la Colmena

```mermaid
flowchart TD
    V15[Maestro GENESIS 1.5 · Entrada 021/022/023] --> V16[Maestro GENESIS 1.6 · posterior a Entrada 023]
    V16 --> E21[Entrada 021 · extracción HUD]
    V16 --> E22[Entrada 022 · expedición]
    V16 --> E23[Entrada 023 · asignación de puesto]
    CON1[concepto_completo.txt · SHA f84617] --> HIST[Variante conceptual anterior]
    CON29[concepto_completo29.txt · SHA 47b011] --> DOC[docs/concepto_completo.txt · copia exacta]
    REG[Registro Desarrollo 001 · SHA f07e2] --> REGDOC[docs/Registro_de_Desarrollo_001.md · copia exacta]
    MAN[SHA256.txt] --> V16
    MAN --> ZIP[ZIP 009 / 010 / 023 / octubre]
    CIS[C.I.S.P.P.H. referencias] -. proyecto separado .-> ARCH[archivo/]
```

## 8. Acciones y límites

1. Mantener los archivos en sus rutas actuales; los pares de variantes y duplicados exactos son información de procedencia, no basura para eliminar.
2. Añadir enlaces explícitos desde la Colmena a los cuatro documentos maestros/conceptuales principales, al manifiesto y al README de archivo, explicando sus diferencias.
3. Mantener el registro maestro v1.6 como referencia histórica GENESIS posterior a Entrada 023; no presentarlo como estado actual de ORIGIN.
4. Si en el futuro se requiere una única copia de consulta, crear un índice o crosswalk, no sobrescribir las variantes originales.

**No se verificó en este informe:** contenido binario de los cuatro ZIP, ejecución de escenas históricas, prueba de cada sistema GENESIS, o permiso de reutilización de recursos. El manifiesto SHA256 es integridad, no una validación funcional.

---
**Índice central:** [Documento Colmena](../COLMENA.md) — §14.121.