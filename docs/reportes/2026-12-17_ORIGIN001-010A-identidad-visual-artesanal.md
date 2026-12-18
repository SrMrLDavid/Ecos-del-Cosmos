# ORIGIN 001 — Entrada 010A: identidad visual artesanal, primera capa de interfaz

**Estado:** implementado en rama de ChatGPT, pendiente de importación y pruebas con Godot.
**Fecha:** 2026-12-17.
**Alcance:** base visual reutilizable de papel y cartón para paneles y botones de la interfaz.
**No es:** una implementación completa del estilo final del juego ni una imitación de Coraline, Laika, Aardman, Tim Burton u otra obra.

## Objetivo de diseño

La dirección visual solicitada por el PO combina materiales reconocibles como plastilina, papel, cartón y madera con un acabado semi-realista/cartoon y una sensación de animación artesanal cuadro a cuadro. Debe sentirse como un universo físico construido a mano, sin perder legibilidad, atmósfera cósmica ni rendimiento en hardware modesto.

Esta primera subentrada empieza por la interfaz porque `TemaHud` centraliza paneles y botones usados por menú, pausa, HUD de célula, laboratorios y pantallas auxiliares. Cambiar una fábrica compartida permite avanzar de forma coherente sin reescribir cada escena por separado.

## Cambios de esta subentrada

1. Nuevo `juego/scripts/ui/tema_artesanal.gd` (`TemaArtesanal`):
   - Genera una textura RGBA8 de papel de 96×96 con fibras y variación sutil.
   - Genera una textura RGBA8 de cartón oscuro de 96×96 con variación de superficie.
   - Usa semillas fijas y caché estática para evitar regenerar texturas en cada panel.
   - No descarga ni incorpora imágenes externas.
   - No usa shaders, materiales HDR ni funciones específicas de renderizadores avanzados.
2. `juego/scripts/ui/tema_hud.gd`:
   - `estilo()` pasa a utilizar paneles de cartón oscuro.
   - `boton()` y `boton_menu()` pasan a usar superficies de papel con tinta oscura.
   - El icono de los botones principales cambia de círculo brillante a insignia cálida tipo madera/cartón.
   - Se conservan las firmas públicas y los puntos de entrada usados por las escenas actuales.

## Intención artística y límites

- La textura generada es una primera aproximación de papel/cartón; todavía no representa plastilina, madera, costuras, bordes rasgados, impresión, desgaste ni iluminación cinematográfica.
- La interfaz actual conservará el fondo 3D y la composición de menú existentes. La siguiente fase debe revisar tipografía, jerarquía, siluetas, espaciado, transiciones y coherencia con la escena.
- La animación stop-motion debe ser una decisión de dirección y ritmo: poses deliberadas, pequeñas imperfecciones controladas y movimiento con carácter. No se debe introducir cuantización brusca en todas las animaciones ni perjudicar accesibilidad.
- Coraline y otras películas se consideran referencias de técnica/materialidad/atmósfera, no plantillas para copiar personajes, escenarios, diseños, composiciones o elementos reconocibles.

## Rendimiento y compatibilidad

- Dos texturas pequeñas de 96×96, generadas una vez y reutilizadas.
- Sin nodos por píxel, sin partículas adicionales y sin procesos por cuadro.
- El código utiliza `Image`, `ImageTexture` y `StyleBoxTexture`; falta comprobar su importación/ejecución en Godot 4.7.2 Compatibility y en el Moto G54.
- La generación contiene un bucle de 96×96 píxeles al crear cada textura; no se ejecuta en `_process`.
- El coste real de memoria y tiempo aún no se ha medido.

## Pruebas añadidas

`juego/pruebas/prueba_tema_artesanal.gd` comprueba:
- Tamaño de ambas texturas.
- Reutilización de las texturas en caché.
- Correspondencia de panel-cartón y botón-papel.
- Compatibilidad de las fábricas públicas de `TemaHud`.

**Estado de ejecución:** no ejecutada en esta sesión porque no hay un ejecutable de Godot disponible en el entorno. No declarar aprobada hasta que Claude la ejecute con Godot 4.7.2 y se revise en PC y Moto G54.

## Próximas subentradas propuestas

- **010B — Materialidad de organismos:** membranas y cuerpos con apariencia de plastilina/gel artesanal, manteniendo lectura biológica y variación anatómica. No convertir todas las especies en bolas iguales.
- **010C — Hábitat y escenografía:** papel, cartón, madera, roca, hielo y materia orgánica con lenguaje material coherente por hábitat.
- **010D — Movimiento artesanal:** animación por capas, anticipación, asentamiento, vibración y ritmo de stop-motion controlado; no forzar una tasa de cuadros baja global.
- **010E — Experiencia y puesta en escena:** menú, transiciones, cámara, cinemática de E008 y tutorial diegético.
- **010F — Revisión integral de juego:** unir dirección visual con bucle de juego, descubrimiento y agencia; no añadir sistemas por cantidad sin resolver el aburrimiento.

## Criterios de aceptación de 010A

- El proyecto importa sin errores ni advertencias nuevas relevantes.
- Todas las escenas que llaman `TemaHud.panel`, `TemaHud.boton` o `TemaHud.boton_menu` siguen funcionando.
- Las texturas se generan una sola vez y se comparten.
- No hay regresiones de contraste, lectura o tamaño táctil en 16:9 y pantallas móviles.
- El coste de generación y memoria se mide; el estilo no puede provocar tirones al abrir menús.
- Claude ejecuta pruebas; el PO evalúa la dirección visual. La integración permanece sujeta a revisión y aprobación del PO.
