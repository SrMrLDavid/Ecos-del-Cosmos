# Mapa de dependencias y reconciliación controlada de ramas 010A

**Fecha de actualización:** 2026-12-20  
**Alcance:** PR #39 y cadena de PR #46–#53.  
**Estado:** PR #39→#46 reconciliado y validado en CI; PR #46→#55 (reemplazo funcional de #47) reconciliado y validado en CI. La siguiente dependencia pendiente es #48 sobre la nueva base #55.  
**Regla:** no fusionar PR deliberadamente ni modificar `main`. Las actualizaciones de ramas utilizan SHA esperado; una incidencia de detección automática de merge en #47 se documenta explícitamente y se conserva un PR sustituto.

## 1. Resumen

La cadena aún requiere trabajo aguas abajo. PR #39 y #46 ya comparten la última iteración visual, y la funcionalidad de #47 se trasladó a un nuevo PR #55 basado correctamente en #46. PR #48 sigue apuntando a la rama histórica #47, y #49–#53 también tienen bases antiguas.

La integración se hace en dirección padre→hija: la base actualizada debe ser el primer padre del commit de reconciliación, y la rama de trabajo anterior se conserva como segundo padre. Los solapamientos en `menu.gd`, `tema_hud.gd`, carga y transiciones se combinan por bloque, no mediante sobrescritura ciega.

## 2. Estado observado

Estado actualizado al 2026-12-20. #47 figura cerrado/merged por una detección automática de GitHub durante un intento temporal en dirección inversa; el head de #46 se restauró al SHA anterior y el trabajo 010A.3 se conservó en el PR sustituto #55.

