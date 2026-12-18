# Arquitectura de entrada multiplataforma, ayuda contextual y microcinemáticas

**Fecha:** 2026-12-18  
**Base técnica:** ORIGIN 001 / Entrada 004 (plataforma), con integración visual posterior en 010A.3 y sistema narrativo relacionado con Entrada 008.  
**Estado:** arquitectura y primer detector implementados en rama; integración de HUD/tutoriales y pruebas en dispositivos pendientes.  
**Objetivo de largo plazo:** PC, móvil, dispositivos táctiles híbridos, mando y posible juego online con crossplay.

## 1. Principios de diseño

1. **Una acción lógica, muchos dispositivos.** La simulación recibe acciones como mover, mirar, interactuar y pausar; nunca debe conocer directamente si llegaron desde una tecla, ratón, botón de mando o gesto táctil.
2. **El jugador puede cambiar de dispositivo en cualquier momento.** El juego no debe exigir reinicio ni abrir opciones para cambiar entre teclado/ratón, mando y pantalla táctil.
3. **No confundir capacidad con uso.** Que un equipo admita pantalla táctil o tenga un mando conectado no significa que el jugador lo esté usando. El modo visual debe cambiar por entrada deliberada.
4. **No duplicar controles.** La misma definición de `InputMap` sirve para el juego, los prompts y las ayudas; no mantener una lista de teclas independiente.
5. **Ayudar sin tapar.** Una sugerencia contextual no debe cubrir la criatura, los peligros, el centro de la pantalla ni bloquear el control.
6. **El juego no obliga a ver sus momentos especiales.** Las cinemáticas y microcinemáticas se pueden saltar, desactivar o reducir según opciones.
7. **Offline primero; online después.** La arquitectura lógica debe ser compatible con una futura capa de red, pero la primera versión no carga dependencias de servidores, cuentas ni matchmaking.

## 2. Auditoría de la entrada actual

La rama revisada, `claude/origin001-e010p-microbio-sensorial`, ya contiene:
- `Entrada`: capa común que registra `controles.json` en `InputMap`, combina teclado/mando y expone acciones como mover, subir, bajar, acción y pausa.
- `EntradaTactil`: joystick flotante, arrastre de cámara y seguimiento de múltiples dedos.
- El código de la protocélula recibía movimiento y acción de mando, pero no tenía una asignación común para la mirada con stick derecho.
- controles táctiles concretos en la escena de protocélula.
- cálculo de tamaño mínimo táctil desde DPI/unidades de pantalla.
- botón atrás de Android gestionado por la navegación.
- perfiles de calidad para reducir partículas y efectos.

Lo que todavía no existía y se aborda en esta subentrega:
- detector global del último dispositivo de entrada usado;
- prompts de botones/teclas que cambien automáticamente;
- iconografía específica para diferentes familias de mandos;
- política para mostrar/ocultar controles táctiles en pantallas híbridas;
- sistema de tutoriales contextuales persistentes;
- biblioteca de microcinemáticas basada en descubrimientos.

### Resultado de la primera pieza

Se ha añadido `juego/scripts/nucleo/detector_entrada.gd` y su autoload `DetectorEntrada`. Este nodo:
- clasifica eventos de teclado, ratón, mando y tacto;
- ignora los eventos de ratón/tacto emulados por otro dispositivo;
- ignora pequeños movimientos del ratón y la deriva débil de los sticks;
- cambia el modo solo cuando detecta una acción deliberada;
- usa `Input.get_joy_name()` para distinguir mandos Xbox, PlayStation, Nintendo y desconocidos;
- expone `modo_actual`, `modo_texto()`, `usa_controles_tactiles()`, `hay_mando_conectado()` y `etiqueta_accion()`;
- emite `modo_cambiado` cuando cambia el tipo de entrada, para que el HUD pueda reaccionar.

El detector es una capa de presentación: **no cambia ni sustituye `Entrada`**. Se añadieron las acciones `mirar_izq/der/arriba/abajo` en `controles.json`, el método `Entrada.mirar()` y la lectura del stick derecho en la etapa de protocélula. La etapa celular aún no consume el nuevo estado para mostrar/ocultar botones táctiles. Se añadió `prueba_detector_entrada.gd` con comprobaciones de clasificación y vector de cámara, pendiente de ejecución con Godot 4.7.2.

## 3. Cómo se decide el modo de entrada

### Al arrancar
- En móvil, cuando el sistema expone la capacidad táctil, se comienza en modo táctil.
- En PC, portátil, TV/monitor táctil y dispositivos híbridos, se comienza con teclado/ratón y se cambia al detectar la primera interacción táctil real.
- Tener un mando conectado no fuerza el modo mando; el primer botón o movimiento intencional lo activa.

