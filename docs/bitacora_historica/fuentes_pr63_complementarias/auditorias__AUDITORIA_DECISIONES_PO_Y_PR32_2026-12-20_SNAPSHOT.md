<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_DECISIONES_PO_Y_PR32_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 17e8bd607deaa32e4f4a864ffc348087d9ed2133. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de decisiones del PO y propuestas PR #32 — 20-dic-2026

**Fuentes:** PR #32 (rama `chatgpt/revision-integral-pre-E010v2-20261217`), `DECISIONES_DEL_PO.md`, R0–R6 v2, revisión de protocélula/microbio, dirección sonora y dirección artística.  
**Alcance:** reconciliación documental; no implementación ni aprobación nueva.

## 1. Decisiones del PO registradas para 15–17 dic

### 15-dic
- La herencia/E008 debe evaluarse, no borrarse y rehacerse a ciegas; el guion definitivo se presenta al PO antes de implementarse.
- Organismo sensorial y descendencia con energía: estudiar y preparar; presentar cambios de alcance antes de implementarlos.
- Firma sonora por especie: objetivo futuro aceptado como principio, después de aprobar muestras; primero revisar mezcla porque sonaba molesta.
- Virus/parásitos: investigar ahora; primeras interacciones ecológicas en ORIGIN 003; no convertir en partes mágicas.
- IDs de linaje desde ORIGIN 001 (E010/E011); `linaje_id` distinto de `especie_id`, determinista por semilla y persistente.
- Audio y Moto G54 no se declaran completados sin escucha/prueba real.

### 16-dic
- Protocélula estilizada en escenarios plausibles; no afirmar cómo fue la primera vida. Inicio con membrana/compartimento, intercambio/absorción, energía, percepción de gradientes, crecimiento/división y variación heredable simplificada. Fagocitosis, pseudópodos, flagelos y cilios aparecen por evolución.
- Editor: combinación de variación automática y libertad guiada. La reproducción genera variaciones; el jugador orienta escogiendo entre opciones disponibles por linaje/entorno. Rasgos con costes, ventajas, desventajas y requisitos; no todos disponibles a todos. Se desbloquea tras primera división exitosa, no por llenar barra de ADN; no obliga a editar cada generación.
- Muerte: individuo muere definitivamente; si hay descendiente viable se continúa con él; sin descendencia, recuperación limitada con justificación biológica o concesión explícita. Pérdida parcial del recurso de juego pendiente de cuantificar; extinción posible conservando descubrimientos y registros.
- Gotas atmosféricas se conservan como hábitat raro y distinto; separar fenómeno físico observable, reactor prebiótico hipotético y hábitat con vida extrapolado/ficticio.
- UI usa etiquetas simples de nutrición; fichas contienen términos científicos. «Percibir luz» no equivale a «obtener energía de luz».
- No hay licencia definitiva del juego. No incorporar código GPL ni recursos de terceros sin revisar obligaciones; separar licencias de código, modelos, texturas, música, sonido y documentación.
- Microbio sensorial/hija con energía: autorización para estudiar y preparar diseño; no implementar sin decisión de alcance. La hija debe tener energía propia y comportamiento autónomo, no solo seguir al jugador.
- Principios: diseñar para el futuro sin implementar contenido de ORIGIN 003+, una mecánica debe aportar experiencia, no añadir complejidad para llenar barras, revisar propuestas antes de implementarlas.

### 17-dic
- Los nueve audios del ZIP `Sonidos.zip` aportado por el PO son solo referencias de inspiración y **no son propiedad del PO**. No copiar, recortar, editar, samplear ni incorporar; no subirlos a GitHub. Solo describir cualidades generales y crear sonidos originales.
- Diferenciación sonora prioriza timbre, espacio, ritmo y función; no solo volumen o tono.
- Dirección artesanal de papel/cartón/plastilina/materiales moldeados/stop-motion y atmósfera misteriosa: en exploración, no biblia visual aprobada.
- PR #32 contiene propuestas de ChatGPT: revisión E010p, R0–R6 v2, guion E008 v2, dirección sonora y dirección artística. Son entrega documental, no aprobación automática.
- El registro histórico del PO establece que ChatGPT no modificaba código hasta recibir turno expreso; la autorización posterior para las entregas 010A debe leerse junto a las instrucciones de coordinación más recientes, no como permiso perpetuo.

## 2. R0–R6 v2: qué es y qué no es

