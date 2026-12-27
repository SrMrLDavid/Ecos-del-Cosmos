# AGENTS.md — Reglas de trabajo para Ecos del Cosmos

**Ámbito:** ChatGPT, Claude, colaboradores y herramientas automatizadas.
**Autoridad:** el Product Owner (PO) conserva la decisión final sobre visión, prioridades, canon y aceptación.
**Idioma de coordinación:** español. Los idiomas del juego se gestionan por localización, no cambiando el idioma de los documentos técnicos.

## Lectura obligatoria
1. Leer este archivo. Claude también debe leer [CLAUDE.md](CLAUDE.md).
2. Leer [Colmena](docs/COLMENA.md), el [Protocolo operativo](docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md) y el [plan activo](docs/PLAN_MAIN_REORGANIZACION_RUST_LOCALIZACION_Y_CINEMATICA_2026-12-26.md).
3. Consultar la rama, SHA, commits, PR, workflows, archivos cambiados y Trello antes de tocar código.
4. Revisar dependencias y usos reales de cada archivo antes de reemplazarlo o eliminarlo.
5. Registrar hitos y resultados en GitHub mientras se trabaja; actualizar Colmena y Trello al cerrar cada bloque sustancial.

## Autorización de trabajo directo en main
El PO autorizó expresamente a **ChatGPT y Claude** a trabajar directamente sobre la rama `main`, incluida la carpeta `juego/`, el **27-dic-2026**. Esta autorización conjunta sustituye para ambos agentes la antigua regla general de no editar main. Ambos deben cumplir las salvaguardas siguientes.
- Antes de cada lote en main, leer el HEAD exacto y comprobar que no cambió.
- Conservar un punto de respaldo antes de cambios sensibles. El respaldo no autoriza a borrar ramas ni a descartar el trabajo del PO.
- Crear commits pequeños con mensaje claro y actualizar la referencia con SHA esperado. No usar force-push, reset destructivo ni reescribir historia.
- Si main cambió mientras se prepara el lote, detenerse y reconciliar. Nunca sobrescribir silenciosamente.
- La autorización no incluye fusionar PR, cerrar PR, borrar ramas, descartar contenido externo ni alterar numeración oficial.
- Al finalizar, validar el mismo SHA que queda en main y decir qué está probado, qué no y qué debe probar el PO.

## Principios de colaboración y trazabilidad
- Desarrollar e investigar en paralelo con la documentación. No dejar ideas importantes solo en el chat.
- Mantener planes vivos que incluyan objetivo, alcance, dependencias, archivos, riesgos, criterios de aceptación, pruebas y relevo.
- Distinguir siempre: idea, propuesta, decisión aprobada, implementación, integración, prueba automática, revisión visual/auditiva, prueba física, rendimiento y aceptación del PO.
- Nunca declarar una función implementada porque figure en documentación, ni atribuir una prueba a un SHA distinto.
- CI verde no equivale a revisión visual, escucha real, prueba física o aceptación.
- Claude y ChatGPT no se notifican automáticamente. Usar GitHub, Colmena y Trello para compartir estado persistente.
- Si GitHub/Trello no están disponibles, indicar el registro pendiente y no afirmar que se guardó.
- El PO no desea paquetes ZIP de más de 200 MB por el chat: para el proyecto completo, trabajar en el repositorio y señalar commit y rutas. Solo entregar ZIP si el PO lo pide expresamente.

## Proyecto técnico
- Proyecto activo: `juego/project.godot`; motor Godot 4.7.2 estable; renderizador Compatibility.
- GDScript es la capa principal para escenas, interfaz, lógica de gameplay y orquestación.
- Optimizar con perfilado y mediciones, no con traducciones masivas de lenguaje. Priorizar algoritmos, asignaciones por frame, nodos, pooling, LOD, recursos y memoria.
- Rust se permite explorar mediante GDExtension opcional, aislada y con fallback GDScript, solo para cuellos de botella medidos. Requiere pruebas y binarios compatibles con cada plataforma antes de activarse.
- No agregar dependencias nativas obligatorias sin builds verificadas para Windows y Android (además de cualquier plataforma objetivo que se acuerde).
- Localización propia: `juego/localizacion/`, claves únicas estables y `tr()`. Español es el idioma de respaldo; inglés y chino simplificado son las primeras traducciones. No reutilizar archivos de idioma externos sin auditoría.

## Material externo y proyectos separados
- `CISPPH` permanece separado de Ecos del Cosmos.
- Las carpetas de Thrive, OpenSpore, Unity, voxel demos, terreno destructible, Spore u otros proyectos externos se conservan hasta revisar procedencia, licencia, dependencias y utilidad. Su presencia en `juego/` no las convierte en funciones del juego.
- No cargar ni compilar proyectos externos desde el Godot principal.
- No copiar ni redistribuir activos protegidos de Spore. Respetar las licencias de todas las dependencias.

## Puertas de aceptación
- No iniciar 010B ni Entrada 011 hasta que el PO pruebe y acepte formalmente 010A.
- Avisar explícitamente al PO cuando un commit esté listo para descargar y explicar cómo abrirlo en Godot, qué observar y qué escuchar.
- Las pruebas del PO deben cubrir lo visual, auditivo, controles, guardado, estabilidad y rendimiento en su PC/Radeon y Moto G54 cuando corresponda.
- No afirmar que el PO probó, escuchó o aceptó algo sin que lo confirme.

**Secuencia obligatoria:** planificar → investigar/desarrollar → registrar hitos → probar → actualizar Colmena → actualizar Trello → dejar relevo.

## Regla de integración total de recursos
No concluir que una función o recurso es inútil porque no tenga referencias desde las escenas activas. Clasificarlo por capacidad y fase de destino. Todo `.gdignore` usado para recursos potencialmente útiles es una cuarentena temporal de importación, no una decisión de descarte. Cada elemento aprovechable debe tener ruta de integración/portado o alternativa original documentada. La optimización no puede eliminar funciones, sistemas ecológicos, calidad visual o comportamiento solo para reducir tamaño/RAM; debe usar calidad adaptable, streaming, LOD, pooling, compresión correcta y perfilado. Consultar [Plan de integración total](docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md).
