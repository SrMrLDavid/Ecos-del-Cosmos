<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_CONSEJOS_CARGA_VERACIDAD_Y_IMPLEMENTACION_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: bf11a14a57e54a86c307ccd2725c2f80b882fa40. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de consejos de carga: veracidad, comportamiento implementado y ciencia

**Fecha:** 21-dic-2026  
**Base:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Fuentes internas:** `juego/scripts/nucleo/consejos.gd`, `sim_celula.gd`, `mundo_micro.gd`, `genoma.gd`, `criatura.gd`, `universo.gd`, `partida.gd`, `datos/partes.json`, `datos/habitats.json`.  
**Método:** contraste estático de 20 consejos con el comportamiento del prototipo y fuentes científicas generales. No se ejecutó el juego ni se modificaron textos.

## 1. Resultado ejecutivo

La lista declara en su comentario que «todo es cierto respecto al juego actual». Como regla de interfaz, varias frases describen el prototipo correctamente. Sin embargo:
- algunas convierten simplificaciones del prototipo en reglas universales del universo;
- otras mezclan el comportamiento actual con ciencia que aún no está implementada;
- una frase sobre que cada partida trae un planeta distinto no garantiza unicidad;
- los consejos sobre lunas/mareas y origen de la vida necesitan lenguaje condicional;
- el texto sobre frío debe decir «velocidad de nado», no sugerir metabolismo, ya que no hay metabolismo energético implementado.

Se recomienda mantener los consejos como capa separada entre: **regla del prototipo**, **simplificación explícita** y **dato científico**. No deben prometer subsistemas que el juego aún no simula.

## 2. Revisión de los 20 consejos actuales

