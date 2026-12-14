# R-08 — Validación científica de los tres componentes fundamentales del universo

**Fecha de consulta y redacción:** 2026-12-14.  
**Responsable:** ChatGPT (investigación y documentación).  
**Tarea original:** R-08 — validar `CONTENIDO_CIENTIFICO.md` §1.  
**Alcance revisado:** CC-01 materia ordinaria/bariónica; CC-02 materia oscura; CC-03 energía oscura.  
**Estado:** revisión documental con fuentes; las modificaciones están presentadas en una rama propia y requieren revisión de Claude y del PO.  
**No realizado:** no se modificó código, no se ejecutó Godot ni se realizaron pruebas del juego.

---

## 1. Resultado ejecutivo

La sección original identificaba correctamente los tres grandes componentes del inventario cosmológico estándar y reconocía que la naturaleza de la materia oscura y la energía oscura sigue sin conocerse. Sin embargo, necesitaba cuatro matices:

1. **El ~5 % de materia ordinaria es una fracción de densidad/energía cósmica dentro de un modelo cosmológico, no una fracción del volumen ni de toda la materia visible.** La materia ordinaria no está formada solamente por estrellas y planetas; también incluye gas, plasma y materia difusa.
2. **La materia oscura no se observa directamente como una imagen.** Se infiere su distribución por efectos gravitatorios: dinámica, lentes gravitacionales, cúmulos, CMB y formación de estructura. La naturaleza de su componente microscópico sigue sin confirmarse.
3. **La materia oscura y la energía oscura no son dos versiones de una misma sustancia.** En el modelo estándar cumplen papeles cosmológicos distintos: la materia oscura gravita y contribuye a la formación de estructura; la energía oscura se usa para describir la aceleración de la expansión cósmica.
4. **Los resultados DESI DR2 de 2025–2026 no justifican anunciar que la energía oscura dinámica ya fue descubierta.** Algunas combinaciones de BAO y supernovas favorecen modelos dinámicos, con significación dependiente del conjunto de supernovas y de su calibración. La nueva medición de la selva Lyman-α publicada por DESI el 30-jul-2026 desplaza el resultado hacia la predicción de ΛCDM. El estado sigue siendo una cuestión abierta.

**Recomendación:** conservar los tres componentes, cambiar la descripción de sus porcentajes y efectos, y tratar el modelo plano base ΛCDM como referencia científica de juego, no como una verdad metafísica ni una lista de objetos que el jugador deba recolectar.

## 2. CC-01 — Materia ordinaria o bariónica

### 2.1 Qué puede afirmarse

- [E] La materia ordinaria está constituida principalmente por bariones (protones y neutrones) y los electrones asociados a la materia atómica. Forma estrellas, planetas, polvo, gas, plasma, organismos y objetos cotidianos.
- [E] Su presencia se detecta por interacción electromagnética y gravitatoria, aunque no toda la materia ordinaria brilla en luz visible.
- [E] Parte sustancial de la materia bariónica se encuentra en gas difuso e ionizado, incluido el medio intergaláctico; no está concentrada exclusivamente en estrellas, planetas o cuerpos sólidos.
- [P/modelo] En el ajuste plano base de seis parámetros ΛCDM de Planck 2018, la densidad bariónica es `Ω_b h² = 0.0224 ± 0.0001` y `H₀ ≈ 67.4 km/s/Mpc` (`h≈0.674`). De ahí se obtiene `Ω_b≈0.049`, cerca del 4.9 % de la densidad crítica actual.
- [P/modelo] El porcentaje depende del modelo cosmológico y de los datos que se combinan. Es una estimación del presupuesto cósmico presente, no una proporción espacial del universo.

### 2.2 Corrección necesaria

La afirmación «es lo único que el jugador toca; el resto se siente» es una simplificación de diseño, no un hecho científico. El jugador podría interactuar con gases, líquidos, plasmas, polvo y campos gravitatorios. Además, la materia oscura tiene influencia gravitatoria aunque no se recolecte ni sea perceptible como materia ordinaria, y la energía oscura afecta la dinámica de expansión a escalas cosmológicas.

No describir la materia ordinaria como «todo lo que emite luz»: un gas muy tenue o frío puede ser materia normal aunque sea difícil de detectar.

### 2.3 Traducción recomendada al juego

