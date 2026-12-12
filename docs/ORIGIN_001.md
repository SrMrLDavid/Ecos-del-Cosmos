# ORIGIN 001 — PROTOTYPE — plan de la versión

> Las **entradas** construyen la versión. Las **compilaciones internas (Development Build, DB)** sirven para probar mientras se construye. **ORIGIN 001 no se cierra hasta que cumpla todo el objetivo y la lista de verificación del final.** Terminar una entrada nunca cierra una versión.

## 1. Objetivo de la versión
Entregar, con la arquitectura definitiva, **el primer tramo del juego integrado de punta a punta** y una base que no haya que rehacer:

> Arranque → menú → nueva partida (la semilla fija el planeta y el hábitat) → introducción narrada con **zoom continuo de escalas** (cosmos → sistema → planeta → hábitat → célula) → **etapa Protocélula completa** a escala real (química, división, pulsos del Eco, evolución de partes) con **audio procedural**, pausa, guardado y "Continuar" → cierre de etapa con un puente narrativo hacia la siguiente.

Lo que **no** entra (va en versiones posteriores, ver `HOJA_DE_RUTA.md`): formación del planeta por colisiones, planeta con LOD, rivales con IA y población, eucariota y etapas siguientes.

**Regla anti-provisional:** si una etapa futura necesitará un sistema, ORIGIN 001 deja su *estructura* (interfaces, datos, ganchos) aunque su *contenido* llegue después. Ejemplo: el mundo celular admite desde ya N organismos (jugador, hijas, rivales inertes de prueba) para que la etapa procariota no obligue a reescribirlo.

## 2. Sistemas que debe contener (y quién los construye)
| Sistema | Qué debe poder hacer al cierre | Entrada |
|---|---|---|
| Datos | Catálogos en JSON (hábitats, partes del genoma, calidad, textos, perfiles de audio, cinemáticas) cargados y validados | 002 |
| Núcleo | Escala, Etapas, eventos, registro/telemetría, estado de partida, todo sin dibujo y probado | 003 |
| Plataforma | Entrada unificada (táctil, teclado, mando), UI adaptable a pantallas, perfiles de calidad con presupuesto y degradación automática por FPS | 004 |
| Persistencia | Ranuras, ajustes, autoguardado, recuperación de archivos dañados, migración | 005 |
| Navegación | Pila de pantallas: inicio, ranuras, nueva partida, opciones completas, pausa, créditos, carga, transiciones | 006 |
| Audio | Buses y mezcla, sintetizador procedural (de GENESIS), ambientes por hábitat, efectos, opciones de volumen | 007 |
| Narrativa | Secuenciador de cinemáticas por datos, textos/subtítulos, saltar, historia v1 y guion de la versión | 008 |
| Escalas | Cámara de escala continua universo → célula usando `Universo` y `PlanetaProc` | 009 |
| Mundo celular | Parche periódico, mapa macro, corrientes, microhábitats, 5 hábitats desde datos, N organismos | 010 |
| Célula y etapa | Cuerpo blando, locomoción real, comer/dieta, división, evolución, fin de etapa y puente | 011 |
| Integración | Flujo completo automatizado de prueba, suite, soak, perfiles de rendimiento | 012 |
| Validación | Pruebas en PC y Moto g54, mediciones, correcciones, entrega, registro | 013 |

## 3. Entradas, qué significa "terminada", dependencias e integración

Una entrada está **terminada** cuando: (a) está implementada; (b) tiene prueba automática en headless; (c) está **conectada al flujo del juego** (no queda como módulo suelto); (d) está documentada; (e) se anotó qué se probó en PC/teléfono y qué no. Los criterios propios de cada una están abajo.

| # | Entrada | Depende de | Criterio propio de "terminada" | Qué expone a las demás (contrato) |
|---|---|---|---|---|
| 001 | Recuperación y respaldo ✔ | — | Respaldos + inventario + registro | `INVENTARIO_RECURSOS.md` |
| 002 | Arquitectura, convenciones y datos | 001 | Reglas escritas y **comprobadas por una prueba** (la simulación no toca nodos; ningún script lee archivos directo); `Datos` carga y valida JSON con error claro; los hábitats y partes del genoma salen de JSON | `Datos.get(catalogo, id)` |
| 003 | Núcleo | 002 | `Escala`/`Etapas` usados por toda escena; bus de eventos y registro con rastro de las últimas acciones (para diagnosticar cierres); pruebas de límites | `Eventos`, `Registro`, `Escala`, `Etapas` |
| 004 | Plataforma | 003 | Una sola capa de entrada (acciones), controles táctiles reutilizables, UI que escala por pantalla y DPI, perfiles de calidad como datos, degradación automática si el FPS cae sostenido | `Entrada`, `Calidad` |
| 005 | Persistencia | 003 | 3 ranuras, autoguardado, copia de respaldo, prueba de corte a medio escribir, exportar/importar, migración vN | `Partidas` (ranuras) |
| 006 | Navegación y menús | 004, 005 | Todo menú alcanzable y con salida (incluido el botón atrás de Android); "Continuar" reanuda en la etapa guardada; pausa en toda escena jugable | `Pantallas` (pila de pantallas) |
| 007 | Audio | 003, 004 | Buses; sintetizador desacoplado del host; ambiente distinto por hábitat; efectos de membrana, comer, pulso, evolución; ajustes de volumen reales; **tu revisión auditiva** (yo no oigo) | `Sonido.ambiente(h)`, `Sonido.efecto(id)` |
| 008 | Narrativa y cinemáticas | 003, 007 | Una cinemática se define como datos (planos, textos, audio, duración); se puede saltar; guion del prólogo y del puente; **historia v1** escrita (fluida, no técnica) | `Cinematicas.reproducir(id)` |
| 009 | Escalas y transiciones | 003, 008 | Zoom continuo cosmos → célula con el planeta de la partida, sin pantallas de carga a mitad, con presupuesto de memoria; cada nivel descarga lo que ya no se ve | `CamaraEscala` |
| 010 | Mundo celular | 002, 003, 007 | 5 hábitats desde datos, microhábitats distintos dentro de cada uno, corrientes y gradientes validados por el bot de prueba, N organismos soportados, hooks de audio | `MundoMicro`, `SimCelula` (API estable) |
| 011 | Célula y etapa | 010, 007 | Locomoción por mecanismo (deriva/ameboide/cilios/flagelo), comer con dieta, división, evolución, fin de etapa con puente; HUD sobre `Entrada` y `Calidad` | `Etapa.protocelula` |
| 012 | Integración y pruebas | todas | Un **bot de punta a punta** juega menú → nueva partida → intro → etapa → guardar → continuar en headless; suite completa en 0 fallos; sesión larga simulada sin fugas de memoria | `pruebas/flujo_completo` |
| 013 | Validación y cierre | 012 | Lista de verificación del apartado 5 pasada en PC y Moto g54; correcciones; build final; registro cerrado | Versión ORIGIN 001 |

