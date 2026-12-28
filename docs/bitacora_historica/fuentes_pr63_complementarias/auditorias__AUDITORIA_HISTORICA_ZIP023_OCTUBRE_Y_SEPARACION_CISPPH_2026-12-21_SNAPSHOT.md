<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_HISTORICA_ZIP023_OCTUBRE_Y_SEPARACION_CISPPH_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 4e1ddc522a7b6ea7b047635aa7884e857dbda10b. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría histórica ZIP Entrada 023 / prototipo Octubre y separación C.I.S.P.P.H.

**Fecha:** 2026-12-21  
**Alcance:** inventario Git de entregas 009/010/023/Octubre, árbol extraído `proyecto_entrada_023`, registro maestro raíz y copia embebida, fragmentos EON, y separación de la demostración C.I.S.P.P.H.  
**Método:** inspección estática de GitHub (árboles, archivos, escenas, scripts y registros), contrastada con los resultados previos de CRC32 en AUD-056. No se ejecutó Godot.

## 1. Archivos de entrega y huellas registradas

`archivo/GENESIS/entregas/` contiene:
- `Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip` (81.096 bytes).
- `Ecos_del_Cosmos_Entrada_010.zip` (731.705 bytes).
- `Ecos_del_Cosmos_Entrada_023_Parqueadero_Integrado_Protocolo_Umbral.zip` (196.664 bytes).
- `Ecos_prototipo_temprano_octubre.zip` (704.281 bytes).

`archivo/GENESIS/SHA256.txt` conserva los hashes SHA-256 de estos ZIP:
- 009: `d6576db8dc48c0ea379af00f940df47e955d936ccfe3b4df94041eded92b95be`.
- 010: `0da0ae06f6e5daf2fd639cbdd1f1f04f62c01615b5f26ae3737b6dbfde7b2226`.
- 023: `bf44b11aaf5234e65f1aeae24a5e7a780779cf298ee1ef40f39da3e6919da6e0`.
- Octubre: `3f24b880d05547bc17b7530736350348dbe49c4904ee239e161f03bbe0676837`.

Los hashes identifican los archivos archivados. AUD-056 además comparó el ZIP 023 contra la carpeta extraída y obtuvo coincidencia de rutas y CRC32 en 55/55 archivos; no se afirma que se haya hecho una comparación criptográfica byte a byte mediante SHA-256.

## 2. Entrada 023: proyecto disponible y discrepancia de identidad

**Verificación previa de integridad:** AUD-056 registra 55/55 rutas y CRC32 coincidentes entre el ZIP 023 y `archivo/GENESIS/proyecto_entrada_023/`. La carpeta es una representación extraída coincidente según CRC32; esta revisión amplía la clasificación semántica de sus archivos.

En `archivo/GENESIS/proyecto_entrada_023/` hay un árbol Git de 61 entradas (archivos y directorios), con proyecto Godot y escenas/scripts/datos suficientes para inspección estática.

### Discrepancia de nombre
- El ZIP se llama `Ecos_del_Cosmos_Entrada_023_Parqueadero_Integrado_Protocolo_Umbral.zip`.
- La carpeta se llama `proyecto_entrada_023`.
- Sin embargo, `project.godot` dentro de esa carpeta conserva `config/name="Ecos del Cosmos — Entrada 022 (misiones y expediciones)"`.
- El `REGISTRO_MAESTRO...` embebido dentro de esa carpeta conserva versión 1.5 y dice que el corte era después de Entrada 021/preparación de 022, aunque más abajo incluye la sección Entrada 023.

El registro maestro raíz `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt` es una versión 1.6 actualizada después de Entrada 023. Declara que el creador informó «funciona bien» y que Entrada 023 recupera la asignación de puestos en la misión. Esa confirmación es general: el propio registro dice que no se aportó captura ni salida de consola en ese mensaje. Por tanto, usar el registro raíz v1.6 como autoridad histórica posterior y tratar la copia v1.5 embebida como snapshot desactualizado; no confundirla con una segunda validación.

## 3. Qué contiene el proyecto Entrada 023

### 3.1 Recorrido principal del juego
`project.godot` abre `scenes/principal.tscn`. La escena contiene:
- fondo espacial;
- nave y cámara;
- cinco planetas con semillas distintas;
- panel de planeta en CanvasLayer.

