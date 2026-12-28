<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_COMPARACION_SEMANTICA_ZIP_009_010_OCTUBRE_E023_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 0584961f4e1d71e0585a604bbf8692ed4c666278. Copia preservada sin cambiar su estado de autoridad. -->

# Comparación semántica dirigida de código — ZIP 009/010, prototipo de octubre y snapshot E023

**Fecha:** 21 de diciembre de 2026  
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`  
**Base histórica de comparación:** `archivo/GENESIS/proyecto_entrada_023/`  
**Fuentes ZIP:** `Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip`, `Ecos_del_Cosmos_Entrada_010.zip`, `Ecos_prototipo_temprano_octubre.zip`  
**Alcance:** catálogo de entradas ZIP y comparación dirigida de seis archivos relevantes. No es una revisión semántica exhaustiva de todos los archivos ni una ejecución de los proyectos.

## 1. Resultado ejecutivo

Se volvió a abrir la tabla central de los tres ZIP, se verificaron CRC32 de los archivos de código seleccionados y se extrajeron en memoria para compararlos con los archivos equivalentes de la snapshot E023. Los ZIP originales no se modificaron.

La evolución documentada queda así:

- **Prototipo de octubre:** base temprana de exploración, con una superficie mucho más sencilla y un fondo espacial dibujado por código; el proyecto incluye un ajuste de física/gráficos distinto (Jolt/D3D12 en la configuración analizada).
- **Entrada 009:** incorpora excavación 3D persistente y una heurística local de estabilidad. La colocación de soportes es visual y no tiene colisión física.
- **Entrada 010:** conserva la base de Entrada 009 y añade cinco piezas constructivas (cimiento, columna, viga, pared y techo), reglas simples de apoyo, costes y persistencia. También copia el guardado 009 hacia un archivo 010 independiente, sin sobrescribir el origen.
- **Snapshot E023:** contiene una evolución posterior: más sistemas alrededor de la minería, construcción/refugios, costes, evaluación de colocación, lógica modular y persistencia extendida. En `principal.gd` y `panel_planeta.gd` también aparece la integración posterior del «Protocolo de Umbral».

No encontré evidencia en esta inspección de que los ZIP 009/010 contengan una función de código que deba recuperarse automáticamente en el juego actual. Los archivos antiguos deben entenderse como etapas anteriores, no como parches listos para integrar.

## 2. Conteos de entradas y comparación de ZIP 009/010

Los conteos siguientes distinguen entradas centrales, archivos reales y cachés de editor:

| Paquete | Entradas ZIP | Archivos no-directorio | Cachés `.godot/` identificadas | Observación |
|---|---:|---:|---:|---|
| Entrada 009 | 51 | 47 | 0 | Proyecto y documentos 009 |
| Entrada 010 | 143 | 106 | 56 | Incluye caché de editor/shaders |
| Prototipo octubre | 139 | 104 | 83 | Incluye caché de editor/shaders |

Al excluir directorios, la comparación de archivos entre 009 y 010 da:
- 45 rutas de archivo compartidas.
- 43 archivos idénticos por CRC32 y tamaño.
- 2 archivos distintos: `project.godot` y `scenes/prueba_mineria_3d.gd`.
- Solo en 009: `REGISTRO_ENTRADA_009.md` e `INSTRUCCIONES_ENTRADA_009.md`.
- Solo en 010, como archivos de proyecto/documentación: referencia HTML de construcción, instrucciones y registro de Entrada 010, además de dos archivos `.uid` de escenas/scripts. Los otros archivos añadidos al ZIP son principalmente cachés `.godot/`.

Por tanto, los cambios funcionales de código entre 009 y 010 se concentran en `prueba_mineria_3d.gd`; el cambio en `project.godot` es metadata/configuración. No se debe contar cada archivo de caché como una función nueva.

## 3. Archivos dirigidos frente a E023

Se verificaron seis rutas:

| Archivo | ZIP 009 | ZIP 010 | E023 | Lectura |
|---|---|---|---|---|
| `project.godot` | distinto | distinto | base | diferencia de nombre de proyecto |
| `scenes/panel_planeta.gd` | 101 líneas, CRC `367d3627` | idéntico a 009 | 118 líneas | E023 incorpora interfaz de misión |
| `scenes/principal.gd` | 328 líneas, CRC `afcc7619` | idéntico a 009 | 385 líneas | E023 añade el flujo de misión/pausa |
| `scenes/prueba_mineria_3d.gd` | 1.315 líneas, 52 funciones | 1.730 líneas, 69 funciones | 2.338 líneas, 97 funciones | evolución principal entre las entregas |
| `scenes/fondo_espacial.gd` | idéntico a E023, CRC `7a1a714e` | idéntico a 009 | 70 líneas | no hay divergencia de contenido en estas versiones |
| `scenes/superficie_planeta.gd` | idéntico a E023, CRC `fb1900e0` | idéntico a 009 | 658 líneas | no hay divergencia de contenido en estas versiones |

La auditoría CRC anterior sigue registrando cuatro rutas diferentes frente a E023 en cada paquete 009/010: `project.godot`, `panel_planeta.gd`, `principal.gd` y `prueba_mineria_3d.gd`. Esta inspección semántica dirigida confirmó el contenido de esas cuatro rutas. Las otras dos rutas seleccionadas (`fondo_espacial.gd` y `superficie_planeta.gd`) coinciden exactamente con E023.

### 3.1 `project.godot`

La configuración de ZIP 010 conserva `config/name="Ecos del Cosmos — Entrada 009 (experimental)"`, aunque el script de minería, el nombre del guardado y los documentos del paquete ya identifican Entrada 010. Esto es un desfase del nombre mostrado del proyecto, no evidencia de que la mecánica de construcción sea de Entrada 009.

La configuración de E023, por su parte, se presenta como Entrada 022 (misiones y expediciones). No debe inferirse la versión funcional exacta de cada script solamente a partir de `config/name`.

### 3.2 `panel_planeta.gd` y `principal.gd`

Las versiones de 009 y 010 coinciden entre sí. Frente a E023, la diferencia funcional principal es la incorporación posterior del «Protocolo de Umbral»:

- El panel posterior añade acceso a la misión y el helper que la abre.
- `principal.gd` posterior registra la escena de misión, conserva el planeta de contexto, pausa los nodos espaciales, instancia la interfaz y restaura el flujo al cerrar.
- En 009/010 la navegación permanece centrada en el panel planetario y el aterrizaje/salida de superficie.

La ausencia del sistema de misión en 009/010 es cronológica: E023 representa una etapa posterior. No constituye una regresión ni una función perdida en la snapshot posterior.

### 3.3 `prueba_mineria_3d.gd`: Entrada 009

La versión de 009 tiene 52 funciones y 1.315 líneas. Entre las áreas identificadas:
- carga de datos, creación del terreno/geología y persistencia por planeta;
- minado de bloques, inventario, exploración y escaneo de vetas;
- colocación de soportes con R, comprobación de hueco bajo techo y validación de suelo/techo;
- cálculo de un indicador de estabilidad local a partir de la longitud de tramos bajo techo y la cercanía de soportes;
- persistencia de las excavaciones/soportes en `user://ecos_del_cosmos_excavacion_entrada009.json`.

