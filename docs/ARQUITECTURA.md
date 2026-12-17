# Arquitectura (reconstrucción, entrada 012)

```
juego/scripts/
  nucleo/    Ajustes, Cargador (autoload), Consejos, Partida (guardado v2), Escala, Etapas
  ciencia/   Universo, Ciencia  (determinista, sin dibujo)
  planeta/   PlanetaProc, FormasPlaneta
  etapas/
    celula/      MundoMicro, SimCelula (simulación), DecoradoMicro, escena_celula (vista+HUD), Criatura, Genoma
    superficie/  prototipo de la etapa 6 (fuera del flujo)
  vista/     aviso, carga, menú, cinemática, laboratorio de planetas
  ui/        TemaHud, Pausa
```
Reglas: la simulación (`Sim*`, `Mundo*`) nunca dibuja ni toca nodos; se prueba en headless. Una etapa nueva = una fila en `Etapas.LISTA` + una carpeta en `etapas/`. El núcleo no cambia.

## Escala (nucleo/escala.gd)
- 1 unidad = 1 µm en la etapa celular. Una célula de 2 µm a 30 µm/s tardaría 9,3 h en cruzar 1 m: por eso nunca se nada de un extremo a otro del hábitat.
- Cada etapa tiene `u_m` (metros por unidad); crece con el cuerpo.
- Velocidades de juego vs. reales (Escala.LOCOMOCION) declaradas, con sus concesiones.

## Mundo celular (etapas/celula/mundo_micro.gd)
- **Parche periódico de 160 µm**: sin paredes; se ve la imagen más cercana de cada molécula.
- **Mapa macro en mm**: la posición en el hábitat cambia por corrientes (entrada hacia la pluma, pluma ascendente, remolinos, marea) más tu nado. Compresión ×10 declarada en el reloj del mapa.
- Solo hay límites reales: suelo y superficie/hielo.
- **Gradientes**: calor, peligro y riqueza química dependen de la posición macro. Más cerca de la fuente: más nutrientes y más peligro.
- **Decorado**: se coloca según la posición macro (chimenea, sedimento, piedras, superficie, gotas, rayos); sus distancias están comprimidas y no a escala.
- 5 hábitats con perfil propio (fumarola, poza termal, océano bajo hielo, poza de marea, gotas atmosféricas).

## Núcleo: Eventos, Registro, Etapas (ORIGIN001-E003)
- **`Eventos`** (`nucleo/eventos.gd`): bus de eventos. `suscribir(nombre, Callable)`, `desuscribir`, `emitir(nombre, datos, registrar=true)`. Receptores con **método con nombre** (una lambda no se puede cancelar); un objeto liberado se desuscribe solo; máximo 32 receptores por evento. Eventos existentes: `ETAPA_INICIADA`, `PARTIDA_GUARDADA`, `PARTIDA_CARGADA`, `AJUSTE_CAMBIADO`, `PAUSA_CAMBIADA`, `ESCENA_CAMBIA`. Hoy **solo `Registro` los consume**; los consumidores de juego llegan con las entradas 004 a 011. Los eventos frecuentes se emiten con `registrar=false`.
- **`Registro`** (`nucleo/registro.gd`): anillo de las últimas 200 acciones, volcado a `user://registro.log` cada ~3 s y en momentos clave (guardar, pausa, cambio de escena, app a segundo plano). Al arrancar, si la sesión anterior no terminó con «cierre limpio», conserva su rastro en `user://registro_anterior.log` y lo anota. `Ajustes.registro(msg)` ahora escribe aquí (el antiguo `registro.txt` ya no se usa). Límite: un cierre brusco puede perder hasta ~3 s de rastro; un cierre del sistema en Android no avisa, así que «sin cierre limpio» no distingue entre fallo, cierre forzado y cierre del sistema.
- **`Etapas`**: `escena_de(id)` e `inicial()` son la única forma de saber a qué escena ir; ningún script escribe rutas de etapas. `validar()` comprueba la tabla. **`Escala`**: una etapa desconocida deja rastro y usa 1 m/unidad en lugar de cerrar el juego.
- Consultar el rastro de una sesión: `registro.log` y `registro_anterior.log` en la carpeta de datos del usuario (en Godot: Proyecto → Abrir carpeta de datos de usuario).

