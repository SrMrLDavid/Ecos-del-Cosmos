# Comparación profunda EON → ORIGIN de los sistemas que definen la experiencia

**Fecha:** 2026-12-16 · **Autor:** Claude · **Pedido por el PO:** 2026-12-16 18:42 («una comparación más profunda… qué se conservó, qué se modificó, qué se reconstruyó y qué es realmente nuevo»)
**Estado:** informe. No cambia código ni alcance. El PO decide qué se conserva y qué se rediseña.

## 0. Método (mejora respecto a la auditoría anterior)
- **Línea base EON** = commit `5f9839d` (2026-12-12, «Entrada 012: reconstrucción de cimientos»), el último estado antes de «ORIGIN 001 / Entrada 001».
- **Comparación línea a línea** con `difflib.SequenceMatcher` entre cada archivo en `5f9839d` y hoy (con detección de renombres `git diff -M30%`). «Conservado» = líneas de EON que siguen idénticas, en orden. Es una medida **textual**: dos archivos pueden ser idénticos en texto y comportarse distinto por lo que los rodea.
- Lo cualitativo (qué hace cada sistema) sale de **leer el código**; no se ejecutó una sesión de juego nueva para este informe.
- Categorías: **conservado** (≥ 95 % igual) · **modificado** (60–94 %) · **reconstruido** (< 60 % o reescrito, aunque mantenga el nombre) · **nuevo** (no existía en EON).

## 1. Resultado cuantitativo
| Archivo | EON | Hoy | % de EON conservado | % de lo actual que es de EON | Categoría |
|---|---|---|---|---|---|
| `etapas/celula/criatura.gd` | 320 | 320 | 100 | 100 | **conservado** |
| `etapas/celula/sim_celula.gd` | 168 | 168 | 99 | 99 | **conservado** |
| `etapas/celula/decorado_micro.gd` | 93 | 93 | 99 | 99 | conservado |
| `etapas/celula/genoma.gd` | 89 | 83 | 91 | 98 | conservado |
| `etapas/celula/mundo_micro.gd` | 111 | 104 | 87 | 93 | modificado leve |
| `etapas/celula/escena_celula.gd` | 395 | 377 | 87 | 91 | modificado leve (audio E007) |
| `vista/cinematica_inicio.gd` | 586 | 589 | 99 | 99 | **conservado** (solo volúmenes) |
| `vista/carga.gd`, `aviso.gd`, `carga_lamina.gd`, `transicion.gd` | — | — | 96–100 | 98–100 | conservado |
| `ciencia/universo.gd`, `ciencia.gd`, `planeta/*`, `vista/planeta_lab.gd`, `etapas/superficie/jugador.gd`, `terreno.gd`, `celula/sdf_malla.gd` | — | — | 100 | 100 | **idénticos** |
| `etapas/superficie/mundo_jugable.gd` | 314 | 295 | 90 | 96 | modificado leve |
| `ui/pausa.gd` | 75 | 83 | 93 | 84 | modificado |
| `ui/tema_hud.gd` | 85 | 139 | 94 | 58 | modificado (crece: adaptación de pantalla) |
| `vista/menu.gd` | 245 | 480 | 83 | **42** | **reconstruido en gran parte** (pantallas, opciones, modales) |
| `nucleo/partida.gd` | 99 | 138 | 65 | 46 | **reconstruido** (Partida v2, E005) |
| `nucleo/cargador.gd`, `etapas.gd` | 47, 36 | 77, 62 | ≈100 | 58–60 | ampliados |
| **Nuevos (no existían):** `datos`, `eventos`, `registro`, `partidas`, `entrada`, `entrada_tactil`, `calidad`, `vigilante_calidad`, `pantallas`, `version`, `sonido`, `sintesis`, `lab_rendimiento`, `datos/*.json` | — | ≈ 1 900 líneas | — | 0 | **nuevo (ORIGIN)** |

