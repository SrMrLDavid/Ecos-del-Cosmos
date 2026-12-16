# Auditoría de herencia (GENESIS / EON / ORIGIN) y revisión de las propuestas de ChatGPT

**Fecha:** 2026-12-16 · **Autor:** Claude · **Pedido por el PO:** 2026-12-15 09:40 (respuestas a las 5 preguntas del PR #27)
**Estado:** informe de auditoría y propuesta. **No cambia código, no cambia alcance, no integra nada.** El PO decide.

## 0. Método y límites (para no sobreafirmar)
- **Herencia:** se midió con el historial de git (`git log --follow --diff-filter=A`): fecha y mensaje del primer commit de cada archivo. «Entrada 001–012» del 7 al 12-dic-2026 es la época EON; «ORIGIN 001 / Entrada 001+» desde el 12-dic es ORIGIN. **Un archivo creado en la época EON puede haberse reescrito después**; la tabla lo indica donde lo sé (menú, HUD, pausa). No comparé línea a línea contra el código original de EON.
- **Propuestas de ChatGPT:** leí (con ayuda de tres lecturas delegadas y comprobando por mi cuenta los hechos de código) los documentos de los PR #7–#17, #21–#24, #26 y #28. **Del #28 leí solo resumen y conclusiones**; no usé ninguna herramienta que recomienda. No verifiqué las fuentes bibliográficas que citan.
- **Qué pasa en el juego** se afirma solo por lectura del código; no se jugó nada nuevo para esta auditoría.
- Clasificación de cada ítem: **CONSERVAR / REDISEÑAR / DESCARTAR (propuesto)** — decide el PO.

## 1. Herencia: qué viene de dónde (con evidencia)
| Componente | Origen (primer commit) | Tamaño hoy | ¿Funciona? | Propuesta |
|---|---|---|---|---|
| Cinemática de inicio `cinematica_inicio.gd` + `transicion.gd` | EON Entrada 001-002 (7-dic) | 586 + 67 líneas | Probada por el PO en escritorio y teléfono; el INVENTARIO ya la marca «rehacer» | **REDISEÑAR en E008** (nueva historia); conservar solo lo técnico reutilizable (cámara, transición) tras revisar |
| Universo procedural `universo.gd`, `ciencia.gd`, `formas_planeta.gd`, `planeta_proc.gd`, `planeta_lab` | EON Entrada 001/008 | ~690 líneas | Sí, reproducible por semilla | **CONSERVAR el motor; REDISEÑAR la regla de atmósfera** (ver §3.1) |
| `entorno_origen()` (regla familia→hábitat) | EON | 15 líneas | Sí, pero mapea 1 hábitat por familia planetaria | **REDISEÑAR en E009** (candidatos + fallback; R-02) |
| Mundo de superficie (`mundo_jugable`, `jugador`, `terreno`) | EON Entrada 003 | 408 líneas | Prueba `jugable` en 0 fallos; **no es parte del flujo ORIGIN 001 hasta E009+** | **CONSERVAR sin tocar**; decidir su rol en E009 |
| Célula: `escena_celula`, `criatura`, `genoma`, `sdf_malla`, `decorado_micro` | EON Entradas 004-012 | ~960 líneas | Sí (pruebas en 0 fallos; PO la probó en móvil) | **CONSERVAR la criatura SDF; REDISEÑAR la jugabilidad** (ver §2) |
| `sim_celula.gd` (barras, pulso, evolución) | EON Entrada 012 (reconstruida) | 168 líneas | Sí | **REDISEÑAR** (es el bucle «recoger→llenar→evolucionar» que el PO critica) |
| Menú `menu.gd`, `carga`, `aviso`, `carga_lamina`, `tema_hud`, `pausa` | EON Entradas 004-012; **menú, HUD y pausa reescritos en E006/006A** | ~1000 líneas | Sí; probado en móvil | **CONSERVAR la estructura (pila, adaptación); la identidad visual y los textos son de redefinir** con 005E |
| 7 audios `.ogg` | EON Entradas 002-004 | — | **Nunca escuchados por Claude**; ahora atenuados | **REDISEÑAR**: los ambientes y efectos nuevos son síntesis propia; los `.ogg` de música quedan como provisionales hasta reemplazo |
| `partida`/`partidas` (guardado 3 ranuras), `registro`, `eventos`, `datos`, `etapas`, `escala` | **ORIGIN 001** (E002-E005) | ~730 líneas | Sí; 11+ suites | **CONSERVAR** (propio de ORIGIN) |
| `entrada*`, `calidad`, `vigilante`, `lab_rendimiento`, `pantallas`, `ajustes` | **ORIGIN** (E004/E006/006A) | — | Sí | **CONSERVAR** |
| `sonido`, `sintesis`, `sonidos.json` | **ORIGIN** (E007, nuevo) | ~980 líneas | Compila y pasa pruebas numéricas; **nadie lo ha oído** | **CONSERVAR el motor**; afinar el sonido con el PO |
| `habitats/partes/locomocion/escalas.json` | ORIGIN E002, contenido tomado de EON | 202 líneas | Sí | **REDISEÑAR contenido** con 005C/005D/005B |
| Textos narrativos en código (final «Hay vida», entorno_origen, consejos) | EON | dispersos | Sí | **REESCRIBIR en E008** |

**Conclusión honesta:** el PO tiene razón en lo esencial. La **infraestructura** (guardado, núcleo, plataforma, navegación, audio) es nueva y de ORIGIN. **Lo que el jugador ve y hace** (cinemática, mundo, célula, bucle de recoger y evolucionar, textos, música) es EON reutilizado casi tal cual, con retoques. Cada pieza es reutilizable, pero juntas no producen aún una identidad propia.

## 2. Estado de las propuestas de ChatGPT (aprobado / propuesto / implementado)
Ninguna propuesta de los PR está **implementada**. Los PR siguen en borrador y no se integran.
- **Aprobado por el PO (según los propios documentos y sus mensajes):** concepto de editor de criatura (I-019, ubicación pendiente); ADN parcialmente perdido al morir (sin regla); atmósfera anóxica como **referencia inicial**, no universal; fagocitosis y seudópodos permitidos **respetando la historia evolutiva**; catástrofes; mezclas carnívoro/herbívoro/omnívoro; mundos con física extraordinaria con reglas declaradas; trazabilidad en GitHub. Las respuestas del PO a R-01/R-02 solo constan **por paráfrasis de ChatGPT**; las del 15-dic (este informe §5) sí están citadas aquí.
- **Propuesto, sin decidir:** 005B (nutrición, costes multirrecurso, catástrofes, mundos [F]); 005C (mecánica por hábitat, 12 variables, eventos en 6 pasos); 005D (18 arquetipos, ecología por niveles); 005E (HUD en 3 niveles, accesibilidad, escala de catástrofes); 005F (semillas jerárquicas, contrato de versiones, presupuestos); R-02 (6 perfiles atmosféricos); R-01 ×2; dossier de experiencia (ideas A–F); #23 (visión: criaturas autónomas, resonancias, entrada 015); #24 (reproducción, filogenia); #17 y #28 (referencias y herramientas, **sin aprobar ni probar**).

## 3. Lo que choca con el juego actual (hechos comprobados en código)
1. **Atmósfera.** `universo.gd:214` devuelve `nitrogeno_oxigeno` para mundos templados, y la búsqueda del mundo inicial lo exige. Eso selecciona un mundo parecido a la Tierra moderna, contrario a la referencia anóxica (R-02, 005B, PR #7). **Acción:** E009 (ya previsto). No se toca antes.
2. **Un hábitat por familia.** `entorno_origen()` asigna 1:1 (oceánico→fumarola, helado→bajo hielo, rocoso+lunas→marea, rocoso sin lunas→poza, resto→gotas). R-02 y 005C piden candidatos + fallback. Además «luna→marea» es heurística [X].
3. **Gotas atmosféricas.** El texto en código dice «Variante ficticia»; ChatGPT usa 4 etiquetas distintas ([H]/[X]/[F]/[C]). **Hay que fijar una** (propongo [F] como hábitat jugable, [R] solo para microbios de nube).
4. **Linaje.** `grep` no halla ninguna estructura de linaje, padre o generación en el código ni en los datos. Hoy el final dice «Tu linaje seguirá evolucionando» sin que exista el concepto.
5. **Bucle actual** (recoger, llenar barras, panel de evolución) contradice 005B/R-01: «la evolución no es comprar partes». Es el punto central del rediseño.
6. **Etiquetas de certeza:** hay dos taxonomías ([R][H][X][F] frente a [E][P][D][H][I][C]); falta tabla de equivalencias.

## 4. Contradicciones entre documentos de ChatGPT (las que importan)
(La lista completa de lecturas está en el apéndice de la bitácora; aquí las de efecto práctico.)
1. **Orden de degradación visual:** plan cerrado (resolución primero) frente a 005F (resolución al final). → Medir antes; no fijar orden.
2. **¿Ya se decidió la fagocitosis?** 005B dice que el PO la permitió; las dos R-01 vuelven a preguntar (protocélula austera o estilizada). → Pregunta abierta real (§6-1).
3. **Cuándo se abre el editor** (umbral de ADN o tras dividirse; #7 vs #24) y **editor libre vs herencia por variantes** (#7/#17 vs #24). → §5-3.
4. **Tapetes microbianos/oxígeno** (idea A del dossier) frente a atmósfera anóxica y a «sin fotótrofo oxigénico al inicio» (005D). → idea A solo con fototrofía anoxigénica o posterior.
5. **Catástrofes:** 005E las extiende a escala galáctica/cosmológica y dice que 005D las registra; 005D solo llega a escala planetaria.
6. **«Genesis»:** PR #17 estudia un repositorio de terceros llamado Genesis; para el PO GENESIS es su proyecto anterior. No son lo mismo.
7. **RAM del PC viejo:** ~2 GB en RECURSOS_EXTERNOS frente a «cifras inconsistentes» en R-22. Algunas herramientas recomendadas piden 4 GB.
8. **Entrada 015** (#23) está fuera de las 14 entradas del plan y no define alcance.
9. **«3 adaptaciones»:** #7 pide quitarlas en E011; `CONTENIDO_CIENTIFICO` M-04 las conserva.

## 5. Decisiones del PO del 15-dic (registradas) y qué implican
1. **Auditoría + E008:** autorizada. E008 = transformación importante de la historia, **evaluar → decidir → construir**, y el **guion definitivo se presenta al PO antes de implementarlo**.
2. **Organismo sensorial simple y hija con necesidad de energía:** se estudia, **sin IA avanzada y sin adelantar ORIGIN 003**. Claude y ChatGPT evalúan si cabe en presupuesto y arquitectura; si amplía el alcance formal de ORIGIN 001, se **presenta antes de implementar**. (Ver §7.)
3. **Firma sonora por especie:** objetivo aceptado, **tras** aprobar muestras. Antes: arreglar mezcla (hecho en mezcla v2, sin oír).
4. **Virus y parásitos:** investigación y diseño registrados ahora; **primeras interacciones ecológicas para ORIGIN 003**; ruta de virus jugable a estudiar como experiencia aparte; distribuir entre ORIGIN 003 y posteriores con justificación. Sin «opción de menú que dé partes mágicamente».
5. **IDs de linaje:** **desde ORIGIN 001 (E010/E011)**; árbol completo desde ORIGIN 003. Mínimo: linaje, relación con el progenitor, rasgos heredados, variaciones, hitos de reproducción y supervivencia. Distinguir **id de linaje ≠ id de especie**. Reproducible por semilla y coherente al guardar/cargar.
6. **Procedimiento permanente:** Claude y ChatGPT revisan los archivos y cambios de GitHub, cada uno desde su función (Claude: coherencia técnica e implementación; ChatGPT: ciencia, documentación, evolución, diseño, experiencia); comparten hallazgos y los registran. Las investigaciones **son material de trabajo**, no decoración: no se ignoran; se pueden discutir si hay contradicción, error o problema de rendimiento. Los PR abiertos se leen y se distingue **propuesta / aprobado / implementado**.
7. **Validaciones pendientes:** el audio (oído del PO) y la prueba en el Moto g54 **no se marcan completadas**.
8. **Principio:** mecánica pequeña que mejore el juego > diez sistemas; las ideas futuras (filogenia, autónomos, parasitismo, ecosistemas, civilizaciones) no deben ser estorbadas por los sistemas actuales.

## 6. Preguntas abiertas reales para el PO (las que aún no están respondidas)
1. **Protocélula:** ¿«prebiótica estricta» o «célula temprana estilizada» con mecanismos modernos? (R-01 ×2; condiciona qué se muestra: fagocitosis, cilios).
2. **Editor:** ¿abstracción creativa o simulación estricta de variación/selección? ¿La descendencia varía automáticamente y se elige entre hijas, o se interviene cada generación? ¿Se abre al llegar al umbral de ADN o tras dividirse?
3. **Muerte:** ¿definitiva sin descendencia, o siempre una opción limitada de reiniciar el linaje? ¿Regla de pérdida de ADN?
4. **Gotas atmosféricas:** ¿concesión de jugabilidad [F] o se sustituyen?
5. **Nutrición:** ¿nombres científicos desde el inicio o etiquetas simples + ficha?
6. **Licencias:** si se quiere estudiar código GPL (Thrive), ¿qué licencia tendrá el juego? (solo estudio por ahora).

## 7. Propuesta técnica concreta y acotada para ORIGIN 001 (para decisión; nada implementado)
Con la base de datos de linaje que el PO pidió, sin simulación nueva:
**A. IDs de linaje (E010/E011), esquema mínimo.** Estructura `linaje = {linaje_id, especie_id, padre_id, generacion, rasgos_heredados[], variaciones[], hitos[]}`.
- `linaje_id` y `especie_id` son distintos (un linaje puede ramificar en especies).
- Ids **derivados de la semilla del mundo + contador de nacimientos**, no del azar global: reproducible.
- Se guardan en `Partida` (versión del guardado sube; la migración existente de E005 ya admite subir versión). Se prueba guardar/cargar y que la semilla reproduce los mismos ids.
- Coste: pequeño. **Riesgo:** toca el guardado (E005) → requiere prueba de migración; el PO ya fijó que esto va en E010/E011.
**B. Hija con necesidad de energía (E011).** Ya está previsto en E011 («hija con comportamiento simple»); propongo: energía propia, deriva con quimiotaxis simple al recurso, no seguir siempre al jugador. Cabe en el presupuesto del hardware actual (pocas entidades); medir en el Moto g54.
**C. Organismo sensorial simple (E010).** Un «microbio ambiental» sin IA: autómata de 2-3 estados (reposo / deriva / huida) que reacciona a pulsos. Interfaz `decidir(estado, entorno)` para crecer luego. **Ampliar el alcance formal de ORIGIN 001: sí, ligeramente. Presento esta propuesta antes de implementarla**, como pidió el PO.
**D. Bucle y panel de evolución:** no se tocan hasta E012; solo se evita en E010 cualquier texto que diga «come X → obtiene la parte Y».
**E. Audio:** firma sonora = parámetro `firma` por linaje (semilla → altura/ritmo/timbre); se hace **solo tras aprobar las muestras**.

## 8. Qué se hace ahora, en orden (sin parar ni rehacer lo avanzado)
1. **Ya:** mezcla de audio v2 en la rama E007 (sin oír; pendiente del PO).
2. **E008 (Narrativa):** primero **evaluación de contenido heredado** (§1) → propuesta de historia/guion v1 para el PO → solo con su visto bueno, implementación. No se implementa nada narrativo antes.
3. **E009:** escalas + atmósfera anóxica y candidatos de hábitat (R-02) — con las 6 preguntas de §6 resueltas lo que afecte.
4. **E010–E011:** hábitat con decisión distintiva, ids de linaje, hija con energía, y (si el PO aprueba §7-C) microbio sensorial.
5. **E012:** editor, con las respuestas de §6-2/6-3.

## 9. Procedimiento de revisión cruzada (propuesto para formalizar)
1. Al abrirse o cambiar un PR, quien no lo escribió lo revisa en 1 sesión y registra en `COORDINACION.md`: PR, commit, qué leyó, hallazgos, y si es **propuesta / aprobado / implementado**.
2. **Claude revisa:** coherencia con el código, rendimiento, riesgos de guardado/arquitectura, pruebas. **ChatGPT revisa:** ciencia, documentación, evolución, diseño, experiencia.
3. Los desacuerdos se escriben como contradicción con evidencia y se **escalan al PO**, no se resuelven en silencio.
4. Ninguna propuesta se marca «probada» sin constancia de quién la ejecutó y dónde.
