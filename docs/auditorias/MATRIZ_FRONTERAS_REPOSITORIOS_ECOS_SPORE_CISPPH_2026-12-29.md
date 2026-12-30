# Matriz de fronteras entre repositorios — Ecos, Spore y C.I.S.P.P.H. — 29-dic-2026

**Propósito:** fijar qué información vive en cada repositorio, cómo se relacionan y qué no debe transferirse. Esta matriz describe fronteras de custodia; no concede licencias ni autoriza integraciones.

## 1. Vista general verificada

| Repositorio | Visibilidad | main verificado | Árbol main | Función permitida en el conjunto |
|---|---|---|---:|---|
| `SrMrLDavid/Ecos-del-Cosmos` | Público | `a09e6102446679c040c282407b2ab6171a47163c` | 14.417 entradas | Proyecto de videojuego, documentación, decisiones, código propio, pruebas e índice/submódulo de referencias. |
| `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos` | Privado | `654c775177044faa5a523bb6a4bef4caeb1b66f2` | 50.565 entradas | Archivo de referencia Spore y documentación de estudios; no es runtime de Ecos ni fuente de assets redistribuibles. |
| `SrMrLDavid/CISPPH` | Público | `fd9c2e1021c97f6e20234008c4d7a8adf94db6f5` | 155 entradas | Proyecto académico independiente; permanece fuera del canon, runtime y backlog funcional de Ecos. |

Los árboles recursivos de los tres `main` fueron consultados completos y devolvieron `truncated=false`. Los tamaños son cortes del repositorio, no medidas de importancia o actividad.

## 2. Relaciones Git reales

### Ecos → Spore privado

Ecos `main` tiene un único submódulo:

- Ruta: `referencias/spore-archivo/`.
- URL: `https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos.git`.
- Rama declarada: `carga/referencias-spore-p1-p2`.
- Commit fijado por el árbol de Ecos: `37da35485aece7c86ed9af4385b83730414a808d`.

Ese commit contiene 49.994 archivos Game & Graphics, 29.771 Audio y 1 Player Creations. El `main` privado, en cambio, contiene solo Game & Graphics (49.994 archivos). El submódulo no importa esos binarios al runtime Godot ni los copia a GitHub público; solo fija la referencia a un commit privado que requiere permisos.

### Spore privado y C.I.S.P.P.H.

No se encontraron archivos `.gitmodules` en `main` privado Spore ni en `main` de C.I.S.P.P.H. No hay submódulos ni referencias Git directas entre esos dos repositorios. Tampoco hay submódulo de C.I.S.P.P.H. en Ecos.

## 3. Custodia y límites

| Material | Repositorio de custodia | Qué sí se permite | Qué no se debe hacer por inferencia |
|---|---|---|---|
| Código, escenas, datos y recursos originales del videojuego | Ecos del Cosmos | Modificar según directrices del PO, pruebas y contratos del proyecto. | No sustituir con prototipos externos ni copiar código/activos de Spore/C.I.S.P.P.H. sin análisis y permiso. |
| Binarios, imágenes, modelos, audio y otros archivos de referencia Spore | Repositorio privado Spore | Inventariar, estudiar metadatos y comparar flujos o principios generales. | No redistribuir ni incorporar al juego recursos expresivos protegidos, bancos de sonido, voces, texturas, modelos o código propietario. |
| Manifiestos, estudios y notas derivadas sobre Spore | `Ecos/docs/referencias/spore/` y repositorio privado según su origen | Mantener índices, metadatos de Git blob, procedencia y resultados de investigación sin copiar los activos. | No interpretar un manifiesto exacto como permiso de uso ni como validación científica/funcional del recurso. |
| Requisitos, documentos, datos, código y entregas académicas C.I.S.P.P.H. | Repositorio C.I.S.P.P.H. y su propio entorno | Mantenerlos en su proyecto. Solo metodologías genéricas podrán inspirar el proceso de Ecos si el PO las adopta expresamente. | No transferir reglas de negocio, datos, participantes, normativa, entregables, arquitectura ni código a Ecos. |
| Bitácora bruta mixta suministrada por el PO | Fuente original del usuario/conversación | Conservar hash, estructura y procedencia; extraer y organizar solo el contenido de Ecos en sus documentos especializados. | No subir el archivo combinado íntegro a Ecos ni a C.I.S.P.P.H. ni separar/corregir el original de forma que se pierda su integridad. |

