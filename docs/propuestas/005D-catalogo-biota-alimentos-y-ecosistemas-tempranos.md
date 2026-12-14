# ORIGIN 001 — Actualización complementaria 005D
## Catálogo de biota, alimentos, recursos y ecosistemas tempranos

**Estado:** propuesta documental para revisión del Product Owner (PO) y Claude.  
**Responsable:** ChatGPT.  
**Dependencias:** criterios científicos de 005B y atlas ambiental de 005C.  
**Alcance:** documentar el paso de química prebiótica y protocélulas a comunidades microbianas y ecosistemas tempranos.  
**Límite:** no implementa especies, simulaciones, escenas, catálogos JSON ni mecánicas en Godot.

---

## 1. Principios fundamentales

1. **Un organismo no es decoración:** debe tener necesidades, fuentes de energía y materia, tolerancias, reproducción, costes y relaciones con otros seres.
2. **El hábitat condiciona la biota:** los cinco escenarios de 005C ofrecen oportunidades y límites diferentes.
3. **La evolución es histórica:** una estructura aparece cuando el linaje dispone de organización, materiales, energía y pasos evolutivos compatibles.
4. **No hay una única ruta obligatoria:** la historia terrestre es referencia científica, no guion universal para todos los planetas.
5. **La ecología precede a la complejidad:** una biosfera puede ser diversa y funcional siendo microscópica.
6. **Los recursos tienen origen y regeneración:** proceden de geología, atmósfera, luz, química o biomasa.
7. **La adaptación tiene costes:** energía, materiales, tiempo, información heredable y compromisos fisiológicos.
8. **Las catástrofes alteran ecosistemas:** pueden modificar hábitats, recursos, refugios, reproducción, dispersión y composición de comunidades.
9. **Ciencia y ficción permanecen separadas:** [R], [H], [X] y [F] se usan en cada propuesta.
10. **La semilla cuenta una historia reproducible:** misma semilla y versión del generador deben producir la misma configuración ecológica inicial.

## 2. Etapas de complejidad: progresión posible, no escalera obligatoria

| Etapa | Contenido posible | Etiqueta orientativa | Precaución |
|---|---|---|---|
| A. Química prebiótica | Moléculas orgánicas abióticas, minerales, gradientes y ciclos húmedo-seco | [R]/[H] | No implica células vivas |
| B. Compartimentos/protocélulas | Vesículas, membranas simples, crecimiento y división hipotéticos | [H]/[X] | No son células modernas ni fósiles conocidos |
| C. Vida microbiana temprana | Células simples con metabolismos diversos | [R] para capacidades; [H] para orden de origen | No conocemos el primer metabolismo terrestre |
| D. Comunidades microbianas | Biopelículas, tapetes, competencia, cooperación y reciclaje | [R]/[X] | No todas son fotosintéticas |
| E. Diversificación metabólica | Nuevos metabolismos, pigmentos, tolerancias y cambios redox | [R]/[H]/[X] | La oxigenación no es inmediata ni uniforme |
| F. Eucariotas y multicelularidad | Compartimentos internos, citoesqueleto complejo y cooperación celular | [R] para existencia; [H] para detalles de origen | Una protocélula inicial no posee fagocitosis moderna |
| G. Organismos macroscópicos | Cuerpos blandos, tejidos, órganos y locomoción especializada | [R] en historia terrestre | Cronología dependiente del linaje |
| H. Ecosistemas complejos | Redes tróficas, depredación, simbiosis y biomas | [R]/[X] | La complejidad no es inevitable |

La progresión puede ramificarse, detenerse, sufrir retrocesos ecológicos o extinguirse. La evolución no garantiza complejidad creciente.

---

## 3. Química prebiótica, materia y recursos

### 3.1 Distinguir materia, nutriente, alimento y energía

- **Materia prima:** elemento o compuesto usado para construir estructuras o moléculas.
- **Nutriente:** sustancia necesaria para metabolismo o crecimiento.
- **Fuente de carbono:** material del que procede el carbono celular; puede ser inorgánico u orgánico.
- **Donador de electrones:** compuesto que entrega electrones en una reacción metabólica.
- **Aceptor de electrones:** compuesto que los recibe.
- **Fuente de energía:** luz o reacción química, entre otras posibilidades.
- **Alimento/ecología trófica:** material obtenido de otros organismos o de su biomasa; no es sinónimo de toda nutrición microbiana.

Un organismo puede usar luz como energía y CO₂ como carbono; otro puede obtener energía de reacciones químicas inorgánicas; otro puede consumir biomasa. No son la misma estrategia.

### 3.2 Elementos y materiales

**Elementos principales [R]:** carbono, hidrógeno, oxígeno, nitrógeno, fósforo y azufre (CHNOPS). Otros elementos e iones son necesarios en cantidades menores según enzimas y química del organismo.

**Elementos traza [R]:** hierro, níquel, molibdeno, manganeso, zinc, cobre, cobalto y otros, según las rutas bioquímicas. Su disponibilidad depende de pH, estado redox, minerales, solvente y composición planetaria.

**Recursos geológicos y ambientales posibles [R/X]:**
- Minerales y superficies catalíticas.
- H₂, CO₂, CO, sulfuro, sulfato, hierro reducido/oxidado, nitrato u otros compuestos, si la geología y la química permiten su presencia.
- Moléculas orgánicas pequeñas producidas abióticamente o por organismos.
- Agua líquida u otro solvente definido para mundos [X/F].
- Luz y gradientes térmicos o químicos.

No todos estos recursos tienen que coexistir. El generador debe comprobar compatibilidad de condiciones y reacciones.

