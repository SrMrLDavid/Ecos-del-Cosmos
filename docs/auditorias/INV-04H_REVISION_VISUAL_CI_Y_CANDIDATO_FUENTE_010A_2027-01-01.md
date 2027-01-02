# INV-04H — Revisión visual de CI y verificación del candidato fuente 010A

> Fecha: 01-ene-2027  
> PR: #70 (abierta, draft; sin merge)  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> Commit de rama PR (head): `ef6c3bbcd8b2b8c21414726f16e89fdd4fe0c93a`  
> Commit de integración temporal probado por CI (merge ref / GITHUB_SHA): `9557de3676f7a028e66f7b0d6169fce30854d669`  
> Run: `53208758972`, job `164772479100`  
> Método: descarga y verificación de los dos artefactos del run, inspección de 50 PNG a 1280×720, lectura de logs completos y manifiesto/instrucciones del paquete. Renderer CI: Godot 4.7.2 Compatibility sobre Mesa llvmpipe (software). No es hardware del usuario.

## 1. Resultado general

El workflow terminó `success` y todos sus pasos terminaron correctamente. Generó 50 capturas, publicó el artefacto visual y empaquetó/importó un candidato fuente 010A. La inspección visual de las capturas revela, sin embargo, problemas que las comprobaciones automáticas no detectan y que deben seguir abiertos.

El resultado se interpreta así:
- **CI automatizado:** aprobado para el SHA/merge ref que ejecutó el run.
- **Revisión visual:** hay observaciones y defectos pendientes, no aceptación visual.
- **Compatibilidad en equipo del usuario:** no demostrada; CI usó Mesa llvmpipe, no la Radeon HD 4300/4500 ni el teléfono.
- **Aceptación 010A:** no concedida; el propio paquete dice que es candidato de prueba y no habilita 010B ni Entrada 011.

## 2. Identidad y contenido de la ejecución

- PR #70 permanece abierta y en draft.
- Head de la rama PR: `ef6c3bbcd8b2b8c21414726f16e89fdd4fe0c93a`.
- El run de GitHub Actions identifica ese head, pero el workflow de PR se ejecutó sobre el merge ref temporal `9557de3676f7a028e66f7b0d6169fce30854d669`; este último es el SHA que figura en el manifiesto del ZIP fuente. No confundir ambos identificadores.
- Run: `https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/53208758972`.
- Job: `validate`, completado con `success`.
- Godot: `4.7.2.stable.official.ed1daf0bf`.
- Renderer visual: `gl_compatibility` con OpenGL 4.5 Mesa llvmpipe (LLVM 20.1.2), software.
- Se generaron exactamente 50 PNG; los 50 son 1280×720.

## 3. Hallazgos visuales

### 3.1 Menú principal

La captura `01-menu-principal.png` confirma que el menú y el motivo artesanal están presentes: paneles de apariencia de madera/papel, título y navegación legibles en el encuadre 1280×720. Esta captura aislada no comprueba navegación real, escalado a otras resoluciones ni rendimiento.

### 3.2 Protocélula: recorte de interfaz

Las capturas `04-protocelula-teclado.png` y `07-protocelula-tactil.png` muestran el panel de instrucciones/controles de la esquina inferior izquierda muy cerca del borde inferior, pero una comprobación de píxeles confirma que la tarjeta termina aproximadamente en Y=703–704 y conserva unos 16 px de margen dentro de la imagen de 720 px. Por tanto, **no se debe clasificar como recorte demostrado**. En la captura táctil, el botón inferior también queda cerca del borde (aprox. 10 px), pero permanece dentro del viewport.

La observación correcta es de composición apretada en la franja inferior, no de un control fuera de pantalla. Se recomienda añadir una aserción de límites/safe area para la tarjeta de ayuda, la barra de química y los botones táctiles, y comprobar otras relaciones de aspecto. La prueba visual actual solo comprueba el aviso horizontal y la visibilidad de flechas, no los rectángulos globales de estos controles. No se ha cambiado el HUD en este informe.

### 3.3 Protocélula: aspecto de la célula

La célula central continúa representada como una esfera azul lisa, con núcleo claro y flagelo. El render no refleja todavía la dirección material/escultórica más orgánica que el usuario busca. Esta observación no significa que la malla o shader sean inválidos; indica que el aspecto visible actual no satisface aún la intención artística. La mejora requiere una tarea visual separada, conservando lectura y rendimiento en Compatibility.

### 3.4 Cinemática: impacto y restos

