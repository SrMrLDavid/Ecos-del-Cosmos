# INV-04G — Relación entre el Eco, la respuesta biológica y la capa audiovisual

> Fecha: 01-ene-2027  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (borrador; sin integrar)  
> Método: lectura estática cruzada de `sim_celula.gd`, `microbios.gd`, `escena_celula.gd`, `aviso.gd`, `cinematica_inicio.gd`, `sonido.gd`, `sonidos.json` y `default_bus_layout.tres`. No se ejecutó el juego ni se escucharon archivos/recetas.

## 1. Conclusión

El Eco ya tiene una base funcional más rica que un simple efecto visual: hay una fuente espacial, un frente de onda que se propaga, detección de cruce por parte de la célula y de microorganismos, estados de sobresalto/alejamiento, contracción y cambio de pigmento. Sin embargo, su presentación audiovisual está acoplada a señales bastante explícitas (sonido de pulso, destello, temblor y onda luminosa). Esto ofrece un punto concreto para evolucionar hacia la dirección solicitada: una señal más orgánica, sutil y con respuesta física distribuida, sin eliminar la mecánica que ya existe.

## 2. Cadena funcional confirmada

### 2.1 Simulación de la onda

- `SimCelula` programa un pulso cada 14 segundos (`PERIODO_PULSO`), con velocidad radial declarada de 30 unidades/s.
- Cada emisión crea un origen espacial aleatorio a una distancia aproximada de 140–220 unidades respecto de la célula.
- El radio crece mientras el pulso está activo; la célula detecta el cruce cuando la diferencia entre radio y distancia cae dentro del ancho de detección.
- Al detectar el frente, la célula incrementa `pulsos_sentidos` y fija `estremecimiento = 1.0`.
- El pulso termina al superar radio 450.

### 2.2 Respuesta de otros organismos

- `Microbios` recibe el origen, radio y un identificador de cada pulso.
- Detecta el cruce del frente mediante un intervalo barrido entre el radio anterior y el actual; evita perder el evento por un cuadro largo y limita cada reacción a una vez por pulso.
- El autómata pasa de deriva a sobresalto y luego a alejamiento; su comentario identifica explícitamente como simplificación jugable, no hecho científico demostrado, que el microbio localice el origen y se aleje deliberadamente.
- El renderizador lee excitación, pigmento y escala individuales; durante el sobresalto contrae el organismo y cambia su respuesta visual. Es una base real para animación ambiental distribuida.

## 3. Capa audiovisual que acompaña el evento

### 3.1 Protocélula

Cuando se emite un pulso, `escena_celula.gd` solicita el efecto sintetizado `pulso` a -6 dB y muestra la concha esférica. Cuando la célula detecta el frente y el estremecimiento supera 0,98, reproduce `membrana` y `eco`, muestra el aviso «Algo vibra…» y lanza un destello que se desvanece en 0,7 s. La cámara también recibe un pequeño desplazamiento proporcional al estremecimiento.

El efecto `pulso` tiene una receta de 1,5 s y tres capas sinusoidales próximas a 196–180 Hz; `eco` tiene 0,9 s y dos capas tonales. No se ha escuchado el resultado, así que no se afirma que suene molesto; sí se confirma que el evento tiene varias señales simultáneas que merecen una revisión perceptual conjunta.

### 3.2 Aviso inicial

La secuencia de aviso también dispara `Sonido.efecto("pulso", -3.0)` al comenzar. Por tanto, el mismo timbre no está reservado exclusivamente al Eco de la etapa celular: también se oye al presentar el aviso inicial. Esto puede reducir su singularidad narrativa y conviene decidir si es intencional.

### 3.3 Cinemática

La fase de origen crea una onda que cruza la escena y hace estremecer a la célula. La música de cinemática usa un reproductor local y el bus `MusicaCinematica`; el bus existe en `default_bus_layout.tres` y se enruta a `Musica`. Al salir de la escena, el reproductor local se libera. Esto es distinto de la puerta persistente `Sonido`, que gestiona efectos, ambientes y música de etapa.

## 4. Hallazgos y oportunidades