El texto del propio código indica que los soportes reducen el riesgo estimado, pero no tienen colisión física. La etiqueta habla de una estimación, no de resistencia ni de cálculo geotécnico. No hay base para describir esta entrega como simulación real de derrumbes.

### 3.4 `prueba_mineria_3d.gd`: Entrada 010

La versión de 010 tiene 69 funciones y 1.730 líneas. A la base de excavación 009 añade una capa constructiva con cinco piezas:
1. cimiento,
2. columna,
3. viga,
4. pared,
5. techo.

Las funciones nuevas relevantes incluyen selección de pieza, definición de dimensiones, cálculo de posición, validación de apoyo, detección de solapamiento, reconstrucción visual y desmontaje. La validación es una serie de reglas locales (por ejemplo, columna sobre cimiento, viga con apoyo de columna, pared con columna próxima y techo con viga), no un modelo estructural físico avanzado.

La persistencia está separada:
- origen 009: `user://ecos_del_cosmos_excavacion_entrada009.json`;
- archivo de 010: `user://ecos_del_cosmos_excavacion_entrada010.json`.

Si no existe el guardado 010, el código intenta cargar el 009, valida el objeto y su versión y escribe el estado en el archivo nuevo. El mensaje del código declara que el archivo anterior no se modifica. El usuario podía continuar una copia aislada sin arriesgar el guardado de la entrada previa.

### 3.5 Evolución posterior en E023

La versión de E023 del mismo script tiene 97 funciones y 2.338 líneas. Entre las ampliaciones verificadas:
- piezas adicionales para refugios;
- funciones de costes múltiples y pago/reembolso;
- evaluación de colocación como función separada que alimenta tanto la vista fantasma como la colocación real;
- mensajes de razón de apoyo inválido y validaciones de terreno;
- integración con módulos de refugios y derrumbes;
- carga de módulos por nombre y encaminamiento de eventos/teclas;
- persistencia extendida y migración desde rutas anteriores.

Esto confirma una trayectoria de ampliación. La complejidad posterior no existía todavía en 009/010, y su ausencia no debe tratarse como pérdida.

**Precaución de nomenclatura:** el archivo está bajo `proyecto_entrada_023`, la configuración general se llama Entrada 022 y el script de minería todavía contiene mensajes/guardados rotulados como Entrada 021. Esta mezcla de nombres debe quedar como un problema de trazabilidad/metadatos del archivo histórico; no autoriza renumerar el historial ni reinterpretar la versión sin cotejar su registro maestro.

