# Inventario y recuperación 31 — prototipos HTML de Ecos del Cosmos

**Estado:** procedencia y descripción recuperadas; artefactos ejecutables no localizados en las fuentes accesibles de este corte.  
**Rama:** `archivo/bitacora-maestra-2026-12-28`.  
**Regla:** no reconstruir un archivo nuevo y presentarlo como original; no cambiar el proyecto de Godot a HTML.

## 1. Hallazgo principal

La bitácora contiene evidencia histórica de **más de una entrega/representación HTML**. No se debe asumir que el artefacto web privado, el ZIP editable, el archivo `index.html`, el ZIP Godot de Entrada 010 y el documento de referencia de construcción son un solo paquete.

| Registro | Qué era | Evidencia de origen | Estado actual de recuperación |
|---|---|---|---|
| Prototipo HTML5 inicial | Prototipo jugable 2D Canvas/pixel art con audio sintetizado, recorrido célula→superficie→base→nave→otro planeta | Bitácora, sección consolidada de primer chat; artefacto privado Claude: https://claude.ai/artifact/2hzNeMS6DP3KPFHeu5nzmN; se reportó un `index.html` de ~134 KB | URL histórica preservada; no accesible desde el visor web de esta sesión. No se recuperó su código binario. |
| Prototipo HTML/JavaScript editable | `index.html` más `ecos-del-cosmos-editable.zip`; proyecto separado por módulos en `src/`, con `template.html` y `build.py` que regenera el HTML | Bitácora, §19, líneas 1558–1578; el historial dice expresamente que se recibió | Nombre/estructura/funciones descritos; el ZIP y el HTML no aparecen como archivos disponibles en la Biblioteca actual. |
| Paquete Godot Entrada 010 | `Ecos_del_Cosmos_Entrada_010_Construccion_Modular.zip` y script de prueba 3D | Bitácora, líneas 1683 y 1724; auditoría Trello AUD-056/058 | Distinto del ZIP HTML editable. Se documenta como paquete Godot preparado para prueba de usuario; no se debe confundir con el navegador. |
| Documento de referencia de construcción | `Ecos_del_Cosmos_Referencia_Construccion_HTML.md` y `docs/REFERENCIA_CONSTRUCCION_PROTOTIPO_HTML.md` | Anexo 09, líneas 3031–3052; reconstrucción 21 | Texto del Anexo 09 preservado; el archivo Markdown independiente citado tampoco se ha cotejado con copia original. |
| ZIP Godot 009/010 | Paquetes de entregas de minería/construcción 3D | AUD-056 y AUD-058; comparación CRC32 y Markdown internos | Existencia y comparaciones históricas documentadas. No equivale al ZIP `ecos-del-cosmos-editable.zip`. |

## 2. Estructura documentada del prototipo editable

La bitácora describe el ZIP `ecos-del-cosmos-editable.zip` con estos módulos:
- `src/1_core.js`: audio y música.
- `src/2_world.js`: planetas, especies, bloques, tecnologías e historia/LORE.
- `src/3_state_cell.js`: célula.
- `src/4_surface.js`: superficie, Ecos, Estática y base.
- `src/5_space.js`: nave y mapa estelar.
- `src/6_ui_main.js`: menús y guardado.
- `template.html`: plantilla.
- `build.py`: regenera `index.html`.

El historial también menciona que los textos narrativos estaban en LORE y los costes de construcción en BLK, ambos dentro de `2_world.js`. No se ha visto el código fuente para confirmar nombres internos, estructura real o correspondencia exacta con la versión jugable descrita.

## 3. Inventario funcional que sí se puede recuperar del texto

