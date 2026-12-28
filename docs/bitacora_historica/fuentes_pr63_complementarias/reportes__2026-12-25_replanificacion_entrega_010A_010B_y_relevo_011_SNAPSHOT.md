<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/reportes/2026-12-25_replanificacion_entrega_010A_010B_y_relevo_011.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: d4745f1f3209c5dab8ead5e8e08164f65fd7b460. Copia preservada sin cambiar su estado de autoridad. -->

# Replanificación de desarrollo y puerta de aceptación ORIGIN 001 — 010A → 010B → Entrada 011

**Fecha:** 2026-12-25  
**Estado:** plan operativo propuesto a partir de los documentos previos y la revisión de la candidata 010A. No implica aceptación de 010A, inicio de 010B, reanudación de Claude ni merge.

## 1. Decisión de organización

El PO propone que el desarrollo del juego sea el trabajo principal y que GitHub, Mente Colmena y Trello se mantengan como tareas de soporte continuo. Se adopta como método de trabajo:

- Primer plano: diseño, implementación, integración, pruebas y correcciones de juego.
- Segundo plano: registrar cambios, decisiones, evidencias, dependencias, documentación y tareas.
- La documentación se actualiza por hitos y cambios significativos, evitando convertir cada edición menor en un bloqueo.
- No se omiten trazabilidad, licencias, pruebas, backups ni aprobación del PO.
- No se modifica `main`, no se fusionan PR ni se reanuda Claude sin autorización del PO.

## 2. Numeración que se conserva

- ORIGIN 001 / Entrada oficial 010: Mundo celular.
- ORIGIN 001 / Entrada oficial 011: Célula y etapa.
- 010A y 010B son subentregas internas de ChatGPT; no reemplazan las entradas oficiales.
- 010A conserva sus seis fases: 010A.1 identidad visual; 010A.2 componentes UI; 010A.3 menú/opciones/pausa/partidas; 010A.4 fondos/carga/transiciones; 010A.5 cámara/cinemática; 010A.6 integración/pruebas/entrega.
- 010A.6.1 y 010A.6.2 son subdivisiones de integración, no nuevas entradas oficiales.
- No se crea 010C ni una cadena artificial hasta 010X. Si 010B requiere entregas incrementales, se podrán nombrar 010B.1, 010B.2, etc. solo cuando su alcance y dependencias estén definidos.

## 3. Alcance de 010A según el plan previo

010A no es solamente que el menú abra o que la protocélula se pueda ejecutar. La puerta de aceptación debe comprobar:

1. Identidad visual compartida y coherente: materiales, texturas, componentes, legibilidad, escalado y estados.
2. Menú y navegación: nueva partida, partidas/ranuras, continuar, opciones, créditos y salir; navegación sin paneles apilados ni controles fuera de pantalla.
3. Persistencia: guardar, cargar, continuar, exportar/importar y protección de ranuras; no destruir datos ante fallos.
4. Carga y transiciones: progreso real, dioramas, errores no destructivos, entrada/salida consistente.
5. Apertura: se puede omitir o dejar terminar; cámara y controles se restauran correctamente.
6. Sistema orbital de la apertura: órbitas distinguibles y estables, sin convergencia visual accidental; revisión renderizada de secuencia completa.
7. Colisión/formación planetaria: el impacto debe mostrar transformación física legible (material eyectado, transferencia/acreción, remodelación y enfriamiento), no solo destello, partículas o cambio de color. La puesta en escena debe ser coherente con el escenario y semilla.
8. Protocélula: controles, química, división, microcinemática, pulsos del Eco, evolución disponible y finalización de etapa.
9. Audio: CI de cierre limpio, pero también escucha real en hardware y coherencia orgánica/no repetitiva; mezcla y espacialización cuando corresponda.
10. Rendimiento/compatibilidad: Windows en el PC objetivo antiguo, calidad baja/auto, resolución, FPS/estabilidad y, si está disponible, Moto G54/táctil real. CI Linux/llvmpipe no certifica hardware.
11. Entrega reproducible: ZIP fuente íntegro, manifiesto, commit exacto, SHA-256, guía, resultados esperados, limitaciones y evidencia de las pruebas. Ejecutable Windows/Android solo si se configura, genera y prueba; no prometerlo si no existe.

