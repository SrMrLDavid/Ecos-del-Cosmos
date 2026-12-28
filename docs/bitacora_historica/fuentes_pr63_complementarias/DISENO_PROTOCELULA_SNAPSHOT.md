<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/DISENO_PROTOCELULA.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e3a4de4613c74ae685168a4dd8c7e3838c267cbe. Copia preservada sin cambiar su estado de autoridad. -->

# Diseño de la etapa Protocélula (contenido jugable de ORIGIN 001)

Este documento define qué significa cada sistema de la etapa. Lo que hoy existe en el código está marcado; lo demás se construye en las entradas 010 y 011 (y los datos en 002).

## 1. Experiencia
Eres una vesícula de lípidos con química que casi se replica. No eres un explorador: no entiendes nada, reaccionas. Duración objetivo **20-30 minutos**. Tres momentos:
1. **Sobrevivir y aprender (0-8 min):** descubres cómo se mueve tu cuerpo, qué te alimenta, qué te daña y dónde está la energía de tu hábitat.
2. **Crecer y dividirte (8-20 min):** acumulas materiales, te divides, ves a tu descendencia, eliges con quién seguir y qué adaptación desarrollar.
3. **Responder al Eco (20-30 min):** los pulsos del Eco se vuelven reconocibles; tu linaje se "sintoniza" y la etapa se cierra con un puente hacia la siguiente.
Sin tutoriales de texto: el aprendizaje es diegético (pulsos, brillos, el cuerpo reacciona). Sin pantalla de "game over": el fallo es la lisis, y tiene consecuencias jugables (ver §6).

## 2. Verbos del jugador
Nadar con el mecanismo que tengas · absorber o tragar · leer gradientes (calor, luz, química, pulso) con los sentidos que desarrolles · gestionar energía · evitar estrés · crecer · dividirte · **elegir descendiente** · **elegir adaptación** · orientarte hacia el Eco.

## 3. Recursos y necesidades (todo relacionado)
| Magnitud | De dónde viene | En qué se gasta | Si llega a 0 |
|---|---|---|---|
| **Energía** (0-100) | Gradiente de tu hábitat (ver §10); luz (con fotopigmento); lo que tragas (con boca) | Mantenimiento (siempre), locomoción (según mecanismo y velocidad), reparar membrana, sintetizar, dividirse | No puedes impulsarte (solo deriva), la membrana no se repara, no sintetizas |
| **Integridad de membrana** (0-100) | Se repara con lípidos + energía | Se pierde por estrés: calor, UV, osmótico, desecación, congelación | **Lisis** (§6) |
| **Lípidos / aminoácidos / nucleótidos** | Moléculas del medio (existen hoy) | Crecimiento y división (8 de cada uno, ver §5); reparación (lípidos) | Sin ellos no hay crecimiento |
| **Madurez** (0-1) | Se acumula al convertir bloques en volumen; la célula crece de tamaño visible | Se reinicia al dividirse | No puedes dividirte |
| **ADN (información)** | Sube con cada molécula procesada | Se gasta en adaptaciones | No hay adaptaciones nuevas |
| **Sintonía** (0-3) | Pulsos del Eco percibidos tras dividirte (mejor con mecanorreceptor) | Es progreso de etapa | La etapa no cierra |

**Estados que importan:** estrés térmico, osmótico, UV y de desecación son valores propios (no una sola barra de "peligro"): cada hábitat usa los suyos, y cada adaptación reduce uno concreto. Hoy el código tiene un único "peligro" por posición; pasa a ser un vector de estreses (entrada 010).
Valores numéricos (costes, tasas): se fijan en datos (002) y se afinan con el bot y tus pruebas; no son definitivos.

## 4. Alimentación (la dieta emerge de las partes)
| Modo | Cómo se obtiene | Requiere | Compromiso |
|---|---|---|---|
| **Osmotrofia** (base) | Absorbes por contacto las moléculas disueltas | — | Lento, solo moléculas pequeñas |
| **Fagocitosis** | Envuelves y tragas partículas grandes (gotas lipídicas, restos orgánicos) con animación y digestión en vacuola | Boca | Más rendimiento por pieza pero la digestión tarda y te deja lento mientras tanto |
| **Fototrofia** | Energía de la luz | Fotopigmento | Solo con luz, y la luz trae UV |
| **Quimiolitotrofia** | Energía de compuestos reducidos del gradiente (H₂, H₂S) | Quimiorreceptor | Solo en hábitats con ese gradiente |
Existe hoy: osmotrofia y fagocitosis visual con boca, texto de dieta. Falta: digestión con vacuola, partículas grandes, fototrofia y quimiolitotrofia como fuentes de energía.