### Orden y paralelismo
```
001 ─ 002 ─ 003 ─┬─ 004 ─┬─ 006
                 ├─ 005 ─┘
                 ├─ 007 ─┬─ 008 ─ 009
                 │       └─ 010 ─ 011
                 └──────────────────┴─ 012 ─ 013
```
010 puede avanzar en paralelo con 004-006 porque solo depende de 002/003.

### Compilaciones internas previstas (cada una = algo que puedes probar)
| DB | Tras la entrada | Qué podrás probar |
|---|---|---|
| #1 ✔ | 001 | Respaldos y registro (sin cambios de juego) |
| #2 | 003 | Línea base de rendimiento en el Moto g54 con el contador de FPS; célula actual con el núcleo nuevo |
| #3 | 006 | Menús, ranuras, pausa, guardar/continuar, botón atrás, en teléfono |
| #4 | 008 | Audio por hábitat y primera cinemática con textos |
| #5 | 009 | Zoom de escalas completo; presupuesto de memoria en teléfono |
| #6 | 011 | Etapa Protocélula completa de punta a punta |
| #7 | 012 | Candidata a cierre: todo el flujo, para tu pasada larga |
Si una entrada revela un problema, se corrige dentro de la versión; no se abre otra.

## 4. Riesgos que decidimos asumir desde ya
- **Teléfono:** ya hubo cierres por formatos de textura y shaders en la GPU PowerVR del teléfono. Cada entrada con dibujo nuevo pasa por las etapas protegidas y se prueba en el teléfono en su DB.
- **Audio:** no puedo oírlo; la aceptación de 007 depende de ti.
- **Exportación:** se entrega ZIP de proyecto Godot (como hasta ahora). Un APK/ejecutable exportado solo se promete si en 013 se comprueba que hay plantillas de exportación; si no, se entregan los presets y se dice.
- **Ciencia vs jugabilidad:** toda concesión (compresión del mapa ×10, velocidades) queda en `Escala` y en la documentación.

## 5. Qué debe funcionar y qué se prueba para cerrar ORIGIN 001
**Funcional (PC y Moto g54):**
1. Arranque → aviso → menú sin cierres, 10 veces seguidas.
2. Nueva partida en 3 ranuras distintas con semillas distintas: planeta y hábitat distintos cada vez.
3. Introducción con zoom hasta la célula, saltable, sin pantalla negra ni cierre.
4. Etapa Protocélula completable en los 5 hábitats (la tienes que poder terminar jugando; el bot lo hace en prueba).
5. Pausa en cualquier momento; guardar y salir; Continuar en la etapa y posición macro guardadas.
6. Opciones: calidad, volúmenes y controles se guardan y se aplican.
7. Audio presente en menú, hábitat, efectos y cinemática; tu revisión: nada saturado ni molesto.
8. Archivo de guardado dañado a propósito: el juego se recupera sin cerrarse.

**Estabilidad:** 3 sesiones seguidas de 20 min en el teléfono sin cierres; sin crecimiento de memoria sostenido (comparando al min 5 y al 20).

**Rendimiento (objetivos provisionales; se confirman con la línea base de la DB #2):**
| | Moto g54 | PC viejo (Radeon HD 4300/4500) |
|---|---|---|
| Menú | ≥ 45 FPS | ≥ 30 FPS |
| Etapa celular (calidad auto) | ≥ 30 FPS sostenidos | ≥ 30 FPS en calidad baja |
| Arranque en frío hasta el menú | ≤ 15 s | ≤ 15 s |
| Zoom de escalas | sin tirones > 200 ms | igual |
Los números reales se anotarán en el registro; si no se alcanzan, se baja el contenido, no se cierra la versión.

**Automático:** suite completa en 0 fallos, incluido el bot de punta a punta (012).

## 6. Cambios respecto al plan anterior (qué cambió de verdad)
- Se **añadieron** entradas que antes no existían y que una base sólida exige: Plataforma (004), Narrativa (008) y Validación en dispositivos (013).
- **Separé** "mundo celular" de "célula y etapa" (010/011) y exigí N organismos desde ya.
- **Agrupé** guardado y configuración con migración y recuperación; el menú pasó a depender de ellos.
- El objetivo ya no es "cimientos"; es un tramo jugable integrado con arquitectura definitiva.
