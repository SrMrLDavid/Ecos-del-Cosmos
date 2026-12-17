# Tareas, problemas y riesgos (F)

Actualizado: 2026-12-17. Prioridad: P0 bloquea / P1 siguiente / P2 después. **«Dueño sugerido» es una propuesta; nada está asignado hasta que el PO lo revise** (ver `COORDINACION.md → Propuesta inicial de reparto`).

## Plan ya aprobado: ORIGIN 001 (detalle y criterios en `ORIGIN_001.md`)
| Id | Tarea | Prio | Depende de | Riesgo principal | Dueño sugerido |
|---|---|---|---|---|---|
| T-003 | Entrada 003 Núcleo (bus de eventos, registro de acciones, uso de `Escala`/`Etapas`) | P1 | 002 ✔ | Bajo | Claude |
| T-DB2 | Compilación DB #2 + línea base de rendimiento en Moto g54 | P1 | T-003 | Medición real solo la puede hacer el PO | Claude construye, PO mide |
| T-004 | Plataforma (entrada única, táctil, UI adaptable) | P1 | T-003 | Android no probado | Claude; prueba PO |
| T-005 | Persistencia (3 ranuras, exportar/importar) | P1 | T-003 | Bajo | Claude |
| T-006 | Navegación y menús | P2 | T-004, T-005 | Botón atrás de Android | Claude; prueba PO |
| T-007 | Audio (buses, ambiente por hábitat) | P1 | T-003, T-004 | Nadie ha oído el audio generado | Claude + ChatGPT (investigación), **escucha: PO** |
| T-008 | Narrativa y cinemáticas como datos | P2 | T-003, T-007 | — | Claude; guion: ChatGPT/PO |
| T-009 | Escalas y transiciones (7 niveles, hábitat desde el sitio) | P1 | T-003, T-008 | Memoria y rendimiento | Claude |
| T-010 | Mundo celular (5 hábitats con mecánica) | P1 | 002, 003, 007, 009 | Ciencia: validar supuestos | Claude; revisión científica: ChatGPT |
| T-011 | Célula y etapa (mecanismos, partes, descendencia) | P1 | T-010, T-007 | Complejidad | Claude |
| T-012 | Editor de criatura (concepto aprobado, D-23) | P1 | T-011, T-004 | Rendimiento del remodelado en el Moto g54; táctil; equilibrio | Claude; ciencia de partes: ChatGPT; prueba PO |
| T-013 | Integración y pruebas (bot de punta a punta) | P1 | todas | — | Claude |
| T-014 | Validación y cierre en PC + Moto g54 | P0 al final | T-013 | Solo el PO puede cerrar | PO decide |

## Documental y de coordinación (tarea independiente, en curso)
| Id | Tarea | Estado |
|---|---|---|
| T-D1 | Sistema de memoria A-G, historia, guía ChatGPT | Hecho en rama `docs/memoria-y-coordinacion`; pendiente de revisión del PO |
| T-D2 | Verificar si Claude puede crear Issues/etiquetas por la API de GitHub | Ver `COORDINACION.md` (resultado de la prueba) |
| T-D3 | Confirmar con el PO: nomenclatura EON, C-04, C-08 | **Hecho** (12-dic 22:38); aplicado en `HISTORIA.md`. Falta: archivar la evidencia de las pruebas en el Moto g54 (C-08) cuando el PO la recupere |
| T-D5 | Prueba controlada de escritura de ChatGPT en rama `chatgpt/prueba-escritura` | **Autorizada por el PO (2026-12-13)**; la ejecuta ChatGPT por su cuenta; sin ejecutar todavía (ver `COORDINACION.md`) |
| T-D6 | Decidir visibilidad del repositorio | Pendiente del PO (`COORDINACION.md`) |
| T-D4 | Unificar `PROGRESO.md` raíz y `docs/PROGRESO.md` | Propuesta; no se hace sin aprobación |

