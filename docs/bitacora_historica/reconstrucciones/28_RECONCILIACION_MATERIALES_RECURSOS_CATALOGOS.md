# Reconciliación documental 28 — materiales, recursos y catálogos

**Estado:** cotejo de fuentes y sistemas existentes completado; recuperación de los datos originales y validación de integración pendientes.  
**Rama:** `archivo/bitacora-maestra-2026-12-28`.  
**Alcance:** documentos históricos GENESIS/EON, Anexo 05/06, main actual y preparación de integración PR #68.  
**No modifica:** `main`, runtime, escenas, materiales ni guardados.

## 1. Hallazgo principal: existen tres familias distintas que no deben confundirse

| Familia | Qué representa | Fuente/sistema comprobado | Estado |
|---|---|---|---|
| **Materiales geoquímicos/geológicos** | Elementos, sustancias/mezclas, minerales, depósitos, abundancia, composición, profundidad, propiedades y usos | Anexo 06; catálogo histórico GENESIS citado como 17 entradas | El modelo conceptual está recuperado; el contenido completo del catálogo histórico no está recuperado como archivo independiente |
| **Materiales gráficos de arquitectura** | Mapas PBR para superficies construidas: albedo, normal y ARM/ORM | `BibliotecaMaterialesArquitectura`, cinco conjuntos Poly Haven CC0 | Biblioteca real en main; calidad baja/media/alta; destinada a arquitectura, no a geología universal |
| **Materialidad visual artesanal/biológica** | Papel, cartón, madera de UI; apariencia de membrana, tejido, gelatina y apéndices | `TemaArtesanal`, materiales de `Criatura`, preparación Lote 003 de PR #68 | UI procedural y materiales actuales de criatura existen; perfiles biológicos nuevos están preparados fuera del runtime |

**Regla:** una textura PBR no sustituye un material geológico; un alias local no crea una nueva sustancia; y un perfil visual de membrana no constituye un modelo metabólico o bioquímico.

## 2. Fuentes históricas recuperadas

### 2.1 Inventario GENESIS/EON y mapa de portado

El [inventario histórico de recursos](../fuentes_pr63_complementarias/INVENTARIO_RECURSOS_SNAPSHOT.md) y el [mapa de portado GENESIS 023](../../MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md) identifican estos contenidos de datos antiguos:

| Archivo histórico citado | Cantidad/contenido que sí está documentado | Límite de recuperación |
|---|---|---|
| `data/catalogo_materiales.json` | 17 entradas de materiales | No se recuperó el JSON completo ni sus 17 registros/propiedades en esta auditoría |
| `data/elementos_base.json` | 21 elementos | No se recuperó el JSON completo ni sus filas |
| `data/perfiles_planetarios.json` | Cinco mundos: Oryos, Iriion, Velos, Zarion y Oryeth; semilla y parámetros planetarios | La documentación describe campos y mundos, pero no sustituye el archivo original |
| `data/suelos.json` | 16 tipos de suelo y 13 relaciones con bloques del prototipo | No se debe portar literalmente el mapa voxel |
| `data/vegetacion.json` | Seis nodos documentados; objetivo histórico de 42 nodos por mundo; herramienta, cantidad y rebrote | Seis nodos no equivalen a 42 definiciones recuperadas |
| `data/recetas.json` | Nueve recetas y 19 nombres de objetos | No demuestra que esas recetas sigan balanceadas |
| `data/tecnologia.json` | Once tecnologías | Datos históricos, no progresión actual aprobada |

La tabla documenta la cantidad y el propósito que las fuentes describen. No inventa nombres de minerales, fórmulas, propiedades, abundancias ni rangos que no estén preservados.

### 2.2 Anexo 05 — dirección artística y reglas materiales

La [Reconstrucción 17](17_RECONSTRUCCION_DIRECCION_ARTISTICA_Y_REGLAS_MATERIALES.md) conserva el Anexo 05 completo. Reglas relevantes:
- Elementos reales conservan identidad y propiedades científicas si las leyes físicas son las mismas.
- Presencia, abundancia, isótopos, impurezas, mezclas, presión, temperatura y atmósfera pueden variar entre planetas.
- Los materiales ficticios deben identificarse como tales y tener propiedades internas, límites y usos coherentes.
- El rendimiento es una regla artística; la complejidad no puede depender de sombras caras, transparencia excesiva o simulación global constante.