### 3.3 Recursos como flujos, no como montones

Cada recurso debe describirse mediante: fuente u origen; concentración local; velocidad de reposición; mecanismo de consumo; subproductos; competidores; efecto sobre la química ambiental y variación temporal.

Ejemplo: una fumarola puede suministrar compuestos reducidos desde el interior. Al mezclarse con agua de composición distinta, aparece un gradiente aprovechable por organismos compatibles. El recurso no es infinito: depende del flujo, la mezcla y el agotamiento local.

## 4. Catálogo funcional de recursos y alimentos

Los nombres siguientes son categorías de diseño, no IDs de datos ya existentes.

| Categoría | Ejemplos o función | Quién podría aprovecharla | Restricción |
|---|---|---|---|
| Moléculas orgánicas disueltas | Compuestos carbonados pequeños | Heterótrofos compatibles | Origen abiótico o biológico; pueden agotarse |
| Agregados orgánicos | Partículas, polímeros o restos | Consumidores, degradadores o células con captura | Tamaño, solubilidad y enzimas limitan acceso |
| Carbono inorgánico | CO₂, bicarbonato u otras formas | Autótrofos con fijación compatible | Requiere energía y maquinaria |
| Hidrógeno molecular | H₂ | Algunos quimiolitótrofos | Depende de producción geológica y aceptores |
| Compuestos de azufre | Sulfuro, azufre elemental, sulfato | Metabolismos de azufre distintos | No son intercambiables |
| Hierro y metales | Iones y minerales | Enzimas, transporte o metabolismo redox | Solubilidad y toxicidad dependen del ambiente |
| Nutrientes nitrogenados | N₂, amonio, nitrito, nitrato | Organismos con rutas adecuadas | Fijar N₂ exige maquinaria y energía |
| Fosfato/fósforo | Componentes de ácidos nucleicos y membranas | Prácticamente toda vida conocida | Puede limitar el crecimiento |
| Luz | Energía fotónica | Fotótrofos con pigmentos compatibles | No es materia ni fuente de carbono |
| Biomasa viva | Células, colonias o partes | Depredadores, parásitos o consumidores | Riesgo, defensa, tamaño y digestión |
| Biomasa muerta | Restos celulares y compuestos liberados | Detritívoros/descomponedores | Depende de producción previa |
| Superficies minerales | Anclaje, concentración y posibles reacciones | Biopelículas y organismos adherentes | No son alimento por defecto |

### 4.1 Interfaz accesible

La interfaz puede usar nombres sencillos como «materia orgánica», «minerales», «energía química», «luz» o «biomasa». Un panel de detalle puede explicar fuente de carbono, energía y donadores/aceptores cuando sea relevante. La complejidad se muestra progresivamente sin obligar al jugador principiante a memorizar microbiología.

---

## 5. Estrategias metabólicas y ecológicas

### 5.1 Ejes metabólicos reales

- **Fotótrofo:** obtiene energía de la luz.
- **Quimiótrofo:** obtiene energía de reacciones químicas.
- **Litótrofo:** usa donadores de electrones inorgánicos.
- **Organótrofo:** usa donadores orgánicos.
- **Autótrofo:** fija carbono inorgánico.
- **Heterótrofo:** obtiene carbono de compuestos orgánicos.
- **Mixótrofo:** combina estrategias de nutrición o fuentes de carbono/energía según el organismo y contexto.

Estos términos describen ejes diferentes. Fototrofía no significa automáticamente autotrofía, y quimiotrofía no significa necesariamente heterotrofía.

### 5.2 Roles ecológicos

| Rol | Función |
|---|---|
| Productor primario | Incorpora carbono a biomasa usando energía disponible |
| Consumidor/depredador | Obtiene recursos de otros organismos |
| Parásito | Usa un hospedador y reduce su aptitud |
| Detritívoro/descomponedor | Degrada o aprovecha biomasa muerta y residuos |
| Simbionte | Interacción estrecha: mutualismo, comensalismo o parasitismo |
| Ingeniero del ecosistema | Modifica el ambiente y crea nuevos nichos |
| Formador de biopelícula/tapete | Coloniza superficies y crea estructura comunitaria |

Un mismo organismo puede ocupar más de un rol. La relación puede cambiar con los recursos y el estado ambiental.

### 5.3 Carnivoría, herbivoría, omnivoría y mezclas

Los rótulos intuitivos que quiere el PO pueden conservarse en la interfaz, con precisión contextual:

- **Carnívoro/depredador:** consume otros organismos.
- **Herbívoro/consumidor de productores:** consume organismos productores o biomasa fotosintética; para fases microbianas puede ser más claro decir «consume productores» o «consume biomasa».
- **Omnívoro:** utiliza más de una categoría de alimento orgánico.
- **Detritívoro/descomponedor:** aprovecha restos y productos de degradación.
- **Parásito:** obtiene recursos de un hospedador.
- **Mixótrofo:** combina fuentes metabólicas, que no siempre equivalen a comer distintos tipos de presa.

Las combinaciones no son automáticamente superiores. Una estrategia generalista puede ser flexible, pero exige maquinaria, regulación y energía; una especialista puede ser más eficiente en su nicho.

### 5.4 Costes de estrategias mixtas

Una estrategia combinada puede requerir más genes o información heredable; proteínas, enzimas, transportadores y estructuras adicionales; energía de síntesis y mantenimiento; elementos traza; tiempo de desarrollo y generaciones; espacio celular y control regulatorio; y sacrificio de rendimiento en una función especializada.

