# INV-IVY-04 — Complementos Tables, Units y Save frente a los sistemas actuales de Ecos

> Fecha: 2026-12-30
> Fuentes upstream: `ivoyager/ivoyager_tables`, `ivoyager/ivoyager_units`, `ivoyager/ivoyager_save`.
> Archivos Ecos comparados: `scripts/nucleo/datos.gd`, `escala.gd`, `partida.gd`, `partidas.gd`.
> Alcance: lectura estática de README y scripts API principales. No se instaló ningún plugin.

## 1. Resultado general

Los complementos oficiales tienen funciones reales que pueden enriquecer Ecos, pero no deben instalarse como sustitutos de sistemas que ya están construidos:

- **Units:** candidato fuerte para estudiar/adaptar conversión de unidades compuestas y formato científico.
- **Tables:** útil si Ecos necesita grandes catálogos científicos tipados en TSV; no es un lector genérico de JSON/CSV.
- **Save:** útil para serializar árboles de nodos procedurales por propiedades explícitas; no reemplaza la persistencia completa de partida que Ecos ya posee.

Los tres plugins están bajo Apache-2.0 en sus fuentes examinadas. La atribución debe conservarse en cualquier código adaptado.

## 2. Units frente a `Escala`

### Lo que ya hace Ecos

`juego/scripts/nucleo/escala.gd` ya centraliza escalas de juego y conversiones:
- metros por unidad de juego según etapa;
- conversión metros/unidades;
- tiempos de viaje;
- formato de longitud desde micrómetros hasta años luz;
- formato de duración.

La clase declara que `Datos` y los catálogos JSON son la fuente de verdad para tamaños, velocidades y tiempos.

### Lo que aporta I, Voyager Units

- `IVUnits`: constantes SI y derivados, diccionarios de multiplicadores y conversiones no lineales.
- `IVQConvert`: `to_internal()`, `from_internal()`, validación y parser de unidades compuestas como `m^3/(kg s^2)`.
- `IVQFormat`: formato de cantidades para GUI, unidades fijas/dinámicas, prefijos SI, notación científica y cifras significativas.

### Decisión

No instalar los tres autoloads ahora. Mantener `Escala` como autoridad de las unidades de jugabilidad por etapa. Evaluar adaptación selectiva de:
1. parser de unidades compuestas de `qconvert.gd`;
2. formato de cifras significativas y prefijos de `qformat.gd`;
3. diccionario de unidades científicas, revisado para no duplicar constantes de Ecos.

Cualquier adaptación debe respetar que el juego puede cambiar la escala de mundo según etapa: no fijar metros/unidad global como si todo el juego tuviera una única escala.

## 3. Tables frente a `Datos`

### Lo que ya hace Ecos

`juego/scripts/nucleo/datos.gd`:
- carga catálogos JSON de `res://datos/`;
- mantiene esquemas por catálogo con campos y tipos esperados;
- cachea resultados;
- permite leer secciones y entradas;
- valida tipos, semillas, rangos y recursos de perfiles planetarios.

Esto es coherente con el objetivo de mantener datos de diseño fuera del código y hacerlos editables sin tocar scripts.

### Lo que aporta I, Voyager Tables

- importa TSV con directivas propias, no cualquier archivo tabular;
- convierte columnas a arrays/diccionarios tipados;
- aplica valores por defecto, prefijos, enumeraciones y unidades;
- permite tablas que modifican otras tablas;
- crea datos de consulta/wiki y soporte de modding;
- expone el autoload `IVTableData`.

El README declara que el plugin fue creado para Planetarium y que funciona mejor junto con Units. También anuncia un rediseño v0.3 con cambios incompatibles (columnas como packed arrays y retirada de protección de solo lectura).

### Decisión

- No migrar los catálogos JSON actuales a TSV sin una necesidad demostrada.
- Considerar Tables para conjuntos astronómicos grandes o de consulta intensiva (catálogos de estrellas, cuerpos, órbitas, espectros) si los datos actuales lo requieren.
- Comparar primero formato, consumo de memoria, tiempo de importación y facilidad de modding.
- No mezclar el plugin Table Importer antiguo con Tables actual sin justificarlo.

## 4. Save frente a `Partida` y `Partidas`

### Lo que ya hace Ecos

`Partida` representa el estado de una partida y controla semilla, etapa, progresión, ADN, posición y tiempo jugado.

`Partidas` gestiona tres ranuras JSON y ya implementa:
- checksum SHA-256 para detectar corrupción accidental;
- escritura temporal y relectura/verificación;
- rotación de copia de seguridad;
- preservación de archivos dañados o de formato futuro;
- migración segura del formato legado;
- protección de ranuras durante pruebas.

Esto es más específico para la seguridad del progreso de jugador que un serializador genérico de árbol.

### Lo que aporta I, Voyager Save

- `IVSave`: interfaz de guardado/carga, quicksave, autosave y diálogos.
- `IVTreeSaver`: serializa solo propiedades declaradas por clases, distingue nodos de propiedades-only y nodos/objetos procedurales que se destruyen y reconstruyen.
- Requiere reglas de persistencia por clase (`PERSIST_MODE`, `PERSIST_PROPERTIES`, etc.) y referencias coherentes.

### Riesgos de usarlo como reemplazo

- El plugin puede destruir/recrear nodos procedurales; hay que reconstruir correctamente referencias externas.
- Tiene restricciones de rutas de nodos, ancestros, arrays/diccionarios y constructores.
- No se debe asumir que preserva de forma automática todas las reglas de progresión, migración, ranuras y protección de datos de Ecos.

### Decisión

No sustituir `Partida/Partidas`. Estudiar `IVTreeSaver` como herramienta complementaria solo si una fase futura requiere guardar/reconstruir árboles grandes de criaturas, órganos, estructuras o ecosistemas generados. Mantener el JSON de partida como capa de autoridad y persistencia de jugador.

## 5. Matriz de integración recomendada

| Componente upstream | Utilidad para Ecos | Decisión actual |
|---|---|---|
| IVUnits | Constantes SI y unidades científicas | Estudiar/adaptar subconjunto |
| IVQConvert | Parser y conversión de unidades compuestas | Candidato de adaptación |
| IVQFormat | Cifras significativas y formato de magnitudes | Candidato de adaptación |
| IVTableData | Catálogos científicos TSV grandes | Solo si los JSON actuales no escalan |
| IVTableModding | Modding de tablas por usuarios | Futuro; requiere diseño de seguridad y export |
| IVTreeSaver | Persistencia de árboles procedurales | Complemento experimental; no reemplaza guardado de partida |
| IVSave | Diálogos/autosave/quickload | No duplicar interfaz ni ranuras existentes |

## 6. Próximas pruebas

1. Extraer un subconjunto pequeño de conversión/formato de Units en un laboratorio y probarlo contra los valores actuales de `Escala`.
2. Comparar resultados numéricos para µm, mm, m, km, UA, años luz, gravedad, velocidad y unidades compuestas.
3. Medir tamaño y rendimiento de un catálogo TSV representativo frente al JSON actual.
4. Diseñar una escena procedural de prueba para IVTreeSaver y probar referencias, reconstrucción, corrupción y versiones.
5. No activar plugins en `project.godot` hasta que estas pruebas estén aisladas y aprobadas.

## 7. Estado

- Código API principal leído: sí.
- Equivalentes actuales de Ecos identificados: sí.
- Plugins instalados/activados: no.
- Adaptaciones de código: no.
- Pruebas comparativas: pendientes.