- El jugador interactúa físicamente con materia ordinaria a través de fuerzas electromagnéticas (contacto, presión, química, temperatura, luz, electricidad y magnetismo) y gravedad.
- Los entornos cósmicos pueden incluir gas y plasma poco luminosos, no solo estrellas, planetas y objetos sólidos.
- Las partículas visuales o materiales deben corresponder al estado físico que representa cada escena.
- Evitar enseñar al jugador que materia ordinaria equivale a materia brillante.

**Clasificación en la tabla:** hecho establecido [E] para su existencia y composición general; fracción ~4.9 % como valor de referencia del modelo [P/modelo].

## 3. CC-02 — Materia oscura

### 3.1 Qué puede afirmarse

- [E] Hay evidencias gravitatorias convergentes de una componente de masa no explicada por la materia ordinaria observada: dinámica de galaxias, movimiento de galaxias en cúmulos, lentes gravitacionales, distribución de masa en cúmulos en colisión y observaciones cosmológicas del CMB/crecimiento de estructura.
- [E] El Cúmulo Bala es una evidencia astrofísica importante: el gas bariónico caliente interactuó y se frenó durante la colisión de cúmulos, mientras que la mayor parte de la masa inferida mediante lente gravitacional aparece en regiones distintas del gas.
- [P/modelo] El modelo base ΛCDM representa la mayor parte de esta componente como materia oscura fría y no bariónica. En la referencia Planck 2018, `Ω_c h²≈0.120`; usando `h≈0.674`, se obtiene `Ω_c≈0.264–0.265`, aproximadamente 26.5 % del presupuesto de densidad actual.
- [I] No se ha identificado de forma confirmada la naturaleza microscópica de la materia oscura.
- [H] WIMPs, axiones y otros candidatos son hipótesis de partículas; no deben convertirse en «partículas ya descubiertas».
- [D] Existen propuestas alternativas que modifican la gravedad o amplían la física. Deben describirse como líneas de investigación y no como si todas tuvieran la misma capacidad explicativa que el marco cosmológico estándar.

### 3.2 Qué es y qué no es la lente gravitacional

La lente gravitacional es la deformación aparente de la luz de objetos de fondo al pasar por una distribución de masa. Midiendo esa deformación se infiere la distribución de masa que causa el efecto.

Por tanto:
- La imagen de una lente no es una fotografía de materia oscura.
- La materia oscura no emite, absorbe ni refleja luz de forma apreciable en el modelo estándar.
- Un mapa de lente puede representar la masa inferida y compararla con estrellas y gas observables.
- «Direct evidence» en divulgación puede referirse a evidencia astrofísica de la distribución de masa; no significa que un detector de laboratorio haya capturado una partícula candidata.

El Cúmulo Bala es útil para mostrar la diferencia entre gas bariónico observado en rayos X y masa inferida a través de lente gravitacional. No conviene ilustrarlo como un objeto azul que la cámara fotografió directamente: el color de los mapas es una codificación de datos.

### 3.3 Corrección necesaria

La idea anterior de representar «distorsión de la luz y del sonido» debe dividirse:

- La distorsión de la luz por gravedad es un fenómeno físico observado [E].
- El sonido no viaja por el vacío espacial. Convertir un mapa o una variación cosmológica en sonido puede ser una sonificación artística [C], pero no una señal acústica propagándose desde la materia oscura.

La materia oscura tampoco debe presentarse como una sustancia ya identificada con textura, color, molécula, partícula concreta o material recogible.


### 3.4 Novedades de detección directa consultadas en 2026

**LZ — 1-sep-2026 [I/H]:** el experimento LUX-ZEPLIN informó una interacción única difícil de explicar con los fondos conocidos y compatible con una posible señal de WIMP. La significación comunicada fue 2,6σ, inferior al umbral de 5σ que se utiliza habitualmente para declarar un descubrimiento. La colaboración indicó expresamente que no estaba afirmando haber visto materia oscura y que necesitaba más datos para comprobar si el indicio aumenta o desaparece. El evento no identifica la partícula ni demuestra que la materia oscura sea un WIMP.

**XENONnT — 30-jul-2026 [E]:** un análisis de búsqueda de materia oscura ligera no encontró un exceso significativo sobre el fondo esperado y publicó límites superiores más estrictos para varios canales y masas. Un resultado nulo restringe modelos; no demuestra que la materia oscura no exista.

