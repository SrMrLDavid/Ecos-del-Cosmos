# Reconstrucción 40 — inventario de ZIP históricos y alcance de verificación

**Corte:** 29-dic-2026.  
**Método:** consulta del árbol Git recursivo completo de main y de la rama de archivo.  
**Resultado del árbol main:** 14.417 entradas, respuesta no truncada.  
**Resultado del árbol de archivo:** 14.606 entradas, respuesta no truncada.  
**Límite:** el árbol demuestra que los blobs ZIP existen y permite verificar ruta, tamaño y Git blob SHA. No demuestra que el ZIP abra, que contenga los archivos esperados, que importe en Godot ni que el creador lo haya probado.

## 1. ZIP localizados en main

| Artefacto | Ruta exacta | Tamaño | Git blob SHA | Función histórica conocida |
|---|---|---:|---|---|
| Entrada 009 — Estabilidad/soportes | archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_009_Estabilidad_Soportes.zip | 81.096 bytes | 4377036274e8879323428a11d8be54456b570c6a | Laboratorio 3D de estabilidad y soportes; revisar el paquete frente al estado descrito en el Registro 1.6 |
| Entrada 010 | archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_010.zip | 731.705 bytes | f65a67c9d6428c42bd882828a959a46d0b1c72e8 | Construcción modular; el Registro 1.6 dice que estaba preparada, pero sin prueba exhaustiva de su ZIP independiente |
| Entrada 023 — Parqueadero/Protocolo de Umbral | archivo/GENESIS/entregas/Ecos_del_Cosmos_Entrada_023_Parqueadero_Integrado_Protocolo_Umbral.zip | 196.664 bytes | 84c00228ed15dcee789709389fa31de225bfb346 | Misión Umbral y demostración de acceso; C.I.S.P.P.H. se mantiene independiente |
| Prototipo temprano de octubre | archivo/GENESIS/entregas/Ecos_prototipo_temprano_octubre.zip | 704.281 bytes | 4c0af0be7c3c8947202e663959ac4729a619b3c2 | Artefacto temprano; no asumir que es el HTML editable perdido ni que corresponde al mismo prototipo sin inspección |

Los tamaños son bytes reportados por el árbol GitHub y los SHA son Git blob SHA-1, no SHA-256 de los ZIP descargados.

## 2. Relación con las entradas y fuentes

- El Registro Maestro 1.6 describe Entrada 009 como experimento de estabilidad/soportes y Entrada 010 como construcción modular preparada, sin registro exhaustivo de prueba del ZIP independiente.
- El mismo registro describe Entrada 023 como recuperación de asignación de puestos en «Expedición: Protocolo de Umbral», con confirmación manual general del creador («funciona bien») y sin atribuirle capturas/consola no aportadas.
- El archivo de proyecto Entrada 023 también existe como árbol de archivos en main bajo archivo/GENESIS/proyecto_entrada_023; no se debe suponer que su contenido es idéntico al ZIP Entrada 023 hasta comparar manifests y hashes.
- La existencia de Ecos_prototipo_temprano_octubre.zip no demuestra que contenga el HTML/Canvas original descrito en los anexos. Se mantiene como artefacto separado hasta inspeccionar su manifest.

## 3. Estado de verificación

| Verificación | Estado | Qué falta |
|---|---|---|
| Existencia de cada ruta en main | **COMPLETADA** | Ninguno para la existencia de estos cuatro blobs |
| Tamaño y Git blob SHA | **COMPLETADA** | SHA-256 del archivo descargado si se obtiene el ZIP |
| Descarga binaria íntegra | **PENDIENTE** | Obtener bytes del ZIP sin transformar |
| Apertura del contenedor ZIP | **PENDIENTE** | Probar integridad CRC y estructura |
| Inventario de archivos internos | **PENDIENTE** | Extraer manifest/rutas sin modificar el original |
| Comparación con el árbol de proyecto Entrada 023 | **PENDIENTE** | Comparar archivos, rutas, tamaños y hashes |
| Importación en Godot | **NO REALIZADA EN ESTE COTEJO** | Versión/renderer/entorno y registro de errores |
| Ejecución manual y prueba del PO | **NO REALIZADA EN ESTE COTEJO** | Seguir criterios específicos por entrada |

## 4. Próximo procedimiento seguro

