# Mapa de dependencias y reconciliación controlada de ramas 010A

**Fecha de auditoría:** 2026-12-19  
**Alcance:** PR #39 y cadena de PR #46–#53.  
**Estado:** auditoría de dependencias completada; reconciliación pendiente por integración manual de cambios solapados y validación en CI.  
**Regla:** no fusionar PR, no modificar `main`, no reescribir historial compartido ni usar force-push como atajo.

## 1. Resumen

La cadena de trabajo no está completamente sincronizada. Los PR #46, #49, #50 y #53 tienen bases que apuntan a commits anteriores a los heads actuales de sus ramas padre. En algunos puntos hay cambios solapados entre la rama visual y la rama de componentes UI; en otros hay diferencias de documentación, carga/transición o cinemáticas.

No es seguro solucionar esto copiando carpetas o cambiando bases de PR de forma automática. La estrategia correcta es reconciliar en orden, conservar cambios exclusivos de cada etapa, crear commits de integración no destructivos sobre las ramas hijas y validar cada resultado antes de continuar con el siguiente.

## 2. Estado observado

Todos los siguientes PR permanecen abiertos, en borrador y sin fusionar al momento de la auditoría.

| PR | Trabajo | Head SHA | Base declarada | Base SHA declarada | Estado de dependencia |
|---|---|---|---|---|---|
| [#39](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/39) | 010A.1 visual artesanal | `cee27b1b9ed9ca2a2b4b1d4930801a727b0ac74d` | `claude/origin001-e010p-microbio-sensorial` | `568b9a265df0f1b3872f95f217d1db024fa69956` | Base de la línea visual actual |
| [#46](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/46) | 010A.2 componentes UI | `49e4bab42b81e2504d77e08fa027f421b7c676e0` | rama #39 | `cf394ccc1eeac94d65e0ab73dfbc4fd864d1a4b4` | Base antigua: 25 commits y 9 archivos posteriores de #39 pendientes |
| [#47](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/47) | 010A.3 menú/partidas/pausa | `4e5c1dc4c8dbb6628ab62e1d9232211d170677c4` | rama #46 | `49e4bab42b81e2504d77e08fa027f421b7c676e0` | Alineada con el head actual de #46 |
| [#48](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/48) | 010A.4 láminas/carga | `09461267eed7a4cec4b6d765d41fb915bb6d6e09` | rama #47 | `4e5c1dc4c8dbb6628ab62e1d9232211d170677c4` | Alineada con el head actual de #47 |
| [#49](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/49) | 010A.5.1 continuidad de cámara | `e4c1423264cdce09ee27fe5b5bf043d796d62140` | rama #48 | `95e3c1aad486843fef811623b4bb75fe7c4cf804` | Base antigua: 18 commits y 7 archivos de #48 pendientes |
| [#50](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/50) | 010A.5.2 microcinemáticas | `87f14fb8045d741b8ea127ee52e967b04f6af8a2` | rama #49 | `4e30275f430a3cbe75e275d4e8c7bf2a1df1bcc7` | Base anterior por 19 commits; la comparación detecta cambios de documentación, no cambios de código en esa diferencia concreta |
| [#51](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/51) | 010A.6 integración global | `8f372b79d5f58bbd3dbef35db1c9f59902c13571` | rama #50 | `87f14fb8045d741b8ea127ee52e967b04f6af8a2` | Alineada con el head actual de #50 |
| [#53](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/53) | 010A.6.1 cierre limpio de audio | `cf5789d9dec81f2626cce87bc5d09c4df8b144e0` | rama #51 | `b526d5b3e0bee89948e0a32978b0dc6ae84b2f3d` | Base antigua: 7 commits y 6 archivos de #51 pendientes |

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

**Resolución requerida:** integrar las mejoras visuales de #39 sin borrar los helpers ni el trabajo de composición de #46. No sustituir de forma ciega `tema_hud.gd` ni `menu.gd` por una copia.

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

## 4. Secuencia de reconciliación propuesta

1. Terminar la validación de #39 (pruebas, importación y capturas renderizadas) y conservar un SHA estable.
2. Integrar #39 en #46 con un commit de merge o integración explícita, combinando manualmente `tema_hud.gd` y `menu.gd`. Añadir los archivos de prueba/render necesarios.
3. Validar #46 antes de propagarlo a #47.
4. Propagar #46 → #47 y #47 → #48 en orden, comprobando cada diff y las pruebas de menú/pausa.
5. Integrar #48 en #49, resolver cualquier conflicto en carga/transición/cinemática y validar.
6. Integrar los registros documentales pendientes de #49 en #50.
7. Propagar #50 → #51 y, después, integrar el head completo de #51 en #53 preservando el arreglo de audio.
8. Comparar todos los PR contra sus bases finales y comprobar que cada rama contiene los cambios esperados, sin eliminar documentación ni alterar la numeración oficial.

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
- Head actual de PR #39: `cee27b1b9ed9ca2a2b4b1d4930801a727b0ac74d`; los commits posteriores al último CI son solo documentales. PR #39 sigue abierto y en borrador.
- Pendiente visual: la célula aún tiene una silueta bastante lisa y el flagelo puede animarse con una ondulación más orgánica; las moléculas flotantes todavía necesitan una lectura material más intencional.
- El informe visual de PR #39 se actualizó en `docs/reportes/2026-12-19_revision-visual-menu-y-profundidad-ui.md`, commit `cee27b1b9ed9ca2a2b4b1d4930801a727b0ac74d`.

Las pruebas en CI usan Godot 4.7.2 y entorno virtual Linux. No equivalen a validación en el PC antiguo del PO ni en el Moto G54.

## 6. Límites y garantías

- No se ha fusionado ningún PR.
- No se ha modificado `main` ni la protección de ramas.
- No se ha generado ZIP de aceptación.
- 010B continúa bloqueada.
- El arreglo de audio de #53 conserva su propia evidencia de CI; esta auditoría no reabre ni reemplaza ese resultado.
- El trabajo de reconciliación descrito aquí es una propuesta de ejecución controlada, no una autorización para integrar a `main`.

---
**Regla de cierre:** la cadena solo se considerará reconciliada cuando cada rama hija incluya a su padre actualizado, preserve sus propios cambios, pase sus pruebas relevantes y quede documentada mediante SHA y CI.
