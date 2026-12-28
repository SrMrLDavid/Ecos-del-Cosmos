<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/PROPUESTA_E_IMPLEMENTACION_CONSOLA_ADMIN_PRUEBAS_2026-12-26.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: bb70c521e3a694932fc8d3e0897f48e141ecee03. Copia preservada sin cambiar su estado de autoridad. -->

# Modo administrador y consola de pruebas

**Fecha:** 2026-12-26  
**Estado:** primera integración en rama separada; pendiente CI y revisión de funcionamiento.  
**Rama:** `chatgpt/ORIGIN001-admin-consola-pruebas-20261226`  
**Base:** HEAD de PR #62 al iniciar el trabajo.

## Objetivo

Evitar reiniciar partidas, repetir la apertura completa o esperar la recolección natural de recursos para inspeccionar cinemáticas, biología, evolución, interfaz y sistemas. Las herramientas permanecen en el proyecto para futuras etapas, pero solo se activan de forma explícita y no alteran partidas por sí solas.

## Diseño funcional

- Autoload global `ConsolaAdmin`, disponible entre cambios de escena.
- Botón táctil/ratón «Admin» solo en escenas que declaran el grupo `admin_objetivo`; F10 es el atajo de teclado mediante el catálogo común de controles.
- Entrada por clave, sesión desbloqueada en memoria y botón para volver a bloquear.
- Consola con historial limitado para no crecer indefinidamente.
- Cada escena implementa una interfaz acotada (`admin_estado` y `admin_ejecutar`). El núcleo no manipula arbitrariamente nodos internos de escenas.
- Los comandos desconocidos o no soportados por la escena devuelven un mensaje y no hacen nada.
- No se anuncian como accesibles las etapas que todavía no tienen escena jugable.

## Acceso y seguridad

La clave inicial solicitada como ejemplo es `10127921`; el script compara su SHA-256 y no conserva la clave en texto plano. El desbloqueo dura solo la sesión actual y no se guarda dentro de la partida. **Esto es una barrera de comodidad para pruebas locales, no seguridad real:** el cliente y el hash se pueden inspeccionar o modificar; no debe usarse para proteger datos, cuentas, multijugador ni economía. En un futuro modo público, la consola deberá quedar desactivada en compilaciones de distribución o protegida por configuración de compilación/servidor.

## Comandos iniciales

Generales:
- `ayuda`, `estado`, `etapas`.

Cinemática:
- `fase 0` a `fase 5`: saltar directamente a expansión, galaxia, sistema joven, impactos, mundo enfriado u origen celular.
- `omitir_cinematica`: entrar a la etapa inicial sin repetir el recorrido.

Protocélula:
- `llenar_quimica`: completar lípidos, aminoácidos y nucleótidos.
- `adn [cantidad]`, `membrana [0-100]`.
- `dividir`: solicitar división conservando la microcinemática.
- `desbloquear_evolucion`: preparar una prueba completa de la etapa y guardar explícitamente el estado resultante.
- `pulsos`: completar los ecos requeridos tras la división.
- `evolucionar [parte]`: aplicar una parte del catálogo; sin argumento lista las partes.

Los comandos que cambian recursos/progreso se ejecutan únicamente después de escribirlos. Los comandos cambian el estado en memoria; al desbloquear la consola, `Partida.modo_pruebas` bloquea todo guardado normal durante esa sesión. El bloqueo persiste aunque se cierre la consola y solo se restablece al cerrar y volver a abrir el juego. Así se evita contaminar las ranuras normales.

## Futuras extensiones

El mismo contrato permitirá agregar herramientas de inspección y saltos a etapas de procariota, eucariota, colonia, animal y criatura cuando existan escenas reales. También se podrán añadir generación de organismos/linajes, selección de morfologías, condiciones planetarias, ecos físicos, animación procedural/IK, reproducción, migración y eventos ecológicos. No se habilitarán saltos a una fase ficticia o incompleta.

## Archivos de la primera integración

- `juego/scripts/nucleo/consola_admin.gd`
- `juego/project.godot` (autoload)
- `juego/datos/controles.json` (atajo F10)
- `juego/scripts/etapas/celula/escena_celula.gd` (estado y comandos de protocélula)
- `juego/scripts/vista/cinematica_inicio.gd` (selector de fase y omisión)
- `juego/pruebas/prueba_consola_admin.gd`

## Límites de validación