## 4. Puntos sensibles de procedencia

1. **Archivo histórico GENESIS E020–E023:** la instrucción posterior del PO establece que debe conservarse como historia relacionada con C.I.S.P.P.H., no como código activo de Ecos ni contenido para ORIGIN. No importar la demo, misión ni JSON históricos a ORIGIN; cualquier idea general que se quiera rescatar debe reespecificarse desde cero y obtener aprobación.
2. **Muestras de I, Voyager y Voxel Destruction bajo `juego/`:** son familias externas/prototipos identificados en el inventario estructural. Su presencia en el repositorio público de Ecos no las convierte en código propio; mantener procedencia/licencia y aislamiento.
3. **Spore Audio:** el inventario confirma 20.411 archivos `.snr` en blobs Git normales, no LFS. La decisión de cambiar almacenamiento pertenece al archivo privado y requiere plan separado; no afecta al runtime de Ecos.
4. **Manifiestos Spore:** diez CSV de Game & Graphics y cinco CSV Audio están centralizados públicamente en `docs/referencias/spore/manifiestos/`. Sus rutas, Git blob SHA y tamaños coinciden con los árboles remotos. Eso no autoriza copiar assets ni prueba licencias.
5. **PR #5 privada:** sigue abierta/en borrador y sin fusionar. La existencia de sus estudios/manifiestos copiados al repo público no altera el estado de esa PR ni hace públicos los binarios privados.

## 5. Relaciones y transferencias permitidas

- Ecos puede enlazar el repositorio privado Spore mediante el submódulo y enlazar índices/manifiestos públicos. No debe cargar la biblioteca de referencia desde el runtime distribuido.
- Una investigación de Spore puede generar una ficha funcional original para Ecos: necesidad, comportamiento observado, principio general, implementación propia, dependencia/licencia y pruebas. No puede convertirse directamente en copia de arte, audio, código o diseño expresivo.
- Una práctica genérica de trazabilidad de C.I.S.P.P.H. solo pasa a Ecos cuando el PO la aprueba expresamente y se vuelve a especificar como práctica del videojuego; no se copia el contexto académico.
- Ninguna PR, submódulo o manifiesto equivale a aceptación del PO. Todo enlace de repositorio debe registrar rama/commit y su fecha de corte.

## 6. Evidencias relacionadas

- [Grafo micelial documental](../bitacora_historica/GRAFO_MICELIAL_DOCUMENTAL.md) — representa las raíces, aristas y límites entre proyectos.
- [Frontera documental C.I.S.P.P.H.](../bitacora_historica/CISPPH_SEPARADO.md) — regla explícita de separación.
- [Auditoría del repositorio privado Spore](AUDITORIA_REPOSITORIO_SPORE_PRIVADO_2026-12-29.md) — PR, ramas, submódulo, manifiestos y LFS.
- [Inventario externo de `juego/`](../INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md) — proyectos coexistentes, procedencia y aislamiento.
- [PR #69 — expediente documental de Ecos](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/69).
- [Repositorio privado Spore](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos) — acceso sujeto a permisos.
- [Repositorio C.I.S.P.P.H.](https://github.com/SrMrLDavid/CISPPH) — proyecto independiente.

## 7. Estado y límites de esta matriz

Las relaciones Git, los HEAD de `main`, la ruta del submódulo y la estructura de los tres repositorios se comprobaron en esta pasada. La matriz no audita cada archivo privado Spore o C.I.S.P.P.H., no revisa sus licencias individuales ni transfiere contenido. C.I.S.P.P.H. no fue modificado.

**Resultado:** las tres fronteras quedan documentadas y las relaciones existentes se limitan a la referencia del submódulo Spore desde Ecos. No hay integración de C.I.S.P.P.H. en el juego. Cualquier cambio futuro de custodia o transferencia necesita decisión explícita del PO.