No se puede inferir de manera universal si una pantalla externa, un televisor o un PC todo-en-uno tiene un digitalizador táctil funcional solo porque el sistema admite esa característica. La detección definitiva se confirma cuando el sistema operativo entrega eventos táctiles reales.

### Al cambiar durante el juego
- Tecla pulsada sin repetición → teclado/ratón.
- Clic o movimiento significativo de ratón físico → teclado/ratón.
- Botón o eje de mando por encima de umbral → mando.
- Toque o arrastre real → táctil.
- Ratón generado por un toque, tacto generado por ratón, repetición de tecla y deriva pequeña de stick → no cambian el modo.

El cambio no debe alterar la acción en curso ni reiniciar una animación. Solo cambia cómo se enseñan los controles.

### Umbrales iniciales configurados
- Ratón: movimiento relativo ≥ 2,5 unidades.
- Gesto táctil: desplazamiento ≥ 4 unidades.
- Stick analógico: magnitud ≥ 0,55.

Son umbrales iniciales de ingeniería, no valores finales de UX. Deben ajustarse con mandos reales, táctiles de distintas sensibilidades y el Moto G54.

## 4. Prompts dinámicos

Los prompts deben provenir del `InputMap` real. Ejemplos de presentación:

| Acción | Teclado/ratón | Mando | Táctil |
|---|---|---|---|
| Moverse | W A S D | Stick izquierdo | Joystick táctil |
| Mirar | Ratón | Stick derecho | Deslizar |
| Acción/interactuar | Espacio o tecla asignada | Botón físico correspondiente | Tocar |
| Pausa | Esc | Botón de menú | Botón de pausa |
| Acercar cámara | Rueda | Acción asignada | Gesto configurable |

Las filas son ejemplos de lenguaje visual; se debe consultar `controles.json` para saber qué está realmente asignado en cada versión.

### Familias de mando
- Xbox: A/B/X/Y y LB/RB cuando el dispositivo es identificado.
- PlayStation: ✕/○/□/△ y L1/R1.
- Nintendo: B/A/Y/X y L/R.
- Desconocido: botones por posición ("botón inferior", "botón derecho", etc.) en vez de afirmar una etiqueta incorrecta.

Si el dispositivo no está identificado, siempre se usa una indicación genérica y funcional. No depender de paquetes de iconos propietarios. La futura biblioteca de iconos debe ser original, compacta, escalable y adaptada a materiales artesanales.

## 5. Controles táctiles en dispositivos híbridos

### Comportamiento recomendado
- Móvil/teléfono: controles táctiles disponibles desde el inicio.
- Tablet: táctil por defecto; si se conecta teclado o mando, prompts y controles cambian al dispositivo que se use.
- Portátil/PC/monitor/TV táctil: comenzar con teclado/ratón; tras un toque real mostrar controles táctiles apropiados. Si el jugador vuelve al ratón o mando, ocultar las superposiciones táctiles, sin cerrar la posibilidad de tocar botones normales de la UI.
- Si hay táctil y mando conectados, el último dispositivo que ejecutó una acción deliberada controla los prompts. El jugador puede seguir usando ambos métodos.

No eliminar los controles táctiles del árbol cada vez que cambie el dispositivo: ocultarlos o cambiar su presentación para evitar reconstrucciones, pérdida de foco y asignaciones repetidas.

### Excepciones configurables
- "Mostrar controles táctiles siempre".
- "Ocultar controles táctiles".
- Tamaño, opacidad, posición y separación de controles.
- Alternativa de un solo stick/controles simplificados cuando el diseño de la etapa lo permita.
- Reasignación de acciones y sensibilidad.

## 6. Tutoriales y pestañas de ayuda

No queremos ventanas tutoriales enormes. Se propone una ayuda progresiva de cuatro niveles:

### Nivel A — indicación contextual discreta
Una etiqueta pequeña, cerca del control relevante o en una esquina despejada:
- una acción;
- un icono/prompt dinámico;
- una frase corta;
- nunca más de una indicación primaria a la vez.

Aparece cuando el jugador llega por primera vez a un estado en el que esa acción es útil, no cada vez que entra a una escena.

### Nivel B — resaltado de un control
Solo si el jugador no descubre una acción importante:
- resaltar un único botón o zona;
- no oscurecer toda la pantalla;
- no bloquear cámara ni movimiento;
- completar automáticamente al usar la acción;
- permitir cerrar la sugerencia.