### 2.3 Anexo 06 — ciencia, elementos y recursos planetarios

La [Reconstrucción 18](18_RECONSTRUCCION_CIENCIA_ELEMENTOS_Y_RECURSOS_PLANETARIOS.md) conserva el texto íntegro. El modelo exige cuatro entidades:
1. **Elemento:** identidad química universal, símbolo y número atómico.
2. **Material:** sustancia/mezcla, composición, estructura, estado y propiedades.
3. **Veta o depósito:** localización, profundidad, abundancia, aspecto y riesgos por planeta.
4. **Nombre local:** alias cultural que no cambia la identidad científica del material.

Cada material puede requerir ID estable, fórmula/composición, confianza del análisis, densidad, dureza, conductividad, respuesta magnética, propiedades térmicas, color explicado por estructura/impurezas/oxidación/iluminación, origen geológico, abundancia, usos, tecnología, riesgos y etiqueta real/ficticio.

El perfil planetario debe ser reproducible por semilla y versión de reglas. Los cambios del jugador (excavación, agotamiento, descubrimiento) se guardan aparte de la generación base. La taxonomía biológica se conecta con la geoquímica mediante tolerancias/dependencias, pero no se mezcla en una sola tabla.

## 3. Sistemas reales de main examinados

### 3.1 Biblioteca PBR de arquitectura

Fuente: `juego/scripts/materiales/biblioteca_materiales_arquitectura.gd`, blob SHA `be14adbbc7ee1f15ad4956441feb03c050b9741a`.

La biblioteca contiene cinco IDs:
- `brick_wall_005` — mampostería artesanal.
- `concrete_wall_008` — hormigón envejecido.
- `plastered_wall_02` — revoque cálido.
- `damaged_plaster` — revoque erosionado.
- `asphalt_03` — pavimento mineral.

Carga bajo demanda desde `res://recursos_materiales/arquitectura/`; calidad 0 = albedo, 1 = albedo + normal, 2 = albedo + normal + ORM. Los cinco conjuntos Poly Haven CC0 se documentan como quince mapas. La biblioteca indica expresamente que no se usan como textura universal del terreno.

**Dictamen:** es una biblioteca real y útil para arquitectura, refugios, caminos y edificios. No contiene un catálogo de elementos/minerales planetarios ni reemplaza el catálogo GENESIS de 17 materiales.

### 3.2 Tema artesanal de interfaz

Fuente: `juego/scripts/ui/tema_artesanal.gd`, blob SHA `758ac5996de48159075b175fcbb9b41683fc48ca`.

Genera texturas RGBA8 deterministas, pequeñas y cacheadas para papel, papel claro, cartón y madera; también define estilos de paneles, botones y foco. Es una solución procedural de presentación/UI, no una biblioteca geoquímica ni un catálogo de tejidos biológicos.

### 3.3 Materiales actuales de criatura

Fuente: `juego/scripts/etapas/celula/criatura.gd`, blob SHA `dada62086d6ee30b56e4f01abc29050c7112a77f`.

La criatura crea en código materiales `StandardMaterial3D` para cuerpo y apéndices, con transparencia, rugosidad, rim y emisión; asigna colores según el genoma. Esto constituye materialidad visual actual, pero no hay evidencia aquí de un catálogo semántico de membrana/tejido/mineral que controle esos materiales por datos.

**Dictamen:** conservar y ampliar la implementación de criatura por adaptador probado; no reemplazarla de golpe ni duplicar otro gestor.

## 4. Lote 003 de preparación de integración (PR #68)

Fuentes de PR #68, rama `preparacion/integracion-capacidades-v1`:
- `preparacion_integracion/contratos/perfil_material_organico.gd`, blob SHA `e5d3259fc64f215fa015c5625e095d8ba57fefe4`.
- `preparacion_integracion/contratos/adaptador_material_organico.gd`, blob SHA `c5226f469f618630bfee97b5fd1e467a1526d3d0`.
- `preparacion_integracion/datos/perfiles_materiales.json`, blob SHA `e9fe432d6e2ac8bbd2f988ec458ff66c7188d512`.
- `preparacion_integracion/datos/pruebas_perfiles_materiales.json`, blob SHA `9f63928843b0a3448fe29a2eb28cccbc82de78f8`.
- `preparacion_integracion/INFORME_LOTE_003.md`, blob SHA `eb27ba4f18633294fd0e27cf1a78b70b09438b06`.

