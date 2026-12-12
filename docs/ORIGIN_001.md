# ORIGIN 001 — PROTOTYPE — alcance

**Objetivo general:** dejar los cimientos definitivos del videojuego y un primer tramo realmente integrado: del menú al mundo celular, con núcleo, escalas, guardado, audio y transiciones sólidos, probados en PC y en el Moto g54. Nada de lo que venga después (procariota, planetas con LOD, formación por colisiones) debe obligar a rehacer estos sistemas.

**Fuera de alcance (a propósito):** historia completa, cinemática de formación del planeta, rivales y población, planeta con LOD, etapas 2 a 6. Van en ORIGIN 002 y siguientes.

**Regla de calidad:** el rendimiento se decide en cada entrada (presupuesto por escena, niveles de calidad, sin shaders pesados ni compute en Compatibility), no al final.

## Entradas

### 001 — Recuperación y respaldo de recursos  ✔
- Respaldos independientes de GENESIS (`archivo/GENESIS/`, con huellas SHA-256) y EON (etiqueta `EON-012` + rama `eon-respaldo`).
- Inventario con veredicto (conservar / adaptar / reescribir / descartar), licencias y estado de prueba: `docs/INVENTARIO_RECURSOS.md`.
- Versión visible en el juego (`Version`) y registro de versiones.
- *Verificación:* pruebas EON siguen en 0 fallos; el juego arranca con la nueva identidad.

### 002 — Arquitectura y convenciones
- Validar la estructura de EON 012 contra el inventario; fijar reglas: simulación sin dibujo, datos en JSON (patrón de GENESIS), un autoload, pruebas por sistema.
- Cargador de datos JSON (`Datos`) para catálogos (hábitats, partes, escalas, perfiles de audio).
- *Hecha cuando:* hay una guía de convenciones, el cargador de datos tiene pruebas y los hábitats ya salen de JSON.

### 003 — Núcleo
- Completar `Escala`, `Etapas`, `Ajustes`, `Partida`, bus de eventos simple y registro (log) de errores/etapas.
- Presupuestos de rendimiento por nivel de calidad definidos como datos.
- *Hecha cuando:* pruebas del núcleo cubren migración, corrupción de archivo, valores límite; ninguna escena toca archivos directamente.

### 004 — Menús y navegación
- Pila de pantallas: inicio, opciones completas (gráficos, audio, controles táctiles/teclado, accesibilidad), pausa, créditos, carga, transiciones coherentes.
- *Hecha cuando:* se navega todo sin callejones sin salida en PC y teléfono (botón atrás de Android incluido).

### 005 — Guardado y configuración
- Ranuras de partida (3), exportar/importar, guardado automático, recuperación si el archivo está dañado.
- *Hecha cuando:* prueba de corte de energía simulado (archivo temporal incompleto) y migración v1→v2→vN.

### 006 — Escalas y transiciones
- Cámara de escala: universo → galaxia → sistema → planeta → hábitat → célula, con transición continua apoyada en `Universo` y `Escala`.
- *Hecha cuando:* desde "Nueva partida" se recorre el zoom hasta la célula sin cortes de carga visibles y sin saltarse el planeta de la partida.

### 007 — Audio base
- Sintetizador procedural recuperado de GENESIS (`audio_notas`), desacoplado del host y adaptado (perfiles en JSON, buses, volumen de ajustes).
- Ambiente de cada hábitat, sonidos de membrana, comer y pulso del Eco.
- *Hecha cuando:* prueba automática de generación sin errores y revisión auditiva tuya en PC y teléfono (yo no puedo oír).

### 008 — Mundo celular
- Pulir y validar `MundoMicro`/`SimCelula`/`DecoradoMicro` (EON 012): hábitats desde JSON, visibilidad de la fuente, balance de corrientes y velocidades, HUD de escala.
- *Hecha cuando:* los 5 hábitats se completan con el bot de prueba, y tú confirmas en el teléfono que el nado y la deriva se sienten bien.

### 009 — Integración, rendimiento y pruebas
- Suite completa, medición de FPS/memoria en PC y Moto g54 con el contador de la pausa, ajuste de calidades, build entregable, documentación y cierre del registro.
- *Hecha cuando:* flujo completo jugado en el teléfono; cifras de rendimiento anotadas; sin cierres inesperados.

## Cierre de ORIGIN 001
Se declara terminada solo con las 9 entradas hechas, el flujo completo verificado en PC y Moto g54, y la compilación entregada. Mientras tanto, cada ZIP es una compilación interna.

## Hoja de ruta tentativa (se concretará al cerrar 001)
- **ORIGIN 002:** universo → sistema → formación del planeta por colisiones → planeta con detalle por distancia (Hoimar/GODS adaptados, con licencias verificadas).
- **ORIGIN 003:** etapa procariota: población, rivales con IA, nutrición, necesidades.
- **ORIGIN 004:** eucariota y multicelular.
- **ORIGIN 005:** animal pequeño y criatura (pez / artrópodo / molusco), salida a tierra.
- **ORIGIN 006:** historia, cinemáticas y audio profesional; candidato a PRE-ALPHA si se cumplen los criterios.
