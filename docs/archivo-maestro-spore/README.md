# Archivo maestro de referencia — Spore P1/P2

**Fecha de inventario:** 2026-12-18  
**Estado:** inventario exhaustivo de entradas ZIP y hashes de contenido generados en el entorno de trabajo; transferencia del manifiesto completo a GitHub pendiente. No equivale a haber almacenado los bytes originales en el repositorio.

## Propósito

Conservar una referencia persistente y verificable para estudiar los paquetes P1/P2 en futuras sesiones y reconstruir conocimiento técnico independiente para Ecos del Cosmos. Este archivo es un índice de procedencia, no una autorización para redistribuir los recursos originales.

## Verificación de los archivos fuente

Ambos ZIP fueron abiertos con Python, se enumeraron todas sus entradas y se ejecutó `ZipFile.testzip()`. Resultado: no se detectaron entradas corruptas.

| Dato | P1 | P2 |
|---|---:|---:|
| Archivo | `Spore (Game & Graphics)(P1).zip` | `Spore (Game & Graphics)(P2).zip` |
| Tamaño comprimido | 515,883,662 bytes | 359,109,915 bytes |
| SHA-256 del ZIP | `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb` | `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa` |
| Entradas ZIP | 15,641 | 34,921 |
| Archivos regulares | 15,413 | 34,581 |
| Directorios | 228 | 340 |
| Tamaño descomprimido de archivos | 1,094,948,714 bytes | 742,233,044 bytes |
| Integridad ZIP | testzip: OK | testzip: OK |

**Total:** 50,562 entradas ZIP (49,994 archivos y 568 directorios), 1,837,181,758 bytes descomprimidos y 874,993,577 bytes comprimidos.

## Manifiestos completos generados

Se generaron dos CSV exhaustivos, uno por paquete. Cada fila incluye:
- paquete;
- ruta interna exacta;
- tipo (archivo/directorio);
- extensión;
- tamaño en bytes;
- CRC32 registrado en ZIP;
- SHA-256 del contenido descomprimido para cada archivo;
- método de compresión.

Archivos generados en esta sesión:
- `manifiesto_completo_P1.csv`
- `manifiesto_completo_P2.csv`

**Importante:** los CSV se generaron y quedaron disponibles como archivos de salida de la sesión, pero todavía no se han incorporado a GitHub. Este informe no debe confundirse con la transferencia de esos manifiestos ni con una copia binaria de los ZIP.

## Extensiones más frecuentes

### P1
- `.dds`: 3,556
- `.prop_t`: 2,723
- `.png`: 2,329
- `.anim_t`: 2,223
- `.locale`: 1,955
- `.rw4`: 1,772
- `.blockdata`: 282
- `.cell_t`: 223
- `.structure_t`: 169

### P2
- `.prop_t`: 9,266
- `.pfx`: 9,016
- `.png`: 6,522
- `.rw4`: 2,523
- `.gmsh`: 2,419
- `.dds`: 1,574
- `.blockdata`: 1,267
- `.smt_t`: 429
- `.spui`: 397
- `.shader`: 230

## Restricciones y estrategia de conservación

El repositorio `SrMrLDavid/Ecos-del-Cosmos` es público. No se deben subir indiscriminadamente imágenes, modelos, sonidos, scripts ni otros recursos propietarios de Spore sin una base de derechos y autorización verificadas. Un repositorio privado tampoco convierte automáticamente en redistribuible material de terceros. Además, los ZIP suman aproximadamente 835 MiB comprimidos y superan el límite de 100 MB por archivo de Git normal; Git LFS tiene cuotas y condiciones propias.

La ruta segura de trabajo es:
1. Conservar un manifiesto exhaustivo y verificable con rutas y hashes.
2. Documentar el análisis de cada lote y los hallazgos técnicos generales.
3. Crear en Ecos del Cosmos código, geometría, texturas, animaciones y diseños independientes.
4. Almacenar en GitHub los documentos, especificaciones, código original y recursos cuya licencia/procedencia permita incorporarlos.
5. Mantener los ZIP originales bajo custodia del PO en un medio de almacenamiento propio permitido, y volver a adjuntarlos cuando una sesión necesite inspección binaria si no existe una vía persistente autorizada.

## Plan de estudio por lotes

Prioridad inicial:
1. Editor de criaturas y anatomía modular: `creature_rigblock~`, `editor_rigblock~`, `editors_creature~`.
2. Animación: `animations~` y archivos `.anim_t`, `.gait_t`.
3. Materiales, piel y shaders: `skinPaint_script~`, `skinPaint_texture~`, `materials_shaders~`.
4. Efectos: `gameEffects_3~`, `.pfx`.
5. Interfaz: `layouts_atlas_2~`, `.spui`, atlas y estados de controles.
6. Entornos, construcción, destrucción y datos de mundo.

Cada lote tendrá un informe de rutas exactas inspeccionadas, hashes, interpretación verificada, hipótesis, limitaciones, propuesta original para Godot y pruebas pendientes.

## Relación con 010A/010B

El PO pidió detener nuevas modificaciones del juego hasta avanzar primero en la conservación y documentación de P1/P2.

Después:
- **010A primero:** sistema visual global y coherente (interfaz, menús, HUD, fondos, carga, transiciones y presentación).
- **010B después:** organismos, anatomía, materiales, animación y editor.
- No declarar terminada ninguna entrada hasta contar con implementación, revisión, pruebas documentadas y aceptación del PO.

## Estado de este commit

- [x] ZIP P1 y P2 accesibles en el entorno de esta sesión.
- [x] Integridad ZIP comprobada.
- [x] SHA-256 de ambos ZIP calculado.
- [x] Todas las entradas enumeradas.
- [x] SHA-256 individual calculado para cada archivo regular.
- [x] CSV completos generados en el entorno de trabajo.
- [ ] CSV completos incorporados a GitHub.
- [ ] Copia binaria persistente autorizada definida.
- [ ] Análisis profundo por lotes iniciado.
- [ ] Implementación nueva 010A iniciada.

Este documento registra con precisión el estado real; no afirma que el contenido binario original ya esté almacenado en GitHub.
