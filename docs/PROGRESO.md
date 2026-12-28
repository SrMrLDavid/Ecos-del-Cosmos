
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


## Integración total de recursos y capacidades — 27-dic-2026

- Política de no pérdida funcional y plan de integración por fases: [PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md](PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md), commit `2fc6eeb233223223184b671f28255e424673574c`.
- Mapa detallado de portado de GENESIS Entrada 023: [MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md](MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md), commit `bd5a828acfa8b8ed9eab06e5accc7ce6e14d8aab`.
- Blue Marble NASA integrado como preset opcional de PlanetaProc; CI `52191907315` success; commit `dfd6f1a535850746b120c0e8bea2babea249c5e4`.
- Siete perfiles HDRI Qwantani CC0 integrados al prototipo de superficie con selección por fase solar, catálogo validado por Datos y radiancia limitada; CI `52192783604` success; commit `e9c17aca4e6a0c14d03338ed283be6329f45a6ac` con corrección arquitectónica en `d8ddaa137036a76658719d88faf5008027e275e3`.
- El portado completo de supervivencia, ecología/IA, canto/cría, 42 nodos de recolección, refugios, derrumbes, industria, cuaderno y audio permanece en fases pendientes; no se declara integrado por estar inventariado.
