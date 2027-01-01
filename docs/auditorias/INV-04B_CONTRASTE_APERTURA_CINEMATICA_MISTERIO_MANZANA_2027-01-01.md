# INV-04B — Contraste de la apertura actual con el misterio de la manzana encerrada

> Fecha: 01-ene-2027  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> Alcance: lectura estática de la escena de aviso, menú, cinemática de inicio, tabla de etapas y documentos de diseño del Eco/Protocélula.  
> Estado: auditoría documental; no se modificó código ni se rediseñó la cinemática en runtime.

## 1. Resultado principal

La apertura que existe en código todavía es una cinemática cósmica genérica de aproximadamente 40,5 segundos. Su propio encabezado declara que la historia, los diálogos y el motivo narrativo siguen abiertos y que solo se implementó la puesta en escena técnica.

Las seis fases implementadas son:
1. expansión del universo;
2. galaxia;
3. sistema planetario joven;
4. colisión o evento cósmico;
5. formación/enfriamiento del mundo;
6. origen celular.

El flujo actual es aviso → menú → nueva partida/inicio → cinemática → primera etapa jugable. Al terminar o saltar la cinemática, el controlador registra el traspaso y carga la primera etapa jugable que devuelve `Etapas.inicial()`: Protocélula, mediante `res://escenas/origen.tscn`.

**La apertura actual no implementa el misterio de la manzana dentro de un recipiente cerrado.** En el código inspeccionado no hay objeto manzana, recipiente, plano doméstico, ocultamiento del universo dentro del recipiente ni revelación posterior de la manzana restaurada. Tampoco hay un guion narrativo que articule ese motivo. La cinemática actual llega directamente desde la expansión cósmica hasta la protocélula.

## 2. Diferencia con la dirección narrativa comunicada

La nueva dirección comunicada por el responsable del proyecto es:
- presentar una manzana dentro de un recipiente cerrado (tipo tupper) como misterio de apertura;
- mostrar que, mientras el interior permanece oculto, se forma un universo;
- más adelante revelar la manzana restaurada, vinculando el misterio inicial con lo que se ha presenciado.

Esta idea no debe traducirse automáticamente en una escena literal que explique todo. El contraste debe conservar el misterio y construir una relación visual/temporal entre el objeto cotidiano, el universo y la revelación. No se han definido todavía planos, duración, montaje, sonido ni explicación diegética exacta.

## 3. Relación con el diseño anterior del Eco

`docs/DISENO_Origen_Eco.md` conserva la premisa previa: una señal sonora antigua atraviesa la galaxia y despierta/guía la primera vida; la vida no llega transportada por un meteorito o cápsula. `docs/DISENO_PROTOCELULA.md` mantiene los pulsos del Eco como mecánica central de percepción, dirección y sintonía.

La manzana/recipiente y el Eco no deben declararse incompatibles sin una decisión de diseño. Una posible separación de responsabilidades que requiere aprobación es:
- **misterio de la manzana:** marco narrativo de la apertura y del universo oculto;
- **Eco:** fenómeno que conecta la historia cósmica con el despertar y evolución de la vida dentro del juego.

Esta separación es una hipótesis de reconciliación, no una decisión implementada. Hay que decidir qué relación existe entre ambos, qué se revela y qué permanece sin explicación. No atribuir a la manzana la creación biológica ni convertirla en vehículo de vida si eso contradice la intención del proyecto.

## 4. Flujo y arquitectura confirmados

| Archivo | Evidencia observada | Consecuencia |
|---|---|---|
| `juego/scripts/vista/aviso.gd` | Presenta avisos y utiliza `Sonido.efecto("pulso")`. | El aviso actual no presenta el recipiente/manzana. |
| `juego/scripts/vista/menu.gd` | Inicia música `ambiente_origen` y prepara la nueva partida desde el menú. | El cambio de apertura debe respetar continuidad de música y menú. |
| `juego/scripts/vista/cinematica_inicio.gd` | Declara seis fases cósmicas, 40,5 s y motivo narrativo abierto. | Es el principal controlador que requiere diseño/revisión. |
| `juego/escenas/inicio.tscn` | Instancia `cinematica_inicio.gd`. | La escena de entrada está concentrada en este controlador. |
| `juego/scripts/nucleo/etapas.gd` | La primera etapa jugable es Protocélula. | El final de la apertura debe conservar el traspaso correcto. |
| `juego/escenas/origen.tscn` | Instancia `scripts/etapas/celula/escena_celula.gd`. | No reemplazar la escena jugable al rehacer el prólogo. |

