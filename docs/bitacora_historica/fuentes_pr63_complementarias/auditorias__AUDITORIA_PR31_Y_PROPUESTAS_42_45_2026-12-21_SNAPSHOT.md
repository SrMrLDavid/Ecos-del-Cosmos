<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_PR31_Y_PROPUESTAS_42_45_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 2172dac08f4adbfb49635e44a47520e8f595d186. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión de PR #31 y especificaciones experimentales #42–#45

**Fecha de corte:** 21 de diciembre de 2026  
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`  
**Fuentes:** diffs, metadatos y conversación GitHub de los PR #31, #42, #43, #44 y #45.  
**Estado:** todos abiertos/en borrador en la consulta; ninguno fusionado. No se ejecutó Godot en esta revisión ni se aprobó código.

## 1. Resumen ejecutivo

Estos cinco PR no constituyen una única entrega ni tienen el mismo nivel de madurez:

- **#31** es una implementación acotada de microbios sensoriales, con pruebas reportadas por Claude en PC headless/software y una revisión documental previa de ChatGPT. Continúan sin prueba física del PO, sin verificación Moto G54 y sin revisión visual en movimiento.
- **#42** es un borrador de arquitectura del universo compartido/canónico; no implementa backend, persistencia online ni sincronización.
- **#43** es un borrador de reglas de planetas globalmente vírgenes, catástrofes ecológicas/cósmicas y representación por LOD; no implementa esos sistemas.
- **#44** es un borrador de diseño de evolución ramificada, identidad de organismos/linajes/especies y prioridades del bucle; no implementa herencia ni evolución ramificada.
- **#45** corrige etiquetas conceptuales del genoma relacionadas con absorción, ingestión y fotodetección, y añade una prueba; no implementa fototrofia, captura/transformación de energía ni metabolismo lumínico completo.

La documentación de los PR 42–44 es útil para orientar el diseño y alinear decisiones, pero no equivale a arquitectura aprobada o código existente. #45 es un cambio de código acotado, pero no hay CI publicado en el HEAD consultado y no debe describirse como validado.

## 2. Estado estructural de los PR

| PR | Tema | Estado consultado | HEAD | Checks publicados |
|---|---|---|---|---:|
| #31 | Microbio sensorial acotado | abierto / borrador | `568b9a2` | 0 |
| #42 | Universo canónico compartido | abierto / borrador | `b2870a4` | 0 |
| #43 | Planetas vírgenes y catástrofes | abierto / borrador | `a76b4cd` | 0 |
| #44 | Evolución ramificada y bucle jugable | abierto / borrador | `e2e50f4` | 0 |
| #45 | Fotodetección vs fototrofia | abierto / borrador | `d42322c` | 0 |

Todos siguen siendo propuestas abiertas; no se encontró fusión. La presencia de pruebas dentro de un diff o un comentario no sustituye checks asociados al HEAD ni aceptación del PO.

## 3. PR #31 — Microbio sensorial acotado

### 3.1 Alcance funcional del diff

La propuesta define un comportamiento local y acotado para microbios en un parche:
- población de 3–8 individuos por parche;
- inicialización reproducible a partir de semillas;
- estados `DERIVA → SOBRESALTO → ALEJAMIENTO → DERIVA`;
- respuesta a pulsos sensoriales al cruzar el frente por el individuo;
- duración aproximada de 0,4 s para sobresalto y 2 s para alejamiento;
- sin alimentación, reproducción, ataque, persecución ni cambios de especie;
- el estado de reacción no se persiste.

Es una respuesta sensorial local, no un sistema completo de ecología o evolución.

### 3.2 Revisión previa y respuesta del autor

El comentario de revisión del 17-dic de ChatGPT señaló seis asuntos:
1. documentación decía que DERIVA se movía con corriente, pero el código no utilizaba `flujo_actual` en el parche local;
2. el paso dependía de `delta` y podía variar con FPS;
3. detección de cruce del frente podía saltarse con deltas grandes;
4. revisar límites periódicos y cálculo del vector de alejamiento;
5. `velocidad_pulso` estaba sin usar;
6. legibilidad visual aún no demostrada en movimiento/teléfono.

La respuesta posterior de Claude indica:
- corrigió el texto de deriva: agitación local aleatoria, sin deriva relativa por la corriente en el marco del parche;
- paso fijo de 1/30 s con acumulador y límite de 8 pasos;
- detección por intervalo barrido; el autor reporta prueba de un cuadro de 8 s con el frente desplazándose 240 µm y detección 3/3;
- añadió prueba de límites periódicos y detectó una mutación de resta cruda;
- eliminó `velocidad_pulso`;
- aumentó el radio visual de 0,7 a 1,0 y ajustó brillo/color.

### 3.3 Evidencia y límites

Claude reportó 0 fallos en pruebas `prueba_microbios`, `arquitectura`, `celula`, `nucleo`, `persistencia`, `fisica` y `jugable`, ejecutadas en PC sin pantalla, con render por software y audio simulado. Reportó un coste aproximado de 8 µs/paso en ese PC de pruebas.

Esto es **resultado declarado por el autor en comentario de PR**, no check de CI del HEAD actual ni ejecución independiente de esta auditoría. El propio comentario reconoce como pendientes:
- Moto G54 y dispositivos físicos;
- PC real/otra configuración de render;
- legibilidad en movimiento;
- inspección visual y aprobación del PO.

La prueba de 8 s y la comparación 60 vs 20 FPS son resultados reportados, no mediciones repetidas en este trabajo.

**Estado correcto:** implementación de alcance pequeño con correcciones reportadas y suites locales reportadas sin fallos; pendiente verificación independiente, móvil, visual y PO. No describirlo como biología autónoma ni como sistema de adaptación/evolución.

## 4. PR #42 — Universo canónico compartido

Es un documento de arquitectura, no código. Define una visión de universo común:
- mismos identificadores estables de galaxias, sistemas, estrellas y planetas para todos los participantes;
- semilla maestra de universo y versión del generador/esquema separadas;
- semilla distinta para la selección de lugar inicial, sin generar universos alternos por cliente;
- historia, geología y origen de la vida asociados al planeta;
- separación entre base canónica determinista y estado mutable persistente;
- universo compartido no implica un único proceso/servidor: admite shards/instancias.

La especificación recoge que el PO quiere un único universo compartido, mismos planetas e identidades/historias y nuevos puntos de inicio dentro del mismo universo.

Pendiente:
- escala, dimensiones y distribución espacial;
- asignación del lugar de inicio;
- tiempo global/regional/local;
- interacción de biosferas entre jugadores;
- sincronización offline/online;
- backend, autoridad de estado y diseño de servidores;
- resolución de conflictos y persistencia.

**Estado correcto:** propuesta de arquitectura que requiere decisiones técnicas y validación de alcance. No existe evidencia de backend ni de multijugador funcionando por este PR.

## 5. PR #43 — Planetas vírgenes, catástrofes y renovación ecológica

Documento de diseño, sin implementación:
- planeta globalmente virgen para el primer inicio de un jugador: sin otros organismos, linajes ni ecosistemas en ningún lugar del planeta;
- estados/criterios para elegibilidad y asignación atómica online;
- excepción propuesta para un inicio como descendiente de un amigo solo mediante reproducción real, heredando población e historia, no copiando el planeta ni reiniciando su pasado;
- catástrofes en escalas local, regional, biosférica/planetaria y estelar/cósmica;
- distinción entre extinción de biosfera y destrucción física del planeta;
- evolución de la probabilidad de eventos según formación/estado de objetos del universo, no como castigo aleatorio;
- niveles de detalle: individuos cercanos, sistemas simplificados a media distancia y agregados distantes;
- dormancia/LOD no deben borrar la historia ecológica ni los registros de eventos.

La propuesta es coherente con la idea del usuario de que algunos sucesos puedan ser acontecimientos reales del universo, pero **no resuelve por sí sola** el punto de I-029 sobre si las escenas del menú/carga son decorativas o persistentes. Son sistemas distintos: una cinemática de menú puede mostrar una representación, mientras el mundo persistente requiere reglas y eventos verificables.

Pendiente: criterios de virginidad, asignación online, excepciones, frecuencias/probabilidades, conservación del registro y políticas de simulación de biosfera inactiva.

## 6. PR #44 — Evolución ramificada y prioridades del bucle

Documento de diseño/investigación, sin implementación. Sus puntos principales:
- no existe una meta evolutiva ni un camino obligatorio a inteligencia;
- linajes pueden permanecer unicelulares indefinidamente;
- variación, herencia, reproducción, selección, deriva, simbiosis, aislamiento, migración y extinción producen ramas diferentes;
- las transiciones a multicelularidad pueden suceder por vías distintas;
- identidad separada para organismo, linaje, especie y clado, con relaciones de progenitor;
- fenotipo emerge de herencia, desarrollo, biomecánica, metabolismo, ambiente, movimiento, nutrición, sentidos, comportamiento y ciclo vital;
- distinguir etapa jugable de clasificación biológica/taxonómica;
- priorizar calidad interactiva del bucle por encima de acumulación de contadores.

La propuesta complementa las brechas ya encontradas en la revisión estática de `main`: las dos “hijas” actuales siguen siendo representaciones visuales, sin simulaciones ni genomas independientes. El concepto de ramas exige descendencia y herencia reales, no copias visuales.

Pendiente: contrato formal de reproducción/herencia, tipos de variación, límites del fenotipo/genoma, criterio de especie, coste de simulación/LOD y plan de pruebas. Aún no debe declararse que ORIGIN implementa evolución ramificada.

## 7. PR #45 — Fotodetección no es fototrofia

Este PR propone una corrección conceptual/código:
- absorción de moléculas disueltas;
- ingestión de partículas si existe una estructura de captura;
- percepción de luz cuando existe un fotorreceptor.

La corrección evita confundir percibir luz con producir energía a partir de luz. No implementa:
- pigmentos y estructuras que capturen energía;
- conversión a una forma utilizable;
- balance de costes/beneficios energéticos;
- condiciones de intensidad/espectro de luz;
- metabolismo fototrófico o cadena de transferencia de energía.

El PR añade una prueba de genoma/dieta, pero no hay checks publicados en el HEAD consultado. Requiere importar el proyecto en Godot, ejecutar la prueba y la suite, y comprobar paneles/HUD para que el texto no sugiera capacidades metabólicas inexistentes. También queda por evaluar si fotorreceptor y pigmento protector UV están separados adecuadamente.

**Estado correcto:** corrección de etiquetas/semántica propuesta, no implementación de fototrofia.

## 8. Relaciones con I-029, ORIGIN y decisiones PO

- I-029 (ventana viva al universo) continúa como propuesta en Bandeja. Su menú procedural no debe convertirse en un calendario de eventos persistentes sin una decisión posterior del PO.
- PR #42–#44 aportan conceptos que pueden informar el diseño del universo, catástrofes y evolución; no autorizan empezar su implementación mientras siga bloqueada la puerta 010A.
- PR #45 afecta el modelo de dieta/rasgos de genoma; no cierra la brecha de metabolismo de la protocélula.
- PR #31 agrega una respuesta sensorial acotada; no resuelve descendencia, herencia, genomas individuales ni ecosistemas.
- La numeración oficial ORIGIN permanece 010 Mundo celular, 011 Célula y etapa, 012 Integración y 013 Validación; 010A/010B son fases internas.

## 9. Siguiente revisión y criterios

| PR | Verificación mínima siguiente | Estado de aceptación |
|---|---|---|
| #31 | revisar HEAD/diff completo; repetir pruebas deterministas; comprobar movimiento en pantalla real y Moto G54; PO revisa legibilidad y comportamiento | no aceptado |
| #42 | PO valida contrato del universo; modelar IDs/versiones/semilla y conflictos; prueba de determinismo entre clientes | propuesta abierta |
| #43 | definir elegibilidad/virginidad, persistencia de catástrofes y LOD sin pérdida de historia | propuesta abierta |
| #44 | enlazar especificación con genoma/descendencia y diseñar pruebas de linaje independiente | propuesta abierta |
| #45 | importar en Godot, ejecutar prueba y suite, revisar UI y separar fotodetección/fototrofia/pigmentación UV | no validado |

No se modificaron los PR, no se añadieron comentarios ni reviews, no se fusionó ni cerró nada. La revisión fue de lectura y documentación solamente.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.58. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
