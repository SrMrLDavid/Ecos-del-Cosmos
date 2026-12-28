# Estudio 004 — Correspondencia entre referencias Spore y capacidades actuales de Ecos del Cosmos

**Fecha:** 27-dic-2026  
**Base de código:** `SrMrLDavid/Ecos-del-Cosmos`, rama `main` (árbol consultado de 14.411 entradas, no truncado).  
**Fuente comparada:** estudios 001–003 y snapshot privado Spore fijado en `37da35485aece7c86ed9af4385b83730414a808d`.  
**Tipo:** mapa de capacidades y brechas. No se modificó código.

## 1. Propósito

Evitar dos errores: volver a crear sistemas que Ecos ya tiene y asumir que una capacidad de Spore está ausente solo porque su archivo tenga otro nombre. Esta comparación vincula patrones observados con los módulos propios actuales, distingue lo que ya existe de lo que está incompleto y señala lo que requiere investigación adicional.

## 2. Correspondencia: anatomía, genoma y locomoción

| Capacidad | Referencia Spore | Ecos del Cosmos actual | Estado de trabajo |
|---|---|---|---|
| Catálogo de partes y propiedades | `creature_rigblock~/`, plantillas `*.prop_t` | `juego/scripts/etapas/celula/genoma.gd`, catálogo `datos/partes.json` | Ya existe catálogo propio pequeño; ampliar tipos y datos sin duplicar el genoma. |
| Geometría procedural | mallas, hulls, escalas y referencias LOD en metadatos de partes | `Genoma.sdf()`, `Genoma.malla()`, `SdfMalla`, `Criatura` | Capacidad base presente; contrastar precisión, coste y variedad morfológica. |
| Conectores anatómicos tipados | conectores bola/socket, simetría y referencias de rigblock | No se encontró en la muestra inspeccionada un sistema general equivalente de conectores tipados | Brecha probable; diseñar puntos de unión, orientación, compatibilidad, restricciones y herencia. |
| Simetría y pares | referencias izquierda/derecha y variantes de partes | El genoma actual añade partes por tipo y crecimiento; no se observa API general de pares | Brecha por verificar en el resto del proyecto; no asumir que toda especie debe ser bilateral. |
| Capacidades funcionales | metadatos de capacidad asociados a piezas | `SimCelula` y `Genoma` tienen mejoras como fotorreceptor/mecanorreceptor y costes; `Criatura` crea apéndices | Base presente; separar rasgo, anatomía, función, coste, desarrollo y efecto ambiental. |
| Locomoción por mecanismos | gait con parámetros de paso y velocidad | `datos/locomocion.json` define deriva, ameboide, cilios y flagelo; `Criatura.avanzar()` y `_apendices()` mueven la criatura | Base de locomoción microbiana; faltan perfiles adaptativos más amplios, terreno, masa y coordinación multiciclo. |
| Animación por canales/eventos | clips con canales corporales/faciales y eventos de sonido/VFX | `Criatura` usa deformación y movimiento procedural dentro del script; no se identificó todavía una capa genérica de canales/eventos de animación | Brecha probable; estudiar separación de controlador, canales, eventos y presentación. |
| LOD y variantes de rig | LOD0, low-resolution, escalas y huesos en metadatos | Hay escenas/modelos y perfiles de calidad en otros módulos; falta mapear su vínculo con criatura | Pendiente de grafo de consumidores y perfiles de calidad antes de proponer integración. |

### Evidencia de código propio

- `juego/scripts/etapas/celula/genoma.gd`: clase `Genoma`; genera un genoma inicial reproducible por semilla, registra partes, crecimiento, color, campo de distancia y malla. Partes visibles en el código consultado: flagelo, cilios, espinas, fotorreceptor y mecanorreceptor.
- `juego/scripts/etapas/celula/criatura.gd`: clase `Criatura`; construye cuerpo gelatinoso, orgánulos, apéndices, deformación por aceleración/giro y movimiento de partes.
- `juego/scripts/etapas/celula/sim_celula.gd`: clase `SimCelula`; simula moléculas, peligro, pulsos, división y evolución de mejoras.
- `juego/datos/locomocion.json`: ya distingue velocidad aproximada real y velocidad de juego para deriva, movimiento ameboide, cilios y flagelo.

**Decisión:** no reemplazar `Genoma`, `Criatura` ni `SimCelula` por una copia/adaptación directa de rigblocks. Se ampliarán sobre sus datos y pruebas actuales, y se crearán bibliotecas comunes solo cuando se identifique duplicación real.

## 3. Correspondencia: audio

