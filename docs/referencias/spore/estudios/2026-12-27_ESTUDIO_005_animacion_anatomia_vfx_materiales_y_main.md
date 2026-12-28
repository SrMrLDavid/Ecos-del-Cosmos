# Estudio 005 — Animación, anatomía, VFX, materiales y correspondencia con main

**Fecha de corte:** 27-dic-2026  
**Repositorio privado:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`  
**Rama/snapshot de referencia:** `carga/referencias-spore-p1-p2`, commit `37da35485aece7c86ed9af4385b83730414a808d`.  
**Repositorio comparado:** `SrMrLDavid/Ecos-del-Cosmos`, `main`, commit `201033bd9b0462734b2d17efd393971db7e03540`.  
**Tipo:** auditoría comparativa inicial de estructuras y muestras legibles. No cambia el runtime ni declara terminada la inspección individual de los archivos.

## 1. Alcance y límites de la lectura

Se consultaron árboles Git recursivos por subcarpeta para evitar el límite de tamaño del árbol global. Las consultas individuales de las tres familias privadas y del directorio `juego/` del repositorio principal no quedaron truncadas:

| Árbol | Archivos | Entradas totales | Resultado |
|---|---:|---:|---|
| `Spore (Game & Graphics)/` | 49.994 | 50.562 | Árbol completo, no truncado |
| `Spore Audio/` | 29.771 | 29.775 | Árbol completo, no truncado |
| `Player Creations/` | 1 | 2 | Solo `config.properties` |
| `juego/` de Ecos | 13.357 | 14.204 | Árbol completo, no truncado |

**Total privado localizado: 79.766 archivos.** La consulta recursiva de la raíz privada sí se marcó como truncada por GitHub; por eso los conteos anteriores se basan en las consultas separadas de cada subárbol. No se afirma haber abierto, decodificado o comprendido individualmente los 79.766 archivos.

En el árbol actual de `juego/` se contaron 596 archivos `.gd`, 592 escenas `.tscn`, 257 shaders `.gdshader`, 395 archivos `.rs`, 1.709 `.cs` en el repositorio completo y 2.042 UID en el repositorio completo. El proyecto contiene código propio, bibliotecas, addons, demos y referencias externas; la ruta por sí sola no demuestra procedencia ni actividad.

## 2. Anatomía modular: qué describe realmente una pieza

### Evidencia privada inspeccionada

- `Spore (Game & Graphics)/creature_rigblock~/SA_grob_foot.prop.prop_t` — blob `4621f9411bb5c45aecc0294078add5470a3c2177`.
  - Hereda de `CreatureFootTemplate`.
  - Declara tipo de pie, varias capacidades de criatura, puntuación de complejidad, referencias izquierda/derecha, escala mínima/máxima, malla LOD0, cantidad de huesos runtime y tres mapas de piel.
- `Spore (Game & Graphics)/editor_rigblock~/RigblockTemplate.prop.prop_t` — blob `467f5a03400cdc5fc77156c98b0e4a7d57b60d28`.
  - Expone indicadores de conectores bola/socket, malla LOD0 y low-resolution, orientación a superficies y referencias de sonido para manipulación/rotación/escala.
- El árbol privado contiene 985 archivos en `creature_rigblock~/`, 3.705 en `editor_rigblock~/` y 116 en `cell_rigblock~/`.

### Correspondencia en Ecos

Ecos ya posee un genoma de datos, un catálogo de partes, geometría procedural SDF/surface-nets, una criatura gelatinosa y simulación celular:

- `juego/scripts/etapas/celula/genoma.gd` y `juego/datos/partes.json`.
- `juego/scripts/etapas/celula/criatura.gd`.
- `juego/scripts/etapas/celula/sdf_malla.gd`.
- `juego/scripts/etapas/celula/sim_celula.gd`.
- `juego/pruebas/prueba_criatura.gd` comprueba malla cerrada, determinismo, crecimiento y adición de partes.

**Conclusión:** no reemplazar Genoma/Criatura/SimCelula por un sistema de rigblocks. La oportunidad es ampliar el contrato de los datos propios para separar rasgo biológico, anatomía, punto de unión, geometría, rig, material, capacidad funcional y representación de editor. Los conectores tipados y restricciones de unión son una brecha probable, no una ausencia global demostrada todavía. La simetría debe ser opcional según biología y desarrollo; no imponerse a toda forma de vida.

No trasladar mecánicas de precio/desbloqueo como si los órganos fueran mercancía. Los rasgos de Ecos deben surgir de variación, desarrollo, herencia, metabolismo, ecología y selección.

## 3. Animación y locomoción: separar clip, gait y evento

### Evidencia privada inspeccionada

- `animations~/BP1_cycle_run.animation.anim_t` — blob `f0f9f285100a1e1e515b6009871d3472d55a77eb`.
  - Declara `length 61`, seis eventos de pisada y canales diferenciados para raíz, cabeza/boca, morphs faciales, ojos, orejas y manos.
  - Incluye claves temporales, posiciones relativas, cuaterniones y parámetros de rigblock.
- `animations~/Cell_eat_prob_retract_npc.animation.anim_t` — blob `8bca475d204e85f2854523d500f5530f0d8209f2`.
  - Declara eventos de sonido y un evento de efecto con actualización de posición, rotación y escala de partículas.
  - El evento se asocia a canales de raíz, boca, movimiento, arma y ojo.
- `animations~/gait1.gait.gait_t` — blob `495903a6aaa089bb53a6c4d98ff8067104a05f26`.
  - Declara versión 11, claves de longitud de paso por velocidad y grupos con altura/fase de paso, inclinación de pie, flexión de dedos, balanceo, offsets y ángulos máximos.
- El árbol contiene 2.223 `.anim_t` y 16 `.gait_t`; `animations~/` suma 10.613 archivos.

El valor `length` se conserva como dato del formato: no se interpreta como segundos ni FPS porque la unidad no está confirmada. Tampoco se da por entendido el significado/unidad de todos los parámetros gait solo por sus nombres.

### Correspondencia en Ecos

- `Criatura.avanzar()` y sus funciones internas animan el cuerpo blando y apéndices proceduralmente.
- `SimCelula` y `datos/locomocion.json` ya distinguen deriva, ameboide, cilios y flagelo, con velocidades reales aproximadas y velocidades de juego explícitamente diferenciadas.
- `Microbios` implementa un autómata determinista de deriva, sobresalto y alejamiento frente a pulsos; el propio código etiqueta como simplificación jugable la orientación deliberada hacia/desde el origen del pulso.
- `Eventos` es un bus desacoplado de gameplay, pero sus eventos actuales se centran en etapas, partidas, ajustes, pausa, pantallas y microcinemáticas.
- `Microcinematica` es un sistema de cámara/panel para acontecimientos raros; no equivale a una biblioteca genérica de animación anatómica.

**Conclusión:** Ecos tiene movimiento procedural y eventos de juego, pero en los módulos inspeccionados no se identificó una capa general que describa clips/canales anatómicos reutilizables y dispare eventos sincronizados de animación, audio y VFX. Es una brecha probable que debe comprobarse contra el resto de escenas y recursos antes de diseñarla.

Una arquitectura futura podría separar: estado/objetivo biológico → controlador de movimiento → gait/ritmo → canales anatómicos → eventos semánticos → presentación (sonido, partículas, cámara). No se debe introducir toda esa capa hasta demostrar qué se repite y qué consumidor real la necesita. Para microorganismos y criaturas sin extremidades articuladas, la deformación procedural existente debe seguir siendo válida.

## 4. VFX y efectos contextuales

### Evidencia privada inspeccionada

- `gameEffects_3~/base.effdir.unpacked/0x002A7375.pfx` — blob `242cff918d26e5402756d32c33511277065ab6cb`.
  - Declara dos capas de partículas, color/alfa, tamaño, vida de 0,15, mantenimiento, textura y distancias LOD.
  - El efecto condiciona variantes por modo de juego y tiene asociaciones de sonido.
- `gameEffects_3~/` contiene 8.896 archivos; además existe `gameEffects_pfx~/` con 122 entradas dentro del árbol principal.

### Correspondencia en Ecos

Ecos tiene shaders de partículas/corrientes y efectos concretos, además de `Eventos` y `Microcinematica`. La evidencia consultada no demuestra aún un catálogo general de efectos con presupuestos por contexto, niveles de detalle, eventos semánticos y límites de concurrencia.

**Propuesta de investigación:** inventariar primero los efectos y sus consumidores reales; después diseñar un catálogo de efectos propio que reciba eventos semánticos, perfil de calidad, distancia y presupuesto. Para hardware bajo, medir partículas activas, overdraw, resolución, frecuencia de emisión, coste de shader y memoria. No copiar configuraciones, texturas ni efectos reconocibles de Spore.

## 5. Materiales, texturas y shaders

### Evidencia privada inspeccionada

- `skinPaint_texture~/` contiene 1.574 archivos DDS. El Estudio 002 documentó nueve muestras de tres piezas con nombres `__diffuse`, `__specBump` y `__tintMask`; no se ha estudiado todo el conjunto ni se ha demostrado el significado exacto de cada canal.
- `materials_shaders~/` contiene 373 archivos; `materials_shader_fragments~/`, 327; `materials_compiled_states_link~/`, 432.
- Se leyó `0x40000002(alpha_ramp_builder_static).shader_builder` — blob `7e25320bc7651550a8d43229910541a4424d7bdd`: compone etapas de vertex/pixel shader seleccionando fragmentos por atributos, sampler y parámetros de material.
- Se leyó `007(setupUV0).pixel_fragment` — blob `a48507d63dd14592ff71ad1745838e169050ef1b`.
- Se leyó `0x00000028.smt_t` — blob `f3546359330f351b27e9213ac02da77ef4d6774e`: incluye estados compilados de Direct3D y referencias a shader/textura.
- Dos archivos `.shader` consultados no se pudieron decodificar como UTF-8; no se afirma haber leído su código.

### Correspondencia en Ecos

- `TemaArtesanal` genera texturas pequeñas RGBA8 deterministas de papel, cartón y madera, cacheadas y sin trabajo por cuadro.
- `BibliotecaMaterialesArquitectura` carga albedo/normal/ORM por nivel de calidad y declara la procedencia CC0 Poly Haven de esos mapas.
- Existen 257 archivos `.gdshader` en `juego/`, pero su procedencia no es uniforme ni está atribuida aquí. Los shaders `Membrane.gdshader`, `CurrentsParticles.gdshader` y `CreatureTexturizer.gdshader` se leyeron como muestras; su presencia en el árbol no prueba que sean código original de Ecos.
- El repositorio también contiene módulos y shaders de terceros. Antes de traducir o centralizar cualquiera hay que identificar licencia, autoría, consumidores, versión de Godot y requisitos de renderizador.

**Conclusión:** no convertir shaders antiguos de Spore/Direct3D a Godot línea por línea. Extraer necesidades funcionales (capas de material, máscaras, rampas, variación, UV, LOD) y recrearlas en Godot 4 con shaders pequeños, perfiles Compatibility y pruebas en la GPU objetivo. Mantener la dirección artesanal del juego: superficies físicas, variación sutil, materiales legibles y coste controlado.

## 6. Datos de comportamiento, terreno e interfaz

- `animations~/0x0640BB9E.cell.cell_t` — blob `15885244d787edb75e3c7155eff00d89a1163b4a` — contiene campos para percepción, movimiento, huida/persecución, alimentación, crecimiento, digestión, sueño y vigilia. El ejemplar consultado tiene perfiles AI en `none` y muchos valores cero; no generalizarlo a todas las células.
- `CreatureAbilities/TribalAccessory_Attack1.prop.prop_t` — blob `93ede2e39f20e903601973444bb6d3e027910604` — muestra una plantilla de habilidad con daño y rango de capacidades requerido. Es un ejemplo de metadatos de acción, no una especificación completa de IA.
- `TimelineEvents/clg_grow.prop.prop_t` — blob `e1a83b3b45182d4f596cda64321643868a31af62` — referencia icono, layout, texto de rollover y título de evento.
- `planetTerrainScripts_gamePlay~/crystal_organic.prop.prop_t` — blob `32f7704099c878433304d7fe7b95de6e30be7249` — contiene una larga lista de referencias a efectos/modelos de terreno; aún no se ha interpretado el sistema que ejecuta esa lista.
- El Estudio 002 ya documentó muestras de UI, iconos, nombres de 397 layouts SPUI y nueve mapas DDS. Los binarios SPUI no se han interpretado internamente.

Ecos ya dispone de `datos/microbios.json`, `datos/habitats.json`, `datos/partes.json`, `datos/sonidos.json`, sistema de eventos, menú, HUD y componentes UI. Hay que comparar semántica y consumidores, no asumir que los formatos privados son directamente portables.

## 7. Reglas de decisión antes de traducir, fusionar o reescribir

Cada candidato tendrá una ficha con:

1. Ruta exacta, repositorio, rama/commit, blob SHA y licencia/procedencia.
2. Función observada y archivos relacionados; separar texto legible de binarios no interpretados.
3. Dependencias, referencias entrantes/salientes, escenas, scripts, señales, UID, shaders y recursos consumidores.
4. Equivalente actual en Ecos, pruebas que lo cubren y limitaciones verificadas.
5. Capacidad útil que falta, si la hay, y propuesta de implementación original.
6. Evaluación de lenguaje/tecnología: GDScript, Godot C++, Rust/GDExtension u otra opción solo con benchmark, compatibilidad y fallback.
7. Impacto de CPU/GPU/RAM/VRAM/disco y calidad baja/media/alta.
8. Pruebas de paridad, rendimiento, importación y regresión; respaldo y rollback.
9. Decisión explícita: conservar, ampliar, adaptar, fusionar, aislar como referencia o retirar con evidencia.

No mover, borrar, traducir masivamente ni sustituir archivos antes de construir el grafo de dependencias. Los nombres similares y la antigüedad no son evidencia de duplicación u obsolescencia. El contenido de CISPPH permanece fuera de esta auditoría.

## 8. Siguiente lote de trabajo

1. Completar atribución/procedencia de las familias de `juego/` (scripts, shaders, escenas, assets, addons, demos, proyectos externos).
2. Inspeccionar por lotes los 2.223 clips de animación y 16 gait, agrupándolos por familia/función y referencias cruzadas; no intentar leerlos como una masa indiferenciada.
3. Estudiar conectores anatómicos, rig, LOD, modelos y referencias de geometría con varios ejemplos por tipo de pieza.
4. Mapear definiciones `.pfx` a recursos, eventos, texturas y sonidos, y comparar con efectos actuales.
5. Estudiar materiales y shaders en texto, y localizar herramientas capaces de interpretar binarios sin modificar los originales.
6. Continuar con UI, layouts, mapas de piel, terreno, IA/estructura celular y datos de mundo.
7. Actualizar la Colmena y Trello con cada lote real y mantener la aceptación 010A separada de la investigación.

**Estado:** primera ronda comparativa ampliada completada; auditoría exhaustiva de contenido y procedencia todavía en curso. No se modificó código, recursos de runtime ni escenas en este estudio.


## 9. Segunda selección de muestras: validación cruzada de anatomía, gait y partículas

Esta selección se consultó después de redactar la primera matriz para comprobar que las conclusiones no dependieran de una única pieza o clip.

### Partes adicionales

- `creature_rigblock~/SA_grob_grasper.prop.prop_t` — blob `710733cf09fd48e9ec43448415636178ab6d9c9a`: hereda de `CreatureGrasperTemplate`, declara capacidades de agarre/salud/postura/social/ataque, complejidad 16, siete huesos runtime, escala 0,5–2, referencias izquierda/derecha y mapas de piel. Confirma que las piezas no comparten necesariamente la misma complejidad ni número de huesos.
- `creature_rigblock~/SA_grob_helmet.prop.prop_t` — blob `742b1fcc93b33722eec3a7bb48a1161709efb764`: hereda de una plantilla de accesorio tribal, declara hull, LOD0, bbox, offset/rotación y mapas. Se debe mantener separado del catálogo de anatomía de criatura hasta estudiar su consumidor; el nombre de carpeta no autoriza a mezclar categorías de etapa.
- `cell_rigblock~/cl_mouth_filter_01.prop.prop_t` — blob `4b00dd1448af6c89a37e8f2b19ba810f8d20a665`: hereda de `CellFilterMouthTemplate`, declara hull, LOD0, huesos, escala y tipo de boca; además incluye `modelBlockUpgradesTo` hacia una pieza de `creature_rigblock~`. Es evidencia de un vínculo de progresión entre una pieza celular y una pieza de etapa posterior en este ejemplo, no prueba de que todas las piezas evolucionen así.

### Gait y clips adicionales

- `animations~/gait2.gait.gait_t` — blob `171308c267cb1b7502aa199b66a6dbf5f22e544e`: versión 11, diez claves de longitud de paso entre velocidades 0 y 12, y parámetros no constantes de balanceo, fases, inclinación, ángulos y trayectoria. La curva velocidad/longitud de paso del ejemplo no es lineal.
- `animations~/BP1_cycle_walk.animation.anim_t` — blob `eeeb0702c7201997fdb834e0421b119cef57d32d`: declara `length 209`, doce eventos de pisada y claves corporales repetidas durante el ciclo. Se mantiene la cautela: no se asigna unidad de tiempo a `length`.

### VFX adicional

- `gameEffects_3~/base.effdir.unpacked/0x03F90E16.pfx` — blob `de2af274478aea8f5a30b7aa8cd45ec231935703`: define variación de alfa/tamaño/rotación, velocidad y dirección de emisión, gravedad mundial, drag, vida, preroll, tasa y textura. Complementa el primer ejemplo: los efectos pueden ser muy pequeños y parametrizados, pero este archivo aislado no explica el scheduler ni el presupuesto global.

### Ajuste de interpretación

La evidencia refuerza que conviene modelar por separado **familia de pieza, plantilla heredada, capacidades, geometría/hull, rig, escala, material, conexiones y transición entre etapas**. No demuestra que Ecos necesite replicar el mismo número de campos: su contrato debe reflejar la biología propia, la escala celular y los requisitos de ejecución. Tampoco se debe diseñar un sistema de gait articulado como requisito para organismos ameboides o gelatinosos.


## 10. Procedencia y aislamiento del contenido existente en main

La comparación con Spore no puede tratar todo `juego/` como código original de Ecos. La propia documentación del repositorio principal conserva registros de terceros:

- `juego/3RD_PARTY.md` — blob `362e9539a604d866a82ea5e74d9c7be5edca3251` — contiene avisos de copyright/licencia de software y archivos procedentes de I, Voyager.
- `juego/IVOYAGER_ASSETS.md` — blob `442b68453bd85949ba202ce7f074974cf5cf3b09` — documenta los assets distribuidos por I, Voyager, sus fuentes, transformaciones, atribuciones y licencias individuales.
- `juego/src/.gdignore` — blob `146b20de40a6954b0cae3585029434246db17448` — clasifica `src/` como material externo/experimental, fuera del runtime activo y sujeto a revisión de procedencia, licencia y dependencias.
- `juego/assets/.gdignore`, `juego/ui_widgets/.gdignore` y `juego/program/.gdignore` — blob `96610d683a04f0b44bfa05378d2d99005408e7b1` — contienen la misma advertencia de material externo/experimental conservado en Git, no perteneciente al runtime activo, que debe portarse selectivamente y no borrarse.

Esto concuerda con el inventario: `juego/src/` tiene 4.013 archivos, `assets/` 3.174, `ui_widgets/` 161 y `program/` 69. Son bibliotecas/familias grandes que deben revisarse como unidades separadas. Los `.gdignore` son una barrera de importación/escaneo, no una declaración de que el contenido carezca de valor.

**Decisión de procedencia:** antes de traducir C#/Rust/GDScript/shaders o mover recursos, construir un mapa de licencia y autoría por subproyecto. Preservar la fuente original y, si una capacidad resulta valiosa, especificar qué comportamiento se reconstruirá de forma independiente y qué atribuciones/obligaciones aplican. La licencia general de una biblioteca no sustituye las licencias individuales de sus assets.
