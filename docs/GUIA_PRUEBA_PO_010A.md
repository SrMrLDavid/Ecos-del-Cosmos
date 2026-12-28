# Guía de prueba del Product Owner — ORIGIN 001 / 010A

**Estado:** borrador de guía para la candidata interna de 010A. No entregar como versión final hasta que la Puerta A se cierre.  
**Motor:** Godot 4.7.2 estable.  
**Renderizador:** Compatibility.  
**Revisión exacta:** consultar `MANIFIESTO_VERSION.txt` incluido en la raíz del ZIP que acompañe esta guía. No usar esta guía con otro ZIP o SHA sin comprobar el manifiesto.

## 1. Qué se entrega

La candidata de revisión debe incluir el proyecto fuente Godot completo dentro de `juego/`, esta guía y un manifiesto que identifique:
- commit SHA exacto;
- fecha de preparación;
- versión del motor;
- configuración del renderizador;
- contenido del ZIP;
- limitaciones conocidas;
- SHA-256 del archivo ZIP, entregado fuera del propio ZIP o en el manifiesto de entrega.

Esta revisión no debe presentarse como una versión final del juego. La apertura y la historia siguen siendo una puesta en escena técnica cuyo guion, diálogos, voz y canon esperan la decisión del PO.

## 2. Antes de abrir

1. Descomprime el ZIP completo en una carpeta normal de tu PC. No ejecutes el proyecto directamente desde dentro del ZIP.
2. Abre Godot **4.7.2 estable**.
3. En el gestor de proyectos elige **Importar** y selecciona `juego/project.godot`.
4. Espera a que termine la importación inicial de recursos. La primera importación puede tardar más que los siguientes arranques.
5. Abre el proyecto y pulsa **F6** solo si estás ejecutando una escena individual para diagnóstico. Para la prueba normal, usa **F5 / Ejecutar proyecto**, que inicia la escena principal `aviso.tscn`.
6. En la primera prueba usa calidad **Auto** o **Baja**, especialmente en el PC antiguo. No cambies todavía ajustes avanzados del controlador gráfico.

**Resultado esperado:** la importación termina sin errores rojos de scripts o recursos ausentes; aparece el aviso inicial y después el menú principal.

Si el motor ofrece una opción para abrir el proyecto en modo seguro por errores de importación, no la uses para la prueba normal: anota el error exacto primero.

## 3. Menú principal y opciones

En el menú principal prueba lo siguiente:

- **Nueva partida:** inicia una partida en una ranura libre. Si todas están ocupadas, debe informar qué ranura reemplazar y pedir confirmación.
- **Partidas:** abre las tres ranuras. Comprueba que cada una indique si está vacía, guardada, recuperada desde copia, dañada o protegida por una versión futura.
- **Continuar:** solo debe aparecer/activarse si existe una partida legible. No debe iniciar una partida nueva cuando falla la lectura.
- **Opciones:** recorre el panel completo. Comprueba los controles de volumen **General, Música, Ambiente y Efectos**; cambia calidad entre Auto/Baja/Media/Alta y vuelve al menú.
- **Créditos:** comprueba que el panel se abra y se pueda cerrar.
- **Salir:** en PC debe cerrar el juego sin bloquearse.

En Opciones, mueve cada deslizador y comprueba si el cambio afecta al bus correspondiente. No hace falta poner el volumen al máximo: con un cambio moderado basta. La calidad gráfica completa se aplica al reentrar en la escena; el mensaje de la interfaz debe explicarlo.

**Resultado esperado:** los paneles se abren y cierran sin quedar apilados, los controles no se salen de la pantalla y la navegación vuelve al menú principal.

## 4. Partidas y protección de guardados

Realiza esta secuencia con cuidado:

1. En **Partidas**, elige una ranura vacía y usa **Nueva aquí**.
2. Inicia la partida.
3. Después de avanzar un poco en la etapa celular, abre Pausa y selecciona **Guardar y volver al menú**.
4. Regresa a **Partidas** y comprueba que la ranura muestra la etapa, la duración y la semilla.
5. Usa **Exportar** en esa ranura. Copia el texto que empieza por `ECOS1:` y guárdalo en un archivo de texto fuera de la carpeta del juego.
6. Si tienes otra ranura vacía, usa **Importar**, pega el código y confirma. Debe aparecer una copia de la partida en la ranura elegida.
7. No borres tu única partida de prueba hasta confirmar que la exportación/importación funcionó.

Pruebas adicionales, solo si tienes una copia de seguridad:
- Borrar una ranura debe pedir confirmación.
- Reemplazar una ranura ocupada debe pedir confirmación e indicar cuál se reemplazará.
- Una ranura de versión futura debe quedar protegida; esta versión no debe borrarla ni sobrescribirla.
- Una ranura recuperada desde `.bak` debe mostrarse como copia recuperada.

**Resultado esperado:** crear, guardar, continuar, exportar e importar no destruye una partida sin confirmación. La exportación es una cadena de respaldo, no una firma de seguridad.

## 5. Apertura y entrada al mundo

1. Desde el menú, inicia una nueva partida.
2. La apertura comienza automáticamente. Comprueba que la secuencia cambia de escala y de escenario, que los botones siguen accesibles y que no aparecen pantallas negras prolongadas.
3. Pulsa **Omitir** o **Espacio**. Debe entrar a la escena jugable sin pedir confirmaciones adicionales.
4. Repite el inicio una segunda vez y deja correr la apertura completa. Comprueba el cierre y la entrada a la protocélula.

La secuencia actual es una presentación procedural provisional. No evalúes como canon definitivo el relato, los diálogos, la duración final o la música: esos aspectos siguen pendientes de decisión del PO.

