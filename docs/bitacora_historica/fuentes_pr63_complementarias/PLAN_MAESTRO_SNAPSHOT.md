<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/PLAN_MAESTRO.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 4a8f1fc3062715487e8a07dc0bb1edd26201e9e0. Copia preservada sin cambiar su estado de autoridad. -->

> **Sustituido por `HOJA_DE_RUTA.md` y `ORIGIN_001.md`.** Se conserva como referencia de EON (hitos H1-H10 y reglas de diseño).

# Plan maestro: de una célula a una criatura (Entrada 011)

## Qué decidimos conservar y qué rehacer
**Se conserva** (ya funciona en tu móvil): universo por semilla y ciencia, guardado de partida, cargador y transiciones, ajustes de calidad con protección contra cierres, célula gelatinosa, planeta procedural básico, audio.
**Se rehace con calidad nueva:** historia, cinemáticas, menú de pausa, la formación del planeta, el mundo de la célula (escala y fronteras) y todas las etapas posteriores.

## Reglas de diseño
1. **Escala real.** Una célula mide ~2–20 µm y nada ~20–100 veces su largo por segundo. Un charco o laguna es millones de veces más grande: la célula **no** va de la superficie al fondo. Vive en un **microhábitat** (una fumarola, un poro, una película sobre una roca, una gota de poza), de unos décimas de milímetro. Para llegar a otro lugar la arrastran **corrientes, lluvia, viento o mareas** (eventos), no su propia natación. Al evolucionar y crecer, el hábitat crece con ella.
2. **Sin paredes.** El borde del microhábitat se envuelve (al llegar al límite sigues en el mismo ambiente repetido) y se esconde con niebla; así se siente sin límite.
3. **Ciencia real, historia humana.** La ciencia manda en las reglas; la historia se cuenta en lenguaje natural, con misterio (el Eco) y sin tecnicismos.
4. **Cualquier dispositivo.** Todo en GDScript y materiales simples; niveles de calidad; cada pieza nueva se prueba en tu Moto g54.
5. **Núcleo independiente del motor.** La lógica (universo, genes, simulación) no depende de nodos, para poder portarla a Roblox (Luau) y otros motores.
6. **Licencias limpias.** Solo MIT/CC0 se reutiliza (ver `ESTUDIO_REPOSITORIOS.md`).

## La escalera de la evolución (cada etapa es un juego distinto en escala, controles y metas)
| # | Etapa | Qué se juega | Ciencia |
|---|---|---|---|
| 1 | **Protocélula** (hecha en parte) | Reunir química, formar membrana, primera división | Fumarolas / pozas, lípidos, aminoácidos, nucleótidos |
| 2 | **Procariota** (bacteria) | Dividirte en población, competir, quimiotaxis, tipos de nutrición (luz, azúcares, minerales), biopelículas, rivales con IA | Bacterias y arqueas; **las cianobacterias cambian la atmósfera** (oxígeno) |
| 3 | **Eucariota** | Núcleo, mitocondria y cloroplasto por **endosimbiosis**, fagocitosis, pseudópodos, depredadores | Origen de la célula compleja |
| 4 | **Colonia y multicelular simple** | Células que cooperan (como Volvox), especialización | Esponjas, colonias |
| 5 | **Animal pequeño** | Simetría, sistema nervioso, ojos, mandíbulas; el mundo ya se ve en milímetros | Gusanos, medusas, primeros bilaterales |
| 6 | **Criatura**: pez, artrópodo o molusco | Editor de partes tipo Spore, ecosistema, **salir a la tierra** | Explosión cámbrica y colonización de la tierra |
Después: tribus, herramientas y el Eco (fuera de este plan inmediato).
El mundo cambia con tu linaje: sube el oxígeno, aparecen otros seres, el planeta evoluciona.

## Orden de construcción (hitos pequeños, cada uno se prueba en tu móvil)
- **H1 Estructura y menú de pausa.** Reorganizar el proyecto (núcleo / escenas / vista), menú de pausa (continuar, opciones, volver al menú), pruebas.
- **H2 Mundo de la célula bien hecho.** Escala real y envoltura sin paredes, corrientes, microhábitats distintos (fumarola, poza, biopelícula).
- **H3 Etapa 2: procariota.** División y población, rivales con IA, nutrición por tipo, necesidades (sal, pH, temperatura, minerales).
- **H4 Universo y sistema solar.** Galaxia espiral procedural, estrellas, sistemas; mapa navegable (ideas de GODS).
- **H5 Formación del planeta.** Simulación de acreción y colisiones (tu GIF) que genera la cinemática; el planeta resultante usa el generador procedural; después el acercamiento del espacio al agua y a la célula.
- **H6 Planeta con LOD.** Del espacio al suelo (base Hoimar), océanos, atmósfera, clima.
- **H7 Etapa 3: eucariota.**
- **H8 Etapas 4 y 5.**
- **H9 Etapa 6 y editor de partes.**
- **H10 Historia, cinemáticas finales, audio, pulido y puerto a Roblox.**
Las etapas y el planeta se pueden intercambiar de orden si prefieres ver primero el universo.

## Qué pasó con "saltar a la superficie"
Se quitó. Al completar la química el juego dice que tu linaje continúa y te deja seguir nadando; la superficie solo llegará al final (etapa 6). El mundo de la célula se aplanó (ahora ~64 unidades de alto en vez de 140) para que no se sienta como de la superficie al fondo; la solución completa es el H2.


---
## Estado tras la entrada 012 (reconstrucción de cimientos)
- **H1 hecho**: nueva estructura de carpetas, pausa en célula/cinemática/laboratorio, guardado v2, Escala, Etapas.
- **H2 hecho en simulación y pruebas**: mundo celular periódico sin paredes, mapa macro con corrientes y gradientes, 5 hábitats. Sin probar en el teléfono.
- **Siguiente**: H3 (procariota). Antes, validar 012 en el Moto g54.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
