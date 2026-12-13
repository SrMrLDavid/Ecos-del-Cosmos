# ORIGIN 001 — PROTOTYPE — plan de la versión

> Las **entradas** construyen la versión. Las **compilaciones internas (Development Build, DB)** sirven para probar mientras se construye. **ORIGIN 001 no se cierra hasta que cumpla todo el objetivo y la lista de verificación del final.** Terminar una entrada nunca cierra una versión.

## 1. Objetivo de la versión
Entregar, con la arquitectura definitiva, **el primer tramo del juego integrado de punta a punta** y una base que no haya que rehacer:

> Arranque → menú → nueva partida (la semilla fija el planeta y el hábitat) → introducción narrada con **zoom continuo de escalas** (cosmos → sistema → planeta → hábitat → célula) → **etapa Protocélula completa** a escala real (química, división, pulsos del Eco, evolución de partes) con **audio procedural**, pausa, guardado y "Continuar" → cierre de etapa con un puente narrativo hacia la siguiente.

Lo que **no** entra (va en versiones posteriores, ver `HOJA_DE_RUTA.md`): formación del planeta por colisiones, planeta con LOD, rivales con IA y población, eucariota y etapas siguientes.

**Regla anti-provisional:** si una etapa futura necesitará un sistema, ORIGIN 001 deja su *estructura* (interfaces, datos, ganchos) aunque su *contenido* llegue después. Ejemplo: el mundo celular admite desde ya N organismos (jugador, hijas, rivales inertes de prueba) para que la etapa procariota no obligue a reescribirlo.

## 1b. Documentos de diseño que definen el contenido (leer junto con este plan)
- `DISENO_PROTOCELULA.md` — qué es y cómo funciona cada sistema de la etapa (alimentación, energía, locomoción, división y linaje, partes, evolución, Eco, los 5 hábitats, cierre de etapa).
- `DISENO_CONTINUIDAD_ESCALAS.md` — cadena de datos semilla → estrella → planeta → sitio → hábitat → célula y el descenso de siete niveles.
- `CALIDAD_VISUAL_Y_RENDIMIENTO.md` — pilares visuales, técnicas, presupuestos y política de degradación.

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
| Editor de criatura | Editor inmersivo libre con presupuesto de ADN, abierto por el botón «Evolucionar» (`DISENO_EDITOR_CRIATURA.md`) | 012 |
| Integración | Flujo completo automatizado de prueba, suite, soak, perfiles de rendimiento | 013 |
| Validación | Pruebas en PC y Moto g54, mediciones, correcciones, entrega, registro | 014 |

## 3. Entradas, qué significa "terminada", dependencias e integración

Una entrada está **terminada** cuando: (a) está implementada; (b) tiene prueba automática en headless; (c) está **conectada al flujo del juego** (no queda como módulo suelto); (d) está documentada; (e) se anotó qué se probó en PC/teléfono y qué no. Los criterios propios de cada una están abajo.

