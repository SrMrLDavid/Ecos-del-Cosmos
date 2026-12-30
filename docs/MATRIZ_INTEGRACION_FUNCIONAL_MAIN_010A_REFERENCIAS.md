# Matriz de integración funcional — main + 010A + referencias

**Corte:** 27-dic-2026. **Propósito:** que ninguna función útil de main se pierda al reconciliar 010A ni se integre una referencia externa sin contrato y prueba.

| Sistema | Implementación encontrada en main | Aporte 010A / ramas | Referencia externa útil | Estado real y siguiente acción |
|---|---|---|---|---|
| Arranque y navegación | `aviso.tscn`, `carga.tscn`, `menu.tscn`, `nucleo/cargador.gd`, `navegacion.gd` | carga artesanal, menú y traspaso multiplataforma | Thrive LauncherShared solo como patrón de herramientas | Implementado; ampliar pruebas de navegación y pantallas Node |
| Ajustes y accesibilidad | `ajustes.gd`, `calidad.gd`, `tema_hud.gd`, detector de entrada | opciones, teclado/ratón, mando/táctil y layout | patrones de UI/editor de Spore | Implementado; Moto G54 real pendiente |
| Persistencia | `partida.gd`, `partidas.gd`, ranuras y migración | flujo de entrada/salida y paquete | SharedBase/serialización Thrive como lectura | CI #94 ejecuta `prueba_persistencia`; mantener regresión de hash, tmp/.bak, migración y errores de escritura; persistencia local, no mundo online |
| Universo | `universo.gd`, catálogos y semillas | continuidad de apertura | eventos/espacio Spore como conceptos | CI #94 ejecuta `prueba_universo`; generación local determinista, no sincronización de universo compartido |
| Sistemas y planetas | `Partida.mundo`, `FormasPlaneta`, `planeta_proc`, catálogo de planetas | apertura y escenas de presentación | `planetTerrainScripts_gamePlay~` como receta de terreno | Procedural; mejorar contrato de formación y biomas, medir LOD/carga |
| Cinemática cósmica | `cinematica_inicio.gd`, `CatalogoEventosCosmicos`, `ModeloColisionCosmica` | revisión visual, cámara, órbitas, impacto y reacreción | VFX/efectos Spore como referencia conceptual; Planet LOD aislado para estudiar culling/pooling | CI #94: `prueba_cinematica_fases` y `prueba_modelo_colision_cosmica` fallos=0; contacto/fractura validados para semilla de impacto. La escena crea un solo proyectil aunque muestre varios cuerpos orbitales; `T_ENTRE_CHOQUES` no se consume y `cantidad_satelites` no se lee. Explosión artística sigue modesta; multi-impacto/destinos completos de restos en ORIGIN 002 |
| Audio | `sonido.gd`, `datos/sonidos.json`, OGG originales/procedurales | buses, precarga, audio de cinemática | sonidos Spore solo como estudio, no copiar | Prueba numérica con Dummy; escucha humana pendiente; respetar preferencia orgánica del PO |
| Origen celular | `origen.tscn`, `SimCelula`, `MundoMicro`, microbios y moléculas | primera división y transición | CellEditorTemplates/CellAbilities como contratos de capacidad | CI #94 ejecuta `prueba_celula`, `prueba_microbios` y `prueba_genoma_dieta`; M-01 metabolismo energético y reproducción/linaje autónomo siguen sin implementarse (ver reauditoría 30) |
| Genoma y capacidades | `Genoma`, partes y dieta | integración de primera división | `CreatureAbilities`, CellEditorTemplates | Parte del sistema existe; ampliar a capacidades data-driven con costes y contrapartidas |
| Criatura | `Criatura`, malla procedural | transición microcinemática | rigblocks, CreatureEditorTemplates, AnimationRemapping | Malla y pruebas; editor anatómico, IK y locomoción contextual pendientes |
| IA/ecología | `Microbios`, población y rutinas iniciales | transición y vida emergente | SchedulerCreatures, CreatureGoalCards, herdtypes, DramaEvents | Microbios ambientales sensoriales con movimiento/reacción; no comen, reproducen, atacan ni representan descendientes autónomos; ecosistema multicapa y necesidades pendientes |
| Consola Admin | autoload `ConsolaAdmin`, pruebas | PR #65 | Thrive DevCenterCommunication como referencia de tooling | Implementada para desarrollo; mantener fuera del usuario final |
| Rendimiento | `lab_rendimiento.tscn`, `calidad.json`, perfil baja/media/alta | Compatibility y captura de apertura | patrones de pooling/LOD de motores externos | Laboratorio parcial; añadir RAM/carga, probar Radeon y Android |
| Superficie antigua | `Terreno`, `Jugador`, `prueba_jugable` | no forma parte de 010A actual | demo voxel/terrain | Prototipo histórico fuera del flujo ORIGIN 001; conservar sin mezclar con la etapa celular |
| Thrive N1 | `juego/EquipoSinNombre/` | no es código de 010A | 248 archivos, 11 proyectos; serialización versionada, validadores Godot/JSON/TSCN, herramientas CLI y tests xUnit; `net11.0`/C# 15 | Ver `ESTUDIO_N1_THRIVE_BIBLIOTECAS_Y_PATRONES.md`: ideas data/CI ya tienen equivalentes en Ecos; referencia aislada, no integrable directamente al runtime Godot 4.7 (.NET 8) |
| Spore privado | repositorio de recursos extraídos | investigación conceptual | animación, habilidades, editores, IA, VFX, planeta y espacio | Solo referencia; sin copiar assets/código |
| Voxel/terreno destructible | carpetas externas ignoradas | no es dependencia activa | destrucción de geometría y persistencia | Mantener en cuarentena; no activar sin licencia, compatibilidad y medición |