Se compararon los fotogramas:
- `apertura_cap_24_5.png`: fragmentos próximos/alrededor del cuerpo objetivo durante el evento.
- `apertura_cap_25_0.png`: aparecen fragmentos y partículas brillantes, pero la relación espacial entre el impactor y el objetivo sigue siendo difícil de leer en una imagen fija.
- `apertura_cap_26_0.png`: el cuerpo aparece ya reconstruido/remodelado, con varios restos pequeños visualmente superpuestos o aparentemente incrustados en la superficie.
- `apertura_cap_28_0.png`: quedan pocos restos visibles, algunos sobre el disco del planeta y otros separados.

La secuencia sí contiene una fase de fractura y desplazamiento de fragmentos, y las pruebas internas pasan. Sin embargo, el conjunto de capturas no permite leer con suficiente claridad una cadena visual de contacto inequívoco → expulsión de material → reacreción/órbita residual. En particular, la apariencia de fragmentos incrustados puede interpretarse como penetración o clipping, aunque una captura estática no demuestra por sí sola un error geométrico. Hace falta revisar vídeo/fotogramas consecutivos y trayectoria de cada resto, no rebajar la prueba geométrica.

Esto coincide con la preocupación ya comunicada por el usuario: algunas tomas parecen roces o cuerpos que pasan de lado y la destrucción no se entiende bien. La aprobación automática de `prueba_cinematica_fases.gd` no invalida esa observación perceptual.

## 4. Resultado de pruebas y lectura de logs

El job completó:
- importación de recursos y tabla de traducciones;
- pruebas de cinemática, idioma y entrada;
- smoke test de arranque;
- capturas Compatibility de apertura, menú, opciones, Protocélula, administración y pausa;
- capturas de carga y cuatro dioramas;
- captura de microcinemática de primera división;
- verificación de 50 PNG;
- empaquetado, `unzip -t`, verificación SHA-256, importación limpia y smoke test del paquete;
- pruebas seleccionadas dentro del paquete: arquitectura, supervivencia ambiental, recursos activos, consola Admin, jugable y cinemática.

En `prueba_cinematica_fases.gd`, el log final indica `RESULTADO fallos=0` y confirma, entre otras condiciones, cruce de superficie, contacto, fractura, eyección, reacreción, persistencia de restos ligados y limpieza de fragmentos. Esto sigue siendo validación de invariantes internas para los casos cubiertos, no aceptación de calidad visual.

### 4.1 Mensajes ERROR/WARNING del log

El log contiene mensajes etiquetados como ERROR/WARNING aunque el job termine success. No deben ocultarse ni interpretarse todos como fallos del juego:

- Los errores iniciales de `*.translation` aparecen antes/durante la primera importación limpia; los archivos traducidos se generan desde el CSV fuente presente. El paso de importación termina correctamente.
- `Decompression failed` y los intentos de escribir en `/proc/no_se_puede_escribir` proceden de casos negativos deliberados de `prueba_persistencia.gd` que comprueban rechazo de datos dañados y manejo de ruta no escribible.
- Los avisos de catálogo/material desconocido se emiten al probar IDs inválidos de forma intencional.
- Se observaron avisos de recursos/ObjectDB/RID aún en uso al cerrar algunas pruebas/capturas. No causaron fallo del workflow, pero conviene aislarlos y reducir fugas de recursos en la limpieza de tests.
- El aviso de V-Sync no soportado pertenece al renderer de CI/llvmpipe.

Conclusión: no se debe describir el log como “sin errores”. La conclusión exacta es que el workflow completó con éxito y que varios mensajes están asociados a pruebas negativas/condiciones del renderer; los avisos de limpieza de recursos merecen seguimiento.

## 5. Candidato fuente 010A

El artefacto de fuente descargado y comprobado es:
- Artifact ID: `18429466061`.
- Nombre: `ecos-del-cosmos-010A-source-9557de3676f7a028e66f7b0d6169fce30854d669`.
- ZIP exterior descargado: 29,545,077 bytes.
- Contiene ZIP fuente de 29,788,807 bytes y su sidecar SHA-256.
- SHA-256 del ZIP fuente interior, verificado localmente contra su sidecar: `53ce31bbed1c402e942af37a4e538125cd438391f450885b97be0a3d422df69c`.
- El paquete contiene 1.848 archivos no ignorados más instrucciones/manifiesto (1.983 entradas en el ZIP final según el listado).
- Excluye 45 carpetas aisladas por `.gdignore`, los cinco MP3 sin referencia activa/licencia acreditada, `.godot/` y capturas temporales. Esas exclusiones no borran ni modifican los originales en GitHub.
- Incluye código fuente Godot 4.7.2, no ejecutable Windows ni APK.
- El log confirma que el paquete se extrajo, importó y pasó smoke test y pruebas seleccionadas.

