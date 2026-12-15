# R-02 — Atmósferas primordiales y selección de mundos/hábitats

**Fecha de revisión:** 2026-12-14  
**Autor:** ChatGPT  
**Tarea:** R-02 (P1): atmósfera y química primordiales por tipo de planeta y hábitat; revisar el criterio de `Universo.buscar_mundo_inicial`.  
**Alcance:** revisión científica y de diseño; no se modificó código, datos ni escenas.

## 1. Estado, fuentes de partida y límites

R-02 figura en `docs/TAREAS.md` como P1 y como bloqueo para ORIGIN001-E009. El criterio de E009 en `docs/ORIGIN_001.md` pide un selector de mundos de inicio que alcance los cinco hábitats con atmósfera primordial y una consulta del terreno para elegir el sitio. Este informe se centra en la coherencia científica y en la lógica de selección que alimentaría ese flujo.

Documentos del proyecto consultados:
- `docs/ORIGIN_001.md`, especialmente el criterio de E009 y la cadena de datos del mundo.
- `docs/DISENO_Origen_Vida.md`, que asocia familia planetaria y lunas con cinco escenarios.
- `docs/DISENO_PROTOCELULA.md` §10, que define las cinco mecánicas y perfiles ambientales.
- `docs/HOJA_DE_RUTA.md`, que reserva la generación planetaria avanzada, acreción, clima y diversidad de mundos para ORIGIN 002.
- `juego/scripts/ciencia/universo.gd`, en particular `planeta()`, `atmosfera_de()`, `buscar_mundo_inicial()` y `entorno_origen()`.
- `juego/scripts/ciencia/ciencia.gd`, en particular `temperatura_equilibrio()` y `zona_habitable()`.
- `juego/datos/habitats.json`, que contiene los cinco perfiles actuales.

**Límites:** se revisó el estado de la rama documental `docs/memoria-y-coordinacion` disponible al iniciar esta tarea. No se inspeccionaron modificaciones locales no publicadas de Claude. No se cambió `juego/`, no se ejecutó Godot, no se hicieron pruebas headless ni mediciones en el Moto G54. Las propuestas de este informe no son código implementado ni una decisión aprobada por el PO.

## 2. Hallazgo principal: el generador actual confunde habitabilidad actual con atmósfera de origen

En `Universo.buscar_mundo_inicial()`, la búsqueda actual:
1. recorre sistemas desde el índice `desde` hasta `desde + intentos`;
2. exige estrella de secuencia principal con masa entre 0,6 y 1,3 masas solares;
3. acepta planetas rocosos u oceánicos, no irregulares, con gravedad entre 0,4 y 2,0 g;
4. exige que estén dentro de la zona habitable calculada;
5. exige temperatura de equilibrio entre 230 y 320 K;
6. exige que la atmósfera asignada sea exactamente `nitrogeno_oxigeno`.

El problema decisivo es el último punto: una atmósfera rica en oxígeno libre no es un requisito para la habitabilidad prebiótica. La Tierra primitiva era anóxica durante gran parte del intervalo relevante para el origen de la vida. El oxígeno atmosférico abundante apareció mucho después, asociado a la evolución de la fotosíntesis oxigénica y a la Gran Oxidación. Por tanto, exigir `nitrogeno_oxigeno` puede seleccionar un mundo parecido a la Tierra moderna y excluir precisamente los mundos que se quieren usar como escenarios de química prebiótica.

Además, `Universo.atmosfera_de()` asigna una etiqueta atmosférica usando principalmente masa, temperatura de equilibrio y una tirada aleatoria. No representa todavía la presión, la masa de volátiles, el estado redox del manto, el desgasificado volcánico, la pérdida atmosférica, la fotólisis ni la historia geológica. La etiqueta `nitrogeno_oxigeno` aparece como una posibilidad aleatoria en un intervalo térmico, no como resultado de una historia biogeoquímica.

**Conclusión:** el selector de origen no debe exigir oxígeno molecular. La selección debe distinguir entre (a) temperatura de equilibrio orbital, (b) efecto invernadero y temperatura superficial, (c) retención/pérdida de atmósfera, (d) presencia y estado del agua, y (e) química local del hábitat. Estos son conceptos relacionados, pero no intercambiables.

## 3. Qué puede decirse de la atmósfera terrestre primitiva