No convertir «ADN» en el único precio de evolución. La cantidad de ADN no es una medida universal y directa de complejidad o aptitud.

---

## 6. Catálogo de biota por etapa

Los perfiles siguientes son arquetipos funcionales para diseñar especies propias. No son reconstrucciones de organismos ancestrales concretos.

### 6.1 Química prebiótica y protocélulas

**A. Vesícula simple [H/X]**
- Compartimento delimitado por una membrana sencilla.
- Puede concentrar algunas sustancias y mantener reacciones internas.
- Diferencias de permeabilidad y estabilidad crean variantes.
- No se le atribuye automáticamente metabolismo autónomo moderno, genoma estable o reproducción celular completa.

**B. Compartimento con crecimiento/división hipotéticos [H]**
- Aumenta superficie o volumen al incorporar componentes.
- Puede dividirse por fuerzas físicas, ciclos o cambios de membrana en modelos experimentales.
- La herencia y fidelidad de replicación son problemas centrales; una división no equivale por sí sola a reproducción biológica moderna.

**C. Agregado catalítico/superficie reactiva [H/X]**
- Minerales o superficies concentran moléculas y favorecen ciertas reacciones.
- No es una criatura ni un organismo por sí mismo.
- Puede ser parte del escenario de origen, no un enemigo que el jugador deba matar.

### 6.2 Comunidades microbianas tempranas

**D. Célula heterótrofa [R como estrategia microbiana; H para su papel en el primer origen]**
- Usa compuestos orgánicos disponibles como fuente de carbono y/o energía.
- Compite por moléculas disueltas o agregados.
- Puede producir residuos aprovechables por otros organismos.
- No asumir que toda materia orgánica es abundante o fácil de digerir.

**E. Quimiolitótrofo [R]**
- Aprovecha reacciones entre compuestos inorgánicos.
- Depende de donadores, aceptores y gradientes adecuados.
- Puede ocupar interfaces entre fluidos con distinta composición.
- Su presencia deriva de la geoquímica local.

**F. Fotótrofo anoxigénico [R]**
- Usa luz, pero la fotosíntesis anoxigénica no produce oxígeno.
- Necesita pigmentos y donadores compatibles.
- Puede ocupar zonas iluminadas con química adecuada.
- No confundirlo con una planta ni con una cianobacteria oxigénica.

**G. Fotótrofo oxigénico [R]**
- Realiza fotosíntesis que libera O₂.
- Su aparición y expansión cambian la química local y, a largo plazo, pueden alterar océano y atmósfera.
- No debe aparecer en cualquier mundo prebiótico ni desde el inicio de todas las partidas.

**H. Organismo mixótrofo [R como estrategia general]**
- Combina fuentes de energía o carbono, o cambia de estrategia según condiciones.
- Puede alternar actividad fotosintética y consumo de materia orgánica, según la biología diseñada.
- El cambio de modo tiene límites y costes; no es acceso gratuito a todos los recursos.

**I. Depredador microbiano [R]**
- Captura, perfora, lisa o consume células/biomasa mediante mecanismos diversos.
- Puede depender del contacto, liberar sustancias o usar estructuras especializadas.
- No todos los depredadores microbianos fagocitan; el mecanismo depende del linaje.
- La depredación puede impulsar defensas, refugios, agrupación y cambios de tamaño.

**J. Parásito microbiano [R]**
- Usa un hospedador para obtener recursos y reproducirse.
- Puede reducir su aptitud sin matarlo de inmediato.
- Favorece coevolución y cambios de abundancia.
- Requiere compatibilidad molecular y una vía de transmisión.

**K. Descomponedor/detritívoro microbiano [R]**
- Aprovecha materia orgánica muerta o compuestos liberados.
- Participa en el reciclaje de elementos.
- Su abundancia depende de producción previa de biomasa y condiciones químicas.

**L. Formador de biopelícula [R]**
- Se adhiere a roca, sedimento, hielo u otra superficie adecuada.
- Produce matriz extracelular y altera el microambiente.
- Puede proteger frente al flujo, retener nutrientes y generar gradientes internos.
- La biopelícula puede contener varias especies y relaciones.

**M. Tapete microbiano [R]**
- Comunidad estratificada de microorganismos que forma una estructura reconocible a escala de hábitat.
- Las capas pueden diferir en luz, oxígeno, sulfuro y otros gradientes.
- Su color depende de pigmentos, minerales y condiciones, no de una paleta universal.
- Puede dejar estructuras sedimentarias como estromatolitos en contextos apropiados; no todo tapete produce fósiles de ese tipo.

### 6.3 Eucariotas y organismos multicelulares posteriores

Esta sección prepara etapas futuras; no indica que deban aparecer en la fase inicial de protocélulas.

**N. Célula eucariota [R]**
- Posee organización interna compleja, núcleo y sistema de membranas internas.
- Puede evolucionar hacia diversidad de formas, tamaños y locomoción.
- La historia del origen eucariota conserva incertidumbres [H] en varios detalles.

**O. Eucariota fagocítico [R]**
- Puede incorporar partículas o células mediante fagocitosis con maquinaria compatible.
- No confundir con captura superficial rudimentaria de una protocélula.

**P. Alga/linaje fotosintético eucariota [R]**
- Productor fotosintético de etapa posterior, acuático o de otro ambiente compatible.
- Puede formar base de redes tróficas y modificar ciclos de carbono/oxígeno.

**Q. Organismo multicelular blando [R/X]**
- Células coordinadas con adhesión, comunicación, diferenciación y ciclo vital.
- La multicelularidad evolucionó en distintos linajes; no es una única invención universal.
- En mundos alienígenas puede surgir con arquitecturas muy diferentes [X/F].

