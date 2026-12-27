# Protocolo operativo de IA y trazabilidad — Ecos del Cosmos

**Versión:** main, 27-dic-2026. **PO:** autoridad final.

## 1. Jerarquía y estados
La instrucción explícita más reciente del PO prevalece. No convertir una sugerencia de agente en una decisión. Distinguir:
- idea recibida e investigación;
- propuesta;
- decisión del PO (pendiente/aprobada/rechazada);
- planificado;
- código implementado en un commit;
- integrado en main;
- CI superada/fallida en SHA exacto;
- revisión visual/auditiva;
- prueba física y de rendimiento;
- aceptación expresa del PO.

## 2. Permiso de main
El PO autorizó expresamente a ChatGPT y Claude a trabajar directamente en main, incluida la carpeta juego, el 27-dic-2026. Esta autorización conjunta sustituye la antigua prohibición general de edición directa de main para ambos agentes.
- Leer HEAD actual antes de cada lote.
- Crear o verificar un respaldo antes de cambios sensibles.
- Actualizar refs con SHA esperado y force=false. Si el SHA cambia, reconciliar; no sobrescribir.
- Commits pequeños y reversibles. No force-push, reset destructivo, borrado de ramas, fusiones ni reescritura de historia sin permiso.
- Al terminar, validar el SHA exacto que el PO descargará.

## 3. Desarrollo y documentación
Planificar → desarrollar/investigar → registrar hitos → probar → actualizar Colmena → actualizar Trello → dejar relevo.
Los planes son vivos y se adaptan a ideas, fuentes, errores, hallazgos y decisiones nuevas. Registrar las fuentes, archivos, funciones, commits, pruebas y limitaciones reales. Si una actualización de Trello o GitHub no se pudo realizar, declararla pendiente.

## 4. Entrega al PO
- El PO no quiere ZIPs de más de 200 MB por chat. Trabajar sobre GitHub main; indicar SHA y rutas exactas para descargar desde GitHub. ZIP solo bajo petición.
- CI no sustituye revisión visual, auditiva, física ni aceptación.
- Audio Dummy solo acredita el arnés de pruebas; no demuestra calidad auditiva.
- Capturas automáticas no acreditan rendimiento en hardware físico.
- Decir expresamente cuándo está listo para intervención manual del PO y dar instrucciones sencillas.

## 5. Godot, lenguajes y rendimiento
- Motor activo: Godot 4.7.2 estable; Compatibility.
- GDScript para escenas, lógica, UI y orquestación.
- Rust es una binding comunitaria vía GDExtension, no un lenguaje oficialmente soportado por Godot. Usarlo solo en módulos independientes tras perfilar un cuello de botella. Exigir fallback GDScript, interfaz pequeña, benchmarks, CI por SO/arquitectura y exportación validada.
- No activar Rust/C++/C# externo desde el proyecto principal solo por existir dentro de la carpeta juego.
- Optimizar por métricas: CPU/GPU/memoria, asignaciones, nodos por frame, generación de geometría, LOD, pooling, cachés, carga y calidad adaptable. Evitar reescrituras de lenguaje sin evidencia.

## 6. Localización
- Claves únicas estables en CSV propio y uso de `tr()`.
- Español como idioma de respaldo; inglés y chino simplificado como primeras traducciones. El selector puede ofrecer Automático.
- Guardar preferencia en ajustes y probar persistencia, fallback y cambio de idioma.
- Traducir todo el contenido del juego gradualmente, no solo el menú. Revisar traducciones y formato en cada cambio.
- No copiar las carpetas PO de Thrive u otro juego sin auditoría de licencia y contexto.

## 7. Material externo
CISPPH sigue separado. Thrive, OpenSpore, la demo de terreno, voxel, Unity, bibliotecas C#/C++/Rust y demás carpetas externas no son dependencias activas por existir en el repo. Conservarlas, identificar procedencia/licencia y no cargarlas desde el runtime principal. No redistribuir assets protegidos de Spore.

## 8. Fases
010A no está aceptada solo por CI. No iniciar 010B ni Entrada 011 hasta que el PO pruebe y acepte formalmente 010A.

## 9. Integración total y optimización sin pérdida funcional
- La falta de una referencia en las escenas activas solo demuestra que no se encontró un consumidor actual; no es evidencia suficiente para descartar una capacidad o recurso.
- `.gdignore` significa cuarentena temporal de escaneo/importación. El material útil necesita una ruta de incorporación por fase, portado original o sustitución funcional.
- Las optimizaciones deben conservar resultados jugables y calidad observable. Usar LOD, streaming, pooling, compresión validada, instancing, cachés y simulación por niveles; no purgar mecánicas, población o detalles relevantes sin contrato explícito.
- Registrar para cada familia procedencia/licencia, fase destino, consumidor, adaptación, fallback, métricas y pruebas en [Plan de integración total](PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md).
