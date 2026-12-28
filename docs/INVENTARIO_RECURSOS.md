# Inventario de recursos recuperables (GENESIS + EON) — Entrada 001 de ORIGIN 001

Veredictos: **Conservar** (pasa tal cual), **Adaptar** (se reutiliza con cambios), **Reescribir** (se aprovecha la idea), **Archivo** (se guarda, no se usa).
Licencias: todo lo de GENESIS y EON es código y datos propios (creados en estas sesiones). El único tercero es la fuente DejaVu (licencia libre). Los repositorios estudiados siguen sin haberse copiado.
Estado de prueba: "probado" = se ejecuta en pruebas automáticas; "teléfono" = confirmado por ti en el Moto g54.

## GENESIS (proyecto de la Entrada 023: 21 scripts GDScript, 9 258 líneas, 11 catálogos JSON, 0 archivos de arte/audio)
No contiene modelos, texturas, animaciones ni archivos de sonido: todo era procedural o código. Lo valioso es código y datos.

| Recurso | Qué es | Veredicto | Para qué sirve en ORIGIN | Estado |
|---|---|---|---|---|
| `audio_notas.gd` + `audio_notas.json` | Sintetizador procedural con AudioStreamGenerator, escalas, timbres por planeta, capas, ruido | **Adaptar** (entrada 007) | Audio base sin archivos pesados; encaja con "el sonido es muy importante" | Funcionaba en tu PC (log de GENESIS); no probado en teléfono |
| `ecos.json` (8 especies con patrones de notas, hábitat, rasgos) | Catálogo de Ecos/criaturas | **Adaptar** | Criaturas y fauna de etapas 5-6; Eco como misterio | Datos |
| `perfiles_planetarios.json`, `elementos_base.json`, `catalogo_materiales.json`, `suelos.json`, `vegetacion.json` | Planetas, elementos, materiales, suelos, flora | **Adaptar** | Química del origen, composición de planetas, superficie (etapa 6) | Datos; revisar con ciencia real |
| `tecnologia.json`, `recetas.json`, `industria.gd` | Árbol de investigación y fabricación | **Archivo** por ahora | Etapas finales (criatura/civilización) | Funcionaba en GENESIS |
| `ciclo_supervivencia.gd` | Día/noche, oxígeno, estrés térmico por planeta | **Reescribir** | Necesidades de la etapa procariota y siguientes (regla: sin oxígeno primero baja la barra de oxígeno) | Funcionaba en GENESIS |
| `derrumbes.gd`, `refugios.gd`, `recoleccion.gd`, `fantasma_construccion.gd`, `prueba_mineria_3d.gd` | Excavación por bloques, derrumbes, refugios, construcción | **Archivo** | Etapa de superficie (6); el usuario no quiere un mundo de cubos tipo Minecraft | Funcionaba en GENESIS |
| `ecos_3d.gd`, `cuaderno.gd`, `interfaz_hud.gd`, `eco_naciente.gd` | Ecos en 3D, cuaderno, HUD, nacimiento del Eco | **Reescribir** (ideas) | Catálogo/diario de especies, mecánica del canto | Funcionaba en GENESIS |
| `principal.gd`, `superficie_planeta.gd`, `nave_jugador.gd`, `fondo_espacial.gd` | Juego 2D de espacio | **Archivo** | Ya no habrá 2D/2.5D en el producto final | — |
| `cispph_control_parqueaderos.gd`, `terminal_expediciones.gd` | Demostración del proyecto universitario CISPPH | **Archivo** (aparte) | No es parte de Ecos | — |
| Registro maestro 001-023, conceptos, bitácora | Historia, decisiones y visión | **Conservar** | Fuente para la historia y las reglas de diseño | Documentos |

## EON (proyecto actual: 40 scripts GDScript, 7 suites de pruebas, 7 audios .ogg, 15 documentos)
| Recurso | Veredicto | Estado |
|---|---|---|
| `Universo`, `Ciencia` | **Conservar** | Probado |
| `Ajustes` + etapas autocurativas | **Conservar** | Probado; teléfono |
| `Cargador`, aviso, carga, menú | **Conservar** | Teléfono |
| `Criatura`, `Genoma` | **Conservar** | Probado; teléfono (versión v2) |
| `PlanetaProc` + laboratorio | **Conservar** y mejorar (costas facetadas, LOD) | Probado; no probado en teléfono |
| `MundoMicro`, `SimCelula`, `DecoradoMicro` | **Conservar** como base de la entrada 008 | Probado; no probado en teléfono |
| `Escala`, `Etapas`, `Partida` v2, `Pausa`, `Version` | **Conservar** | Probado; no probado en teléfono |
| `cinematica_inicio` | **Adaptar** (rehacer en ORIGIN 002) | Probado en escritorio |
| Superficie (`mundo_jugable`, `jugador`, `terreno`) | **Archivo activo** (prototipo etapa 6) | Probado |
| Célula SDF, origen 2D | **Archivo** (`archivo/EON/`) | Descartadas |
| 7 audios .ogg | **Adaptar/revisar** | Nunca escuchados por mí |