La propuesta R0–R6 separa:
- muerte definitiva del individuo;
- continuidad por descendiente viable;
- recurso de juego (ADN/reserva) separado de genoma/rasgos heredados;
- dormancia real solo si existía una unidad viable antes de la muerte;
- protección extraordinaria [F] separada de dormancia;
- extinción con conservación de cuaderno/descubrimientos;
- registro reproducible de organismo, linaje, progenitor, generación, rasgos y eventos.

**Pendiente del PO:** protección antes de primera división (R0), porcentaje de transferencia de recurso no gastado, posible rescate [F], nuevo linaje en mismo planeta y nombre visible del recurso. La propuesta declara explícitamente que el 50 % es parámetro provisional para pruebas, no decisión. No codificar consecuencias finales de muerte antes de resolverlo.

## 3. PR #31: microbio sensorial

PR #31 es un borrador abierto no integrado. Comentario del PO y respuesta de Claude quedan como evidencia de revisión:
- Se corrigió la descripción de DERIVA: agitación local aleatoria en el agua, no corriente relativa.
- Se introdujo paso fijo 1/30 s con máximo de 8 pasos; se reportó diferencia de 0.000 µm entre 60 y 20 fps en una prueba.
- Se añadió detección de frente barrido para cuadros grandes y prueba de límites periódicos.
- Se eliminó parámetro no usado `velocidad_pulso`.
- Se ajustó radio/color/brillo visual.
- Claude reportó pruebas headless sin fallos en PC de software/audio Dummy; coste de ~8 µs/paso en ese entorno.
- No probó Moto G54, PC real ni legibilidad visual en movimiento revisada por el PO. No se aprobó integración.

**Ciencia:** mecanosensibilidad microbiana [R] no demuestra localización precisa de una fuente ni huida direccional universal [X]. La hija autónoma con energía sigue siendo una propuesta separada y requiere pruebas de comportamiento.

## 4. Dirección sonora original

La propuesta sonora separa cama ambiental, eventos ambientales, señales de organismos, Eco/pulso, interfaz y música/cinemática. Diferencia por timbre, ritmo, espacio y función; define mezcla con dBFS/dBTP/LUFS como medidas distintas. Los nueve audios de referencia están excluidos de los activos finales; falta escucha/aprobación del PO de muestras originales.

## 5. Dirección artística Cosmic Handcrafted Stop-Motion

Propuesta de materialidad táctil (plastilina, papel, cartón, tela/fieltro, miniaturas/dioramas) y atmósfera misteriosa. No significa que todo sea literalmente plastilina ni que toda la simulación se anime a 10–15 fps. Separar control/simulación continua, animaciones de personaje escalonadas selectivas, cinemáticas y UI. Requiere prototipos, legibilidad y pruebas de rendimiento; no es biblia final aprobada.

## 6. Reconciliación con el estado actual

- Las decisiones del PO sobre linaje, editor, nutrición y hábitats son requisitos que deben aparecer en las fichas de E010/E011, pero no implican que estén implementados en `main`.
- El código de main todavía muestra brechas en energía, descendencia autónoma, linaje, muerte y fotodetección/fototrofia (S-005–S-010).
- PR #31 contiene implementación experimental del microbio sensorial, pero sigue abierto/no integrado y requiere revisar CI/artefactos y estado de las pruebas.
- PR #32 es documentación; no implementa código.
- Las decisiones de coordinación posteriores (ChatGPT completó entregas 010A autorizadas en ramas separadas) prevalecen para el turno actual; no se reabre código en esta auditoría.

## 7. Acciones pendientes

1. Añadir decisiones del PO de 15–17 dic a la matriz de autoridad del Documento Colmena.
2. Reconciliar R0–R6 con la evolución ramificada y guardado de E010/E011; marcar los porcentajes y rescates como pendientes.
3. Auditar PR #31 en su HEAD actual, su CI y pruebas; mantener Moto G54/PO pendientes.
4. Completar dirección sonora y artística solo tras muestras y decisión del PO.
5. Mantener exclusión explícita de `Sonidos.zip` de cualquier build/repo.


### Verificación adicional de PR #31 (20-dic-2026)

HEAD consultado: `568b9a265df0f1b3872f95f217d1db024fa69956`; base `claude/origin001-e007`; PR abierto/en borrador, mergeable/clean. El HEAD no tiene check-runs publicados (0 checks). Por tanto, los resultados descritos en el comentario de Claude son pruebas manuales/headless reportadas por el autor en PC de software, no un CI verificable en ese HEAD. La integración y validación del PO siguen pendientes.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.33. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
