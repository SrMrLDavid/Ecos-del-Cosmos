# Reconstrucción 43 — trazabilidad 005A–005F y preparación de capacidades 001–009

**Fuente histórica:** Texto pegado.txt, consolidaciones tercera y sexta (líneas 1790 y 1793), cotejadas con PR #14 y PR #68.  
**Fecha de cotejo:** 29-dic-2026.  
**Naturaleza:** reconciliación documental de decisiones, arquitectura y preparación de capacidades. No es una aprobación de diseño ni certifica ejecución en Godot.  
**Rama:** `archivo/bitacora-maestra-2026-12-28`.

## 1. Hallazgo principal

La tercera y sexta consolidación conectan dos líneas que deben conservarse diferenciadas:

1. **005A–005F:** investigación, especificación y trazabilidad de biología, hábitats, ecosistemas, UI, semillas y rendimiento.
2. **Preparación de capacidades 001–009:** contratos originales y datos declarativos creados posteriormente para ampliar capacidades de Ecos sin conectarlos todavía al runtime.

La PR #68 es el puente documental/técnico entre ambas líneas, pero no convierte los sistemas propuestos en funciones jugables ni sustituye las decisiones R-01/R-02 del PO.

## 2. Línea histórica 005A–005F

| PR | Subentrada | Alcance registrado |
|---|---|---|
| #8 | 005A | Auditoría visual y protocolo de investigación/trabajo. |
| #10 | 005B | Ciencia de protocélulas y evolución. |
| #11 | 005C | Atlas de cinco hábitats, con identidad ambiental y biológica diferenciada. |
| #12 | 005D | Biota, recursos prebióticos, metabolismo y ecosistemas. |
| #13 | 005E | Menús, HUD, dirección visual y experiencia. |
| #14 | 005F | Semillas jerárquicas, rendimiento y trazabilidad. |
| #9 | Plan | Plan de trabajo relacionado con la serie. |

La bitácora describe estas PR como líneas independientes de preparación/documentación. No se debe asumir que su estado histórico coincide con el estado vivo actual ni fusionar sus contenidos por compartir temática.

### 005F — semillas y rendimiento

La arquitectura histórica describe:

- Semilla raíz y subsemillas independientes para sistemas, estrellas, planetas, hábitats, especies y ecosistemas.
- Coherencia planetaria entre estrella, órbita, gravedad, atmósfera, geología y agua.
- Coherencia biológica entre organismo, recursos, metabolismo, tolerancias y condiciones ambientales.
- Simulación detallada cerca del jugador y agregada a distancia, con presupuestos que deben medirse en Moto G54 y PC modesto.
- Conservación de la línea histórica de galaxia base fija y semilla que selecciona/genera elementos posteriores; no cambiarla solo por una preferencia de implementación.
- Versionado del generador para proteger la reproducibilidad de semillas frente a cambios futuros del algoritmo.
- Selección de técnicas de instanciación/LOD según perfil; MultiMesh no es automáticamente superior porque puede limitar el culling individual.

### Trazabilidad 005A–005F

El protocolo pide registrar por actividad: idea y autoría; fecha y estado; motivo y relación con la idea original; recomendación y responsable; consulta literal recuperable; fuente, fecha y limitaciones; código, rama, commit y archivos; pruebas, entorno, resultados y fallos; build; y aprobación/aceptación.

La tercera consolidación advierte que no todas las consultas exactas de 005A–005E quedaron recuperables. No se deben inventar. Desde 005F se solicita conservar literalmente las consultas útiles cuando estén disponibles.

## 3. PR #68 — estado vivo consultado

Al cotejar la sexta consolidación con GitHub el 29-dic-2026, PR #68 aparecía:

- **Abierta, en borrador y sin fusionar.**
- Base: `main`.
- Rama: `preparacion/integracion-capacidades-v1`.
- **58 archivos y 9 lotes** según la descripción y lista de archivos de la PR.
- Objetivo: preparar contratos originales y datos compartidos fuera de `juego/`, sin conectarlos todavía al runtime.
- La PR indicaba JSON parseados y referencias declarativas comprobadas; el parseo/ejecución de GDScript con Godot 4.7.2 seguía pendiente.

