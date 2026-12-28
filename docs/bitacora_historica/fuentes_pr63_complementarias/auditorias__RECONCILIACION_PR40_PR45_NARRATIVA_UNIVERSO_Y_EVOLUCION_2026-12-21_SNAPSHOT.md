<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_PR40_PR45_NARRATIVA_UNIVERSO_Y_EVOLUCION_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 98e2b6942185e1c89fbc2f521d54d2c8a20563ab. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación PR #40–#45 — narrativa, universo compartido, origen virgen y evolución

**Fecha:** 2026-12-21  
**Alcance:** PR #40–#45, documentos de dirección del PO, subentregas de código #41/#45 y su relación con 005F, #34 y el plan 010A/010B.  
**Método:** inspección estática de metadatos, diffs, documentos y estado de Actions por SHA exacto. No se ejecutó Godot.

## 1. Estado de PR y linaje

| PR | Tema | Base → head | Tipo |
|---|---|---|---|
| #40 | Dirección narrativa inicial y versionado | main SHA `1f4bba7...` → `chatgpt/narrativa-cinematica-versionado-20261218` | Documentación |
| #41 | 004.1 detector de entrada y cámara con mando | E010p SHA `568b9a2...` → `chatgpt/ORIGIN001-004-deteccion-entrada-contextual` | Código + docs + prueba |
| #42 | Universo canónico compartido | main SHA `1f4bba7...` → `chatgpt/universo-compartido-canonico-20261218` | Arquitectura |
| #43 | Planetas vírgenes, catástrofes y renovación ecológica | main SHA `1f4bba7...` → `chatgpt/planetas-virgenes-catastrofes-ecologia-20261218` | Arquitectura |
| #44 | Evolución ramificada y prioridades del bucle | main SHA `1f4bba7...` → `chatgpt/evolucion-ramificada-y-bucle-jugable-20261218` | Arquitectura |
| #45 | Corrección fotodetección/fototrofia | E010p SHA `568b9a2...` → `chatgpt/ORIGIN001-E010v2-etiqueta-fotorreceptor-20261218` | Código + prueba + informe |

Los seis PR estaban abiertos/en borrador/no fusionados en la consulta. #41 y #45 parten de la rama E010p, no de la cadena 010A #39→#46→#55…; cualquier incorporación futura exige reconciliar la base y comprobar solapamientos. La consulta de Actions por los SHA exactos de #41 y #45 devolvió cero runs de evento pull_request; no se afirma que el código haya pasado CI.

## 2. PR #40 — dirección narrativa Big Bang → mundo → protocélula → control

El documento registra decisiones de dirección confirmadas por el PO:
- la apertura puede comenzar con el Big Bang y recorrer la formación del universo;
- la secuencia debe terminar directamente en el modo jugable, sin menú ni pantalla de carga artificial entre la última imagen y el primer control;
- mantener la estética de miniatura/stop-motion artesanal, volumen semirrealista y estilización cartoon;
- aprovechar infraestructura actual (semilla, mundo, fases, audio, subtítulos y transición) sin dar por definitiva la cinemática existente.

La inspección del documento describe la cinemática de la rama E010p como 40,5 s, con fases universo/galaxia/sistema joven/colisión/mundo/origen celular, y uso de semilla/partida. Identifica que la continuidad exacta de cámara, pose y orientación entre la célula cinematográfica y la escena jugable no está demostrada.

