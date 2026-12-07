# Ecos del Cosmos

Juego de supervivencia, evolución, exploración espacial y ecología sonora hecho en Godot 4.7.2 (renderizador Compatibility), pensado para equipos muy modestos. Un único juego que combina 2D, 2.5D y 3D, y que empieza con un universo procedural.

Este repositorio es independiente del proyecto universitario CISPPH.

## Estado

Reiniciado desde cero. Entrada 001: universo procedural y cinemática de inicio (el Eco). Ver `PROGRESO.md`.

## Carpetas

| Carpeta | Qué tiene |
|---|---|
| `juego/` | Proyecto nuevo de Godot. Se abre desde `juego/project.godot`. |
| `docs/` | Concepto completo, diseño del origen (el Eco) y capturas. |
| `archivo/` | Material anterior: proyecto Ecos Entrada 023, registro maestro 001-023 y scripts de referencia de CISPPH. |

## Cómo probar

1. Abre `juego/project.godot` con Godot 4.7.2 y ejecuta. La cinemática empieza sola; Espacio la salta.
2. Pruebas del generador: `godot --headless --path juego --script res://pruebas/prueba_universo.gd`.
