<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_ARRANQUE_CARGA_CONTROLES_Y_GUARDADO_EN_PAUSA_MAIN_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f136757d0fac3589070120829c562cc54f5b9995. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de arranque, carga, controles y guardado desde pausa en main

**Fecha:** 21-dic-2026  
**Base inspeccionada:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Archivos:** `juego/project.godot`, escenas `aviso.tscn`, `menu.tscn`, `inicio.tscn`, `carga.tscn`, `origen.tscn`; scripts `aviso.gd`, `menu.gd`, `carga.gd`, `cargador.gd`, `escena_celula.gd`, `pausa.gd`, `tema_hud.gd`, `cinematica_inicio.gd`, `consejos.gd`.  
**Método:** trazado estático de rutas/callbacks y lectura de Input handling; no se ejecutó Godot ni se probó hardware.

## 1. Flujo de arranque que realmente existe

El proyecto configura `res://escenas/aviso.tscn` como escena principal. La secuencia de main es:

1. **Aviso/identidad:** muestra «ESTUDIO SIN NOMBRE», avisos de ficción, destellos y audio.
2. **Menú 3D:** la pantalla de aviso llama a `Cargador.ir_a("res://escenas/menu.tscn", true, "arranque")`. La escena de carga completa el destino arranque y entra automáticamente al menú.
3. **Nueva partida:** el menú llama `Partida.nueva()` y luego `Cargador.ir_a("res://escenas/inicio.tscn", true, "partida")`.
4. **Cinemática:** `inicio.tscn` contiene la secuencia fija de aproximadamente 40,5 s del Big Bang/universo → galaxia → sistema joven → colisión → origen celular. El código crea un menú de pausa.
5. **Entrada a la protocélula:** al concluir la carga de una partida (nueva o continuar), la pantalla muestra «TOCA LA PANTALLA PARA EMPEZAR» y acepta touch, mouse o cualquier tecla pulsada; luego entra en la escena destino.
6. **Continuar:** el menú intenta cargar `Partida` y, si lo logra, pide `origen.tscn` directamente. No reproduce la cinemática de inicio.

La arquitectura de arranque ya tiene una separación funcional entre aviso, menú, carga, cinemática y etapa jugable. Sin embargo, el manejo de errores/entrada no ofrece todavía una experiencia consistente en todas las superficies.

## 2. Bloqueador de carga: no hay recuperación cuando falla una escena

En `carga.gd`:
- solicita `ResourceLoader.load_threaded_request(destino)`, pero no comprueba el código de retorno de esa solicitud;
- cuando `load_threaded_get_status()` devuelve `THREAD_LOAD_FAILED` o `THREAD_LOAD_INVALID_RESOURCE`, cambia el título a «No se pudo cargar» y sale de `_process()`;
- no ofrece reintentar, volver al menú, volver a la pantalla anterior ni seleccionar otro destino;
- el progreso se queda detenido, y el flujo de entrada a partida nunca aparece;
- en `_entrar()`, obtiene el recurso con `load_threaded_get(destino) as PackedScene` y lo pasa a `Cargador.entrar(sc)` sin validar que la escena no sea null ni manejar el error.

En `cargador.gd`, las llamadas `get_tree().change_scene_to_file()` y `change_scene_to_packed()` no comprueban su resultado. Si falla la transición, la aplicación no tiene un estado de recuperación claro.

**Impacto:** una ruta errónea, escena faltante/corrupta o error de carga puede dejar al usuario detenido en una pantalla sin salida útil. Esto no es equivalente al fallo de guardado de Continuar identificado en §14.90: son rutas de error independientes.

### Regresión necesaria
- Solicitar deliberadamente una escena inexistente y una escena que no sea PackedScene; verificar mensaje claro y botones «Reintentar» y «Volver al menú».
- Simular un recurso que falla al importar/cargar y verificar que la aplicación no queda bloqueada.
- Comprobar los códigos de retorno de `load_threaded_request`, `load_threaded_get` y cambios de escena.
- Verificar teclado, mando y tacto para activar la recuperación.
- Comprobar que reintentar no deja dos cargas/hilos en curso.

## 3. Guardado desde el menú de pausa: riesgo de escribir una instantánea obsoleta