## 5. Movimiento y locomoción (física coherente con baja escala de Reynolds)
En la escala real casi no hay inercia: el agua frena en cuerpos. Mantenemos un deslizamiento corto como concesión de sensación (ya existe, constante de frenado). Velocidades reales y de juego: ver `Escala.LOCOMOCION`.
| Mecanismo | Cómo se controla | Energía | Particularidad |
|---|---|---|---|
| **Deriva** (cuerpo base) | No controlas el rumbo; pulsos débiles | ~0 | El agua te lleva; casi solo corrientes |
| **Seudópodos (ameboide)** | Eliges dirección; el cuerpo "tira" con pulsos | Baja | Lento, deforma el cuerpo, puede apoyarse en superficies |
| **Cilios** | Control fino de giro | Media | Mover agua a tu alrededor también arrastra moléculas hacia ti |
| **Flagelo** | Rápido y direccional; **correr y girar bruscamente** ("run & tumble") | Alta | Giros cuestan velocidad; es el que permite remontar corrientes |
| **Pili (adhesión)** | Te anclas a una superficie cercana | Mínima | Resistes la corriente; solo hay superficies en suelo/roca |
La corriente de cada hábitat (ver `MundoMicro`) es lo que da sentido a elegir mecanismo. Existe hoy: deriva, cilios, flagelo, coasting. Falta: seudópodos, pili, run & tumble, costes de energía por mecanismo.

## 6. División y linaje
**Requisitos:** 8 lípidos + 8 aminoácidos + 8 nucleótidos (valor inicial), madurez completa, energía ≥ 50, integridad ≥ 60 %.
**Proceso (≈6 s con animación):** la célula crece hasta su tamaño máximo → el material genético se duplica y se ve → se alarga → la membrana se estrecha en el centro → se separa.
**Resultado:** dos células. Una es la tuya; la otra es una **hija** (organismo del mundo con comportamiento simple: te sigue, absorbe, se aparta del peligro). La hija recibe una **variación heredable** pequeña (tamaño, velocidad o sensibilidad a un estrés).
**Elegir descendiente:** tras la división puedes cambiar a la hija si su variación te conviene.
**Lisis con descendencia:** si tu célula se rompe y hay hijas vivas, **continúas como una de ellas**; si no hay descendencia, el linaje se reinicia desde un fragmento en el punto de partida del hábitat con la mitad de las reservas. Por eso dividirse pronto es una apuesta de seguridad, no solo progreso.
**Límite:** hasta 4 descendientes simultáneos en ORIGIN 001 (presupuesto de rendimiento); más población y rivales llegan en ORIGIN 003 usando la misma estructura de organismos.
Existe hoy: división básica con dos "hijas" visuales sin comportamiento, sin herencia ni selección. Falta casi todo lo anterior.

## 7. Partes (adaptaciones)
Valores iniciales; costes y efectos se leen de datos.
| Parte | Qué hace | Contrapartida | Presión que la sugiere | Hábitats donde brilla |
|---|---|---|---|---|
| Flagelo ✔ | Velocidad y rumbo; remontar corriente | Energía alta, giros bruscos | Corriente fuerte | Fumarola, gotas |
| Cilios ✔ | Giro fino, atraen moléculas | Velocidad moderada | Escasez, aglomeración | Poza termal, marea |
| Seudópodos | Movimiento lento barato, apoyo en superficie | Muy lento | Escasez de energía | Océano bajo hielo |
| Pili | Anclaje contra corrientes | Solo con superficies | Corriente | Fumarola, marea |
| Boca (citostoma) ✔ | Fagocitosis, alcance mayor | Digestión lenta | Moléculas grandes/restos | Marea, termal |
| Membrana reforzada | Menos daño térmico y osmótico | Crecimiento más lento | Calor, salinidad | Fumarola, termal, marea |
| Vacuola de reserva | Más capacidad de bloques y energía | Más volumen = más arrastre | Escasez, ciclos | Gotas, océano bajo hielo |
| Fotopigmento (existe como "fotorreceptor") ✔ | Detecta luz, energía lumínica, tolera UV | Atrae UV | Luz | Marea |
| Quimiorreceptor | Siente la dirección de la química/energía | Gasta energía | Energía lejos | Fumarola, océano bajo hielo |
| Mecanorreceptor ✔ | Siente el pulso del Eco y su dirección; detecta corrientes | — | Pulsos | Todos |
Nota: las **espinas** de EON se retiran de esta etapa: sin depredadores no tienen sentido; vuelven en ORIGIN 003 cuando haya rivales.
Cada parte activa suma un **coste de mantenimiento** de energía; el límite práctico es de 5 partes simultáneas para obligar a elegir.