**R. Animal o equivalente alienígena [R/X/F según diseño]**
- Organismo heterótrofo con conducta, percepción y locomoción especializadas.
- Su anatomía depende de tamaño, gravedad, medio, soporte, intercambio de gases/solutos y reproducción.
- No tiene por qué ser bilateral, tener ojos, esqueleto o sistema nervioso terrestre.

### 6.4 Plantas terrestres: aparición muy posterior

- [R] Las plantas terrestres no pertenecen a la etapa de protocélulas ni al primer mundo microbiano.
- [R] Antes existieron productores fotosintéticos microbianos y linajes eucariotas acuáticos.
- [R] La colonización terrestre por plantas ocurrió mucho después de la vida microbiana y de los primeros animales.
- [X/F] Un planeta alienígena puede desarrollar organismos fotosintéticos parecidos a plantas en otra cronología, pero el juego debe definir su historia.

---

## 7. Conectar los cinco hábitats con su biota

La matriz propone posibilidades, no una lista obligatoria de especies por escenario.

| Hábitat 005C | Productores/energía | Consumidores y otros roles | Recursos limitantes posibles |
|---|---|---|---|
| Fumarola hidrotermal | Quimiolitótrofos en gradientes geoquímicos; fotótrofos solo si llega luz adecuada | Depredadores microbianos, parásitos, degradadores y simbiontes | Donadores/aceptores, metales traza, carbono inorgánico y flujo |
| Poza termal | Quimiolitótrofos y fotótrofos en zonas térmicas y luminosas compatibles | Consumidores de biomasa, degradadores y organismos de dormancia | Agua, temperatura, pH, sales, luz y nutrientes |
| Océano bajo hielo | Quimiolitótrofos cerca de interfaces; fototrofía solo si hay luz suficiente a través del hielo o grietas | Consumidores y descomponedores donde haya biomasa | Energía, nutrientes, aceptores/donadores, salinidad y refugios |
| Poza de marea | Productores microbianos/fotosintéticos donde haya luz y condiciones adecuadas | Consumidores, depredadores, parásitos y degradadores | Agua, exposición, salinidad, nutrientes y estabilidad |
| Gotas atmosféricas | Microorganismos que sobreviven o mantienen actividad en agua de nube; producción primaria depende de química y luz | Interacciones microbianas posibles, con recursos y tiempo limitados | Agua líquida, nutrientes, UV, duración de gota y dispersión |

**Regla:** no poblar un hábitat por completar una colección. Si no hay fuente de energía, materia y condiciones compatibles, puede ser un ambiente sin vida o con vida escasa.

---

## 8. Redes ecológicas y ciclos

### 8.1 Red mínima de comunidad

Una comunidad puede representarse mediante productores o fuentes primarias de biomasa; consumidores/depredadores; parásitos; detritívoros/descomponedores; simbiontes; recursos abióticos; refugios y superficies; y productos/residuos metabólicos.

No todas las comunidades tienen todos los roles ni relaciones lineales. Las redes reales incluyen competencia, mutualismo, depredación, parasitismo, facilitación y efectos indirectos.

### 8.2 Ejemplo conceptual: interfaz hidrotermal

1. Una fuente geológica suministra compuestos reducidos.
2. El agua circundante aporta otros reactivos.
3. La mezcla produce gradientes aprovechables por un productor quimiolitótrofo.
4. El productor genera biomasa y subproductos.
5. Un consumidor microbiano aprovecha parte de la biomasa.
6. Los restos y compuestos liberados alimentan degradadores.
7. La actividad de la comunidad modifica la química y los recursos disponibles.

Es un esquema ecológico [R/X], no una reconstrucción exacta de un ecosistema ancestral terrestre.

### 8.3 Ejemplo conceptual: tapete microbiano

- La superficie recibe luz o flujo químico.
- Diferentes capas ocupan microzonas con distinta disponibilidad de electrones y luz.
- Los productos de una capa pueden ser recursos o inhibidores para otra.
- El tapete retiene sedimentos y cambia el microhábitat.
- Una variación de agua, temperatura o química desplaza los límites entre capas.

### 8.4 Balance de población

Para una simulación sencilla, cada población puede usar variables agregadas: abundancia, tasa de crecimiento, reproducción, mortalidad, disponibilidad de recursos, presión de depredación/parasitismo, tolerancia, refugios, dispersión y recolonización.

La simulación detallada solo es necesaria cerca del jugador. Las comunidades lejanas pueden actualizarse con reglas agregadas deterministas. Es una propuesta [X], no una fórmula de implementación aprobada.

### 8.5 Extinción y recuperación

- La extinción local no equivale siempre a extinción planetaria.
- Una población puede recolonizar desde refugios o regiones conectadas.
- Dormancia y formas resistentes pueden permitir persistencia, si el organismo las posee.
- Una catástrofe puede favorecer a unas especies y perjudicar a otras.
- No garantizar que el jugador siempre pueda salvar cada especie: la historia evolutiva incluye pérdidas.
- Evitar que una muerte aleatoria borre sin aviso la única partida o una línea evolutiva completa. La pérdida debe ser legible y sus consecuencias sobre la partida son decisión explícita del PO.

---

## 9. Evolución: cómo surgen y se pierden las capacidades

### 9.1 Mecanismos poblacionales

La evolución no es una compra voluntaria de mutaciones por un individuo. La mecánica de selección del jugador puede representar que dirige una población o elige qué variantes se reproducen, no que una célula decida rediseñar su genoma.