**Lectura:** *todo el bucle jugable, el aspecto de la célula, el mundo microscópico, la cinemática y la generación de planetas son EON casi idénticos.* Lo reconstruido o nuevo es la **plataforma** (guardado de 3 ranuras, eventos, registro, entrada, calidad, navegación, pantallas, adaptación de pantalla, audio). No hay en ORIGIN ninguna mecánica de juego nueva de fondo todavía: el juego que se juega es el de EON con otra infraestructura y el audio de E007.

## 2. Por sistema de experiencia

### 2.1 Cinemáticas e historia — **conservado (99 %)**
- **Qué hace:** secuencia (duración exacta no medida en este informe) (señal que recorre galaxias → sistema joven → choque de mundos → planeta y lunas → agua → «algo diminuto siente un pulso»), con 7 líneas de texto y una pantalla de texto largo. Saltable con confirmación.
- **Fortalezas reales:** la idea del **Eco** (la vida nace de una vibración, no de un meteorito; la pregunta es quién la emitió) está en `DISENO_Origen_Eco.md` y es propia del proyecto, no un tópico; la cadena continua de escalas funciona técnicamente; ya es saltable (con confirmación).
- **Debilidades:** narración **declarativa y distante** («Antes de que hubiera nombres, hubo un silencio…») sin personaje ni pérdida ni pregunta emocional; **no se conecta** con lo que el jugador hace (la cinemática termina y empieza una célula nadando); explica la formación planetaria en vez de despertar curiosidad; el texto del final de la etapa («Hay vida. Dos células…») promete «próximas entradas» (lenguaje de desarrollo en el juego).
- **Propuesta:** conservar la **estructura técnica** y la **idea del Eco**; rediseñar guion, ritmo y el **empalme con el control del jugador** (ver `propuestas/…E008_guion_v1`).

### 2.2 Mecánicas de la célula — **conservado (99 %)**
- **Qué hace:** nadas en un parche de agua periódico de 160 µm con corrientes; moléculas de 3 tipos que se absorben por contacto; la membrana sufre peligros del hábitat; una vibración («pulso») llega cada 14 s.
- **Fortalezas:** modelo físico creíble de escala; corrientes por hábitat; peligros locales (calor, rayos); captura sin decisión, lo que evita «órganos mágicos».
- **Debilidades:** el jugador **solo se mueve y toca**: ninguna decisión de ruta con riesgo/beneficio explícito; moléculas aparecen y se reponen igual siempre (`_nueva_molecula`); los pulsos no son interpretables (solo cuentan: «3 pulsos sentidos»).
- **Propuesta:** conservar la simulación física; añadir **decisiones** (E010: ruta, momento y riesgo por hábitat) en vez de cambiar el modelo.

### 2.3 Bucle de supervivencia y evolución — **conservado (99 %) y es el punto crítico**
Bucle real, leído en `sim_celula.gd`: **recoger 8 moléculas de cada uno de 3 tipos → «lista» → dividirse → «dividida» → gastar ADN (1 punto por molécula recogida) en partes del catálogo → sentir 3 pulsos → «completo»**.
- La condición de avance es **llenar tres contadores** con la misma acción repetida.
- `evolucionar()` = **comprar** una parte con ADN (flagelo 8, cilios 8, boca 10, fotorreceptor 10, espinas 12, mecanorreceptor 12). Es exactamente lo que el PO no quiere: *«comprar órganos o partes con ADN»* y *«hacer lo mismo para llenar barras»*.
- La **hija** es dos posiciones visuales sin comportamiento, sin herencia ni selección (lo confirma `DISENO_PROTOCELULA.md` §6: «Existe hoy: división básica… Falta casi todo»).
- La muerte (`_romper`) reinicia en el punto de partida y **pierde la mitad de la carga**; no hay linaje, ADN perdido, ni continuación en una hija.
- **Propuesta:** **rediseño importante** a partir de E010–E012, no antes de decidir las reglas (ver `propuestas/…reglas_muerte_linaje`). Hasta entonces, no ampliar este bucle.