### 3.1 Marco general mejor respaldado

La atmósfera terrestre temprana no fue una mezcla fija durante todo el Hádico y Arcaico. La atmósfera primaria capturada durante la formación del planeta probablemente fue perdida o alterada; la atmósfera secundaria se formó por desgasificación del interior y aportes de materiales volátiles. La composición dependió del estado redox del manto, del vulcanismo, de impactos, del agua disponible, de la radiación solar y de la pérdida de gases al espacio.

Para el Hádico, una síntesis reciente de contexto geológico y químico describe una atmósfera anóxica dominada probablemente por N₂ y CO₂, con H₂O en vapor y cantidades variables de H₂, H₂S y SO₂. Los gases muy reducidos como CH₄, CO y NH₃ pudieron aparecer de manera transitoria o local por impactos, descargas eléctricas y otros procesos. La presión total y las proporciones exactas siguen teniendo incertidumbre considerable.

Para el Arcaico, Catling y Zahnle (2020) resumen límites derivados de proxies geológicos y modelos: O₂ superficial extremadamente bajo (<10⁻⁶ del nivel atmosférico actual), N₂ quizá parecido al actual o algo menor, y rangos amplios para CO₂ y CH₄. No se debe convertir un rango de modelo en una receta universal para todos los mundos.

### 3.2 Composición conceptual para el juego

Para un perfil de mundo rocoso prebiótico de referencia, una descripción prudente sería:

- **N₂:** gas de fondo probable y componente importante.
- **CO₂:** gas volcánico/invernadero importante, con abundancia variable.
- **H₂O (vapor):** depende de temperatura, presión y reservorio de agua.
- **H₂:** posible componente reducido y fuente de química redox; puede escapar con facilidad.
- **CO y CH₄:** pueden existir en cantidades dependientes del estado redox y de procesos locales; no deben asignarse como abundantes por defecto.
- **H₂S y SO₂:** posibles productos volcánicos, con efectos químicos y climáticos; su presencia y abundancia dependen del vulcanismo y la química del planeta.
- **NH₃:** posible especie relevante en escenarios particulares, pero su acumulación atmosférica sostenida no debe suponerse sin un mecanismo de producción/protección frente a fotólisis.
- **O₂ y O₃:** no deben ser gases dominantes por defecto en un mundo prebiótico análogo a la Tierra temprana.

Esto es un perfil de diseño con incertidumbres, no una composición universal ni un porcentaje fijo de gases. Conviene que el catálogo use rangos cualitativos o intervalos asociados a escenarios, no valores exactos que aparenten estar medidos para un planeta ficticio.

### 3.3 Escenarios alternativos que deben conservarse como hipótesis

La literatura no está cerrada en una única reconstrucción del Hádico. Un artículo publicado en marzo de 2026 propone, a partir de su interpretación del estado redox del manto y de modelos de desgasificación, una atmósfera mucho más reductora, rica en H₂, CH₄ y NH₃ y pobre en CO₂. Es una propuesta científica discutible y no sustituye por sí sola la síntesis más extendida N₂–CO₂; debe quedar como escenario alternativo [H], no como hecho.

**Recomendación de clasificación para Ecos del Cosmos:**
- [R]/[E]: la Tierra temprana carecía de oxígeno atmosférico abundante durante el periodo relevante; la atmósfera evolucionó y estuvo conectada con vulcanismo, océanos, superficie y escape.
- [P]: N₂ y CO₂ como componentes importantes de un escenario de referencia, con vapor de agua y otros gases variables.
- [H]/[D]: proporciones precisas, presión total, concentración de CH₄/H₂/NH₃ y escenarios fuertemente reductores.
- [X]: extrapolar cualquiera de esos escenarios a planetas ficticios de distinta masa, estrella, manto, agua y actividad geológica.
- [F]/[C]: cualquier color, sonido o efecto visual que represente moléculas o procesos no perceptibles directamente.

## 4. Temperatura de equilibrio no equivale a temperatura superficial

`Ciencia.temperatura_equilibrio()` calcula una aproximación radiativa sin efecto invernadero. Es útil como primer filtro orbital, pero no determina por sí sola si el agua está líquida en superficie o si existe un océano subsuperficial.

