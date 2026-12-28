<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_DISENO_CIENCIA_PORTABILIDAD_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: ee3b2c2d463886bd66f7b51fc3da40111ceab24f. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de documentos de diseño complementarios — 20-dic-2026

**Base:** `main`. Lectura documental; no cambios de juego.

## 1. Documentos revisados

| Documento | SHA | Estado/observación |
|---|---|---|
| `docs/CREDITOS.md` | `055b367966cb3ad3557ed46bdb7f97d486eb15d8` | 4 líneas; registro de créditos muy incompleto, solo cita DejaVu Sans |
| `docs/DISENO_Movimiento_Origen_y_Escala.md` | `f311e2d49ebd63b0a8164b3294f4da0078234d2a` | Entrada 007; hipótesis de origen acuático, mecanismos de locomoción y escala |
| `docs/DISENO_Origen_Eco.md` | `2023c38daa917a2a60e9ad5d907083232e7fb899` | Origen narrativo del Eco y clases de planetas; propuesta narrativa |
| `docs/DISENO_Origen_Vida.md` | `9408357d60b83d28e84e1f4cadf54db9e6864563` | Entrada 004; origen por cinco hábitats y modelo celular 3D de prototipo |
| `docs/ESTILO_Y_PORTABILIDAD.md` | `e8cf5f80f00ee6b663027072633b6deed9145c0d` | Estilo y objetivo de portabilidad, sin pruebas móviles |
| `docs/NECESIDADES_CELULARES.md` | `f53cc8d4c0ea3034f5b72fe1218cdc641c087830` | Requisitos metabólicos y nutricionales, varios todavía como plan |
| `docs/Registro_de_Desarrollo_001.md` | `f07e2a3f13d4679d77b7cf81065535a8acc592e6` | Snapshot histórica del prototipo 11-oct; duplicada también en archivo/GENESIS |

## 2. Hallazgos y relaciones

### D-001 — La base científica de origen de vida está expresada como hipótesis, no como hecho resuelto

`DISENO_Movimiento_Origen_y_Escala.md` señala que el origen acuático de la vida no está resuelto entre familias de hipótesis hidrotermales y charcas/ciclos húmedo-seco. La implementación puede representar escenarios distintos por partida, pero debe evitar afirmar que una hipótesis es consenso definitivo.

### D-002 — Cinco hábitats de inicio son parte de una propuesta previa

`DISENO_Origen_Vida.md` enumera: fumarola hidrotermal, poza de marea, poza termal, océano bajo hielo y gotas atmosféricas ficticias. Esto coincide con los cinco perfiles JSON actuales, pero el selector de `Universo` limita el inicio a planeta rocoso/oceánico con atmósfera N₂/O₂. La existencia de un perfil no demuestra que el jugador pueda iniciar en él. Ver S-001/S-002.

### D-003 — Contrato de locomoción no coincide plenamente con código

El diseño propone deriva para protocélula, flagelo helicoidal, pili para movimiento superficial, cilios coordinados y pseudópodos para ameboides; reconoce que el movimiento de la célula sin órganos es una simplificación jugable. El código actual implementa empuje y fricción simplificados, no el mecanismo físico completo. Ver S-010.

### D-004 — Metabolismo previsto es más amplio que el prototipo

`NECESIDADES_CELULARES.md` distingue carbono, nitrógeno, fósforo, azufre, energía, micronutrientes, agua, osmolaridad, temperatura, pH y gases. También describe heterotrofía, fagotrofía, fototrofía/mixotrofía y quimiolitotrofía. El propio documento advierte que actualmente el juego solo usa lípidos, aminoácidos y nucleótidos y que el resto es plan. La auditoría de código confirma que no hay reserva metabólica general. No presentar nutrición avanzada como implementada.

### D-005 — Narrativa del Eco es una propuesta no canónica

`DISENO_Origen_Eco.md` presenta una señal antigua que despierta vida y la pregunta de quién la emitió. La dirección actual documentada en PR #38 establece que guion, cinemática y «Escucha» no son canon final. Conservar el texto como una línea narrativa candidata, no como historia oficial cerrada. El PO debe elegir entre propuestas distintas antes de reescribir la cinemática.

### D-006 — Portabilidad: objetivo claro, validación insuficiente

`ESTILO_Y_PORTABILIDAD.md` propone tres niveles de calidad con detección automática y controles manuales, pero admite que no se ha medido en móvil ni en PC viejo. La heurística real revisada en `ajustes.gd` usa adaptador, móvil y número de núcleos, no benchmark de GPU/VRAM/RAM. Mantener los niveles como intención hasta validación física.

### D-007 — Créditos/licencias no constituyen todavía un inventario suficiente

`CREDITOS.md` solo menciona la fuente DejaVu Sans. Aunque los scripts de audio actuales son propios, faltan registros completos de procedencia para fuentes, bibliotecas, sonidos, iconos, referencias, plugins, modelos y recursos externos. Crear un inventario de dependencias y activos con licencia, versión, atribución, restricciones y archivos consumidores. La política del proyecto exige licencia clara antes de aceptar assets.

### D-008 — El registro 001 es histórico y no debe confundirse con ORIGIN

El registro 11-oct describe un prototipo temprano de exploración espacial y declara que no era pre-alpha ni juego completo. Se conserva como evidencia histórica; no representa el estado actual ni la hoja de ruta ORIGIN.

## 3. Contradicciones a resolver

| ID | Contraste | Autoridad provisional |
|---|---|---|
| C-001 | Concepto GENESIS antiguo 2D/top-down vs diseño posterior y ORIGIN 3D continuo | Decisiones PO posteriores + ORIGIN_001; el texto antiguo queda histórico |
| C-002 | Eco como historia definida vs PR #38 indica narrativa provisional | Ninguna historia final hasta elección explícita del PO |
| C-003 | Cinco perfiles de hábitat vs selector restringido | Diseño de cinco escenarios y ciencia orientan requisitos; selector actual es implementación incompleta |
| C-004 | Catálogo metabólico amplio vs solo tres moléculas/ADN en prototipo | El catálogo es plan; el código actual define el alcance implementado |
| C-005 | Tres niveles de calidad declarados vs auto-detección sin medición | Los niveles son intención; rendimiento real no verificado |
| C-006 | Créditos escasos vs herramientas y recursos crecientes | Inventario de licencias pendiente antes de integrar activos externos |

## 4. Próximas acciones

1. Crear matriz de ciencia celular: requisito, nivel de evidencia, hipótesis, variable y mecánica.
2. Reconciliar los cinco hábitats con el selector y pruebas.
3. Mantener la historia del Eco abierta y generar opciones narrativas distintas cuando el PO lo solicite.
4. Completar créditos/licencias y lista de dependencias.
5. Actualizar criterios de portabilidad con datos de PC y Moto g54 cuando se ejecuten pruebas.
6. Preservar Registro 001 como histórico, sin sobrescribirlo.

## 5. Límites

Se leyeron los documentos indicados; no se realizó una revisión de cada cita científica enlazada ni de cada licencia externa en esta pasada. No se modificó ningún archivo de main ni el código.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.27. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