Mecanismos a representar:
- mutación y variación heredable;
- selección natural;
- deriva genética;
- flujo génico;
- transferencia horizontal de genes en microorganismos;
- recombinación y otros mecanismos según el linaje;
- aislamiento, especiación y extinción.

### 9.2 Requisitos y costes de una adaptación

| Requisito | Qué implica |
|---|---|
| Información heredable | La capacidad debe transmitirse; no se reduce siempre a «más ADN» |
| Materiales | Elementos y moléculas para construir membranas, proteínas y estructuras |
| Energía | Construcción, funcionamiento y mantenimiento |
| Tiempo/generaciones | La población necesita reproducirse y cambiar |
| Contexto ambiental | La capacidad solo es ventajosa bajo ciertas condiciones |
| Coste de oportunidad | Recursos invertidos en una función no se destinan a otra |
| Riesgo y trade-off | Una mejora en un ambiente puede ser desventaja en otro |

Ejemplo: una cubierta más resistente puede mejorar la supervivencia ante abrasión o desecación, pero aumentar el coste de crecimiento, reducir intercambio de sustancias o dificultar locomoción.

### 9.3 Aclimatación, adaptación y plasticidad

- **Aclimatación:** cambio fisiológico de un individuo ante el ambiente; puede ser reversible.
- **Plasticidad fenotípica:** un mismo genotipo produce respuestas o formas distintas según condiciones.
- **Adaptación evolutiva:** cambio heredable en una población a lo largo de generaciones por selección y otros procesos.
- **Dormancia:** estado de actividad reducida que permite persistir; no equivale a adaptación universal ni garantiza sobrevivir a cualquier evento.

La interfaz debe evitar mostrar una respuesta individual inmediata como si fuera evolución genética instantánea.

---

## 10. Catástrofes y cambios ambientales: idea transversal y hoja de ruta futura

El PO añadió una idea de largo plazo: incorporar fenómenos geológicos, atmosféricos, oceánicos y astronómicos de gran escala —terremotos, lluvia de meteoros, impactos, ciclones, maremotos y tsunamis, entre otros— cuando el jugador pueda percibir sus efectos y cuando el organismo tenga una escala y un hábitat apropiados.

**Decisión de alcance para 005D:** se registra la idea y su marco ecológico, pero no se diseña aquí una simulación de grandes catástrofes ni se añade como requisito del estadio microscópico. Los efectos microscópicos locales ya definidos en 005B/005C siguen siendo pertinentes.

### 10.1 Por qué reservar la representación monumental

- Una célula microscópica no percibe un ciclón o un tsunami como lo haría un animal grande o una cámara a escala planetaria.
- Sin embargo, el microorganismo sí puede experimentar consecuencias locales: cambios de presión, temperatura, salinidad, turbidez, flujo, química, luz o disponibilidad de agua.
- En fases posteriores, el jugador podrá observar el fenómeno como paisaje, amenaza conductual, evento regional o acontecimiento planetario.
- El mismo evento puede tener representación microscópica indirecta y representación macroscópica directa.

### 10.2 Catálogo futuro de fenómenos

| Fenómeno | Mecanismo físico | Efecto posible en escala microbiana | Representación posterior |
|---|---|---|---|
| Terremoto | Ruptura y desplazamiento de fallas | Vibración, fracturas, remoción de sedimento, cambios de flujo o liberación de fluidos | Sacudida del terreno, grietas, derrumbes y cambios del paisaje |
| Erupción volcánica | Ascenso de magma, gases y material | Calor, ceniza/minerales, acidificación, turbidez y alteración de hábitats | Coladas, explosiones, columnas eruptivas y transformación regional |
| Lluvia de meteoros | Entrada de múltiples meteoroides en la atmósfera | Partículas y perturbaciones químicas; efecto directo depende de tamaño y fragmentación | Fenómeno celeste visible, estelas y fragmentos |
| Impacto de meteorito/asteroide | Colisión de un cuerpo con superficie u océano | Onda de choque, calor, polvo, química, tsunamis si impacta un océano y efectos climáticos si es suficientemente grande | Cráter, explosión, onda, eyección y cambio planetario |
| Ciclón/tormenta intensa | Sistema atmosférico organizado por calor, humedad, rotación y circulación | Cambios de presión, lluvia, viento, erosión, salinidad y dispersión | Tormenta visible, vientos, lluvia, inundación y daños |
| Maremoto | Desplazamiento súbito de gran volumen de agua, a menudo por terremoto, deslizamiento o impacto | Corrientes, sedimentos, cambios de salinidad y destrucción de refugios costeros | Onda oceánica y transformación de costas |
| Tsunami | Tren de ondas de gran longitud generado por desplazamiento de agua | Corrientes intensas, arrastre, enterramiento y cambios del litoral | Evento costero macroscópico, retirada/entrada del mar y daños |
| Inundación | Exceso de agua por lluvia, desborde, marejada o ruptura | Dilución, arrastre, deposición de sedimentos y expansión de hábitats acuáticos | Llanuras inundadas y desplazamiento de fauna |
| Sequía/ola de calor | Déficit prolongado de agua o calor extremo | Desecación, estrés térmico, dormancia y pérdida de refugios | Colapso de cuerpos de agua y transformación de biomas |
| Glaciación/deshielo | Cambio climático prolongado y balance de hielo | Congelación, cambios de salinidad, circulación y agua disponible | Avance/retroceso de hielo, migración y transformación de biomas |
| Deslizamiento/colapso | Inestabilidad de laderas o estructuras geológicas | Enterramiento, turbidez, bloqueo de flujos y nuevos sustratos | Avalancha de roca/tierra, destrucción y nueva topografía |
| Tormenta eléctrica | Separación de cargas en nubes y descarga | Cambios químicos y radiación local; efecto depende de distancia y entorno | Rayos, truenos e incendios si el mundo los permite |