| # | Entrada | Depende de | Criterio propio de "terminada" | Qué expone a las demás (contrato) |
|---|---|---|---|---|
| 001 | Recuperación y respaldo ✔ | — | Respaldos + inventario + registro | `INVENTARIO_RECURSOS.md` |
| 002 | Arquitectura, convenciones y datos ✔ | 001 | Reglas escritas y **comprobadas por una prueba** (la simulación no toca nodos; ningún script lee archivos directo); `Datos` carga y valida JSON con error claro; los hábitats y partes del genoma salen de JSON | `Datos.get(catalogo, id)` |
| 003 | Núcleo | 002 | `Escala`/`Etapas` usados por toda escena; bus de eventos y registro con rastro de las últimas acciones (para diagnosticar cierres); pruebas de límites | `Eventos`, `Registro`, `Escala`, `Etapas` |
| 004 | Plataforma | 003 | Una sola capa de entrada (acciones), controles táctiles reutilizables, UI que escala por pantalla y DPI, perfiles de calidad como datos, degradación automática por la política de `CALIDAD_VISUAL_Y_RENDIMIENTO.md` (incluye comprobar escala de resolución dinámica y pre-calentamiento de shaders), **escenas de prueba de cada efecto de Compatibility con medición en PC y teléfono** | `Entrada`, `Calidad` |
| 005 | Persistencia | 003 | 3 ranuras, autoguardado, copia de respaldo, prueba de corte a medio escribir, exportar/importar, migración vN | `Partidas` (ranuras) |
| 006 | Navegación y menús | 004, 005 | Todo menú alcanzable y con salida (incluido el botón atrás de Android); "Continuar" reanuda en la etapa guardada; pausa en toda escena jugable | `Pantallas` (pila de pantallas) |
| 007 | Audio | 003, 004 | Buses; sintetizador desacoplado del host; ambiente distinto por hábitat; efectos de membrana, comer, pulso, evolución; ajustes de volumen reales; **tu revisión auditiva** (yo no oigo) | `Sonido.ambiente(h)`, `Sonido.efecto(id)` |
| 008 | Narrativa y cinemáticas | 003, 007 | Una cinemática se define como datos (planos, textos, audio, duración); se puede saltar; guion del prólogo y del puente; **historia v1** escrita (fluida, no técnica) | `Cinematicas.reproducir(id)` |
| 009 | Escalas y transiciones | 003, 008 | Registro `Sitio` y cadena de datos; selector de mundos de inicio que alcanza **los 5 hábitats** con **atmósfera primordial**; consulta de terreno para elegir el sitio; **descenso de 7 niveles** continuo (ver `DISENO_CONTINUIDAD_ESCALAS.md`) sin pantallas de carga ni cortes; solo 2 niveles en memoria a la vez | `Sitio`, `CamaraEscala` |
| 010 | Mundo celular | 002, 003, 007, 009 | Los 5 hábitats desde datos **con su mecánica propia** (anillo de energía, ciclo húmedo-seco, metabolismo lento, mareas y día/noche, lluvia de moléculas); vector de estreses (térmico, osmótico, UV, desecación) y energía con sus fuentes; microhábitats distintos dentro de cada uno; los parámetros del hábitat salen del `Sitio`; N organismos soportados; ganchos de audio; presupuesto visual cumplido | `MundoMicro`, `SimCelula` (API estable) |
| 011 | Célula y etapa | 010, 007 | Todo lo de `DISENO_PROTOCELULA.md`: 5 mecanismos de locomoción con coste de energía, dieta por partes (osmotrofia, fagocitosis con vacuola, fototrofia, quimiolitotrofia), 10 partes con contrapartidas, presiones y oferta de 3 adaptaciones por división, división con hija que tiene comportamiento y variación heredable, elección de descendiente, lisis con linaje, sintonía del Eco, cierre de etapa y puente; HUD sobre `Entrada` y `Calidad` | `Etapa.protocelula` |
| 012 | Editor de criatura | 011, 004 | **Concepto aprobado por el PO el 13-dic (D-23); detalle de entrega por definir al empezarla.** Botón «Evolucionar» (ícono de ADN) al reunir lo necesario; editor inmersivo: forma libre del cuerpo, partes colocadas sobre la superficie con simetría, presupuesto de ADN con mantenimiento de energía, efectos físicos derivados de la geometría, panel en vivo, deshacer/rehacer, desbloqueo de partes por presiones; el ADN sin invertir se pierde en parte al morir; límite de complejidad por `Calidad`; reemplaza las «3 adaptaciones» de la 011 | `Editor`, `Genoma` v2 |
| 013 | Integración y pruebas | todas | Un **bot de punta a punta** juega menú → nueva partida → intro → etapa → guardar → continuar en headless; suite completa en 0 fallos; sesión larga simulada sin fugas de memoria | `pruebas/flujo_completo` |
| 014 | Validación y cierre | 013 | Lista de verificación del apartado 5 pasada en PC y Moto g54; correcciones; build final; registro cerrado | Versión ORIGIN 001 |