El guion y storyboard v0.1 siguen en diseño: el PO aprobó la dirección y la entrega directa a gameplay, no los planos, frases, motivo final del Eco ni historia canon. Esto debe reconciliarse con E008 v3 (#34) y con la exigencia posterior de #38 de presentar opciones narrativas antes de fijar el guion. No tocar `cinematica_inicio.gd` por inferencia.

El plan de versionado de #40 es una propuesta operativa: distingue entrada, subentrega y versión aceptada; requiere confirmación/ajuste del PO. Su regla útil es que un PR o una subentrega no equivale a una versión completa aceptada.

## 3. PR #41 — 004.1 detector de entrada y cámara con mando

### Qué añade realmente
- Autoload `DetectorEntrada` que clasifica teclado/ratón, mando y tacto.
- Ignora algunos eventos emulados, repetición de teclas, pequeños movimientos de ratón y deriva débil de stick.
- Expone modo actual, familia de mando y etiquetas de acciones.
- Añade acciones `mirar_izq/der/arriba/abajo`, método `Entrada.mirar()` y lectura de stick derecho en `escena_celula.gd`.
- Añade `prueba_detector_entrada.gd` con clasificación de eventos y vector de mirada.
- El documento de arquitectura describe tutoriales, ayuda contextual, persistencia y microcinemáticas, pero aclara que esas capas no están implementadas en esta subentrega.

### Límites
- El propio informe dice que la prueba está escrita pero no ejecutada.
- No se encontró un run de Actions asociado al head exacto.
- No hay prueba de mando físico, táctil real, pantalla híbrida, Moto G54 ni cambio en caliente entre dispositivos.
- Los umbrales son iniciales y deben calibrarse.
- La familia del mando se infiere por cadenas del nombre del dispositivo; no garantiza clasificación universal.
- El detector solo cambia el modo de presentación: no reemplaza `Entrada` ni completa por sí mismo los tutoriales/ayudas.

**Estado:** implementación preliminar en rama, no probada en ejecución ni integrada. No presentarla como sistema multiplataforma completo.

## 4. PR #42 — universo canónico compartido

La aclaración del PO del 18-dic es estructural:
- existe un único universo canónico compartido por todos;
- todos los jugadores comparten galaxias, sistemas, estrellas, planetas, identidades e historia;
- iniciar una partida no genera un universo/galaxia/sistema/planeta nuevo;
- cada partida selecciona un lugar de inicio dentro del universo existente;
- un mismo planeta conserva su identidad y pasado para todos.

Se propone separar identidad global `universe_id`, semilla maestra común, versión del generador y versión de esquema, de las semillas/rutas para elegir un inicio. La persistencia mutable (ecosistemas, linajes, descubrimientos y acciones) se distingue de la estructura canónica.

### Reconciliación con 005F
005F ya proponía una semilla maestra fija y una semilla de partida para seleccionar ubicación, y decía que no se generaría una galaxia completa por partida. #42 amplía y aclara que el universo canónico debe contener múltiples galaxias, no solo la galaxia fija descrita en un documento anterior. La regla más reciente del PO prevalece: una estructura universal compartida con múltiples galaxias y objetos estables; la semilla de partida selecciona origen, no crea otro universo.

### Límites
El documento es arquitectura futura, no código validado. Número/distribución de galaxias, asignación de nuevos jugadores, evolución global, sincronización offline/online, backend y shards siguen pendientes. No afirmar modo online/crossplay implementado.

## 5. PR #43 — planetas vírgenes, catástrofes y renovación ecológica

La regla confirmada por el PO para una partida nueva independiente es que el jugador solo puede comenzar en un planeta biológicamente virgen: sin vida previa en ninguna región del planeta. Que el sitio local esté vacío no basta si hay una biosfera en otra zona.

Estados propuestos:
- `ABIOTIC_HABITABLE`: sin vida y apto para origen;
- `ABIOTIC_UNSUITABLE`: sin vida, pero no apto;
- `ORIGIN_RESERVED`: reservado para evitar asignaciones incompatibles;
- `BIOSPHERE_ACTIVE` / `COMPLEX_BIOSPHERE`: no elegible para nuevo origen independiente;
- `EXTINCT_AFTER_LIFE`: no se convierte automáticamente en planeta virgen por una extinción.

Excepción futura: incorporarse como descendiente de una criatura de un amigo en un planeta habitado. Eso no crea un origen independiente ni una biosfera paralela; el nuevo jugador forma parte del linaje y cronología existente.

El documento propone reserva atómica para el futuro online, pero declara que el diseño de asignación offline/online y sincronización aún debe definirse. También registra catástrofes, poblaciones y renovación ecológica como sistemas a planificar, no como implementación actual.

**Implicación crítica:** la elegibilidad del planeta es global, no por sitio. La extinción no borra la historia. Cualquier implementación futura debe proteger contra dos orígenes independientes incompatibles en el mismo planeta.

## 6. PR #44 — evolución ramificada y bucle jugable

La directriz central es que cada planeta y biosfera tengan una historia propia; no existe una escalera universal hacia primates/humanos/humanoides. La evolución depende de variación heredable, reproducción diferencial, selección, deriva, migración, transferencia horizontal cuando aplique, simbiosis, aislamiento, desarrollo y extinción.

El documento distingue explícitamente:
- nutrición/energía y crecimiento;
- variación heredable y selección;
- adquirir recursos y evolucionar;
- similitud visual y parentesco;
- convergencia y homología;
- organismos individuales, linajes y especies.

La evolución no debe equivaler a llenar una barra o comprar una pieza; la adaptación debe surgir de variantes heredables y presiones ambientales, aunque el jugador conserve una capa de agencia abstracta si se etiqueta [X].

### Prioridades
El documento propone priorizar un bucle jugable legible y decisiones con consecuencias, y posponer sistemas amplios (biodiversidad persistente, civilizaciones, multijugador) hasta que la base esté preparada. Las propuestas de reemplazar completamente la compra de partes por selección de variantes, control del movimiento y taxonomía de etapas siguen requiriendo revisión/decisión antes de alterar mecánicas.

**Estado:** especificación y auditoría de diseño; no cambia la numeración oficial ni implementa evolución ramificada.

## 7. PR #45 — corrección de fotodetección frente a fototrofia

El cambio en `Genoma.dieta()` separa:
- absorción de moléculas del medio;
- ingestión de partículas cuando existe boca;
- percepción de luz cuando existe fotorreceptor.

Elimina las etiquetas que llamaban mixótrofo al organismo o afirmaban que aprovechaba luz solo por tener un fotorreceptor. No implementa fototrofia; esta necesitaría una ruta metabólica con captación/conversión de energía, costes, disponibilidad de luz y efectos ambientales.

Se añade una prueba con cinco combinaciones de boca/fotorreceptor. El informe declara que no se ejecutó Godot 4.7.2; no se encontró run de Actions para el SHA exacto. Queda pendiente validar la etiqueta en HUD/panel, revisar el nombre «fotorreceptor» (también asociado a protección UV) y separar en el futuro sensor lumínico de pigmento fotoprotector si corresponde.

**Estado:** corrección de código preparada en rama, prueba escrita no ejecutada, no integrada ni aceptada.

## 8. Autoridad y acciones recomendadas

1. Tratar #42 y #43 como aclaraciones arquitectónicas del PO que gobiernan cualquier propuesta de semilla/origen futuro; no contradecirlas con «universo nuevo por partida».
2. Incorporar el requisito de planeta virgen a la arquitectura de selección, pero no asumir que existe en código hasta verificar el selector por SHA y prueba.
3. No borrar el pasado de un planeta tras extinción; un planeta con vida previa no es virgen.
4. Mantener la excepción de descendencia de amigo como sistema futuro dependiente de reproducción/linaje y online, no como segundo origen.
5. Tratar #44 como diseño evolutivo y criterio de experiencia, no como mecánica aprobada en su totalidad.
6. Mantener #41 y #45 como ramas de código aisladas con pruebas pendientes; antes de integrarlas, revisar solapamientos con E010p/010A y ejecutar Godot 4.7.2.
7. Tratar guion/storyboard #40 como dirección, no canon; reconciliar con #34/#38 y aprobación PO.
8. Confirmar la convención de versionado de #40 antes de usarla como norma oficial.

**Estado:** reconciliación estática de PR #40–#45 completada en el alcance descrito. No es prueba de runtime, validación online, aceptación de guion ni autorización para integrar.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.84. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