## Repositorios investigados (EON 011)
Ninguno copiado todavía. Se integrarán en ORIGIN 002 (planeta/LOD/galaxia) tras verificar licencia, funcionamiento en Compatibility y coste en el teléfono. Detalle: `ESTUDIO_REPOSITORIOS.md`, `CREDITOS.md`.

## Lo que no he podido verificar
- No existe en mis archivos nada de GENESIS posterior a la Entrada 023.
- Las afirmaciones "funcionaba en GENESIS" vienen del registro y de tu registro de consola de la Entrada 015; yo no he ejecutado ese proyecto aquí.


## Referencias de integración — 27-dic-2026

- N1/Thrive: commit `ed660b10c9b0a54e4ac6a5457e7e685297f3b273`, 246 archivos C# de bibliotecas MIT en `juego/EquipoSinNombre/`. Mantener como referencia de herramientas/validación; no se integran al runtime por defecto.
- Spore: repositorio privado con 49.996 recursos (~102,7 MiB); estudiar por familias usando `ESTUDIO_REFERENCIAS_SPORE_POR_SISTEMAS.md`. No copiar ni redistribuir recursos propietarios.
- El material antiguo de prototipos 2D, voxel y superficie se conserva como referencia o prototipo archivado; no sustituye la arquitectura 3D actual ni se activa sin un hito y prueba.


## Auditoría de recursos pesados — 27-dic-2026

La auditoría `docs/auditorias/AUDITORIA_RECURSOS_PESADOS_Y_REFERENCIAS_2026-12-27.md` identifica las dependencias activas y los recursos de referencia. Se mantienen los OGG `sting_salto`, `ambiente_origen`, `tema_cinematica`, `eco_recogido` y `baliza_eco`, además de la fuente HUD. Se excluyen del escaneo Godot siete carpetas sin referencias encontradas: `public`, `images`, `sounds`, `textures`, `materials`, `props`, `resources`.

La familia Planet LOD queda conservada en `juego/referencias_externas/planet_lod/` y no forma parte del runtime. Los recursos de audio MP3/OGG sin referencia se mantienen pendientes de revisión de procedencia/licencia.

## Aclaración del PO: las capacidades históricas no se descartan — 27-dic-2026

Los veredictos históricos **Archivo** y **Reescribir** no significan perder la función. Describen que el prototipo antiguo no necesariamente debe ejecutarse tal cual. Sus capacidades se preservan y se modernizan para la fase correcta:

- Navegación espacial, descubrimiento y control: portado a la experiencia 3D correspondiente.
- Supervivencia, oxígeno, temperatura y ciclos: rehacer como sistemas ambientales dependientes de biología y planeta.
- Recolección, minería, refugios, construcción y terreno editable: portar a la fase de superficie con geometría continua y estética original, no con bloques de Minecraft.
- Ecos, canto, nacimiento, cuaderno y catálogo de especies: conectar a la narrativa del Eco, bestiario, linajes y ecología.
- Tecnología, recetas e industria: conservar para civilización/progresión avanzada.
- Datos de química, planetas, materiales, suelos y vegetación: modernizar, validar científicamente y conectar con generación de mundos/biomas.

No todo tiene que aparecer en ORIGIN 001/010A. La etapa destino debe respetarse, pero cada capacidad útil debe tener un hito de portado, implementación equivalente o sustitución explícita. Ver [Plan de integración total](PLAN_INTEGRACION_TOTAL_CAPACIDADES_Y_RECURSOS.md).


## Recursos licenciados integrados en rutas activas — 28-dic-2026

- Blue Marble NASA: `juego/recursos_planetarios/blue_marble_nasa.webp`, preset opcional en PlanetaProc; CI 52191907315 success.
- Siete HDRI Qwantani Poly Haven CC0: `juego/recursos_planetarios/hdri/`, ambiente de superficie y selección solar, radiancia 64 y fallback; CI 52192783604 success.
- Cinco materiales PBR de arquitectura Poly Haven CC0: `juego/recursos_materiales/arquitectura/`, quince mapas y tres variantes de calidad; laboratorio validado en CI 52195496972 success.
- Las segundas rutas bajo `juego/public/hdri/`, `juego/public/textures/` y `juego/public/space/earth.webp` se retiran solo después de comprobar que los mismos blobs y créditos existen en rutas activas; historial Git conserva la procedencia.
- Pendiente: conectar PBR al sistema de construcción/refugios y prueba visual en PC/Moto G54.