La temperatura superficial depende, entre otros factores, de:
- presión atmosférica y composición;
- efecto invernadero (CO₂, H₂O, CH₄ y posibles interacciones);
- albedo de nubes, hielo, océanos y superficie;
- circulación atmosférica y oceánica;
- rotación, inclinación y distribución de continentes/océanos;
- historia del planeta y estado del ciclo geológico del carbono.

El caso de Marte temprano ilustra el problema: existen evidencias geológicas de agua superficial antigua, pero el clima medio y los mecanismos de calentamiento siguen en discusión. Una atmósfera más densa rica en CO₂, H₂ y compuestos de azufre ha sido estudiada, aunque no resuelve todos los problemas climáticos. No basta con comparar la temperatura de equilibrio con un umbral fijo.

Venus también demuestra que la historia importa: la evolución de su océano potencial, atmósfera secundaria, pérdida de agua y estado térmico inicial son cuestiones abiertas, con escenarios distintos. No se debe asumir que todos los planetas dentro de una zona habitable tienen océanos, ni que todos los planetas fuera de ella carecen de cualquier agua líquida local.

**Recomendación inmediata para E009:** conservar la temperatura de equilibrio como dato de iluminación/energía orbital y como filtro preliminar, pero no llamarla temperatura superficial ni usarla sola para declarar un planeta habitable. La validación más realista del clima global y de los océanos queda para ORIGIN 002, según la hoja de ruta.

## 5. Retención atmosférica y tipo de planeta

La existencia de una atmósfera no se decide solo por la temperatura. Importan la masa y gravedad, la velocidad de escape, la temperatura de la exosfera, la composición molecular, la radiación UV/XUV y el viento estelar, el estado del campo magnético/dinamo, los impactos, el vulcanismo y el inventario inicial de volátiles. La velocidad de escape ya se calcula en `Ciencia.velocidad_escape_kms()`, pero el generador no la utiliza todavía para decidir de forma física la composición y pérdida atmosférica.

Orientación cualitativa:
- **Cuerpos menores:** pueden tener exosferas muy tenues o atmósferas transitorias; no asumir una atmósfera densa y estable.
- **Rocosos pequeños:** la retención a largo plazo de gases ligeros puede ser difícil, pero el resultado depende también de temperatura, actividad, reposición volcánica y radiación.
- **Rocosos de masa intermedia:** pueden retener atmósferas secundarias; composición y presión siguen dependiendo de historia e inventario.
- **Mundos oceánicos:** no son una composición atmosférica. Pueden tener océanos extensos y atmósferas variadas; alta presión en el fondo y hielo de alta presión son posibilidades en mundos suficientemente profundos.
- **Mundos helados:** pueden tener atmósferas delgadas, hielos superficiales y, en ciertos casos, océanos internos sostenidos por calor interno, radiogénico o mareal.
- **Gigantes gaseosos/helados:** no son escenarios de superficie rocosa para la etapa celular; sus lunas sí podrían ser destinos potenciales, pero eso exige un modelo de satélites que la versión actual aún no desarrolla.

No hay que convertir estas orientaciones en límites duros universales. Para el prototipo es mejor etiquetar los casos como plausibles, inciertos o no seleccionables para el inicio, y dejar los modelos cuantitativos para ORIGIN 002.

## 6. Los cinco hábitats: condiciones, química y correcciones

Los cinco perfiles actuales de `DISENO_PROTOCELULA.md` se pueden conservar como variedad jugable, pero conviene diferenciar qué está respaldado como entorno geológico, qué es una hipótesis de abiogénesis y qué es una extrapolación ficticia.

### 6.1 Fumarola hidrotermal submarina

**Entorno:** agua oceánica, roca caliente y circulación hidrotermal. La serpentinización de rocas ultramáficas puede producir H₂ y fluidos alcalinos; la mezcla con agua marina genera gradientes químicos, térmicos y de composición, además de precipitados minerales porosos.

**Química/jugabilidad:** gradientes de H₂/CO₂ y potencial redox; minerales de Fe/Ni y sulfuros según el tipo de sistema; temperaturas y pH muy diferentes entre el fluido de salida y el agua circundante. Un anillo de energía alrededor de la fuente es una abstracción jugable razonable si representa el equilibrio entre disponibilidad de reductores y estrés térmico/químico.