`principal.gd` mantiene descubrimientos, Ecos observados, superficies guardadas, fragmentos resonantes y guardado `user://ecos_del_cosmos_save.json`. La exploración superficial se conecta desde el panel planetario. Los módulos `ecos_3d.gd`, `superficie_planeta.gd`, `recoleccion.gd`, `industria.gd`, `refugios.gd`, `derrumbes.gd`, `ciclo_supervivencia.gd` y otros forman parte del proyecto de juego.

Los datos `perfiles_planetarios.json`, `ecos.json`, `catalogo_materiales.json`, `recetas.json`, `suelos.json`, `vegetacion.json`, `tecnologia.json` y `audio_notas.json` están en el árbol. Los perfiles declaran valores ilustrativos/procedurales, no mediciones científicas.

### 3.2 Misión «Expedición: Protocolo de Umbral»
La misión está conectada al panel planetario mediante un botón y se carga como escena aparte `scenes/misiones/terminal_expediciones.tscn`. Usa `data/misiones/puerta_umbral.json`, con expedientes ficticios. El comentario del script dice expresamente que no accede a cámaras, reconocimiento biométrico real, Internet ni bases de datos externas.

La misión es una mecánica ficticia de inspección/registro contextualizada como control de acceso a un hábitat; no es el producto académico de parqueaderos. Su guardado separado es `user://ecos_del_cosmos_misiones_entrada023.json`.

### 3.3 Demostración C.I.S.P.P.H. aislada
El árbol también contiene `scenes/demostraciones/cispph_control_parqueaderos.tscn` y su script. La escena es autónoma y no aparece como nodo en `principal.tscn`; tampoco hay referencias a ella en `principal.gd` ni en el botón de misión. Se abre como escena de demostración independiente.

El script declara:
- prototipo visual/funcional de flujo manual;
- 12 puestos ficticios;
- datos en memoria;
- sin persistencia al cerrar;
- sin conexión a base de datos;
- no aplica reglas reales de autorización, tarifas ni minutos de gracia.

El registro maestro raíz explica que C.I.S.P.P.H. es un proyecto académico independiente sobre control de ingreso/salida de vehículos en parqueaderos de propiedad horizontal. La escena del juego no sustituye el producto académico, sus requisitos, modelos, documentación ni aceptación docente.

**Separación correcta:** conservar la demo como escena aislada de referencia/ayuda visual si el PO así lo desea; no mezclar sus requisitos académicos con la simulación ficticia de la misión ni con los sistemas biológicos/cósmicos del juego. La misión Protocolo de Umbral y sus datos ficticios pertenecen al videojuego; solo la demo autónoma C.I.S.P.P.H. es un prototipo académico aislado.

## 4. Hallazgo de coherencia funcional en la asignación de puestos de la misión

El registro maestro v1.6 define seis puestos U-01…U-06 y enumera una prueba pendiente: UM-02 solo debe autorizar después de las dos comprobaciones y con otro puesto libre.

La lectura estática de `terminal_expediciones.gd` muestra:
- `decision_esperada()` determina si las verificaciones están completas;
- `registrar_decision("AUTORIZAR")` llama primero a `reservar_puesto_para_caso()`;
- solo después calcula si la decisión era correcta;
- por tanto, una autorización incorrecta por falta de comprobaciones puede reservar un puesto y luego ser contabilizada como decisión errónea. La función no bloquea la reserva por incumplimiento de verificaciones; solo exige seleccionar un puesto libre.

Esto no demuestra un fallo de ejecución, pero sí una discrepancia entre el criterio de prueba documentado («UM-02 solo debe autorizar tras las dos comprobaciones») y el flujo estático. Hay que decidir si una decisión incorrecta debe:
1. permitirse como error pedagógico, pero sin reservar un puesto real de la simulación; o
2. reservar como consecuencia deliberada del error, registrándolo explícitamente como asignación indebida.

El comportamiento actual no documenta esa consecuencia y debe revisarse antes de reutilizar la misión como plantilla de control.

Además, el registro de cada decisión guarda caso, decisión, decisión esperada, corrección y verificaciones; la asignación U-xx se añade al texto de bitácora de la sesión, pero no se ve un campo de puesto en `decisiones_registradas` que persista en el JSON de resultados. Si se espera historial verificable de la asignación, debe añadirse a una futura especificación y prueba; no modificar en esta auditoría.

