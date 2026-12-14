# Ideas y propuestas (D)

Ciclo de vida: **propuesta → en evaluación → decisión aprobada → en desarrollo → implementada → probada → integrada**, o **descartada / aplazada**.
Reglas: una idea no es una función. «Probada» exige constancia de ejecución (quién y dónde). Cada idea lleva procedencia. Aquí solo se sembraron ideas que están **dichas por el PO en esta sesión** o escritas en un documento citado; no se inventaron.
Fecha de siembra: 2026-12-12.

| Id | Idea | Estado | Procedencia / contexto | Relaciones |
|---|---|---|---|---|
| I-001 | Un solo juego 3D continuo del cosmos a la célula, sin «menús» entre escalas | Decisión aprobada | PO, 12-dic (continuidad) | `DISENO_CONTINUIDAD_ESCALAS.md`, ORIGIN001-E009 |
| I-002 | Siete niveles de descenso con representación funcional en ORIGIN 001 y simulación avanzada (acreción, colisiones, LOD) en ORIGIN 002 | Decisión aprobada | PO, 12-dic 10:48 | `ORIGIN_001.md` |
| I-003 | Las adaptaciones cambian la función real del organismo (alimentación, movimiento, energía, resistencia), con base científica y distinción hipótesis/establecido | Decisión aprobada | PO, 12-dic 10:48 | `DISENO_PROTOCELULA.md` §7b, §13 |
| I-004 | Las diferencias entre hábitats se integran con los sistemas generales del organismo | Decisión aprobada | PO, 12-dic 10:48 | `DISENO_PROTOCELULA.md` §7c |
| I-005 | Medir las técnicas visuales en el Moto g54 antes de adoptarlas | Decisión aprobada | PO, 12-dic 10:48 | `CALIDAD_VISUAL_Y_RENDIMIENTO.md` |
| I-006 | Aspecto cercano a UE5/Unity 6 adaptado a hardware modesto | Propuesta del PO (objetivo, no demostrado) | PO, descripción inicial | `CONTEXTO_MAESTRO.md` |
| I-007 | Portar el juego a Roblox más adelante | Aplazada (sin fecha) | PO, descripción inicial | Núcleo en GDScript portable (`AUDITORIA.md`) |
| I-008 | Sonido como pilar | Decisión aprobada (principio) | PO | ORIGIN001-E007 |
| I-009 | Reutilizar sistemas de GENESIS (audio por notas, catálogos JSON, ciclo de supervivencia, derrumbes) tras revisar función, compatibilidad, calidad y licencia | En evaluación | PO, 12-dic 01:50; candidatos en `INVENTARIO_RECURSOS.md` | `HISTORIA.md` §4 |
| I-010 | Colaboración Claude + ChatGPT mediante GitHub con registro compartido | Decisión aprobada (procedimiento de ramas/PR/etiquetas); la escritura de ChatGPT sigue **sin validar** | PO, 12-dic 15:21 y 16:57 | `COORDINACION.md` |
| I-011 | Evaluar ForgeGUI como herramienta de recursos visuales (no como sustituto del motor) | En evaluación (investigada con fuentes de terceros; sin fuente oficial) | PO, 12-dic 15:21 | `RECURSOS_EXTERNOS.md` |
| I-012 | Evaluar Canva, Tripo Studio, Mixamo, Blender, alternativas gratuitas, herramientas de audio, automatización y otras IA especializadas, y un flujo completo de producción de modelos y animaciones | En evaluación (investigada en `RECURSOS_EXTERNOS.md`; **nada aprobado ni implementado**) | PO, 12-dic 16:57 | `RECURSOS_EXTERNOS.md` |
| I-013 | Ideas de GENESIS aún no recuperadas: inteligencia social y aliados, lenguaje acústico, geometría planetaria variable, dirección retro/dreamcore/liminal | Propuesta (históricas, no probadas en ORIGIN) | Registro GENESIS secciones 28, 15 | `archivo/GENESIS/documentos/` |
| I-014 | Contenido científico del PO (componentes del universo, objetos estelares, estructuras, fenómenos, partículas, cuerpos menores, Luna, evolución cósmica, abiogénesis, procariotas, Gran Oxidación, eucariotas, multicelularidad, Cámbrico) como material de diseño | Propuesta registrada; **validación científica pendiente** (R-08 a R-14) | PO, 13-dic 00:05 | `CONTENIDO_CIENTIFICO.md`, `HOJA_DE_RUTA.md` |
| I-015 | Mecánicas M-01 a M-04: progresión energética, endosimbiosis como asimilación, evolución de la locomoción, cambios de anatomía/metabolismo/conducta | Propuesta (parte ya diseñada para 001; el resto para 003+) | PO, 13-dic 00:05 | `CONTENIDO_CIENTIFICO.md §14`, `DISENO_PROTOCELULA.md` |
| I-016 | Flujo profesional 100 % gratuito/open source con licencias claras y calidad alta (concepto → optimización → Godot) | Decisión aprobada como prioridad; **flujo en investigación, nada probado** | PO, 13-dic | `RECURSOS_EXTERNOS.md §4b` |
| I-017 | Animar cada parte del juego por el método adecuado (código, shader, AnimationPlayer/Tree, procedural, herramienta externa) | En evaluación | PO, 13-dic | `RECURSOS_EXTERNOS.md §4c` |
| I-018 | Prueba comparativa de quitafondos (Canva gratis vs GIMP, Krita, Photopea, rembg) | Autorizada, no ejecutada | PO, 13-dic | `RECURSOS_EXTERNOS.md §4d` |
| I-019 | **Editor de criatura inmersivo y libre**: el jugador moldea la forma de la célula a gusto y coloca partes donde quiera, limitado por el **ADN disponible** (presupuesto), al estilo del editor de Spore pero más avanzado y cómodo, como lo hace el mod «Dark Injection» de Spore. Reemplaza la idea de «elegir adaptación de un menú». | Propuesta; **el PO no está convencido del sistema actual de partes** y dijo que le parece bien la idea de Claude. **Concepto APROBADO por el PO el 13-dic** (`DISENO_EDITOR_CRIATURA.md`); sin implementar; falta decidir ubicación en la estructura (A/B/C). Requiere decisión antes de E011 | PO, 13-dic | `DISENO_PROTOCELULA.md §7`, ORIGIN001-E010/E011, `NECESIDADES_CELULARES.md`; relacionada con I-017 |
| I-020 | Referencias de estudio: Thrive (Revolutionary Games, Godot + C#, repositorio con archivos de licencia GPL: **solo diseño/estudio, no copiar código** sin decidir la licencia del juego) y la página «Artificial Evolution» (maitham16.github.io; **no se pudo leer**, pendiente que el PO diga qué le sirve de ahí). Dato verificado de la wiki de Thrive: su editor da 100 puntos de mutación por sesión y cada cambio (poner, mejorar o quitar un organelo) cuesta puntos. | Propuesta; estudio pendiente (R-16 para licencias) | PO, 13-dic | `ESTUDIO_REPOSITORIOS.md`, I-019 |

| I-021 | Catástrofes naturales de distinta escala: terremotos, lluvias de meteoros e impactos, ciclones, maremotos/tsunamis y fenómenos geológicos, atmosféricos y oceánicos relacionados. La representación debe corresponder a lo que una criatura puede percibir en su etapa. | Dirección futura aceptada por el PO; no implementada ni asignada a una entrada oficial | PO, 14-dic-2026; desarrollada en 005D y 005E | `docs/propuestas/005D-catalogo-biota-alimentos-y-ecosistemas-tempranos.md`, `docs/propuestas/005E-direccion-visual-menus-hud-y-animacion.md` |
| I-022 | Extender la escala de acontecimientos a fenómenos estelares, galácticos e incluso cosmológicos/universales cuando existan etapas de exploración espacial avanzada. | Visión futura aceptada por el PO; sin etapa oficial ni mecánica definida | PO, 14-dic-2026 | 005E §8.3; `docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md` |
| I-023 | Desarrollar especies inteligentes/sapientes capaces de formar grupos o tribus, utilizar y fabricar objetos, construir refugios/casas, desarrollar tecnología y naves y explorar el espacio; no tienen que ser humanoides ni seguir una anatomía terrestre. | Visión de largo plazo del PO; vocabulario y progresión pendientes de diseño | PO, 14-dic-2026 | 005E §8.2; `docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md` |
| I-024 | Registrar en GitHub toda idea, investigación útil, búsqueda, cambio, prueba y decisión relevante de PO, Claude y ChatGPT, con procedencia, fuentes, responsable, estado y enlaces a rama/commit/PR. | Directriz de trazabilidad aprobada por el PO; procedimiento documental iniciado | PO, 14-dic-2026 | `docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md`, 005F |

## Historial de cambios

- **2026-12-14:** se añaden I-021 a I-024 con procedencia del PO y enlaces a las propuestas 005D–005F. No se modifican ni eliminan las entradas I-001 a I-020.


Para añadir una idea: nueva fila con Id siguiente, estado «propuesta», quién la dijo, contexto y relaciones. Cambiar el estado solo con evidencia.