El controlador llama a `Cargador.ir_a(Etapas.escena_de(Etapas.inicial()), false)` tanto al saltar como al terminar. La revisión no encontró que la apertura actual registre una revelación de la manzana ni una decisión narrativa persistente.

## 5. Hallazgos relacionados con sonido

La cinemática crea un `AudioStreamPlayer` local y carga `res://audio/tema_cinematica.ogg`, enviándolo al bus `MusicaCinematica`. El bus existe en `default_bus_layout.tres` y envía a `Musica`; al salir, la cinemática detiene el reproductor y libera su stream. Esta ruta es explícita y no es un consumidor de `burbuja.ogg` ni de `pulso_eco.ogg`.

El aviso y la etapa Protocélula utilizan `Sonido.efecto("pulso")`, que el catálogo actual sintetiza mediante una receta; no utiliza el archivo `pulso_eco.ogg`. Por tanto, el archivo OGG sigue sin consumidor explícito confirmado en las rutas inspeccionadas. El audio de la cinemática debe revisarse junto con el nuevo montaje: no se debe asumir que el tema actual encaja con el misterio de la manzana.

## 6. Diseño que falta antes de tocar runtime

1. **Estructura narrativa:** definir el prólogo, el ocultamiento, la formación del universo y la revelación posterior.
2. **Relación manzana/universo:** decidir si el recipiente contiene literalmente el universo, si actúa como metáfora o si la relación se mantiene ambigua.
3. **Continuidad temporal:** determinar cómo se conecta la revelación de la manzana restaurada con el comienzo de la exploración cósmica y el nacimiento de la vida.
4. **Relación con el Eco:** conservar su papel jugable/narrativo sin inventar una explicación que cierre prematuramente el misterio.
5. **Montaje y cámara:** separar planos macro del recipiente, transiciones de escala y planos cósmicos; determinar qué se ve y qué se oculta.
6. **Audio:** diseñar capas orgánicas y silencios; evitar usar el OGG `pulso_eco` por su nombre sin escucharlo y confirmar su procedencia.
7. **Interacción:** preservar botón de saltar, transiciones, captura automatizada y traspaso de cámara/estado a Protocélula.
8. **Variación procedural:** decidir qué partes de la secuencia son fijas y cuáles dependen de semilla/eventos cósmicos para que el misterio conserve coherencia en partidas distintas.

## 7. Pruebas de aceptación futuras

La implementación no se considerará completa solo porque el script compile. Se deberán separar:
- validación de parseo/importación y pruebas automatizadas;
- reproducción completa de la cinemática y de la opción de saltar;
- confirmación visual del recipiente, la manzana, el universo y la revelación;
- continuidad de sonido, transición y estado de partida;
- repetición con más de una semilla;
- aceptación del responsable del proyecto.

Criterios mínimos:
- el misterio inicial se entiende como pregunta, no como exposición explicativa;
- el universo se forma mientras el recipiente permanece cerrado/oculta su interior, según el montaje que se apruebe;
- la revelación posterior de la manzana restaurada tiene continuidad visual y narrativa;
- el paso a Protocélula sigue funcionando al terminar y al saltar;
- no se rompe la generación procedural ni el registro de partida.

## 8. Evidencias y estado

| Archivo | SHA Git |
|---|---|
| `juego/scripts/vista/cinematica_inicio.gd` | `aac09ca7b6c3445fa5cafb8b0a700d3d87146337` |
| `juego/scripts/vista/aviso.gd` | `7bf825e4d14b33a18e137c8eb2521af055eacce5` |
| `juego/scripts/vista/menu.gd` | `41efebed6998b85de64af111523a09e6680fe982` |
| `juego/scripts/nucleo/etapas.gd` | `d9430d4c429e78b70b1d63a07b3598ab9db203aa` |
| `juego/default_bus_layout.tres` | `d5a120f07dd323a2afbcefe0307dc3275133a9f2` |
| `docs/DISENO_Origen_Eco.md` | `d7a018421105a288529f758ad478771dabceccc9` |
| `docs/DISENO_PROTOCELULA.md` | `7ad9de9d0f606fe0acdcf54488c84fb901e88c55` |

**Estado:** contraste estático completado. La nueva dirección narrativa está identificada como brecha respecto a la implementación actual. No se modificó runtime ni se añadió una interpretación no aprobada. Próximo paso: preparar una propuesta de guion/estructura de planos y reconciliarla con el Eco antes de programar la nueva cinemática.