## 5. Entrada 023 y el límite de C.I.S.P.P.H.

La Entrada 023 recupera una función de asignación de puestos dentro de una misión ficticia. El registro explica que Entrada 022 había omitido esa asignación de la misión, aunque la escena C.I.S.P.P.H. separada seguía existiendo. La omisión se describe como regresión de diseño del videojuego, no como una transferencia de todo el proyecto académico al juego.

No confundir:
- **Ecos del Cosmos — misión:** control de acceso a un hábitat ficticio, expedientes de ficción, puestos U-01…U-06 temporales.
- **C.I.S.P.P.H. — demo académica:** escena autónoma, 12 puestos A01…A12, registros manuales en memoria, sin persistencia.
- **C.I.S.P.P.H. — producto académico:** sistema real por especificar, con requisitos/validación docente y datos/procesos propios; no está implementado por la demo.

## 6. Prototipo temprano de Octubre y muestras EON

El ZIP `Ecos_prototipo_temprano_octubre.zip` está archivado y tiene SHA-256 en `SHA256.txt`. AUD-056 ya comparó su directorio central con la snapshot E023: 21 rutas comunes, 16 CRC32 idénticos y 5 distintos (`project.godot`, `fondo_espacial.gd`, `panel_planeta.gd`, `principal.gd`, `superficie_planeta.gd`). El informe de comparación semántica revisó seis rutas dirigidas de los tres ZIP, no todas las diferencias de Octubre. No existe una carpeta extraída completa del prototipo Octubre en el árbol consultado; por eso queda pendiente la revisión semántica exhaustiva de sus archivos divergentes.

El repositorio sí conserva dos muestras EON separadas:
- `archivo/EON/entrada_004_origen_2d/origen_vida.gd` y `sim_origen.gd`: prototipo 2D de origen de vida con vesícula, recolección de lípidos/aminoácidos/nucleótidos, división y pulsos del Eco.
- `archivo/EON/entrada_008_criatura_sdf/criatura_sdf.gd`: prototipo 3D de criatura con malla SDF/procedural, shader de membrana y deformación/animación ligada al movimiento.

Estas dos carpetas son muestras concretas de EON, no evidencia de que representen todo el ZIP de Octubre. La revisión confirma que hubo exploración 2D y 3D en EON; no autoriza a tratar esos prototipos como base obligatoria de ORIGIN ni a asumir que todo lo que aparece en ellos se migró.

El concepto consolidado `Ecos_del_Cosmos_concepto_completo29.txt` (11-oct, v1.0) declara explícitamente que el proyecto 2D seguía siendo el principal funcional y que el prototipo 3D no debía sobrescribirlo. Esa es una fotografía histórica de octubre. La dirección posterior del PO para Ecos del Cosmos actual prioriza experiencia 3D coherente en todas las etapas; no usar la preferencia histórica 2D como decisión vigente.

## 7. Reconciliación de documentos históricos

- `Ecos_del_Cosmos_concepto_completo.txt` es un concepto largo en texto corrido, sin cabecera de versión/fecha comparable; conservarlo como fuente histórica, no como estado de implementación.
- `Ecos_del_Cosmos_concepto_completo29.txt` es una reorganización consolidada del 11-oct, v1.0, con convención de estados, historial y hoja de ruta.
- `Ecos_del_Cosmos_Registro_de_Desarrollo_001.md` (11-oct) documenta una prueba de concepto y declara que no valida rendimiento, guardado, contenido de supervivencia ni multijugador.
- El registro maestro raíz v1.6 es posterior al registro embebido v1.5 y contiene la actualización explícita de Entrada 023.
- La presencia de una versión dentro de la carpeta del proyecto no la convierte en la autoridad más reciente; prevalece la versión raíz posterior, con procedencia y fecha claras.

## 8. Límites de esta auditoría

- El ZIP 023 ya tiene verificación previa de rutas y CRC32 55/55 frente a la carpeta extraída; no se realizó una segunda comparación SHA-256 por archivo.
- El ZIP Octubre tiene comparación de directorio central/CRC32 contra E023 (21 rutas comunes, 16 idénticas, 5 distintas) y revisión semántica dirigida limitada; no existe una extracción completa disponible para revisar todos sus archivos divergentes.
- No se ejecutó Godot 4.7.2 ni se repitieron las pruebas del creador.
- La confirmación de «funciona bien» de Entrada 023 es la declaración general registrada por el PO; no se inventan resultados por caso.
- La discrepancia UM-02 es inspección estática y requiere validación/decisión.
- No se modificó C.I.S.P.P.H., no se importó código académico al juego y no se alteró ningún archivo de código.

