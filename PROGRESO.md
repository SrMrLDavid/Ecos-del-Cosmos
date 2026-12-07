# Progreso de Ecos del Cosmos

Cada cambio se agrega al final como una entrada nueva, con tres secciones: funciona, código sin probar y no está hecho.

## Entrada 001 — Universo procedural y cinemática de inicio (07/12/2026)

El juego se reinició desde cero. Lo anterior (Ecos 023 y los scripts de referencia de CISPPH) quedó en `archivo/`, sin borrarse.

### Funciona (probado en Godot 4.7.2)
- `juego/scripts/universo/ciencia.gd`: fórmulas reales aproximadas (luminosidad, temperatura, zona habitable, periodo orbital, gravedad, escape, radio de Schwarzschild).
- `juego/scripts/universo/universo.gd`: generador determinista por semilla de galaxias (espiral, espiral barrada, elíptica, irregular, anillo, lenticular), nebulosas (emisión, reflexión, oscura, planetaria, remanente de supernova), estrellas (clases O-M, gigantes rojas, enanas blancas, estrellas de neutrones, agujeros negros estelares), sistemas y planetas con formas variadas, incluidas las ficticias cúbica y toroidal (muy raras).
- `juego/pruebas/prueba_universo.gd`: 28 comprobaciones, todas superadas. Verifican determinismo, valores conocidos (Tierra y Sol), que las esferas dominan y los cubos son raros, que aparecen cuerpos irregulares, y que se encuentra un mundo inicial habitable.
- `juego/scripts/vista/cinematica_inicio.gd`: cinemática de 54 s (universo, galaxia, sistema, mundo, llegada del Eco). Se ejecutó en Godot con renderizador Compatibility por software y se capturaron cuadros (`docs/capturas/entrada_001_cinematica.png`). Sin errores de ejecución.

### Código sin probar
- El sonido del Eco (generado por código) no se escuchó: la sesión no tiene salida de audio. Hay que probarlo en tu equipo.
- El rendimiento en tu PC (AMD Radeon HD 4300/4500, unos 2 GB de RAM) no se midió.
- Las formas cúbica, toroidal, irregular y binaria se construyen por código pero no se han visto en pantalla.

### No está hecho
- Que el jugador pueda mirar o mover la cámara durante la cinemática.
- El despertar de la criatura y la superficie del planeta (siguiente entrada).
- Mezcla 2D/2.5D/3D: esta entrada es solo 3D de cámara.
