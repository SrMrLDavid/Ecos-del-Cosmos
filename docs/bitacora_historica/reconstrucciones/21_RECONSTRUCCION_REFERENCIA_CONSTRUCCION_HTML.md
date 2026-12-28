# Reconstrucción histórica 21 — Referencia de construcción del prototipo HTML

**Estado:** reconstrucción derivada del texto íntegro del Anexo 09; es una especificación descriptiva preservada, no el prototipo HTML ejecutable.  
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.  
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.  
**Localización:** líneas 3031–3052.  
**Nombre original citado:** `Ecos_del_Cosmos_Referencia_Construccion_HTML.md`.  
**SHA-256 atribuido por el anexo al archivo independiente:** `643c41d1a5484cf0cd8461567e6d622289cb52ca18801461dedbd7e444e20a9b`. Se conserva como metadato histórico; no se ha verificado contra una copia independiente.

## 1. Transcripción íntegra del Anexo 09

# Referencia: construcción del prototipo HTML compartido

El `index.html` proporcionado contiene un modo de construcción 2D con selección rápida de piezas, coste en recursos, validación del terreno, colocación con clic izquierdo, retirada con clic derecho y devolución parcial de los materiales. El HTML representa el mundo sobre un lienzo 2D; no es una escena importable directamente en Godot.

En Entrada 010 trasladamos esos principios a una primera prueba 3D:

- Selección rápida del tipo de pieza mediante teclas 1–5, y modo de construcción con B.
- Costes provisionales desde el inventario geológico.
- Rechazo de ubicaciones que no tengan el soporte básico correspondiente.
- Colocación de piezas como nodos con malla y colisión 3D.
- Desmontaje y devolución parcial del material.
- Guardado de construcciones por planeta.

No se trasladaron de forma automática los sistemas de evolución, fauna, frecuencia musical o la simulación completa del HTML. Son módulos diferentes, conviene analizarlos e integrarlos cuando tengamos una arquitectura Godot probada para cada uno.

---

## 2. Mecánicas documentadas

| Capacidad | Comportamiento descrito |
|---|---|
| Selección de piezas | Acceso rápido a piezas de construcción |
| Coste | Cada pieza consume recursos |
| Validación del terreno | El lugar se comprueba antes de colocar |
| Colocación | Clic izquierdo |
| Retirada | Clic derecho |
| Devolución | Se recupera una parte de los materiales |
| Vista del mundo HTML | Lienzo 2D |
| Prueba posterior en Godot | Colocación de piezas como nodos 3D con malla y colisión |
| Soporte | Se rechazan ubicaciones sin soporte básico |
| Persistencia | Construcciones guardadas por planeta |

El anexo menciona controles históricos concretos: teclas 1–5 para elegir pieza y B para entrar en modo construcción en la prueba de Entrada 010.

## 3. Frontera entre el prototipo HTML y Godot

La fuente establece explícitamente que el HTML no es una escena que pueda importarse directamente a Godot. Lo que se trasladó fueron principios de interacción y reglas de construcción, adaptados a una prueba 3D.

Tampoco se trasladaron automáticamente todos los sistemas del HTML. Evolución, fauna, frecuencia musical y simulación completa quedan como módulos separados que deben estudiarse e integrarse cuando exista una arquitectura Godot probada para cada uno.

Por tanto, no se debe asumir que la prueba 3D implementó todo el prototipo HTML, ni que el HTML original esté actualmente recuperado solo porque se conserve esta descripción.

## 4. Reconciliación con la arquitectura actual

Esta reconstrucción es un registro de una transferencia histórica, no una orden de volver a crear el sistema desde cero. Antes de hacer cambios hay que cotejar:

1. El sistema de construcción que existe hoy en main.
2. Los recursos, piezas, validaciones, colisiones y persistencia ya implementados.
3. El inventario geológico y los catálogos actuales.
4. Los contratos de construcción modular, soporte y materiales.
5. Los prototipos y auditorías de integración preservados en PR #63/#68.
6. Las pruebas que demuestren que la colocación, retirada, devolución y guardado funcionan en runtime.

El objetivo es preservar y mejorar capacidades útiles, no reemplazar sistemas funcionales por una reconstrucción paralela.

## 5. Huecos de evidencia

El Anexo 09 no contiene el código HTML ni una captura del prototipo. Solo describe su comportamiento. Para recuperar el prototipo ejecutable se necesita localizar el archivo `index.html`, el ZIP que lo contenía o el repositorio/adjunto original.

Mientras eso no ocurra:

- no reconstruir un `index.html` nuevo y etiquetarlo como el original;
- no afirmar que se inspeccionó el código fuente del prototipo;
- no atribuir al HTML sistemas que el anexo solo menciona como módulos no trasladados;
- mantener como recuperada únicamente la descripción textual y como pendiente la recuperación del artefacto ejecutable.

## 6. Procedencia

La transcripción procede de las líneas 3031–3052 del Registro Maestro v1.6, blob SHA `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`. El nombre y hash del archivo independiente se copian del propio anexo y no prueban que el original separado esté disponible. Las secciones 2–5 organizan el contenido y explicitan sus límites.

**Estado de recuperación:** descripción íntegra preservada en el contenedor y reproducida aquí; el HTML ejecutable y el archivo Markdown independiente no están verificados. **Estado funcional:** la referencia describe una prueba histórica; no certifica el estado actual del sistema de construcción.
