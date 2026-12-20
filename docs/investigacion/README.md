# Investigación y aprovechamiento de fuentes — Ecos del Cosmos

**Repositorio canónico:** [Ecos-del-Cosmos](https://github.com/SrMrLDavid/Ecos-del-Cosmos)  
**Biblioteca privada de referencia Spore:** [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos)  
**Fecha de esta revisión:** 2026-12-18  
**Estado:** marco de trabajo y evaluación inicial; las adopciones concretas siguen sujetas a pruebas y aceptación del PO.

## Regla de organización

El repositorio privado de Spore es una **biblioteca de consulta**: conserva el material de referencia y su inventario. No es el lugar donde se deciden definitivamente los sistemas del juego.

Toda la información que guíe el desarrollo real debe consolidarse aquí, en **Ecos-del-Cosmos**:
- investigaciones y sus fuentes;
- ideas y propuestas convertidas en especificaciones;
- decisiones del PO y sus motivos;
- licencias y procedencia de código, imágenes, modelos, GIF, vídeos, audio, scripts y herramientas;
- qué se reutiliza, qué se adapta, qué se reescribe y qué solo se estudia;
- versiones, pruebas, errores, rendimiento, limitaciones y tareas pendientes.

Las conversaciones y las bibliotecas externas ayudan a investigar; no sustituyen el registro canónico de este repositorio.

## Documentos de este apartado

- [Matriz de fuentes, licencias y oportunidades](MATRIZ_FUENTES_Y_REUSO.md)
- [Herramientas de producción y bibliotecas de recursos](HERRAMIENTAS_DE_PRODUCCION.md)
- [Estudio inicial de referencias Spore P1/P2](ESTUDIO_SPORE_P1_P2_INICIAL.md)
- [Protocolo de aprovechamiento y trazabilidad](PROTOCOLO_APROVECHAMIENTO.md)
- [Dirección artística artesanal y experiencia](../DIRECCION_ARTISTICA_Y_EXPERIENCIA.md)
- [Auditoría de base visual y funcional para 010A](../reportes/2026-12-18_auditoria-base-visual-funcional-010A.md)
- [Plan secuencial de 010A y 010B](../PLAN_010A_010B.md)

## Flujo obligatorio de trabajo

**Descubrir → inspeccionar → clasificar licencia y compatibilidad → extraer el principio útil → decidir reutilización/adaptación/reimplementación → crear una prueba aislada → integrar → medir → documentar → acreditar.**

No se descarta una fuente sin evaluarla. Tampoco se incorpora algo únicamente porque el repositorio exista, tenga estrellas o diga que es open source.

## Estados normalizados

- **Descubierta:** identificada, sin revisión suficiente.
- **Inspeccionada:** README, código/recursos relevantes y licencia comprobados.
- **Candidata:** puede resolver un problema concreto; falta una prueba.
- **Prueba aislada:** se ha creado un prototipo separado, sin integrarlo al flujo principal.
- **Aprobada por PO:** el PO autorizó su uso en el juego.
- **Integrada:** está conectada al juego y registrada en créditos/procedencia.
- **Validada:** pruebas y rendimiento superados en los dispositivos previstos.
- **Rechazada/solo ideas:** no se incorpora; se conserva el aprendizaje útil y el motivo.

## Alcance de la revisión del 18-12-2026

La matriz inicial incluye los repositorios que compartió el PO, varios candidatos adicionales para IA de comportamiento y animación procedural y las restricciones conocidas de Godot 4.7.2 Compatibility. Es una evaluación inicial, no una auditoría línea por línea de todos los repositorios.

La prioridad inmediata es completar **010A** antes de entrar en **010B**. La investigación de fuentes continúa en paralelo, pero no debe retrasar la creación de una experiencia visual y jugable coherente.


## Ampliación del 19-12-2026

- [Referencias stop-motion, recursos reutilizables y dirección sonora](REFERENCIAS_STOP_MOTION_RECURSOS_Y_DIRECCION_SONORA.md): procesos de The Midnight Walk, Harold Halibut y Papetura; fuentes CC0/MIT y licencias de audio; criterios de diseño sonoro expresados por el PO.
- [Estudio de Spore: audio, animación, criaturas, efectos y arquitectura de sistemas](ESTUDIO_SPORE_AUDIO_ANIMACION_Y_SISTEMAS.md): inventario recursivo de P1/P2, arquitectura de audio por eventos y capas, sincronización de animación/sonido/partículas, locomoción, componentes modulares, LOD y límites de propiedad/almacenamiento.
- [Mapa de dependencias y reconciliación controlada de 010A](../reportes/2026-12-19_mapa-de-dependencias-y-reconciliacion-010A.md): relación real entre PR #39 y #46–#53, bases antiguas, diferencias de código/documentación y secuencia segura de integración.


## Auditoría ampliada de la rama privada Spore (19-12-2026)

El repositorio privado fue consultado directamente en la rama `carga/referencias-spore-p1-p2`. El inventario recursivo registró 50.562 entradas de Game & Graphics (49.994 archivos) y 29.775 entradas de Spore Audio (29.771 archivos). El estudio ampliado de audio/animación incluye conteos por extensión, lectura de definiciones de texto seleccionadas, patrones de sincronización y propuestas de reconstrucción independiente. No se reprodujeron samples ni se copiaron binarios.
