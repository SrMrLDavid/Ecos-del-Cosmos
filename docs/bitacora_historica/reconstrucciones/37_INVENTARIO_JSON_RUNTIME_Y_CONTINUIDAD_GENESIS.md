# Reconciliación 37 — inventario de JSON runtime y continuidad de perfiles GENESIS

**Estado:** inventario estático de `juego/datos/` y lectura de los puntos centrales de carga; cotejo semántico de perfiles planetarios completado. La auditoría exhaustiva de todos los consumidores y las pruebas de ejecución quedan pendientes.  
**Corte:** 28-dic-2026.  
**No modifica:** main, JSON runtime, scripts, escenas ni guardados.

## 1. Inventario exacto de `juego/datos/`

El árbol recursivo de `main` devuelve exactamente diez JSON en esta carpeta:

| Archivo | Blob SHA | Contenido/estructura observado |
|---|---|---|
| `calidad.json` | `fdacbe1fb81647c5b675d620dc31ae8cc8852be7` | perfiles (3), vigilante (6), toque (2) |
| `controles.json` | `3373b682afe125e1617a60790dac9a0b4eab3788` | acciones (14) |
| `escalas.json` | `6cbec4e8b79bf8ee5eb4b3142eeb648548db60ae` | niveles (6) |
| `habitats.json` | `a9c32fedc207be08015fc43e63fece99d3ce2f3e` | hábitats (5) |
| `locomocion.json` | `db49fab81a5ee9128b7e193308d99cbf696abbbd` | perfiles locomotores (4) |
| `microbios.json` | `b04658d092994c6bb14b11972ada9f932c7c4371` | parámetros del microbio sensorial; estructura propia |
| `partes.json` | `beaa9b7c999462dda8f962977053c1d224f6f81e` | partes (6) |
| `perfiles_hdri.json` | `31117aed908e8b403d44f4ca8870dfe24ab1f655` | perfiles HDRI (7) |
| `perfiles_planetarios_genesis.json` | `ecdfe887c7c62f79f938b18855d8b598f48960c9` | planetas (5) |
| `sonidos.json` | `6f560d91c526b36c37ba5650b83ae6a39a2c674d` | efectos (11), ambientes (6), música (2) |

Esto es el inventario de la carpeta `juego/datos/`, no una afirmación de que no existan otros JSON en otras carpetas del repositorio.

## 2. Qué valida el cargador central

Fuente: `juego/scripts/nucleo/datos.gd`, blob SHA `1edcb7f7674952ebd40b6aedc446ea324e1a4309`.

`Datos.ESQUEMAS` contiene ocho nombres:
- `habitats`
- `partes`
- `escalas`
- `locomocion`
- `controles`
- `calidad`
- `perfiles_hdri`
- `perfiles_planetarios_genesis`

La función `validar_todo()` recorre las entradas de `ESQUEMAS`; por tanto, el chequeo genérico de esquemas no incluye `microbios.json` ni `sonidos.json`. Esto **no prueba que esos dos archivos no se utilicen**:

- `juego/scripts/nucleo/sonido.gd`, blob `87fcf37148496a8bcced6e655eab548a5d476dc7`, carga explícitamente las secciones `efectos`, `ambientes` y `musica` mediante `Datos.seccion("sonidos", sec)`.
- `juego/scripts/etapas/celula/microbios.gd`, blob `f08b7bed01d322f391292524145f74e285b8bbc6`, declara que sus parámetros proceden de `datos/microbios.json` y recibe un diccionario `parametros` en el constructor. La búsqueda de esta tarea no ha cerrado todavía la identificación de todos los puntos que construyen y entregan ese diccionario.

El método `Datos.catalogo` usa el nombre como clave raíz cuando no hay esquema explícito; `Datos.seccion` permite extraer una sección específica de un JSON. La cobertura de validación es, por ello, distinta de la lista de archivos existentes y de la lista de archivos consumidos.

## 3. Continuidad de perfiles planetarios GENESIS

Se compararon:
- Archivo histórico: `archivo/GENESIS/proyecto_entrada_023/data/perfiles_planetarios.json`, blob `8047aa4d9ae5af971f36ae4ec7ed805c19eb50b5`.
- Archivo usado por el juego: `juego/datos/perfiles_planetarios_genesis.json`, blob `ecdfe887c7c62f79f938b18855d8b598f48960c9`.
- Adaptador: `juego/scripts/planeta/perfiles_planetarios_genesis.gd`, blob `db8f80f62210cddc630cfd69446efacd21a7d853`.

Los dos JSON contienen los mismos cinco planetas y coinciden, para cada uno, los campos de nombre, semilla, gravedad, humedad, temperatura, nivel oceánico, relieve, descripción, recursos, gases y abundancias elementales relativas. La diferencia estructural principal es que el archivo histórico guarda `planetas` como arreglo y el archivo de juego como diccionario indexado por ID; el archivo runtime añade una nota de conversión visual.

El adaptador obtiene datos mediante `Datos.catalogo("perfiles_planetarios_genesis")` y `Datos.obtener`. Su `para_vista()` crea una vista gráfica separada y conserva el perfil original anidado. El propio script advierte que humedad y temperatura siguen siendo parámetros normalizados del prototipo, no mediciones físicas ni Kelvin.

**Dictamen:** existe continuidad de los cinco perfiles históricos hacia el juego. No es solo una similitud de nombres: se verificó igualdad semántica de los campos y colecciones enumerados. La clasificación visual añadida (`familia`, `atmosfera`, `agua`) pertenece al adaptador, no al archivo histórico original.

## 4. Hueco de datos geoquímicos en la carpeta runtime

