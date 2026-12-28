<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_PROCEDENCIA_LIBRO_IDEAS_I001_I029_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 76d65555ce47fb03ea1ced7dbf2e21f427de6236. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría preliminar de procedencia del libro de ideas I-001–I-029

**Fecha:** 21 de diciembre de 2026  
**Alcance:** inventario comparativo de las versiones del libro de ideas presentes en PR #1, #14, #33 y #63. Esta revisión establece procedencia y cobertura numérica, no declara equivalencia semántica definitiva entre ideas con el mismo número.

## 1. Fuentes y cobertura detectada

| Fuente | Documento / rama | Cobertura declarada |
|---|---|---|
| PR #1 | `docs/IDEAS.md`, `docs/memoria-y-coordinacion` | I-001–I-020 |
| PR #14 | `docs/IDEAS.md`, `chatgpt/005f-procedural-trazabilidad` | I-001–I-024 |
| PR #33 | `docs/IDEAS.md`, `chatgpt/spore-archive-analysis-20261217` | I-001–I-020 y I-025–I-028 |
| PR #63 | `docs/ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md` | I-029 |

Los cuatro PR/rutas conservan historias de documentación separadas. La versión de PR #33 no es una continuación simple de PR #14: contiene I-001–I-020 y añade I-025–I-028, pero no incluye I-021–I-024. No se debe interpretar esa ausencia como una decisión de retirar o descartar esas ideas.

## 2. Riesgo principal

La coincidencia de un número no prueba que dos fichas tengan la misma redacción, intención, origen, estado o decisión del PO. Tampoco el hecho de que PR #14 tenga I-001–I-024 significa que cada idea de esa rama fue aprobada o implementada. El número sirve como identificador provisional de procedencia, no como prueba suficiente de identidad semántica.

I-029 es una propuesta de menú/carga con una cámara procedural que recorre escalas cósmicas y biológicas. La ficha incluye la pregunta aún abierta de si los eventos vistos son decorativos o si corresponden a sucesos persistentes del universo. Sigue en la bandeja de entrada de Trello; no es autorización de implementación.

## 3. Regla provisional de conservación

1. Preservar sin editar las fuentes de PR #1, #14, #33 y #63.
2. No copiar automáticamente ideas a un libro unificado ni eliminar números ausentes.
3. Crear una matriz de procedencia por idea: número, título, versión/fuente, autor/origen, fecha, redacción exacta, relaciones con otras ideas, decisión PO, estado (propuesta/aceptada/diferida/descartada/implementada) y enlaces a PR/commits/Trello.
4. Cuando haya dos versiones de un mismo número, comparar texto y cambios semánticos antes de consolidar; conservar el historial de cada variante.
5. Mantener separadas decisión conceptual, diseño detallado, tarea autorizada, implementación y aceptación.

## 4. Pendiente

Esta auditoría no completa todavía la comparación de contenido de I-001–I-029 línea por línea ni reconcilia sus relaciones/dependencias. Quedan especialmente:
- recuperar y comparar las fichas I-021–I-024 de PR #14 frente a otras fuentes;
- contrastar I-001–I-020 entre PR #1, #14 y #33;
- verificar si I-025–I-028 aparecen en otras ramas o documentos;
- vincular I-029 con la idea del menú viva sin convertirla en diseño técnico aprobado;
- distinguir ideas decididas por el PO de propuestas del asistente o recomendaciones técnicas.

No se modificaron las fuentes originales, ninguna rama histórica ni `main`. No se cambió el estado de I-029 ni se autorizó implementación.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.60. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