**Conclusión actualizada:** al 14-dic-2026 no hay una detección confirmada de una partícula de materia oscura. Hay una anomalía individual interesante en LZ [I] y búsquedas con límites cada vez mejores, pero ninguna justifica cambiar el estado general de CC-02 a «partícula identificada» o «descubrimiento». La tabla y el juego deben conservar la diferencia entre evidencia gravitatoria fuerte [E], candidato hipotético [H] y pista experimental no confirmada [I].

### 3.5 Traducción recomendada al juego

- Mostrar halos y mapas de densidad como **inferencias** obtenidas por lentes, dinámica orbital o simulaciones.
- El jugador puede estudiar la distribución, estimar masa, observar cómo condiciona la estructura de una galaxia o comparar lentes gravitacionales.
- No ofrecerla como recurso minable o material de construcción salvo que una expansión de ficción [F] defina explícitamente un mecanismo nuevo.
- Las visualizaciones con color falso deben llevar una leyenda que indique qué dato representan.
- Las sonificaciones deben figurar como traducciones de datos [C], nunca como sonido real en el vacío.

**Clasificación en la tabla:** evidencia gravitatoria [E]; materia oscura fría no bariónica como componente del modelo [P/modelo]; naturaleza física [I]; partículas candidatas [H]; alternativas de gravedad [D].

## 4. CC-03 — Energía oscura

### 4.1 Qué puede afirmarse

- [E] La expansión acelerada del universo está respaldada por observaciones cosmológicas, inicialmente mediante supernovas de tipo Ia y posteriormente mediante conjuntos de datos independientes y combinaciones cosmológicas.
- [E/I] «Energía oscura» es el nombre dado al componente o explicación utilizada para describir esa aceleración. Su naturaleza física no está identificada.
- [P/modelo] En el modelo plano base ΛCDM, una constante cosmológica Λ ofrece la explicación más simple de la energía oscura. El ajuste Planck 2018 sitúa su densidad de referencia alrededor de `Ω_Λ≈0.685`, aproximadamente 68.5 % de la densidad crítica actual.
- [H/D] Campos dinámicos como quintessence, modelos con ecuación de estado variable y modificaciones de la relatividad general se estudian como alternativas o extensiones.
- No es correcto explicar la energía oscura como una presión mecánica o un viento conocido que empuja localmente planetas, estrellas y naves. La aceleración es un fenómeno de la expansión cosmológica a gran escala.

### 4.2 Estado de los resultados DESI a 14-dic-2026

Es importante fechar la información:

1. DESI publicó los resultados cosmológicos DR2 de sus primeros tres años en 2025 y varias publicaciones adicionales el 30-jul-2026.
2. Algunas combinaciones de medidas BAO de DESI DR2 con catálogos de supernovas de tipo Ia han favorecido modelos con energía oscura variable. La significación estadística depende del catálogo y su calibración; no es una detección universal que aparezca igual con todos los conjuntos.
3. La revisión publicada en *Physical Review D* el 26-may-2026 describe la preferencia por energía oscura dinámica como dependiente de los datos y particularmente sensible a residuos de calibración/selección en supernovas.
4. El 30-jul-2026, DESI publicó nuevas mediciones de la selva Lyman-α usando la forma completa de la función de correlación. La incertidumbre disminuyó y el valor central de esa medición se desplazó hacia ΛCDM. La colaboración señala que las medidas nuevas concuerdan con el modelo estándar y que las pistas actuales de evolución podrían debilitarse, aunque otros datos pueden requerir un modelo más complejo.

**Conclusión [D]:** a la fecha de consulta, la energía oscura dinámica es una posibilidad apoyada por algunas combinaciones de datos, pero sigue en discusión. No presentarla como descubrimiento confirmado ni eliminar la constante cosmológica como explicación base.

### 4.3 Corrección necesaria

La frase «la energía oscura nombra una observación, no una sustancia comprendida» va en la dirección correcta, pero conviene decirlo de forma más exacta: la observación clave es la expansión cósmica acelerada; «energía oscura» es la denominación de la componente o explicación física que se introduce en el modelo para describirla.

No afirmar que se conoce si se trata de energía del vacío, un campo dinámico o un fallo/modificación de la relatividad general en escalas cosmológicas.

La expansión cosmológica no significa que cada átomo, planeta, sistema estelar o galaxia se esté hinchando. Los sistemas ligados por fuerzas electromagnéticas o gravitatorias no siguen pasivamente el flujo de Hubble como galaxias muy distantes no ligadas.