Los archivos `catalogo_materiales.json` (17 entradas) y `elementos_base.json` (21 elementos) sí existen en el archivo GENESIS, según la reconstrucción 36. No aparecen entre los diez JSON de `juego/datos/` enumerados en este inventario.

Por tanto:
- Está recuperada la fuente histórica.
- Está conectado al juego el perfil planetario GENESIS de cinco mundos.
- No se ha demostrado aquí que el catálogo de 17 materiales y la tabla de 21 elementos estén cargados por `Datos` o por otro sistema runtime.
- No se debe deducir que las referencias a minerales en perfiles planetarios equivalgan a un catálogo geoquímico completo. Los IDs se pueden mostrar como datos, pero la definición científica y las propiedades de cada material requieren un sistema explícito o un consumidor identificado.

## 5. Pendientes de esta auditoría

1. Localizar todos los puntos de creación/entrega de parámetros a `Microbios.new()` y confirmar cómo se lee `microbios.json`.
2. Inspeccionar los tests que invocan `Datos.validar_todo()` y determinar si hay validadores separados para `microbios` y `sonidos`.
3. Rastrear referencias de `catalogo_materiales.json` y `elementos_base.json` fuera de `juego/datos/`, sin presuponer que no existan consumidores indirectos.
4. Comparar cada ID de recurso planetario con el catálogo de 17 materiales, detectar referencias inexistentes y clasificar materiales ficticios frente a reales.
5. Revisar unidades y coherencia científica de gravedad, abundancias, gases y parámetros normalizados; mantener el original intacto y registrar propuestas de corrección por separado.
6. No cambiar esquemas ni migrar datos antes de identificar consumidores, pruebas, persistencia y alcance por etapa.
7. Ejecutar Godot 4.7.2 Compatibility y pruebas específicas en un hito autorizado. Este documento es revisión estática; no certifica runtime ni hardware.

**Resultado:** inventario de los diez JSON runtime confirmado; ocho están en el esquema central y dos tienen vías de uso específicas/no genéricas; equivalencia de los cinco perfiles planetarios históricos con su versión runtime confirmada. El catálogo geoquímico histórico de 17 materiales y la lista de 21 elementos están recuperados, pero su conexión al runtime no está demostrada.


## Actualización — integridad de referencias de recursos planetarios (28-dic-2026)

Se cotejaron las 20 referencias de recursos de los cinco perfiles planetarios históricos contra las 17 claves del catálogo de materiales. Resultado:
- 5 planetas × 4 recursos = 20 referencias.
- 9 IDs de recurso únicos: `azufre`, `calcopirita`, `criomita`, `cuarzo`, `hematita`, `magnetita`, `obsidiana`, `resonita` y `yeso`.
- **0 referencias huérfanas:** los 9 IDs existen en el catálogo de 17 materiales.
- Los perfiles usan dos IDs clasificados expresamente como ficticios: `resonita` y `criomita`; los demás IDs referenciados se marcan reales en el catálogo.

Esto confirma integridad referencial entre esos dos JSON históricos; no valida por sí solo abundancias, distribución planetaria, propiedades físicas ni plausibilidad geoquímica.


## Actualización — rastreo de consumidores directos (28-dic-2026)

Se localizaron puntos de lectura directos para los diez archivos de `juego/datos/`:

| JSON | Consumidor(es) localizado(s) | Lectura |
|---|---|---|
| `calidad.json` | `Calidad` (`Datos.obtener`, `Datos.seccion`); `Entrada` lee sección `toque` | Directa |
| `controles.json` | `Entrada` mediante `Datos.catalogo("controles")` | Directa |
| `escalas.json` | `Escala` mediante `Datos.catalogo("escalas")` | Directa |
| `habitats.json` | `MundoMicro` mediante `Datos.obtener("habitats", ...)` | Directa |
| `locomocion.json` | `Escala` mediante `Datos.catalogo("locomocion")` | Directa |
| `microbios.json` | `SimCelula` crea `Microbios.new(Datos.catalogo("microbios"), semilla)` | Directa; el archivo no está en `Datos.ESQUEMAS` |
| `partes.json` | `Genoma` mediante `Datos.catalogo("partes")` | Directa |
| `perfiles_hdri.json` | `PerfilEntornoPlanetario` mediante `Datos.catalogo("perfiles_hdri")` | Directa |
| `perfiles_planetarios_genesis.json` | `PerfilesPlanetariosGenesis` mediante `Datos.catalogo`/`Datos.obtener` | Directa |
| `sonidos.json` | `Sonido` carga `efectos`, `ambientes` y `musica` con `Datos.seccion` | Directa; el archivo no está en `Datos.ESQUEMAS` |

Los archivos fuente inspeccionados incluyen `entrada.gd`, `calidad.gd`, `escala.gd`, `mundo_micro.gd`, `sim_celula.gd`, `genoma.gd`, `perfil_entorno_planetario.gd`, `perfiles_planetarios_genesis.gd` y `sonido.gd`. Sus blob SHA y fragmentos de uso se conservan en la revisión de esta tarea; la tabla registra el enlace de lectura directa, no certifica todas las rutas de uso indirecto.

**Corrección de alcance:** ya se ha localizado un consumidor directo para cada uno de los diez JSON. La diferencia de cobertura queda reducida a validación: ocho están en `Datos.ESQUEMAS`; `microbios` y `sonidos` sí se cargan, pero quedan fuera del recorrido genérico de `Datos.validar_todo()`. El siguiente paso razonable es diseñar/añadir validadores explícitos, después de revisar sus contratos y pruebas; no se modifica código en este expediente.
