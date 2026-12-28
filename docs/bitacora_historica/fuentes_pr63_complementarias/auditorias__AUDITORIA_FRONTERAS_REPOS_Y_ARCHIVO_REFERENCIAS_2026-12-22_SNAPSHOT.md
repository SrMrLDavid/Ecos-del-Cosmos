<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_FRONTERAS_REPOS_Y_ARCHIVO_REFERENCIAS_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: d5e902e21faa833f2cab7ccde72400cc37c59968. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de fronteras entre repositorios y archivo de referencias — 22-dic-2026

**Alcance:** Ecos del Cosmos, biblioteca privada de Spore y C.I.S.P.P.H.  
**Método:** inspección de árboles raíz, README y rutas de archivo consultadas en GitHub. No se descargaron ni ejecutaron paquetes completos; no se copiaron activos ni código.

## 1. Repositorios y responsabilidades

### 1.1 Ecos del Cosmos

Repositorio principal: [SrMrLDavid/Ecos-del-Cosmos](https://github.com/SrMrLDavid/Ecos-del-Cosmos).

El README de `archivo/README.md` establece que lo anterior a ORIGIN se conserva sin tocar:
- `archivo/GENESIS/`: primera generación, entradas 001–023; incluye `SHA256.txt`, documentos, entregas y proyecto de Entrada 023.
- `archivo/EON/`: piezas descartadas de la segunda generación; el código completo de EON se mantiene en la rama `eon-respaldo` (commit citado en README: `5f9839d`).
- `archivo/cispph_referencias/`: material del proyecto universitario, separado de Ecos.

La carpeta `archivo/cispph_referencias/` contiene seis scripts GDScript: `ajustes.gd`, `audio_sim.gd`, `filtro_vhs.gd`, `monitor_camaras.gd`, `persona3d.gd` y `vehiculo3d.gd`. Su ubicación y README los clasifican como material de C.I.S.P.P.H.; no deben tratarse como código activo de Ecos ni integrarse por conveniencia.

### 1.2 Biblioteca privada de Spore

Repositorio: [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos).

El README declara que el repositorio es un archivo privado para paquetes P1/P2 aportados por el PO, que los originales deben conservarse sin modificar y que los análisis/reconstrucciones para Ecos se documentan por separado. También exige distinguir inspección real de inferencia y limita la reutilización por derechos/licencias.

**Diferencia entre estructura prevista y árbol actual:** el README describe como estructura prevista `originales/`, `manifiestos/`, `estudios/`, `reconstrucciones_independientes/` y `docs/`; el árbol raíz consultado muestra actualmente `.gitattributes`, `README.md` y `Spore (Game & Graphics)/`. Por tanto, esas carpetas descritas son un objetivo/documentación de organización, no rutas que se deban asumir existentes en el árbol actual.

La carpeta `Spore (Game & Graphics)/` contiene un árbol muy grande de recursos y directorios identificados por hashes. La auditoría previa registró 50.565 entradas; esta revisión no pretende interpretar todos los recursos binarios. El README indica reglas Git LFS para ZIP y formatos binarios y advierte que privacidad no equivale a licencia de reutilización.

### 1.3 C.I.S.P.P.H.

Repositorio independiente: [SrMrLDavid/CISPPH](https://github.com/SrMrLDavid/CISPPH).

Su README lo identifica como proyecto académico de Diseño de Software I para control de ingreso/salida de parqueaderos. El árbol raíz contiene `docs/`, `prototipo-arduino/`, `simulador/`, `sistema-python/` y `web/`. Su README y `docs/README.md` describen documentación APA 7, simulador Godot, prototipo Arduino, sistema Python y página web.

La presencia de `archivo/cispph_referencias/` dentro del repositorio Ecos está declarada como archivo de referencia separado; no convierte C.I.S.P.P.H. en parte del videojuego. La clasificación histórica de GENESIS/E023 debe mantenerse por archivo, porque algunas piezas son una misión ficticia de Ecos y solo otras pertenecen al prototipo académico.

## 2. Límites de uso

- No copiar scripts, modelos, texturas, audio, interfaces, binarios ni otros activos de Spore a Ecos.
- No interpretar que un repositorio privado concede derechos de autor o distribución.
- Estudiar problemas de diseño y reconstruir soluciones propias con documentación de procedencia.
- No trasladar requisitos, parqueaderos, UML, sistema Python, Arduino o lógica del proyecto C.I.S.P.P.H. al videojuego.
- Mantener los archivos originales de GENESIS/EON como fuentes históricas; no sustituirlos por resúmenes ni reescribirlos durante la auditoría.

## 3. Conexiones necesarias en la Colmena

La Colmena debe enlazar:
- el [README del archivo de generaciones](https://github.com/SrMrLDavid/Ecos-del-Cosmos/blob/main/archivo/README.md);
- el [directorio de referencias C.I.S.P.P.H. archivadas](https://github.com/SrMrLDavid/Ecos-del-Cosmos/tree/main/archivo/cispph_referencias);
- el [repositorio privado de Spore](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos) y su [README de procedencia/LFS/derechos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/blob/main/README.md);
- el [README de C.I.S.P.P.H.](https://github.com/SrMrLDavid/CISPPH/blob/main/README.md) y su [índice documental](https://github.com/SrMrLDavid/CISPPH/blob/main/docs/README.md).

Estas conexiones son referencias de frontera, no invitaciones a fusionar repositorios.

## 4. Límites de esta auditoría

- No se verificaron los 50.565 recursos Spore uno por uno.
- No se compararon hashes de todos los binarios del repositorio privado.
- No se realizó auditoría funcional completa de C.I.S.P.P.H.; solo se identificaron sus límites y estructura.
- No se modificaron los tres repositorios, sus ramas, archivos ni configuraciones.

**Estado al 22-dic-2026:** fronteras de repositorios verificadas a nivel de árbol raíz/README y rutas críticas. La inspección profunda por familias Spore y la reconciliación histórica de archivos concretos siguen abiertas.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia §14.111 y §14.13. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene el análisis de fronteras y procedencia.