## 7b. Las partes cambian el funcionamiento (no son bonificaciones de menú)
Toda parte modifica **parámetros del modelo físico y metabólico** del organismo; ninguna da un número mágico. Parámetros que el organismo expone y que las partes alteran: arrastre del cuerpo, empuje y coste de energía por mecanismo, radio y modo de absorción, tasa de absorción por tipo de molécula, capacidad de almacenamiento, tolerancia a cada estrés (térmico, osmótico, UV, desecación, frío), sensibilidad a cada gradiente, coste de mantenimiento y tasa de reparación. Ejemplo: la membrana reforzada reduce el daño térmico y osmótico (menos estrés) pero también la permeabilidad, por lo que **baja la absorción** y el crecimiento; un flagelo sube el empuje pero también el arrastre y el gasto de energía, así que en un hábitat pobre en energía puede ser una mala elección.

## 7c. Variables ambientales → sistemas generales (cómo se integran los hábitats)
Los hábitats no añaden eventos sueltos: **cambian variables que alimentan los mismos sistemas del organismo**.
| Variable del ambiente | Sistema general al que alimenta |
|---|---|
| Temperatura | Tasa metabólica (más calor = más rápido hasta un límite; frío = todo más lento) y daño térmico a la membrana |
| Salinidad (concentración) | Ósmosis: la célula gana o pierde agua → volumen e integridad; tensión osmótica |
| Corriente | Posición en el mapa y gasto de energía para mantener rumbo |
| Luz y UV | Energía (con fotopigmento) y daño UV |
| Nutrientes y energía química disponibles | Absorción, síntesis, crecimiento |
| Nivel de agua (ciclos de secado) | Concentración de todo lo anterior y desecación |
| Rayos | Pulsos de moléculas y de energía, daño directo local |
Así, un ciclo de marea cambia a la vez corriente, salinidad y luz, y el efecto sobre el jugador surge de cómo su cuerpo (partes) responde a cada una.

## 8. Cómo se produce la evolución (qué la condiciona)
- El juego acumula **presiones**: tiempo bajo calor, UV, estrés osmótico, escasez, corriente, aglomeración, frío.
- En cada división se ofrecen **3 adaptaciones**: 2 relacionadas con tus presiones más altas + 1 azarosa que aún no tengas. Comprar una cuesta ADN.
- Así dos partidas en el mismo hábitat pueden evolucionar distinto según cómo juegues, y cada hábitat empuja hacia adaptaciones distintas.
Hoy: se compra cualquier parte con ADN en un panel. Falta la oferta por presiones.

## 9. El Eco
Los pulsos son vibraciones periódicas de origen desconocido. Mecánica: (1) el pulso **agita el agua** unos segundos (empuje), (2) un mecanorreceptor muestra **de qué lado viene**, (3) tras dividirte, cada pulso percibido suma **sintonía** y hace resonar a tus hijas. Narrativa: no entiendes qué es; solo notas que te llama. Existe hoy: pulso, detección y dirección. Falta: empuje en el agua, resonancia con las hijas, sintonía ligada a la división.

