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


## Aclaración de la investigación comparativa del PO — 27-dic-2026

La investigación compartida por el PO acierta en que Rust y C++ permiten código nativo y que una arquitectura híbrida puede reservar el scripting para lógica/contenido. Hay que corregir las afirmaciones absolutas antes de convertirlas en decisiones:
- Rust no es universalmente más rápido ni siempre genera binarios menores que C++; ambos pueden ofrecer rendimiento comparable y el resultado depende de compilación, bibliotecas, algoritmos, asignaciones y plataforma.
- Rust evita muchas clases de errores de memoria en código seguro, pero no garantiza ausencia absoluta de fugas, bloqueos o consumo excesivo.
- C++/Bedrock no garantiza por sí solo que un juego consuma la mitad de RAM que Java Edition. La comparación entre ediciones depende también del motor, heap, contenido, versión, configuración y plataforma.
- La JVM y el GC tienen costes, pero no implican automáticamente consumo alto en toda aplicación Java; el tamaño de heap y el comportamiento dependen de cada juego.
- Lua/WASM no vienen integrados automáticamente como capa de mods de Godot: añadirlos introduce runtime, API, sandbox, mantenimiento y costes de memoria. Se estudiarán solo si el diseño de mods lo requiere.

Godot 4.7 documenta oficialmente GDScript, C# y C/C++ vía GDExtension; Rust aparece como binding comunitaria y puede no estar lista para producción en todas las versiones. GDScript no tiene GC trazador y el motor administra referencias; la documentación señala que el coste de muchos juegos suele depender más de algoritmos, llamadas al motor y GPU que de traducir toda la lógica a otro lenguaje.

Fuentes oficiales:
- https://docs.godotengine.org/en/4.7/getting_started/step_by_step/scripting_languages.html
- https://docs.godotengine.org/en/4.7/tutorials/scripting/other_languages.html
- https://docs.godotengine.org/en/4.7/engine_details/engine_api/gdextension/index.html
- https://docs.godotengine.org/en/4.7/tutorials/assets_pipeline/importing_images.html

**Decisión vigente:** GDScript sigue como base; perfilar primero; Rust opcional mediante GDExtension con fallback solo si una medición lo justifica. No adoptar OpenSpore/Bevy ni el voxel_native como runtime.


## Verificación específica del código N1/Thrive — 27-dic-2026

Se leyeron varios `.csproj` y `Directory.Build.props` de `juego/EquipoSinNombre/`. Los proyectos apuntan a `net11.0` y `LangVersion 15`, con dependencias como StyleCop/NetAnalyzers, DiffPlex, CommandLineParser, Newtonsoft.Json, AngleSharp y SmartFormat. Godot 4.7 documenta un runtime .NET basado en .NET 8; .NET 11 salió el 10-nov-2026 y tiene su propio ciclo de soporte. Por tanto, esas bibliotecas no se pueden incorporar directamente como scripts C# del runtime Godot 4.7.2 actual. Además, el proyecto principal está en GDScript y usa el build estándar/Compatibility.

Esto refuerza la decisión de no compilar ni añadir el N1 al runtime. Su licencia MIT permite usar el código sujeto a avisos, pero no resuelve compatibilidad ni justifica el coste de runtime, tamaño y soporte móvil. Se estudiarán patrones concretos y se reimplementarán solo cuando aporten una mejora medida.

Fuentes oficiales:
- https://docs.godotengine.org/en/4.7/getting_started/step_by_step/scripting_languages.html
- https://docs.godotengine.org/en/4.7/about/list_of_features.html
- https://dotnet.microsoft.com/en-us/platform/support/policy
- https://devblogs.microsoft.com/dotnet/announcing-dotnet-11/
