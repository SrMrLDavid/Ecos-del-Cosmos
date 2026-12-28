<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/PROPUESTA_ECOS_FISICOS_ANIMACION_PROCEDURAL_IK_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f649b6a871b1b734df278469027c5e98f5d0f1d3. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Propuesta: ecos físicos, ondas ambientales y animación procedural sensible al entorno

**Fecha:** 25-dic-2026  
**Estado:** propuesta de diseño e investigación; no canon técnico cerrado ni implementación aprobada.  
**Autoridad:** observaciones del Product Owner (PO).  
**Relación:** ORIGIN 001 (microorganismos/ondas), futura 010B (anatomía, locomoción y animación), rediseño de cinemática de origen §14.131.  
**PR documental:** #63. No modificar `main`; no iniciar 010B antes de la aceptación formal de 010A.

## 1. Observaciones del PO

1. El fenómeno de los ecos es central para la identidad del juego, pero las ondas actuales y sus sonidos resultan molestos en las pruebas. No basta con destellos acompañados por tonos estridentes o repetitivos.
2. La onda debe sentirse como una perturbación que viaja por un medio y afecta el mundo: en aire, una presión normalmente invisible que puede percibirse por sus efectos; en agua, frentes de onda, refracción y partículas; en membranas celulares, deformación y vibración propagada por la superficie.
3. Una onda que alcanza un microorganismo debería deformar su membrana de forma coherente, con propagación y recuperación, no activar solo un shader o destello.
4. El PO desea estudiar animación procedural y sensible al entorno, cinemática inversa (IK), apoyos de extremidades, contacto con superficies y movimiento que responda al terreno/obstáculos. Motion Matching queda como concepto a evaluar, no requisito de implementación inmediata.
5. El PO solicita que cada idea, decisión, investigación, cambio, prueba y error se registre en GitHub, se conecte con Colmena y se refleje en Trello cuando genere trabajo operativo.

## 2. Principio de diseño para los ecos

**El eco es un fenómeno del mundo, no un efecto de interfaz.** Debe comunicar origen, medio, dirección, energía aproximada, interacción y disipación. Su representación visual y sonora debe ser legible y discreta, con intensidad proporcional al evento.

### 2.1 En aire
- La perturbación de presión no se dibuja como un anillo sólido brillante por defecto.
- Hacer perceptible el paso mediante efectos secundarios: polvo que se desplaza, hierba/filamentos que se inclinan, telas o membranas que vibran, pequeñas partículas suspendidas que se comprimen/se separan, superficies que responden con un retardo corto.
- Una distorsión transparente del espacio puede usarse con moderación para eventos fuertes: refracción/warping tenue, baja opacidad y borde suave, no un aro luminoso constante.
- Las explosiones o impactos pueden tener una onda de presión visual amplia y breve; no convertir cada eco de comunicación en una explosión.

### 2.2 En agua
- Frente de onda visible con refracción, gradientes de densidad/turbidez, partículas y organismos que oscilan.
- Atenuación, dispersión y reflexión según obstáculos y superficies.
- Evitar círculos perfectos idénticos: variar según geometría, fuente, medio y contacto.

### 2.3 En membranas y organismos
- La onda aplica una perturbación local con dirección y amplitud, que se propaga por la membrana y decae.
- La respuesta puede incluir deformación elástica, ondulación, contracción/expansión, cambio de tensión, apertura/cierre de estructuras sensibles y recuperación amortiguada.
- La respuesta depende de rigidez, tamaño, estado fisiológico, orientación y sensibilidad; no todos los organismos deben reaccionar igual.
- La onda no debe desplazar automáticamente todo el organismo si la energía no lo justifica.

### 2.4 Comunicación y mezcla de señales
- Diferenciar señales de comunicación, ecológicas, ambientales y de peligro mediante patrones temporales/tímbricos, no solo volumen o color.
- Evitar repetir un tono puro por cada pulso. Diseñar paleta orgánica: ruido filtrado, resonancias suaves, texturas por medio y variación controlada; reservar sonidos fuertes para eventos realmente fuertes.
- Añadir límites de concurrencia, agrupación de eventos, enfriamiento, variación determinista por semilla y mezcla adaptativa para evitar fatiga auditiva.
- Ofrecer mezcla de volumen separada, opción de reducir/atenuar señales y alternativa visual/háptica cuando proceda. No ocultar información jugable si el usuario reduce el audio.

## 3. Modelo técnico propuesto

Separar cuatro capas:

1. **Fuente:** posición, forma, patrón, energía/intensidad, frecuencia/rango, dirección y propósito de la señal.
2. **Propagación:** medio (aire/agua/sólido/membrana), velocidad simplificada, atenuación, dispersión, reflexión, refracción y obstáculos.
3. **Receptores e interacción:** organismos, membranas, partículas, vegetación, superficies y sensores. Cada receptor expone una respuesta específica y limitada.
4. **Presentación audiovisual:** visualización perceptible y sonido espacial/mezclado. Nunca debe ser la autoridad de la simulación.

La simulación no necesita resolver acústica de fluidos completa. Para dispositivos modestos se propone un modelo determinista de bajo coste: frentes de onda parametrizados, consultas espaciales, respuesta local por receptor y un número limitado de eventos activos. Usar pooling, LOD y actualización escalonada; no crear cientos de nodos/partículas por pulso.

## 4. Animación procedural e IK