| Sistema del HTML | Función descrita | Límite documentado |
|---|---|---|
| Generación procedural | Semillas, hash, ruido interpolado y capas de ruido; perfiles de bioma/planeta | Generación 2D por Canvas; no demuestra equivalencia con el generador Godot |
| Terreno/chunks | Mapas por chunks, edición y descarga de chunks lejanos | No es terreno 3D ni física estructural |
| Especies | Nombres, forma, tono/frecuencia, dieta, producción, tamaño, color y temperamento | No se ha verificado la implementación fuente ni la autonomía real de cada agente |
| Célula | Movimiento, energía, nutrientes, depredadores, zonas y tres selecciones evolutivas con ventajas/costes | La evolución HTML no se considera implementada en Godot por aparecer en el prototipo |
| Superficie | Salud, temperatura, oxígeno, día/noche, hábitats, plantas, Ecos y depredadores | No implica portado completo a la superficie actual de Godot |
| Ecos | Llamadas/notas, atraer, alimentar, vincular, reproducción/herencia y capas musicales por individuo | Las frecuencias son reglas de diseño/síntesis, no leyes científicas universales |
| Estática | Deterioro musical/ambiental, peligros y respuesta por resonancia | Requiere evaluación de accesibilidad; no copiar destellos/ruidos molestos |
| Construcción 2D | Bloques de base, costes, investigación, trajes, hangar y terraformador | Canvas 2D; no física estructural 3D |
| Espacio | Nave, sistemas, órbitas, planetas, saltos y aterrizaje | No demuestra navegación 6DOF ni multijugador |
| UI/guardado | Menús, configuración, ayuda, pausa, terminal, metaprogresión y localStorage | Guardado de navegador no es intercambiable con guardados Godot |
| Audio | Osciladores, filtros, ritmos, tonos, ruido, efectos y mezcla reactiva | No se ha recuperado audio fuente ni medido en el equipo del PO |
| Accesibilidad | Volumen, filtros, fobias/talasofobia, daltonismo, ausencia de flashes, cámara, contraste, escala UI, radar y texto grande | Opciones descritas; no se han auditado ni validado todas |

El historial excluye del prototipo inicial el multijugador, enfermedades, ingeniería de vehículos con física y civilizaciones controladas por IA; se registraron como sistemas que requerían prototipos propios.

## 4. Búsqueda de artefactos ejecutables en este corte

### 4.1 Biblioteca de archivos

Se consultó la Biblioteca del usuario de forma recursiva y se filtró por ZIP, HTML y JavaScript. Los únicos ZIP localizados en ese inventario fueron:
- `admin-source-9f500.zip`
- `Ecos-del-Cosmos-ORIGIN001-010A-03db0cab30cd.zip`
- `Ecos-del-Cosmos-ORIGIN001-010A-1026faf5b7d5.zip`
- `Ecos-del-Cosmos-ORIGIN001-010A.zip`
- `SporeIdeas.zip`

No apareció `ecos-del-cosmos-editable.zip`, el `index.html` del prototipo ni sus módulos `.js`. Esto describe la Biblioteca consultada en este corte; no prueba que los archivos no existan en el PC, en otras conversaciones no adjuntas, en OneDrive o en respaldos externos.

### 4.2 GitHub y PR

Se revisaron los nombres de archivos cambiados en PR #1, #31, #35–#38 y #62–#69. No apareció un artefacto `.html`, `.js` o ZIP del prototipo editable; los resultados relacionados eran documentos de auditoría/reconstrucción. La reconstrucción 21 es una referencia textual, no el código.

### 4.3 Trello

- La búsqueda `index.html` global encontró una tarjeta de la pizarra **C.I.S.P.P.H.** cuyo archivo es `CISPPH/web/index.html`. Se excluye por completo: pertenece al proyecto académico y no es el prototipo de Ecos.
- La búsqueda restringida a la pizarra **Ecos del Cosmos** no encontró una tarjeta `index.html`; las coincidencias `HTML` son BIT-001 y AUD-058.
- AUD-058 registra la extracción histórica de 17 Markdown del ZIP 009 y 18 del ZIP 010, con 15 comunes idénticos. El único Markdown exclusivo de ZIP 010 es `docs/REFERENCIA_CONSTRUCCION_PROTOTIPO_HTML.md`; esto no demuestra que el ZIP 010 contenga el prototipo HTML ejecutable.
- AUD-056 compara los ZIP Godot 009/010 y el prototipo de octubre con el snapshot E023 por rutas/CRC32; su alcance no debe confundirse con la recuperación del ZIP HTML editable.

### 4.4 Enlace del artefacto privado

La URL histórica del artefacto Claude se conserva arriba, pero no pudo abrirse con el visor web de esta sesión. Eso no demuestra que el enlace esté roto; solo significa que el contenido no fue accesible aquí. No se ha descargado ni inspeccionado el artefacto.

## 5. Qué se puede y qué no se puede afirmar

**Sí está respaldado:**
- Existió al menos un prototipo HTML jugable descrito en la bitácora.
- Se documenta una entrega editable separada por módulos y un `build.py`.
- Se documentan funciones de célula, superficie, Ecos, Estática, construcción, tecnología, espacio, UI, guardado y audio.
- El usuario prefirió que las futuras entregas se implementaran como proyectos Godot y que el HTML se usara como referencia de mecánicas/ideas.
- El Anexo 09 solo describe cómo se tomaron principios de construcción del HTML para una prueba 3D en Entrada 010.