**Nota terminológica:** «lluvia de estrellas» es una expresión popular para una lluvia de meteoros; no son estrellas cayendo. Un meteoroide es el cuerpo en el espacio, meteoro es el fenómeno luminoso al entrar en la atmósfera y meteorito es el fragmento que alcanza la superficie. Los impactos de gran tamaño son distintos de una lluvia de meteoros ordinaria.

Un maremoto es un término amplio para una perturbación marina; un tsunami es un tipo de tren de ondas que puede generarse por terremotos, deslizamientos, erupciones o impactos. No todos los terremotos generan tsunamis.

### 10.3 Escala de impacto y fases futuras

**Fase microscópica actual (ORIGIN 001 temprano):**
- Mostrar consecuencias locales y medibles por el organismo.
- Mantener eventos de 005B/005C: pulsos hidrotermales, desecación, congelación, salinidad, pH, radiación, cambios redox y corrientes.
- No exigir ciclones, tsunamis o terremotos cinematográficos en la escena celular.

**Fase de organismo macroscópico/ecosistema complejo (futura):**
- Introducir lluvia, inundación, tormentas, oleaje, deslizamientos, incendios si el bioma lo permite, sequías y eventos costeros.
- La criatura puede buscar refugio, migrar, anclarse, excavar, trepar, nadar o proteger a sus crías, según anatomía y conducta.
- Los efectos dependen de tamaño, movilidad, sentidos, ciclo vital y refugios.

**Fase planetaria/exploración avanzada (futura):**
- Terremotos, volcanismo, impactos, tsunamis y cambios climáticos pueden transformar regiones o planetas.
- El jugador puede observar, estudiar, anticipar, sobrevivir o investigar consecuencias, según etapa y tipo de juego.
- Algunos fenómenos pueden pertenecer a la historia geológica del planeta y no ser eventos jugables.

Estas fases son una propuesta, no una decisión de que deban pertenecer a ORIGIN 003 o 005. El número y la versión se decidirán con el PO cuando la hoja de ruta llegue a esa escala.

### 10.4 Reglas para catástrofes justas y coherentes

1. Definir causa, alcance espacial, duración, intensidad y recurrencia.
2. Distinguir aviso, evento, secuela y recuperación.
3. Mostrar señales acordes al fenómeno: vibración, cambios de presión, retirada del agua, nube de polvo, cambios de viento o luz.
4. Permitir estrategias diferentes, no una única adaptación obligatoria.
5. Mantener refugios o rutas cuando la supervivencia sea una expectativa del diseño.
6. Dejar que la catástrofe cambie recursos, nichos, distribución, competencia y extinciones.
7. Permitir que un evento favorezca especies oportunistas o abra nuevos nichos.
8. No confundir frecuencia geológica con frecuencia de juego.
9. Registrar cambios en la historia del planeta y, cuando corresponda, en fósiles, sedimentos o huellas ambientales.
10. No usar la muerte aleatoria como sustituto de un peligro legible.

---

## 11. Referencia histórica: de Ediacárico a Paleozoico

La historia terrestre compartida por el PO es una referencia útil para imaginar el salto desde comunidades microscópicas a organismos visibles y ecosistemas complejos. Debe utilizarse como contexto, no como secuencia obligatoria para cada planeta.

### 11.1 Precisión temporal y terminológica

- El **Ediacárico** es un período del Neoproterozoico, dentro del eón Proterozoico. Se suele situar aproximadamente entre 635 y 541 millones de años atrás; algunas escalas y revisiones modernas sitúan el límite Ediacárico-Cámbrico alrededor de 538.8 Ma. Conviene guardar la escala temporal y su versión.
- El **Fanerozoico** es un eón que comienza en el límite Cámbrico y continúa hasta hoy.
- El **Paleozoico** es la primera era del Fanerozoico.
- El **Cámbrico** abre el Paleozoico; la diversificación de animales y la aparición de abundantes fósiles de esqueletos mineralizados se hacen mucho más visibles en el registro.
- Los organismos multicelulares y animales no aparecen de la nada en el primer día del Cámbrico. La biota ediacárica y otros indicios anteriores muestran una historia previa.

### 11.2 Ediacárico: organismos macroscópicos de cuerpo blando

- [R] El registro incluye organismos macroscópicos de cuerpo blando y formas de organización variadas.
- [H] La relación de varios organismos ediacáricos con grupos animales actuales sigue debatida; no todos pueden describirse simplemente como medusas, gusanos o plantas.
- [R/H] Los ambientes y comunidades cambiaron durante el período; su desaparición y transición hacia faunas posteriores no tienen una explicación única aceptada para todos los grupos.
- **Uso en el juego:** etapa de exploración de organismos blandos, formas fijadas al sustrato, organismos planos/frondosos y comunidades bentónicas, manteniendo diversidad de hipótesis.

### 11.3 Cámbrico: diversificación animal

- [R] El registro cámbrico muestra una diversificación notable de animales, incluidos grupos con partes duras, apéndices, ojos y diferentes modos de alimentación.
- [R] Trilobites, esponjas, braquiópodos, moluscos y artrópodos aparecen en comunidades marinas; los ecosistemas se vuelven más complejos.
- [R] Anomalocaris es un radiodonto depredador del Cámbrico, no un animal moderno ni un monstruo aislado del ecosistema.
- [R] En el Cámbrico aparecen vertebrados tempranos y cordados; los fósiles y su interpretación deben tratarse con cuidado.
- **Uso en el juego:** aumentar diversidad de formas, locomoción, alimentación, sentidos y defensas; introducir redes depredador-presa, filtración, excavación y vida en columna de agua/fondo.