**Matiz:** no todas las fumarolas son alcalinas ni templadas. Los fumadores negros pueden ser muy calientes y ácidos; las fuentes alcalinas asociadas a serpentinización son más templadas y alcalinas. No mezclar ambos perfiles como si fueran iguales.

**Controversia reciente:** una revisión de 2026 cuestiona que los fuertes gradientes de protones propuestos para sistemas tipo Lost City existieran de la misma forma a temperaturas hidrotermales relevantes en el fondo oceánico Hádico. Señala diferencias geológicas, menor disponibilidad de sulfuro y problemas cinéticos para generar hidrocarburos complejos. Esto no elimina el interés de los ambientes hidrotermales como escenarios, pero obliga a no presentar el mecanismo de gradiente de pH como hecho demostrado.

**Estado:** entorno real [R]; fuente de vida [H]; mecanismo concreto de energía prebiótica [H/D].

### 6.2 Poza termal volcánica / fuente termal terrestre

**Entorno:** agua calentada por actividad geotérmica que interactúa con roca, minerales, gases y atmósfera. Puede haber piscinas, bordes, canales y zonas de mezcla con gradientes de temperatura y pH.

**Química/jugabilidad:** ciclos de evaporación y rehidratación; concentración de solutos; interacción con arcillas y minerales; disponibilidad variable de fosfatos, boratos y otros compuestos; radiación solar/UV en superficie. Los ciclos húmedo-seco pueden favorecer reacciones de condensación y polimerización en ciertos escenarios experimentales.

**Matiz:** las fuentes termales no tienen una química única. pH, temperatura, salinidad y minerales dependen de la geología y del agua de alimentación. El jugador no debe recibir siempre los mismos recursos ni el mismo pH en todas las pozas.

**Estado:** fuentes termales y sus gradientes [R]; participación en abiogénesis [H]; microambiente favorable según condiciones [P/H].

### 6.3 Océano bajo el hielo

**Entorno:** agua líquida aislada de la superficie por una corteza de hielo, sostenida potencialmente por calor interno, calentamiento mareal o gradientes geotérmicos. Puede existir intercambio limitado con roca y fuentes hidrotermales del fondo.

**Química/jugabilidad:** baja iluminación superficial o ausencia de luz; temperaturas bajas, pero agua líquida bajo presión; solutos concentrados en salmueras y canales eutécticos; reacciones y difusión más lentas; posibles fuentes químicas desde el fondo. El perfil de metabolismo lento y conservación de energía es una buena abstracción de diseño.

**Matiz:** la existencia de océanos internos es plausible para ciertos mundos helados, pero no se deduce simplemente de que el planeta sea frío. Hace falta un balance térmico y una fuente de energía interna/mareal. Tampoco debe suponerse que siempre existe una grieta caliente accesible.

**Estado:** océanos subsuperficiales en ciertos cuerpos helados [R/P]; hábitat para vida y origen de vida [H]; parámetros concretos de un planeta ficticio [X].

### 6.4 Poza de marea / charca intermareal

**Entorno:** charcas poco profundas que quedan aisladas o conectadas con el mar durante las mareas. En la Tierra Hádica, la Luna estaba más cerca y la rotación terrestre era más rápida; algunos modelos y reconstrucciones apuntan a mareas y ciclos día-noche más frecuentes, capaces de favorecer ciclos húmedo-seco en masas emergidas.

**Química/jugabilidad:** cambios de volumen, salinidad, concentración de reactivos, temperatura y exposición a UV; evaporación y rehidratación; aporte de minerales y compuestos desde el entorno costero. La mecánica de mareas y día/noche integra varias variables del organismo y encaja con el diseño actual.

**Matiz:** tener una luna no basta para garantizar pozas de marea. La amplitud depende de masa lunar, distancia orbital, geometría, rotación, océanos, continentes y resonancias. Otros cuerpos y la estrella también pueden generar mareas. Para E009 puede usarse la presencia de luna como pista simplificada, pero debe etiquetarse como heurística de prototipo, no como regla científica universal.

**Estado:** charcas intermareales y ciclos húmedo-seco [R]; relevancia prebiótica [H/P]; relación uno-a-uno «luna = poza de marea» [X/simplificación].

### 6.5 Gotas atmosféricas en tormentas

