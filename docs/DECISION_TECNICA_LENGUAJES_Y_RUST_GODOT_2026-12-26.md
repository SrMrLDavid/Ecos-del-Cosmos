# Decisión técnica provisional — GDScript, Rust y localización en Godot

**Fecha:** 26-dic-2026. **Estado:** recomendación técnica registrada; no es una orden de migrar ni una decisión de introducir binarios nativos.

## Lenguajes y soporte de Godot
Godot 4.7 documenta como lenguajes oficiales GDScript, C# y C++ vía GDExtension. Rust aparece entre las bindings mantenidas por la comunidad y el propio manual advierte que no todas están necesariamente listas para producción y hay que verificar su compatibilidad con la versión concreta del motor.
- Manual de lenguajes: https://docs.godotengine.org/en/4.7/tutorials/scripting/other_languages.html
- Resumen de lenguajes y uso recomendado: https://docs.godotengine.org/en/4.7/getting_started/step_by_step/scripting_languages.html
- Descripción de GDExtension: https://docs.godotengine.org/en/4.7/engine_details/engine_api/gdextension/index.html

## Rust y la versión de este proyecto
El crate externo que se encontró declara godot-rust 0.5.4 con `api-4-7`. La publicación 0.5.4 añade nivel de API Godot 4.7 (23-jun-2026):
- Changelog de godot-rust: https://github.com/godot-rust/gdext/blob/master/Changelog.md
- Compatibilidad API/runtime: https://godot-rust.github.io/book/toolchain/compatibility.html

Eso demuestra que hay una vía técnica para experimentar con Godot 4.7, pero **no demuestra que la extensión voxel ya incluida funcione en Ecos**: sus rutas actuales apuntan a un addon externo, no al proyecto raíz, y no hay builds verificadas para Windows y Android.

## Recomendación de arquitectura
1. Mantener GDScript como lenguaje principal para escenas, interfaz, lógica de juego y coordinación de sistemas. Permite iterar rápido y está integrado directamente en Godot.
2. Optimizar primero el diseño y los algoritmos con perfiles de CPU/GPU/memoria. Cambiar un script a Rust no arregla automáticamente algoritmos costosos ni elimina el coste de comunicación a través de la frontera nativa.
3. Solo cuando una medición revele un cuello de botella, crear un prototipo Rust separado como GDExtension opcional: API pequeña, sin carga obligatoria, fallback GDScript, pruebas deterministas y benchmark reproducible.
4. Validar builds independientes por plataforma: Windows x86_64 y Android arm64 como mínimo para los objetivos actuales; medir tamaño de binario, arranque, memoria, latencia, threads y exportación.
5. No adoptar OpenSpore/Bevy ni `voxel_native` como motor de Ecos. Son experimentos/carpetas separadas.

## Candidatos a investigación, no compromisos de migración
- Procesamiento por lotes de datos de mundo/biomas.
- Consultas espaciales y vecindades de grandes poblaciones.
- Algoritmos de pathfinding o simulación poblacional.
- Generación procedural masiva de geometría, si el perfilado prueba que GDScript es el límite.

No migrar de una sola vez genoma, escenas, UI, estados de juego, guardado o lógica de eventos. La decisión final depende de benchmarks en el hardware objetivo y pruebas de integración/exportación.