## Investigación y revisión (candidatas para ChatGPT; **no tocan `juego/`** ni la programación de Claude)
Entrega: informe con referencias, por el PO o por PR en una rama `chatgpt/…` (solo si su prueba de escritura lo confirma). Ruta sugerida del informe: `docs/reportes/AAAA-MM-DD_<id>.md`.
| Id | Tarea | Prioridad / por qué | Puede empezar |
|---|---|---|---|
| R-02 | Atmósfera y química primordiales por tipo de planeta y hábitat (corrige `buscar_mundo_inicial`) | **P1: bloquea ORIGIN001-E009** | ChatGPT, ya |
| R-01 | Revisar la ciencia de `DISENO_PROTOCELULA.md §13` (establecido vs hipótesis) con fuentes | **P1: bloquea E010/E011** | ChatGPT, ya |
| R-04 | Audio: síntesis procedural vs muestras, ambientes por hábitat, licencias | P1: antes de E007 | ChatGPT, ya |
| R-03 | Revisión de código de `scripts/etapas/celula/` y `nucleo/` (solo lectura) | P2 | ChatGPT, ya (sobre `main`) |
| R-05 | Revisión de los documentos de diseño: huecos y contradicciones | P2 | ChatGPT, ya |
| R-08 | Validar `CONTENIDO_CIENTIFICO.md` §1 (componentes del universo) | P2 | ChatGPT, ya |
| R-10 | Validar §2 y §4 (objetos estelares, fenómenos energéticos) | P3 | ChatGPT, ya |
| R-11 | Validar §3, §5, §6 (estructuras, partículas, cuerpos menores) | P3 | ChatGPT, ya |
| R-12 | Validar §7 y §8 (Luna, Big Bang a Tierra habitable) | P2: alimenta la versión 002 | ChatGPT, ya |
| R-13 | Validar §9 a §11 (abiogénesis, procariotas, Gran Oxidación) | P1: solapa con R-01/R-02 | ChatGPT, ya |
| R-14 | Validar §12 y §13 (eucariotas, multicelularidad, Cámbrico) | P3: versiones 003-004 | ChatGPT, ya |
| R-09 | Licencia de **resultados** de TripoSR/TRELLIS/InstantMesh y licencias de U²-Net, IS-Net, BiRefNet | P2: antes de usar cualquier salida | ChatGPT o Claude, ya |
| R-15 | Leer la documentación de Godot de animación y partículas y confirmar/corregir `RECURSOS_EXTERNOS.md §4c` | P2 | ChatGPT, ya |
| R-16 | Verificar licencias de Material Maker, Instant Meshes, Rigify y aclarar IA de imagen local | P3 | ChatGPT, ya |
| R-17 | Propuestas de mecánicas derivadas del contenido ya validado | P3: **después** de R-08..R-14 | ChatGPT, tras validación |
| R-06/R-07 | Herramientas externas: estado en `RECURSOS_EXTERNOS.md` | Hecho en parte; R-07 sigue pendiente (Tripo de pago descartado por ahora) | — |
| R-18 | Prueba comparativa de quitafondos (`RECURSOS_EXTERNOS.md §4d`) | P2 | **Necesita la muestra del PO**; Canva lo opera el PO |

## Tareas nuevas del 2026-12-14 (reparto ampliado)
| Id | Tarea | Prioridad | Responsable | Estado |
|---|---|---|---|---|
| T-REV-005A | Corregir hallazgos de la revisión 005A y PR #7 en E005 | P1 | Claude | **Hecho en la rama `claude/origin001-e005` (Build #5), probado solo en PC headless** |
| T-CIENCIA | Decidir cómo se presentan fagocitosis/seudópodos/cilios en la protocélula y la atmósfera primitiva anóxica antes de 009/010/011 (R-01, R-02) | P1 | **PO decide**; ChatGPT aporta fuentes; Claude implementa después | Abierta |
| R-19 | Investigación y documentación permanentes con etiquetas [R]/[H]/[X]/[F] (`PLAN_REVISION_CHATGPT_CICLICA.md §5`) | Permanente | ChatGPT | En curso |
| R-20 | Revisión complementaria **010A** al cerrar la entrada 010 | P2 | ChatGPT; Claude revisa y ejecuta Godot | Espera a la 010 |
| R-21 | Leer los registros y documentos del ZIP de entradas antiguas y pasar las ideas del PO a `IDEAS.md` (el PO se los entrega) | P3 | ChatGPT | Espera el material del PO |
| T-ANTIGUOS | Extraer pieza por pieza lo reutilizable del ZIP antiguo (con prueba y procedencia) | P3 | Claude, **solo si el PO lo pide** | Sin empezar |
| T-CONF | Confirmar el cuadro de zonas del reparto ampliado | P1 | PO | Pendiente |