| Capacidad | Referencia Spore Audio | Ecos del Cosmos actual | Estado de trabajo |
|---|---|---|---|
| Generación de sonido | instrumentos, patches, parámetros y referencias de muestra | `nucleo/sintesis.gd` | Ya existe sintetizador procedural puro, determinista por semilla. |
| Mezcla y reproducción | separación de instrumentos/muestras y capas | `nucleo/sonido.gd` | Ya existe puerta única de reproducción, buses, voces, cachés y fundidos. |
| Audio por contexto/evento | metadatos de voz/lip-sync y patches rítmicos | `datos/sonidos.json`, llamadas a `Sonido.efecto/ambiente/musica` | Existe catálogo por receta; falta revisar si todos los eventos de gameplay están vinculados a señales semánticas. |
| Sincronización de boca | `lipSyncAmplitudes` en `BARD_afraid_v2.prop.prop_t` | No se identificó aún un sistema de fonemas/lip-sync general propio | Brecha probable para criaturas parlantes/eco; diseñar solución original basada en fonemas, resonancia y estado fisiológico. |
| Instrumentos y envolventes | archivos `.instrument` con ataque, decay, sustain, release, pitch y sample IDs | `Sintesis` contiene envolventes, barridos, filtros, ruido, drones, burbujas y latidos | Principios parcialmente cubiertos; comparar calidad, expresividad y variedad antes de añadir complejidad. |
| Ritmo procedural | patches Pure Data con división de pulso, densidad y mapas rítmicos | No se ha identificado una capa musical adaptativa general en el código consultado | Oportunidad futura, no requisito inmediato; preservar la prioridad de sonido orgánico y no repetitivo. |

**Decisión:** mantener `Sintesis` y `Sonido` separados. No copiar archivos `.snr`, `.sns`, voces, muestras ni composiciones de Spore. Si se crea un módulo de eventos sonoros, será una capa semántica ligera entre gameplay y `Sonido`, no una fusión de generador y mezclador.

## 4. Procedencia de otros candidatos encontrados

- `juego/character/character_audio.gd` usa archivos `res://sounds/step_dirt_*.wav`, `dig_*.wav` y una clase `MultiSound`. No se ha determinado en esta pasada si es un módulo propio, heredado o de referencia; no integrarlo hasta revisar procedencia, escenas consumidoras y licencia.
- `juego/src/macroscopic_stage/`, `juego/src/microbe_stage/` y otras carpetas `src/` contienen escenas con nomenclatura de Thrive y deben mantenerse separadas como referencia externa hasta verificar su procedencia. No mezclarlas con `juego/scripts/etapas/celula/` por compartir conceptos como organismo u orgánulo.
- `archivo/EON/` y `archivo/GENESIS/` son material histórico/documental; no asumir que es runtime actual. Se debe enlazar cada diseño histórico con el módulo vigente antes de reutilizarlo.

## 5. Prioridades de integración independiente

1. **Consolidar los datos biológicos existentes:** catálogo de partes, genoma, locomoción, perfiles de entorno y costes, sin duplicar definiciones.
2. **Diseñar conectores anatómicos:** esquema neutral de puntos de unión, compatibilidad, orientación, simetría opcional, restricciones y crecimiento.
3. **Separar animación de geometría:** controlador de movimiento, canales procedurales, eventos semánticos y reacción del entorno; mantener `Criatura` como consumidor/adaptador durante la transición.
4. **Ampliar locomoción contextual:** terreno, gravedad, masa, número y disposición de apéndices, daño, fatiga y fase de desarrollo.
5. **Conectar eventos de audio:** una señal semántica de gameplay puede generar sonido, vibración, partículas y movimiento facial sin acoplar el sistema a un clip específico.
6. **Diseñar lip-sync original:** mapear energía/fonemas/eco a movimientos de boca y membranas; no reutilizar curvas ni muestras protegidas.
7. **Comparar LOD y rendimiento:** medir perfiles de dispositivo antes de aumentar huesos, canales, partículas o polígonos.

## 6. Pruebas de aceptación antes de refactor

- Misma semilla y genoma deben producir resultados reproducibles.
- Las capacidades actuales de célula y criatura deben seguir funcionando al añadir datos.
- Los rasgos opcionales no deben obligar a simetría bilateral.
- Las animaciones deben responder a velocidad, aceleración, terreno y estado fisiológico.
- Los eventos de audio no deben dispararse dos veces por un mismo evento ni generar bucles repetitivos molestos.
- El modo de baja calidad debe reducir coste sin borrar comportamiento esencial.
- Cualquier consolidación debe comparar salida anterior/nueva con pruebas de paridad y rollback.

## 7. Límites

Esta es una comparación basada en muestras documentales y módulos seleccionados; no constituye un grafo completo de referencias ni una inspección de cada recurso Spore o cada script del proyecto. Las brechas se etiquetan como probables hasta revisar consumidores y archivos adicionales. No se movió, fusionó ni eliminó código, y no se modificó el runtime.