| # | Consejo actual (resumen) | Comportamiento/ciencia revisados | Dictamen |
|---:|---|---|---|
| 1 | Cada molécula recogida da ADN; ADN sirve para evolucionar | `SimCelula` incrementa `adn` al recoger cualquiera de las tres clases abstractas y `evolucionar()` gasta ADN para añadir partes | **Correcto como regla del prototipo.** Añadir que ADN funciona como recurso de progreso, no como genoma molecular simulado |
| 2 | La membrana se repara cuando no hay peligro; evitar chimenea | `SimCelula` resta integridad en peligro y la recupera cuando el peligro es cero; el perfil de fumarola/poza termal tiene zona de peligro | **Correcto como regla simplificada.** No afirmar que todas las membranas reales se reparan así |
| 3 | Flagelo aumenta velocidad; cilios mejoran precisión de giro | El flagelo eleva el parámetro de empuje/velocidad; los cilios aumentan `agarre`, es decir, respuesta/aceleración hacia el vector de movimiento. No hay un modelo explícito de giro/torque que pruebe «precisión de giro» | **Parcial/impreciso.** Cambiar a «el flagelo aumenta el empuje; los cilios hacen que el movimiento responda más deprisa a tus cambios de dirección» y etiquetar como abstracción |
| 4 | Espinas reducen daño a la membrana | `SimCelula` aplica un multiplicador de reducción de daño si se instala espinas | **Correcto como regla del juego.** No representa defensa frente a depredadores: el daño procede de peligros ambientales abstractos |
| 5 | Cada parte crece poco a poco | `Criatura.aplicar(genoma, true)` anima el crecimiento de la última parte; `_crec` avanza hacia el objetivo a una tasa fija | **Correcto como efecto visual.** No implica desarrollo biológico, división celular o integración genética real |
| 6 | El universo siempre es el mismo, cada partida trae un planeta distinto | Universo usa semilla maestra fija y la semilla de partida desplaza la búsqueda; no hay índice global de planetas ya asignados ni una garantía matemática de que dos semillas nunca terminen en el mismo mundo | **Demasiado absoluto.** Cambiar a «cada partida usa una semilla para buscar su mundo inicial dentro del universo determinista; dos partidas podrían coincidir» |
| 7 | El lugar de origen depende del planeta: fondo marino, pozas, volcanes o hielo | `entorno_origen()` puede describir cinco perfiles, pero `buscar_mundo_inicial()` filtra familias rocoso/oceánico y atmósfera N₂/O₂. Los mundos helados no pasan; gotas atmosféricas tampoco. La auditoría §14.88 confirmó que océano bajo hielo no es alcanzable desde nueva partida | **No coincide con el selector real.** Por ahora solo se alcanzan fumarola y pozas en la ruta normal; corregir cuando el selector sea revisado |
| 8 | Los planetas con lunas tienen mareas que mueven el agua de las pozas | `Universo.entorno_origen()` asigna poza de marea a cualquier planeta rocoso con `lunas > 0`; `MundoMicro.flujo()` aplica una oscilación sinusoidal fija. No se calculan masa, distancia, excentricidad, rotación, resonancias o topografía de la luna/planeta | **Simplificación ficticia [C], presentada como ley universal.** Cambiar a «en este prototipo, si el planeta tiene lunas, se activa un perfil de corrientes tipo marea»; científicamente la fuerza mareal depende sobre todo de masa y distancia |
| 9 | UV daña la membrana cerca de superficie; fotorreceptor ayuda | En poza de marea, `MundoMicro.peligro()` aumenta con altura/UV y reduce el daño si `fotorreceptor` está instalado. En otros hábitats el peligro es diferente | **Correcto con contexto.** Aclarar que el fotorreceptor reduce daño UV en este prototipo, no produce energía ni es fototrofia |
| 10 | Bajo hielo el frío te ralentiza, salvo cerca de grieta caliente | `factor_nado()` reduce únicamente la velocidad de nado con distancia a fuente para el perfil helado. No hay metabolismo ni tasa de reacciones energéticas | **Parcialmente correcto.** Decir «el agua fría reduce tu velocidad de nado lejos de la grieta caliente»; no insinuar metabolismo ralentizado |
| 11 | El Eco no es un mensaje; la célula siente vibraciones | La señal se representa como un pulso que alcanza al organismo; no hay decodificación lingüística | **Correcto como ficción/estado narrativo**. Identificarlo como fenómeno del universo ficticio |
| 12 | Mecanorreceptor señala de dónde viene cada pulso | El código deriva dirección del frente de onda y la UI puede mostrar una indicación cuando el rasgo está instalado | **Correcto en la abstracción del juego**, no es una descripción de un órgano real específico |
| 13 | Pulsos llegan cada pocos segundos como esfera creciente desde lejos | El primer pulso y los siguientes tienen intervalos fijos relativamente largos; se dibuja una onda esférica | **Parcial.** «Un pulso aparece al principio y después vuelve periódicamente; la onda se expande hasta alcanzarte» es más preciso que «cada pocos segundos» |
| 14 | Nadie sabe qué es el Eco; quizá lo descubras más adelante | Es la premisa narrativa actual; no es afirmación científica | **Correcto como ficción** |
| 15 | Subir/bajar con botones táctiles o Q/E | Hay botones de subida/bajada y comprobaciones directas de E/Shift y Q/Ctrl | **Correcto.** Especificar E/Shift = subir y Q/Ctrl = bajar |
| 16 | Arrastra lado derecho para mirar; en PC usa ratón | En touch la zona derecha controla mirada; en PC la mirada requiere mover ratón con botón izquierdo presionado | **Parcial.** Aclarar «en PC, mantén pulsado el botón izquierdo y arrastra» |
| 17 | Rueda del ratón acerca/aleja cámara | El evento de rueda modifica `dist_cam` en límites definidos | **Correcto** |
| 18 | Océanos con chimeneas hidrotermales son una de las hipótesis más sólidas del origen de la vida | Las fuentes revisadas consideran los sistemas hidrotermales candidatos importantes, pero el campo no tiene consenso sobre un único lugar de abiogénesis; también hay hipótesis de ambientes superficiales/charcas, hielo y otros | **Matiz necesario.** Cambiar a «las chimeneas hidrotermales son uno de los escenarios candidatos importantes; no se conoce el lugar exacto donde surgió la vida» |
| 19 | Aminoácidos y lípidos pueden formarse sin vida en la química del planeta | Hay rutas abióticas para diversos compuestos orgánicos, pero rendimientos y composición dependen de feedstock, energía, minerales, pH, temperatura y entorno | **Correcto en general, pero muy amplio.** Añadir «bajo ciertas condiciones» y no implicar que toda clase de aminoácido/lípido aparece en cualquier ambiente |
| 20 | Los lípidos forman membranas solos, como jabón; así pudo empezar la primera célula | Ciertos anfífilos/ácidos grasos pueden autoensamblarse en micelas o vesículas según pH, concentración, sales, temperatura y composición; no todos los lípidos hacen lo mismo, ni una vesícula por sí sola es una célula viva | **Simplificación excesiva.** Cambiar a «ciertos ácidos grasos pueden autoensamblarse en vesículas bajo condiciones adecuadas; eso pudo ayudar a compartimentar química prebiótica, pero no basta por sí solo para formar la primera célula» |

## 3. Fuentes científicas relevantes

