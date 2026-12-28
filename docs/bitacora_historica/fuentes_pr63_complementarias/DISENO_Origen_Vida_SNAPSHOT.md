<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/DISENO_Origen_Vida.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 89f2453517ec44c52719cfbd97924598e760ef91. Copia preservada sin cambiar su estado de autoridad. -->

# Origen de la vida y partidas (Entrada 004)

**Partidas.** El universo (galaxias, nebulosas, estrellas) es siempre el mismo. Cada partida nueva guarda una semilla aleatoria que decide: el sistema y planeta de inicio, la cinemática (choques, lunas, ondas) y el lugar donde empieza la vida.

**Dónde nace la vida (según el planeta, hipótesis reales de abiogénesis).**
- Mundo oceánico → chimenea hidrotermal del fondo marino (calor, minerales, gradientes de energía).
- Mundo rocoso con lunas → poza de marea (mareas que secan y llenan charcos; la luz UV es el peligro).
- Mundo rocoso sin lunas → poza termal junto a un volcán.
- Mundo helado → océano bajo el hielo junto a una grieta caliente (el frío ralentiza).
- Otros (ficticio) → gotas de aerosol en una atmósfera con rayos.

**Etapa de origen (3D desde la Entrada 005).** La célula nada en todas direcciones (arriba/abajo incluidos) dentro de un volumen de 240×140×240 u, con niebla para dar profundidad y partículas. La protocélula reúne lípidos, aminoácidos y nucleótidos (8 de cada), evita el peligro del entorno, se divide y siente tres pulsos del Eco. No los entiende: solo vibra. El Eco es el misterio de todo el juego; la criatura podrá interpretarlo cuando evolucione.

**Pendiente de diseño.** Tamaño y gravedad variables de los planetas en la superficie (Entrada 005 propuesta), evolución, y revisar la historia con el tiempo.

**Modelado de la criatura.** El cuerpo se genera por código con un campo de distancia (SDF) y "surface nets": un cuerpo elipsoidal al que se le unen partes de forma suave (flagelo, cilios, espinas, fotorreceptor, mecanorreceptor). Cada parte nueva crece en 4 pasos. La membrana es translúcida con brillo en el borde y el flagelo ondula en el shader. Cada partida tiene una célula de tono y proporciones distintas.

**Evolución (primeras partes).** Se paga con ADN (cada molécula recogida da 1). Flagelo: +35 % de velocidad. Cilios: giro más ágil. Espinas: -30 % de daño. Fotorreceptor: -45 % de daño por luz ultravioleta. Mecanorreceptor: detecta el pulso desde más lejos y muestra una brújula hacia su origen.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
