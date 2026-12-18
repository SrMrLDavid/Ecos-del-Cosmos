# Microcinemáticas y acontecimientos raros

**Línea:** ORIGIN 001 / 010A.5.2.  
**Estado:** arquitectura implementada y pruebas headless Godot 4.7.2 superadas en CI #50410166470; revisión visual física y aceptación del PO pendientes.

## 1. Qué es una microcinemática

Una microcinemática es un momento breve, opcional y localizado que realza un acontecimiento excepcional del mundo. No sustituye la jugabilidad, una cinemática narrativa larga, la pantalla de carga ni el feedback cotidiano.

Duración prevista: 2–8 segundos. La primera implementación usa 5,4 segundos:
- acercamiento de cámara;
- breve pausa visual para contemplar el acontecimiento;
- retorno progresivo al encuadre anterior.

No se baja arbitrariamente la tasa de fotogramas para simular stop-motion. La sensación artesanal debe venir del movimiento, peso, anticipación, materialidad y puesta en escena.

## 2. Reglas de activación

El sistema solo admite identificadores explícitos:
- \`primera_division\` — conectado en la primera versión;
- \`primera_simbiosis\` — permitido, sin disparador conectado;
- \`primera_especie_rara\` — permitido, sin disparador conectado;
- \`comportamiento_inusual\` — permitido, sin disparador conectado;
- \`hito_evolutivo\` — permitido, sin disparador conectado.

Condiciones:
1. No puede haber otra microcinemática activa.
2. La escena no debe estar en pausa.
3. El identificador debe pertenecer a la lista permitida.
4. El identificador no debe haberse mostrado antes en la sesión actual.
5. Debe existir una cámara y un foco válidos.
6. La duración solicitada debe estar entre 2 y 8 segundos.

No activar estos momentos en cada recogida, colisión menor, sonido, pulso o acción repetida. La selección de sucesos debe basarse en hitos reales de la simulación, no en temporizadores arbitrarios.

## 3. Primera división celular

El primer disparador integrado está en \`escena_celula.gd\`:
- solo se comprueba después de que \`SimCelula.dividir()\` haya tenido éxito;
- requiere \`sim.divisiones == 1\`;
- no se ejecuta en capturas automáticas;
- posiciona las dos células hijas en el mismo instante en que se crean, antes de congelar la simulación;
- llama a la actualización visual de las hijas antes de congelar la escena y utiliza como foco el punto medio entre sus posiciones globales visibles;
- muestra un título y una explicación breve sobre el origen común y la aparición de dos hijas.

El mensaje de texto es una primera redacción funcional, no un diálogo ni un canon narrativo. El PO puede sustituirlo en la revisión de experiencia.

## 4. Congelación y retorno

Mientras dura el momento:
- la simulación celular no ejecuta pasos;
- no avanza el tiempo de juego ni el guardado periódico;
- se ocultan el botón de pausa y los controles de movimiento/acción;
- el nodo de microcinemática sigue procesando la cámara y el panel;
- se conserva el manejador de Atrás previo y se sustituye temporalmente por la acción de omitir;
- `MicrocinematicaDivision.liberar()` restaura ese manejador si la escena se abandona mientras el momento sigue activo.

Al finalizar:
- se restaura exactamente la transformación global de cámara y su FOV originales;
- se restaura el manejador de Atrás anterior;
- se vuelven a mostrar los controles;
- la simulación continúa en el siguiente paso, sin salto del estado celular.

La microcinemática no llama a \`get_tree().paused\`: el árbol no se pausa globalmente, porque el panel y la cámara necesitan seguir animándose. La escena anfitriona congela explícitamente su propia simulación.

## 5. Cómo omitir

Se puede omitir de inmediato por:
- botón táctil/ratón «Omitir»;
- acción principal de teclado o mando;
- Atrás/Escape;
- botón Atrás del sistema Android.

El filtro de teclado/mando se procesa antes que el panel de pausa para evitar que Escape abra una pausa oculta debajo de la microcinemática. Los clics y toques del botón «Omitir» siguen entrando por la UI.

## 6. Memoria y persistencia

- Los identificadores vistos se guardan en memoria estática durante la sesión actual.
- Omitir también marca el momento como visto para que no vuelva a insistir.
- No se modifica el formato de guardado ni se escribe historial de microcinemáticas en la partida.
- Una sesión nueva del proceso puede volver a mostrar el hito cuando la partida y sus reglas lo permitan; esta política se revisará junto con la persistencia de descubrimientos.

## 7. Audio y presentación

La primera versión conserva el audio normal de juego y no introduce un nuevo sting obligatorio. El sistema reutiliza la dirección visual artesanal del tema UI (tarjeta de papel, insignia, tipografía y foco). Los momentos posteriores podrán añadir audio específico cuando el hito y la mezcla lo justifiquen.

## 8. Pruebas y límites

La prueba \`prueba_microcinematica.gd\` cubre:
- rechazo de eventos cotidianos no permitidos;
- exclusión de dos microcinemáticas simultáneas;
- límite de sesión por identificador;
- rechazo mientras el árbol está pausado;
- acercamiento de cámara/FOV;
- restauración exacta al omitir y al finalizar naturalmente;
- primera división: actualización y separación real de las dos hijas, foco de cámara, pausa/aviso/controles/joystick;
- omisión por Atrás del sistema y restauración del manejador anterior;
- Escape/Atrás y acción principal antes de que el manejador de pausa capture el evento;
- liberación del componente mientras el momento sigue activo y restauración de un manejador externo;
- comprobación de que la escena celular está conectada al componente desacoplado.

Ejecución: https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50410166470. Resultado: importación y pruebas dirigidas (cinemática, traspaso y microcinemática) correctas; batería funcional/UI general correcta. El audio sigue registrando aserciones «Fallos: 0», pero Godot termina con código 134 al cerrar el runner; además persisten avisos de recursos/RID retenidos en algunas pruebas antiguas. Son advertencias separadas de los resultados de microcinemática.

Las pruebas headless no sustituyen la revisión visual del encuadre, los subtítulos y la lectura en pantalla física.

## 9. Extensiones futuras

No conectar nuevos disparadores hasta que los sistemas correspondientes emitan eventos verificables:
- simbiosis estable entre linajes;
- primera catalogación de una especie extraordinaria;
- comportamiento emergente excepcional;
- hito de evolución con cambio morfológico legible;
- acontecimiento astronómico o geológico de gran rareza.

La microcinemática debe ser consecuencia del acontecimiento, nunca una recompensa automática por cada interacción.
