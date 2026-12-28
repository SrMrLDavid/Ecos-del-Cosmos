# Reauditoría 30 — estado actual de M-01–M-04 en main

**Corte de código:** `main` SHA `a09e6102446679c040c282407b2ab6171a47163c`.  
**Tipo de revisión:** inspección estática de fuentes, catálogos y pruebas; no se ejecutó Godot en esta sesión.  
**Relación:** amplía y actualiza la línea base histórica de la auditoría PR #63 (21-dic, SHA auditado `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`).  
**No modifica:** código, datos, escenas, guardados ni rama main.

## 1. Resultado ejecutivo

| Mecánica | Estado actual observado en main | Qué sí existe | Qué sigue sin existir o sin demostrar |
|---|---|---|---|
| M-01 Metabolismo/energía | Parcial en recolección química; no hay metabolismo energético explícito | Tres tipos de moléculas, gradientes/riqueza de hábitat, recolección, membrana, peligro y ADN como progreso; el fotorreceptor se separa explícitamente de la fototrofia | ATP, rutas redox, donadores/aceptores de electrones, producción/consumo de energía, fuentes metabólicas y coste energético por actividad |
| M-02 Endosimbiosis | No implementada | Genoma con seis partes; representación de orgánulos decorativos internos en criatura | Simbiontes, incorporación, integración heredable, transferencia genética, dependencia, reducción genómica u orgánulos funcionales |
| M-03 Locomoción | Movimiento básico con corriente, control, cilios y flagelo | Catálogo JSON de cuatro perfiles; velocidades de juego para deriva/ameboide/cilios/flagelo; nado en parche y corrientes macro | Mecanismos diferenciados para archaella/flagelos bacterianos/cilios eucariotas, pili tipo IV, pseudópodos y biomecánica completa; el perfil ameboide no tiene rama explícita |
| M-04 Evolución/linaje | Evolución manual por compra de partes; división con hijas visuales | Genoma inicial determinista, partes, coste de ADN, dos objetos Criatura tras dividirse, microbios ambientales con movimiento y variación visual por semilla | Mutación/herencia variable, selección poblacional, hijas autónomas, necesidades propias, IDs/linaje persistente, reproducción y extinción individuales |

**Conclusión:** la auditoría histórica sigue siendo mayormente válida. Hay mejoras reales en presentación, pruebas y comportamiento sensorial de microbios, pero no hay evidencia de que se hayan implementado metabolismo energético, endosimbiosis funcional ni evolución poblacional con descendencia autónoma.

## 2. M-01 — metabolismo y energía

### Evidencia de main

- `juego/scripts/etapas/celula/sim_celula.gd`, blob SHA `7919ad456eb67e2a147da434245ccab5e7a021ef`: define tres clases de moléculas (`tipo 0..2`), tres cargas, recolección y ADN. Al recoger cualquier molécula activa incrementa `recogidas_total` y `adn`; no hay variable ATP/energía celular ni ecuación de producción/consumo metabólico.
- `juego/scripts/etapas/celula/genoma.gd`, blob SHA `9a5e93fd151f10a412696e808ab692d21f3fd366`: `dieta()` clasifica absorción o ingestión y añade «percibe luz» si hay fotorreceptor. El comentario explícito indica que un fotorreceptor no obtiene energía de la luz y que la fototrofia será un metabolismo separado.
- `juego/datos/partes.json`, blob SHA `beaa9b7c999462dda8f962977053c1d224f6f81e`: seis partes; fotorreceptor reduce daño UV y mecanorreceptor percibe vibraciones. No hay partes/rutas metabólicas.
- `juego/datos/habitats.json`, blob SHA `a9c32fedc207be08015fc43e63fece99d3ce2f3e`: cinco perfiles ambientales, fuentes, riqueza química, flujo, frío y peligros; no define una red de reacciones bioquímicas.

### Pruebas existentes

- `prueba_genoma_dieta.gd` (blob `58c931cea45c2fe19a534624fb1052e53cdee8b1`) verifica expresamente que fotorreceptor no se presente como fuente de energía.
- `prueba_celula.gd` (blob `7109bd3765cb46249a0aa9c7cb08095503958aa6`) verifica recolección de tres cargas, progresión, división y gasto de ADN.
- `prueba_fisica.gd` (blob `fad2749a81ae618d031c3e9e33e122aa9dc1dda4`) verifica movimiento, deslizamiento y evento de comida; no prueba metabolismo.

### Dictamen y brecha