## Criterios de estado

- **Implementado:** existe código integrado, no implica que esté probado en todos los dispositivos.
- **Validado por CI:** prueba automatizada en un SHA exacto; no equivale a validación visual/auditiva del PO.
- **Referencia aislada:** archivos conservados, sin dependencia en el runtime.
- **Pendiente:** diseño o implementación incompletos; no afirmar que ya existe.

## Reglas de reconciliación

1. La implementación más reciente de main es la base; las PR #62/#65/#67 se comparan por función, no se fusionan a ciegas.
2. Un sistema de referencia externa solo entra cuando hay requisito propio, licencia/procedencia, código original, prueba y medición.
3. La cadena de desarrollo de ORIGIN se mantiene separada de los prototipos históricos y del material de investigación.
4. La etapa celular sigue siendo el núcleo de ORIGIN 001; la formación planetaria multicuerpo completa corresponde a ORIGIN 002.
5. La aceptación 010A requiere paquete reproducible, checklist y pruebas del PO; no iniciar 010B antes de esa aceptación.

## Integración total de recursos y capacidades — 27-dic-2026

Esta sección corrige el sentido de “referencia aislada”: no significa que la función esté descartada. La matriz completa de procedencia, destino y portado está en [PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md](PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md).

| Familia | Capacidad/recursos que deben preservarse | Destino funcional | Acción siguiente | Estado |
|---|---|---|---|---|
| HDRI `recursos_planetarios/hdri` (Poly Haven CC0) | Cielos, metadatos solares, iluminación día/noche | Prototipo 3D de superficie | Integrados con Datos, bajo demanda y fallback procedural | Integrado; CI 52192783604 success, hardware pendiente |
| PBR `recursos_materiales/arquitectura` (Poly Haven CC0) | Cinco familias y 15 mapas albedo/normal/ARM | Arquitectura, refugios, ruinas y pavimentos | Biblioteca de 3 niveles y laboratorio previsualizable | Integrado biblioteca/lab; CI 52195496972 success; consumidor de construcción pendiente |
| Blue Marble `recursos_planetarios/blue_marble_nasa.webp` (NASA PD) | Mapa terrestre 4K equirectangular | Preset Terra/laboratorio | PlanetaProc opcional y fallback procedural | Integrado; CI 52191907315 success |
| `textures/` | Roca, arena, hierba, grava, nieve, normales, estrellas | Biomas/terreno/cuerpos celestes según procedencia | Identificar licencia; adaptar o recrear; mantener fallback procedural | Cuarentena temporal |
| `images/` | Mapas planetarios, Sol, Luna, Júpiter, Marte, cubemap de galaxia, órbitas | Atlas/referencias/cubemap | Trazar fuente por archivo y optimizar resolución | Cuarentena temporal |
| `props/` | Rocas, guijarros, hierba, escenas OBJ | Detalle de superficie y recursos de bioma | Revisar licencia; LOD/instancing/colisiones simples o recreación | Cuarentena temporal |
| Planet LOD + `materials/` | Quadtree, chunks, ruido CPU/GPU, culling, origin shifting | Planetas próximos/superficie | Reimplementar conceptos sobre PlanetaProc/FormasPlaneta con pruebas | Referencia de adaptación |
| `sounds/` y extras `audio/` | Efectos de nave, vuelo, superficie, excavación, ambiente, burbuja y pulso | Navegación, superficie, biología y sucesos | Identificar licencias y escuchar; integrar si encajan o recrear | Cuarentena/revisión |
| `resources/` y `terrain/` | LOD, instancing, persistencia y deformación del terreno | Superficie editable no voxel | Extraer contratos/ideas, comprobar licencia e implementar en Ecos | Referencia de adaptación |
| GENESIS/EON | Canto, ecos, catálogo de especies, supervivencia, registro, recolección, refugio, industria | Biología, superficie y civilización por etapas | Portar capacidades históricas; “archivo” no implica descarte | Portado por fase |
| Spore/Thrive/I, Voyager | Capacidades, anatomía, animación/IK, IA/ecología, validación, LOD y herramientas | Sistemas del juego de acuerdo con roadmap | Reimplementar sin copiar assets/código protegido ni dependencias completas | Referencia de adaptación |

