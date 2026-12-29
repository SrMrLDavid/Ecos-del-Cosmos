# Reconstrucción y recuperación 36 — catálogos GENESIS de materiales, elementos y datos planetarios

**Estado:** archivos originales localizados en el árbol actual de `main`; contenido JSON leído y estructura cuantificada. Recuperación de los catálogos nombrados en esta auditoría: **confirmada**, no reconstruida desde la bitácora.  
**Fecha de cotejo:** 28-dic-2026.  
**Rama documental:** `archivo/bitacora-maestra-2026-12-28`.  
**Alcance:** localizar las rutas históricas reales de GENESIS Entrada 023 y separarlas de los sistemas activos actuales y de las propuestas de preparación de integración.  
**No modifica:** `main`, runtime, escenas, partidas ni archivos de juego.

## 1. Corrección importante respecto de la reconstrucción 28

La búsqueda inicial usó rutas tentativas incorrectas (`archivo/GENESIS/data/...`). La búsqueda recursiva del árbol completo de `main` permitió localizar los archivos bajo:

`archivo/GENESIS/proyecto_entrada_023/data/`

Por tanto, queda corregida la conclusión anterior de que los datos completos de 17 materiales y 21 elementos no estaban localizados: **ambos JSON originales están presentes en main y se pudieron leer**. La reconstrucción 28 debe conservarse como registro del proceso y de las distinciones entre familias; esta actualización añade la evidencia que faltaba y corrige sus pendientes.

## 2. Archivos originales localizados y hashes

| Archivo | Ruta exacta | Blob SHA |
|---|---|---|
| Catálogo de materiales | `archivo/GENESIS/proyecto_entrada_023/data/catalogo_materiales.json` | `aabd6091f3f94770c370bffbe4c273a78f2d904e` |
| Elementos base | `archivo/GENESIS/proyecto_entrada_023/data/elementos_base.json` | `39b966b3a88d409a1a131edfd242622b0f54ccc4` |
| Perfiles planetarios | `archivo/GENESIS/proyecto_entrada_023/data/perfiles_planetarios.json` | `8047aa4d9ae5af971f36ae4ec7ed805c19eb50b5` |
| Suelos | `archivo/GENESIS/proyecto_entrada_023/data/suelos.json` | `7be82f462e682d799a38f28a10aeb3a4db8050ca` |
| Vegetación | `archivo/GENESIS/proyecto_entrada_023/data/vegetacion.json` | `4d6e38c5b499a7084d47f8eb1c823aa3090483b8` |
| Recetas | `archivo/GENESIS/proyecto_entrada_023/data/recetas.json` | `3267b0035d6599e6cad35ce51dad57f163a503ed` |
| Tecnología | `archivo/GENESIS/proyecto_entrada_023/data/tecnologia.json` | `24145b7997918cd9d59960881bbd282764f73886` |
| Ecos | `archivo/GENESIS/proyecto_entrada_023/data/ecos.json` | `3f874bbecb17cc0864affe5074ae54e0b2314fad` |
| Audio/notas | `archivo/GENESIS/proyecto_entrada_023/data/audio_notas.json` | `cf16dfa10dbaa25c81dc5a9103501cb1a1111b58` |
| Refugios | `archivo/GENESIS/proyecto_entrada_023/data/refugios.json` | `f8dd01e79e584cc1a80fdf4a92e2bd7de976e80b` |

Los hashes anteriores son los blob SHA devueltos por GitHub para los archivos actuales en `main`; no se presentan como hashes de una copia externa o de una versión anterior desconocida.

## 3. Catálogo de 17 materiales: contenido confirmado

El JSON contiene exactamente 17 claves:

| ID | Nombre | Fórmula/representación | Clasificación del archivo |
|---|---|---|---|
| `hematita` | Hematita | Fe2O3 | Real |
| `magnetita` | Magnetita | Fe3O4 | Real |
| `cuarzo` | Cuarzo | SiO2 | Real |
| `calcopirita` | Calcopirita | CuFeS2 | Real |
| `azufre` | Azufre nativo | S | Real |
| `yeso` | Yeso | CaSO4·2H2O | Real |
| `obsidiana` | Obsidiana | Composición variable rica en silicatos | Real |
| `resonita` | Resonita | Desconocida; material ficticio | Ficticio |
| `criomita` | Criomita | Desconocida; material ficticio | Ficticio |
| `nitrogeno` | Nitrógeno molecular | N2 | Real |
| `oxigeno` | Oxígeno molecular | O2 | Real |
| `dioxido_carbono` | Dióxido de carbono | CO2 | Real |
| `argon` | Argón | Ar | Real |
| `vapor_agua` | Vapor de agua | H2O (gas) | Real |
| `metano` | Metano | CH4 | Real |
| `dioxido_azufre` | Dióxido de azufre | SO2 | Real |
| `hidrogeno` | Hidrógeno molecular | H2 | Real |

El propio archivo advierte que es un catálogo jugable de prueba y que las funciones industriales son abstracciones de videojuego, no recetas reales. Las dos entradas ficticias deben permanecer etiquetadas como tales. La presencia de gases junto a minerales indica que el nombre histórico “catálogo de materiales” agrupa más de una clase de recurso; no se debe imponer retrospectivamente una taxonomía distinta sin conservar la estructura original.

## 4. Catálogo de 21 elementos: contenido confirmado

El JSON contiene exactamente 21 elementos, identificados por número atómico:

| Z | Símbolo | Nombre |
|---:|---|---|
| 1 | H | Hidrógeno |
| 6 | C | Carbono |
| 7 | N | Nitrógeno |
| 8 | O | Oxígeno |
| 11 | Na | Sodio |
| 12 | Mg | Magnesio |
| 13 | Al | Aluminio |
| 14 | Si | Silicio |
| 15 | P | Fósforo |
| 16 | S | Azufre |
| 17 | Cl | Cloro |
| 18 | Ar | Argón |
| 19 | K | Potasio |
| 20 | Ca | Calcio |
| 22 | Ti | Titanio |
| 26 | Fe | Hierro |
| 28 | Ni | Níquel |
| 29 | Cu | Cobre |
| 30 | Zn | Zinc |
| 82 | Pb | Plomo |
| 92 | U | Uranio |

El encabezado del propio JSON dice expresamente que es un catálogo inicial de prueba y que **todavía no contiene los 118 elementos**. No debe presentarse como tabla periódica completa. La identidad química de los elementos reales se declara constante entre planetas; lo que varía en los perfiles planetarios es la abundancia relativa y la disponibilidad local.

## 5. Otros datos de GENESIS recuperados en la misma carpeta

La inspección de la carpeta encontró diez JSON y una subcarpeta de misiones:

- `perfiles_planetarios.json`: cinco planetas, con semilla, gravedad, humedad, temperatura, nivel oceánico, relieve, recursos, gases y abundancias elementales relativas. Los cinco son Oryos (731), Iriion (2048), Velos (1883), Zarion (4201) y Oryeth (5932).
- `suelos.json`: 16 tipos de suelo y 13 entradas en el mapa histórico de bloques. Esto documenta el prototipo de entonces, no una obligación de recuperar la geometría voxel.
- `vegetacion.json`: seis nodos definidos (rama, tronco, fibra, hoja, piedra y arcilla). El inventario histórico menciona además un objetivo de 42 nodos por mundo; no equivale a 42 definiciones en este JSON.
- `recetas.json`: nueve recetas y 19 nombres de objetos.
- `tecnologia.json`: 11 tecnologías.
- `ecos.json`: ocho especies.
- `audio_notas.json`: seis escalas y cinco perfiles planetarios de audio.
- `refugios.json`: cuatro refugios.
- Además están `catalogo_materiales.json` y `elementos_base.json`, descritos arriba.
- La carpeta incluye `misiones/puerta_umbral.json`; no se cuenta como undécimo JSON de datos raíz.

Estos son archivos históricos de `proyecto_entrada_023`; su existencia no demuestra que sigan conectados al runtime actual ni que sus mecánicas estén aprobadas para la etapa presente.