## 4. Prototipo temprano de octubre

El paquete de octubre contiene 139 entradas ZIP, 104 archivos no-directorio, de los cuales 83 pertenecen a cachés `.godot/`; el conjunto de archivos del proyecto fuera de caché es pequeño (21 archivos).

Comparado con ZIP 009, se identificaron 23 rutas de archivo comunes: 18 coinciden y cinco difieren:
- `project.godot`
- `scenes/panel_planeta.gd`
- `scenes/principal.gd`
- `scenes/fondo_espacial.gd`
- `scenes/superficie_planeta.gd`

La versión de octubre es un prototipo notablemente anterior. `superficie_planeta.gd` tiene 172 líneas frente a 658 en E023 y aún no contiene la mayor parte de los sistemas de superficie posteriores. `fondo_espacial.gd` usa un enfoque de dibujo/estrellas sembradas de 91 líneas, anterior al archivo de 70 líneas que aparece idéntico en 009/010/E023. El proyecto de octubre tiene un conjunto más reducido de seis scripts GDScript y tres escenas.

La comparación es cronológica: esos sistemas se desarrollaron después. No se deben trasplantar los archivos de octubre encima de una versión posterior.

## 5. Interpretación histórica y recomendaciones

1. Mantener ZIP 009, ZIP 010 y octubre como evidencia original inmutable.
2. Mantener separados los informes de Markdown (AUD-058) y esta comparación de código (AUD-056).
3. No abrir un PR de recuperación/importación solo porque un archivo histórico tenga diferencias CRC. Primero hay que identificar qué cambio surgió en qué entrada y si existe una razón funcional para recuperarlo.
4. Tratar las reglas de soporte de 009/010 como heurísticas experimentales, no como física estructural.
5. Tratar la construcción 010 como un sistema de cinco piezas con apoyo local y persistencia aislada, no como el sistema posterior de refugios/derrumbes.
6. Revisar el desfase de nombre de `project.godot` en Entrada 010 y los rótulos mixtos del archivo `proyecto_entrada_023` como metadatos históricos, sin renumerar versiones.
7. La próxima comparación semántica debería centrarse en los archivos restantes con CRC diferente en relación con E023 o en los recursos/escenas que no quedaron incluidos en este muestreo.

## 6. Límites

- La comparación semántica detallada se limitó a seis rutas; no cubre todos los archivos de los tres ZIP.
- El inventario de archivos no demuestra que los proyectos abran o funcionen.
- No se ejecutó Godot ni se hicieron pruebas de rendimiento, guardado, migración, colisión, estructuras o dispositivos.
- No se compararon todos los diffs internos por función ni se siguió cada commit de Git entre las entradas.
- La comparación estática no es una aceptación por el PO.
- No se modificaron `main`, código actual, ZIP originales ni guardados; no se fusionó PR alguno.

**Conclusión:** la lectura de los archivos seleccionados muestra una continuidad técnica clara desde el prototipo de octubre hacia 009, 010 y la snapshot E023. Entrada 010 añade construcción modular sobre la excavación 009; E023 amplía y modulariza esos sistemas, mientras que la misión planetaria aparece más tarde. La evidencia actual no justifica importar código antiguo al juego ni marcar la auditoría histórica completa.


## 7. Aclaración de matriz: Octubre frente a 009/010 y E023

La tabla de seis archivos de §3 muestra la relación ZIP 009/ZIP 010/E023; no debe leerse como si también describiera Octubre. El inventario CRC32 de AUD-056 da esta matriz correcta:

| Ruta | ZIP 009 vs E023 | ZIP 010 vs E023 | Octubre vs E023 |
|---|---|---|---|
| `project.godot` | Diferente | Diferente | Diferente |
| `scenes/panel_planeta.gd` | Diferente | Diferente | Diferente |
| `scenes/principal.gd` | Diferente | Diferente | Diferente |
| `scenes/prueba_mineria_3d.gd` | Diferente | Diferente | No aparece entre las 21 rutas comunes del ZIP Octubre |
| `scenes/fondo_espacial.gd` | Idéntico | Idéntico | Diferente |
| `scenes/superficie_planeta.gd` | Idéntico | Idéntico | Diferente |

009 y 010 comparten entre sí el mismo CRC para `panel_planeta.gd` y `principal.gd`, aunque ambos difieren de E023. Entre 009 y 010 cambian `project.godot` y `prueba_mineria_3d.gd`. Octubre es un prototipo más temprano y sus cinco divergencias respecto de E023 incluyen `fondo_espacial.gd` y `superficie_planeta.gd`, que sí coinciden entre 009/010/E023.

Esta aclaración resuelve la aparente contradicción de la tabla anterior: las afirmaciones «fondo/superficie idénticos a E023» aplican solo a ZIP 009/010, no al prototipo de Octubre. La comparación sigue siendo por CRC32/rutas; no se ejecutaron proyectos.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.55. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
