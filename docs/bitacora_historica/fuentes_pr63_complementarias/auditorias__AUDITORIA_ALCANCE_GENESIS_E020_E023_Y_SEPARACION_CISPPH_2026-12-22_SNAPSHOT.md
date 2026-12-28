<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 14c403b7a3529080c27cf447feb0aee3b46544f0. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación del alcance GENESIS E020–E023 y la separación C.I.S.P.P.H. — 22-dic-2026

**Alcance:** archivo histórico GENESIS, snapshot Entrada 023 y proyecto académico C.I.S.P.P.H.  
**Método:** lectura del README de archivo, registros maestros v1.5/v1.6 y auditorías históricas ya existentes, más contraste con la instrucción vigente del PO sobre no tratar GENESIS E020–E023 como código activo de Ecos. No se movieron archivos ni se ejecutó el ZIP.

## 1. Instrucción de autoridad del PO

La instrucción vigente del PO es mantener GENESIS E020–E023 como material histórico relacionado con C.I.S.P.P.H., no como código activo del videojuego Ecos del Cosmos. Esta directriz debe gobernar la recuperación y cualquier propuesta de reutilización: no copiar ni integrar código de esas entradas en ORIGIN/main por el solo hecho de que estén archivadas bajo el repositorio Ecos.

## 2. Qué dicen los archivos históricos

- `archivo/README.md` declara que GENESIS (Entradas 001–023) se conserva como primera generación y que EON es otra generación histórica; no convierte el contenido en código activo.
- `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt` (v1.6) describe Entrada 023 como recuperación de la asignación de puestos de la misión «Expedición: Protocolo de Umbral» y dice que conserva una escena demostrativa independiente de C.I.S.P.P.H.
- La copia embebida `archivo/GENESIS/proyecto_entrada_023/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_14-10-2026.txt` es v1.5 y un snapshot anterior; no usarla como la última revisión documental.
- La auditoría histórica existente clasifica `scenes/demostraciones/cispph_control_parqueaderos.gd/.tscn` como demo académica aislada y `scenes/misiones/terminal_expediciones.gd` + `data/misiones/puerta_umbral.json` como misión ficticia de Ecos. Esa es la interpretación del informe histórico, no autorización de integración.
- La auditoría estructural de E023 registra 21 scripts y 11 JSON en el snapshot; el ZIP tiene 55 archivos y coincide 55/55 por ruta/CRC32 con la carpeta archivada.

## 3. Por qué se registra como discrepancia de alcance

Los documentos archivados describen una misión ficticia de Ecos y una demo C.I.S.P.P.H. separada. La instrucción posterior del PO amplía el límite de recuperación: E020–E023 deben conservarse como historia relacionada con C.I.S.P.P.H. y no tratarse como código activo de Ecos. Puede ser una diferencia entre:
- pertenencia narrativa/funcional descrita en el registro de 14-oct;
- relación histórica con el proyecto académico y su contexto;
- elegibilidad de los archivos para reutilización en el videojuego actual.

No se debe resolver esta diferencia moviendo, borrando o reescribiendo el archivo histórico. La instrucción del PO prevalece para el estado actual de desarrollo: E020–E023 no son fuente de código activo ni módulos autorizados para ORIGIN.

## 4. Clasificación provisional segura

| Material | Estado de conservación | Uso permitido en Ecos actual |
|---|---|---|
| GENESIS E020–E023 como registros históricos | Archivo histórico relacionado con C.I.S.P.P.H.; preservar hashes y contexto | Solo consulta histórica; no copiar ni integrar código |
| Demo `cispph_control_parqueaderos.gd/.tscn` | Material académico C.I.S.P.P.H. aislado | No integrar ni depender técnicamente de él |
| Misión `terminal_expediciones.gd` y `puerta_umbral.json` | Parte del snapshot histórico; los informes antiguos la describen como ficción de Ecos, pero no se autoriza rescatarla como código activo | No integrar; si se desea rescatar la idea, reespecificar desde cero y pedir aprobación PO |
| ZIP Entrada 023 y proyecto extraído | Fuente binaria histórica; 55 archivos, hash/CRC registrados | No ejecutar ni importar como base actual sin decisión y pruebas específicas |
| Documentos maestros v1.5/v1.6 | Fuentes históricas de visión/decisiones | Consultar con fecha/versión; no sustituir documentos actuales |

## 5. Fuentes conectadas

- [Archivo de generaciones](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/main/archivo/README.md)
- [ZIP Entrada 023](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/main/archivo/GENESIS/entregas)
- [Snapshot extraído Entrada 023](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/main/archivo/GENESIS/proyecto_entrada_023)
- [Referencias C.I.S.P.P.H. archivadas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/main/archivo/cispph_referencias)
- [Repositorio C.I.S.P.P.H. independiente](https://github.com/SrMrLDavid/CISPPH)
- [Auditoría histórica ZIP 023 y separación](AUDITORIA_HISTORICA_ZIP023_OCTUBRE_Y_SEPARACION_CISPPH_2026-12-21.md)
- [Auditoría estructural GENESIS E023](AUDITORIA_GENESIS_E023_MODULOS_Y_DATOS_2026-12-20.md)

## 6. Pendientes

1. El PO debe confirmar si quiere que la Colmena catalogue E020–E023 como una colección relacionada con C.I.S.P.P.H. completa o que se clasifique cada archivo de la snapshot individualmente; mientras tanto, prevalece «histórico, no código activo».
2. Mantener la demo C.I.S.P.P.H. en cuarentena documental y sin dependencias con Ecos.
3. Si se rescata alguna idea narrativa de «Protocolo de Umbral», reescribirla como diseño original separado del código/negocio académico.
4. No mover ni borrar ZIP, proyecto extraído, scripts o registros; conservar SHA/CRC y ubicación histórica.
5. No usar la presencia del ZIP en `archivo/GENESIS/entregas` como prueba de que el proyecto académico sea parte del videojuego.

**Estado al 22-dic-2026:** límite de reutilización corregido conforme a la instrucción del PO; la clasificación histórica por archivo permanece pendiente de confirmación. No se modificó main, el archivo GENESIS ni C.I.S.P.P.H.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia §14.114. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene la discrepancia de alcance.
