# Preparación de integración — capacidades evolutivas y presentación

Este directorio contiene **trabajo de integración preparado**, no conectado al juego. Está fuera de `juego/`, por lo que Godot no lo importa ni registra sus clases automáticamente. Su finalidad es construir contratos y prototipos originales, contrastarlos y probarlos antes de decidir qué se incorpora al runtime.

## Principios

1. No copiar código, sonidos, imágenes, modelos, texturas ni datos propietarios de Spore.
2. Reproducir capacidades, no la implementación ni la estética antigua: anatomía modular, animación por canales, eventos temporizados, VFX parametrizados, perfiles de materiales y audio semántico.
3. Reutilizar los sistemas de Ecos: `Genoma`, `Criatura`, `SimCelula`, `Microbios`, `Eventos`, `Sintesis`, `Sonido`, `TemaArtesanal` y `BibliotecaMaterialesArquitectura`.
4. No duplicar sus responsabilidades ni sustituirlos sin evidencia.
5. GDScript es el primer destino de prototipos de gameplay y datos por su integración nativa con Godot. C++/Rust solo se evaluarán con perfilado que demuestre necesidad.
6. Ningún recurso de Spore se redistribuye aquí. Las referencias y hashes permanecen documentados en `docs/referencias/spore/`.

## Contenido de esta primera entrega

- `contratos/rasgo_anatomico.gd`: contrato de rasgo/pieza que separa biología, unión, capacidad y representación.
- `contratos/evento_presentacion.gd`: evento semántico neutral para animación, audio, VFX y cámara.
- `contratos/perfil_presentacion.gd`: presupuestos de presentación y selección de calidad.
- `datos/ejemplos_rasgos.json`: ejemplos originales de rasgos biológicos, no copias de piezas de Spore.
- `datos/mapa_capacidades.json`: mapa de integración y reglas para no duplicar sistemas.

## Estado y límites

Los scripts son prototipos de contrato GDScript. **No se han ejecutado con Godot ni se han conectado a escenas, autoloads o guardados**. Antes de moverlos a `juego/scripts/` se requiere una prueba headless con Godot 4.7.2, validación de datos, revisión de nomenclatura global y comprobación de consumidores. La rama está separada de `main`; no hay PR fusionada.

## Flujo para cada siguiente lote

Inspeccionar fuentes → documentar evidencia y licencia → mapear consumidores de Ecos → diseñar contrato → implementar prototipo original aquí → probar y medir → revisar contigo → integrar por lote pequeño con backup, UID/rutas y rollback.

- `contratos/clip_anatomico.gd`: pistas/canales y eventos con tiempo normalizado, sin suponer FPS ni unidades heredadas.
- `contratos/perfil_material_organico.gd`: perfil semántico para membrana, tejido, mineral, pigmento y secreciones, sin duplicar bibliotecas de texturas.
- `datos/eventos_biologicos.json`: intenciones de ingesta, daño, resonancia y evolución con límites de frecuencia.
- `datos/perfiles_materiales.json`: ejemplos de materiales orgánicos originales.


## Lote 002 — puente de eventos y locomoción

- `contratos/adaptador_eventos_presentacion.gd`: puente propuesto hacia el bus `Eventos` y la puerta `Sonido`; no crea un segundo bus ni un segundo gestor de audio.
- `contratos/perfil_locomocion.gd` y `datos/perfiles_locomocion.json`: normalizan los cuatro mecanismos del catálogo actual sin cambiar los valores físicos o de jugabilidad.
- `INFORME_LOTE_002.md`: evidencia de fuentes runtime, decisiones y pruebas pendientes.
- `ARQUITECTURA_ETAPAS_Y_REUTILIZACION.md`: dirección de arquitectura completa, con preparación paralela de etapas futuras sin declarar que ya son jugables.

Los dos lotes suman ahora 16 archivos en esta rama. Los GDScript siguen pendientes de parseo en Godot 4.7.2; el espejo JSON ya fue parseado y comparado en esta sesión con el catálogo runtime: los cuatro perfiles coinciden exactamente.


## Lote 003 — adaptación de materiales biológicos

- `contratos/adaptador_material_organico.gd`: configura un `BaseMaterial3D` existente con un perfil biológico; no crea otra biblioteca ni carga texturas.
- `datos/pruebas_perfiles_materiales.json`: casos de aceptación declarativos para membrana, tejido y mineral; todavía no son pruebas ejecutadas.
- `INFORME_LOTE_003.md`: comparación con `BibliotecaMaterialesArquitectura`, `TemaArtesanal` y materiales actuales de `Criatura`.


## Lote 004 — evaluación de clips anatómicos

- `contratos/evaluador_clip_anatomico.gd`: interpolación determinista de claves escalares/vectoriales y detección de eventos cruzados, incluido el reinicio de un ciclo.
- `datos/ejemplos_clips.json`: dos clips sintéticos de membrana y apéndice.
- `INFORME_LOTE_004.md`: alcance, relación con `Criatura` y `SimCelula`, límites y pruebas pendientes.


## Lote 005 — conectores y compatibilidad anatómica

