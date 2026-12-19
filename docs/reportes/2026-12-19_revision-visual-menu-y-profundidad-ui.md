# Revisión visual del menú y segunda iteración de profundidad UI

**Fecha:** 2026-12-19  
**PR:** [#39 — sistema visual artesanal](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/39)  
**Estado:** cambios experimentales en rama; CI y captura posterior pendientes.

## 1. Capturas examinadas

Se descargó y abrió el artefacto real de CI #50539766268 (menu-visual-1280x720), con menu_1280x720.png y opciones_1280x720.png.

- Menú: la silueta de papel y paleta cálida ya se leen, pero los botones todavía parecen láminas planas; la insignia de madera no basta para comunicar espesor.
- Opciones: el panel se percibe oscuro y algo translúcido frente al fondo; los controles conservan claridad, pero falta una capa física más definida.
- Fondo: la criatura y los objetos flotantes siguen teniendo apariencia de prototipo 3D; necesitan revisión de silueta, material, iluminación y composición, sin reemplazar la escena funcional de golpe.
- El texto «Cada semilla abre un mundo» sigue visible en el artefacto de esta rama. La corrección funcional de la rama dependiente #47 debe conservarse al reconciliar.

## 2. Iteración aplicada

En juego/scripts/ui/tema_hud.gd:
- TemaHud.panel() ahora usa opacidad completa por defecto (1.0), manteniendo el parámetro para llamadas que requieran transparencia explícita.
- TemaHud.boton_menu() incorpora una capa inferior de papel oscurecido, desplazada y con z_index = -1, para probar espesor/sombra sin añadir controles interactivos ni cambiar el layout.

En juego/pruebas/prueba_tema_artesanal.gd:
- Se comprueba que el panel compartido mantiene opacidad completa por defecto.
- Se comprueba que el botón principal contiene una capa inferior no interactiva detrás de su superficie.

Commits:
- 2dd1bbaaa546ea3dbd7c07212118d6eeda97007d — capa inferior de sombra.
- 90dfdc5ce196e6c16113a9e2f824849915293126 — prueba de la capa.
- 1953f56bdf79dc5fd7241ee10c8e189f59c050d3 — prueba de opacidad.

## 3. Validación pendiente

La consulta de ejecuciones asociadas a 1953f56bdf79dc5fd7241ee10c8e189f59c050d3 no devolvió todavía una ejecución CI. Por tanto, la nueva sombra/opacidad no se declaran probadas ni visualmente aceptadas. Debe ejecutarse CI y revisarse una nueva captura antes de conservar esta iteración como mejora confirmada.

No se tocó main ni se fusionó ningún PR. Esta iteración no completa 010A.