## 4. Estado comprobado a 25-dic-2026

- PR #62 tiene corrección de `TorusMesh.radial_segments` a `ring_segments`; tres workflows de CI recientes (headless, revisión visual y paquete fuente) terminaron en success sobre el SHA `1026faf5b7d56404571c13288be01ac642357c8f`.
- Se inspeccionó el paquete fuente y se entregó al PO para prueba. No es ejecutable Windows ni APK.
- El PO abrió el proyecto en Godot 4.7.2 y reporta que la apertura/recorrido general se ve como se esperaba.
- El PO observó que los organismos que aparecen al dividirse permanecen cerca/pegados y no tienen propósito aparente. La inspección de `escena_celula.gd` confirma que son dos nodos visuales cuyas posiciones se recalculan desde `sim.pos`; carecen de IA, objetivos, metabolismo y autonomía.
- Los microbios ambientales de `microbios.gd` son otro sistema: reaccionan a pulsos, no son las hijas ni una población autónoma.
- El PO no ha comunicado aceptación formal de 010A.
- La prueba del PO hasta ahora no documenta la revisión completa de menú, ranuras, guardado/exportación/importación, opciones, pausa, carga, audio real, rendimiento y dispositivos.
- Las capturas de CI inspeccionadas prueban el renderizado en entorno Linux/Xvfb, no la Radeon antigua/Windows ni Moto G54.
- La revisión de impacto/acreción y lectura visual orbital debe cerrarse con criterios explícitos y evidencia; no basta con que la suite automatizada pase.
- 010B no ha comenzado; Claude sigue pausado.

## 5. Plan de trabajo inmediato: cerrar 010A sin saltar a 010B

### Tramo A — completar desarrollo pendiente de 010A
1. Auditar el estado exacto de los cambios orbitales en PR #62 y sus pruebas/capturas.
2. Revisar y mejorar la colisión/acreción planetaria en la apertura para que el cambio físico se entienda visualmente, con presupuesto de rendimiento.
3. Reproducir la apertura de principio a fin con semillas/cuerpos representativos; inspeccionar las fases y las transiciones, no solo capturas aisladas.
4. Revisar identidad sonora, buses, niveles, loops, espacialización y evitar pitidos repetitivos; separar CI de escucha real.
5. Resolver defectos de UI, navegación, persistencia, controles, cámara o regresiones que aparezcan en pruebas.
6. Reejecutar importación, pruebas dirigidas, batería funcional/UI, diagnóstico de recursos, audio estricto, revisión renderizada y empaquetado sobre el mismo SHA final.

No ampliar aquí el editor de criaturas ni construir un sistema de IA de linaje completo; eso pertenece a 010B. Los descendientes visuales pueden quedar documentados como limitación conocida de la candidata, pero la aceptación de 010A debe indicar con claridad qué cubre y qué no cubre la biología posterior. Si el PO exige que la división autónoma sea parte de la puerta A, debe tratarse como bloqueo explícito y no ocultarse.

### Tramo B — aceptación guiada del PO
Entregar una única revisión candidata identificada por SHA y hash ZIP, con guía sencilla. Recoger evidencia por bloques:
- abrir/importar/menú;
- navegación, opciones y controles;
- partidas, guardado y restauración/exportación/importación;
- carga y apertura (omitir y dejar terminar);
- protocélula: recursos, división, microcinemática, pulsos, evolución y final;
- audio escuchado;
- estabilidad/rendimiento en PC antiguo y otros dispositivos disponibles.

El PO solo necesita informar qué pasó y aportar capturas/logs cuando haya incidencias; no debe modificar código.

### Puerta A — condiciones para declarar 010A aceptable
Todas deben cumplirse o quedar expresamente aceptadas como limitaciones por el PO:
- alcance y exclusiones claramente explicados;
- defectos bloqueantes corregidos;
- pruebas automatizadas y revisión renderizada en el mismo SHA;
- prueba física guiada del PO en el ZIP exacto;
- audio y rendimiento físico reportados con honestidad;
- ZIP válido, manifiesto y SHA-256 reproducibles;
- guía y resultados esperados;
- PR/ramas y documentos consistentes;
- aceptación explícita del PO.

