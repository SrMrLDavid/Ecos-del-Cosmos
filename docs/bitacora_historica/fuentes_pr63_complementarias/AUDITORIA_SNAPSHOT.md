<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/AUDITORIA.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 5c24e6f78cd2054315e6a1ba02c0b13cddd3aca1. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría del proyecto (antes de la reconstrucción) — 12 dic 2026

Alcance: 4 319 líneas de GDScript, 9 escenas, 7 audios, 8 suites de pruebas. Cada sistema se leyó y se ejecutó antes de decidir.

## Veredicto por sistema

| Sistema | Qué hace | Veredicto | Motivo |
|---|---|---|---|
| `ciencia/universo.gd`, `ciencia.gd` | Universo determinista (galaxia → sistema → planeta), física estelar y orbital | **Conservar** | Probado, reproducible, base de "cada partida un planeta distinto" |
| `nucleo/ajustes.gd` + etapas autocurativas | Calidad auto/baja/media/alta; si el juego se cierra en una etapa gráfica, la omite al reabrir | **Conservar** (+ FPS) | Es lo que arregló los cierres del Moto g54 |
| `nucleo/cargador.gd`, `aviso`, `carga`, `menu` | Arranque, cargas con consejos, menú con fondo 3D en etapas protegidas | **Conservar** | Confirmado en el teléfono |
| `etapas/celula/criatura.gd`, `genoma.gd` | Célula gelatinosa en CPU (sin shaders ni hilos), partes evolucionables, dieta | **Conservar** | Confirmado en el teléfono ("ahora sí funciona y se ve mejor") |
| `planeta/planeta_proc.gd`, `planeta_lab` | Planeta procedural (cubo-esfera, biomas, atmósfera, anillos) | **Conservar y mejorar en H6** | Funciona; costas facetadas y LOD pendientes |
| `ui/tema_hud.gd`, `ui/pausa.gd` | Estilo HUD, menú de pausa | **Conservar** | Pausa nueva, ahora en célula, cinemática y laboratorio |
| `nucleo/partida.gd` | Guardado: semilla y 2 etapas | **Modificado (v2)** | Ahora versionado, con etapa, mejoras, ADN y posición macro; escritura segura con copia; migra v1 |
| `sim_origen.gd` + `origen_vida.gd` | Simulación y escena en una caja de 240×64×240 con paredes; 438 líneas mezclando HUD, mundo y dibujo | **Reconstruido** | La caja con paredes contradice la escala real. Ahora: `MundoMicro` + `SimCelula` + `DecoradoMicro` + `escena_celula` |
| `vista/cinematica_inicio.gd` (584 líneas) | Cinemática de inicio (galaxia, colisión, origen) | **Conservar por ahora, rehacer en H5** | Funciona pero no es la formación de planeta por colisiones que pediste |
| `etapas/superficie/*` (mundo jugable, jugador, terreno) | Prototipo de superficie | **Archivado como prototipo de la etapa 6** | Ya no está en el flujo (no se salta a la superficie); sus pruebas siguen pasando |
| `criatura_sdf.gd` (archivo/) | Célula SDF con shader | **Archivado** | Causaba cierres en el teléfono |
| Audio | 7 .ogg | **Conservar, sin evaluar** | Nunca lo he oído; solo sé que carga y suena sin errores |

## Decisiones técnicas revisadas

- **GDScript, no C#**: la exportación de C# a Android en Godot 4 es más frágil y el núcleo debe poder portarse a Luau (Roblox). Se mantiene GDScript con el núcleo sin dependencias de dibujo.
- **Renderizador Compatibility**: obligatorio para el Moto g54 y PCs viejos. Se mantienen las reglas: sin compute, sin `GradientTexture2D`, sin shaders pesados.
- **Cuerpo blando en CPU, no en shader**: validado en teléfono. Se mantiene.
- **Clases estáticas (Ajustes, Partida, Escala) y un solo autoload (Cargador)**: se prueban en headless, que no carga autoloads. Se mantiene.
- **MultiMesh para las moléculas de la célula**: funcionó en teléfono; es el único MultiMesh que queda. Si cierra el juego, se cambia por nodos sueltos como en el menú.
- **Guardado JSON atómico**: se cambió el guardado directo por tmp → copia → renombrar.
- **Mundo con paredes → parche periódico + mapa macro**: el cambio de fondo (ver ARQUITECTURA.md).

## Lo que NO se ha podido comprobar

- Nada de esta reconstrucción se ha probado en el Moto g54.
- Audio no escuchado. Rendimiento medido solo en un renderizador por software (llvmpipe), que no dice nada de la GPU real del teléfono: por eso se añadió el contador de FPS en la pausa.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
