# Hoja de ruta general de ORIGIN

Cada versión es un paquete grande, con objetivo propio y sus entradas. Se detallan al empezar cada una, no antes. Las fases de desarrollo (PROTOTYPE → PRE-ALPHA → …) cambian solo al cumplir sus criterios (ver `REGISTRO_DE_VERSIONES.md`).

| Versión | Tema | Qué incluye (a grandes rasgos) | Fase prevista |
|---|---|---|---|
| **ORIGIN 001** | Base integrada + etapa Protocélula | Núcleo, plataforma, guardado, menús, audio, narrativa, escalas, mundo celular, protocélula completa | PROTOTYPE |
| **ORIGIN 002** | Del cosmos al planeta | Universo/galaxia/sistema a escala; formación del planeta por acreción y colisiones (simulación y cinemática); planeta con detalle según distancia (código de Hoimar/GODS adaptado tras verificar licencia y coste en el teléfono); atmósfera, océanos, variedad de tamaños y gravedades; los hábitats de la célula salen de las condiciones reales del planeta | PROTOTYPE |
| **ORIGIN 003** | Vida unicelular | Procariotas: población y división, rivales con IA, nutrición por tipo, necesidades (sal, pH, temperatura); eucariota: núcleo, orgánulos, fagocitosis, seudópodos; simbiosis | Candidata a **PRE-ALPHA** (primer juego completo de la 1.ª a la 3.ª etapa con guardado, menús y rendimiento medido) |
| **ORIGIN 004** | Multicelularidad y primeros animales | Colonias, especialización, sistema nervioso simple, depredación y huida, ecosistemas acuáticos; el parche crece con el cuerpo | PRE-ALPHA |
| **ORIGIN 005** | Criaturas y tierra firme | Pez / artrópodo / molusco, editor de partes, anatomía y locomoción, salida a tierra, superficie (prototipo de EON), clima y supervivencia (ideas de GENESIS) | PRE-ALPHA → ALPHA |
| **ORIGIN 006** | Historia y mundo vivo | Historia completa y cinemáticas finales, el Eco, música y audio profesional, fauna del catálogo de Ecos | ALPHA |
| **ORIGIN 007+** | Pulido, compatibilidad y plataformas | Rendimiento, accesibilidad, equilibrio; línea paralela del port a Roblox con el núcleo portable | BETA → RC → RELEASE |

Principios que atraviesan todas: rendimiento decidido en cada entrada; ciencia real con concesiones declaradas; un solo juego en 3D; los repositorios estudiados se integran solo con licencia verificada y prueba en el teléfono.

## La visión completa y cómo la recorre cada versión
Recorrido del juego: **origen del universo → galaxias → sistemas → planeta → condiciones de la vida → evolución por etapas**. Cada etapa debe cambiar *lo que el jugador puede hacer*, no solo el modelo ni el tamaño.

| Etapa | Qué cambia en el juego (verbos nuevos) | Se juega en |
|---|---|---|
| Origen del universo y galaxias | Cinemática/descenso con galaxia y estructura reales, no jugable | 002 (descenso) y 006 (cinemática completa) |
| Sistema y planeta | Ver la formación del planeta por acreción y colisiones; las condiciones determinan el hábitat | 002 |
| 1 Protocélula | Absorber, gestionar energía, dividirse, elegir descendiente, adaptarse, sentir el Eco | **001** |
| 2 Procariota | Competir con otros por nutrientes, quimiotaxis, intercambio genético, biopelículas, resistir a rivales | 003 |
| 3 Eucariota | Fagocitosis real, orgánulos como decisiones (endosimbiosis), ciclo celular, tamaño | 003 |
| 4 Colonia multicelular | Cooperar y especializar células, coordinar un cuerpo, división de tareas | 004 |
| 5 Animal pequeño | Sistema nervioso, sentidos, depredación y huida, comportamiento, ecosistema | 004 |
| 6 Criatura | Anatomía y editor de partes, pez / artrópodo / molusco, comunicación, salida a tierra, entorno de superficie | 005 |
| Historia y mundo vivo | El Eco resuelto, cinemáticas finales, música profesional | 006 |

Cada versión nueva conserva el núcleo de ORIGIN 001 (escala, etapas, datos, guardado, audio, cámara de escala, calidad). Lo que se añade son sistemas de juego y contenido, no cimientos.

## Contenido científico y mecánicas propuestas por versión
El material entregado por el PO el 2026-12-13 está registrado completo en `CONTENIDO_CIENTIFICO.md` (con su clasificación científica y su estado de validación, que hoy es **preliminar**). Dónde encaja, sin adelantar nada a ORIGIN 001:
| Versión | Contenido que le corresponde |
|---|---|
| **001** | Abiogénesis en 5 hábitats, moléculas orgánicas, lípidos y protocélula, radiación como estrés, quimiolitotrofia y locomoción (ya diseñado) |
| **002** | Componentes del universo en la cinemática, estructuras a gran escala, nebulosas y partículas, estrellas y remanentes en sistemas, cuerpos menores, planetas errantes, formación de la Luna (impacto de Theia), origen del agua, acreción |
| **003** | LUCA, arqueas y bacterias, estromatolitos y biopelículas, cianobacterias, fotosíntesis oxigénica y Gran Oxidación, endosimbiosis (mecánica M-02), eucariotas |
| **004** | Colonias, coanoflagelados, especialización, fauna de Ediacara, Explosión Cámbrica |
| **006** | Fenómenos que alimentan al Eco: púlsares, ráfagas rápidas de radio, fondo cósmico, ondas gravitacionales sonificadas (concesiones declaradas) |
| **Futuro sin fecha** | Magnetares, objetos Thorne-Żytkow, blázares, estallidos de rayos gamma como evento de extinción, neutrinos, antimateria, sublunas |
Cada ítem entra al juego **solo después de validarse** (o con etiqueta de hipótesis/concesión).