### 3.1 Estado sincronizado a intervalos
En `escena_celula.gd`, cada frame avanza el simulador `sim.paso(delta, mov)`, pero las variables que se guardan se copian a `Partida` dentro de `_guardar()`:
- `Partida.pulsos = sim.pulsos_sentidos`;
- `Partida.mejoras = sim.mejoras.duplicate()`;
- `Partida.adn = sim.adn`;
- `Partida.macro = sim.macro`;
- luego `Partida.guardar()`.

La función `_guardar()` se invoca desde `_process()` una vez que `t_guardado > 20.0` (si no es captura) o al completar la etapa. Por tanto, durante el intervalo entre autoguardados, el estado vivo del simulador puede ser más reciente que el estado estático `Partida`.

### 3.2 Acción del menú de pausa
`Pausa._ready()` crea «Guardar y volver al menú», cuyo callback hace:
`Ajustes.guardar(); Partida.guardar(); get_tree().paused = false; Cargador.ir_a(menu)`.

Ese callback guarda el objeto estático `Partida`, pero no llama a un método de `escena_celula` para sincronizar el simulador vivo. No existe un contrato/callback de «antes de guardar» que obtenga el snapshot actual de la escena.

**Consecuencia probable:** si el jugador recoge moléculas, gana ADN, evoluciona una parte, siente pulsos o cambia de posición y pulsa «Guardar y volver al menú» antes de la siguiente sincronización de 20 segundos, el archivo puede contener el último snapshot previo, no el estado que acaba de jugar. Se pierde ese progreso reciente aunque el botón diga «Guardar».

Esta conclusión se deriva del flujo estático; no se ejecutó la situación ni se modificaron partidas.

### 3.3 Corrección recomendada
- Definir una interfaz explícita de guardado para escena jugable (por ejemplo, método `preparar_guardado()` o señal/servicio de snapshot) que primero copie estado de `SimCelula` a `Partida`, y después persista.
- El botón de pausa debe solicitar a la escena actual el snapshot completo antes de ejecutar `Partida.guardar()`.
- No duplicar la lógica de sincronización en varios callbacks; centralizarla en un solo contrato.
- Al salir por cierre/segundo plano, confirmar el snapshot con la capa de ciclo de vida (Android) cuando se implemente.
- Añadir una prueba: avanzar 19 s, cambiar recursos/ADN/posición/parte, guardar desde pausa, recargar y comprobar que todos los valores coinciden con el último frame jugado.

## 4. Controles y navegación por plataforma

### 4.1 Configuración global
`project.godot` no contiene una sección `[input]` con acciones personalizadas, mapas de mando ni dead zones. El juego utiliza comprobaciones directas de teclas/eventos dentro de scripts.

### 4.2 Protocélula
`escena_celula.gd` implementa:
- teclado: WASD y flechas para movimiento horizontal; E/Shift para subir; Q/Ctrl para bajar; Space para la acción;
- ratón: arrastrar con botón izquierdo para mirar; rueda para zoom;
- touch: joystick virtual en la zona izquierda (42% de la pantalla) y arrastre en el lado derecho para mirar; botones táctiles separados para subir/bajar.
- no se encontraron manejadores de `InputEventJoypadButton`, `InputEventJoypadMotion` ni una capa de mapeo de mando en main.

La simulación soporta movimiento 3D, pero eso no implica compatibilidad con mando de consola. El detector de entrada de PR #41 es una rama futura/no integrada y sus pruebas no se ejecutaron ni se validaron con un mando físico (ver la reconciliación #40–#45).

### 4.3 Foco de botones y accesibilidad
`TemaHud.boton()` y `TemaHud.boton_menu()` asignan explícitamente `focus_mode = Control.FOCUS_NONE`. Esto afecta botones principales del menú y de pausa:
- no se puede recorrer el menú con Tab/flechas/Enter de forma normal;
- no se puede navegar por foco usando un mando que dependa del sistema de foco de Godot;
- no existe indicación visual de foco accesible para teclado/mando.

Que los botones respondan a mouse/touch no cubre la navegación de consola ni accesibilidad de teclado.

