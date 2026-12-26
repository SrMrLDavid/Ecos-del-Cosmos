# Plan activo — main, contacto cinematográfico, localización, Rust y limpieza de arquitectura

**Corte:** 26-dic-2026. **Rama:** main. **Estado:** en desarrollo; 010A aún no aceptada.

## Punto de partida verificado
- HEAD antes del trabajo: `ed660b10c9b0a54e4ac6a5457e7e685297f3b273`.
- Respaldo conservado: `respaldo/main-antes-integracion-20261226`.
- Main abría una demo llamada Destructible terrain y no el flujo de Ecos del Cosmos.
- La curva etiquetada como impacto llegaba casi a tangencia: `radio_objetivo + 0.95 × radio_impactor`; el test aceptaba distancia hasta radio combinado +0.2.
- El catálogo ya distingue impacto protoplanetario, encuentro cercano y ausencia de gran colisión. Un sobrevuelo es válido cuando ese evento se selecciona, pero la cinemática debe identificarlo claramente.
- La carpeta juego mezcla código propio con Thrive, OpenSpore/Bevy, Unity, destructible-terrain y un experimento de voxels/Rust. No borrar el material sin revisar procedencia.

## Cambios aplicados en main
1. `48664b7797031001fa65134339f59827db4c2647`: se restaura `juego/project.godot` a Ecos del Cosmos, Godot 4.7.2 Compatibility y escena `res://escenas/aviso.tscn`; la trayectoria de impacto ahora termina dentro de la superficie y reduce la componente lateral; las pruebas exigen penetración visible en vez de mera tangencia. Se añadió un rótulo que distingue impacto, encuentro cercano y ausencia de gran colisión.
2. `45036fefa37d533e142ff926bde227535510f756`: se añade preferencia de idioma, Localizacion, CSV propio, selector en Opciones y traducción inicial de menú y panel de opciones a español, inglés y chino simplificado.
3. `9d81729c533217a66763388a72eee457b3bb2a8f`: se registra CSV en la configuración de Godot y se traducen los rótulos de los eventos de la cinemática.

## Lotes pendientes
- Lote 4: normas globales para agentes, protocolo, plan, inventario externo, README, Colmena y workflow de CI con Godot 4.7.2 + captura de apertura.
- Lote 5: resolver cualquier error de parse/import/test en el HEAD exacto; revisar capturas de aproximación/contacto/fragmentación.
- Lote 6: traducir gradualmente menús restantes, pausa, HUD, controles, editor y diálogos. Las traducciones iniciales no significan que todo el juego esté localizado.
- Lote 7: auditoría de código de main, perfilado y optimización incremental; separar módulos externos. No hacer limpiezas masivas.
- Lote 8: prototipo medido de GDExtension solo si se detecta un cuello de botella claro. GDScript sigue como capa principal.

## Rust: decisión técnica provisional
No convertir el juego entero a Rust. Godot oficialmente soporta GDScript, C# y C++ vía GDExtension; Rust usa bindings comunitarios. godot-rust 0.5.4 añadió API 4.7, por lo que se puede investigar sobre Godot 4.7.2, pero requiere pruebas propias y builds para cada plataforma.
- Candidatos solo tras perfilado: generación masiva de datos/terreno, consultas espaciales, pathfinding o simulación paralela de poblaciones.
- Requisitos: benchmark frente a GDScript, fallback funcional, integración pequeña, CI para Windows y Android, coste de memoria y tiempo de compilación medido.
- No activar OpenSpore/Bevy ni voxel_native como dependencias del juego.

## Validación requerida
- Importación Godot 4.7.2 en la configuración principal.
- Pruebas de cinemática: impacto con solapamiento claro; encuentro cercano separado; misma semilla reproduce el mismo evento.
- Localización: CSV importado, traducciones es/en/zh_CN, fallback automático y preferencia persistente.
- Smoke test, pruebas dirigidas y captura visual 1280×720 en Compatibility.
- El PO debe probar visual, audio, controles, guardados y rendimiento en su PC Radeon y Moto G54. CI no reemplaza estas pruebas.

## Bloqueos y fuera de alcance
- No iniciar 010B ni Entrada 011 antes de la aceptación expresa de 010A.
- No borrar ramas/PR ni fusionar.
- No confundir el permiso de ChatGPT para trabajar en main con permiso automático de Claude.
- No entregar ZIP grande por chat.


## Continuidad — aislamiento de directorios externos para importación de Godot (26-dic-2026)

El primer workflow main `51995524842` sobre SHA `9f16926...` quedó cancelado al ser reemplazado por nuevos pushes mientras se atascaba en el import de recursos. El siguiente `51996235716` sobre `b17bdfb...` seguía demasiado tiempo en el paso de importación. No se ha registrado aún fallo de GDScript: las pruebas ni siquiera habían empezado.

Se añadió `.gdignore` en lotes separados para mantener fuera del escaneo del proyecto activo estos directorios externos/experimentales, conservándolos íntegros en Git: `assets`, `addons`, `program`, `ui_widgets`, `editor`, `samples`, `shaders`, `thirdparty`, `demo`, `solar_system`, `camera`, `ship`, `gui`. Los directorios `third_party`, `EquipoSinNombre`, `src`, `engine`, `lib`, `locale`, `Rust`, `project`, `ProjectSettings` y `.github` ya estaban excluidos en lotes anteriores. No se borró material ni se cambió su licencia.

HEAD actual de main en este corte: `120cd0d79a4a623d0d76532a4d376a784b9862d9`. Workflow nuevo `51997554907` (run 4) en cola/in progress; verificar el resultado de importación, pruebas y captura antes de entregar al PO.