**Entorno:** gotas líquidas suspendidas en nubes o aerosoles de una atmósfera húmeda y convectiva. Las gotas pueden concentrar solutos, estar expuestas a radiación y experimentar ciclos de condensación/evaporación; las descargas eléctricas pueden aportar energía a reacciones químicas.

**Química/jugabilidad:** gotas pequeñas con química variable, concentración por evaporación, fotólisis, radicales y descargas eléctricas; recursos que llegan en ráfagas y microambientes muy transitorios.

**Matiz esencial:** el concepto de aerosoles como reactores químicos prebióticos se ha propuesto en la literatura, pero no demuestra que la vida terrestre surgiera en gotas atmosféricas. La versión del diseño que lo presenta como «mundo sin agua líquida estable» debe corregirse: las gotas son precisamente agua líquida transitoria, aunque el planeta no mantenga océanos o cuerpos de agua superficiales. El entorno debe identificarse como hipótesis/extrapolación jugable, no como escenario terrestre confirmado.

**Estado:** aerosoles y gotas como microreactores químicos propuestos [H]; rayos como fuente de energía química en ciertas mezclas [R/P]; origen de vida en gotas [H/X]; su uso como quinto hábitat seleccionable en Ecos del Cosmos [C/X].

## 7. Relación entre familia planetaria y hábitat

La asignación actual en `Universo.entorno_origen()` es:
- oceánico → fumarola hidrotermal;
- helado → océano bajo hielo;
- rocoso con lunas → poza de marea;
- rocoso sin lunas → poza termal;
- cualquier otro → gotas atmosféricas.

Es una regla clara para el prototipo, pero demasiado rígida como ley planetaria. La familia planetaria por sí sola no demuestra que exista el recurso o microambiente necesario.

**Propuesta de mejora gradual, sin implementar todavía:**

| Requisito físico/geológico | Hábitat candidato | Condición que debería comprobarse |
|---|---|---|
| Océano líquido + actividad geológica + interacción agua/roca | Fumarola hidrotermal | Agua líquida, fondo rocoso, calor interno y circulación |
| Agua superficial + geotermia + minerales | Poza termal | Agua, superficie emergida y fuente geotérmica |
| Océano + costa + mareas + ciclos de exposición | Poza de marea | Agua líquida superficial, litoral y amplitud de marea suficiente |
| Capa de hielo + océano interno + calor | Océano bajo el hielo | Hielo, agua interna y energía térmica/mareal |
| Atmósfera con nubes/gotas + química/reactividad + energía | Gotas atmosféricas | Gotas líquidas transitorias y atmósfera adecuada; escenario [H/X] |

Un planeta puede tener más de un hábitat candidato. El sistema de inicio puede elegir uno mediante semilla entre los candidatos válidos, en vez de asignar uno de forma exclusiva a toda la familia. Así, dos planetas rocosos no tienen por qué compartir el mismo origen, y un mundo oceánico puede tener varias zonas hidrotermales distintas.

Para evitar que el generador deje partidas sin hábitat, se recomienda un **fallback explícito**: si no se encuentra el candidato preferido, elegir otro candidato compatible y registrar el motivo. No forzar la creación de una atmósfera oxigenada o de un océano inexistente solo para garantizar el inicio.

## 8. Propuesta de arquitectura de datos para la futura selección

No es una especificación aprobada ni una petición de modificar ahora el código. Es una separación conceptual que puede servir a la implementación futura.

### 8.1 Separar propiedades globales y locales

**Propiedades del planeta:**
- familia y masa/radio/gravedad;
- estrella, luminosidad, edad aproximada y actividad;
- distancia orbital, rotación y albedo;
- temperatura de equilibrio (estimación radiativa);
- presión atmosférica superficial (si se modela);
- composición atmosférica y estado redox como perfiles/rangos;
- inventario de agua y distribución (superficie/subsuelo/hielo);
- actividad geológica y fuente de calor;
- retención/pérdida atmosférica (perfil cualitativo en 001; modelo en 002).

**Propiedades del sitio/hábitat:**
- medio (agua, salmuera, película, gota, hielo/agua);
- temperatura local, pH, salinidad y presión;
- gradientes térmicos, químicos y redox;
- radiación/UV y protección ambiental;
- corrientes, ciclos de inundación/secado o congelación;
- disponibilidad de moléculas y minerales;
- fuente de energía y variación temporal.