### 4.4 Traducción recomendada al juego

- Representar la energía oscura principalmente en escalas cosmológicas: evolución del factor de escala, distancias entre estructuras no ligadas y relación distancia–corrimiento al rojo.
- No introducirla como combustible, fluido coleccionable ni daño local sobre el planeta.
- Si el juego muestra el destino futuro del universo, separar claramente la extrapolación de un modelo ΛCDM de otras posibilidades dinámicas.
- Las visualizaciones (curvas, color, sonificación, desplazamiento de fondos) son herramientas artísticas [C] basadas en datos cosmológicos, no una imagen literal de la energía oscura.

**Clasificación en la tabla:** aceleración [E]; constante cosmológica como modelo base [P/modelo]; naturaleza física desconocida [I]; energía oscura dinámica y teorías alternativas [D/H] según la hipótesis concreta.

## 5. Presupuesto cosmológico de referencia

Para mantener cifras coherentes, el informe usa el ajuste plano base de seis parámetros ΛCDM de Planck 2018 como referencia:

| Componente | Parámetro | Fracción aproximada actual | Estado |
|---|---|---:|---|
| Bariones | Ω_b | 4.9 % | Densidad derivada del ajuste Planck 2018 |
| Materia oscura fría | Ω_c | 26.4–26.5 % | Densidad derivada del ajuste Planck 2018 |
| Constante cosmológica | Ω_Λ | 68.5 % | Componente de energía oscura en el modelo base |
| Radiación y otros términos | Ω_r y componentes menores | Muy pequeña hoy para este resumen | Se omiten del gráfico de tres componentes |

Estas cifras suman aproximadamente 100 % por el presupuesto simplificado y el redondeo. No deben presentarse como proporciones exactas que sean independientes del modelo ni del momento cosmológico. La energía oscura no es «68.5 % del volumen del espacio».

## 6. Revisión de la tabla del proyecto

Cambios aplicados a `docs/CONTENIDO_CIENTIFICO.md` §1:

- **CC-01:** se conserva el ~5 %, pero se liga al modelo base de Planck y se aclara que la materia ordinaria incluye gas/plasma difuso y materia no brillante. Se elimina la frase de que es «lo único que el jugador toca».
- **CC-02:** se conserva la evidencia gravitatoria, se añade Cúmulo Bala y se separa la lente como método de inferencia de una imagen directa. Se cambia el uso de «sonido» por sonificación marcada [C].
- **CC-03:** se conserva la aceleración y ΛCDM, pero se agrega el estado de DESI DR2 hasta julio de 2026 y el carácter dependiente de datos de los indicios de energía oscura dinámica. Se evita describirla como empuje mecánico local.
- Se añadió una nota al inicio de `CONTENIDO_CIENTIFICO.md` que limita el alcance de la validación a CC-01–CC-03. Las demás secciones siguen preliminares.

No se cambia el alcance de ORIGIN 001 ni se crea una mecánica nueva.

## 7. Consultas realizadas

Fecha de consultas: 2026-12-14. Se registran las búsquedas que condujeron a las fuentes seleccionadas:

1. `DESI 2025 DR2 dark energy evolving evidence latest status 2026 December official collaboration results`
2. `Planck 2018 cosmological parameters baryon dark matter dark energy density fractions 4.9 26.4 68.6 official ESA`
3. `NASA dark matter evidence gravitational lensing galaxy rotation clusters nature unknown official explainer`
4. `NASA dark energy accelerated expansion cosmological constant unknown nature official explainer`
5. `ESA cosmology universe composition ordinary matter dark matter dark energy percentages latest`
6. `site:nasa.gov dark matter evidence galaxy rotation gravitational lensing cosmic microwave background nature unknown official`
7. `site:nasa.gov dark energy accelerating expansion universe cosmological constant unknown nature official`
8. `Planck collaboration 2018 universe composition ordinary matter 4.9% dark matter 26.4 dark energy 68.6 peer reviewed`
9. `DESI DR2 July 2026 Lyman alpha results standard model evolving dark energy official collaboration concludes shifts toward Lambda CDM`
10. `site:science.nasa.gov "What is dark matter" gravitational lensing galaxy rotation clusters nature unknown`
11. `site:esa.int dark matter gravitational lensing galaxy clusters universe composition baryonic matter dark matter`
12. `NASA dark matter evidence Bullet Cluster gravitational lensing cosmic microwave background explain`
13. `Planck 2018 cosmological parameters Omega baryon Omega cold dark matter Omega Lambda percentages 4.9 26.4 68.6 peer reviewed`
14. `NASA dark energy expansion does not affect gravitationally bound systems galaxies solar systems local bound objects cosmological expansion explanation`
15. `cosmic expansion gravitationally bound systems galaxies solar system do not expand dark energy source NASA astronomy`