## 10. Los cinco hábitats (cómo se diferencian de verdad)
| | Fumarola hidrotermal | Poza termal volcánica | Océano bajo el hielo | Poza de marea | Gotas en atmósfera tormentosa |
|---|---|---|---|---|---|
| **Fuente de energía** | Gradiente químico y de pH en el borde de la chimenea | Calor y química del agua termal | Grieta caliente débil (poca energía) | Luz solar | Rayos (ráfagas de energía) |
| **Condiciones** | Alta presión, agua mineral, caliente cerca de la fuente | Agua tibia, ciclos de llenado y secado | Frío extremo, oscuridad, presión | Sal variable, luz UV, día y noche | Gota que se evapora, convección, UV |
| **Recursos** | Abundantes cerca de la chimenea | Se concentran en la fase seca | Escasos y estables | Moderados, traídos por la marea | En ráfagas tras cada rayo |
| **Peligros** | Calor (muy cerca), mineralización | Desecación, calor local | Congelación de la membrana, hambre | UV, salinidad, desecación | Rayos, desecación |
| **Corriente** | Fuerte, hacia la pluma | Convección suave | Muy lenta | Oscilante con la marea | Turbulenta |
| **Mecánica propia** | Anillo de energía: demasiado lejos = sin energía, demasiado cerca = daño | **Ciclo húmedo-seco**: el agua baja y sube; al secarse se concentra todo y sube el estrés | **Metabolismo lento**: todo cuesta más tiempo; ahorrar energía es la estrategia | **Mareas y día/noche**: el flujo y la salinidad cambian; la luz da energía y UV | **Lluvia de moléculas** tras cada rayo y gota que se encoge |
| **Adaptaciones que empuja** | Flagelo, membrana, quimiorreceptor | Membrana, cilios, boca | Seudópodos, vacuola, quimiorreceptor | Fotopigmento, pili, membrana | Vacuola, flagelo |
| **Cómo se siente** | Tenso, empujado | Rítmico | Lento, paciente | Cíclico, luminoso | Caótico, oportunista |
Hoy en el código: fumarola, termal, hielo, marea y gotas existen como perfiles (posición de la fuente, corriente, peligro) pero la **mecánica propia** de cada uno (ciclos, energía por anillo, ráfagas) **no existe aún**: es contenido de las entradas 010 y 011.

## 11. Cierre de la etapa y paso a la siguiente
Se cierra cuando se cumple todo: **≥1 división con linaje vivo ≥ 2**, **≥ 3 adaptaciones** (al menos un sensor), **sintonía 3/3**, y la célula del jugador con integridad > 60 %. Entonces ocurre un **pulso mayor** y comienza el puente narrativo (versión distinta por hábitat); la etapa queda marcada como completada en la partida. La etapa siguiente (procariota) no se juega en ORIGIN 001.

## 12. Qué falta construir (resumen honesto)
Energía y sus fuentes; estreses separados y su mecánica por hábitat; ciclos (húmedo-seco, mareas, día/noche, rayos); seudópodos, pili, run & tumble; quimiorreceptor, membrana reforzada, vacuola; fagocitosis con vacuola; presiones y oferta de adaptaciones; hijas con comportamiento, herencia y selección; lisis con linaje; sintonía ligada a la división; puente narrativo. Lo ya construido en EON cubre: física base, tres bloques, pulsos, peligros genéricos por hábitat, boca visual, deformación blanda.

## 13. Base científica: lo establecido y lo hipotético
| Afirmación del diseño | Estado |
|---|---|
| Las primeras células fueron acuáticas y heterótrofas o quimiolitótrofas; el flagelo, los cilios y las prolongaciones ameboides son mecanismos de locomoción reales | Establecido (con la locomoción de la vida temprana inferida) |
| A escala microscópica el agua frena el movimiento casi sin inercia (número de Reynolds bajo) | Establecido; el deslizamiento corto del juego es una concesión |
| Los ciclos húmedo-seco concentran y unen moléculas orgánicas | Hipótesis con apoyo experimental |
| Las chimeneas hidrotermales alcalinas y sus gradientes de energía como cuna de la vida | Hipótesis destacada, no probada |
| Pozas de marea, océano interior bajo hielo (tipo Europa o Encélado) como cuna | Hipótesis |
| Gotas de aerosol en atmósfera tormentosa | Hipótesis minoritaria; en este juego es una **variante ficticia** |
| Protocélulas que crecen, se dividen y sufren variación y selección antes de tener ADN complejo | Modelo de laboratorio y teórico, no observado en la naturaleza |
| El Eco y sus pulsos | Ficción del juego |
Cuando el juego simplifica o adapta (compresión del mapa, velocidades, costes de energía), la concesión queda declarada en `Escala` y en esta documentación.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
