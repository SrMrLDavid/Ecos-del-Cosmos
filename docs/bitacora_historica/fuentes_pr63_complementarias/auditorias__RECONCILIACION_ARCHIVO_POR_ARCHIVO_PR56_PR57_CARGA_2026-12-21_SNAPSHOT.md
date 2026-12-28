<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_ARCHIVO_POR_ARCHIVO_PR56_PR57_CARGA_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: c6b2eb3cda6bb4968bf49c85e8cd361676f07d95. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación archivo por archivo PR #56 / PR #57 — pantalla de carga

**Fecha:** 2026-12-21  
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`  
**Alcance:** comparar los archivos de carga en los heads de las ramas asociadas a PR #56 y #57, verificar la documentación de 010A.4, workflow y arnés de captura.  
**Límite:** inspección estática de contenido y metadatos GitHub; no se ejecutó Godot en esta revisión ni se probó hardware físico.

## 1. Veredicto de linaje

PR #56 y PR #57 parten de la misma base de 010A.3, SHA `39381845a33b8f7a4a69684c028150eb9f32efb7`, pero no forman una cadena padre-hijo. El compare de `1978cb5` (#56) con `481944f` (#57) devuelve `diverged`, con merge-base `3938184`, 40 commits exclusivos de #56 respecto a #57 y 12 commits exclusivos de #57 respecto a #56.

La línea reconciliada que continúa la cadena #55 → #57 → #58 → #59 → #60 es PR #57. La documentación vigente en #57 identifica expresamente PR #57 como seguimiento activo de 010A.4, basado en #55 (head/base históricos indicados en el informe). Por tanto, #56 debe conservarse como rama alternativa/histórica; no se debe integrar por separado ni tratar como ancestro de #57.

## 2. Comparación de archivos

### `juego/scripts/vista/carga.gd`

Los dos heads contienen el mismo núcleo funcional: carga de escena mediante `ResourceLoader.load_threaded_request`, precalentamiento de partida en un hilo, espera del hilo en `_exit_tree()`, semilla de partida/universo, orden determinista de cuatro láminas, semillas derivadas, preparación de la capa entrante antes del fundido, progreso real con tramo reservado hasta 94 % mientras el hilo sigue activo, estado de error no destructivo y entrada mediante toque/ratón/teclado/mando.

Diferencias observadas:
- #57 agrega `panel_toca: PanelContainer` y convierte «PULSA O TOCA PARA CONTINUAR» en una placa de papel independiente, con tinta oscura, tamaño adaptable y `mouse_filter = IGNORE`. #56 deja la etiqueta sin esa placa.
- #57 oculta la placa al mostrar un error (`panel_toca.visible = false`); #56 no tiene ese nodo.
- #57 mantiene la misma semántica de espera del recurso y precalentamiento; no se detectó pérdida del control del progreso en la versión reconciliada.
- Los dos archivos difieren en presentación/organización del código; no se interpreta el desplazamiento de líneas como cambio funcional por sí mismo.

### `juego/scripts/vista/carga_lamina.gd`

Ambas versiones tienen 328 líneas y comparten la generación determinista/cacheada de los dioramas. La comparación detecta tres diferencias de parámetros en las texturas:
- Fondo de papel: #56 repite la textura y usa alfa 0.12; #57 no la repite y usa alfa 0.06.
- Madera superior: #56 repite y usa alfa 0.42; #57 no repite y usa alfa 0.34.
- Madera inferior: #56 repite y usa alfa 0.54; #57 no repite y usa alfa 0.44.

Estas diferencias concuerdan con la corrección visual documentada en #57: el mosaico de cuadrados producido por la textura repetida se eliminó. La rama reconciliada conserva el contenido de dioramas, pero corrige el tratamiento visual de fondos y marcos.

### `juego/pruebas/prueba_carga_artesanal.gd`

Ambas versiones verifican semillas, geometría cacheada, orden de láminas, fundido, barra adaptable, progreso, errores, preservación del guardado y entrada por cuatro dispositivos.

#57 añade la instancia simulada de `panel_toca` y la libera al terminar; con ello la prueba de error contempla el nuevo nodo visual. No se observa que #57 haya eliminado los contratos funcionales centrales de #56.

### `juego/pruebas/captura_carga_visual.gd`

El arnés aparece en la rama #57. Fija viewport 1280×720, establece semilla 731, instancia la escena de carga, genera las capturas de progreso/listo y los cuatro dioramas, y comprueba la placa de continuación, su opacidad, separación, no interceptación de entrada y orden de capas detrás de la UI. Esta revisión es estática del arnés y de lo que el informe atribuye a su ejecución; no constituye una ejecución propia.

### `.github/workflows/010a4-carga.yml`

El workflow está en la rama #57. Usa Ubuntu 24.04, instala Xvfb, descarga Godot 4.7.2 con verificación SHA-256, importa el proyecto y ejecuta el arnés visual con Compatibility/Xvfb a 1280×720; luego publica las capturas como artefacto. Su alcance es una revisión renderizada de CI, no validación en el equipo Radeon antiguo ni en el Moto G54.

## 3. Evidencia CI declarada en el informe reconciliado de #57

El informe de 010A.4 en el head #57 registra:
- CI funcional #50562286835, sobre SHA `0cd283b1f856ee5ebe223816311f5aa6732324e6`: éxito; las suites reportaron `Fallos: 0`, incluida `prueba_carga_artesanal.gd`.
- La prueba de audio reportó cero aserciones, pero Godot terminó con aborto 134; el informe no lo certifica como cierre limpio.
- CI visual #50562286677: éxito; seis capturas 1280×720 generadas e inspeccionadas.
- Correcciones visuales documentadas: mosaico de textura, contraste/placa de continuación y orden de dibujo de las capas para que los dioramas no cubran la UI.
- Observaciones artísticas pendientes: galaxia aún parece un disco oscuro sencillo; colonia microbiana necesita más densidad/volumen.
- Límites explícitos: no hay prueba física en Windows/Radeon HD 4300/4500, Moto G54, otros tamaños ni orientaciones móviles; falta aceptación explícita del PO.

El head de la rama #57 en el compare es `481944fa32af56baf3da40f4209aeb3855bb9974`, un commit posterior de documentación. El compare entre `0cd283b` (SHA probado que el informe atribuye a CI) y `481944f` muestra un único commit adelantado que modifica solo `docs/COORDINACION_CHATGPT_010A_010B.md` y el informe de 010A.4. Por ello, el código de carga del head actual no difiere del SHA probado según ese compare; aun así, esta es evidencia del reporte/CI existente, no una ejecución propia.

## 4. Conclusión operativa

1. Mantener #57 como la rama reconciliada de 010A.4 y como eslabón de la cadena #55 → #57 → #58 → #59 → #60.
2. Mantener #56 como alternativa histórica divergente; no copiar sus archivos sobre #57 ni rebasar/mezclar sin una razón concreta.
3. No reabrir el trabajo de dioramas desde cero: la evidencia estática confirma que #57 conserva el núcleo funcional de #56 y añade las correcciones de presentación/captura.
4. Antes de aceptación, realizar revisión visual y de interacción en hardware objetivo, revisar rendimiento/memoria y cerrar el diagnóstico de audio 134/recursos retenidos.
5. No fusionar PR ni modificar `main`; 010A.4 sigue pendiente de aceptación explícita del PO.

**Estado:** comparación estática #56/#57 completada para los archivos de carga, pruebas, arnés, workflow e informe principal. No equivale a aceptación funcional/visual en hardware físico.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.73. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