**No está respaldado en este corte:**
- Que el código original HTML esté recuperado.
- Que el artefacto privado siga disponible o corresponda exactamente al ZIP editable.
- Que el ZIP editable y el artefacto de 134 KB sean la misma versión.
- Que todas las funciones descritas funcionaran correctamente en el PC del PO; las métricas citadas proceden de un entorno de navegador automatizado.
- Que Godot haya portado ya todos esos sistemas.
- Que el paquete Godot Entrada 010 implementara todos los módulos del HTML.

## 6. Ruta de recuperación y paridad

1. Si se recupera desde el PC o un respaldo, preservar por separado `ecos-del-cosmos-editable.zip`, `index.html`, `ecos-del-cosmos.zip` y cualquier versión del artefacto; calcular SHA-256, tamaño y listado antes de extraer.
2. No modificar los originales. Extraer una copia de análisis y registrar el manifiesto completo de archivos.
3. Si no aparece el ZIP, solicitar al PO que adjunte el archivo o exporte el artefacto desde Claude; no reconstruirlo fingiendo que es el original.
4. Comparar las versiones por hashes y diffs; distinguir HTML inicial, paquete modular, artefacto privado y prototipo de construcción.
5. Crear matriz de paridad por sistema: comportamiento HTML → fuente y módulo original → capacidad equivalente actual en Godot → brecha → fase destino → prueba necesaria → evidencia → decisión del PO.
6. Reutilizar reglas, datos y diseño donde tengan valor, pero reescribir presentación en Godot 4.7.2. No copiar literalmente Canvas 2D ni duplicar la lógica de estado.
7. Priorizar el recorrido jugable real y la preservación de funciones; no convertir el inventario HTML en una lista de promesas ni intentar portar todo de una vez.
8. Para construcción, cotejar primero el sistema actual de Godot, los módulos de Entrada 010, geología/materiales y persistencia. El HTML aporta principios de interacción; no sustituye la arquitectura 3D ni el modelo físico de soporte.

## 7. Procedencia

- Bitácora original, §19, líneas 1558–1578: prototipo editable HTML/JavaScript y descripción de sistemas.
- Bitácora original, §20, líneas 1683–1724: Entrada 010 y nombres de paquetes.
- Bitácora original, §23, líneas 1720–1739: punto de reanudación y guía de prueba.
- Anexo 09 del Registro Maestro v1.6, líneas 3031–3052, blob contenedor `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`; reconstrucción textual 21.
- AUD-056 — Reconciliar ZIP GENESIS 009/010/octubre con el historial.
- AUD-058 — Recuperar y reconciliar documentos internos de ZIP 009/010.
- La bitácora también conserva la URL del artefacto Claude y la afirmación histórica de `index.html` de ~134 KB; no se verificó el binario en este corte.

**Conclusión:** la función documental del prototipo está recuperada con buen nivel de detalle, pero el artefacto ejecutable no. La prioridad siguiente es localizar el ZIP/HTML original y, mientras tanto, construir la matriz de paridad con Godot sin inventar contenido ni mezclarlo con C.I.S.P.P.H.


## Addendum — cotejo del texto analítico en el Documento Maestro 1.0 (29-dic-2026)

Se localizó y leyó la sección 19 del Documento Maestro 1.0 en `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`, líneas 420–545 (blob `47b011a1125433421a1c202402821e50bcff4705`). Esta sección contiene una descripción funcional bastante detallada del prototipo HTML editable y un análisis de los tres fragmentos GDScript por nombre y responsabilidad:

- `PlanetaProcedural`: semilla, biomas y segmentos 10×10; el valor de ruido calculado no se usa para generar celdas/sprites.
- `CriaturaJugador`: movimiento con `Input.get_vector`, energía y drenaje en Estática; al llegar a cero imprime y reinicia energía, sin muerte/reaparición real.
- `GestorFrecuenciasEcos`: diccionario de frecuencias y señal `eco_atraido`; la síntesis y búsqueda de Ecos eran solo mensajes/eventos fijos, sin audio real ni búsqueda espacial.

**Corrección de estado:** la descripción y el análisis textual de los tres fragmentos ya están recuperados en el Documento Maestro 1.0 y se reflejan en esta reconstrucción. Lo que sigue sin localizarse son los archivos fuente originales independientes de esos tres scripts y el código ejecutable del ZIP/HTML editable. No se debe describir como «perdido todo el contenido» ni reconstruir el código desde la descripción como si fuera el original.

La búsqueda adicional del 29-dic en el índice de archivos GitHub de la rama principal no devolvió coincidencias para `index.html`, `PlanetaProcedural`, `CriaturaJugador`, `GestorFrecuenciasEcos` ni `ecos-del-cosmos-editable.zip`. Este resultado de búsqueda no demuestra ausencia en todas las ramas, ZIP, respaldos o equipos externos; solo registra que el índice consultado no devolvió coincidencias.