## Quién puede empezar qué (división inicial del PO, 2026-12-13; punto de partida, no definitiva)
**Exclusivo de Claude (implementación; requiere escribir y ejecutar Godot):** ORIGIN001-E005 a E014 (E003 y E004 hechas en PC, en PR borrador) y todo cambio en `juego/`, compilaciones DB y ZIP, pruebas automáticas, correcciones de código. ChatGPT **revisa**, no implementa. Sin entrada en curso: la siguiente (E005) empieza cuando el PO lo indique.
**Puede empezar ya, sin aprobación adicional:** Claude, E003; ChatGPT, las tareas R marcadas «ya»; ambos, la prueba de escritura **por separado** (Claude ya hizo la suya; ChatGPT hará la suya sin coincidir con trabajo de Claude).
**Necesitan aprobación del PO antes de empezar:** cambiar visibilidad o configuración del repositorio; pagar, instalar o conectar cualquier herramienta; usar en el juego cualquier recurso externo; decisiones de licencia (p. ej. excluir Hunyuan3D por la UE/UK); integrar cualquier PR en `main`; cambiar la visión o el alcance de ORIGIN 001; empezar T-007/T-008 si hay dudas de reparto de audio y guion.
**Necesitan al PO como persona:** pruebas en Godot y en el Moto g54, escuchar el audio, juicio visual, muestra para el quitafondos, especificaciones del otro equipo.
**Sin asignar aún:** T-007 (audio: programación por Claude, investigación por ChatGPT, escucha por el PO) y T-008 (guion).

## Necesitan al PO
Pruebas en el Moto g54 (rendimiento, cierres, botón atrás), **escuchar el audio**, juicio visual, aprobar el reparto, decidir gasto o cuentas en herramientas externas, aprobar la integración a `main`, y la lista de verificación de cierre.

## Riesgos transversales
1. Sin medición real en el teléfono, el rendimiento es una suposición. 2. Repositorio público: nada de claves ni datos personales. 3. Dos IA editando a la vez: ver reglas de bloqueo. 4. Que la documentación se vuelva el producto: se mantiene corta y se actualiza solo con cambios reales.

## Derivadas de las decisiones del PO (16-dic) — propuestas, nada asignado
| Id | Tarea | Estado |
|---|---|---|
| T-DEC-01 | Revisión de ChatGPT sobre protocélula estilizada, editor, muerte, hábitats y herencia | Pedida por el PO; pendiente |
| T-DEC-02 | PO decide reglas de muerte/linaje (propuesta R0–R6) | Pendiente del PO |
| T-DEC-03 | PO revisa guion v1 de E008 (6 preguntas) | Pendiente del PO |
| T-DEC-04 | PO decide microbio sensorial (ampliación de alcance) | Pendiente del PO |
| T-DEC-05 | Actualizar `DISENO_PROTOCELULA.md`: «te sigue»→cohesión débil; catálogo de partes sin flagelo/cilios/boca iniciales; luz: percibir ≠ nutrirse | Propuesto; no hecho |
| T-DEC-06 | PO escucha muestras a nivel real y califica | Pendiente del PO |
| T-DEC-07 | Gotas atmosféricas: fijar etiquetas físico/hipótesis/ficción en una sola tabla (ChatGPT) | Pendiente |


## Preparación documental previa a ORIGIN 001 E010 v2 (2026-12-17)

| Id | Tarea | Responsable | Estado |
|---|---|---|---|
| T-DEC-01 | Revisión científica/técnica de E010p, protocélula estilizada, herencia, linaje y cinco hábitats | ChatGPT | **Entregada en PR #32**; revisión de Claude y PO pendiente |
| T-DEC-02 | Revisar reglas R0–R6 de muerte, descendencia, recurso ADN, dormancia y extinción | ChatGPT propone; PO decide; Claude revisa arquitectura | **Versión 2 propuesta en PR #32**; aprobación pendiente |
| T-DEC-03 | Preparar guion E008 v2 con misterio del Eco y continuidad al control | ChatGPT propone; PO decide | **Propuesta en PR #32**; aprobación pendiente |
| T-DEC-04 | Microbio sensorial acotado | Claude implementa tras autorización del PO; ChatGPT revisa | **Implementado en PR #31 borrador** según Claude; pendiente regenerar caché/importación y repetir pruebas; no Moto G54 ni validación manual |
| T-DEC-05 | Armonizar `DISENO_PROTOCELULA.md` con la decisión del PO: mecanismos complejos aparecen por evolución; percibir luz ≠ fototrofia | Claude tras revisión documental; PO valida | Hallazgos documentados en PR #32; cambios al archivo de diseño pendientes |
| T-DEC-06 | Escuchar y aprobar audio Build #8 | PO | Pendiente; el PO pide además mayor variedad sonora |
| T-DEC-07 | Unificar clasificación físico/hipótesis/extrapolación/ficción de gotas y hábitats | ChatGPT documenta; Claude armoniza archivos; PO valida | Clasificación propuesta en PR #32; armonización pendiente |
| T-DEC-08 | Definir una paleta sonora original por hábitat/función y reglas de procedencia | ChatGPT propone; Claude/audio implementa; PO escucha | Propuesta en PR #32; pendiente revisión |
| T-DEC-09 | Definir dirección artística artesanal para juego, menús, HUD y cinemáticas | ChatGPT documenta; PO decide | Propuesta en PR #32; pendiente revisión |
| T-DEC-10 | Preparar ORIGIN 001 E010 v2 usando decisiones y documentos del PR #32 | Claude | **No iniciar hasta indicación expresa del PO** |
| T-DEC-11 | Cambios de código/recursos de ChatGPT tras E010 v2 | ChatGPT; Claude revisa y prueba; PO valida | **Bloqueado hasta que el PO declare expresamente el turno de ChatGPT** |