### 2.4 Editor y adquisición de características — **no existe aún; el sustituto es el panel antiguo**
- Hoy: el panel «Evolución» (lista de 6 partes con coste) tras dividirse. Es el sistema que el PO no considera editor.
- El editor (E012) es **nuevo por diseño**; la respuesta del PO del 16-dic fija sus reglas (ver registro de decisiones).
- Las 6 partes actuales: **flagelo, cilios y boca (citostoma)** contradicen la protocélula estilizada sin mecanismos modernos automáticos (R-01, PR #7); **fotorreceptor** mezcla percepción con obtención de energía (el PO pidió separarlas). **Propuesta:** el catálogo de partes se rehace, no se amplía.

### 2.5 Interacción con los hábitats — **modificado/conservado**
- **Qué hay:** parámetros por hábitat en `habitats.json` (peligro, riqueza, pluma, remolino, marea, fondo, techo, frío) + rayos en las gotas. El comportamiento difiere en **números** (corriente, radio de peligro), no en **decisiones**.
- **Hecho comprobable:** `poza_de_marea` y `gotas_atmosfericas` tienen `r_peligro = 0`, `r_rico = 0`, `entra = 0`: **no tienen peligro por calor ni zona rica** (la marea y la corriente son lo que más las distingue en los números); no verifiqué cómo se ve eso al jugar.
- **Propuesta:** E010 aplica 005C (una decisión distintiva por hábitat) sobre esta base. La regla de elección de hábitat (`entorno_origen`, 1:1 por familia) y la atmósfera (`nitrogeno_oxigeno`) se cambian en E009 (R-02).

### 2.6 Textos, presentación y música — **conservado en lo visible; nuevo en el audio**
- **Textos:** los de hábitat (`entorno_origen`), consejos de carga, final de etapa, partes: heredados. Mezclan hecho, hipótesis y ficción **sin etiquetas** (p. ej. «una de las hipótesis más sólidas para el origen de la vida»; la fumarola es [H] disputada, R-02).
- **Presentación:** el menú se reconstruyó en estructura (E006/006A) pero **conserva el estilo visual** de EON.
- **Música:** los 2 temas `.ogg` (ambiente y cinemática) son de EON; **nadie los ha evaluado auditivamente**. Los ambientes y efectos de E007 son **nuevos y propios** (síntesis), pendientes de tu oído.
- **Propuesta:** textos → reescribir con etiquetas de certeza en la ficha (la experiencia principal usa etiquetas simples); música → reemplazar por composición propia cuando exista criterio sonoro aprobado; audio E007 → afinar con tus notas.

## 3. Qué merece conservarse (propuesta)
1. **Conservar tal cual:** `criatura.gd`/SDF (aspecto 3D de la célula, rendimiento ya medido), motor del universo y planetas, simulación física del parche, infraestructura ORIGIN.
2. **Conservar con retoques:** estructura de cinemática (cámara y transiciones), menú (pila de pantallas), pausa.
3. **Rediseñar a fondo:** guion y empalme de la cinemática, bucle «recoger-llenar-comprar», catálogo de partes, hija, muerte, textos, música.
4. **Descartar (propuesto):** el panel de evolución por compra de ADN cuando exista el editor (E012); la frase «próximas entradas» en el juego; la regla de atmósfera N₂/O₂ como objetivo.
5. **No decidir aún:** `superficie/*` (mundo jugable 3D de EON, 408 líneas): no está en el flujo de ORIGIN 001 hasta E009+; decidir su rol cuando se diseñe la transición de escala.

## 4. Límites de este informe
- Mide **texto**, no sensación de juego. Un archivo «conservado» puede jugarse distinto por la plataforma nueva.
- No se comparó el contenido de los JSON de ORIGIN con las constantes de EON (el origen se infiere por fechas y por la nota del archivo).
- La tabla excluye `pruebas/`.