16. `2026 direct detection dark matter particle discovery confirmed detection results WIMP axion no signal latest 2026`
17. `dark matter particle detection 2026 latest LZ XENONnT results no confirmed signal`

Las consultas 10–17 ayudaron a localizar páginas de NASA, material de cosmología y una revisión sobre órbitas ligadas en un universo en expansión. Se seleccionaron solo las fuentes relevantes que se listan a continuación.

## 8. Fuentes seleccionadas y qué respaldan

### Parámetros cosmológicos / Planck
1. **Planck Collaboration (Aghanim et al., 2020), “Planck 2018 results. VI. Cosmological parameters,” Astronomy & Astrophysics 641, A6.**  
   https://doi.org/10.1051/0004-6361/201833910  
   Respalda `Ω_b h²≈0.0224`, `Ω_c h²≈0.120`, `H₀≈67.4` y los parámetros derivados del modelo base ΛCDM.  
   Limitación: es un ajuste de referencia de Planck 2018 bajo un modelo cosmológico definido; no convierte las fracciones en constantes sin incertidumbre.

2. **NASA Jet Propulsion Laboratory, “Astronomy and Physics — Science”.**  
   https://www.jpl.nasa.gov/go/astronomy-and-physics/science/  
   Resume el inventario de referencia 4.9 % materia ordinaria, 26.5 % materia oscura y 68.5 % energía oscura, así como el papel gravitatorio de la materia oscura.  
   Limitación: material institucional de divulgación; los números deben citarse junto al modelo de referencia.

### Materia oscura

3. **U.S. Department of Energy, “LZ Sees Surprising Result in Search for Dark Matter”, 1-sep-2026.**  
   https://www.energy.gov/science/articles/lz-sees-surprising-result-search-dark-matter  
   Registra una interacción única, 2,6σ, aún por debajo del umbral de descubrimiento, y recoge la declaración de la colaboración de que no afirma haber visto materia oscura.  
   Limitación: comunicado institucional sobre una anomalía; no es un descubrimiento ni sustituye al artículo técnico completo.

4. **Nature News, “Is this the first glimpse of dark matter? Data point excites physicists”, 1-sep-2026.**  
   https://www.nature.com/articles/d41586-026-01985-9  
   Contexto editorial independiente sobre la anomalía de LZ y referencia al preprint del equipo.  
   Limitación: noticia científica, no el paper de resultados.

5. **XENON Collaboration, “Light Dark Matter Search with 7.8 Tonne-Year of Ionization-Only Data in XENONnT”, Physical Review Letters 137, 051003, 30-jul-2026.**  
   https://doi.org/10.1103/xvpn-w3q9  
   Respalda la ausencia de exceso significativo en esa búsqueda y los nuevos límites sobre algunos modelos de materia oscura ligera.  
   Limitación: restringe canales y rangos de masa específicos; no descarta toda forma de materia oscura.

6. **NASA Science, “Dark Matter”.**  
   https://science.nasa.gov/dark-matter/  
   Respalda evidencia por dinámica de galaxias, lentes gravitacionales, Cúmulo Bala y el estado no confirmado de candidatos como WIMPs y axiones.  
   Limitación: página educativa; para una teoría de partículas específica se necesitaría revisar literatura especializada.

7. **NASA/Hubble, “Hubble Dark Matter”.**  
   https://science.nasa.gov/mission/hubble/science/science-behind-the-discoveries/hubble-dark-matter/  
   Explica el mapa del Cúmulo Bala, la separación entre gas bariónico y masa inferida por lente y la naturaleza desconocida de la materia oscura.  
   Limitación: explicación de una evidencia astrofísica clave; no representa detección de una partícula en laboratorio.