## 9. Recomendaciones

1. Mantener `REGISTRO_MAESTRO...` raíz v1.6 como referencia histórica más reciente; etiquetar la copia embebida v1.5 como snapshot desactualizado.
2. Reconciliar el nombre de `project.godot` («Entrada 022») con el ZIP/carpeta/registro Entrada 023 en una futura actualización documental autorizada.
3. Mantener `cispph_control_parqueaderos.tscn` aislada; no convertirla en escena principal ni mezclar su modelo académico con el videojuego.
4. Aclarar el criterio de UM-02: bloquear una autorización sin verificaciones o registrar la asignación como consecuencia deliberada de una decisión incorrecta.
5. Si el historial debe conservar el puesto asignado, incluir el identificador U-xx en los datos persistidos de decisión.
6. No declarar el ZIP de Octubre auditado hasta disponer de extracción/manifiesto verificable; usar las dos muestras EON solo como referencias de esos componentes concretos.
7. Comparar cualquier reutilización de EON con la dirección vigente 3D del PO, no con el corte 2D del 11-oct.

**Estado:** carpeta Entrada 023 y correspondencia ZIP 023 (55/55 CRC32) revisadas estáticamente; clasificación C.I.S.P.P.H./misión corregida; ZIP Octubre tiene comparación CRC parcial y revisión semántica dirigida, pero falta inspeccionar todas sus divergencias. No es validación de ejecución ni aceptación de la misión.


## 10. Aclaración adicional: las escenas 3D también son pruebas aisladas

El árbol 023 contiene dos escenas 3D de prueba independientes:
- `scenes/prueba_mundo_3d.tscn` → `prueba_mundo_3d.gd` (773 líneas), cuyo encabezado la identifica como Entrada 006 y dice explícitamente que es experimental y separada de la partida 2D funcional; el personaje es un marcador temporal, no el diseño definitivo de la célula.
- `scenes/prueba_mineria_3d.tscn` → `prueba_mineria_3d.gd` (2.338 líneas), cuyo encabezado indica que conserva sistemas de Entradas 010–015/021, pero no reemplaza el terreno continuo de Entrada 006 ni la partida 2D.

Ninguna de estas dos escenas es `run/main_scene`: el proyecto abre `principal.tscn`, una escena espacial 2D con nave, cámara, cinco planetas y panel. Por tanto, el ZIP 023 conserva una partida principal 2D y pruebas 3D separadas. Es una evidencia histórica de experimentación 3D, no prueba de que el juego principal ya hubiera migrado a 3D. La dirección actual del PO de mantener experiencia 3D coherente en todas las etapas es posterior y prevalece sobre ese corte histórico.

## 11. Alcance final del bloque histórico

- Entrada 023: árbol Git revisado estáticamente; no se comparó su ZIP binario con la carpeta extraída.
- Octubre: ZIP identificado y hash registrado, pero sin extracción disponible en el árbol; revisión interna pendiente.
- EON: dos muestras concretas 2D/3D inspeccionadas, no todo el archivo histórico.
- C.I.S.P.P.H.: escena autónoma aislada; no integrada en la escena principal.
- Pruebas del creador de 023: confirmación general registrada en el maestro raíz v1.6; no se reprodujeron.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.85. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.


## Addendum de autoridad del PO — 22-dic-2026

La instrucción vigente del PO establece que GENESIS E020–E023 se conservan como material histórico relacionado con C.I.S.P.P.H. y no como código activo de Ecos del Cosmos. La clasificación anterior de la misión «Expedición: Protocolo de Umbral» como ficción de Ecos y de la demo como C.I.S.P.P.H. se conserva como interpretación del registro maestro v1.6 y del snapshot histórico, pero no autoriza reutilizar ni integrar ninguno de esos módulos en ORIGIN. La demo C.I.S.P.P.H. permanece aislada; cualquier idea narrativa que se quiera rescatar debe reespecificarse desde cero y aprobarse. Ver [AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md](AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md) y Colmena §14.114.
