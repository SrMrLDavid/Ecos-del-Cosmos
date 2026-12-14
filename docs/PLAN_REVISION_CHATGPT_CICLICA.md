# Protocolo de revisión complementaria de ChatGPT por hitos ORIGIN

**Propuesta del Product Owner registrada el 2026-12-13.** Define dos responsabilidades permanentes: documentación/investigación y revisión creativa/técnica cada cinco entradas oficiales.

## 1. Responsabilidades permanentes

### A. Documentación, investigación y memoria principal

ChatGPT mantiene y amplía la documentación con información trazable: ciencia e historia reales; hipótesis científicas; ciencia ficción, evolución especulativa, magia y elementos inventados; fuentes y fechas; decisiones; y conservación de las ideas del PO, incluso las que todavía no entran en ORIGIN 001.

Esta línea continúa mientras Claude desarrolla las entradas oficiales 006, 007, 008, 009 y las siguientes. La investigación de etapas futuras no espera al cierre del videojuego.

### B. Revisión creativa, visual, procedural y técnica por hitos

Al completar cada bloque de cinco entradas oficiales —005, 010, 015, 020, etc.— ChatGPT revisa ampliamente lo construido y prepara mejoras en:

- Menús, HUD, navegación, pantallas, accesibilidad y experiencia de uso.
- Identidad visual, composición, iluminación, materiales, paletas y atmósferas.
- Animaciones, movimiento, comportamiento y presentación de criaturas.
- Universo, galaxias, sistemas solares, estrellas, planetas, lunas, atmósferas, superficies y biomas.
- Generación procedural de organismos, plantas, alimentos, recursos, ecosistemas y redes ecológicas.
- Audio, ambientación, narrativa ambiental y fenómenos relacionados con el Eco.
- Optimización, memoria, CPU/GPU, estabilidad y compatibilidad con equipos modestos.

La revisión considera el juego como una obra completa y coherente, no como una colección de pantallas o efectos aislados.

## 2. Nomenclatura: actualizaciones complementarias, no entradas oficiales

Las entradas oficiales siguen siendo las del plan ORIGIN 001. Las revisiones de ChatGPT **no añaden entradas oficiales, no renumeran las entradas de Claude, no cierran una versión y no crean automáticamente una Development Build oficial**.

Se identifican con el hito y una letra:

- ORIGIN 001 · Actualización complementaria 005A
- ORIGIN 001 · Actualización complementaria 005B
- ORIGIN 001 · Actualización complementaria 005C
- ORIGIN 001 · Actualización complementaria 010A
- ORIGIN 001 · Actualización complementaria 015A

Las letras avanzan cuando hacen falta más entregas del mismo ciclo. Una actualización puede contener documentación, propuestas, recursos, código o correcciones. La etiqueta 005A no equivale a Entrada 006 ni sustituye a ninguna entrada del plan. Tampoco modifica el contador de DB.

## 3. Cómo se activa cada ciclo

El ciclo comienza cuando la entrada oficial que completa el bloque de cinco aparece como terminada en GitHub y Claude entrega estado, rama/commit, pruebas y compilación.

En cada punto de control ChatGPT:

1. Relee el plan, la bitácora, los informes y los cambios de las cinco entradas del bloque recién terminado.
2. Inspecciona el ZIP o compilación entregada, el código y los recursos accesibles en GitHub.
3. Distingue hechos observables, resultados de pruebas de Claude, pruebas del PO y aspectos que ChatGPT solo revisó por lectura.
4. Identifica errores, contradicciones, oportunidades y mejoras.
5. Investiga las fuentes científicas, históricas, artísticas y técnicas necesarias.
6. Registra propuestas priorizadas y realiza modificaciones en una rama propia cuando las áreas estén libres.
7. Abre un PR separado y solicita a Claude revisión técnica y ejecución de pruebas de Godot.
8. Recomienda pruebas visuales y jugables al PO cuando sean necesarias.

No se presupone vigilancia automática ni trabajo en segundo plano: el ciclo se activa cuando el hito y su entrega quedan visibles en GitHub o el PO lo comunica.

## 4. Separación de trabajo y prevención de conflictos

- Claude conserva la responsabilidad de implementar las entradas oficiales y mantener sus ramas.
- ChatGPT trabaja en ramas chatgpt/…; nunca modifica directamente main ni integra PR.
- ChatGPT no modifica una zona que Claude tenga bloqueada o esté desarrollando. Antes de editar código compartido, se coordina un relevo de esa zona o se espera a que Claude la libere.
- Las actualizaciones complementarias se presentan como PR independientes. El PO decide qué se conserva y qué se integra.
- No se borra, sustituye ni rehace un sistema que funciona sin comparar primero sus responsabilidades, dependencias y pruebas.
- Los cambios deben conservar Godot 4.7.2 y el renderizador Compatibility, salvo decisión expresa del PO.
- Se considera PC antiguo y Motorola Moto G54. Ningún resultado se declara validado en esos dispositivos sin medición real.
- Herramientas externas, cuentas, gastos, licencias o servicios requieren investigación y autorización antes de instalar, pagar o integrar.