## Plataforma: Entrada, Calidad, laboratorio (ORIGIN001-E004)
- **`Entrada`** (`nucleo/entrada.gd`): las acciones (`mover_*`, `subir`, `bajar`, `accion`, `pausa`) salen de `datos/controles.json` y se registran en `InputMap` una sola vez. Teclado, mando y táctil se leen igual: `Entrada.mover()`, `Entrada.vertical()`, `Entrada.es(ev, "accion")`. **Ninguna escena lee teclas directamente** (lo comprueba `prueba_arquitectura`).
- **`EntradaTactil`**: joystick flotante (izquierda) + arrastre para mirar (derecha), sin nodos; la escena dibuja el círculo. Reemplaza el código táctil que estaba duplicado en la célula y en el mundo jugable.
- **`Calidad`** + `datos/calidad.json`: perfiles baja/media/alta como datos (partículas, paso de modelado, Hz de animación, MSAA, escala mínima). `Ajustes` sigue decidiendo el nivel base (manual o por dispositivo) y delega los parámetros aquí.
- **`VigilanteCalidad`** (puro): mide FPS por ventanas de 3 s y degrada según la política: primero la resolución de render (`scaling_3d_scale`, bilineal), luego el nivel de efectos; sube en orden inverso con histéresis. Solo actúa en modo "auto". El cargador le pasa cada fotograma; las acciones quedan en el `Registro` y en el evento `calidad_cambiada`.
- **Laboratorio de rendimiento** (`escenas/lab_rendimiento.tscn`, botón en el menú): 16 pruebas (glow, niebla, tonal, MSAA, escala, partículas CPU/GPU, translúcidos, lectura de pantalla y de profundidad, luces, sombra, combinado) sobre una escena de referencia; guarda `lab_rendimiento.json` (campo `dibujos_max` = máximo de llamadas de dibujo observado en la ventana, no un promedio; «software conocido detectado» es una heurística por nombre del adaptador). Con render por software el informe lo declara y los números no valen como GPU.
- `Entrada.toque_minimo(dpi, pantalla, vista)`: tamaño de 48 dp en unidades de vista. **Preparado y probado como función, aún no aplicado a los botones** (se aplica en la 006).