| PR | Trabajo | Head SHA | Base declarada | Base SHA declarada | Estado de dependencia |
|---|---|---|---|---|---|
| [#39](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/39) | 010A.1 visual artesanal | `1bf2c3658a37fbb6848fca16b53ed126a6f3b220` | `claude/origin001-e010p-microbio-sensorial` | `568b9a265df0f1b3872f95f217d1db024fa69956` | UI con encaje dinámico de alertas; CI #50559909510 success |
| [#46](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/46) | 010A.2 componentes UI | `b7025bd722c48f5b4095970aa9867cb012cc24ad` | rama #39 | `1bf2c3658a37fbb6848fca16b53ed126a6f3b220` | PR #39 integrado; CI #50559946043 success; advertencia de apagado headless 134 |
| [#47](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/47) | 010A.3 histórico | `4e5c1dc4c8dbb6628ab62e1d9232211d170677c4` | rama #46 | `49e4bab42b81e2504d77e08fa027f421b7c676e0` | Cerrado/merged automáticamente durante intento de integración inversa; no usar como rama activa |
| [#48](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/48) | 010A.4 láminas/carga | `09461267eed7a4cec4b6d765d41fb915bb6d6e09` | rama histórica #47 | `4e5c1dc4c8dbb6628ab62e1d9232211d170677c4` | Pendiente trasladar a rama hija basada en #55 |
| [#49](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/49) | 010A.5.1 continuidad de cámara | `e4c1423264cdce09ee27fe5b5bf043d796d62140` | rama #48 | `95e3c1aad486843fef811623b4bb75fe7c4cf804` | Base antigua: 18 commits y 7 archivos de #48 pendientes |
| [#50](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/50) | 010A.5.2 microcinemáticas | `87f14fb8045d741b8ea127ee52e967b04f6af8a2` | rama #49 | `4e30275f430a3cbe75e275d4e8c7bf2a1df1bcc7` | Base anterior por 19 commits; la comparación detecta cambios de documentación, no cambios de código en esa diferencia concreta |
| [#51](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/51) | 010A.6 integración global | `8f372b79d5f58bbd3dbef35db1c9f59902c13571` | rama #50 | `87f14fb8045d741b8ea127ee52e967b04f6af8a2` | Alineada con el head actual de #50 |
| [#53](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/53) | 010A.6.1 cierre limpio de audio | `cf5789d9dec81f2626cce87bc5d09c4df8b144e0` | rama #51 | `b526d5b3e0bee89948e0a32978b0dc6ae84b2f3d` | Base antigua: 7 commits y 6 archivos de #51 pendientes |
| [#55](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/55) | 010A.3 reconciliada | `39381845a33b8f7a4a69684c028150eb9f32efb7` | rama #46 | `b7025bd722c48f5b4095970aa9867cb012cc24ad` | Reemplazo activo de #47; CI #50560315085 success; warning de apagado 134 |

## 3. Diferencias confirmadas

### 3.1 PR #39 → PR #46: integración con solapamientos

La comparación entre la base que declara #46 y el head actualizado de #39 identificó 39 commits y once archivos. Los commits adicionales incorporan la auditoría de tonos sintéticos del menú, el encuadre de la célula y el soporte de crecimiento inicial de partes biológicas. Los archivos afectados son:

- `.github/workflows/010a1-menu.yml`
- `docs/reportes/2026-12-18_ORIGIN001-010A.1-sistema-visual-artesanal.md`
- `docs/reportes/2026-12-19_revision-visual-menu-y-profundidad-ui.md`
- `juego/pruebas/captura_menu_visual.gd`
- `juego/pruebas/prueba_menu_1280.gd`
- `juego/pruebas/prueba_tema_artesanal.gd`
- `juego/scripts/ui/tema_artesanal.gd`
- `juego/scripts/etapas/celula/criatura.gd`
- `juego/scripts/etapas/celula/genoma.gd`
- `juego/scripts/ui/tema_hud.gd`
- `juego/scripts/vista/menu.gd`

Hay solapamiento real en `tema_hud.gd` y `menu.gd`. #46 añade a `TemaHud` helpers para tarjetas, insignias, pestañas y separadores, y los usa en el menú y en pausa. #39 aporta la iteración visual posterior: superficies de papel/cartón con borde, ajustes de logo/material, distribución compacta, fondo y pruebas/capturas.

**Resolución realizada:** commit de integración `ffb910283f820ce9c52c4fb3c09c04db6781dc98` (padres #46 y #39). La integración conservó tarjetas/insignias/pestañas/separadores y añadió la iteración visual de #39. La rama #46 actual recibió además la corrección de clasificación de dieta y el encaje dinámico del menú. CI #50559946043 validó ambos conjuntos funcionales; quedó una advertencia no fatal de apagado headless 134.

### 3.2 PR #48 → PR #49: continuidad de carga/transición

La base declarada por #49 está 18 commits detrás del head actual de #48. La diferencia detectada incluye:
- reporte de progreso de carga;
- reporte de transición;
- prueba de carga artesanal;
- `juego/scripts/vista/carga.gd`;
- `juego/scripts/vista/carga_lamina.gd`;
- `juego/scripts/vista/transicion.gd`;
- coordinación.

**Resolución requerida:** integrar primero los cambios de carga/progreso y transición de #48 en #49, preservando el trabajo propio de cámara y cinemática de #49.

### 3.3 PR #49 → PR #50: documentación

La base declarada por #50 está 19 commits detrás del head de #49. La comparación de esos dos commits concretos solo devolvió dos archivos documentales:
- `docs/COORDINACION_CHATGPT_010A_010B.md`;
- `docs/reportes/2026-12-18_ORIGIN001-010A.4-laminas-carga-progreso.md`.

No se detectaron cambios de código en esa diferencia concreta. Sigue siendo necesario reconciliar la historia y conservar los registros documentales.

### 3.4 PR #51 → PR #53: audio/cinemática y transición

La base declarada de #53 está siete commits detrás del head de #51. La comparación incluye:
- coordinación y reporte global 010A.6;
- `juego/pruebas/prueba_carga_artesanal.gd`;
- `juego/pruebas/prueba_transicion_visual.gd`;
- `juego/scripts/vista/cinematica_inicio.gd`;
- `juego/scripts/vista/transicion.gd`.

**Resolución requerida:** incorporar los cambios de integración global, pruebas de transición y cinemática de #51 en #53 sin perder el arreglo probado de cierre de audio.

## 4. Reconciliación ya completada y secuencia siguiente

1. #39: cambios de interfaz, opacidad, material, sonido silencioso del menú y crecimiento anatómico; se actualizó el encaje dinámico para avisos/Continuar.
2. #39 → #46: integrado manualmente en `ffb910283f820ce9c52c4fb3c09c04db6781dc98`, con #46 como primer padre y #39 como segundo. La primera CI detectó una regresión de dieta; se restauró la clasificación sensorial correcta y se integró de nuevo. La primera reconciliación provisional que incluyó #47 se revirtió con SHA esperado para devolver #46 a `b7025bd...`.
3. #46 → #55: trabajo 010A.3 rebasado funcionalmente sobre #46 en `39381845a33b8f7a4a69684c028150eb9f32efb7`. #55 es el PR activo de 010A.3; CI #50560315085 success.
4. #47 se conserva como historial (GitHub lo marcó merged por ancestry temporal), sin usarlo como base activa. No hubo llamada de merge API ni se modificó `main`.
5. Siguiente: #55 → rama/PR sustituto de #48. Inspeccionar diffs de carga/progreso/transición; conservar el orden de capas y el comportamiento de cámara/cinemáticas.
6. Después reconciliar la cadena 010A.5/#49–#50–#51 y finalmente propagar la corrección de cierre de audio de #53 sobre la integración global.
7. Cada rama hija debe incluir al padre actualizado como primer ancestro, pasar CI y conservar sus cambios específicos antes de continuar.

Cada paso debe ser reversible y mantener los PR en borrador. Si aparece un conflicto que no pueda resolverse con evidencia, detener esa etapa y documentar el conflicto; no forzar el avance.

## 5. Validación visual de #39 a la fecha

- Commit `99803ed48ad826a1ffa591b5a2aef1a9770e5ffc`: la capa inferior del botón se extiende más allá del rectángulo del botón; la prueba ya verifica el desbordamiento por los bordes derecho e inferior.
- CI #50557995652: pruebas e importación y captura completadas correctamente; se inspeccionó la captura y se vio la capa inferior.
- Commit `abba4acf0b4cdcf595120c7aa4e5bc8047d96fab`: panel de Opciones con opacidad completa y prueba específica; CI #50558197582 reportó cero fallos en las dos suites estructurales. Captura generada en esa ejecución.
- Commit `6e4ad8a209422c0d176460d30af16c3a8b2ff2d8`: pruebas de material mate/opaco para la célula decorativa; CI #50558339444 completado con dos trabajos exitosos.
- Commit `3c2e2f8ec644620af904d3f53de963f962e39043`: elimina el pulso sintético periódico del menú y deja silenciosos temporalmente los clicks genéricos. Las recetas de catálogo y música quedan sin cambios.
- Commit de pruebas `b1f274ed149b63554eb6836f45a49b83aafcc03a`: añade guardas contra la reaparición de esos tonos. CI #50558636304 completado con ambos trabajos exitosos y `Fallos: 0`.
- Commit `4379de58fd82dca64e77d3000dda3962a12e6a63`: reduce escala y baja la trayectoria de la célula; la primera captura (CI #50558827882) mostró que el flagelo aún se cortaba, por lo que esa mejora no se consideró suficiente.
- Commits `f16e598d24d144f2969b2c09aba82d947e14ab07` y `b9bfbb58e088437f010c4d9a38bf8c6937eb852e`: permiten declarar y respetar el crecimiento inicial de partes; el valor predeterminado sigue siendo 1.0.
- Commit `251a5890842cf48f4fdae126b103eaa0c6f24466`: el flagelo decorativo del menú usa crecimiento 0.35.
- Commit de pruebas `45299004c9bb8759cd7fab687c97958a1db5414c`: comprueba genoma, crecimiento aplicado, escala y desplazamiento.
- CI #50559023525 terminó con ambos trabajos en `success`: importación/pruebas estructurales y captura renderizada. Ambas suites registraron `Fallos: 0`. La captura fue abierta y confirma que el flagelo queda dentro del encuadre.
- Head actual de PR #39: `1bf2c3658a37fbb6848fca16b53ed126a6f3b220`; CI #50559909510 terminó correctamente. PR #39 sigue abierto y en borrador.
- Pendiente visual: la célula aún tiene una silueta bastante lisa y el flagelo puede animarse con una ondulación más orgánica; las moléculas flotantes todavía necesitan una lectura material más intencional.
- El informe visual de PR #39 se actualizó en `docs/reportes/2026-12-19_revision-visual-menu-y-profundidad-ui.md`, commit `cee27b1b9ed9ca2a2b4b1d4930801a727b0ac74d`.

Las pruebas en CI usan Godot 4.7.2 y entorno virtual Linux. No equivalen a validación en el PC antiguo del PO ni en el Moto G54.

## 6. Límites y garantías

- No se llamó a la acción de fusión de PR ni se fusionó nada en `main`.
- GitHub sí marcó #47 como `merged` automáticamente al detectar su commit temporalmente en la rama base de #46. La referencia de #46 se restauró con lease, y el contenido de #47 quedó reconstituido en PR #55. Este estado histórico de #47 no pudo revertirse mediante la restauración de la referencia.
- No se ha modificado `main` ni la protección de ramas.
- No se ha generado ZIP de aceptación.
- 010B continúa bloqueada.
- El arreglo de audio de #53 conserva su propia evidencia de CI; esta auditoría no reabre ni reemplaza ese resultado.
- PR #55 es la rama activa de 010A.3. Está abierto y en borrador; no se ha fusionado.
- CI #50559946043 (#46) y #50560315085 (#55) reportaron éxito y `Fallos: 0` en las pruebas. Ambos registraron warning de salida de Godot con código 134 durante las aserciones de audio; no contar eso como validación limpia del cierre del proceso.
- El trabajo de reconciliación no autoriza a integrar a `main`.

---
**Regla de cierre:** la cadena solo se considerará reconciliada cuando cada rama hija incluya a su padre actualizado, preserve sus propios cambios, pase sus pruebas relevantes y quede documentada mediante SHA y CI.