Los tres perfiles JSON son:
- `membrana_translucida`: tipo membrana, rugosidad 0,28, translucidez 0,72, variación de color 0,12, relieve 0,08, emisión 0,04, doble cara.
- `tejido_vivo`: tipo tejido, rugosidad 0,62, translucidez 0,18, variación de color 0,16, relieve 0,22, emisión 0,02, una cara.
- `mineral_poroso`: tipo mineral, rugosidad 0,88, translucidez 0, variación de color 0,10, relieve 0,38, emisión 0, una cara.

El adaptador modifica un `BaseMaterial3D` existente: albedo/alpha, rugosidad, transparencia, culling, emisión y mapa normal opcional. Expone `variacion_color` para que un futuro generador de malla/textura pueda usarla. Si falta mapa normal, informa que el relieve solicitado sigue pendiente; no inventa una textura.

**Estado real del lote:** los JSON y sus referencias/casos declarativos fueron parseados/comprobados según los informes de preparación. El propio README/Informe dice que GDScript no se ha parseado/ejecutado con Godot 4.7.2, no se ha conectado a escenas/autoloads/guardados y el directorio permanece fuera de `juego/`. Los casos de aceptación son datos declarativos, no pruebas ejecutadas.

**Dictamen:** conservar como candidato de integración, no tratarlo como función activa. No fusionar PR #68 por inferencia ni sustituir `Criatura`, `TemaArtesanal` o `BibliotecaMaterialesArquitectura`.

## 5. Huecos y discrepancias

1. **Contenido del catálogo histórico perdido o no localizado:** se conserva la referencia a 17 materiales, pero no se han recuperado las 17 filas originales. Las rutas tentativas `archivo/GENESIS/data/catalogo_materiales.json`, `archivo/GENESIS/data/elementos_base.json` y `archivo/GENESIS/data/perfiles_planetarios.json` no se resolvieron en main. Esto no demuestra ausencia en todos los ZIP, ramas, repositorios o copias locales.
2. **No se puede reconstruir lo que no aparece:** no inventar nombres, fórmulas, propiedades, abundancias, usos o hashes de las 17 entradas.
3. **PBR no es geoquímica:** los cinco sets CC0 son materiales de construcción, no 17 materiales naturales.
4. **UI no es biología:** papel/cartón/madera artesanal no son perfiles de membrana/tejido.
5. **Perfiles semánticos no son shaders ni simulación:** el Lote 003 configura propiedades visuales de un material; no simula membrana, metabolismo, permeabilidad, daño ni crecimiento.
6. **La variación cromática aún no se aplica:** el adaptador la devuelve como dato para un futuro generador de vértices/textura.
7. **Transparencia y doble cara cuestan rendimiento:** requieren pruebas de orden de renderizado, overdraw y Compatibility, especialmente en GPU antigua/móvil.
8. **No se ha cotejado aún el catálogo geológico contra todos los JSON actuales de `juego/datos/`:** `Datos.ESQUEMAS` confirma ocho catálogos con esquema; además se identificaron `microbios.json` y `sonidos.json` como JSON auxiliares consumidos pero no registrados en ese esquema. No se ha recuperado un listado exhaustivo de todos los JSON ni sus contratos completos. No declarar que el catálogo está ausente de todo main por no encontrar las rutas históricas.

## 6. Ruta segura de reconciliación