1. Obtener una copia binaria de cada ZIP en una carpeta de auditoría, sin sobrescribir el original ni usarla como proyecto de trabajo.
2. Calcular SHA-256 local y compararlo con cualquier hash histórico disponible. El Git blob SHA se conserva como identificador del objeto en Git, no se confunde con SHA-256.
3. Listar el contenido del ZIP y comprobar CRC/estructura.
4. Comparar Entrada 023 ZIP contra archivo/GENESIS/proyecto_entrada_023 archivo por archivo; clasificar coincidencias, archivos añadidos, eliminados y divergencias.
5. Para Entrada 009 y 010, contrastar los contenidos con los anexos y pruebas correspondientes. No dar por probada Entrada 010 por existir el ZIP.
6. Para el prototipo temprano, inspeccionar solo para determinar su naturaleza y valor histórico. El PO ya indicó que el HTML/scripts perdidos son obsoletos y no son prioridad de recuperación; no dedicar trabajo a reconstruirlos desde el texto.
7. Mantener el resultado como auditoría documental independiente. No importar ni integrar ningún archivo en el runtime actual sin decisión posterior.

## 5. Dictamen

Se corrigió la impresión de que los ZIP 009, 010 y 023 no estaban localizados: los tres están presentes en main, junto con un ZIP de prototipo temprano. El siguiente pendiente real es inspeccionar su contenido binario y compararlo con los proyectos/manifiestos y las afirmaciones históricas. Esta reconstrucción solo acredita existencia y metadatos Git; no certifica integridad ZIP, importación, funcionamiento ni aceptación.


## 6. Lectura de manifiestos ZIP (29-dic-2026)

Se recuperó el contenido base64 de los cuatro blobs mediante GitHub y se analizó su directorio central ZIP sin extraer ni alterar los originales. En los cuatro casos se encontró EOCD y se pudieron recorrer todos los registros del directorio central; esto confirma estructura legible del índice, pero no equivale a descomprimir cada entrada ni a verificar sus CRC-32.

| ZIP | Entradas ZIP | Hallazgos del manifiesto | Interpretación limitada |
|---|---:|---|---|
| 009 | 51 | Proyecto Godot con escenas principal, planeta, superficie, experimento de mundo/minería 3D; scripts y registros 005–009; JSON de perfiles planetarios, elementos y materiales; documentación de arte, ciencia y narrativa | El paquete sí contiene la base 2D y laboratorios 3D descritos. No demuestra que todas las funciones de Entrada 009 estuvieran terminadas o probadas en ese ZIP. |
| 010 | 143 | Proyecto Godot con escenas y scripts de nave, planeta, superficie y experimentos 3D; registros/instrucciones 010; datos de materiales, elementos y perfiles; documentación de referencia HTML; además incluye una cantidad importante de cachés de editor/shader dentro de .godot | El ZIP contiene artefactos de proyecto y cachés generados. El manifiesto no muestra una carpeta de módulos de Entrada 016 ni demuestra la prueba exhaustiva del paquete. Es una entrega histórica distinta del ORIGIN 010A actual. |
| 023 | 55 | Proyecto Godot con escena principal, nave, planeta, superficie, minería 3D, 9 módulos de juego, misión terminal_expediciones y escena demostrativa cispph_control_parqueaderos; 10 JSON incluyendo misión y catálogos | Los 55 nombres de archivo del ZIP coinciden exactamente con los 55 blobs bajo archivo/GENESIS/proyecto_entrada_023 en main. Esta igualdad es de rutas/nombres; no se compararon bytes de cada archivo. |
| Prototipo temprano octubre | 139 | Manifiesto de proyecto Godot con project.godot y escenas/scripts base de espacio, nave, planeta y superficie | El manifiesto no contiene entradas .html/.htm/.js; no es evidencia del prototipo HTML ejecutable. No invertir más trabajo en recuperarlo como HTML por la decisión actual del PO. |

**Observaciones transversales:**
- Ninguno de los cuatro manifiestos contiene archivos con extensión .html, .htm o .js.
- Entrada 023 y su carpeta de proyecto en main tienen igualdad exacta de nombres/rutas (55/55). Para demostrar identidad de contenido todavía haría falta comparar bytes o hashes individuales.
- Entrada 010 contiene cachés .godot; no se deben confundir con fuentes editables ni tomar como garantía de importación reproducible.
- La documentación HTML que aparece en Entrada 010 es una referencia escrita; no es un HTML ejecutable.
- No se ejecutó Godot ni se hizo prueba manual de ninguno de estos ZIP.

## 7. Próxima validación de paquetes

1. Si se dispone de una herramienta de extracción binaria, comprobar CRC-32 de todas las entradas y calcular SHA-256 de los cuatro ZIP completos.
2. Comparar los archivos de Entrada 023 contra la carpeta del proyecto, no solo los nombres, para comprobar si los 55 pares tienen bytes idénticos.
3. Leer los registros e instrucciones internos de Entrada 009/010 y compararlos con las afirmaciones exactas de los anexos 10–14.
4. No importar estos ZIP antiguos a la línea ORIGIN ni reemplazar el runtime actual. Su función inmediata es recuperar procedencia, diferencias y capacidades reutilizables.