### Nivel C — pestaña/compendio de controles
Disponible desde pausa o una pequeña pestaña lateral:
- movimiento;
- cámara;
- interacción;
- evolución;
- controles táctiles;
- mando;
- teclado/ratón.
Muestra el esquema correspondiente al dispositivo activo y puede consultarse en cualquier momento.

### Nivel D — enciclopedia/registro de descubrimientos
Explica sistemas biológicos y ambientales con más detalle. La ayuda no tiene que repetir un tutorial de controles.

### Reglas contra saturación
- Máximo una tarjeta principal visible.
- Sin bloques de texto largos durante movimiento o peligro.
- No enseñar una acción antes de que exista una razón para usarla.
- No repetir una sugerencia ya completada.
- No forzar una pausa ni abrir un modal salvo en un caso indispensable.
- El jugador puede desactivar consejos o pedirlos de nuevo desde el compendio.
- Respetar tamaño de texto, contraste, lector de pantalla cuando la plataforma lo permita y controles de accesibilidad.

### Persistencia
Cada ayuda tiene un identificador estable y versión:
- `tutorial_id`;
- `version`;
- condición de aparición;
- evento que la completa;
- evento de cierre manual;
- prioridad y cooldown;
- categoría (control, supervivencia, evolución, navegación, accesibilidad).

Se registra por partida/perfil. Cambiar de teclado a mando no debe hacer que el juego vuelva a mostrar el mismo tutorial; solo cambian los iconos de las ayudas futuras.

## 7. Microcinemáticas, cinemáticas y feedback

Son sistemas distintos y no deben confundirse.

| Tipo | Para qué sirve | Duración orientativa | Interrumpe el control |
|---|---|---:|---|
| Feedback visual/sonoro | Recoger algo, impacto, respuesta de criatura, señal de UI | 0,1–1,5 s | No |
| Microcinemática | Descubrimiento notable, criatura rara, primera simbiosis, evento ambiental | 2–8 s; raras de 5 s o más | Lo mínimo; saltable y solo en contexto seguro |
| Cinemática narrativa | Inicio, cierre de etapa, acontecimiento principal | Según secuencia | Sí, con skip y opciones |
| Pantalla de carga | Esperar a que recursos/escena estén listos | Depende del tiempo real | Sí, solo mientras se carga |

### Microcinemáticas por descubrimiento

Se propone una escala de importancia:
- **Común:** feedback visual/sonoro breve; no mover cámara.
- **Interesante:** pequeña reacción o acercamiento local de cámara si no interfiere.
- **Raro/primera vez:** microcinemática de unos 5–8 s, con una puesta en escena breve y posibilidad de saltar.
- **Hito excepcional:** puede convertirse en una cinemática más larga si el acontecimiento cambia la historia de la partida.

Las microcinemáticas no deben dispararse solo por recoger cada objeto. Pueden activarse por:
- primera observación de una especie o variante realmente rara;
- primera simbiosis/endosimbiosis confirmada;
- comportamiento que el jugador no había visto;
- fenómeno astronómico o geológico singular;
- transición evolutiva importante;
- evento inesperado del ecosistema con consecuencias.

### Seguridad y continuidad
- No tomar control de la cámara durante combate, huida, caída, peligro inmediato o input crítico.
- Si el momento ocurre durante peligro, ponerlo en cola o sustituirlo por feedback sin cámara.
- Permitir skip inmediato.
- No repetir la misma microcinemática en cada encuentro; registrar descubrimiento visto por partida.
- No teletransportar ni cambiar el estado de la criatura al terminar.
- Mantener el mismo motor, modelos, materiales, iluminación y audio del juego. Se renderizan en tiempo real dentro de Godot; los vídeos prerenderizados no son el camino predeterminado.
- En calidad baja, reducir partículas, profundidad de campo y movimientos de cámara, pero conservar el sentido del acontecimiento.
- Una opción de accesibilidad permitirá reducir movimiento de cámara o desactivar microcinemáticas.

## 8. Pantallas de carga: función separada

Una pantalla de carga:
- aparece cuando hay carga real de recursos o preparación que justifica esperar;
- muestra el progreso real del cargador, no una barra inventada;
- puede mostrar una ilustración/diorama artesanal, un consejo o información sobre la partida;
- no presenta acontecimientos narrativos que se interpreten como cinemática;
- no sustituye los tutoriales interactivos;
- no debe aparecer artificialmente entre la cinemática de inicio y el primer momento jugable si la escena destino ya puede prepararse.

Cuando la carga es instantánea, no se añade una pantalla obligatoria para "ocultar" un salto visual. El handoff cinemática→gameplay se resuelve con preparación y match cut.

## 9. Crossplay futuro — requisitos de arquitectura, no implementación actual

