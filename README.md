# Ecos del Cosmos

Juego de supervivencia, evolución, exploración espacial y ecología sonora hecho en Godot 4.7.2 (renderizador Compatibility), pensado para equipos muy modestos. Un único juego en 3D que recorre desde el origen del universo hasta el origen de la vida y más allá. Empieza con un universo procedural.

Este repositorio es independiente del proyecto universitario CISPPH.

## Para trabajar en el proyecto (personas e IA)
Empieza por `docs/00_INICIO.md`.

## Estado

**ORIGIN 001 · PROTOTYPE** (tercera generación; GENESIS → EON → ORIGIN). Ver `docs/REGISTRO_DE_VERSIONES.md` y `docs/ORIGIN_001.md`.

## Carpetas

| Carpeta | Qué tiene |
|---|---|
| `juego/` | Proyecto nuevo de Godot. Se abre desde `juego/project.godot`. |
| `docs/` | Concepto completo, diseño del origen (el Eco) y capturas. |
| `archivo/` | Respaldos de GENESIS y EON (ver `archivo/README.md`). |

## Cómo probar

1. Abre `juego/project.godot` con Godot 4.7.2 y ejecuta. La cinemática empieza sola; Espacio la salta.
2. Pruebas del generador: `godot --headless --path juego --script res://pruebas/prueba_universo.gd`.