**Regla de secuencia del PO:** completar documentación → PO indica a Claude preparar E010 v2 con esa documentación → tras entregar/revisar E010 v2, el PO declara expresamente el turno de código de ChatGPT. No modificar `juego/` antes de esa declaración.


## Referencias Spore P1/P2 — inventario y adaptación independiente (2026-12-17)

| Id | Tarea | Responsable | Estado |
|---|---|---|---|
| R-23 | Inventariar los ZIP P1/P2, hashes, categorías, licencias/riesgos, scripts auxiliares y posibles líneas de investigación | ChatGPT | **Entregado en PR #33**; no se copian activos |
| R-24 | Diseñar una arquitectura propia para editor modular, anatomía procedural, animación, efectos y catálogo visual | ChatGPT propone; Claude/PO revisan | **Propuesta entregada en PR #33**; pendiente revisión |
| T-ARCH-01 | Prototipo de un generador anatómico original basado en curvas y perfiles propios | ChatGPT solo tras turno expreso; Claude revisa/prueba | **Bloqueado hasta que el PO declare el turno de código de ChatGPT** |
| T-ARCH-02 | Diseño de piezas/organismos originales a partir de briefs funcionales y biológicos, sin editar activos de Spore | ChatGPT propone; PO aprueba | En backlog; no se han generado recursos |
| T-ARCH-03 | Diseñar recetas propias de efectos, animaciones y UI data-driven para Godot | ChatGPT documenta; Claude implementa cuando corresponda | Propuesta inicial en PR #33 |
| T-ARCH-04 | Evaluar integración de modelos originales en GLB/glTF, materiales y animaciones con límites para Compatibility/Moto G54 | ChatGPT investiga; Claude prueba; PO mide en dispositivos | Pendiente |

**Restricciones:** los ZIP originales no se suben a GitHub. No se portan líneas de los tres scripts Python ni datos .mcl; se reescriben herramientas independientes solo desde requisitos propios y algoritmos matemáticos generales. No se modifican imágenes del juego de referencia para disimular su origen. Los nuevos recursos deben ser originales o tener licencia comprobada.

**Secuencia de trabajo:** Claude está preparando ORIGIN 001 E010 v2. ChatGPT continúa solo con investigación y documentación mientras Claude trabaja. La implementación de T-ARCH-01 y otros cambios en `juego/` solo puede empezar después de que el PO entregue el turno de código a ChatGPT.

## Directriz ampliada del PO sobre referencias P1/P2 (2026-12-17)

| Id | Tarea | Responsable | Estado |
|---|---|---|---|
| R-25 | Analizar por lotes las familias de imágenes, botones, escenas, modelos, animaciones, shaders, efectos, scripts y UI de P1/P2; registrar función y utilidad para Ecos del Cosmos | ChatGPT | En curso; el inventario inicial está en PR #33, falta análisis temático por lotes |
| R-26 | Crear briefs y diseños originales para evolución, editor, anatomía, menús, escenas, cinemáticas y sistemas futuros a partir de especificaciones independientes | ChatGPT propone; PO decide | En curso documental; sin recursos generados ni código implementado |
| R-27 | Auditar individualmente la procedencia/licencia de scripts o recursos de terceros dentro de los ZIP cuando se proponga su reutilización | ChatGPT | Parcial: los tres scripts Python no tienen cabecera de licencia identificable; revisión más profunda pendiente |

**Directriz del PO:** aprovechar activamente el contenido como material de estudio, no dejarlo intacto. El proceso debe culminar en sistemas y recursos diferentes y propios. No basta con recolorear, deformar o cambiar proporciones de un asset protegido. Los ZIP originales no se guardan en el repo público; sí se guardan manifests, hashes, análisis, especificaciones y los recursos nuevos con procedencia/licencia clara.

**Cadencia:** no se afirma que todos los 49.994 recursos estén ya revisados. El análisis se realiza por lotes y se prioriza lo que ayuda a las carencias actuales, sin detener el trabajo oficial de Claude en E010 v2.