## 5. Método para combinar ciencia real, historia y ficción

Cada contenido se etiqueta:

| Etiqueta | Significado | Tratamiento |
|---|---|---|
| **[R] Real establecido** | Evidencia sólida, observaciones, fósiles, experimentos reproducibles o consenso amplio | Puede presentarse como hecho, dentro de sus límites |
| **[H] Hipótesis / modelo** | Explicación plausible, modelo científico o cuestión debatida | Se presenta como hipótesis, interpretación o reconstrucción |
| **[X] Extrapolación especulativa** | Proyección razonada a partir de mecanismos reales, pero no observada | Puede convertirse en biología o historia alternativa; se explican las premisas |
| **[F] Ficción / magia** | Fenómeno inventado para el universo, incluida la dimensión extraordinaria del Eco | Se define como regla interna; no se presenta como ciencia terrestre demostrada |

Una misma criatura o acontecimiento puede mezclar etiquetas. Su anatomía puede inspirarse en biología real [R], surgir de una presión hipotética [H], alcanzar una forma futura especulativa [X] y relacionarse con un fenómeno del Eco [F].

### Principios de evolución especulativa

1. La evolución no tiene una meta ni una dirección obligatoria.
2. La selección depende del ambiente, reproducción, competencia, cooperación, azar, extinción y restricciones del desarrollo.
3. Presiones similares pueden producir convergencia sin que todas las especies sigan el mismo camino.
4. Anatomía, locomoción, percepción, dieta, metabolismo, reproducción y ciclo vital deben ser compatibles.
5. Toda adaptación tiene ventajas y costes.
6. La historia geológica y ecológica cambia el futuro de los seres vivos.
7. Los organismos no tienen que copiar la anatomía terrestre, pero deben respetar las restricciones físicas y químicas que el juego haya establecido.
8. La magia puede ampliar la física del universo, pero debe tener reglas, límites, señales observables y consecuencias consistentes.

### Regla para el Eco y lo extraordinario

La capa fantástica debe convivir con la ciencia, no borrar la distinción entre ambas. Una vía creativa posible es tratar el Eco como un fenómeno real dentro del universo ficticio: una resonancia capaz de afectar percepción, energía, memoria, comunicación, materia o evolución bajo condiciones y costes definidos. Su naturaleza última puede seguir siendo misteriosa. Esto es una dirección de estudio, no un canon añadido sin aprobación del PO.

## 6. Referencias creativas y qué estudiar

Estas obras se usan como referencias de método, tono, estructura ecológica o imaginación; no se copian criaturas, textos, imágenes, música, interfaces ni propiedad intelectual.

| Obra / proyecto | Qué estudiar para Ecos del Cosmos |
|---|---|
| **Expedition / Alien Planet** — Wayne Barlowe | Presentación de otro mundo como expedición de historia natural: cuaderno de campo, bocetos, observación de hábitats, alimentación, conducta, huellas y relaciones depredador-presa. El documental Alien Planet (Discovery, 2005) deriva de Expedition; Barlowe participó como productor ejecutivo. |
| **All Tomorrows** — C. M. Kosemen | Historia especulativa de larga duración, divergencia de linajes, anatomías sorprendentes, consecuencias de manipulación biológica y mezcla de belleza, extrañeza y tragedia. |
| **Man After Man** — Dougal Dixon | Adaptación de seres humanos a entornos futuros extremos, cambio ambiental, anatomía y posibles consecuencias sociales de la ingeniería biológica. |
| **After Man** — Dougal Dixon | Construcción de nichos y ecosistemas futuros a partir de supervivientes, extinciones, competencia y cambio ecológico. |
| **The New Dinosaurs** — Dougal Dixon | Historia alternativa y biogeografía: cómo un cambio en una gran extinción alteraría ecosistemas y distribución de linajes. |
| **The Future Is Wild** | Evolución proyectada en distintos horizontes temporales y transformación planetaria; combina divulgación y asesoría científica. |
| **Serina: A Natural History of the World of Birds** — Dylan Bajda | Un mundo fundacional pequeño que evoluciona cronológicamente hasta una biosfera compleja; ecología, coevolución y consecuencias de cada especie introducida. |
| **Snaiad** — C. M. Kosemen | Anatomías extraterrestres y coherencia de una biosfera alienígena; variaciones de planes corporales y relaciones ecológicas sin depender de anatomía humana/terrestre estándar. |
| **All Yesterdays / All Your Yesterdays** — John Conway, C. M. Kosemen, Darren Naish y otros | Imaginar animales como organismos vivos y no monstruos estereotípicos; reconstrucción especulativa explícita y razonada. |
| **The Final Inoculation** — C. M. Kosemen | Referencia complementaria para tono surrealista, folclore, criaturas extrañas y atmósferas oníricas; no es una fuente científica ni sustituye a la evolución biológica. |

