# Reconstrucción histórica 18 — Diseño de ciencia, elementos y recursos planetarios

**Estado:** reconstrucción temática derivada del texto íntegro del Anexo 06; no es el archivo Markdown original recuperado como artefacto independiente.  
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.  
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.  
**Localización:** líneas 2875–2932.  
**Nombre original citado:** `Ecos_del_Cosmos_Diseno_Ciencia_Recursos.md`.  
**SHA-256 atribuido por el anexo al archivo independiente:** `ad9d27a36d79de4c0f2d0d06ef0b80cbc0df5ebf289820516544d760465c4ab4`. Se conserva como metadato histórico; no se ha verificado contra una copia independiente.

## 1. Transcripción íntegra del Anexo 06

# Diseño técnico — ciencia, elementos y recursos planetarios

## Principio de diseño

La ciencia de base debe ser consistente; la variación planetaria puede ser enorme. Por eso no se asigna una tabla periódica real distinta a cada mundo. Se separan cuatro conceptos:

1. **Elemento:** identidad química universal, símbolo y número atómico.
2. **Material:** sustancia o mezcla con composición, estructura, estado, propiedades y posibles procesos de obtención.
3. **Veta o depósito local:** dónde aparece un material en un planeta, a qué profundidad, con qué abundancia, aspecto y riesgos.
4. **Nombre local:** nombre que una cultura, civilización o registro antiguo usa para referirse al material. Puede cambiar sin cambiar la identidad científica subyacente.

## Datos de un material

Cada material debería poder describirse, gradualmente, mediante:

- ID interno estable e independiente del nombre mostrado.
- Nombre científico y uno o varios nombres locales.
- Composición elemental, fórmula cuando exista y nivel de confianza del análisis.
- Estado, densidad, dureza, conductividad, respuesta magnética, propiedades térmicas y punto de fusión, cuando sean relevantes.
- Color base y variaciones visuales explicadas por estructura, impurezas, oxidación, cristales o iluminación.
- Método de aparición: magmático, sedimentario, hidrotermal, atmosférico, biológico u otro.
- Profundidad y abundancia de cada depósito por perfil planetario.
- Usos dentro del juego, nivel tecnológico necesario, riesgos y productos de procesamiento.
- Indicador `real` o `ficticio`. Para materiales ficticios se deben especificar sus reglas internas y límites, no presentarlos como sustancias reales.

## Ejemplo

La hematita (Fe2O3) y la magnetita (Fe3O4) contienen hierro pero son minerales distintos, con estructuras y aspectos diferentes. Un planeta podría tener abundantes vetas de hematita cuyo nombre local sea «Ferrita solar»; el registro científico puede mostrar ambos datos: alias local y material identificado. Esto permite que los mundos se sientan distintos sin afirmar que el hierro cambia de identidad química.

Los archivos de esta prueba solo contienen una pequeña muestra para validar la arquitectura, no todos los elementos ni todos los materiales previstos para el juego.

## Catálogo de planeta

Un perfil planetario debe ser una colección de parámetros y probabilidades, no una escena editada a mano. Entre otros: semilla, gravedad, temperatura, presión y composición atmosférica, humedad, nivel del mar, relieve, rangos de biomas, abundancias relativas de elementos, recursos posibles, profundidad de depósitos, peligros y especies compatibles.

La misma semilla más la misma versión de las reglas debe reproducir los mismos datos de generación. Las modificaciones del jugador —vetas agotadas, terreno excavado, descubrimientos— se guardan aparte como cambios del mundo.

## Tabla de abundancias, no tabla periódica propia

Cada planeta tiene su propio perfil geológico y geoquímico: qué elementos o compuestos son comunes, raros o ausentes, y dónde pueden encontrarse. Planetas con orígenes y condiciones parecidas pueden compartir familias de recursos, pero no es necesario que tengan ecosistemas o taxonomías idénticas.

Para representar organismos se usan otros catálogos: especies, rasgos, adaptaciones, relaciones ecológicas y tolerancias ambientales. La taxonomía biológica y la química planetaria se conectan, pero no se deben mezclar en una sola tabla.

## Hoja de ruta de datos

1. Validar el terreno y la carga de perfiles en la Entrada 006.
2. Completar perfiles geológicos y abundancias planetarias.
3. Introducir análisis científicos que revelen progresivamente propiedades desconocidas.
4. Añadir procesamiento y usos de materiales, con costes y tecnología requerida.
5. Añadir materiales ficticios cuando la base real esté clara, cada uno con reglas, usos y límites consistentes.

---

## 2. Modelo conceptual recuperado

El anexo propone una separación de entidades de datos que evita errores de diseño:

| Entidad | Identidad | Variación planetaria |
|---|---|---|
| Elemento | Símbolo/número atómico y química | Presencia y abundancia |
| Material | Composición, estructura y propiedades | Puede formarse o aparecer en condiciones diferentes |
| Depósito | Instancia geológica localizada | Profundidad, cantidad, distribución, riesgos y estado de agotamiento |
| Nombre local | Alias cultural o histórico | Puede variar sin alterar la identidad del material |

La separación también implica que **la taxonomía biológica no debe mezclarse con el catálogo geoquímico**. Los organismos se describen con especies, rasgos, adaptaciones, relaciones ecológicas y tolerancias; se conectan con el ambiente químico mediante condiciones y dependencias explícitas.

## 3. Reglas de integridad que se deben preservar

- No crear una tabla periódica diferente para cada planeta.
- No alterar la identidad de un elemento real por cambiar su nombre, color o apariencia.
- No presentar materiales ficticios como sustancias reales.
- No generar materiales ficticios sin propiedades internas, límites y usos definidos.
- No confundir un alias cultural con la identidad científica del material.
- No tratar el perfil planetario como una escena fija: es un conjunto de parámetros y probabilidades reproducibles.
- La semilla por sí sola no basta: la misma semilla y la misma versión de reglas deben producir la misma generación.
- Las modificaciones del jugador se guardan como cambios persistentes separados de los parámetros base de generación.
- No afirmar que los archivos de prueba contenían todos los elementos o materiales previstos: el anexo aclara que eran una muestra pequeña.

## 4. Relaciones con otros documentos

- [Reconstrucción 17 — Dirección artística y reglas de materiales](17_RECONSTRUCCION_DIRECCION_ARTISTICA_Y_REGLAS_MATERIALES.md): define la base científica común, la variación de condiciones planetarias y los límites de materiales ficticios.
- [Inventario de los 14 anexos](08_INVENTARIO_14_ANEXOS_DEL_REGISTRO_MAESTRO.md): conserva la correspondencia de fuentes y rangos.
- [Reconstrucción 13 — Sistemas, dependencias y trazabilidad](13_MATRIZ_SISTEMAS_DEPENDENCIAS_Y_TRAZABILIDAD.md): conecta geología, materiales, generación planetaria, inventario, industria, ciencia y ecosistemas.
- [Reconstrucción 14 — Evidencias, pruebas y aceptación](14_MATRIZ_EVIDENCIAS_PRUEBAS_Y_ACEPTACION.md): distingue el diseño de datos de las pruebas que realmente demuestren su funcionamiento.
- La documentación y los catálogos actuales de main deben cotejarse antes de crear otro catálogo paralelo; esta reconstrucción no ordena duplicar datos que ya existan.

## 5. Reconciliación técnica y pendientes

La estructura del anexo es compatible con un sistema de datos modular, pero todavía no es una especificación completa de implementación. Para convertirla en contrato técnico hacen falta, como mínimo:

1. Esquema de datos y tipos para elementos, materiales, depósitos, alias y perfiles planetarios.
2. Unidades y convenciones para densidad, dureza, conductividad, presión, temperatura, abundancia y profundidad.
3. Política para incertidumbre científica: dato desconocido, inferido, medido o confirmado.
4. Versión de reglas de generación y estrategia de migración cuando cambien algoritmos.
5. Persistencia de agotamiento, excavación, alteraciones y descubrimientos.
6. Límites de memoria y carga por chunks para catálogos y depósitos.
7. Pruebas deterministas de semilla, perfiles, depósitos y cambios guardados.

El anexo no define esos contratos en detalle; esta lista es un conjunto de pendientes editoriales derivados, no contenido literal de la fuente.

## 6. Límites de interpretación

- No significa que el juego ya implemente esta arquitectura.
- No significa que la generación geológica, la minería o el análisis científico estén terminados.
- La ruta de datos menciona Entrada 006 como hito histórico; no se debe asumir que ese estado describe el runtime actual.
- No se debe rellenar el catálogo con cifras o propiedades inventadas.
- La ciencia real debe verificarse con fuentes primarias adecuadas antes de convertir propiedades en reglas de juego.
- Los materiales ficticios deben etiquetarse y diferenciarse de los reales en la interfaz y en el cuaderno científico.

## 7. Procedencia

La transcripción procede de las líneas 2875–2932 del Registro Maestro v1.6, blob SHA `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`. El nombre y hash del archivo independiente se copian del propio anexo y no prueban que el archivo original separado esté disponible. La sección 2–6 organiza y analiza el contenido sin sustituir la transcripción.

**Estado de recuperación:** texto íntegro preservado en el contenedor y reproducido aquí; archivo independiente original no verificado. **Estado funcional:** diseño histórico; no implica implementación, ejecución ni aceptación del PO.