## Persistencia: Partidas (ORIGIN001-E005)
- **`Partidas`** (`nucleo/partidas.gd`) maneja 3 ranuras en `user://partidas/` (`ranura_N.json`, `.bak`, `.tmp`) y recuerda la ranura activa. `Partida` sigue siendo el estado en memoria y usa la ranura activa.
- **Escritura segura:** se escribe `.tmp`, se **relee y valida**, se rota lo actual a `.bak` (solo si lo actual es sano) y se renombra. Un corte a medio escribir deja la partida anterior intacta.
- **Suma de comprobación** (SHA-256 de los datos) dentro de cada archivo: detecta cortes y corrupción **accidental** aunque el JSON siga siendo válido. **No es una firma**: no protege contra quien edite los datos a propósito (no se pretende). Estados de una ranura: `vacia`, `ok`, `copia` (se usó el `.bak`), `danada`, `futura` (formato más nuevo; no se borra ni se pisa sin avisar).
- `nueva()` usa la primera ranura libre; solo pisa una si las 3 están ocupadas (`Partida.nueva_pisa()`). `cargar()` cae a la ranura legible más reciente si la pedida falla.
- **Migración:** la partida anterior (`user://partida.json`) se copia a la primera ranura **libre** (una ocupada, aunque esté dañada, no se toca) y los archivos viejos se **renombran** a `.migrada` solo si la copia quedó escrita y verificada; si algo falla se dejan donde estaban y se reintenta al arrancar.
- **Nunca se destruye lo ilegible:** si hay que escribir sobre un archivo dañado o de formato futuro, se conserva como `ranura_N.json.danada`. `Partida.nueva_pisa()` = no queda ranura libre (ocupada ≠ usable); `nueva_posible()` es falso si las 3 son de formato futuro (se bloquea, no se pisa). Corregido tras la revisión de ChatGPT (PR #8). `Partida.migrar()` encadena un paso por versión (hoy v1→v2).
- **Exportar/importar:** código de texto `ECOS1:` + base64 de datos comprimidos con la misma suma; `importar()` valida (formato, tamaño descomprimido ≤ 4 MB, suma, versión) y **no reemplaza una ranura ocupada** salvo que quien llama pase `reemplazar = true` tras confirmar con el jugador.
- **`Partida.guardar_ahora()`:** la escena en juego registra un `recolector` con su estado vivo; la pausa, el paso a segundo plano y el cierre lo usan para guardar.
- **Aún sin pantalla:** el selector de ranuras, exportar/importar y el aviso de «partida recuperada de la copia» **no tienen interfaz** (la hace la 006 Navegación y menús); el evento `ranura_recuperada` ya existe.

## Navegación y menús: Pantallas (ORIGIN001-E006)
- `nucleo/pantallas.gd` (**puro**): pila de pantallas de un menú (`abrir`, `atras`, `volver_a`, tope de 8), patrón móvil «atrás otra vez para salir» (`doble_atras(ms)`, el reloj lo da quien llama) y los textos/reglas de cada ranura (`resumen_ranura`, `acciones_ranura`, `pisa`, `mensaje_importar`).
- **Atrás**: acción `atras` en `datos/controles.json` (Esc, botón B del mando). `Entrada.al_atras` es el único gancho: la escena activa lo registra y lo quita al salir (menú, pausa, laboratorio de rendimiento). `Cargador` conecta `go_back_requested` (botón atrás de Android, `quit_on_go_back=false`) a `Entrada.atras()`; sin manejador, o durante un cambio de escena, se ignora. Orden de cierre en el menú: confirmación → pantalla más alta → (raíz, móvil) doble pulsación → salir.
- **Menú** (`vista/menu.gd`): pantallas `principal`, `partidas`, `codigo` (exportar/importar), `laboratorios`, `opciones`, `creditos`. La confirmación (`_confirmar`) es una ventana aparte con velo que bloquea lo de debajo; ninguna acción destructiva (borrar, nueva aquí sobre una ranura con algo, importar sobre una ocupada) se ejecuta sin ella.
- **Selector de partidas**: 3 tarjetas con estado, etapa, tiempo jugado, semilla y fecha, y acciones Jugar / Nueva aquí / Exportar / Importar / Borrar activadas según `Pantallas.acciones_ranura`. Una ranura de versión futura no admite ninguna acción.
- `Partida.nueva(ranura)`: crea la partida en la ranura elegida; rechaza una inválida o de versión futura sin tocarla.
- `Partidas.leer_codigo` descarta de entrada los códigos cuya longitud no es múltiplo de 4 (base64 cortado) para no provocar errores del motor.
- **Táctil**: `TemaHud.ajustar_toque(raiz, viewport)` sube el alto de botones y deslizadores al mínimo de `Entrada.toque_minimo` (48 dp, acotado entre 40 y 96 unidades). Solo agranda. Aplicado al menú y a la pausa; **no** a la HUD de juego ni a los laboratorios.
- Pruebas: `escenas_prueba_navegacion.tscn` (pila, atrás, selector, exportar/importar con confirmación, nueva aquí, pausa, mínimos táctiles). Capturas: `escenas_captura_menu.tscn` (necesita render, xvfb).

## Adaptación a la pantalla (ORIGIN001-E006A)
- Causa del defecto que vio el PO en el teléfono: al agrandar los botones al mínimo táctil (≈80 unidades de vista en un Moto g54), la columna del menú principal medía 748 > 720 y se salía; con vistas más bajas se salían también Partidas, el código y la pausa. El proyecto usa `canvas_items` con aspecto «keep» (1280×720 lógicos, barras negras si la proporción no coincide), así que lo que se sale es contenido más alto que la vista.
- `TemaHud.centrar(panel, ancho)`: panel centrado que crece desde su centro. `TemaHud.encajar(c, vp)` / `encajar_siempre(c, vp)`: reduce el panel (escala uniforme, mínimo 0.5, nunca agranda) para que quepa entero, y se recalcula al cambiar su contenido, al mostrarse y al cambiar el tamaño de la ventana. Aplicado al menú (todas las pantallas y la confirmación), pausa, panel de evolución y de fin de etapa, y paneles de la cinemática.
- `TemaHud.dpi_prueba` / `pantalla_prueba`: simulan la densidad de un teléfono en pruebas y capturas.
- Prueba: `escenas_prueba_pantalla.tscn` abre el menú en 5 vistas (PC 1280×720, Moto g54 simulado, 1280×540, 854×480, 800×360) y exige que cada pantalla, la confirmación y la pausa queden dentro. Sin `encajar` falla en 4 de las 5 (comprobado).
- **Fuera de alcance, sin hacer:** HUD de juego y laboratorios no se reajustan; no se cambió el aspecto del proyecto a «expand» (usaría todo el ancho del teléfono, pero obliga a revisar cinemáticas y HUD uno a uno); sin zona segura para muescas/esquinas redondeadas.

## Convenciones (las hace cumplir `pruebas/prueba_arquitectura.gd`)
1. **La simulación no dibuja ni lee entrada.** `ciencia/*`, `sim_*.gd`, `mundo_micro`, `genoma`, `escala`, `etapas`, `sdf_malla` y `version` no usan nodos, `Input`, `get_tree()`, `preload` ni archivos.
2. **Solo `Partidas`, `Ajustes`, `Datos` y `Registro` tocan archivos.**
3. **Los números de diseño viven en `juego/datos/*.json`** (hábitats, partes, escalas, locomoción) y se leen con `Datos.catalogo()/obtener()`. No se copian al código. Un id inexistente devuelve `{}` y deja el motivo en `Datos.errores`.
4. **Cada catálogo tiene esquema** en `Datos.ESQUEMAS`; `Datos.validar_todo()` debe devolver una lista vacía. Un catálogo nuevo se agrega ahí.
5. `null` en un JSON significa «sin límite físico»; `MundoMicro.perfil()` lo convierte a ±INF.

## Guardado v2
`version, semilla, etapa, completadas, pulsos, mejoras, adn, macro, segundos`. Escritura tmp → .bak → .json. Carga con copia de respaldo y migración v1→v2. Autoguardado cada 20 s en la etapa celular.

## Cómo se integran los repositorios
Ver PLAN_MAESTRO.md y ESTUDIO_REPOSITORIOS.md. En esta entrada se adoptó la jerarquía de escalas de GODS (galaxia → sistema → planeta → superficie) como diseño de `Escala`/`Etapas`; no se copió código. El código de Hoimar/Planet-Generator (LOD por cuadtree) y de GODS (generación de galaxia) se adapta en H5/H6, donde se necesita.

## Audio (ORIGIN001-E007)
- **Buses**: `Musica`, `Ambiente`, `Efectos`, `Interfaz` → `Master` (con limitador). Los crea `Sonido.preparar_buses()`; `Ajustes.preparar_buses/aplicar_volumen` solo delegan.
- **Ajustes de volumen** (guardados en ajustes.json): `maestro`, `musica`, `ambiente`, `efectos` (Interfaz sigue a Efectos). Un ajustes.json antiguo sin `maestro`/`ambiente` conserva los valores por defecto.
- **`Sintesis`** (puro, en la lista de archivos puros): convierte una receta JSON en muestras (`efecto`, `ambiente`) y mide (pico, RMS, Goertzel, costura). No toca nodos ni archivos.
- **`Sonido`**: interfaz estática para las escenas: `Sonido.efecto(id, db, tono)`, `Sonido.ambiente(habitat)`, `Sonido.musica(id, db)`, `atenuar`, `segundo_plano`, `estado`. Las escenas no crean reproductores propios (salvo la cinemática de inicio).
- **Recetas** en `datos/sonidos.json` (efectos, ambientes por hábitat, música). Los valores son un primer borrador **sin oír**: se afinan por el oído del PO.
- **Generación**: los ambientes (bucles de 8-10 s, 11025 Hz, empalme sin costura) se generan en `WorkerThreadPool` (gana la última petición) y se guardan en caché; los efectos (22050 Hz) se pregeneran al arrancar. Cada tarea escribe en su propio contenedor: compartir un `Array` entre hilos corrompió la memoria al cerrar (detectado y corregido en esta entrada).
- **Herramienta**: `pruebas/exportar_audio.gd` escribe WAV de todo para escucharlos fuera del juego.

## Microbio sensorial (ORIGIN001-E010p)
Ampliación pequeña autorizada por el PO (2026-12-16). `scripts/etapas/celula/microbios.gd` (puro) + `datos/microbios.json`.
- 3–8 individuos por parche; posición y sensibilidad salen de la semilla de la partida. Autómata de 3 estados: DERIVA → SOBRESALTO (~0,4 s) → ALEJAMIENTO (~2 s) → DERIVA. Reaccionan una vez por pulso cuando el frente pasa por su posición (cada uno con su ancho de detección, algunos más sensibles que la célula).
- No comen, no se reproducen, no atacan, no persiguen. Su estado NO se guarda. Sin firma sonora propia (primero se define la identidad sonora general).
- Ciencia: mecanosensibilidad microbiana [R]; localizar el origen de la onda y alejarse de él deliberadamente es una simplificación jugable [X], no biología demostrada.
- E010 v2 (correcciones tras la revisión de ChatGPT, PR #31): deriva y rumbo con **paso fijo** (1/30 s, tope de 8 pasos acumulados) → el movimiento propio no depende de la tasa de cuadros; el cruce del frente se detecta por **intervalo barrido** (radio anterior → nuevo) → un cuadro largo no se salta la banda; se eliminó el parámetro `velocidad_pulso` sin uso; la deriva es agitación local en el agua que se mueve con la corriente (la corriente desplaza el mapa `macro`, no el parche; igual que las moléculas), por eso no se suma `flujo_actual`. Garantía real: misma semilla + misma posición de la célula y mismo pulso = mismo comportamiento, con cualquier tasa de cuadros.
- Dibujo: un MultiMesh (1 llamada de dibujo). Coste: ~10 µs por paso en el PC de pruebas (software, sin medir en el Moto g54).
- Prueba: `pruebas/prueba_microbios.gd` (determinismo, 3..8, solo reaccionan al frente, permanecen en el parche, alejamiento extremo a extremo, sin estado guardado).