### 11.4 Ordovícico a Devónico: expansión de nichos

- **Ordovícico [R]:** gran diversificación marina; braquiópodos, moluscos, cefalópodos y arrecifes; los vertebrados tempranos siguen diversificándose. El período termina con una extinción masiva.
- **Silúrico [R]:** se diversifican peces con mandíbulas; plantas e invertebrados colonizan ambientes terrestres. La transición tierra-agua es gradual y ecológicamente compleja.
- **Devónico [R]:** gran diversificación de peces; aparecen bosques y ecosistemas terrestres más complejos; algunos linajes de vertebrados con aletas lobuladas dan lugar a tetrápodos tempranos. El final incluye una crisis biótica prolongada y compleja.
- **Uso en el juego:** explorar nuevos soportes corporales, alimentación, intercambio, reproducción, locomoción y transiciones entre agua y tierra, solo si las condiciones planetarias lo permiten.

### 11.5 Cómo usar esta historia sin convertirla en copia

- No copiar literalmente trilobites, Anomalocaris, peces acorazados o tetrápodos.
- Extraer principios: nuevos nichos, depredación, defensas, sentidos, simetría, segmentación, esqueletos, colonización de nuevos medios y coevolución.
- Diseñar linajes propios bajo la gravedad, química, atmósfera y ecología de cada planeta.
- Mantener el registro terrestre como una de muchas historias posibles.
- El jugador puede descubrir fósiles, rastros, capas sedimentarias y extinciones que expliquen el presente de un mundo.

---

## 12. Plantilla para el catálogo futuro de especies

Cada organismo oficial deberá documentarse con:
1. Nombre científico ficticio y nombre común provisional.
2. Etiqueta [R]/[H]/[X]/[F] de sus rasgos inspiradores.
3. Etapa evolutiva y linaje.
4. Hábitats donde puede vivir y condiciones límite.
5. Tamaño, forma y organización corporal.
6. Membrana/cubierta, soporte y estructuras.
7. Metabolismo: fuente de energía, carbono, donadores y aceptores si aplica.
8. Alimentación y recursos consumidos.
9. Locomoción, adhesión o estrategia de dispersión.
10. Reproducción y ciclo vital.
11. Tolerancias y respuestas al estrés.
12. Papel ecológico y efectos sobre el ambiente.
13. Depredadores, presas, parásitos, competidores y simbiontes.
14. Coste energético y material de mantenimiento.
15. Ventajas y trade-offs.
16. Variación por semilla y reglas de generación.
17. Conductas observables y señales visuales/sonoras.
18. Evidencia o fuente que respalda los rasgos reales.
19. Qué parte es extrapolación o ficción.
20. Cómo se integra en la progresión y qué capacidades desbloquea o requiere.

No todos los campos aplican a una protocélula o agregado abiótico; marcar «no aplica» en vez de inventar una anatomía.

---

## 13. Rendimiento y simulación

La diversidad ecológica no debe convertirse en cientos de agentes completos activos todo el tiempo.

- **Cerca del jugador:** comportamiento individual visible para organismos relevantes.
- **En la misma región:** poblaciones agregadas con recursos, crecimiento, mortalidad y relaciones resumidas.
- **Fuera de cámara:** actualización determinista por intervalos o al volver a la región.
- **Registro histórico:** conservar eventos importantes, extinciones locales, colonizaciones y cambios de hábitat sin guardar cada movimiento individual.

Prioridades: coherencia y reproducibilidad; legibilidad; simulación de organismos cercanos; resumen de poblaciones lejanas; efectos secundarios y decoración al final.

No se establecen cifras de CPU, memoria, FPS o cantidad máxima de especies. Los presupuestos se consolidarán en 005F y deberán validarse en PC y Moto G54.

---

## 14. Impacto en código y coordinación

**Impacto en código de esta entrega: ninguno.** Solo se propone añadir este documento nuevo.

