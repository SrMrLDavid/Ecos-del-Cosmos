<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_PR21_PR28_CIENCIA_VISION_Y_HERRAMIENTAS_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 7593679a480b97e5dbdae2dc14cba9924bad7a64. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación PR #21–#28 — ciencia, visión, evolución y herramientas

**Fecha:** 2026-12-21  
**Alcance:** PR #21–#28, metadatos, documentos entregados, comentarios PO y respuesta de Claude. Contraste con 005B–005F, PR #30/#32 y TAREAS.  
**Método:** inspección documental estática; no se repitieron las consultas científicas originales, no se instalaron herramientas ni se ejecutó Godot.

## 1. Estado y linaje documental

PR #21–#28 permanecen abiertos/en borrador/no fusionados. Todos parten de la misma base documental `docs/memoria-y-coordinacion` SHA `cce7b07e60b0ab397f04d849dda87ff69e55a15`; no forman una secuencia Git entre sí. Son documentos hermanos, con relaciones de contenido que deben reconciliarse por archivo/versión.

| PR | Contenido | Observación |
|---|---|---|
| #21 | R-02 atmósferas primordiales y hábitats | Investigación científica y lectura del generador de mundos; no cambia código |
| #22 | R-01 protocélula + dossier de experiencia curiosa | Incluye revisión científica inicial y dossier de diseño |
| #23 | Directriz PO sobre criaturas autónomas, resonancias y cierre 015 | Visión futura; no es autorización de implementación |
| #24 | Reproducción, desarrollo y filogenia | Propuesta de ciclo de vida y parentesco |
| #25 | Nota prioritaria del PO a Claude E007–E010 | Registra insatisfacción y dirección de experiencia; no ordena detener/reiniciar |
| #26 | R-01 revisión científica ampliada | Versión ampliada/independiente; solapa con R-01 incluido en #22 |
| #27 | Respuesta de Claude a la nota #25 | Evaluación, propuestas y cinco preguntas al PO; no implementa |
| #28 | R-22 herramientas gratuitas de producción | Investigación con fecha de corte 15-dic; stack propuesto, no probado ni aprobado |

## 2. R-01 y R-02: solapamiento y consolidación

