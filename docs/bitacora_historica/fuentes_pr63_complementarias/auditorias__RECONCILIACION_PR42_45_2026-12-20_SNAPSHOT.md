<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_PR42_45_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 6ebb636dd4cef839960441d677e1d7d9fdfe4c2f. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación de especificaciones PR #42–#45 — 20-dic-2026

## 1. Estado de los PR y relación entre sí

| PR | Base | Head | Tipo | Estado / CI |
|---|---|---|---|---|
| #42 | main | `chatgpt/universo-compartido-canonico-20261218` | Especificación de universo canónico compartido | Abierto/borrador; 0 checks |
| #43 | main | `chatgpt/planetas-virgenes-catastrofes-ecologia-20261218` | Planetas vírgenes, catástrofes y renovación ecológica | Abierto/borrador; 0 checks |
| #44 | main | `chatgpt/evolucion-ramificada-y-bucle-jugable-20261218` | Evolución ramificada y bucle jugable | Abierto/borrador; 0 checks |
| #45 | `claude/origin001-e010p-microbio-sensorial` | `chatgpt/ORIGIN001-E010v2-etiqueta-fotorreceptor-20261218` | Corrección de etiqueta + prueba automatizada escrita | Abierto/borrador; 0 checks; prueba no ejecutada |

Los PR #42–#44 son documentos complementarios sobre una misma arquitectura y parten directamente de main. No son código integrado. #45 depende de la rama experimental #31, no de main; su cambio no corrige el código de main mientras no se integre una cadena aprobada.

## 2. PR #42 — Universo canónico compartido

**Requisito confirmado por el PO:** un solo universo lógico para todos; galaxias, sistemas, estrellas, planetas, historia y IDs son comunes. Una partida nueva selecciona ubicación de inicio dentro de ese universo, no genera un universo nuevo ni cambia el pasado del planeta.

Propuesta técnica:
- separar `universe_id`, semilla maestra, versión de generador y esquema;
- IDs estables para galaxia/sistema/estrella/planeta/luna/sitio/hábitat;
- semilla de selección de inicio separada de la identidad global;
- historia prebiótica, geología y propiedades basales ligadas al planeta;
- StartContext único consumido por selector, cinemática, guardado y mundo;
- base canónica determinista separada de estado mutable de poblaciones/linajes/ecosistemas;
- generación bajo demanda/LOD y posible distribución entre shards/servidores sin universos incompatibles.

**Pendiente:** tamaño/distribución del universo, política de asignación de nuevos jugadores, tiempo global, evolución de planetas inactivos, convivencia de linajes/jugadores, sincronización offline-online y backend. El modo online no está implementado.

## 3. PR #43 — Planetas vírgenes y catástrofes

**Regla confirmada por el PO:** partida nueva independiente solo puede empezar en un planeta completamente sin vida previa, no solo en un sitio deshabitado. Planeta con biosfera activa o extinta conserva su historia y no se convierte automáticamente en virgen.

Estados propuestos: ABIOTIC_HABITABLE, ABIOTIC_UNSUITABLE, ORIGIN_RESERVED, BIOSPHERE_ACTIVE, COMPLEX_BIOSPHERE y EXTINCT_AFTER_LIFE. Asignación futura atómica para evitar que dos jugadores reciban el mismo planeta como origen exclusivo contradictorio.

**Excepción futura confirmada:** incorporarse a un planeta con vida como descendiente real de una criatura de un amigo, por reproducción y herencia compartidas; no teletransporte ni nuevo origen independiente.

**Catástrofes:** deben surgir de condiciones y causas del universo, tener escala/consecuencias coherentes y ser eventos del mundo, no castigos arbitrarios. La limpieza técnica nunca debe matar organismos ni destruir planetas para liberar memoria. LOD, agregación poblacional, descarga y presupuestos son sistemas separados. Los eventos globales futuros deben tener event_id canónico.