Archivos que podrían necesitar revisión futura, exclusivamente después de una liberación escrita de Claude y autorización concreta del PO:
- juego/scripts/etapas/celula/** — población, metabolismo, recursos y respuestas microbianas.
- juego/scripts/ciencia/** — química ambiental, evolución y modelos de ecosistema.
- juego/scripts/planeta/** — distribución de hábitats, historia y eventos planetarios si la arquitectura lo requiere.
- juego/datos/habitats.json — vínculos entre hábitats y condiciones.
- juego/datos/locomocion.json — locomoción/adhesión y dispersión.
- juego/datos/partes.json — estructuras corporales y capacidades.
- juego/datos/escalas.json — escalas evolutivas y de simulación.

Estos paths son candidatos de análisis, no autorización para editarlos. Se respetan las reservas y bloqueos vigentes de Claude. No se modifica main, archivo/, eon-respaldo, escenas, pruebas ni documentos compartidos.

---

## 15. Criterios de revisión y aceptación

- [ ] La progresión diferencia química prebiótica, protocélulas, microorganismos, comunidades, eucariotas y organismos multicelulares.
- [ ] No se presentan plantas terrestres ni animales complejos como habitantes automáticos de la primera fase celular.
- [ ] Los recursos distinguen materia, carbono, energía, donadores y aceptores de electrones.
- [ ] Las estrategias metabólicas no se reducen a carnívoro/herbívoro/omnívoro.
- [ ] Cada organismo tiene nicho, recursos, tolerancias, reproducción, costes y relaciones.
- [ ] Las redes ecológicas incluyen competencia, cooperación, depredación, parasitismo y descomposición cuando corresponda.
- [ ] La evolución se modela a nivel de poblaciones y generaciones.
- [ ] Las adaptaciones tienen costes y trade-offs.
- [ ] Los cinco hábitats de 005C se conectan con biota compatible, sin poblarlos por obligación.
- [ ] La idea de grandes catástrofes queda registrada para etapas futuras sin ampliar el alcance de la etapa celular actual.
- [ ] Se conserva la incertidumbre de la cronología Ediacárico-Cámbrico.
- [ ] La simulación puede simplificarse por distancia y reproducirse mediante semilla.
- [ ] No se modifican sistemas funcionales ni áreas bloqueadas.

---

## 16. Fuentes consultadas

Las fuentes respaldan principios generales. No demuestran que una especie ficticia concreta existiera ni resuelven todas las incertidumbres del origen de la vida.

### Origen de la vida, protocélulas y metabolismo
- Szostak, J. W. et al. (2010). **The Origins of Cellular Life.** Cold Spring Harbor Perspectives in Biology. https://pmc.ncbi.nlm.nih.gov/articles/PMC2926753/
- Rodriguez, L. E. et al. (2024). **A Geological and Chemical Context for the Origins of Life on Early Earth.** Astrobiology. https://journals.sagepub.com/doi/10.1089/ast.2021.0139
- OpenStax. **Microbiology — Energy, Matter, and Enzymes.** https://openstax.org/books/microbiology/pages/8-1-energy-matter-and-enzymes
- NASA Astrobiology. **Where could life have gotten started on Earth?** https://science.nasa.gov/astrobiology/learning-resources/alp/where-life-got-started/

### Evolución y ecología microbiana
- OpenStax. **Mechanisms of Evolution.** https://openstax.org/books/concepts-biology/pages/11-2-mechanisms-of-evolution
- Arnold, B. J., Huang, I-T. & Hanage, W. P. (2022). **Horizontal gene transfer and adaptive evolution in bacteria.** Nature Reviews Microbiology. https://www.nature.com/articles/s41579-021-00650-4
- Vasse, M. & Velicer, G. J. (2026). **Predation in microbial communities: gradients of nutritive killing.** Nature Reviews Microbiology. https://www.nature.com/articles/s41579-026-01299-7
- **Active microorganisms thrive among extremely diverse communities in cloud water** (2017). https://pmc.ncbi.nlm.nih.gov/articles/PMC5549752/

### Tapetes, fotosíntesis y registro antiguo
- **The paleobiological record of photosynthesis.** https://pmc.ncbi.nlm.nih.gov/articles/PMC3021713/
- NASA Astrobiology. **Are there environments beyond Earth that could be habitable?** https://science.nasa.gov/astrobiology/learning-resources/alp/environments-beyond-earth-habitable/

### Ediacárico y Paleozoico
- U.S. National Park Service. **Geologic Time Scale.** https://www.nps.gov/subjects/geology/time-scale.htm
- Narbonne, G. M., Xiao, S. & Shields, G. A. **The Ediacaran Period.** The Geologic Time Scale 2012. https://www.monash.edu/__data/assets/pdf_file/0019/2058112/Narbonne-Xiao-Shields%2C-2012-_Geologic-Time-ScaleChapter-18-Ediacaran.pdf
- U.S. National Park Service. **Cambrian Period — 541 to 485.4 MYA.** https://www.nps.gov/articles/000/cambrian-period.htm
- Segessenman, D. C. & Peters, S. E. (2023). **Transgression–regression cycles drive correlations in Ediacaran–Cambrian rock and fossil records.** Paleobiology. https://www.cambridge.org/core/journals/paleobiology/article/transgressionregression-cycles-drive-correlations-in-ediacaran-cambrian-rock-and-fossil-records/75B7A488934FF6CC3E9919007B5CD193

### Catástrofes y riesgos planetarios
- NASA. **Asteroid impacts and planetary defense.** https://science.nasa.gov/planetary-defense/
- U.S. Geological Survey. **Earthquake Hazards Program.** https://www.usgs.gov/programs/earthquake-hazards
- NOAA. **Tsunami hazards.** https://www.noaa.gov/education/resource-collections/ocean-coasts/tsunamis
- NOAA National Weather Service. **Tropical Cyclones.** https://www.weather.gov/jetstream/tc

---

## 17. Estado de verificación

- **Revisado:** plan cerrado 005A–005F, auditoría 005A, propuesta científica 005B y atlas ambiental 005C.
- **Consultado:** fuentes sobre metabolismo, ecología microbiana, evolución, Ediacárico/Cámbrico y fenómenos planetarios.
- **Creado:** propuesta documental 005D en una rama propia y PR en borrador.
- **No realizado:** no se modificó código, escenas, catálogos ni pruebas; no se ejecutó Godot; no se midió rendimiento; no se probó Moto G54 ni PC físico.
- **Pendiente:** revisión del PO y Claude; cualquier implementación futura requiere liberación de archivos, tarea concreta y aprobación.

**Relación con el bloque cerrado:** 005D desarrolla el catálogo de biota, recursos, alimentos y redes ecológicas tempranas. La idea de catástrofes macroscópicas queda registrada como dirección futura, sin crear una 005G ni alterar la numeración oficial de ORIGIN 001. La siguiente actualización prevista es 005E: dirección visual, menús, HUD y animación.