Referencia: [PR #68 — Preparación de integración 001](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/68).

## 4. Mapa de los nueve lotes

| Lote | Capacidad preparada | Alcance y límite |
|---|---|---|
| 001 | Anatomía y presentación | Contratos de rasgos anatómicos, eventos semánticos, clips, perfiles de materiales orgánicos y presupuesto de presentación. No sustituye Genoma, Criatura, Eventos, Sintesis, Sonido ni proveedores de materiales existentes. |
| 002 | Eventos, locomoción y arquitectura evolutiva | Adaptador de eventos hacia Eventos/Sonido, contrato y espejo de cuatro perfiles de locomoción y mapa de arquitectura para etapas futuras. Los cuatro perfiles reflejan los datos runtime; no crean una segunda simulación de movimiento. |
| 003 | Materiales biológicos | Adaptador sobre BaseMaterial3D y perfiles de membrana, tejido y mineral poroso. Mantiene separados materiales PBR arquitectónicos, texturas artesanales de UI y materiales de criatura. |
| 004 | Animación y eventos temporales | Evaluador de clips con interpolación escalar/vectorial, valores discretos y eventos temporizados, incluso al cruzar el final de un ciclo. Son contratos y ejemplos, no una animación integrada. |
| 005 | Anatomía modular y compatibilidad | Conectores abstractos, resolvedor por etapa/capacidades/interfaces, siete clases de conectores, matriz de seis partes actuales, ejemplos multicelulares y casos declarativos. |
| 006 | Simetría opcional | Asimetría orgánica, radial, bilateral, rotacional, helicoidal y colonial. No impone simetría por etapa ni genera geometría por sí solo. |
| 007 | Percepción sensorial e intenciones | Estímulos normalizados, perfiles sensoriales, intenciones explicables y selector determinista. Los sensores químicos, térmicos y de resonancia propuestos no se deben presentar como capacidades runtime confirmadas. |
| 008 | Ciclo vital, reproducción y linaje | Contratos de estrategias reproductivas, desarrollo y parentesco; distingue fisión actual de mecanismos propuestos. No añade recombinación, mutación heredable ni guardado de árboles familiares al runtime. |
| 009 | Poblaciones, nichos y LOD ecológico | Perfiles/estados de población y selector de nivel de simulación por relevancia, presupuesto y amenazas. Los perfiles LOD y radios son provisionales, no benchmarkeados. |

### Precisión de hallazgos del lote 005

La revisión de la PR corrige una interpretación anterior: **Criatura sí tiene una rama específica para representar la boca**. La ausencia observada era únicamente una rama geométrica explícita en el recorrido de Genoma.preparar; no se debe describir la boca como inexistente en todo el juego ni corregirla a ciegas.

## 5. Evidencia de runtime que la preparación no debe exagerar

La propia PR #68 y sus comentarios distinguen preparación declarativa de capacidad implementada:

- **Anatomía:** existen catálogo y representación de partes en el runtime; la compatibilidad anatómica general por etapa y conectores sigue siendo preparación.
- **Percepción:** el runtime examinado distingue fotorreceptor, mecanorreceptor y datos ambientales térmicos, además de boca, espinas y entrada de movimiento. No equivale a una percepción completa por múltiples modalidades.
- **Intenciones:** SimCelula recibe la dirección deseada desde fuera; los contratos de intenciones no prueban una IA autónoma.
- **Reproducción:** la ruta actual examinada puede crear dos hijas visuales con el mismo genoma parental. No realiza recombinación ni mutación heredable. Microbios declara que no se reproduce y Partida v2 no conserva identidad individual ni parentesco.
- **Ecología:** MundoMicro calcula flujos/gradientes; SimCelula mantiene 210 moléculas; Microbios crea 3–8 agentes sensoriales que no comen ni se reproducen; habitats.json contiene cinco microhábitats. Esto no constituye todavía una biosfera completa ni una red trófica.
- **Poblaciones:** los cuatro perfiles poblacionales, dos perfiles LOD y diez casos declarativos describen comportamiento esperado; sus umbrales, radios y frecuencias no han sido benchmarkeados en hardware objetivo.

## 6. Validaciones declarativas registradas

Según la descripción y comentarios de PR #68:

- JSON parseados correctamente.
- Cuatro perfiles de locomoción comparados con locomocion.json: cuatro coincidencias y cero discrepancias.
- Tres perfiles de materiales y casos declarativos.
- Cinco casos anatómicos con rasgos/conectores existentes.
- Seis patrones de simetría con casos declarativos.
- Lote 007: cuatro JSON, cinco perfiles sensoriales, cinco ejemplos conductuales y casos de selección/desempate.
- Lote 008: cuatro JSON, ocho estrategias, cuatro perfiles y referencias cruzadas comprobadas; los casos siguen siendo declarativos.
- Lote 009: cuatro JSON, cuatro perfiles poblacionales, dos perfiles LOD y diez casos declarativos.

**No demostrado:** parseo de todos los GDScript con Godot 4.7.2, ejecución de los validadores, integración al runtime, rendimiento en Moto G54/PC antiguo, experiencia visual/auditiva, guardado real ni aceptación manual del PO.

## 7. Relación con la arquitectura de largo plazo

La dirección que conecta 005F con los lotes 001–009 es preparar una arquitectura capaz de servir a microorganismos, criaturas multicelulares, ecosistemas, sociedades y exploración cósmica, sin exigir que todos usen la misma simulación.

Reglas conservadas:

1. Una autoridad por responsabilidad; no duplicar Genoma, locomoción, eventos, audio o bibliotecas de materiales.
2. Contratos comunes solo donde la abstracción sea válida; física y simulaciones especializadas por etapa.
3. No activar futuras etapas solo porque existan datos o contratos.
4. Conservar y auditar sistemas existentes antes de sustituirlos.
5. Identificadores, unidades, versiones, validadores y migraciones deben ser explícitos.
6. Rendimiento medido en dispositivos reales, no inferido de perfiles declarativos.
7. Recursos de Spore sirven como referencia privada de análisis; no se copian activos o código propietario.

## 8. Relación con ORIGIN 001 y límites de autorización

La preparación de capacidades no reemplaza el trabajo de ORIGIN 001 / 010A ni elimina su puerta de aceptación. La sexta consolidación reitera que 010A debe probarse y aceptarse expresamente por el PO antes de 010B y Entrada 011. Una CI satisfactoria, un ZIP importable o contratos preparados no equivalen a experiencia jugable ni a aceptación.

PR #68 puede seguir siendo revisada como preparación documental/técnica aislada. Cualquier integración a runtime requiere revisar dependencias, parseo Godot, pruebas, rendimiento, guardados, rollback y autorización aplicable.

## 9. Enlaces y documentos relacionados

- [PR #68 — preparación de capacidades 001–009](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/68).
- [Reconstrucción 02 — biología, evolución y criterios científicos](02_BIOLOGIA_EVOLUCION_Y_CRITERIOS_CIENTIFICOS.md).
- [Reconstrucción 13 — sistemas, dependencias y trazabilidad](13_MATRIZ_SISTEMAS_DEPENDENCIAS_Y_TRAZABILIDAD.md).
- [Reconstrucción 14 — evidencias, pruebas y aceptación](14_MATRIZ_EVIDENCIAS_PRUEBAS_Y_ACEPTACION.md).
- [Reconstrucción 42 — vigencia de ideas I-001–I-032](42_RECONCILIACION_VIGENCIA_IDEAS_I001_I032_2026-12-29.md).
- [Mapa de las seis consolidaciones](../MAPA_SEIS_CONSOLIDACIONES.md).



## Addendum de cotejo del inventario vivo de PR #68 — 29-dic-2026

La descripción inicial de PR #68 y este documento registraban un corte de 12 contratos GDScript y 12 JSON. El inventario completo de archivos de la PR consultado el 29-dic-2026 muestra 58 rutas, con 24 archivos bajo contratos/*.gd, 24 bajo datos/*.json y diez archivos de informes/README. El estado vivo es 58 archivos, 93 commits, +2.998/0, abierta/draft/sin merge, base main y HEAD 299510cddff312f179217c0b30a6632bfc704f32.

Se conserva el conteo 12+12 como snapshot anterior del historial y se utiliza 24+24 como el inventario actual. No se infiere que todos estén parseados o ejecutándose: la ubicación sigue fuera de juego/ y requieren validación Godot 4.7.2, integración selectiva, tests y benchmark.