La disponibilidad del artefacto de Actions es temporal (retención indicada: 14 días desde el 01-ene-2027). No se ha integrado el contenido en `main`. El paquete está construido sobre el merge ref `9557...`, no debe etiquetarse como ZIP del head aislado `ef6...` ni como una release de `main`.

## 6. Próximas acciones recomendadas

1. Abrir incidencia visual para el panel inferior recortado en Protocélula, reproducible en teclado y táctil a 1280×720.
2. Ajustar composición/material de Protocélula en una rama de implementación separada; no sustituir recursos a ciegas.
3. Revisar la cinemática con una captura de mayor frecuencia o vídeo y datos de fragmentos para distinguir clipping real de solapamiento visual durante reacreción.
4. Añadir comprobaciones de layout/safe area y una revisión visual automatizada que detecte controles fuera del viewport.
5. Investigar los avisos de ObjectDB/RID al cerrar tests de HDRI/dioramas y captura; separar fugas de recursos reales de falsos positivos de teardown.
6. Mantener pendiente el guion de manzana: estas capturas validan la apertura cósmica actual, no la narrativa nueva.

## 7. Límites y salvaguardas

- No se ejecutó el juego en el PC Radeon ni en teléfono.
- No se midió FPS/RAM en hardware del usuario.
- El audio CI usa Dummy; no es escucha humana.
- No se modificó runtime, escenas, scripts, materiales ni recursos.
- No se modificó `main`, no se fusionó PR #70 y no se aceptó 010A.
- No se autoriza con este informe comenzar 010B ni Entrada 011.

## 8. Evidencias

Artefactos del run:
- Visual: `18429645586`, 50 PNG, 7.705.547 bytes, SHA-256 del artefacto ZIP: `767dfe9675c735bb89a2d1be903800514835ad38506d10a36d5ece7c0be9d240`.
- Fuente: `18429466061`, 29.545.077 bytes, SHA-256 del artefacto ZIP exterior: `916cb36cadb267c0b0d400135ec16bd148d4fec7b0e50c0a20d06200980b5f3a`.
- SHA-256 ZIP fuente interior verificado contra sidecar: `53ce31bbed1c402e942af37a4e538125cd438391f450885b97be0a3d422df69c`.

Capturas examinadas: `01-menu-principal.png`, `04-protocelula-teclado.png`, `07-protocelula-tactil.png`, `apertura_cap_24_5.png`, `apertura_cap_25_0.png`, `apertura_cap_26_0.png` y `apertura_cap_28_0.png`.


## Addendum técnico — lectura del ciclo de fragmentos (01-ene-2027)

La revisión posterior de `cinematica_inicio.gd` aclara por qué algunos restos se ven pegados a la superficie:

1. `_crear_rotura_visual()` oculta el cuerpo intacto y crea entre 10 y 24 rocas de baja resolución. Nacen dentro del radio (0,55–0,92 R) mientras la esfera principal está oculta y salen hacia 1,18–1,82 R durante aproximadamente 0,62–0,92 s.
2. Tras una espera de 1,25 s, el remanente reaparece y recupera su escala en 0,9 s; los fragmentos de rotura se limpian.
3. `_crear_acrecion()` crea una marca superficial centrada en 1,08 R y pequeños fragmentos de reacreción, escape y material ligado.
4. Los fragmentos de reacreción salen y regresan a un destino de 1,08 R durante 2,8 s, y se encogen al final; los restos ligados pasan a órbitas de 1,45–1,85 R.

Por tanto, los fragmentos pequeños que aparecen sobre la esfera en los fotogramas posteriores pueden corresponder a la reacreción/marca deliberada, no necesariamente a una colisión o penetración física incorrecta. Aun así, la proximidad al radio de superficie y el contraste de materiales hacen que el efecto sea visualmente ambiguo. La evidencia estática no permite dictaminar clipping. El criterio futuro debe ser que el espectador distinga con claridad la eyección inicial, la reconstrucción del remanente, la cicatriz superficial y los restos orbitales/escapados.

La mejora no debe consistir en borrar todos los restos superficiales ni en añadir un anillo/explosión genérico. Conviene separar visualmente las cuatro categorías, medir sus posiciones relativas a R y capturar la secuencia completa con mayor frecuencia. No se modificó el script.