M-01 no está implementada como metabolismo. La química actual es un objetivo de recolección/progreso, no una simulación energética. El siguiente diseño debe separar: fuente de energía, donador de electrones, aceptor terminal, fuente de carbono, reactivos/productos, gradientes, rendimiento, mantenimiento y costes. Fototrofia oxigénica, anoxigénica, quimiolitotrofia y heterotrofía no deben ser peldaños universales ni confundirse con sensores.

## 3. M-02 — endosimbiosis

### Evidencia de main

- `Genoma.PARTES` carga `Datos.catalogo("partes")`; el catálogo actual tiene flagelo, cilios, espinas, boca, fotorreceptor y mecanorreceptor.
- `Criatura` crea un núcleo visual y vesículas/orgánulos de presentación; el código los genera como geometría/materiales, no como simbiontes con genoma, metabolismo o función heredable.
- `Datos.ESQUEMAS` no incluye catálogo de simbiontes, organelos ni rutas de integración.
- La matriz de pruebas de main enumera pruebas de genoma/dieta y criatura, pero no existe una prueba dedicada de endosimbiosis funcional en la lista consultada.

### Dictamen y brecha

No hay evidencia de endosimbiosis implementada. Un orgánulo dibujado dentro de una célula no es un simbionte integrado. Antes de implementar, definir si se trata de una transición histórica singular del linaje o una capacidad ecológica repetible de organismos alienígenas. Si se diseña una mecánica repetible, debe marcarse como concesión [C] y distinguirse de la historia terrestre. Requisitos mínimos: organismo simbionte identificable, interacción/ingestión, persistencia, integración funcional, transferencia/expresión genética, dependencia y consecuencias de pérdida.

## 4. M-03 — locomoción

### Evidencia de main

- `juego/datos/locomocion.json`, blob SHA `db49fab81a5ee9128b7e193308d99cbf696abbbd`: cuatro entradas: deriva (0 real/3 juego), ameboide (0,5/5), cilios (60/8,5) y flagelo (30/12,5).
- `Escala.locomocion()` lee ese JSON; `SimCelula.paso()` aplica, sin embargo, valores codificados: empuje base 5,0, cilios 8,5 y flagelo 12,5. No hay rama explícita para `ameboide`; la ruta base podría representar ese perfil, pero el mapeo no está declarado en el código.
- `SimCelula` mueve la célula con corriente macro y nado en el parche local. Cilios y flagelo cambian empuje/agarre; no se representa una mecánica ciliar o flagelar molecular.
- `MundoMicro` (blob SHA `5b8de4513667cc3df5a86d6edfd897a6779378d3`) modela flujo ambiental, gradientes, calor, riqueza y límites del hábitat.
- `prueba_fisica.gd` verifica aceleración, deslizamiento y desaceleración; `prueba_celula.gd` verifica que el flagelo permita alejarse de una fuente.

### Dictamen y brecha

Hay locomoción jugable inicial y una capa de corrientes. La semántica de perfiles JSON y su consumidor no están completamente alineados: el catálogo incluye deriva/ameboide, pero la simulación no selecciona el perfil por ID ni explicita cuál representa el movimiento base. Registrar esto como discrepancia de contrato a corregir, no como prueba de que el movimiento actual falle.

Para ampliar: distinguir flagelo bacteriano, archaellum arqueal y cilios/flagelos eucariotas; separar locomoción, adhesión y movimiento colectivo; no catalogar colonias como apéndices. Pili tipo IV y pseudópodos quedan sin implementar.

## 5. M-04 — evolución, división y linaje

### Evidencia de main

- `Genoma.inicial(semilla)` crea un genoma reproducible con color/proporciones corporales y lista vacía de partes.
- `Genoma.con_parte()` agrega la parte elegida; no introduce variación genética espontánea.
- `SimCelula._moleculas()` incrementa `adn` al recoger cualquier tipo de molécula; `evolucionar()` descuenta el coste y añade una mejora elegida manualmente. ADN funciona como recurso de progresión, no como genoma heredable.
- `SimCelula.dividir()` incrementa el contador y guarda dos posiciones vectoriales en `hijas`; no crea dos instancias de simulación con genoma/estado propio.
- `escena_celula.gd` crea dos objetos `Criatura` y aplica el mismo genoma. `_actualizar_visual_hijas()` calcula sus posiciones desde `sim.pos` con desplazamientos sinusoidales; `_evolucionar()` aplica el mismo genoma al progenitor y a todas las hijas.
- `Microbios` (blob SHA `f08b7bed01d322f391292524145f74e285b8bbc6`) sí son agentes ambientales separados: 3–8 individuos deterministas con fenotipos visuales por semilla, deriva y reacción al pulso. Su propio código dice que no comen, no se reproducen, no atacan, no persiguen y no guardan estado.
- `prueba_microbios.gd` (blob `44457aecf5facda6cfde226f13a2a20fba4b8c31`) prueba determinismo, fenotipos, reacción y límites del parche. No prueba reproducción ni autonomía de hijas.
- `prueba_celula.gd` comprueba que la división produce dos posiciones/hijas y que se completa la fase; no verifica herencia variable ni comportamiento independiente.