1. Localizar el archivo original de 17 materiales en ramas, ZIP, repositorio de referencias de Ecos y adjuntos; si solo aparece una descripción, mantenerlo como hueco y no reconstruir filas ficticias.
2. Recuperar también los 21 elementos, cinco perfiles planetarios, 16 suelos y seis nodos de vegetación; cotejar hashes y versiones cuando haya archivos originales reales.
3. Inventariar todos los JSON actuales de `juego/datos/` (ocho con esquema y al menos dos auxiliares identificados) y sus consumidores; determinar si existe un catálogo geoquímico, uno de construcción o solo perfiles parciales.
4. Crear una matriz de mapeo elemento→material→depósito→alias con procedencia, unidad, rango, confianza y real/ficticio. No introducir propiedades sin fuente.
5. Separar biblioteca de recursos PBR de la capa de datos geoquímicos. La primera puede servir de apariencia de superficie/arquitectura; la segunda define qué es el recurso.
6. Validar Lote 003 con Godot 4.7.2 Compatibility, luego probarlo sobre el material actual de `Criatura` en una escena de prueba; medir memoria, transparencia y rendimiento antes de proponer integración.
7. Revisar visualmente la materialidad artesanal posterior para evitar paneles planos; la textura por sí sola no resuelve volumen, bordes, luz, respuesta física ni silueta.
8. Actualizar Colmena, matriz de integración y Trello con evidencia exacta por lote. No activar preparación de PR #68 sin pruebas y revisión del PO.

## 7. Procedencia

- Registro Maestro v1.6, Anexos 05/06, líneas 2839–2932; blob del contenedor `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
- Snapshot PR #63 `INVENTARIO_RECURSOS_SNAPSHOT.md` y `DISENO_PROTOCELULA_SNAPSHOT.md`.
- `docs/MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md` y `docs/PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md` de main.
- `docs/auditorias/AUDITORIA_RECURSOS_PESADOS_Y_REFERENCIAS_2026-12-27.md`, corte de código `cbc4f0405c7f0255e75929fb633da8f2f1c0f696`.
- Main: `BibliotecaMaterialesArquitectura`, `TemaArtesanal`, `Criatura`; PR #68: Lote 003.

**No se modificaron materiales, escenas, datos ni runtime. C.I.S.P.P.H. no forma parte de este cotejo.**


## Actualización de recuperación — 28-dic-2026 (reconstrucción 36)

La búsqueda recursiva del árbol de `main` corrigió las rutas tentativas utilizadas en la primera auditoría. Los catálogos originales sí están presentes en `archivo/GENESIS/proyecto_entrada_023/data/`:

- `catalogo_materiales.json`: 17 entradas, blob SHA `aabd6091f3f94770c370bffbe4c273a78f2d904e`.
- `elementos_base.json`: 21 elementos, blob SHA `39b966b3a88d409a1a131edfd242622b0f54ccc4`.
- También se localizaron perfiles planetarios (5), suelos (16 tipos/13 bloques), vegetación (6 nodos), recetas (9), tecnología (11), ecos (8), audio/notas (6 escalas/5 perfiles) y refugios (4). Las rutas exactas y hashes están en [Reconstrucción 36](36_RECUPERACION_CATALOGOS_GENESIS_17_MATERIALES_21_ELEMENTOS.md).

**Corrección de estado:** ya no es correcto decir que los datos originales de 17 materiales y 21 elementos no se han recuperado. Están recuperados como archivos originales; lo que sigue pendiente es su evaluación científica, cotejo con `juego/datos/`, decisión de portado y pruebas. No se modificó ningún JSON ni runtime.


## Actualización complementaria — conexión al runtime (reconstrucción 37)

La reconstrucción 37 amplía el cotejo con el inventario de los diez JSON presentes en `juego/datos/`. Confirma que `perfiles_planetarios_genesis.json` conserva semánticamente los cinco perfiles del archivo histórico, con una conversión de arreglo a diccionario por ID y una capa visual separada. `Datos.ESQUEMAS` declara ocho catálogos; `microbios.json` y `sonidos.json` tienen vías de uso específicas que no deben confundirse con cobertura del validador genérico.

Los JSON geoquímicos originales de 17 materiales y 21 elementos están recuperados en `archivo/GENESIS/proyecto_entrada_023/data/`, pero no figuran en los diez JSON de `juego/datos/`. No se ha demostrado su carga por otro sistema. El siguiente trabajo es rastrear consumidores y referencias, comparar IDs y decidir el portado; no copiar catálogos al runtime por duplicado.


## Actualización — referencias cruzadas de planetas y materiales

El cotejo automático de los cinco perfiles planetarios históricos contra el catálogo de 17 materiales confirma 20 referencias (cuatro por planeta), nueve IDs únicos y cero IDs huérfanos. Los IDs `resonita` y `criomita` están marcados como ficticios en el catálogo; no se deben tratar como sustancias reales. El resultado verifica integridad de referencias, no la plausibilidad científica de los parámetros.