1. **La simulación ya contiene la respuesta ecológica básica.** No hace falta inventar un sistema nuevo para que otros organismos reaccionen al Eco: ya hay detección de onda, sobresalto, alejamiento y modulación visual. El siguiente paso de diseño debería extender y hacer legible esa reacción, no sustituirla.
2. **El evento de la célula concentra demasiadas señales en una ventana breve.** Sonido de membrana + eco, aviso, destello y movimiento de cámara se activan alrededor del mismo umbral. Para la dirección de Eco discreto, se puede estudiar una jerarquía: respuesta física primero, variación de material/animación después y señal sonora breve/espacial solo cuando aporte información.
3. **La onda visual actual es principalmente una concha luminosa.** El shader usa un borde Fresnel aditivo. No se ha localizado en esta cadena una deformación física del agua, del decorado o del entorno por el paso del frente. Los microbios sí cambian su estado y forma; el decorado actual no demuestra una respuesta ambiental equivalente.
4. **El sonido de pulso también aparece en el aviso inicial.** Debe confirmarse si se busca un motivo sonoro recurrente o si el aviso debería tener una identidad separada.
5. **La receta no equivale a una aprobación auditiva.** El JSON advierte que las recetas son borradores pendientes de oído humano. Las pruebas de audio con dispositivo Dummy pueden comprobar estructura y señal numérica, pero no el timbre, la fatiga ni la percepción en altavoces/auriculares reales.

## 5. Propuesta de evolución (no implementada)

- Mantener intacta la detección determinista de la onda y los estados de microorganismos.
- Separar la intensidad de simulación de la intensidad audiovisual: un pulso puede tener efecto biológico sin producir siempre un destello o un sonido destacado.
- Añadir respuesta ambiental de baja amplitud según medio y proximidad: oscilación lenta de partículas/sedimento, flexión mínima de filamentos, vibración de membrana y cambios de refracción/iluminación muy localizados. Debe ser compatible con Compatibility y no requerir simulación fluida costosa.
- Hacer que la respuesta de cada organismo dependa de su sensibilidad y orientación, reutilizando los parámetros individuales ya existentes.
- Evaluar el audio por capas aisladas y en mezcla, con control de volumen y opción de reducir destellos/temblor. No subir ni sustituir archivos hasta tener evaluación auditiva y derechos verificados.
- Distinguir el motivo del aviso del motivo del Eco si la repetición no tiene una función narrativa deliberada.

## 6. Pruebas recomendadas

| Prueba | Qué verificar | Criterio observable |
|---|---|---|
| Pulso en semilla fija | origen, velocidad, radio y momento de cruce | repetible con la misma semilla y paso de simulación |
| Microbios | una reacción por organismo y por ID de pulso | no se duplica ni se pierde al variar FPS |
| Respuesta visual | contracción, pigmento y desplazamiento | visible sin destello agresivo ni salto de cámara |
| Entorno | partículas/decorado reaccionan con amplitud pequeña | el jugador percibe el paso por el medio, no un flash |
| Audio | pulso, membrana y eco aislados y mezclados | sin picos molestos, repetición fatigante ni enmascaramiento |
| Accesibilidad | reducir destellos/temblor y ajustar volumen | la mecánica sigue siendo comprensible sin esos efectos |

## 7. Límites y decisiones

- No se ejecutó Godot ni se midieron FPS, memoria o latencia.
- No se escucharon los OGG ni las recetas sintetizadas.
- No se inspeccionaron visualmente recursos LFS.
- No se modificó runtime, datos, buses ni archivos de audio.
- No se declara que el Eco esté terminado: la simulación de microorganismos está implementada en esta etapa, pero la interacción física general con el ambiente y la aprobación audiovisual siguen pendientes.
- Este informe no autoriza integrar cambios en `main` ni fusionar PR.

## 8. Archivos contrastados

- `juego/scripts/etapas/celula/sim_celula.gd`
- `juego/scripts/etapas/celula/microbios.gd`
- `juego/scripts/etapas/celula/escena_celula.gd`
- `juego/scripts/vista/aviso.gd`
- `juego/scripts/vista/cinematica_inicio.gd`
- `juego/scripts/nucleo/sonido.gd`
- `juego/datos/sonidos.json`
- `juego/default_bus_layout.tres`
