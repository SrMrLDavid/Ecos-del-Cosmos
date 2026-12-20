# Integración de entrada multiplataforma y prompts dinámicos — 010A.6

**Fecha:** 2026-12-18  
**Proyecto:** ORIGIN 001-PROTOTYPE / 010A.6.  
**Estado:** detector e integración inicial implementados y probados en CI; pruebas físicas y expansión a todas las etapas pendientes.  
**CI histórica de referencia:** https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50413508643 (rama antigua #51; no valida por sí sola la reconciliación #60).

## 1. Contrato entre entrada y presentación

La simulación consume acciones lógicas, no nombres de teclas ni marcas de mandos. La capa Entrada mantiene el InputMap y ofrece vectores de movimiento/mirada. La capa DetectorEntrada observa eventos reales y decide qué representación de controles debe mostrar la UI.

- Entrada: qué acción se está ejecutando.
- DetectorEntrada: qué dispositivo fue usado deliberadamente por última vez.
- UI: cómo describir la acción actual a partir de ese dispositivo.

Cambiar de dispositivo no reinicia una escena, partida o animación.

## 2. Componentes implementados

### DetectorEntrada

- Autoload DetectorEntrada, script juego/scripts/nucleo/detector_entrada.gd.
- Modos: teclado/ratón, mando y táctil.
- Signal modo_cambiado(modo, dispositivo_id, nombre_dispositivo).
- APIs públicas: modo_actual, modo_texto(), usa_controles_tactiles(), hay_mando_conectado(), etiqueta_accion().
- Funciones estáticas de clasificación y familia para pruebas.
- PROCESS_MODE_ALWAYS para seguir observando cambios cuando el árbol está pausado.
- Limpieza de joy_connection_changed en _exit_tree().

### Entrada y InputMap

- controles.json incorpora mirar_izq, mirar_der, mirar_arriba, mirar_abajo en el stick derecho.
- Entrada.mirar() entrega un Vector2 mediante Input.get_vector().
- La protocélula consume la mirada del stick derecho con delta de tiempo.
- Ratón y arrastre táctil conservan sus rutas específicas.

### Entrada táctil

EntradaTactil no procesa como táctil un InputEventScreenTouch/InputEventScreenDrag marcado con DEVICE_ID_EMULATION. Evita que un gesto emulado cambie el modo y/o encienda un joystick que el jugador no está usando.

## 3. Política de cambio de dispositivo

| Evento | Resultado |
|---|---|
| Tecla física pulsada, sin repetición | Teclado/ratón |
| Clic o movimiento real significativo | Teclado/ratón |
| Botón o eje de mando por encima del umbral | Mando |
| Toque/arrastre real | Táctil |
| Tecla repetida, micro-movimiento o deriva débil | No cambia |
| Ratón/tacto emulado | No cambia |
| Conectar un mando sin usarlo | No cambia |
| Desconectar el mando activo | Regresa al modo inicial del dispositivo |

Umbrales actuales: movimiento de ratón 2,5; arrastre 4; eje de mando 0,55. Son valores de partida; no se declaran óptimos sin pruebas de hardware.

En móvil, cuando DisplayServer expone capacidad táctil, el modo inicial es táctil. En escritorio híbrido empieza en teclado/ratón y cambia al recibir un evento táctil real. No se infiere la existencia universal de un digitalizador táctil a partir de la forma del equipo.

## 4. Familias de mandos

Se intenta identificar Xbox, PlayStation y Nintendo mediante el nombre que proporciona el sistema. Para otros dispositivos se usan posiciones físicas («botón inferior», «botón derecho», etc.) en lugar de inventar un símbolo.

La identificación por nombre es una heurística. El comportamiento con un mando real debe probarse por sistema operativo, controlador y plataforma; no se afirma compatibilidad certificada de cada dispositivo.

## 5. Integración visual actual

### Menú
Etiqueta discreta «Entrada activa» en el pie del menú; se actualiza por modo_cambiado.

### Pausa
Indica el dispositivo activo y el prompt de la acción Atrás. Mantiene la señal conectada mientras la pausa existe y la desconecta al salir.

### Protocélula
- Tarjeta compacta en esquina inferior izquierda.
- Texto adaptado a teclado/ratón, mando o tacto.
- Joystick flotante solo en modo táctil y mientras está siendo usado.
- Cambio de modo reinicia gestos táctiles y limpia el vector táctil residual.
- La tarjeta se oculta durante microcinemática.
- Stick derecho controla la mirada/cámara.

En estas tres escenas, el detector se obtiene dinámicamente desde /root/DetectorEntrada. Esto evita que los scripts dependan del nombre global de un autoload al compilarse en pruebas SceneTree aisladas. En el juego normal el nodo sigue siendo el autoload global.

## 6. Pruebas automatizadas

juego/pruebas/prueba_detector_entrada.gd contiene 34 aserciones:
- clasificación de teclado, ratón, tacto, mando y entradas emuladas;
- umbrales y exclusión de repetición/deriva;
- familias Xbox, PlayStation, Nintendo y genérica;
- etiquetas de botones;
- InputMap y vector de mirada;
- cambio real táctil → mando;
- regreso al modo inicial al desconectar el mando activo;
- actualización de etiquetas de menú y pausa.

CI #50413508643:
- Godot 4.7.2 descarga y checksum: éxito;
- importación: éxito;
- pruebas dirigidas de apertura, traspaso y microcinemática: éxito;
- prueba del detector: 34/34 aserciones;
- batería funcional/UI existente: éxito;
- diagnóstico de audio: aserciones sin fallos, pero el runner termina con código 134 al cerrar; queda como advertencia.
- algunos tests antiguos reportan recursos/RID retenidos; se conservan los logs para investigar su limpieza.

## 7. Trabajo pendiente

1. Prueba física en Windows: teclado/ratón, mando Xbox y PlayStation; revisar botones y ejes reales.
2. Prueba táctil en Moto G54 y tablet; verificar orientación, multitáctil y sensibilidad.
3. Prueba en portátil/PC híbrido: tocar, pasar a ratón y volver a tacto sin reiniciar; evitar falsos cambios por emulación.
4. Revisar colisiones visuales, tamaños y visibilidad de la tarjeta de ayuda en todos los HUD y proporciones.
5. Extender prompts a nuevas etapas y pantallas según se vayan construyendo.
6. Diseñar la pestaña/compendio de controles y persistencia de tutoriales contextuales. Todavía no existe una biblioteca persistente de tutoriales.
7. Revisión de accesibilidad: tamaño/contraste, reducir movimiento y lectura asistida según soporte de plataforma.

## 8. No implementado

- No se ha implementado autenticación, matchmaking, servidores, sincronización ni crossplay.
- No se ha elegido backend online.
- No se ha completado todavía una pestaña global de tutoriales persistentes.
- No se ha validado hardware físico en todos los sistemas.
- No se debe fusionar PR #41 en paralelo sobre la cadena acumulada: parte de una base anterior y solapa archivos que ya cambiaron en 010A.5/010A.6. La funcionalidad necesaria se ha portado selectivamente a 010A.6.

**Regla de aceptación:** pasar CI headless es validación técnica; no sustituye la revisión visual del PO ni las pruebas en el hardware objetivo.

## 8. Reconciliación sobre la cadena actual de 010A

Los cambios se han trasladado desde la implementación histórica PR #51 a PR #60, rama `chatgpt/ORIGIN001-010A6-reconciliada-20261220`, basada en PR #59 SHA `d1f0be8e0f97321a07b897759f5f0e99d810d3ec`. Se conserva el detector, los prompts adaptativos, el stick derecho, los filtros de entrada emulada y el presupuesto de muestras del shader. La prueba de detector (34 comprobaciones) y la de transición visual se ejecutarán nuevamente en la base reconciliada; los resultados anteriores #50413508643 solo son evidencia histórica.
