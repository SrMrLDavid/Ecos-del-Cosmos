# Lote 009 — poblaciones, nichos ecológicos y simulación por relevancia

**Estado:** contratos y datos preparados; fuera del runtime.  
**Fecha:** 28-dic-2026.  
**Rama:** `preparacion/integracion-capacidades-v1`.

## Fuentes de Ecos examinadas

- `juego/scripts/etapas/celula/mundo_micro.gd`: calcula corrientes, luz, calor, riqueza química, peligro, frío y límites físicos.
- `juego/datos/habitats.json`: cinco perfiles de microhábitat. La nota declara distancias del mapa en mm y flujos en mm/s.
- `juego/scripts/etapas/celula/sim_celula.gd`: mantiene 210 moléculas; se desplazan, se recogen y se reponen. La riqueza del hábitat regula la fracción activa.
- `juego/scripts/etapas/celula/microbios.gd` y `juego/datos/microbios.json`: 3–8 agentes sensoriales deterministas por semilla, con paso fijo y reacción al pulso. El código y el catálogo dicen que no comen ni se reproducen.
- `juego/datos/perfiles_planetarios_genesis.json`: cinco perfiles planetarios con recursos y gases; sus propias notas advierten que humedad/temperatura son parámetros normalizados del prototipo, no medidas físicas.
- Fuente histórica: `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`, sección 8, especialmente el bloque sobre control de poblaciones y rendimiento.

## Requisitos históricos recuperados

La fuente pide evitar crecimiento indefinido de entidades, usar simulación de baja resolución para criaturas lejanas, permitir migraciones, competencia por recursos, extinciones naturales y ciclos ecológicos, y mantener reglas transparentes. También advierte que los cataclismos no deben aparecer como castigos técnicos invisibles; si reducen poblaciones, deben tener explicación ambiental/narrativa y señales razonables.

## Hallazgo actual

Ecos ya tiene un modelo ambiental celular con gradientes y moléculas, pero no una biosfera simulada: no hay todavía red trófica, reproducción de poblaciones NPC, migración de especies ni agregación ecológica persistente. Los microbios actuales son agentes sensoriales visuales y no deben contabilizarse como ecología completa.

## Decisiones de arquitectura

1. Separar **nicho de especie**, **estado agregado de población** y **nivel de simulación**.
2. Mantener la simulación individual completa solo para organismos cercanos, importantes o implicados en una amenaza activa.
3. Agrupar agentes locales cuando sus interacciones detalladas no cambien la experiencia; representar poblaciones regionales mediante cantidades, distribución por etapas y tendencias.
4. Mantener las poblaciones lejanas en estado dormante/ocasional, sin borrar sus historias ni convertir la baja frecuencia en muerte automática.
5. Los límites de población deben depender de recursos, espacio, reproducción, mortalidad, migración y hábitat; no introducir cataclismos artificiales solo para liberar CPU.
6. La ecología no debe duplicar `MundoMicro` ni la simulación celular. Los perfiles de nicho consumen variables ambientales existentes y futuras; no crean un segundo mundo físico.
7. Los valores LOD se marcan provisionales y deben medirse con Godot 4.7.2, renderer Compatibility y hardware objetivo antes de fijarse.

## Artefactos creados

- `contratos/perfil_poblacion.gd`: rol ecológico, dieta, mínimos, objetivos, capacidad y recursos.
- `contratos/estado_poblacion.gd`: instantánea agregada, distribución por etapas, presión de recursos y tendencia.
- `contratos/perfil_lod_poblacional.gd`: distancias con unidad explícita, intervalos de actualización y límite de agentes detallados.
- `contratos/selector_lod_poblacional.gd`: selección determinista entre detalle individual, grupo local, población agregada y estado dormante; importancia/amenaza solicitan detalle y declaran si necesitan una reserva prioritaria cuando el presupuesto normal está lleno.
- `datos/mapa_ecologia_actual.json`: fuentes actuales y brechas.
- `datos/perfiles_poblacionales.json`: nichos originales de productor, consumidor, descomponedor y simbionte; todos propuestos.
- `datos/perfiles_lod_ecologico.json`: dos perfiles provisionales no medidos.
- `datos/pruebas_poblacion_lod.json`: casos declarativos de capacidad y selección LOD.

## Validación realizada y pendiente

- Los cuatro JSON se parsearon correctamente: cuatro perfiles de población, dos perfiles LOD, dos casos de población y ocho casos LOD; se verificaron IDs únicos, referencias, orden de umbrales/frecuencias y presupuesto de detalle. Un caso importante/amenaza puede solicitar una reserva prioritaria explícita.
- GDScript no se ha parseado ni ejecutado con Godot 4.7.2; no se afirma compilación.
- Pendiente: pruebas headless de niveles LOD, reservas prioritarias, conservación de tendencias y consistencia de conteos agregados.
- Pendiente: benchmarks de CPU/RAM con 1–2 GB de RAM y GPU Compatibility antigua; los radios y frecuencias no están calibrados.
- No se modificó `juego/`, escenas, autoloads ni partidas guardadas.
