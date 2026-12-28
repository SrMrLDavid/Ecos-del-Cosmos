<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/INVENTARIO_RECURSOS.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 08f7fe4617372a1090f116db6e575c027a8cb8b8. Copia preservada sin cambiar su estado de autoridad. -->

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

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.


## Referencias Spore privadas — regla de separación y oportunidades (26-dic-2026)

El repositorio privado `ArchivosUtilesDeSporeParaEcosDelCosmos` se mantiene como biblioteca de consulta, no como dependencia del juego. La revisión de sus ramas y muestras confirma recursos estructurados para editor celular/criatura, rigblocks, anatomía, gait, animación, efectos, miniaturas, UI, mapas de piel y audio. Los hallazgos funcionales se trasladan a especificaciones y reconstrucciones originales; no se copian assets, modelos, texturas, animaciones, audio ni código propietario.

La integración de conocimiento queda enlazada en [auditoría de editor, órbitas, cataclismos, linajes y referencias Spore](auditorias/AUDITORIA_INTEGRACION_EDITOR_ORBITAS_CATACLISMOS_LINAJES_Y_REFERENCIAS_SPORE_2026-12-26.md) y en [Colmena §14.139](COLMENA.md).

**Importante:** no hay todavía un editor anatómico integrado en el juego. Los botones actuales aplican partes automáticamente. Las referencias privadas ayudan a especificar el futuro editor, pero no equivalen a implementación.