### Dictamen y brecha

La impresión de descendientes pegados al jugador está respaldada por el código: son representaciones visuales ancladas a la posición del progenitor, no agentes autónomos. No deben describirse como ayudantes ni como una población funcional. Los microbios sensoriales son otra entidad y tampoco son descendientes.

Separar las capas futuras: identidad persistente del organismo, genoma heredable, variación reproducible, estado fisiológico, necesidades, conducta autónoma, reproducción, parentesco/linaje, selección y extinción. La elección del jugador puede ser una interfaz [C], pero no sustituye los procesos poblacionales.

## 6. Inventario de catálogos JSON: ocho con esquema y dos auxiliares identificados

La lista de `Datos.ESQUEMAS` en `juego/scripts/nucleo/datos.gd` (blob SHA `1edcb7f7674952ebd40b6aedc446ea324e1a4309`) confirma ocho catálogos con validación de esquema. Además, la revisión de consumidores encontró al menos dos JSON auxiliares que existen y se usan, pero no están registrados en `ESQUEMAS`:

| Catálogo | Entradas actuales | Alcance |
|---|---:|---|
| `habitats.json` | 5 | Perfiles de hábitat celular |
| `partes.json` | 6 | Partes/adaptaciones del genoma |
| `escalas.json` | 6 | Niveles biológicos |
| `locomocion.json` | 4 | Perfiles de velocidad de movimiento |
| `controles.json` | 13 | Acciones/controles |
| `calidad.json` | 3 | Perfiles de calidad |
| `perfiles_hdri.json` | 7 | Perfiles de iluminación/entorno |
| `perfiles_planetarios_genesis.json` | 5 | Perfiles ilustrativos de Oryos, Iriion, Velos, Zarion y Oryeth |
| `microbios.json` | 1 objeto de parámetros | Microbios sensoriales; `SimCelula` lo carga con `Datos.catalogo("microbios")`, pero no tiene esquema en `ESQUEMAS` y no entra en `validar_todo()` |
| `sonidos.json` | 3 secciones (`efectos`, `ambientes`, `musica`) | Recetas de audio; `Sonido` las carga con `Datos.seccion("sonidos", ...)`, sin esquema específico en `ESQUEMAS` |

### Qué contiene realmente el catálogo planetario

- Cinco planetas, cuatro entradas de recurso por planeta (20 asignaciones).
- Nueve IDs de recurso únicos en el conjunto: hematita, cuarzo, resonita, azufre, magnetita, criomita, obsidiana, calcopirita y yeso.
- Cada entrada de recurso tiene `id`, `nombre_local`, `abundancia`, `profundidad` y `color`; no define fórmula/composición, estructura, densidad, dureza, conductividad, origen geológico ni usos.
- Siete claves de abundancia elemental relativa en el conjunto: Fe, Si, O, S, Cu, C y Ni. Son perfiles de abundancia, no un catálogo de 21 elementos.
- Siete gases aparecen en los cinco perfiles; cada mundo incluye composición gaseosa con fórmula y proporción relativa.

`Datos.validar_todo()` valida cinco perfiles, semillas únicas, cuatro recursos por planeta, campos básicos, abundancias 0..1, composición gaseosa sumando 100% y abundancias elementales 0..1. No comprueba los IDs de recursos contra un catálogo global de materiales ni valida su química.

**Conclusión:** hay ocho catálogos registrados en `ESQUEMAS` y al menos dos JSON auxiliares identificados (`microbios`, `sonidos`) que se usan sin validación por `validar_todo()`. No se debe llamar a esto inventario exhaustivo de todos los JSON de la carpeta hasta obtener el listado completo. Los perfiles planetarios contienen recursos locales, pero no equivalen al catálogo histórico GENESIS de 17 materiales ni al de 21 elementos. El catálogo geoquímico global sigue siendo un hueco real; los dos auxiliares deben incorporarse a una política de esquema/validación o documentarse explícitamente como excepciones.