### R-01: PR #22 frente a PR #26 y 005B
- PR #22 incluye un informe R-01 de 119 líneas y un dossier separado de experiencia curiosa.
- PR #26 incluye un informe R-01 ampliado de 155 líneas. Ambos informes tienen el mismo título/fecha y conclusiones centrales compatibles, pero no son el mismo documento ni tienen el mismo alcance/detalle.
- 005B (#10) vuelve a desarrollar criterios de protocélula, locomoción, fagocitosis, nutrición y evolución, incorporando decisiones del PO registradas en comentario de #9.
- No fusionar ni borrar duplicados automáticamente: mantener la procedencia de #22/#26 y tratar 005B como síntesis posterior que incluye decisiones del PO, no como sustitución retroactiva de toda la investigación.

### R-02: PR #21 frente a 005B y 005C
- PR #21 detecta que `Universo.buscar_mundo_inicial()` exigía atmósfera `nitrogeno_oxigeno`, confundiendo habitabilidad actual con química prebiótica; también señala que `atmosfera_de()` depende de pocos parámetros y una tirada aleatoria, sin modelar todavía historia atmosférica completa.
- PR #21 recomienda separar temperatura de equilibrio, efecto invernadero/clima superficial, retención/pérdida atmosférica, agua y química local del hábitat. Declara que no modificó código ni ejecutó Godot.
- 005B (#10) recoge la decisión PO de usar anoxia como referencia prebiótica terrestre, no como regla universal, y desarrolla mecanismos/costes metabólicos.
- 005C (#11) transforma cinco hábitats en perfiles visuales, ambientales y ecológicos. No implementa el selector de mundos.
- **Riesgo de interpretación:** la existencia de documentos posteriores no prueba que el requisito de oxígeno haya sido retirado del código. La auditoría de main y la revisión de ramas deben confirmar el estado de `buscar_mundo_inicial()` en el SHA concreto antes de declarar corregido el bloqueo E009.

## 3. Dossier de experiencia curiosa (#22)

El dossier propone el bucle «notar → sospechar → acercarse → experimentar → interpretar → cambiar → recordar» y sostiene que más variables no garantizan una experiencia interesante. Recomienda señales legibles, consecuencias persistentes, objetivos comprensibles, agencia y descubrimientos que cambien la interpretación del mundo.

Estado: propuesta exploratoria, no aprobada ni implementada. Es coherente con la insatisfacción expresada posteriormente por el PO en #25, pero no debe convertirse en lista de mecánicas obligatorias sin priorización. Su función útil es un criterio de evaluación de experiencia, no una orden de añadir todos los sistemas propuestos.

## 4. Directriz del PO #23 — autonomía y comunicación

La directriz describe:
- organismos con necesidades, percepción y conductas acordes con su estadio;
- señales biológicas simples y comunicación progresiva (química, acústica, luminosa, táctil o eléctrica cuando corresponda);
- identidad propia para resonancias/Eco, sin copiar Sky;
- especies sociales/sapientes y tecnología como horizonte de largo plazo;
- una nueva definición de cierre de ORIGIN 001-PROTOTYPE y necesidad de revisar EON/GENESIS antes de reutilizarlo.

La directriz dice expresamente que está pendiente de revisión y planificación, no autoriza implementación inmediata ni define por sí sola el alcance final de ORIGIN 001. Las ideas deben asignarse a una entrada solo después de revisar la hoja de ruta y obtener decisión PO.

## 5. Reproducción y filogenia (#24)

El dossier desarrolla con corrección conceptual:
- hermafroditismo simultáneo/secuencial y autofecundación como conceptos distintos;
- reproducción sexual frente a fecundación;
- diversidad de reproducción asexual (fisión, fisión múltiple, gemación, fragmentación, esporulación, partenogénesis, propagación vegetativa);
- transferencia horizontal de genes microbiana, que no es «apareamiento»;
- reproducción como ciclo que conecta progenitores, desarrollo, variación heredable y descendencia;
- filogenia como árbol/red según transferencia horizontal, especiación, convergencia y extinción.

El documento deja abiertas cuestiones esenciales: si el jugador controla individuo/linaje/especie, cuánto se abstrae el editor, qué sistemas reproductivos aparecen por etapa y prioridad de implementación. Su estado es propuesta, no implementación.

**Reconciliación posterior:** decisiones PO del 16-dic en #30/#32 establecen muerte individual definitiva, continuación con descendiente viable, extinción posible y conservación de descubrimientos/registros; también establecen editor guiado por linaje/herencia/condiciones y desbloqueo tras primera división exitosa. La propuesta #24 debe leerse a la luz de esas decisiones, sin convertir sus ideas adicionales en aprobación automática.

## 6. Nota del PO #25 y respuesta de Claude #27

### Nota del PO
El PO expresa que el prototipo se siente técnico, estático y demasiado parecido a simulador; identifica problemas de bucle jugable, narrativa, HUD, cinemáticas, falta de organismos autónomos y herencia excesiva de EON. Pide entender la dirección, detectar oportunidades y posponer lo que exceda el alcance; no pide introducir todas las ideas en E007–E010 ni detener el trabajo en curso.

### Respuesta de Claude
Claude reconoce que E003–E007 se percibía como «moverse, recoger, llenar barras, evolucionar desde un panel», y que no había organismos autónomos reconocibles; reconoce reutilización de protocélula/hábitats/Eco/menú de partidas y cinemática/música heredadas, sin haber auditado todavía los bots de GENESIS/EON. Propone:
- auditar herencia;
- reescribir E008 y someter guion al PO;
- mejorar firma sonora tras escucha;
- hábitats con decisión propia, rastros y hallazgos;
- preparar IDs de linaje;
- posponer virus/parásitos, filogenia completa, ecosistema persistente y construcción;
- considerar un «mínimo viviente», pero pedir decisión del PO.

Claude formula cinco preguntas; las decisiones posteriores del PO en #30/#32 responden parte de ellas. La propuesta de mínimo viviente no debe interpretarse como aprobada por la respuesta de Claude.

### Estado de autoridad
La directriz #23 y la nota #25 expresan visión PO. La respuesta #27 es análisis de Claude, no una decisión del PO. Las decisiones explícitas de #30/#32 prevalecen sobre cualquier interpretación de la respuesta #27. La secuencia documental→Claude prepara E010 v2→PO declara turno de código ChatGPT sigue vigente.

## 7. PR #28 — herramientas gratuitas

El informe R-22 propone como base sostenible programas libres/locales (Godot, Krita, GIMP, Inkscape, Blockbench, Wings 3D, Blender en equipo compatible, Material Maker, Penpot, OpenToonz, Pixelorama, LMMS, Surge XT, Audacity, Kdenlive, GdUnit4 y assets CC0/paquetes con licencia comprobada). Distingue licencia del programa, pesos/modelos, assets de entrada y derechos del resultado.

El informe registra explícitamente:
- corte de precios/planes 15-dic-2026, sujeto a cambios;
- no se instaló ni ejecutó ninguna herramienta;
- no se probó compatibilidad con Godot 4.7.2/Moto G54/PC antiguo;
- no se generaron ni importaron assets;
- stack propuesto pendiente de aprobación del PO;
- licencias de modelos, outputs y paquetes deben comprobarse antes de producción.

**Conclusión:** R-22 es mapa de opciones, no stack aprobado ni flujo verificado. La prioridad de herramientas libres es una directriz, pero cada aplicación/modelo debe pasar revisión de licencia, compatibilidad, coste y rendimiento. No instalar, conectar cuentas ni importar recursos por inferencia.

## 8. Frescura de `docs/TAREAS.md`

La copia consultada en #28 tiene fecha «Actualizado: 2026-12-15». Todavía presenta T-D5 como prueba de escritura ChatGPT «sin ejecutar» y mantiene R-01/R-02 como tareas abiertas, aunque PR #6 documentó escritura de una sesión y el bloque 005B ya entregó propuestas. También conserva el reparto antiguo y lista varias tareas R- pendientes.

Por tanto, `TAREAS.md` es un snapshot histórico útil para reconstruir prioridades originales, pero no debe usarse sin reconciliar como tablero vivo. La Colmena y Trello AUD-001 son el resumen operativo de auditoría; no se debe corregir `TAREAS.md` silenciosamente ni cambiar estados sin evidencia y autorización.

## 9. Acciones de reconciliación recomendadas

1. Mantener PR #21–#28 como documentación histórica abierta/borrador hasta decisión PO.
2. Relacionar #21 con #10/#11 y #22/#26 con #10, evitando duplicar conclusiones o asumir que se implementaron.
3. Confirmar el estado real del filtro de atmósfera en `buscar_mundo_inicial()` por SHA y pruebas; el informe #21 por sí solo no lo corrige.
4. Usar #23/#25 como visión del PO; #27 como respuesta técnica de Claude; #30/#32 como decisiones posteriores con autoridad explícita.
5. Leer #24 con las decisiones de linaje/muerte/editor de #30/#32; dejar el resto como propuesta.
6. Mantener #28 como inventario de herramientas, no autorización para instalar, conectar o importar.
7. Reconciliar `TAREAS.md` solo en una tarea documental explícita, conservando su snapshot histórico.

**Estado:** revisión documental #21–#28 completada en el alcance descrito. No se verificó nuevamente bibliografía, no se ejecutó Godot, no se instalaron herramientas y no se implementó ninguna propuesta.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.82. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
