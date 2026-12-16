# Propuesta pequeña y concreta: «microbio sensorial» y «hija con energía» (PARA REVISIÓN DEL PO)

**Fecha:** 2026-12-16 · **Autor:** Claude · **Estado:** propuesta de diseño. **No implementada.** El PO autorizó **estudiar y preparar el diseño, no implementarlo** (16-dic §7). Sin IA avanzada. **Coste de rendimiento: estimado, no medido.**
**Alcance:** el microbio sensorial **amplía formalmente ORIGIN 001** (si se aprueba); la hija con energía ya estaba planificada en E011.

## A. Microbio sensorial («vecino que oye el pulso»)
**Qué es.** Un organismo muy pequeño del ambiente (no rival, no se come, no te toca) que **reacciona a los pulsos**. Su función es que *el mundo responda* y que el jugador no se sienta solo.
**Cómo reacciona (autómata de 3 estados, determinista):**
| Estado | Qué hace | Se entra cuando |
|---|---|---|
| **Deriva** | Se mueve con la corriente + pequeña agitación | por defecto |
| **Sobresalto** | Se contrae y brilla ~0,4 s | el frente del pulso pasa por su posición (con un umbral propio de sensibilidad por individuo) |
| **Alejamiento** | Se desplaza ~2 s **en sentido contrario al origen del pulso** y vuelve a deriva | tras el sobresalto |
**Qué observa el jugador:** cada ~14 s el pulso recorre el agua y los microbios cercanos **se contraen y se apartan** de la fuente; algunos reaccionan **antes** que su célula porque son más sensibles, y **la dirección de su fuga indica de dónde viene el pulso**. El jugador aprende a *leer* el pulso mirando a los vecinos, antes de tener mecanorreceptor. Si pulsa su propio eco (futuro), reaccionan a él.
**Sonido (preparado, tras aprobar muestras):** cada microbio emite al sobresaltarse un **tono corto de altura única por individuo (semilla)** → primera prueba de firma sonora, sin comprometer el catálogo.
**Datos:** `{id, posicion, sensibilidad, estado, t_estado}`; semilla del mundo + índice → posición y sensibilidad. El estado **se recomputa**; no cambia el guardado (solo la semilla ya guardada).
**Rendimiento (estimado, a medir en el Moto g54):**
- Entidades: **3–8 por parche** (tope fijo).
- CPU: un paso O(1) por entidad y fotograma (comparar un radio del pulso con una distancia) → décimas de milisegundo. **No medido.**
- Render: malla pequeña **instanciada** (un solo dibujo) o la célula SDF reducida; sin luces ni sombras nuevas.
- Memoria: despreciable.
**Cómo crece después (ORIGIN 003, no ahora):** más individuos, alimentarse, ser presa, comunicarse entre sí; la interfaz `decidir(estado, entorno)` se amplía a **utilidad** con más estados. La estructura `Organismo` (§C) es la misma que usará la población.
**Pruebas propuestas:** (1) determinismo por semilla; (2) cada microbio reacciona cuando el frente pasa en su radio y no antes; (3) nunca sale del parche; (4) tiempo de actualización dentro de presupuesto; (5) **mutación:** si se anula la reacción, la prueba falla.
**Qué NO hace en v1:** no come, no se reproduce, no daña, no persigue, no se guarda su estado.
**Riesgo:** puede parecer «decoración» si el pulso ya se entiende por otros medios; por eso su valor es **comunicar la dirección del pulso**.

## B. Hija con necesidad de energía (E011)
**Qué es.** El descendiente que nace al dividirse: un organismo con **energía propia** y **comportamiento sencillo**, que **no solo sigue al jugador**.
**Comportamiento (reglas, sin aprendizaje):**
1. **Energía** 0–100 con consumo basal lento; muere si llega a 0 o si su membrana llega a 0.
2. **Necesito comer** (energía < 40 %): **quimiotaxis simple** → se orienta hacia la molécula visible más cercana dentro de su radio de percepción y la absorbe (como el jugador).
3. **Peligro:** si el peligro del hábitat en su posición supera un umbral, se mueve **contra el gradiente de peligro** (calor/rayos).
4. **Energía alta:** deriva y explora con la corriente; **cohesión débil** hacia el jugador (no lo persigue siempre).
5. **Pulso:** reacciona como el microbio (sobresalto/alejamiento) — mismo código.
**Herencia (ver reglas de muerte):** `linaje_id`, `padre_id`, una **variación heredable pequeña** (tamaño, velocidad o sensibilidad) sobre el rasgo del progenitor.
**Cómo encaja con lo ya diseñado:** `DISENO_PROTOCELULA.md` §6 dice «te sigue, absorbe, se aparta del peligro». Propongo **corregir** «te sigue» → «cohesión débil»: así cumple lo que el PO pidió (reaccionar, buscar recursos y evitar peligro «de acuerdo con sus capacidades»). Límite **4 descendientes simultáneos** (se mantiene).
**Rendimiento (estimado, no medido):** el coste que importa es la percepción de moléculas (hay 210 por parche): 4 hijas × 210 = 840 comprobaciones; se resuelve **muestreando cada 0,25 s** o con una rejilla simple → despreciable. **A medir en el Moto g54.**
**Pruebas propuestas:** determinismo; una hija con hambre encuentra comida; evita peligro; muere sin energía; control pasa a la hija al morir el jugador (regla R2); guardar/cargar con 4 hijas.

## C. Estructura común (lo que se prepara, no el comportamiento complejo)
`Organismo = {id, linaje_id, padre_id, posicion, velocidad, energia, membrana, rasgos, estado}` y `decidir(estado, entorno) → accion`. Jugador, hija y microbio comparten datos y `decidir()` (el jugador usa la entrada). **Es lo único que se «prepara» para ORIGIN 003.**

## D. Qué necesito del PO
1. ¿Apruebas **implementar** el microbio sensorial (con los topes: 3–8, sin comer, sin guardar estado) como ampliación **de alcance**? Si no, queda documentado.
2. ¿Corriges «te sigue» → «cohesión débil» en `DISENO_PROTOCELULA.md` (lo haría yo)?
3. ¿Entra la **firma sonora del microbio** como primera prueba (tras aprobar las muestras)?
4. ChatGPT debe revisar la parte biológica (¿qué ejemplos reales de respuesta a vibración justifican [R]/[X]?) antes de decidir.