**Ciencia y límites:** agujeros negros no son aspiradoras; supernovas/GRB no esterilizan automáticamente todo planeta; agujeros de gusano/blancos son hipotéticos/no observados; fragmentos planetarios pueden alcanzar otros cuerpos, pero transferencia de vida viable es excepcional e incierta.

## 4. PR #44 — Evolución ramificada y bucle jugable

Principios:
- evolución por variación heredable y éxito reproductivo diferencial, sin finalidad predeterminada;
- cada planeta tiene historia biológica persistente;
- individuo, linaje, especie y clado son conceptos separados;
- fenotipo y capacidades emergen de rasgos compatibles y sus costes;
- el jugador orienta el linaje entre variantes viables, no compra órganos universales;
- inteligencia, multicelularidad y tecnología son posibilidades, no finales obligatorios;
- etapas de juego no son una filogenia universal.

Bucle propuesto: **percibir → sospechar → investigar → experimentar → interpretar → adaptarse → reproducirse → observar consecuencias**. Se recomienda una experiencia vertical de 3–5 minutos en un hábitat: fenómeno legible, 1–2 recursos funcionales, estrés, respuesta sensorial, acción, crecimiento/división, diferencia heredable y consecuencia persistente.

La auditoría del commit E010p identifica brechas ya descritas en S-005–S-010: movimiento controlable sin órgano, moléculas que dan ADN, energía ausente, fotorreceptor/fototrofia confundidos, espinas sin amenaza, hijas solo visuales, lisis que reinicia, microbios sensoriales sin ecología y peligro ambiental agregado. PR #44 recomienda conservar la arquitectura útil y corregir por bloques, no reescribir todo.

## 5. PR #45 — Corrección de fotorrecepción/fototrofia

Cambios:
- `Genoma.dieta()` deja de llamar mixótrofo al organismo por tener fotorreceptor;
- etiqueta ingestión y percepción de luz por separado;
- no implementa metabolismo fototrófico;
- añade `prueba_genoma_dieta.gd` con cinco casos.

Estado: la prueba no se ejecutó por falta de Godot 4.7.2 en el entorno de trabajo. HEAD de PR #45 no tiene check-runs publicados. Es una corrección textual y una prueba escrita, no una función metabólica. La parte también reduce daño UV en main, así que el diseño futuro debe separar sensor lumínico y pigmento fotoprotector.

## 6. Relación con la auditoría del código main

Los hallazgos estáticos de main son coherentes con las especificaciones:
- S-001/S-002: selector restringido a galaxia 0 y atmósfera N₂/O₂; no satisface cinco hábitats ni origen prebiótico.
- S-003: falta identidad global/versionada y estado compartido del planeta.
- S-004: evolución estelar sorteada sin masa/edad coherentes.
- S-005: fotorreceptor etiquetado como mixotrofía/fototrofía.
- S-006–S-010: energía, descendencia autónoma, variación heredable, muerte/linaje y mecánicas de hábitat incompletas.

## 7. Orden recomendado de reconciliación

1. Asegurar que la especificación del universo canónico y los planetas vírgenes se trate como requisito de diseño, no como implementación.
2. Definir el contrato mínimo de StartContext, IDs y semilla antes de cambiar el generador.
3. Corregir primero los errores de coherencia científica pequeños (fotorreceptor ≠ fototrofia) con prueba ejecutada.
4. Definir energía, nutrición y estrés por separado.
5. Resolver variación heredable, descendencia y linaje antes de ampliar el catálogo de partes.
6. Diseñar la selección de planeta virgen y estados de biosfera sin introducir online prematuramente.
7. Mantener catástrofes, LOD y limpieza técnica como sistemas independientes.
8. No fusionar PR #42–#45 automáticamente ni mezclar sus ramas.

**Límite:** revisión documental/estática. No se ejecutaron las pruebas de #45, no se validó el online, no se modificó main y no se aprobó integración.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.35. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