La animación debe organizarse por capacidades anatómicas, no por una única plantilla humanoide:

- **Microorganismos:** deformación de membrana, cilios/flagelos, pseudópodos, contracción, pulsación, adhesión y respuesta al medio.
- **Cuerpos blandos o segmentados:** cadenas de nodos/articulaciones flexibles, ondas de locomoción y deformación secundaria.
- **Organismos con extremidades:** IK de pies/manos, objetivos de apoyo, adaptación a pendiente, contacto con obstáculos y equilibrio simplificado.
- **Formas ramificadas, coloniales o tentaculares:** grafos anatómicos y control local de segmentos.
- **Organismos flotantes:** fuerzas de flotación/arrastre simplificadas, orientación y pulsos de propulsión.

Pipeline conceptual: percepción del entorno → selección de intención/movimiento → generación de objetivos → solución IK si aplica → restricciones anatómicas → respuesta secundaria (inercia, membrana, apéndices) → mezcla visual. Mantener la simulación de comportamiento separada del esqueleto y del render.

### IK frente a Motion Matching
- IK resuelve dónde colocar articulaciones para alcanzar objetivos; es una herramienta adecuada para apoyos y contacto.
- Animación procedural genera movimiento por reglas/estado y respuesta al entorno; debe ser el punto de partida.
- Motion Matching busca fragmentos de animación existentes que encajan con una pose/velocidad/contexto. Requiere una biblioteca de movimiento y coste de búsqueda/almacenamiento; no es la primera opción para microorganismos, formas generativas o hardware mínimo.
- Evaluar Motion Matching solo si una categoría de criaturas necesita locomoción compleja y hay datos de animación suficientes.

## 5. Plan de implementación gradual (no autorizado aún)

**A. Prototipo de ecos en un laboratorio aislado:** una fuente, medio aire/agua, una superficie y un microorganismo receptor. Comparar onda abstracta con sus efectos físicos. Medir legibilidad, coste y fatiga auditiva.

**B. Membrana reactiva:** deformación localizada propagada y amortiguada, con parámetros de elasticidad/sensibilidad. Probar con y sin audio.

**C. Sistema de señales:** catálogo de señales por propósito, mezcla adaptativa, límites de concurrencia y controles de accesibilidad.

**D. Animación procedural celular:** locomoción y respuestas básicas del microorganismo; integrar con ondas sin acoplar la lógica biológica al shader.

**E. IK ambiental:** prototipo con una criatura de extremidades sobre superficies irregulares y obstáculos. No generalizarlo a todos los cuerpos.

**F. Integración por familias anatómicas:** conectar el sistema con el eje morfogenético documentado en la investigación del editor de organismos.

Cada etapa debe tener benchmark en Godot 4.7.2 Compatibility, Radeon HD 4300/4500 y Moto G54 cuando sea posible; registrar FPS, memoria, nodos/eventos activos, latencia y pruebas auditivas del PO. Si no alcanza el presupuesto, degradar efectos secundarios, no la lógica de simulación.

## 6. Criterios de aceptación propuestos

- Una señal se reconoce sin destello intenso ni tono estridente.
- Se entiende qué la originó, por qué medio viaja y qué objetos alcanza.
- La interacción cambia según medio y receptor.
- La membrana se deforma y recupera de forma coherente con la dirección/intensidad.
- Dos señales simultáneas no producen saturación visual o sonora.
- Reducir/desactivar audio no elimina información jugable.
- Los resultados son reproducibles por semilla cuando corresponda.
- El sistema funciona con límites explícitos de coste en hardware modesto.
- IK solo se usa en anatomías que tengan articulaciones y objetivos de contacto; no imponer extremidades a células o seres amorfos.

## 7. Decisiones abiertas para el PO

- Qué señales son comunicación intencional, percepción sensorial, eco ambiental o fenómeno desconocido.
- Cuánto de la onda debe ser visible directamente y cuánto debe inferirse por el entorno.
- Qué familias de organismos reciben o emiten cada tipo de señal.
- Si la onda puede transportar información compleja, estados emocionales o solo patrones básicos en cada etapa evolutiva.
- Qué opciones de accesibilidad de audio/visualización se exponen al jugador.

No cerrar estas decisiones por inferencia. El misterio de los ecos desconocidos y el misterio de la manzana encerrada permanecen separados hasta que el PO los conecte expresamente.

## 8. Registro y trazabilidad obligatorios

- Registrar el requisito/observación en este informe y Colmena.
- Registrar implementación y pruebas en PR/commit con SHA, archivos y resultados.
- Registrar errores y correcciones sin borrar el historial anterior.
- Crear/actualizar tarjeta Trello enlazada a este informe, Colmena y PR.
- No marcar una propuesta como implementada por haber sido documentada.
- No modificar `main`, fusionar PR, cambiar numeración oficial ni iniciar 010B sin autorización/aceptación correspondiente.

## 9. Relaciones documentales

- Colmena §14.132 (esta propuesta).
- Colmena §14.130: editor de organismos, eje morfogenético y locomoción.
- Colmena §14.131: cinemática de origen, acreción e impactos.
- PR #63: documentación pendiente de revisión; rama `docs/documento-colmena-auditoria-20261220`.
- PR #62: corrección de cinemática 010A.6.2; no confundir con este rediseño futuro.
- ORIGIN 001/010B: sistemas de anatomía/animación previstos, pero bloqueados hasta aceptación formal de 010A.