### 4.4 Pantallas de aviso, carga y menú
- `aviso.gd` se puede saltar con touch o mouse después de 1 s, pero no con Escape/tecla, gamepad ni Android back.
- `carga.gd`, una vez listo el destino partida, acepta touch, mouse o cualquier tecla. No filtra Escape ni asigna una acción semántica de «continuar».
- `menu.gd` no define navegación para teclado/mando ni un manejo propio de Android back. En móvil oculta «Salir», pero no ofrece una navegación de vuelta/confirmación propia.
- `Pausa.gd` sí gestiona Escape, el botón táctil de pausa y `go_back_requested` cuando el root lo expone. No incluye controles de mando; además, sus botones están creados con foco desactivado por `TemaHud`.

### 4.5 Ajustes no persistidos al reanudar
Los sliders de música/efectos del menú de pausa actualizan los valores en memoria y los buses, pero no llaman a `Ajustes.guardar()` en cada cambio ni al pulsar «Reanudar». Si se reanuda y luego se cierra la aplicación antes de otra acción que guarde ajustes, el cambio puede perderse. El cambio de calidad y el checkbox de FPS sí llaman a `Ajustes.guardar()`.

## 5. Matriz de disponibilidad en main

| Superficie | Main actual | Límite |
|---|---|---|
| Teclado en protocélula | WASD/flechas, E/Shift, Q/Ctrl, Space, Escape para pausa | No InputMap central, no foco en botones, sin remapeo |
| Ratón | Arrastre izquierdo para mirar, rueda zoom, botones UI | No hay camino equivalente de cámara en menú por tacto/mando |
| Touch | Joystick táctil, mirar arrastrando en la zona derecha, botones subir/bajar, UI | No se validó Moto G54 ni rotación/resoluciones |
| Mando | No implementado en main | PR #41 solo detector preliminar, no control completo ni prueba física |
| Android back | Pausa durante escena de juego/cinemática (si root signal disponible) | Aviso/menú no tienen política de navegación/back |
| Navegación por foco | No: botones TemaHud fijan FOCUS_NONE | Bloquea navegación accesible y de consola basada en foco |
| Error de carga | Texto «No se pudo cargar» | Sin retry, back, menú ni fallback; Cargador no comprueba Error |
| Guardar desde pausa | Escribe `Partida` | Puede guardar snapshot anterior al último estado de `SimCelula` |
| Sliders de pausa | Aplican música/efectos en vivo | Reanudar no persiste esos cambios |

## 6. Pruebas de regresión propuestas

1. **Carga:** recurso inexistente, importación fallida, recurso no PackedScene, retry y volver al menú.
2. **Guardado desde pausa:** jugar menos de 20 s desde el último autosave, cambiar todos los campos, guardar desde pausa y reabrir.
3. **Foco UI:** navegar completamente por menú y pausa con Tab, flechas, Enter y Escape; comprobar foco visible.
4. **Mando:** ejes/botones físicos, dead zones, reconexión, mandos Xbox/PlayStation/generic, y cambio en caliente a touch/teclado.
5. **Android back:** desde aviso, menú, carga, cinemática, protocélula y pausa; validar comportamiento consistente.
6. **Touch:** orientación vertical/horizontal, múltiples dedos, joystick y mirar simultáneo, pérdida de foco/interrupción del sistema.
7. **Ajustes:** mover sliders de pausa, reanudar, cerrar normalmente y reabrir; verificar persistencia.
8. **Carga/escala:** destinos con y sin carga, cambios repetidos, doble pulsación, escena lenta y falta de memoria.

## 7. Recomendaciones y autoridad

- Corregir primero la ruta de error de carga y el contrato de snapshot antes de solicitar prueba manual de guardado al PO.
- Centralizar entradas mediante acciones semánticas/InputMap, no añadir más comprobaciones directas por tecla.
- Habilitar foco de controles y estados de foco visibles; probar teclado, mando y touch como dispositivos de primera clase.
- No declarar soporte de mando o consola hasta implementar el mapeo y validar hardware físico.
- Mantener la prueba de menú/teclado/mando dentro de la matriz de aceptación 010A (§14.87); CI/headless no sustituye revisión PO ni hardware.
- No modificar scripts, escenas ni proyecto durante la auditoría. Cualquier corrección debe quedar en rama separada con respaldo SHA, test de regresión no destructivo y aceptación del PO.

**Estado:** auditoría estática del recorrido de arranque, carga, controles y guardado desde pausa completada para main SHA indicado. No se ejecutó Godot ni se probaron teclado/mando/touch físicos.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.105. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