Esta integración no está aceptada todavía. Se requiere importación Godot, prueba headless, comprobación visual/táctil de la interfaz, ejecución real de comandos, verificación de que el guardado ocurre solo cuando se indica y revisión de que el modo no se filtra a escenas que no lo admiten. No cambia la numeración de ORIGIN ni desbloquea 010B. PR #62 sigue separada y `main` no se modifica.


## Pull Request y automatización

La integración está en la PR borrador [#65](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/65), apilada sobre la rama de PR #62. La PR #64 se cerró sin fusionar porque su rama inicial no coincidía con el filtro de CI; la PR #65 usa la convención `chatgpt/**`. Se añadió la rama a los workflows de revisión visual y paquete, y la prueba de consola al workflow headless. Las ejecuciones aún deben confirmarse sobre el último SHA.


## Protección de partidas añadida

Al desbloquear el modo, `Partida.modo_pruebas` se activa para toda la sesión. `Partida.guardar()` devuelve `false` antes de tocar disco, incluidos los guardados automáticos de la etapa celular. Los comandos `desbloquear_evolucion` y `pulsos` ya no intentan guardar. El modo no se desactiva al bloquear la interfaz: se reinicia al cerrar el proceso, de modo que no se puede reanudar el autoguardado accidentalmente en una partida alterada por trucos. Prueba añadida para confirmar que la escritura se bloquea sin preparar ni modificar las ranuras.


## Ajustes de inspección visual y recorridos repetidos

- El comando `fase [0-5]` reconstruye una fase si la cinemática ya había liberado sus nodos, para permitir volver a una toma sin reiniciar toda la partida.
- La captura visual `captura_revision_visual.gd` incluye ahora dos imágenes dedicadas: pantalla de acceso y consola desbloqueada.
- La primera inspección del artefacto mostró que el botón Admin se superponía al HUD superior derecho. Se reubicó en la franja inferior derecha, encima de los controles de acción y fuera del HUD. También se sustituyó el conteo de líneas visual de RichTextLabel por un contador explícito para que el historial no se limpie al abrir.
- `desbloquear_evolucion`, `pulsos` y `evolucionar` crean las dos hijas visuales incluso si la partida cargada ya estaba marcada como completa, de modo que se pueda inspeccionar el resultado.


## Validación automatizada y artefactos — HEAD 9f500c9

**SHA completo:** `9f500c91cf36c93c352b859305ca0ab439d06894`

Los tres workflows pasaron sobre el mismo SHA:

- Headless Godot 4.7.2: run #51886818413 — success.
- Revisión visual renderizada: run #51886818434 — success.
- Empaquetado fuente: run #51886818411 — success.

### Inspección visual

Artefacto #17887134252, digest externo `sha256:0de672d46d92dc0b3ce3f53580b19d708ed400489559e291a4b7d4d15dd5718c`. ZIP descargado e íntegro. Se inspeccionaron `05-admin-acceso.png` y `06-admin-consola.png` a 1280×720: el botón ya no tapa el HUD superior ni los controles inferiores; la pantalla de clave aparece y la consola se desbloquea, informa que los guardados quedan bloqueados y conserva el organismo visible detrás del panel.

### Paquete fuente

Artefacto #17887633445, digest externo `sha256:c588b6c1722a7d41517881861aae0aca4acc6ff5d60bdc3d5a4d34d18dd17af2`. ZIP exterior íntegro. ZIP interno contiene 278 archivos fuente; su SHA-256 es `d9dd28b4e81dc69b98ba9cf959e809c2720ce10888064f9e047c395ac8e97411`, coincidente con `SHA256SUM.txt`. No es ejecutable ni APK.

### Qué valida y qué sigue pendiente

- Importación, parseo de scripts, pruebas de apertura/microcinemática, controles, colección funcional/UI, diagnósticos de recursos, audio estricto, revisión visual y empaquetado automatizados: correctos.
- La captura renderizada confirma la interfaz de acceso/desbloqueo y el nuevo emplazamiento del botón.
- Aún no se ha ejecutado manualmente cada comando desde teclado y pantalla táctil ni se ha probado en el PC Radeon HD 4300/4500 o en el Moto G54. Tampoco se ha comprobado todavía el comportamiento de los saltos de fase mediante interacción real del usuario.
- Por tanto, PR #65 sigue en borrador y la consola queda como herramienta experimental. Requiere prueba manual del PO antes de marcarla terminada.

La rama de PR #65 sigue apilada sobre PR #62; PR #64 se cerró sin fusionar. `main` no se modificó.
