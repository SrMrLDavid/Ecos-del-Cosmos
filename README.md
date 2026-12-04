# Ecos del Cosmos

Juego de supervivencia, evolución, exploración espacial y ecología sonora hecho en Godot 4.7.2 (renderizador Compatibility), pensado para equipos muy modestos (alrededor de 2 GB de RAM) y una instalación liviana. La visión central es un único juego que se mueve en todas las dimensiones (2D, 2.5D y 3D) con las mismas funciones, sonidos y contenido en cada una.

Este repositorio es independiente del proyecto universitario CISPPH.

## Contenido

| Carpeta | Qué tiene |
|---|---|
| `juego/` | Proyecto de Godot en su versión más reciente disponible aquí (Entrada 023). Se abre con Godot 4.7.2 desde `juego/project.godot`. |
| `docs/` | Concepto completo del juego, Registro Maestro de entradas 001–023 y Registro de Desarrollo 001. |
| `referencias_cispph/` | Scripts de Godot del simulador CISPPH que pueden servir como base para el juego (audio, filtro VHS, personas y vehículos 3D, ajustes, monitor de cámaras). Son material de referencia: no están conectados al proyecto. |
| `PROGRESO.md` | Bitácora de avance, una entrada por cambio. |

## Cómo probar

1. Instala Godot 4.7.2.
2. Abre `juego/project.godot`.
3. Ejecuta la escena principal y revisa la consola.

## Reglas de trabajo

- Una entrada a la vez, con su informe: qué funciona, qué es código sin probar y qué no está hecho.
- Una función no se da por validada hasta probarla en Godot real.
- No se sobrescribe el proyecto 2D que ya funciona.
- Las funciones de 2D y 3D deben existir en ambas.