### Energía oscura y estado de DESI
8. **NASA Science, “What is Dark Energy? Inside Our Accelerating, Expanding Universe”.**  
   https://science.nasa.gov/dark-energy/  
   Respalda la definición observacional de expansión acelerada y el hecho de que la naturaleza de la energía oscura no se conoce. Distingue energía del vacío/constante cosmológica, quintessence y alternativas de gravedad.  
   Limitación: página de divulgación; no incorpora por sí sola las últimas restricciones detalladas de DESI DR2.

9. **DESI Collaboration, “New DESI DR2 Lyman-alpha Results Shed Light on Dark Energy”, 30-jul-2026.**  
   https://www.desi.lbl.gov/2026/07/30/new-desi-dr2-lyman-alpha-results-shed-light-on-dark-energy/  
   Respalda que la nueva medición full-shape de la selva Lyman-α con DR2 tiene menor incertidumbre y desplaza el valor central hacia ΛCDM; la colaboración señala que estos datos concuerdan con el modelo estándar, aunque otros resultados podrían requerir más complejidad.  
   Limitación: comunicado/resumen de la colaboración; para análisis estadístico completo debe consultarse el paper asociado.

10. **DESI Data, “DESI DR2 Publications”.**  
   https://data.desi.lbl.gov/doc/papers/dr2/  
   Documenta las publicaciones cosmológicas DR2 y las fechas de publicación 19-mar-2025 y 30-jul-2026.  
   Limitación: índice de publicaciones, no una síntesis independiente de todos sus resultados.

11. **Slava G. Turyshev (2026), “Dark energy after DESI DR2: Observational status, reconstructions, and physical models,” Physical Review D 113, 103540, publicado 26-may-2026.**  
   https://doi.org/10.1103/dqxw-yp1j  
   Revisa DESI DR2, BAO, CMB y supernovas, y explica que la preferencia por modelos de energía oscura evolutiva depende del conjunto de datos y puede ser sensible a residuos de calibración/selección de supernovas.  
   Limitación: revisión académica y diagnóstico del campo, no un dato observacional único.

### Expansión y sistemas ligados
12. **Václav Vavryčuk (2023), “Gravitational orbits in the expanding Universe revisited,” Frontiers in Astronomy and Space Sciences 10.**  
   https://doi.org/10.3389/fspas.2023.1071743  
   Trata la relación entre expansión cosmológica y órbitas de sistemas ligados, útil para evitar representar la expansión como estiramiento de cada órbita local.  
   Limitación: artículo teórico sobre dinámica de órbitas y marcos cosmológicos; no se usa para alterar el modelo base ni para proponer una fuerza local.

## 9. Decisiones y recomendaciones de diseño

### Recomendaciones científicas
- Conservar las tres categorías como marco didáctico del presupuesto cósmico.
- Etiquetar las fracciones de Planck como valores del modelo base plano ΛCDM, no como porcentajes universales exactos.
- Presentar la materia oscura como masa inferida por gravedad y lente, con naturaleza de partícula no confirmada.
- Presentar la energía oscura como el problema/modelo asociado con la expansión acelerada, sin llamarla fuerza física conocida.
- Actualizar esta sección si futuras publicaciones colaborativas de DESI, Euclid, Roman, Rubin u otras misiones cambian la interpretación de la expansión cósmica.

### Recomendaciones para el juego
- No convertir materia oscura ni energía oscura en objetos coleccionables de forma automática.
- La lente gravitacional puede alimentar una mecánica de observación, mapa o navegación a gran escala.
- La sonificación de datos debe estar marcada como decisión artística [C].
- Los efectos de la energía oscura se representan en la evolución cosmológica, no como daño o empuje local en una célula, planeta o nave.
- Si una historia ficticia permite manipular cualquiera de estos componentes, declarar la mecánica como [F] y definir límites propios.

## 10. Estado y siguientes pasos

- **R-08:** revisión documental de §1 realizada para CC-01, CC-02 y CC-03.
- **Documento de origen actualizado:** `docs/CONTENIDO_CIENTIFICO.md` §1.
- **Implementación:** ninguna.
- **Pruebas:** ninguna; no aplica a esta tarea documental.
- **Pendiente:** revisión de Claude y del PO. No marcar la totalidad de `CONTENIDO_CIENTIFICO.md` como validada; las secciones 2–14 y tareas R-10 a R-14 requieren revisiones separadas.
- **Siguiente investigación candidata:** R-10 o R-11 según prioridad del PO, evitando solapar la revisión de E006.

