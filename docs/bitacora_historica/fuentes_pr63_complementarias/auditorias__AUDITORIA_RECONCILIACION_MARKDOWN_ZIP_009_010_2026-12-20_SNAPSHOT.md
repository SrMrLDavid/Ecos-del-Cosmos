<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_RECONCILIACION_MARKDOWN_ZIP_009_010_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: d7894f5bd264ff64cab5d6192739097e0c0953a4. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de reconciliación de Markdown — ZIP GENESIS Entrada 009/010

**Fecha de revisión:** 20–21 de diciembre de 2026  
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`  
**Rama de trabajo:** `docs/documento-colmena-auditoria-20261220`  
**PR documental:** [#63](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/63)  
**Tarjeta:** [AUD-058 — Recuperar y reconciliar documentos internos de ZIP 009/010](https://trello.com/c/7xcIvVTI/56-aud-058-recuperar-y-reconciliar-documentos-internos-de-zip-009-010)  
**Alcance:** extracción y comparación documental de los Markdown internos. No incluye ejecución de Godot ni una nueva comparación semántica exhaustiva de todos los archivos de código de los ZIP.

## 1. Resultado ejecutivo

Se recuperaron, extrajeron y leyeron los Markdown de los dos ZIP históricos directamente desde los blobs de GitHub, mediante lectura binaria en base64. La extracción fue de solo lectura: no se reescribieron, reemplazaron ni movieron los ZIP originales.

| Fuente | Entradas ZIP | Markdown extraídos |
|---|---:|---:|
| Entrada 009 — Estabilidad y soportes | 51 | 17 |
| Entrada 010 — Construcción modular | 143 | 18 |

Los archivos Markdown extraídos pasaron la comprobación de tamaño y CRC32 registrada en el directorio central de cada ZIP.

**Hallazgo principal:** 15 documentos aparecen en ambos ZIP y su contenido descomprimido es idéntico. No son quince versiones en conflicto. Entrada 009 conserva dos Markdown exclusivos; Entrada 010 conserva tres exclusivos. En total hay 20 documentos Markdown distintos entre ambos paquetes.

La lectura comparada del registro maestro permite clasificarlos así:

- **4 documentos conservados íntegramente** en los anexos del registro maestro 001–023.
- **16 documentos de uso operativo e histórico** cuyo contexto, resultados o contenido principal aparece resumido/reorganizado en la cronología del registro maestro, pero cuyas guías de prueba, controles, límites y estructura de fuente no se copiaron íntegramente como documentos completos.
- **No se encontró una contradicción de contenido entre los 15 Markdown compartidos**, ya que son idénticos entre los dos ZIP.

Esto no significa que los 16 documentos operativos sean prescindibles. Los ZIP siguen siendo la fuente primaria para consultar sus instrucciones exactas y sus procedimientos originales. Tampoco significa que estén “perdidos”: parte de su información está representada en el registro maestro, con un nivel de detalle menor.

## 2. Inventario de los 15 documentos compartidos e idénticos

Los siguientes nombres están presentes en ambos paquetes y su contenido extraído coincide:

1. `docs/DIRECCION_ARTISTICA_HIBRIDA_Y_REGLAS_MATERIALES.md`
2. `docs/ARQUITECTURA_CIENCIA_Y_RECURSOS.md`
3. `docs/PROPUESTA_HISTORIA_Y_CINEMATICA.md`
4. `INSTRUCCIONES_ENTRADA_006.md`
5. `REGISTRO_ENTRADA_006_CORREGIDA.md`
6. `INSTRUCCIONES_ENTRADA_002.md`
7. `INSTRUCCIONES_ENTRADA_004.md`
8. `REGISTRO_ENTRADA_005.md`
9. `INSTRUCCIONES_ENTRADA_003.md`
10. `INSTRUCCIONES_ENTRADA_005.md`
11. `INSTRUCCIONES_ENTRADA_006_CORREGIDA.md`
12. `REGISTRO_ENTRADA_006.md`
13. `LEEME_PRIMERO.md`
14. `INSTRUCCIONES_ENTRADA_007.md`
15. `REGISTRO_ENTRADA_007.md`

**Interpretación:** que los mismos documentos aparezcan en ambos paquetes indica que Entrada 010 llevó consigo documentación histórica que ya estaba incluida en Entrada 009. No deben generarse copias paralelas ni tratarse como dos versiones divergentes.

## 3. Documentos exclusivos de cada paquete

### Entrada 009

- `REGISTRO_ENTRADA_009.md`: registra la base heredada de la excavación persistente, la heurística local para tramos subterráneos, la colocación de soportes visuales con R, su persistencia por planeta, las pruebas recomendadas y los límites. Aclara que los soportes no tienen colisión ni generan derrumbes y que la estimación no es una simulación geotécnica.
- `INSTRUCCIONES_ENTRADA_009.md`: contiene la instalación aislada, escena de prueba, controles, procedimiento para abrir galerías, colocar soportes, cambiar de planeta, reiniciar y revisar persistencia.

### Entrada 010

- `INSTRUCCIONES_ENTRADA_010.md`: detalla modo de construcción B, selección de cimientos/columnas/vigas/paredes/techos con teclas 1–5, orientación Q, colocación y desmontaje, costes, colisiones, persistencia y migración por copia desde el guardado de Entrada 009.
- `REGISTRO_ENTRADA_010.md`: resume la implementación modular 3D, las reglas iniciales de apoyo, el guardado por planeta y sus límites.
- `docs/REFERENCIA_CONSTRUCCION_PROTOTIPO_HTML.md`: explica qué ideas del prototipo HTML 2D se trasladaron a la prueba 3D de Godot y qué sistemas no se transfirieron automáticamente.

La referencia HTML no presenta el HTML como una escena importable en Godot. Lo clasifica como referencia de interacción: selección de piezas, costes, validación de ubicación, colocación, retirada y devolución parcial de recursos. La migración a Godot se describe como una adaptación por módulos, no como una conversión automática del prototipo completo.

## 4. Comparación con el registro maestro 001–023

**Fuente cotejada:**  
`archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`  
Versión 1.6; corte histórico del 14 de octubre de 2026.

Se compararon los textos extraídos con el registro maestro y se inspeccionaron sus apartados cronológicos y anexos.

### 4.1 Conservados íntegramente

Estos cuatro documentos están incluidos en los anexos del registro maestro con el contenido completo:

- Dirección artística híbrida y reglas de materiales.
- Arquitectura, ciencia y recursos planetarios.
- Propuesta de historia y cinemática del primer despertar.
- Referencia sobre construcción del prototipo HTML.

Por tanto, no hace falta copiar de nuevo esos cuatro textos en `main` ni crear versiones duplicadas. Sus ZIP de origen deben conservarse como evidencia histórica.

### 4.2 Representados como resumen o cronología, no como copias completas

Los otros 16 documentos contienen sobre todo guías de apertura, controles, instrucciones paso a paso, criterios de prueba, registros de cambios y límites por entrada. El registro maestro recoge información sustancial de ellos en su bitácora, pero no conserva íntegramente cada documento operativo.

La cobertura más relevante se encuentra en:

- **Sección 20 — Bitácora cronológica 001–010:** alcance y estado de las Entradas 002–010.
- **Sección 21 — Pruebas técnicas y registros de consola:** pruebas reportadas, resultados y advertencias.
- **Sección 22 — Estado de archivos y conservación de copias:** paquetes históricos y separación de guardados.
- **Sección 23 — Próxima sesión y hoja de ruta inmediata:** punto de continuación histórico y las pruebas propuestas para Entrada 010.

La clasificación correcta para esos 16 textos es **resumen parcial / fuente operativa histórica conservada en ZIP**, no “documento íntegramente migrado” y tampoco “documento perdido”.

## 5. Qué aportan las fuentes sobre las Entradas 009 y 010

### Entrada 009 — estabilidad experimental y soportes

El registro y las instrucciones coinciden en que:

- Se agregó una heurística local para advertir sobre tramos subterráneos horizontales largos bajo techo.
- La tecla R coloca un marco de soporte visual en posiciones que cumplen unas condiciones básicas.
- Los soportes se guardan por planeta y se invalidan si pierden el suelo o el techo requerido.
- Los soportes de esa entrega son visuales, sin colisión física; no hay derrumbe automático ni cálculo real de resistencia.
- La regla es una heurística de juego, no una predicción geotécnica.

El registro maestro documenta que el creador probó el aviso y la colocación/actualización de soportes en el alcance básico comunicado. Esto no debe ampliarse a una validación de resistencia estructural real.

### Entrada 010 — construcción modular 3D

Las fuentes describen cinco piezas iniciales: cimiento, columna, viga, panel de pared y panel de techo. También registran:

- Modo de construcción B; selección 1–5; orientación de viga con Q.
- Colocación con clic izquierdo y desmontaje con clic derecho.
- Reglas simples de apoyo y colisiones mediante cuerpos/formas 3D.
- Persistencia de las construcciones por planeta.
- Un archivo de guardado propio y migración mediante copia, conservando el guardado anterior.
- Costes provisionales tomados de recursos geológicos, sin cadena industrial completa.
- Ausencia de vista fantasma, física estructural avanzada, cargas complejas y derrumbes.

**Estado de aceptación:** el registro maestro especifica que Entrada 010 fue preparada y revisada estáticamente, pero no tenía una prueba completa aportada por el creador en ese corte. No debe marcarse retrospectivamente como validada solo porque las mecánicas fueran heredadas o continuaran en entradas posteriores.

## 6. Relación con la auditoría CRC previa

Este trabajo amplía la inspección documental de los ZIP. No invalida ni sustituye la comparación anterior de archivos de proyecto frente a la snapshot GENESIS/E023:

- Entrada 009: 30 rutas comunes; 26 idénticas y 4 diferentes frente a E023.
- Entrada 010: 32 rutas comunes; 28 idénticas y 4 diferentes frente a E023.
- El registro anterior señalaba diferencias entre los paquetes 009 y 010 en `project.godot` y `prueba_mineria_3d.gd`; esa comparación de código/archivos debe conservarse separada de la comparación de Markdown de este informe.

La extracción actual solo permite afirmar integridad y reconciliación de los Markdown. No ejecuta ni certifica los proyectos de Godot.

## 7. Decisión documental recomendada

1. Conservar los dos ZIP y sus rutas originales sin modificarlos.
2. Usar el registro maestro como referencia cronológica, sin reemplazar los documentos de instrucciones originales.
3. Enlazar los cuatro anexos completos y clasificar los otros 16 documentos como fuentes operativas históricas resumidas.
4. No crear duplicados de los 15 documentos idénticos compartidos.
5. Mantener explícito que Entrada 009 tuvo una prueba básica comunicada por el creador y que Entrada 010 no cuenta con aceptación completa demostrada en el registro consultado.
6. Actualizar la tarjeta AUD-058 y pasarla a revisión documental. La tarjeta no se marca como terminada hasta que el Product Owner revise esta clasificación.

## 8. Límites y tareas que siguen fuera de este cierre

Esta auditoría no cierra:

- La comparación semántica completa de todos los archivos de código dentro de los ZIP frente a E023 y las versiones posteriores.
- La validación local de cada entrega en Godot 4.7.2.
- La aceptación de Entrada 010 ni de 010A.
- La escucha y aprobación artística/licencia de los siete OGG activos.
- La revisión semántica individual de todos los PR históricos y sus diffs.
- La normalización global de metadatos y enlaces de las 56 tarjetas abiertas.

No se realizaron cambios en `main`, código de juego, ZIP originales ni guardados de usuario. No se fusionó ningún PR.

---

**Conclusión:** los ZIP 009/010 conservan documentación operativa útil y trazabilidad histórica. Cuatro de sus documentos están conservados íntegramente en el registro maestro; los demás están reflejados de forma parcial en la cronología, pero siguen siendo fuentes primarias necesarias para sus procedimientos y pruebas. No hay evidencia de pérdida total de estos documentos ni razón para duplicarlos indiscriminadamente.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.51. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
