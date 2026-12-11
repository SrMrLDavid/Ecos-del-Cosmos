
## Entrada 012 — Menú de pausa (H1, primera parte)
- Nuevo `scripts/ui/pausa.gd` (clase `Pausa`): botón ⏸ arriba al centro, Esc o botón "atrás" de Android. Congela el juego; ofrece Reanudar, cambio de calidad, volúmenes y "Guardar y volver al menú". Reutilizable: `add_child(Pausa.new())`.
- Conectado a `origen_vida`. Prueba `pruebas/prueba_pausa.gd` (escena `escenas_prueba_pausa.tscn`): 0 fallos. Las demás pruebas siguen en 0.
- Verificado solo en pruebas y captura de escritorio (docs/capturas/012_pausa.png). Sin probar en el teléfono (el botón "atrás" de Android tampoco).
- Pendiente de H1: reorganizar carpetas (core/escenas/vista) y poner la pausa en el resto de escenas.
