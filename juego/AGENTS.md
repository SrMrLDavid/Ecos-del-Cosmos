# Reglas del proyecto juego/ — Ecos del Cosmos

Lee primero [las reglas comunes](../AGENTS.md), [CLAUDE.md](../CLAUDE.md), la [Colmena](../docs/COLMENA.md) y el [Protocolo operativo](../docs/PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md).

## Proyecto activo
- Godot 4.7.2, renderizador Compatibility.
- Escena inicial: `res://escenas/aviso.tscn`.
- GDScript es la capa principal para UI, escenas y gameplay.
- Localización propia en `localizacion/`, con claves estables.

## Reglas de código
- Inspecciona escenas, consumidores, autoloads, recursos, datos y pruebas antes de modificar un sistema.
- Mantén tipado claro donde ayude, funciones acotadas y convenciones coherentes con el código existente.
- No traduzcas scripts enteros a Rust/C#/C++ sin perfilado, plan de fallback y permiso.
- Extensiones nativas deben ser opcionales, probadas y compatibles con las plataformas soportadas.
- Las pruebas deben ser reproducibles por semilla.

## Material externo
`referencias_externas/` es solo procedencia/referencia. No cargar automáticamente demos, proyectos, assets o extensiones de Thrive, OpenSpore, Unity, voxel ni terreno destructible. No borrar archivos externos sin revisión y autorización del PO.