1. National Academies/NCBI, *Early Microbial Life: Our Past, Present, and Future* — señala expresamente que no hay consenso del lugar de origen y trata los respiraderos hidrotermales como un escenario importante, no único: https://www.ncbi.nlm.nih.gov/books/NBK621464/
2. NASA, *Tides* — la luna es una influencia importante en la Tierra, pero las mareas locales dependen también de geometría de costa, profundidad, rotación y otros factores: https://science.nasa.gov/moon/tides/
3. NOAA, *What Causes Tides?* — las fuerzas mareales dependen de la masa y, de forma especialmente fuerte, de la distancia (gradiente gravitatorio): https://oceanservice.noaa.gov/education/tutorial_tides/tides02_cause.html
4. *Expanding roles for diverse physical phenomena during the origin of life* — ciertos ácidos grasos forman vesículas; el estado de protonación/pH determina si predominan vesículas, micelas u otras fases: https://pmc.ncbi.nlm.nih.gov/articles/PMC4992673/
5. *Dehydration Enhances Prebiotic Lipid Remodeling and Vesicle Formation in Acidic Environments* — deshidratación/rehidratación y pH afectan la formación de vesículas/protocélulas: https://pmc.ncbi.nlm.nih.gov/articles/PMC8796310/
6. NASA JPL, escenarios de respiraderos hidrotermales alcalinos y otras hipótesis superficiales: https://www.jpl.nasa.gov/news/new-study-outlines-water-world-theory-of-lifes-origins/

## 4. Correcciones de texto sugeridas (no aplicadas)

| # | Redacción sugerida |
|---:|---|
| 3 | «El flagelo aumenta tu empuje; los cilios hacen que tu movimiento responda más deprisa a los cambios de dirección.» |
| 6 | «El universo se genera con una semilla maestra fija; cada partida usa otra semilla para buscar su mundo inicial. Dos partidas podrían coincidir.» |
| 7 | «El hábitat inicial depende del mundo y de las condiciones que el selector permita: fumarola o poza en el prototipo actual. Otros perfiles aún no están conectados a nueva partida.» |
| 8 | «En este prototipo, los mundos con lunas activan un perfil simplificado de corrientes tipo marea. En la realidad, la fuerza mareal depende de la masa y distancia de los cuerpos.» |
| 9 | «En las pozas superficiales, la radiación UV puede dañar la membrana. El fotorreceptor reduce ese daño en el prototipo; no convierte la luz en energía.» |
| 10 | «Bajo el hielo, el agua fría reduce tu velocidad de nado lejos de la grieta caliente.» |
| 13 | «La señal aparece como una onda que se expande y vuelve a alcanzar tu célula periódicamente.» |
| 15 | «En móvil, usa ▲/▼ para subir y bajar. En teclado, E o Shift suben; Q o Ctrl bajan.» |
| 16 | «En móvil, arrastra el lado derecho para mirar. En PC, mantén pulsado el botón izquierdo del ratón y arrastra.» |
| 18 | «Las chimeneas hidrotermales son uno de los escenarios candidatos importantes para el origen de la vida; todavía no sabemos dónde surgió.» |
| 19 | «Moléculas orgánicas como algunos aminoácidos y ácidos grasos pueden formarse sin vida, bajo determinadas condiciones químicas y energéticas.» |
| 20 | «Ciertos ácidos grasos pueden autoensamblarse en vesículas bajo condiciones adecuadas. Esas membranas pudieron ayudar a compartimentar química prebiótica, pero una vesícula no es todavía una célula viva.» |

Los demás consejos (#1, #2, #4, #5, #11, #12, #14, #17) pueden conservarse si se identifican como reglas del prototipo o ficción y no como leyes generales.

## 5. Recomendaciones de mantenimiento

1. Sustituir la cabecera «todo es cierto respecto al juego actual» por una regla de revisión: cada consejo debe tener etiqueta de categoría (control/regla/ficción/ciencia) y fecha.
2. Vincular consejos dependientes del estado a funciones de código; si una mecánica no está disponible en la partida/etapa, el consejo no debe aparecer.
3. Cuando una frase describe una simplificación científica, decir «en el prototipo» o «en este mundo» y marcar [C] cuando corresponda.
4. Corregir #7 en cuanto se implemente un selector capaz de elegir los cinco hábitats; hasta entonces no publicitar todos como accesibles.
5. Mantener separado fotorreceptor (detección/protección) de fototrofia (conversión de luz en energía).
6. Evitar que los consejos expliquen como universales las decisiones deterministas del generador (lunas→marea, semilla→planeta distinto).
7. Añadir pruebas de contrato que comparen consejos con catálogo/acciones y no solo capturen la pantalla de carga.

**Estado:** 20 consejos revisados estáticamente. Hay cuatro afirmaciones que necesitan corrección prioritaria (#6, #7, #8, #10), varias que requieren matiz científico (#3, #13, #18–20) y otras que solo son ciertas como reglas simplificadas del prototipo. No se modificó `consejos.gd`.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.106. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