El crossplay no se obtiene solo por detectar mando o teclado. Es una capa online adicional. Para no cerrarnos puertas:

### Mantener desde ahora
- acciones lógicas independientes de los dispositivos;
- simulación de mundo separada de nodos de UI y entrada física;
- guardados versionados con IDs estables para mundos, especies, linajes y eventos;
- datos de partida serializables sin guardar referencias a nodos o hardware;
- sistema de interfaz que cambia prompts sin alterar el estado de la partida;
- protocolos de eventos con versión y validación.

### Diseñar más adelante
- identidad y cuentas multiplataforma;
- autenticación, privacidad y consentimiento;
- matchmaking, invitaciones, grupos y presencia;
- transporte de red y servidores/hosts;
- sincronización de estado, predicción y reconciliación;
- compatibilidad de versiones y migración;
- medidas anti-trampas proporcionales al tipo de juego;
- moderación, reporte y seguridad social;
- restricciones de las tiendas/plataformas y certificación.

**No se elige todavía proveedor de backend ni modelo de hosting.** Primero debemos definir si el modo online será cooperativo, competitivo, persistente o una mezcla; cada uno tiene implicaciones distintas. El juego offline y la simulación individual seguirán funcionando aunque los servicios online no estén disponibles.

## 10. Orden de implementación recomendado

1. Validar el autoload `DetectorEntrada` y sus pruebas de clasificación.
2. Integrar sus prompts en una zona de ayuda del HUD y en pausa.
3. Aplicar la detección de modo a la etapa celular: mostrar/ocultar controles táctiles de manera segura.
4. Construir un compendio de controles que se abra desde pausa sin pausar forzosamente el juego cuando no sea deseado.
5. Implementar el gestor de pistas contextuales y su persistencia.
6. Conectar eventos de descubrimiento al sistema de microcinemáticas, empezando con una escena de prueba no crítica.
7. Probar teclado/ratón, dos familias de mandos, tacto en PC híbrido, tablet y teléfono.
8. Mantener el crossplay como diseño de arquitectura hasta que el modo online tenga definición aprobada.

## 11. Pruebas necesarias

### Automáticas
- clasificar tecla, ratón, joystick, botón de mando, toque y arrastre;
- confirmar que `mirar_izq/der/arriba/abajo` están en InputMap y producen los vectores esperados;
- ignorar eventos emulados;
- ignorar repetición de tecla, micro-movimiento y deriva de stick;
- comprobar que desconectar el mando activo vuelve al modo inicial;
- comprobar que los prompts salen del InputMap actual.

### Manuales
- Windows PC con ratón y teclado;
- controlador Xbox y PlayStation (o equivalentes disponibles);
- Moto G54;
- tablet;
- PC/portátil táctil o monitor táctil;
- cambio en caliente entre dispositivos sin reiniciar escena;
- orientación vertical/horizontal y diferentes escalas de UI;
- lector de pantalla, tamaño de texto y opción de reducir movimiento si la plataforma lo soporta.

No afirmar compatibilidad con un televisor táctil, consola, Steam Deck u otra plataforma hasta probar el hardware real y el método de entrada que expone su sistema operativo.

## 12. Referencias técnicas

- [Godot 4.7 — InputEvent](https://docs.godotengine.org/en/4.7/classes/class_inputevent.html): identificadores especiales de teclado, ratón y entrada emulada.
- [Godot 4.7 — InputEventScreenTouch](https://docs.godotengine.org/en/4.7/classes/class_inputeventscreentouch.html): eventos multi-táctiles y sus índices.
- [Godot 4.7 — Input examples](https://docs.godotengine.org/en/4.7/tutorials/inputs/input_examples.html): eventos de teclado, ratón, tacto y gestos.
- [Godot 4.7 — Controllers, gamepads and joysticks](https://docs.godotengine.org/en/4.7/tutorials/inputs/controllers_gamepads_joysticks.html): InputMap y compatibilidad de mandos; a partir de Godot 4.5 usa SDL 3 en escritorio, mientras Android/Web mantienen rutas específicas.
- [Godot 4.7 — DisplayServer](https://docs.godotengine.org/en/4.7/classes/class_displayserver.html): detección de capacidades de entrada táctil cuando la plataforma las expone.
- [Godot 4.7 — Input](https://docs.godotengine.org/en/4.7/classes/class_input.html): mandos conectados y nombre de dispositivo.

---
**Estado:** detector global añadido en rama de trabajo; prueba automatizada escrita, no ejecutada. Ayudas contextuales, microcinemáticas y adaptación visual aún son especificaciones, no sistemas terminados.