No marcar 010A como final por CI verde ni por una impresión general positiva. No fusionar PR #62 automáticamente.

## 6. 010B: alcance y posible división interna

Solo tras Puerta A y aceptación explícita:
- anatomía y planes corporales;
- partes/capacidades con costes y contrapartidas;
- genotipo → fenotipo → comportamiento → metabolismo/supervivencia;
- herencia, variación, parentesco y linaje;
- hijas autónomas con estados/necesidades/objetivos y presupuesto de simulación/LOD;
- cooperación, competencia, reproducción y transmisión de rasgos según capacidades, no como ayudas universales;
- materiales biológicos;
- rig y animación procedural;
- catálogo y editor jugable integrado con selección/colocación, costes, previsualización de forma/material/locomoción y validación.

Posible partición de trabajo, todavía propuesta y no autorizada:
- 010B.1: modelo biológico, genoma, rasgos y costes;
- 010B.2: anatomía, materiales y construcción de fenotipo;
- 010B.3: herencia, descendencia, linaje y población autónoma;
- 010B.4: locomoción, animación y comportamientos;
- 010B.5: editor integrado, previsualización y catálogo;
- 010B.6: integración, balance, rendimiento, guardado y pruebas.

Se debe ajustar esta secuencia después de una auditoría de dependencias; no se declara como plan aprobado hasta cerrar 010A.

## 7. Preparación de la entrega final 010 y relevo a Claude / Entrada 011

El plan previo sí contemplaba un informe de relevo, pero faltaba una lista de aceptación suficientemente concreta. Se amplía así:

- versión fuente final de las entregas ChatGPT, con manifiesto y hashes;
- inventario de escenas, scripts, datos, recursos y APIs públicas;
- diagrama de arquitectura y dependencias;
- contratos de datos/guardado/migración y compatibilidad;
- semilla, identidad y persistencia de organismos/planetas/universo;
- especificación de genoma, fenotipo, linaje, reproducción y simulación por niveles;
- mapa de sistemas terminados, parciales, experimentales y pendientes;
- pruebas ejecutadas, SHA exactos, artefactos y hardware realmente probado;
- limitaciones, deuda técnica, riesgos y decisiones abiertas;
- matriz de propiedad por archivo/sistema para evitar que Entrada 011 reescriba lo ya terminado;
- lista de tareas iniciales para Claude, con dependencias y criterios de aceptación;
- revisión del PO y autorización expresa para reanudar Claude.

El cierre de 010 no significa que todo el videojuego esté terminado: significa que el prototipo de ORIGIN 001 y los sistemas entregados hasta ese hito tienen contratos estables, pruebas reproducibles y relevo comprensible para continuar 011–014.

## 8. Trabajo en segundo plano: GitHub, Colmena y Trello

- GitHub conserva la fuente de verdad: código, informes, decisiones, evidencias, licencias, historial y artefactos.
- Colmena enlaza documentos y registra autoridad, procedencia, estado, relaciones y contradicciones; no duplica el contenido íntegro.
- Trello refleja tareas, prioridades, responsables, dependencias, estados y criterios; no sustituye informes ni pruebas.
- Actualizar estos sistemas por hitos y cambios importantes mientras el desarrollo avanza.
- No marcar una tarea terminada sin evidencia; no fusionar ni borrar ramas/PR históricas por conveniencia.
- Mantener CISPPH separado y el repositorio privado Spore como fuente de estudio, no como repositorio de activos del juego.

## 9. Estado y siguiente acción

Prioridad actual: continuar 010A.6, no iniciar 010B. El siguiente trabajo técnico debe revisar y completar la representación de impacto/acreción y la legibilidad orbital de la apertura, seguido por la revisión de audio y el ciclo completo de pruebas/paquete. En paralelo, preparar una guía de aceptación por bloques para el PO. La prueba ya reportada es un buen primer resultado, pero no completa la Puerta A.
