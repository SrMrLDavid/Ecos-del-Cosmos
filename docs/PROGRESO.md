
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


## Integración de cinco escenarios GENESIS — 28-dic-2026

Commit `16e8bebfd078e5da9523588951219b46fab18cac`:
- Catálogo `juego/datos/perfiles_planetarios_genesis.json` conserva los cinco registros y sus campos originales: semillas, gravedad histórica sin unidad declarada, humedad/temperatura normalizadas, océano/relieve de escala de prototipo, gases, cuatro recursos y abundancia elemental.
- `Datos` valida el esquema, semillas únicas, rangos normalizados, cuatro recursos, campos y abundancia, composición de gases (100 %) y abundancias elementales.
- `PerfilesPlanetariosGenesis` construye una copia de presentación; no altera ni convierte humedad a una medición física ni temperatura a Kelvin.
- `PlanetaProc` interpreta campos explícitos de visualización para humedad, temperatura relativa, relieve y agua; la malla sigue siendo procedural.
- `PlanetaLab` añade Oryos, Iriion, Velos, Zarion y Oryeth, conserva Terra y los planetas aleatorios, y enseña composición atmosférica, recursos y parámetros históricos. Las abundancias elementales se muestran en el tooltip.
- `Partida.nueva()` conserva el comportamiento de inicio aleatorio. Los escenarios son actualmente presets seleccionables del laboratorio, no una sustitución automática del universo ni del flujo de partida.
- CI `52193771075` terminó en success sobre este commit; importación, pruebas de lógica, arranque y captura de Compatibility. La captura automática de CI es de la apertura del juego; la revisión visual específica del PlanetLab sigue pendiente en PC y móvil.


## Biblioteca PBR y consolidación de recursos — 28-dic-2026

- `BibliotecaMaterialesArquitectura`: cinco conjuntos CC0 de Poly Haven, quince mapas, tres niveles de calidad; laboratorio de preview y prueba de escena. CI `52195496972` SUCCESS sobre SHA `b558ac74b618de89463299f56844a9f7408cacec`; artefacto `18009073834`.
- Se consolidan Blue Marble NASA, siete HDRI Qwantani y quince mapas PBR a sus destinos activos; se conservan los blobs/créditos y se retiran las segundas rutas. Ahorro estimado ~11,85 MiB en árbol de trabajo/paquetes, sin reducción equivalente del almacén Git.
- Pendiente: revisión estética en PC/Moto G54 y conexión de biblioteca PBR a construcción/refugios tras portar esas mecánicas.


## Núcleo de supervivencia ambiental GENESIS — 28-dic-2026

- Código: `juego/scripts/simulacion/sim_supervivencia.gd` y `juego/pruebas/prueba_supervivencia_ambiental.gd` (commit `abbc9f36919f7efe6c62f49d2c112a4a73835211`).
- Corrección de expectativa del test para refugio no sellado en commit `472165e0d24274664839fb8a59b593c2126ffc21`.
- CI `52197059831` SUCCESS: importación, todas las pruebas, arranque y captura de apertura Compatibility. Artefacto visual `18009044808` (16 capturas).
- Portado parcial: núcleo de fisiología/atmósfera/temperatura/energía/reloj/descanso/persistencia probado. Todavía no conectado a la escena de superficie, jugador o Partida. Refugios geométricos, UI, input, luces y reaparición quedan pendientes en sus módulos propios.
- La captura mantiene un impacto individual con fragmentación breve; no demuestra colisión multicuerpo ni destrucción/reacreción completa.


## Reconciliación de PRs y protección de herramientas — 28-dic-2026

- Portados a main los documentos históricos de PR #62: coordinación, guía extendida PO, protocolo de aceptación y dos informes de observaciones.
- La consola de PR #65 ya estaba integrada; se protege para builds de desarrollo/override, evitando que el botón Admin aparezca en distribución.
- PR #67: formas planetarias y catálogo de eventos ya coinciden con main; pruebas de fases ampliadas en main.
- Se amplía CI con capturas de menú/opciones/protocélula/admin/pausa, carga/dioramas y primera división, además de apertura. La prueba jugable de terreno/jugador pasa a ejecutarse.
- Se documenta que PR #62 tenía varios impactores visuales, pero no un cálculo agregado de masa por cada uno; main usa un impactor principal con modelo más completo. El diseño multicuerpo permanece para ORIGIN 002.


## Corrección del inventario visual — 28-dic-2026

La apertura produce 16 capturas principales y 16 diagnósticos adicionales; junto con 8 imágenes de revisión, 6 de carga/dioramas y 4 de microcinemática, la cobertura total correcta es **50 PNG 1280×720**. El run `52199669298` completó las cuatro familias y falló solo por el contador esperado de 34. Se corrigió la aserción a 50; no se eliminan ni reducen capturas.


## CI y revisión visual completa — 28-dic-2026

- Run `52200553840` SUCCESS en main SHA `be8f6650700fdf9eaab455421fe5844cdcf45681`: importación, pruebas, smoke test, cuatro familias de captura y verificación de paquete.
- Se generaron 50 PNG 1280×720: 16 capturas de apertura + 16 diagnósticos duplicados + 8 revisión de pantallas + 6 carga/dioramas + 4 microcinemática.
- El impactor hace contacto en la semilla capturada; hay fragmentación breve, pero el planeta queda casi intacto. La destrucción/reacreción multicuerpo del PO queda como diseño de ORIGIN 002.
- Menú, opciones y pausa responden; el aspecto artesanal stop-motion y la navegación dinámica del universo siguen pendientes. Protocélula/división requieren una animación más orgánica.
- Paquete fuente verificado: 26.865.124 bytes, 1.918 archivos, SHA-256 `9303d0a4a07aa7a988f5708d816a3d1b508caca134ef989a632534d5f3358ccc`. No contiene ejecutable/APK.