**Regla de estado:** ningún recurso se considera integrado por estar en Git o por desaparecer el `.gdignore`. Debe tener consumidor, uso comprobable, procedencia/licencia, fallback de calidad, pruebas y métricas. Tampoco se considera descartado por no usarse aún.


## Integraciones posteriores que preservan funciones históricas — 27-dic-2026

| Capacidad | Origen | Estado actual | Próximo criterio |
|---|---|---|---|
| Planeta con textura equirectangular opcional | Blue Marble NASA + PlanetaProc | Implementado en laboratorio de referencia; CI 52191907315 success | Revisar costuras/colores en capturas y memoria en PC/móvil. |
| Cielos e iluminación HDRI por horario | Siete Qwantani Poly Haven CC0 + índice solar | Conectado al prototipo 3D; catálogo validado por `Datos`; CI 52192783604 success | Revisar iluminación y carga bajo demanda; solo atmósferas templadas compatibles. |
| Día/noche, dirección solar y rotación | MundoJugable 3D y modelo orbital | Conservado; HDRI aporta color/irradiancia sin sustituir órbita | Pruebas por latitud y horas del día. |
| Mecánicas de supervivencia/energía, oxígeno, temperatura | GENESIS Entrada 023 2D | Contrato y capacidades en inventario; portado completo pendiente | Integrar en sistema ambiental 3D con límites de metabolismo por biología. |
| Ecos móviles, balizas, escaneo, recolección y cuaderno | GENESIS 2D + mundo 3D actual | Parte presente como balizas/recogida; observación/escaneo/cuaderno por integrar | Unificar en descubrimiento/bestiario y señales orgánicas. |
| Refugios, minería, derrumbes, construcción, industria/recetas | GENESIS Entrada 023 | Portado a fase superficie/civilización pendiente | Geometría continua, persistencia, física ligera y estética artesanal. |

La ausencia de una función en la escena de arranque no la descalifica; aquí se separan el estado técnico real y la fase a la que pertenece.


## Portado GENESIS Entrada 023

Consultar [MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md](MAPA_PORTADO_FUNCIONAL_GENESIS_023_A_ETAPA_SUPERFICIE.md) para el mapa por función: datos de planetas/ecos/materiales; supervivencia; fauna, canto, domesticación y cría; recolección de 42 nodos; refugios y construcción; derrumbes/flujo; industria/tecnología; cuaderno y audio procedural. El estado real y los criterios de aceptación se mantienen por separado.

## Escenarios GENESIS en PlanetLab — 28-dic-2026

