<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/PROGRESO.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: ab987e8b6b970c214660e24c3fd544f35204684c. Copia preservada sin cambiar su estado de autoridad. -->


## Entrada 012 — Menú de pausa (H1, primera parte)
- Nuevo `scripts/ui/pausa.gd` (clase `Pausa`): botón ⏸ arriba al centro, Esc o botón "atrás" de Android. Congela el juego; ofrece Reanudar, cambio de calidad, volúmenes y "Guardar y volver al menú". Reutilizable: `add_child(Pausa.new())`.
- Conectado a `origen_vida`. Prueba `pruebas/prueba_pausa.gd` (escena `escenas_prueba_pausa.tscn`): 0 fallos. Las demás pruebas siguen en 0.
- Verificado solo en pruebas y captura de escritorio (docs/capturas/012_pausa.png). Sin probar en el teléfono (el botón "atrás" de Android tampoco).
- Pendiente de H1: reorganizar carpetas (core/escenas/vista) y poner la pausa en el resto de escenas.

## Entrada 012 — Reconstrucción de cimientos (H1 + H2)
Auditoría completa (docs/AUDITORIA.md) y nueva arquitectura (docs/ARQUITECTURA.md).
- Carpetas reorganizadas: nucleo / ciencia / planeta / etapas / vista / ui. Se movió con `git mv` (historial intacto).
- Nuevo: `Escala` (tamaños y velocidades reales), `Etapas` (escalera de 6 etapas), `Partida` v2 (guardado atómico con copia y migración v1), `Pausa` (también FPS/memoria opcional).
- Mundo celular reconstruido: `MundoMicro` (parche periódico de 160 µm, mapa macro en mm, corrientes, gradientes de calor/peligro/nutrientes), `SimCelula`, `DecoradoMicro`. Sin paredes; solo suelo y superficie reales.
- Quitado el salto a la superficie; el prototipo de superficie queda archivado como etapa 6.
- Pruebas: `prueba_celula` (antes prueba_origen) con escalas, periodicidad, corrientes, guardado y migración; todas las suites en 0 fallos.
- Verificado solo en escritorio con renderizador por software. **No probado en el Moto g54.**
- Repos: en esta entrada solo se adoptó la jerarquía de escalas de GODS como diseño. No se copió código de ningún repositorio todavía.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
