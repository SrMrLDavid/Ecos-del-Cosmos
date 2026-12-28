<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/MATRIZ_RECONCILIACION_IDEAS_I001_I029_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 3d48ee6516e5d7e8cd582675a99815dd1fa01995. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Matriz de reconciliación del libro de ideas I-001–I-029

**Fecha:** 2026-12-21  
**Alcance:** versiones de `docs/IDEAS.md` en PR #1, #14 y #33, más el documento separado I-029.  
**Método:** comparación estática de filas/IDs; no se modifica ni se fusiona el libro original.

## 1. Resultado ejecutivo

No existe una versión única del libro de ideas I-001–I-029 en main:
- main no contiene `docs/IDEAS.md`;
- PR #1 conserva I-001–I-020;
- PR #14 conserva I-001–I-024;
- PR #33 conserva I-001–I-020 y añade I-025–I-028, pero no incluye las filas I-021–I-024;
- I-029 existe como documento separado `docs/ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md` en la rama documental, no como fila de `IDEAS.md`.

Por tanto, concatenar las versiones sin reconciliación produciría un catálogo incompleto o duplicado. PR #14 y #33 son ramas documentales independientes, abiertas/borrador/no fusionadas.

## 2. Matriz por rango

| Rango | Fuente donde existe como fila | Estado de cobertura |
|---|---|---|
| I-001–I-020 | PR #1, PR #14 y PR #33 | Coinciden como conjunto de filas; conservar la versión con procedencia más completa y comparar cambios de estado antes de consolidar |
| I-021 | PR #14 | Ausente de PR #33 |
| I-022 | PR #14 | Ausente de PR #33 |
| I-023 | PR #14 | Ausente como fila en PR #33; solo aparece citado en la relación de I-028, lo que puede producir un falso positivo al contar IDs por regex |
| I-024 | PR #14 | Ausente de PR #33 |
| I-025–I-028 | PR #33 | Ausentes de PR #1/#14 |
| I-029 | Archivo independiente en rama documental | No está integrado como fila de ningún `IDEAS.md` consultado |

## 3. Contenido y autoridad de las entradas posteriores

### I-021 — catástrofes naturales
Visión futura aceptada por el PO, no implementada ni asignada a entrada oficial. La representación debe corresponder a lo que la criatura puede percibir en su etapa.

### I-022 — fenómenos estelares/galácticos/cosmológicos
Visión futura aceptada, sin etapa oficial ni mecánica definida. No convertirla en requisito de ORIGIN 001.

### I-023 — especies sapientes y sociedades
Visión de largo plazo del PO: grupos/tribus, herramientas, refugios, tecnología, naves y exploración; no exige anatomía humanoide. Vocabulario y progresión siguen pendientes de diseño.

### I-024 — trazabilidad
Directriz aprobada: registrar ideas, investigaciones, búsquedas, cambios, pruebas y decisiones con procedencia, fuentes, responsable, estado y enlaces.

### I-025 — editor anatómico por rasgos/conectores
Propuesta derivada del análisis P1/P2; catálogo filtrado por función, etapa, linaje, compatibilidad y costes. Reimplementación conceptual original; no importar piezas/datos de Spore.

### I-026 — generador paramétrico de apéndices
Propuesta matemática de curvas/perfiles y malla propia con LOD; no portar ConvertMuscle.py ni datos .mcl.

### I-027 — recetas de efectos originales
Propuesta de composición reutilizable de partículas, estelas, brillos, audio y secuencias con límites de calidad.

### I-028 — catálogo visual de descubrimientos/recursos
Propuesta de categorías, filtros, miniaturas, fichas y búsqueda para cuaderno/atlas; no copia de Sporepedia.

### I-029 — ventana viva al universo
Propuesta del PO del 20-dic para un director de cámara procedural que viaje por escalas cósmicas/planetarias/biológicas. Está separada del libro porque tiene documento propio; pendiente de investigación, diseño y decisión. La idea exige separar viñetas decorativas de eventos persistentes y no copiar composición/cámara/UI/recursos Spore.

## 4. Riesgos de consolidación

1. Tomar PR #33 como versión completa hace desaparecer I-021–I-024.
2. Tomar PR #14 como versión más nueva deja fuera I-025–I-028 e I-029.
3. Contar referencias textuales `I-023` dentro de I-028 como si fueran filas duplica la detección; el conteo debe usar filas de tabla.
4. I-021/I-022/I-023 son visión futura aceptada, no tareas inmediatas de ORIGIN 001.
5. I-024 es directriz documental aprobada, pero no significa que todos los registros históricos estén completos.
6. I-025–I-028 son propuestas derivadas de referencias, no autorizaciones para copiar archivos protegidos.
7. I-029 tiene documento independiente y no debe perderse si se reconstruye `IDEAS.md`.

## 5. Recomendación de consolidación sin mutar originales

Preparar, con aprobación del PO, una versión nueva de `docs/IDEAS.md` que:
- preserve las filas I-001–I-020 y sus estados/procedencias;
- recupere I-021–I-024 desde PR #14;
- añada I-025–I-028 desde PR #33;
- añada I-029 como fila-resumen con enlace al documento detallado;
- mantenga un historial de cambios y evite cambiar estados sin evidencia;
- marque las entradas futuras/no asignadas separadas de los requisitos de ORIGIN 001.

Hasta entonces, conservar PR #1/#14/#33 y el documento I-029 como fuentes históricas distintas. No fusionar PR ni reemplazar un archivo por otro sin autorización del PO.

**Estado:** discrepancia de cobertura I-001–I-029 confirmada; consolidación propuesta, no ejecutada.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.92. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