La atmósfera del planeta no debe confundirse con la química del agua o del fluido hidrotermal del hábitat. Por ejemplo, una fumarola puede contener H₂ disuelto aunque la atmósfera global no sea rica en H₂.

### 8.2 Perfil atmosférico inicial recomendado

Para ORIGIN 001 se puede empezar con perfiles cualitativos, sin simular química atmosférica completa:

1. `primordial_n2_co2_anoxica`: referencia anóxica; N₂ y CO₂ dominantes en términos generales, H₂O variable, H₂/CO/CH₄/H₂S/SO₂ como componentes menores o locales según escenario.
2. `primordial_reductora`: alternativa [H]; mayor importancia de H₂/CH₄/NH₃ y menor CO₂, con incertidumbre explícita.
3. `secundaria_volcanica`: atmósfera generada por desgasificación, con CO₂/H₂O/N₂ y compuestos de azufre variables; no equivale necesariamente a la referencia terrestre.
4. `delgada_perdida`: atmósfera tenue o exosfera; puede no sostener agua superficial, pero aún podría permitir microambientes subsuperficiales.
5. `densa_invernadero`: atmósfera de alta presión/efecto invernadero; requiere comprobar temperatura superficial y no debe seleccionarse solo por temperatura de equilibrio.
6. `oxigenada_tardia`: perfil con O₂, reservado a etapas planetarias posteriores a una evolución biológica apropiada o a escenarios no prebióticos; no usar como requisito para la protocélula.

Estos nombres son etiquetas de diseño sugeridas. La composición exacta debe quedar en catálogos de datos, no codificada como una lista aleatoria sin relación causal.

### 8.3 Determinismo y semillas

Mantener la regla del proyecto: una misma semilla y versión del generador deben producir los mismos datos. La selección de atmósfera, inventario de agua, geología y hábitat debería usar subsemillas derivadas del planeta y del sitio, para que añadir un nuevo campo no cambie arbitrariamente todas las decisiones posteriores. Registrar versión de reglas del generador cuando el proyecto evolucione.

## 9. Recomendaciones priorizadas para E009 y ORIGIN 002

### Para E009 (sin convertirlo en una simulación planetaria completa)
1. Retirar `nitrogeno_oxigeno` como requisito para encontrar un mundo de origen.
2. Introducir una distinción clara entre atmósfera primordial anóxica y atmósfera oxigenada tardía.
3. Hacer que la selección alcance los cinco hábitats sin afirmar que cada familia planetaria tiene un único hábitat obligatorio.
4. Usar temperatura de equilibrio como aproximación orbital, no como temperatura superficial exacta.
5. Mantener el sistema reproducible por semilla.
6. Si se simplifica la relación luna/mareas, documentarla como heurística de prototipo.
7. Tratar las gotas atmosféricas como hábitat hipotético/ficticio, no como origen de vida demostrado.

### Reservar para ORIGIN 002
- inventario de volátiles por acreción y desgasificación;
- presión y composición atmosférica cuantitativa;
- escape atmosférico según gravedad, temperatura y actividad estelar;
- efecto invernadero y clima superficial;
- evolución del agua entre océanos, hielo, manto y escape;
- geología, vulcanismo, serpentinización y fuentes de calor;
- topografía, costas, mareas y distribución de hábitats;
- generación de varios microhábitats dentro de un mismo planeta.

La hoja de ruta ya asigna a ORIGIN 002 la formación del planeta, atmósfera, océanos, tamaños, gravedades y generación de hábitats desde condiciones planetarias reales. No conviene adelantar toda esa simulación a E009.

## 10. Riesgos y preguntas que requieren decisión del PO

1. ¿El PO quiere que los cinco hábitats sean alcanzables en cualquier partida mediante semillas, o que cada semilla produzca un planeta científicamente coherente aunque algunos hábitats sean menos frecuentes? El criterio de E009 actualmente pide que el selector alcance los cinco; esto puede lograrse a través de muchas semillas sin forzar los cinco en cada planeta.
2. ¿Las gotas atmosféricas se mantienen como concesión de ciencia ficción [C/X] dentro de ORIGIN 001, o se desea reemplazarlas por otro microambiente superficial/subsuperficial mejor respaldado?
3. ¿Se acepta que la relación «rocoso con lunas → poza de marea» sea solo una heurística hasta ORIGIN 002?
4. ¿El generador de E009 debe usar un único perfil primordial anóxico de referencia con variación moderada, o permitir desde ya escenarios alternativos reductores claramente etiquetados?

