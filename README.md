# Ecos del Cosmos

Juego de supervivencia, evolución, exploración espacial y ecología sonora hecho en Godot 4.7.2 (renderizador Compatibility), pensado para equipos muy modestos. Un único juego que combina 2D, 2.5D y 3D, y que empieza con un universo procedural.

Este repositorio es independiente del proyecto universitario CISPPH.

## Estado

**ORIGIN 001 · PROTOTYPE** (tercera generación; GENESIS → EON → ORIGIN). Ver `docs/REGISTRO_DE_VERSIONES.md` y `docs/ORIGIN_001.md`.

## Carpetas

| Carpeta | Qué tiene |
|---|---|
| `juego/` | Proyecto nuevo de Godot. Se abre desde `juego/project.godot`. |
| `docs/` | Concepto completo, diseño del origen (el Eco) y capturas. |
| `archivo/` | Respaldos de GENESIS y EON (ver `archivo/README.md`). |

## Diseño y planificación

- [Convención de versiones y subentregas](docs/PLAN_VERSIONADO_ENTRADAS.md)
- [Referencias cinematográficas y dirección narrativa inicial](docs/narrativa/REFERENCIAS_CINEMATOGRAFICAS_Y_DIRECCION_INICIAL.md)
- [Apertura Big Bang → protocélula → gameplay](docs/narrativa/APERTURA_BIG_BANG_A_JUGABILIDAD_V0_1.md)
- [Storyboard 001 — Big Bang a la primera experiencia jugable](docs/narrativa/STORYBOARD_001_BIG_BANG_A_PROTOCELULA.md)

## Cómo probar

1. Abre `juego/project.godot` con Godot 4.7.2 y ejecuta. La cinemática empieza sola; Espacio la salta.
2. Pruebas del generador: `godot --headless --path juego --script res://pruebas/prueba_universo.gd`.