**Resultado esperado:** tanto omitir como dejar terminar la apertura permiten entrar en la protocélula. La cámara no debe quedarse con un zoom o una orientación extraños al comenzar a jugar.

## 6. Etapa jugable actual: protocélula

Esta es la única etapa jugable que incluye la candidata. Las etapas Procariota, Eucariota, Colonia, Animal y Criatura aparecen en el plan, pero todavía no son contenido jugable de esta versión.

### Controles de PC

| Acción | Control |
|---|---|
| Moverse | W, A, S, D o flechas |
| Subir | E o Shift |
| Bajar | Q o Ctrl |
| Acción contextual | Espacio |
| Mirar | Mantener botón izquierdo del ratón y arrastrar |
| Acercar/alejar cámara | Rueda del ratón |
| Pausa / volver atrás | Escape |

### Controles de mando

- Stick izquierdo: movimiento.
- Stick derecho: mirar.
- Botón A: acción.
- Hombros/bumpers configurados: subir y bajar.
- Botón de pausa/atrás: pausar o volver según el contexto.

La detección del mando y el nombre de los botones pueden variar entre modelos/controladores; anota el dispositivo si las indicaciones no coinciden.

### Controles táctiles

- Joystick virtual: mover.
- Botones ▲/▼: subir y bajar.
- Deslizar: mirar.
- Botón contextual: dividir/evolucionar.
- Botón Pausa: abrir el panel de pausa.

### Recorrido jugable

1. Muévete por el hábitat y recoge **lípidos, aminoácidos y nucleótidos**. Cada grupo necesita alcanzar 8 unidades.
2. Observa las barras de química/membrana y el aviso de peligro. Evita permanecer en zonas peligrosas si la membrana empieza a bajar.
3. Cuando los tres grupos químicos estén completos, debe aparecer la acción **Dividir**.
4. Pulsa **Dividir**. Deben aparecer dos células hijas y una microcinemática titulada **Una vida se divide**.
5. Durante el momento de descubrimiento se ocultan temporalmente los controles ordinarios. Comprueba que el botón **Omitir** funciona y que la cámara, los controles y la pausa vuelven a su estado anterior.
6. Tras la división, sigue explorando y percibe **tres pulsos del Eco**. La interfaz debe avanzar hasta Pulsos 3/3 y completar la etapa.
7. Abre la evolución si has reunido ADN suficiente. Comprueba que los costes y las piezas disponibles se muestran y que una mejora adquirida cambia el organismo.

Los pulsos aparecen periódicamente; el anillo de onda debe atravesar el entorno. Si has evolucionado el mecanorreceptor, comprueba que la indicación direccional responde al pulso.

**Resultado esperado:** la química permite dividirse una sola vez; la primera división dispara el momento de descubrimiento; omitir lo cierra sin dejar la cámara o controles descompuestos; la etapa se completa al sentir los tres pulsos.

## 7. Pausa y guardado durante el juego

1. Abre Pausa con Escape, el botón de pausa o el control equivalente.
2. Comprueba que la simulación se detiene.
3. Prueba **Reanudar**.
4. Abre Pausa de nuevo y ajusta General/Música/Ambiente/Efectos y calidad.
5. Activa/desactiva **Mostrar rendimiento** si quieres revisar FPS y memoria.
6. Usa **Guardar y volver al menú**. Luego regresa a la misma ranura mediante Continuar o Jugar.

**Resultado esperado:** al pausar no avanza la simulación; al reanudar sigue desde el mismo estado; al volver al menú el guardado está disponible.

## 8. Compatibilidad y rendimiento

Prueba primero en el PC donde puedas observar la consola/logs. Después, si es posible, repite en el PC antiguo y en el Motorola Moto G54.

En cada equipo anota:
- sistema operativo y modelo;
- CPU, GPU y memoria RAM aproximadas;
- resolución y modo de ventana/pantalla;
- calidad configurada;
- FPS aproximados y si hay tirones;
- tiempo de primera importación y de carga;
- errores visuales, cierres, congelaciones o fallos de audio.

No fuerces la calidad Alta en un dispositivo débil para la primera ejecución. Empieza con Auto/Baja y repite con Media solo si es estable.

**Limitación conocida:** las pruebas CI usan Linux, Xvfb y Mesa llvmpipe a 1280×720. No certifican la Radeon HD antigua, Windows, Android, el Moto G54, el consumo de batería, la temperatura ni la calidad auditiva real.

## 9. Capturas y reporte de incidencias

Por cada incidencia, registra:
1. Paso exacto de esta guía.
2. Qué esperabas que ocurriera.
3. Qué ocurrió realmente.
4. Equipo, sistema operativo, resolución y calidad.
5. Captura o vídeo, si ayuda.
6. Log de Godot, si aparece un error.

Prioriza incidencias que impidan iniciar, guardar, continuar, moverse, dividirse, pausar o completar la etapa. También informa si una interfaz tapa información o si el texto no cabe en pantalla.

No tienes que depurar ni modificar scripts: basta con reproducir el problema y describirlo.

## 10. Qué no se debe considerar terminado

- La historia, los diálogos, las voces y el canon de la apertura.
- Las etapas posteriores a la protocélula.
- Certificación de rendimiento en dispositivos físicos.
- Escucha y calibración auditiva final en PC/Android.
- Exportación ejecutable Windows/Android, mientras el paquete no indique expresamente una build exportada y probada.

La aceptación de 010A solo se registra cuando el PO confirma que la revisión exacta del manifiesto cumple tras completar sus pruebas.


## Addendum — paquete candidato actual

La guía corta y vigente para el ZIP fuente actual es `docs/GUIA_PRUEBAS_010A.md`. El paquete fuente no contiene ejecutable Windows ni APK; no se declara exportación probada mientras no exista preset y build verificada. Esta guía extendida se conserva como referencia de pruebas detalladas.