## 6. BibliotecaMaterialesArquitectura: verificación separada

La biblioteca activa de materiales PBR se localizó en:

`juego/scripts/materiales/biblioteca_materiales_arquitectura.gd`  
Blob SHA: `be14adbbc7ee1f15ad4956441feb03c050b9741a`

Define cinco conjuntos: `brick_wall_005`, `concrete_wall_008`, `plastered_wall_02`, `damaged_plaster` y `asphalt_03`. Carga mapas bajo demanda y ofrece tres niveles: albedo; albedo+normal; albedo+normal+ORM. El script indica que son materiales de construcción y que no se usan como textura universal del terreno.

También se localizó `juego/pruebas/prueba_biblioteca_materiales_arquitectura.gd`, blob SHA `e0e5295e708db3dae247d6a4611abdf515bbfafb`. El archivo define aserciones para los cinco conjuntos, mapas, calidades y escena de laboratorio. **La inspección de ese script no significa que la prueba se haya ejecutado en esta tarea.** La evidencia de CI previa consignada en el inventario de recursos es una evidencia histórica independiente y debe asociarse a su commit/run exactos.

## 7. Relación con PR #68 — perfiles biológicos

La rama `preparacion/integracion-capacidades-v1` contiene un conjunto distinto: `preparacion_integracion/datos/perfiles_materiales.json` (blob `e9fe432d6e2ac8bbd2f988ec458ff66c7188d512`) y sus casos declarativos (blob `9f63928843b0a3448fe29a2eb28cccbc82de78f8`). Define tres perfiles semánticos: membrana translúcida, tejido vivo y mineral poroso. Son candidatos de presentación biológica; no sustituyen el catálogo geoquímico GENESIS ni la biblioteca PBR de arquitectura. PR #68 continúa separada y en borrador.

## 8. Dictamen actualizado y siguientes cotejos

1. **Recuperados:** JSON originales de 17 materiales y 21 elementos, más perfiles planetarios, suelos, vegetación, recetas, tecnología, ecos, audio y refugios.
2. **No reconstruir ni volver a crear:** los dos catálogos ya existen en `main`; se deben citar sus rutas y hashes. No duplicarlos con nombres `RECONSTRUCCION_...`.
3. **Pendiente de evaluación científica:** revisar fórmulas, clasificación, unidades y plausibilidad de valores; preservar primero los datos históricos exactos y anotar correcciones propuestas aparte.
4. **Pendiente de portado:** cotejar cada catálogo con `juego/datos/`, sus esquemas y consumidores para determinar qué se reutiliza, transforma, archiva o migra. No afirmar que está integrado solo por existir bajo `archivo/`.
5. **Pendiente de alcance:** definir qué datos son útiles para la etapa actual y cuáles pertenecen a exploración planetaria/superficie/civilización.
6. **Pendiente de prueba:** ejecutar las pruebas existentes con Godot 4.7.2 Compatibility cuando el flujo de desarrollo lo permita; separar ejecución real de revisión estática.
7. **Separación de familias obligatoria:** geoquímica ≠ PBR de arquitectura ≠ materialidad artesanal de UI ≠ perfiles visuales biológicos.

**Resultado de este bloque:** el hueco de recuperación de los catálogos 17/21 queda cerrado con evidencia de archivos originales. La reconciliación de ciencia, arquitectura de datos, portado al runtime y pruebas todavía no queda cerrada.


## Actualización — referencias de elementos en los 17 materiales

Se cotejaron los símbolos de la propiedad `elementos` de cada material contra los símbolos de `elementos_base.json`. Los 13 símbolos utilizados (Al, Ar, C, Ca, Cu, Fe, H, K, N, Na, O, S, Si) están presentes en la lista de 21 elementos. Resultado: **cero símbolos referenciados sin definición**. Las dos entradas ficticias mantienen `elementos: []`.

Este chequeo confirma integridad referencial entre la propiedad explícita `elementos` y la lista histórica; no sustituye una revisión de fórmulas, estequiometría, minerales, gases ni clasificación científica.