### Orden y paralelismo
```
001 ─ 002 ─ 003 ─┬─ 004 ─┬─ 006
                 ├─ 005 ─┘
                 ├─ 007 ─┬─ 008 ─ 009
                 │       └─ 010 ─ 011
                 └──────────────────┴─ 012 ─ 013 ─ 014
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
| #7 | 012 | Editor de criatura: botón Evolucionar, edición libre y ADN |
| #8 | 013 | Candidata a cierre: todo el flujo, para tu pasada larga |
Si una entrada revela un problema, se corrige dentro de la versión; no se abre otra.

## 4. Riesgos que decidimos asumir desde ya
- **Teléfono:** ya hubo cierres por formatos de textura y shaders en la GPU PowerVR del teléfono. Cada entrada con dibujo nuevo pasa por las etapas protegidas y se prueba en el teléfono en su DB.
- **Audio:** no puedo oírlo; la aceptación de 007 depende de ti.
- **Exportación:** se entrega ZIP de proyecto Godot (como hasta ahora). Un APK/ejecutable exportado solo se promete si en 014 se comprueba que hay plantillas de exportación; si no, se entregan los presets y se dice.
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
9. **Los 5 hábitats** son alcanzables por semilla y cada uno se juega distinto (cada uno con su mecánica propia, no solo otro color).
10. El descenso termina en el **mismo punto del planeta** que se marcó al entrar en órbita, con la luz de la estrella de la partida.
11. En la etapa: dividirse, ver a la hija actuar, cambiarse a ella, recibir 3 adaptaciones según lo que sufriste, y cerrar la etapa con 3 pulsos de sintonía.
12. Dos partidas en el mismo hábitat con semillas distintas evolucionan de forma distinta si se juegan distinto.

**Estabilidad:** 3 sesiones seguidas de 20 min en el teléfono sin cierres; sin crecimiento de memoria sostenido (comparando al min 5 y al 20).

**Rendimiento (objetivos provisionales; se confirman con la línea base de la DB #2):**
| | Moto g54 | PC viejo (Radeon HD 4300/4500) |
|---|---|---|
| Menú | ≥ 45 FPS | ≥ 30 FPS |
| Etapa celular (calidad auto) | ≥ 30 FPS sostenidos | ≥ 30 FPS en calidad baja |
| Arranque en frío hasta el menú | ≤ 15 s | ≤ 15 s |
| Zoom de escalas | sin tirones > 200 ms | igual |
Los números reales se anotarán en el registro; si no se alcanzan, se baja el contenido, no se cierra la versión.

**Automático:** suite completa en 0 fallos, incluido el bot de punta a punta (013).

## 6. Cambios respecto al plan anterior (qué cambió de verdad)
- Se **añadieron** entradas que antes no existían y que una base sólida exige: Plataforma (004), Narrativa (008) y Validación en dispositivos (hoy 014). El 13-dic se añadió además el Editor de criatura (012).
- **Separé** "mundo celular" de "célula y etapa" (010/011) y exigí N organismos desde ya.
- **Agrupé** guardado y configuración con migración y recuperación; el menú pasó a depender de ellos.
- El objetivo ya no es "cimientos"; es un tramo jugable integrado con arquitectura definitiva.

## 7. Qué queda completamente implementado y qué solo queda preparado
| Sistema | Completo en ORIGIN 001 | Solo estructura preparada (contenido en versiones posteriores) |
|---|---|---|
| Generación del mundo | Cadena semilla → estrella → planeta → sitio → hábitat; `Sitio`; 5 hábitats alcanzables | Planeta de la simulación de acreción y colisiones (002); más tipos de sitio |
| Planeta | Aspecto procedural con calidad por nivel, atmósfera primordial, consulta de terreno | Detalle por distancia (LOD), clima dinámico, el planeta que cambia con la vida (002+) |
| Cámara de escala | 7 niveles recorribles y ligados a la semilla (galaxia, sistema, estrella, planeta, atmósfera, sitio, hábitat), transición continua, memoria limitada | Generación y simulación avanzadas de galaxia y sistema, acreción y colisiones, LOD del planeta (002) |
| Etapa Protocélula | Todo `DISENO_PROTOCELULA.md` | — |
| Organismos | Jugador e hijas con comportamiento simple, estructura para N organismos | Rivales con IA, población grande y ecosistema (003) |
| Genoma y partes | 10 partes con contrapartidas, herencia con variación | Editor libre de partes y anatomía compleja (005) |
| Locomoción | 5 mecanismos | Natación con aletas, locomoción terrestre (004-005) |
| Escala | Protocélula, y los niveles posteriores ya definidos como datos | Jugar niveles posteriores |
| Audio | Sintetizador, ambientes por hábitat, efectos, volúmenes | Música adaptativa compleja y profesional (006) |
| Narrativa | Sistema de cinemáticas por datos, prólogo, puente, historia v1 | Cinemáticas largas y la historia completa (006) |
| Guardado | Ranuras, migración, recuperación, linaje y posición | Datos de etapas posteriores (se añaden como campos nuevos) |
| Rendimiento | Presupuestos, degradación, pruebas en dispositivos | Optimización de contenido de versiones futuras |
| Roblox | Núcleo sin dibujo y datos en JSON (portables) | El port en sí |

## 8. Revisión de cobertura (2026-12-13, Claude)
**Actualización 13-dic:** el PO aprobó el editor de criatura (D-23) y la opción A: se añadió la **entrada 012 Editor de criatura** y las antiguas 012 y 013 pasaron a 013 y 014 (ahora son 14 entradas). La tabla de abajo conserva la numeración vieja del momento de la revisión; la vigente es la de §3 y las DB de §3.
**Conclusión original:** las 13 entradas cubrían el objetivo; no hacía falta añadir entradas hasta que el PO pidió el editor. Quedaban 11 por hacer (003 a 013 vieja). Se confirman los puntos de entrega acordados con el PO:
| DB | Después de | Qué podrá probar el PO |
|---|---|---|
| #2 | 003 | Línea base de rendimiento en el Moto g54 |
| #3 | 006 | Menús, navegación, controles, pausa y guardado (**primera prueba amplia**) |
| #4 | 008 | Audio por hábitat y primera cinemática |
| #5 | 009 | Zoom de escalas y memoria |
| #6 | 011 | Etapa Protocélula completa |
| #7 | 012 vieja = 013 nueva | Candidata a cierre (ahora DB #8; la #7 pasó al editor) |
| — | 013 vieja = 014 nueva | Validación y cierre (no es una DB) |
**Hallazgos que conviene resolver (sin crear entradas nuevas):**
1. **Incoherencia en este mismo documento:** el diagrama dice que 010 puede avanzar en paralelo con 004-006 «porque solo depende de 002/003», pero la tabla de la sección 3 dice que depende de 002, 003, 007 y 009. **Vale la tabla**; el diagrama es un resto del plan anterior. Corregirlo al empezar 010.
2. **Contrato 008 ↔ 009:** la introducción necesita el secuenciador (008) y la cámara de escala (009). Propuesta: 008 entrega el secuenciador con planos de prueba y **deja el plano de descenso como una pista que 009 rellena**; la intro completa se comprueba en 009/012.
3. **Prerrequisitos científicos externos:** R-02 (atmósfera primordial) antes de 009 y R-01 (ciencia de la protocélula) antes de 010/011 (ver `TAREAS.md`). Si no llegan a tiempo, se implementa con los valores actuales marcados como provisionales y se corrige después.
4. **Cosas que no tienen entrada propia y deben ir como criterio de una existente:** (a) **tutorial/ayuda de controles y HUD de la etapa** → 011 (con el contenido) y 004 (controles); (b) **texto como datos y escala de fuente, remapeo de controles** (accesibilidad y localización básica; hoy solo español) → 004/006; (c) **créditos y avisos de licencias, y el marcador `ESTUDIO_NAME`** → 006; (d) **procedencia y licencia de todo el audio** → 007, anotada en `RECURSOS_EXTERNOS.md §8`; (e) **plantilla de entrega de cada DB** → ver `REGISTRO_DE_VERSIONES.md`.
5. **Cómo prueba el PO:** hasta ahora ha abierto el proyecto en Godot (PC y editor de Android). Un APK exportado solo se promete si en 014 hay plantillas de exportación (ya indicado en §4).
6. **Material nuevo del PO (contenido científico, herramientas, animaciones):** **no se añade a ORIGIN 001**. Queda en `CONTENIDO_CIENTIFICO.md`, `RECURSOS_EXTERNOS.md`, `IDEAS.md` y `HOJA_DE_RUTA.md` para sus versiones. Lo que ya está en 001 (hábitats, estrés por radiación, quimiolitotrofia, locomoción) se mantiene.