La influencia deseada es una identidad propia: atlas de historia natural alienígena, exploración cósmica, biología evolutiva, misterio, fantasía y ambientes extraños o liminales. No se recrean literalmente criaturas ni ilustraciones de estas obras.

## 7. Criterios para la mejora procedural

Las mejoras no deben quedarse en cambiar colores o añadir partículas:

- **Semillas jerárquicas reproducibles:** la semilla de partida origina subsemillas estables para universo, sistema, estrella, planeta, sitio, especie y ecosistema. Cambiar el orden de generación no debe alterar los demás resultados.
- **Mundos con historia:** estrella y formación planetaria influyen en recursos, atmósfera, agua, geología, clima y hábitats.
- **Biología funcional:** cada organismo tiene necesidades, fuentes de energía, recursos, dieta, metabolismo, locomoción, reproducción, tolerancias y costes.
- **Ecosistemas conectados:** plantas, organismos, presas, depredadores, descomponedores y recursos forman ciclos.
- **Anatomía condicionada por la física:** tamaño, gravedad, densidad del medio, viscosidad, temperatura y presión afectan estructuras y movimiento.
- **Variedad sin arbitrariedad:** la aleatoriedad opera dentro de restricciones ecológicas y evolutivas.
- **Identidad de cada planeta:** paletas, iluminación, atmósfera, topografía, minerales, flora, fauna y sonidos responden a la semilla y a las propiedades físicas/químicas.
- **Historia emergente:** fósiles, restos, capas geológicas, ruinas, rastros y cambios ambientales permiten reconstruir lo que ocurrió.

## 8. Entregables de cada revisión

1. Informe de auditoría con rama, commit, ZIP y archivos revisados.
2. Observaciones priorizadas y con evidencia.
3. Investigación externa con citas, fecha y límites de cada fuente.
4. Propuestas visuales/procedurales con alcance; no se inventan mediciones.
5. Si hay cambios: rama y PR propios, lista de archivos y pruebas ejecutadas/pendientes.
6. Recomendaciones de pruebas para Claude y para el PO.
7. Relevo en GitHub para continuidad entre sesiones.

**Estado actual:** iniciado ORIGIN 001 · Actualización complementaria 005A. El informe de inspección de E005 está en docs/reportes/2026-12-13_revision-visual-procedural-E005A.md. Esta primera entrega contiene inspección, investigación y planificación; no presenta cambios visuales o de código como implementados si no se han hecho.

## 9. Fuentes y bibliografía inicial

### Evolución, historia de la vida y ciencia evolutiva
- Smithsonian, Early Life on Earth – Animal Origins: https://naturalhistory.si.edu/education/teaching-resources/life-science/early-life-earth-animal-origins
- Nature Reviews, Co-evolution of early Earth environments and microbial life (2024): https://www.nature.com/articles/s41579-024-01044-y
- Annual Review, Development and Evolutionary Constraints in Animals (2018): https://www.annualreviews.org/content/journals/10.1146/annurev-ecolsys-110617-062339
- Molecular Ecology, Signatures of convergence in Neotropical cichlid fish (2024): https://onlinelibrary.wiley.com/doi/10.1111/mec.17524
- NASA, Are there environments beyond Earth that could be habitable?: https://science.nasa.gov/astrobiology/learning-resources/alp/environments-beyond-earth-habitable/

### Evolución especulativa y referentes creativos
- Wayne Barlowe, biografía y relación entre Expedition y Alien Planet: https://waynebarlowe.com/biograph/
- Wayne Barlowe, Expedition: https://waynebarlowe.com/artwork/expedition/
- C. M. Kosemen, libros: https://www.cmkosemen.com/books.html
- C. M. Kosemen, FAQ de Snaiad: https://cmkosemen.com/snaiad_web/sndfaq.html
- Eye Books Group, All Tomorrows: https://www.eyebooksgroup.com/products/all-tomorrows
- Eye Books Group, The Final Inoculation: https://www.eyebooksgroup.com/products/the-final-inoculation
- Dougal Dixon, biografía y obras: https://www.dougal-dixon.co.uk/biography
- Dougal Dixon, The New Dinosaurs: https://www.dougal-dixon.co.uk/the-new-dinosaurs
- The Future Is Wild, concepto y asesores científicos: https://www.thefutureiswild.com/future-worlds/
- The Future Is Wild, documental: https://www.thefutureiswild.com/documentary/
- Serina: A Natural History of the World of Birds: https://sites.google.com/site/worldofserina/home