## 7. Cobertura de pruebas y límites de evidencia

La matriz `docs/MATRIZ_COBERTURA_PRUEBAS_MAIN.md` (blob SHA `c7f58ff7328f05094265bac49e34bdb3d88e7b79`) enumera 23 pruebas SceneTree y cuatro Node. Sin embargo, el workflow de main ejecutó 28 pruebas SceneTree y cuatro Node (32 grupos). La matriz de cobertura está desactualizada frente al workflow. Entre las pruebas relevantes:
- `prueba_celula.gd`;
- `prueba_microbios.gd`;
- `prueba_fisica.gd`;
- `prueba_genoma_dieta.gd`;
- `prueba_criatura.gd`;
- `prueba_arquitectura.gd`.

La matriz también advierte que headless no valida percepción visual, escucha humana, tacto ni rendimiento en dispositivos. Se verificó el run #94 (`52200553840`) del workflow «Ecos del Cosmos — Godot 4.7.2 validation», ejecutado sobre `be8f6650700fdf9eaab455421fe5844cdcf45681`: `completed/success`, un job `validate` y 32 grupos de prueba, sin líneas `FALLO`. `prueba_cinematica_fases` y `prueba_modelo_colision_cosmica` reportaron `fallos=0`; la captura de apertura y la microcinemática visual también reportaron `fallos=0`. La comparación con HEAD `a09e6102446679c040c282407b2ab6171a47163c` no muestra cambios bajo `juego/` después de ese run. Esta evidencia de CI corresponde al mismo árbol de código de juego, pero no se ejecutó Godot manualmente en esta sesión ni se probó el teléfono del PO.

Comparación de código: el SHA de CI `be8f6650700fdf9eaab455421fe5844cdcf45681` y el HEAD consultado `a09e6102446679c040c282407b2ab6171a47163c` tienen 68 commits de diferencia, pero el diff no incluye archivos bajo `juego/`; los cambios entre esos cortes son documentación, referencias y configuración de repositorio. Los logs también contienen errores de descompresión/ruta no escribible en pruebas negativas y mensajes de recursos/RID aún en uso al salir; no produjeron fallos de aserción, pero las advertencias de limpieza deben seguirse.

## 8. Correcciones a la matriz histórica 27

1. M-01: el estado actual confirma la separación explícita entre fotorreceptor y fototrofia; no hay metabolismo energético.
2. M-02: sigue sin haber evidencia de endosimbiosis funcional.
3. M-03: el catálogo de locomoción existe, pero el consumidor principal codifica valores y no mapea explícitamente el perfil ameboide.
4. M-04: la división produce hijas visuales ancladas y genéticamente iguales; microbios ambientales no son descendientes.
5. Los recursos planetarios actuales sí existen como cuatro entradas por planeta, pero no están normalizados en un catálogo global con propiedades materiales completas.

## 9. Siguientes pasos sin implementación automática

1. Diseñar contrato M-01 (metabolismo) y pruebas de rutas, gradientes y balance antes de añadir ATP u otra moneda energética.
2. Definir con el PO el alcance histórico frente a mecánica repetible para M-02.
3. Alinear el contrato JSON/código de locomoción y decidir si el movimiento base es deriva, ameboide u otro perfil; probar cada mecanismo por separado.
4. Diseñar organismos-hija autónomos y persistentes; no alterar la división actual sin una prueba de linaje, guardado y selección.
5. Recuperar el catálogo GENESIS de 17 materiales y 21 elementos; comparar con los nueve IDs actuales y no inventar equivalencias.
6. Añadir pruebas dedicadas para energía, endosimbiosis, locomoción por mecanismo, herencia, autonomía, linaje y persistencia.
7. Mantener sincronizada `MATRIZ_COBERTURA_PRUEBAS_MAIN.md` con los 28 tests SceneTree + 4 Node ejecutados por CI; ejecutar una nueva suite tras cambios y después probar el ZIP exacto en PC y Moto G54 cuando la puerta de aceptación lo permita.

**Dictamen final:** reauditoría estática del HEAD actual completada. Los cuatro sistemas continúan parciales o ausentes en los términos definidos; el trabajo posterior debe preservar las mejoras existentes y extenderlas por contratos, no reemplazarlas ni reducirlas.