- `contratos/conector_anatomico.gd`: conectores funcionales, compatibles por pareja de tipos permitida e interfaz compartida.
- `contratos/resolvedor_compatibilidad_anatomica.gd`: evaluación de etapa, capacidades y conector requerido, con motivos explicables y sin mutar genoma.
- `datos/conectores_anatomicos.json`: interfaces de membrana, filamentos, sensores, ingesta, tejido, articulación y adhesión.
- `datos/matriz_partes_actuales.json`: inventario de las seis partes del catálogo actual y su representación comprobada.
- `datos/pruebas_compatibilidad_anatomica.json`: casos declarativos positivos/negativos, aún no ejecutados en Godot.
- `INFORME_LOTE_005.md`: hallazgo de la ruta de boca y decisiones de arquitectura.


## Lote 006 — patrones opcionales de simetría

- `contratos/patron_simetria_anatomica.gd`: valida modos, orden, eje y variación sin generar geometría.
- `datos/patrones_simetria.json`: seis patrones que incluyen asimetría, radial, bilateral, rotacional, helicoidal y colonia irregular.
- `datos/pruebas_patrones_simetria.json`: seis casos declarativos positivos/negativos.
- `INFORME_LOTE_006.md`: reglas, límites y validación pendiente.


## Lote 007 — percepción sensorial e intenciones conductuales

- `contratos/estimulo_sensorial.gd`: observaciones normalizadas con modalidad, intensidad, distancia y unidad explícita, dirección, confianza, reloj de etapa en segundos y fuente.
- `contratos/perfil_sensorial.gd`: umbral, sensibilidad, alcance opcional, coste y capacidades requeridas.
- `contratos/intencion_conductual.gd` y `contratos/selector_intencion_conductual.gd`: intenciones explicables y arbitraje determinista por prioridad/confianza; no mueven organismos ni sustituyen la IA/controlador de cada etapa.
- `datos/mapa_sensorial_conductual.json`: evidencia runtime para fotorreceptor, mecanorreceptor, fuente térmica, boca, espinas y entrada de movimiento; separa sensor, dato ambiental y rasgo no sensorial.
- `datos/perfiles_sensoriales.json`, `datos/ejemplos_intenciones_conductuales.json` y `datos/pruebas_sensoriales_conductuales.json`: perfiles existentes/propuestos y casos declarativos.
- `INFORME_LOTE_007.md`: fuentes examinadas, límites y validación pendiente.

Los umbrales y sensibilidades son ejemplos sin calibración. Química, termorrecepción y resonancia siguen como propuestas; no se declaran funciones runtime.


## Lote 008 — ciclo vital, reproducción y linaje

- `contratos/estrategia_reproductiva.gd`: mecanismos, número de participantes, modo de nacimiento y modelo de variación; distingue fisión actual de estrategias futuras.
- `contratos/perfil_ciclo_vital.gd`: secuencia ordenada de etapas y cuidados por especie/linaje.
- `contratos/registro_linaje.gd`: procedencia, progenitores, generación, rasgos heredados y variaciones; no calcula genética.
- `datos/estrategias_reproductivas.json`: ocho estrategias, con estado runtime/propuesto explícito.
- `datos/perfiles_ciclo_vital.json`: flujo de protocélula actual y perfiles ovíparo, vivíparo y hermafrodita propuestos.
- `datos/mapa_reproduccion_actual.json`: auditoría de división, genoma, microbios, guardados y etapas.
- `datos/pruebas_ciclo_reproductivo.json`: casos declarativos de estrategia, perfil y linaje.
- `INFORME_LOTE_008.md`: requisitos históricos recuperados, evidencia runtime, decisiones y límites.

Los cuatro JSON se parsearon y se comprobaron referencias cruzadas. La reproducción sexual, herencia variable, incubación y gestación siguen como preparación; no se activaron en el juego.


## Lote 009 — poblaciones, nichos ecológicos y LOD

- `contratos/perfil_poblacion.gd`: roles ecológicos, dieta, recursos, mínimo viable y capacidad del hábitat.
- `contratos/estado_poblacion.gd`: cantidades agregadas, distribución por etapas, presión de recursos y tendencia.
- `contratos/perfil_lod_poblacional.gd` y `contratos/selector_lod_poblacional.gd`: detalle individual, grupo local, población agregada y estado dormante; importancia/amenaza fuerzan detalle.
- `datos/mapa_ecologia_actual.json`: diferencia entorno físico, moléculas, agentes sensoriales y ecosistema real.
- `datos/perfiles_poblacionales.json`: productor, consumidor, descomponedor y simbionte como propuestas no runtime.
- `datos/perfiles_lod_ecologico.json` y `datos/pruebas_poblacion_lod.json`: dos perfiles provisionales y diez casos declarativos de capacidad/LOD; el selector incluye límite de agentes detallados y reserva prioritaria para amenazas.
- `INFORME_LOTE_009.md`: requisitos históricos, evidencia y límites.

Los cuatro JSON se parsearon y las referencias/umbrales se comprobaron. Los valores LOD no están medidos ni garantizan rendimiento.