| Sistema | Implementación | Estado |
|---|---|---|
| Oryos, Iriion, Velos, Zarion y Oryeth | Catálogo central, semillas originales, gases, recursos y abundancias conservadas; copia visual adaptada a PlanetaProc | Integrado en laboratorio; CI 52193771075 success |
| Validación | Esquema y reglas anidadas de recursos, gases y abundancias | Integrado y probado |
| Juego principal | No se modifica Partida.nueva ni el selector de inicio | Sigue siendo universo procedural aleatorio |
| Integración de datos | Parámetros históricos retenidos sin asignar Kelvin/unidad física no declarada | Integrado; balance/ciencia por revisar |



## Recursos con licencia conocida integrados — 28-dic-2026

| Familia | Ruta activa | Capacidad incorporada | Verificación / pendiente |
|---|---|---|---|
| Blue Marble NASA | `juego/recursos_planetarios/blue_marble_nasa.webp` | Textura equirectangular opcional y preset Terra | CI 52191907315 success; revisar visualmente en PC/móvil |
| Siete HDRI Qwantani Poly Haven CC0 | `juego/recursos_planetarios/hdri/` | Perfiles solares, panorama día/noche, luz e irradiancia | CI 52192783604 success; revisar hardware y flujo de partida |
| Cinco conjuntos PBR Poly Haven CC0 | `juego/recursos_materiales/arquitectura/` | 15 mapas, biblioteca tres niveles y laboratorio | CI 52195496972 success; construcción/refugios por integrar |

Las segundas rutas antiguas bajo `juego/public/hdri`, `juego/public/textures` y `juego/public/space/earth.webp` se reubicaron el 28-dic-2026. El contenido y la atribución permanecen en las rutas activas, con commits previos en historial Git.


## Núcleo de supervivencia GENESIS — 28-dic-2026

| Capacidad | Implementación actual | Estado real y siguiente acción |
|---|---|---|
| Atmósfera/fisiología/temperatura/energía | `SimSupervivencia` puro en `juego/scripts/simulacion/sim_supervivencia.gd` | Núcleo añadido; CI 52197059831 SUCCESS. No tiene consumidor en mundo/jugador/Partida; faltan perfiles fisiológicos validados y conexión jugable. |
| Refugio y protección | El núcleo recibe un diccionario con protección/sellado | Geometría, evaluación de paredes/techo, aislamiento y conexión con refugios siguen pendientes; conservar el contrato histórico. |
| HUD/controles/luces/colapso | No incluidos en el núcleo puro | Reasignar a HUD, Entrada, ciclo solar y flujo de reaparición; no eliminar funciones del prototipo GENESIS. |
| Persistencia | `serializar/restaurar` versión 1 en el modelo | Prueba round-trip pasa; falta conexión con `Partida` y guardados reales. |


## Reconciliación PRs / herramientas de desarrollo / evidencia visual — 28-dic-2026

| Área | Evidencia actual | Acción / estado |
|---|---|---|
| Consola Admin (PR #65) | Código ya integrado en main; autoload persistente | Visible solo en debug o override explícito. En builds de distribución no construye UI ni procesa entrada. |
| Visual review (PR #62) | Capturadores de apertura, revisión de menú/protocélula, carga/dioramas y microcinemática ya presentes | Workflow principal ejecutará las cuatro familias y validará 50 PNG 1280×720. |
| Sistema planetario/impacto (PR #67) | FormasPlaneta y catálogo de eventos idénticos a rama PR #67; test de fases ampliado en main | Impacto actual objetivo + un impactor principal. La escena aún no usa todas las masas ni crea lunas desde restos. |
| Varios impactores (PR #62) | Variante histórica en rama PR #62 | No copiar sin rediseño: secuencia visual no demuestra modelo agregado de masas. Reutilizar como referencia en ORIGIN 002. |
| Prueba de terreno/jugador | `prueba_jugable.gd` se ejecuta en main CI (incluido run #52376352157) como regresión del prototipo Terreno/Jugador | La prueba automática cubre el modelo aislado; no significa que la etapa de superficie esté registrada en `Etapas.LISTA` ni integrada en el flujo ORIGIN 001. |