No es necesario responder ahora para que Claude continúe con el resto de E009; las decisiones que afecten la selección definitiva de escenarios deben quedar registradas antes de cerrar el diseño.

## 11. Fuentes consultadas

1. Rodriguez, L. E. et al. (2024), “Chapter 4: A Geological and Chemical Context for the Origins of Life on Early Earth”, *Astrobiology*, DOI: https://doi.org/10.1089/ast.2021.0139. Revisión de geología, océanos, atmósfera, química prebiótica y ambientes propuestos. Consultada el 2026-12-14.
2. Catling, D. C. & Zahnle, K. J. (2020), “The Archean atmosphere”, *Science Advances* 6(9), eaax1420. DOI: https://doi.org/10.1126/sciadv.aax1420. Revisión de proxies y modelos de la atmósfera arcaica. Consultada el 2026-12-14.
3. Vulpius, S. et al. (2026), “Formation and redox evolution of Earth’s early atmosphere and hydrosphere”, *Nature Reviews Earth & Environment* 7, 412–426. DOI: https://doi.org/10.1038/s43017-026-00803-0. Revisión reciente de formación y evolución redox; la página completa no fue accesible durante la consulta, por lo que se utilizó únicamente su resumen indexado. Consultada el 2026-12-14.
4. Ohmoto, H. & Ferry, J. G. (2026), “The hydrogen, methane and ammonia biosphere on early Earth”, *Scientific Reports* 16, 14017. DOI: https://doi.org/10.1038/s41598-026-43917-7. Propuesta alternativa de atmósfera muy reductora; debe tratarse como interpretación en discusión. Consultada el 2026-12-14.
5. Wordsworth, R. D. (2016), “The Climate of Early Mars”, *Annual Review of Earth and Planetary Sciences* 44, 381–408. DOI: https://doi.org/10.1146/annurev-earth-060115-012355. Revisión del clima marciano temprano y de las incertidumbres sobre calentamiento. Consultada el 2026-12-14.
6. NASA Science (2024-10-07), “New Insights into How Mars Became Uninhabitable”. https://science.nasa.gov/solar-system/planets/mars/nasa-new-insights-into-how-mars-became-uninhabitable/. Evidencias de agua superficial antigua y pérdida atmosférica. Consultada el 2026-12-14.
7. Salvador, A. et al. (2023), “Magma Ocean, Water, and the Early Atmosphere of Venus”, en *Venus Evolution Through Time*. https://doi.org/10.1007/s11214-023-00995-7. Formación de atmósferas secundarias por desgasificación del océano de magma e incertidumbres del inventario volátil. Consultada el 2026-12-14.
8. “Venus Evolution Through Time: Key Science Questions, Selected Mission Concepts and Future Investigations” (2023), *Space Science Reviews* 219, 56. https://doi.org/10.1007/s11214-023-00992-w. Contexto de evolución de atmósfera, agua y habitabilidad de Venus. Consultada el 2026-12-14.
9. Saha, A. et al. (2022), “A Physicochemical Consideration of Prebiotic Microenvironments for Self-Assembly and Prebiotic Chemistry”, *Life* 12(10), 1595. DOI: https://doi.org/10.3390/life12101595. Revisión de microambientes prebióticos, incluidos hielo, soluciones eutécticas y química local. Consultada el 2026-12-14.
10. Menor-Salván, C. & Marín-Yaseli, M. R. (2012), “Prebiotic chemistry in eutectic solutions at the water-ice matrix”, *Chemical Society Reviews* 41, 5404–5415. DOI: https://doi.org/10.1039/c2cs35060b. Concentración de solutos en fases eutécticas de hielo. Consultada el 2026-12-14.
11. Dobson, C. M. et al. (2000), “Atmospheric aerosols as prebiotic chemical reactors”, *PNAS* 97(22), 11864–11868. DOI: https://doi.org/10.1073/pnas.200366897. Propuesta de aerosoles como microreactores químicos prebióticos. Consultada el 2026-12-14.
12. Jackson, J. B. (2016), “Natural pH Gradients in Hydrothermal Alkali Vents Were Unlikely to Have Played a Role in the Origin of Life”, *Journal of Molecular Evolution* 83, 1–11. DOI: https://doi.org/10.1007/s00239-016-9756-6. Crítica a la interpretación de gradientes naturales de pH. Consultada el 2026-12-14.
13. Tutolo, B. M. (2026), “Rethinking the origin of life at seafloor hydrothermal vents”, *PNAS* 123(36), e2613108123. DOI: https://doi.org/10.1073/pnas.2613108123. Revisión crítica de las hipótesis de respiraderos alcalinos; publicada en línea el 2026-08-28 y en el número del 2026-09-08. Consultada el 2026-12-14.
14. “Fe2+ disproportionation within iron-rich alkaline vent analogues reveals proto-bioenergetic systems” (2025), *Nature Communications*. https://www.nature.com/articles/s41467-025-65716-w. Procesos geoquímicos en análogos de respiraderos alcalinos. Consultada el 2026-12-14.
15. “Osmotic energy conversion in serpentinite-hosted deep-sea hydrothermal vents” (2024), *Nature Communications* 15, 8193. https://doi.org/10.1038/s41467-024-52332-3. Gradientes iónicos en precipitados de respiraderos. Consultada el 2026-12-14.

