# Propuesta R0–R6 v2: muerte, descendencia, recursos y continuidad del linaje

**Fecha:** 2026-12-17  
**Autor:** ChatGPT  
**Estado:** propuesta para decisión del PO y revisión técnica de Claude. No implementada.  
**Base:** decisión del PO del 16-dic, propuesta R0–R6 de Claude en PR #30, R-01, `DISENO_PROTOCELULA.md` §6 y auditoría de herencia PR #29/#30.

## 1. Principios que esta versión intenta respetar

1. La muerte del individuo controlado es definitiva.
2. La continuidad de la partida no equivale necesariamente a la supervivencia del mismo individuo.
3. Un linaje continúa si existe al menos una unidad descendiente viable.
4. La dormancia solo puede conservar una unidad que ya entró en un estado viable de baja actividad antes de que las demás unidades murieran.
5. La extinción debe ser posible, pero no debe borrar los descubrimientos del jugador.
6. Los puntos de ADN del juego no son el genoma ni la información hereditaria.
7. Los porcentajes de pérdida son parámetros de equilibrio jugable, no afirmaciones biológicas.
8. La misma semilla y versión de reglas deben generar resultados iniciales reproducibles; los identificadores asignados deben conservarse en el guardado.

## 2. Vocabulario mínimo

- **Organismo:** individuo concreto que controla el jugador.
- **Organismo descendiente:** individuo producido por división o reproducción y que hereda rasgos.
- **Unidad viable:** organismo, célula descendiente o forma de supervivencia que continúa siendo biológicamente viable.
- **Linaje:** continuidad genealógica de descendientes relacionados. No es el mismo concepto que especie.
- **Especie:** agrupación taxonómica que requerirá criterios propios cuando exista diversidad de poblaciones; no se asigna ahora por un umbral arbitrario.
- **Rasgos heredados:** características transmitidas a la descendencia.
- **Variación heredable:** cambio de un rasgo que puede transmitirse a generaciones siguientes.
- **ADN/ADN de juego:** recurso abstracto usado por el prototipo. No equivale a una secuencia genómica real ni mide directamente la cantidad de información hereditaria.
- **Reserva de evolución:** nombre conceptual opcional para separar el recurso de juego del genoma; no implica que el PO haya aprobado renombrar el HUD.

## 3. Reglas propuestas

### R0 — Protección antes de la primera división

Antes de que exista la primera división exitosa, el jugador todavía no tiene descendencia que pueda continuar el linaje.

Propuesta:
- Si el organismo muere antes de esa primera división, se permite reiniciar el intento desde el punto de inicio del mismo hábitat.
- Se trata como **protección de jugabilidad [F]**, no como supervivencia biológica.
- La pérdida de carga puede conservar temporalmente la regla actual de prototipo, pero debe quedar parametrizada y revisarse cuando el bucle de supervivencia sea rediseñado.
- No se debe registrar una «muerte de linaje» si todavía no existe una línea de descendencia.

### R1 — Muerte individual definitiva

Cuando la membrana o condición vital llega al límite de muerte, el organismo individual deja de existir como unidad activa.

No se conserva su identidad individual ni se le devuelve a la vida mediante un efecto visual de resurrección. Su registro de nacimiento, vida y muerte queda como hito del linaje.

### R2 — Continuidad mediante descendientes viables

Si al morir el organismo existe al menos un descendiente viable:
- La partida continúa controlando a uno de los descendientes vivos.
- Si existen varios, el jugador debería poder elegir entre ellos.
- Si no elige, el juego puede seleccionar uno automáticamente mediante una regla estable y visible.
- El cambio de control no resucita al progenitor: cambia el individuo controlado.
- Los demás descendientes continúan como organismos del mundo solo cuando su simulación esté implementada; en ORIGIN 001 puede ser suficiente limitar el número y su comportamiento.

No fijar todavía una ventana obligatoria de seis segundos; debe probarse que la interfaz de elección sea comprensible y no castigue al jugador por leer.

### R3 — Recursos de juego y herencia biológica separados

Esta regla sustituye la explicación biológica incorrecta de «se pierde información genética porque se pierden puntos de ADN».

**Herencia biológica:**
- Los rasgos consolidados que recibió el descendiente siguen siendo heredados.
- La muerte del progenitor no borra automáticamente las características heredadas.
- Las variaciones del descendiente deben registrarse por separado del recurso de evolución.
- Los rasgos no se transfieren como compras instantáneas.

**Recurso de juego:**
- Los puntos no gastados pueden tener una regla de continuidad por razones de jugabilidad.
- Si hay descendencia, podría transferirse una parte de la reserva no gastada al descendiente elegido y perderse el resto.
- El 50/50 sugerido por Claude puede quedar como **parámetro provisional para pruebas**, no como decisión ni hecho científico.
- Los puntos ya gastados en rasgos consolidados no se eliminan como si fueran información genética que el descendiente olvidó.
- No aprobar todavía el 75 % de pérdida cuando no hay descendencia. En ese caso no existe un descendiente receptor; la regla dependerá de si se permite una protección [F] o si el linaje se extingue.

Recomendación: mantener la fórmula de transferencia como dato editable, probar distintos valores y pedir al PO una decisión después de jugar una compilación. No codificar los porcentajes como constantes dispersas.