## 12. Registro de consultas y accesibilidad

Consultas exactas realizadas:
- `early Earth atmosphere composition Archean anoxic CO2 nitrogen methane hydrogen scientific review primordial atmosphere`
- `NASA early Mars atmosphere climate ancient atmosphere carbon dioxide water evidence`
- `Venus atmosphere evolution early Venus water loss habitability scientific review`
- `hydrothermal vent origin of life pH redox gradients serpentinization review alkaline vents`
- `warm little ponds wet dry cycles prebiotic chemistry early Earth atmosphere review`
- `tidal pools prebiotic chemistry early Earth origin of life review`
- `atmospheric aerosols droplets prebiotic chemistry origin of life atmospheric chemistry early Earth`
- `ice eutectic phases prebiotic chemistry origin of life early Earth review`
- `prebiotic chemistry wet dry cycles hot springs ponds early Earth review polymerization amphiphiles`
- `origin of life tide pools intertidal wet dry cycles prebiotic chemistry review`
- `origin of life ice eutectic brines prebiotic chemistry review RNA freezing`
- `atmospheric aerosol droplets prebiotic chemistry origin of life early Earth`
- `alkaline hydrothermal vents serpentinization hydrogen carbon dioxide origin life review 2024 2025`
- `early Mars atmosphere CO2 nitrogen sulfur gases ancient atmosphere habitability review`

También se abrieron directamente los artículos de Rodriguez et al. (2024), NASA (2024), la revisión de Venus (2023), Tutolo (2026) y Saha et al. (2022), y se buscaron dentro del capítulo de Astrobiology los apartados sobre ciclos húmedo-seco, pozas de marea, hielo y respiraderos hidrotermales. La página completa de Nature Reviews Earth & Environment (Vulpius et al., 2026) no fue accesible; se usó solo el resumen de búsqueda. Las páginas de PubMed/DOI se emplearon para metadatos y resúmenes, no como sustituto de texto completo cuando este no estaba disponible.

## 13. Resultado y estado

- **Investigado:** atmósfera terrestre Hádica/Arcaica, diferencia entre temperatura de equilibrio y clima superficial, retención atmosférica, escenarios de Marte/Venus, cinco hábitats y su química.
- **Hallazgo de diseño prioritario:** retirar el requisito de atmósfera `nitrogeno_oxigeno` de la búsqueda del mundo de origen; un mundo prebiótico análogo a la Tierra temprana debe ser anóxico.
- **Propuesto:** separar atmósfera planetaria de química local del hábitat; usar perfiles primordiales cualitativos; seleccionar hábitats mediante condiciones y candidatos con fallback; conservar la determinación por semilla.
- **No aprobado:** valores exactos de gases/presión, distribución final de probabilidades, cambios a las reglas de selección, estatus final de gotas atmosféricas y relación luna-mareas.
- **No implementado:** no se modificó ningún archivo de `juego/` ni se editó `Universo`.
- **No probado:** no se ejecutó Godot, pruebas automáticas ni medición de rendimiento.
- **Siguiente paso:** revisión de Claude y decisión del PO sobre los puntos de §10 antes de cerrar el criterio científico de E009.