### R4 — Dormancia o protección de emergencia

Distinguir dos casos que no deben confundirse:

**A. Supervivencia biológica mediante dormancia [R/X según el organismo]**
- Debe existir una unidad viable antes de la muerte total del linaje.
- Esa unidad entra en un estado de actividad reducida, con requisitos y costes propios.
- Puede reactivarse si vuelven condiciones compatibles.
- El linaje no está extinguido porque una unidad viable sobrevivió.
- No se debe atribuir a la protocélula inicial una espora bacteriana, endospora u otra maquinaria moderna sin una evolución que la justifique.

**B. Protección extraordinaria de jugabilidad [F]**
- Si se desea proteger una partida que de otro modo terminaría, se puede estudiar una única intervención de emergencia por linaje/partida.
- Debe mostrarse como concesión del juego, no como dormancia.
- Puede comenzar un nuevo intento del mismo jugador dentro del mundo, pero si ninguna unidad biológica sobrevivió, el linaje anterior queda extinguido y el nuevo intento debe recibir identidad de linaje nueva.
- Esta opción queda pendiente de aprobación del PO. No implementar automáticamente.

### R5 — Extinción y memoria del jugador

Si no existe descendencia ni unidad biológica viable, y tampoco se usa una protección [F] aprobada:
- El linaje queda extinguido.
- Se conserva el cuaderno, las fichas, los hábitats descubiertos, los registros y la historia del linaje extinto.
- No se conservan el organismo activo, su energía, su reserva de evolución ni las posibilidades de herencia como si siguieran vivos.
- Recomendación de continuidad: permitir iniciar un linaje nuevo en el mismo mundo procedural, conservando semilla y estado del planeta/hábitat cuando sea posible. Es una preferencia de diseño para validar con el PO, no una obligación biológica.
- La opción de comenzar otro mundo se puede estudiar cuando exista progresión planetaria completa.

Esto hace que una extinción tenga consecuencias reales sin borrar el progreso de exploración del jugador.

### R6 — Registro determinista de nacimiento, muerte y eventos

Para cada individuo:
`organismo_id`, `linaje_id`, `padre_id`, generación, rasgos heredados, variaciones, semilla/evento de nacimiento y eventos relevantes.

Eventos mínimos:
- Nacimiento/división.
- Variación transmitida.
- Selección del organismo controlado.
- Entrada y salida de dormancia, si existe.
- Muerte.
- Extinción del linaje.

Los identificadores no deben depender del orden accidental de fotogramas. Una opción técnica a evaluar es derivarlos de la semilla del mundo, el identificador del progenitor y un contador local de nacimientos, guardando ese contador y los identificadores ya asignados.

`especie_id` permanece separado. No es necesario implementar especiación ni árbol completo en ORIGIN 001.

## 4. Estado de decisión por regla

| Regla | Recomendación | Estado |
|---|---|---|
| R0 protección antes de primera división | Mantener como concesión de juego | Propuesta |
| R1 muerte definitiva individual | Aceptar | Compatible con decisión del PO |
| R2 continuar con descendiente viable | Aceptar | Compatible con decisión del PO |
| R3 herencia separada de recurso ADN | Adoptar esta separación conceptual; definir la transferencia de puntos después | Propuesta |
| R4 dormancia real solo si existe unidad viable; rescate [F] separado | Adoptar distinción | Propuesta |
| R5 extinción conserva registros; nuevo linaje puede empezar en mismo mundo | Preferencia recomendada | Pendiente de confirmación |
| R6 registro genealógico y reproducible | Aceptar como base | Compatible con decisión del PO |

## 5. Decisiones que todavía requiere el PO

1. ¿Aprueba que la protección de R0 sea una concesión de jugabilidad antes de la primera división?
2. ¿Mantiene una transferencia provisional del 50 % de recurso no gastado al descendiente elegido para probar, o prefiere no transferir recurso hasta que el nuevo sistema evolutivo esté definido?
3. ¿Permite una única protección [F] después de la primera división, separada por completo de la dormancia biológica?
4. ¿Un linaje nuevo tras extinción comienza en el mismo planeta/semilla? Recomendación: sí, si la partida conserva el mundo.
5. ¿La reserva de evolución conserva el nombre «ADN» en HUD con una explicación de que es una abstracción, o se evalúa otro nombre?

No se necesita bloquear la arquitectura de identificadores mientras se resuelven los porcentajes; sí debe bloquearse la implementación final de las consecuencias de muerte hasta que el PO decida.

## 6. Pruebas previstas para implementación posterior

- Muerte antes de la primera división.
- Muerte con una hija y con varias hijas viables.
- Cambio manual de organismo controlado.
- Cambio automático cuando no se elige.
- Muerte de todos los descendientes.
- Supervivencia mediante una unidad en dormancia creada previamente.
- Protección [F] una vez y repetición del escenario.
- Extinción y conservación del cuaderno.
- Nuevo linaje en el mismo mundo.
- Guardar/cargar durante selección de descendiente.
- Guardar/cargar después de una muerte y antes de la siguiente división.
- Misma semilla y mismo orden de nacimientos = mismos identificadores.
- Migración de versión de guardado probada en PC y Moto G54.

**Limitación:** esta propuesta no sustituye una prueba de equilibrio ni el test de persistencia. No se implementó ni probó.
