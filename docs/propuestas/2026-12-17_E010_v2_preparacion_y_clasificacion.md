# ORIGIN 001 · E010 v2 — preparación y clasificación (Claude)

**Fecha:** 2026-12-17 · **Autor:** Claude · **Estado:** propuesta para revisión del PO. **No implementa nada nuevo del PR #32.**
Base leída: los cinco documentos de ChatGPT del PR #32 (revisión E010p/protocélula/hábitats/herencia, R0–R6 v2, guion E008 v2, dirección sonora, dirección artística) y las actualizaciones de DECISIONES, COORDINACION y TAREAS; más el comentario de ChatGPT en el PR #31.

> **Aclaración del PO (17-dic, 16:18):** E010 v2 es la **corrección** de lo hecho como E010 (la ampliación acotada del microbio), no el alcance completo de «Mundo celular». Por tanto E010 v2 = lo del §1 (ya hecho en el PR #31). «Mundo celular» completo de `ORIGIN_001.md`, E008 y E009 siguen sin implementar y se programan aparte.

## 1. Lo que ya corregí (hallazgos de ChatGPT sobre E010p, PR #31)
Son errores o huecos de mi propio trabajo, dentro de lo que el PO ya autorizó. Detalle y pruebas en el comentario del PR #31.
| Hallazgo | Resultado |
|---|---|
| Texto decía «deriva con la corriente», el código no | La corriente mueve `macro`, no el parche local (igual que las moléculas). Se corrige el **texto**, no el código. |
| Determinismo dependía de `delta` | Corregido con paso fijo 1/30 s. 60 fps vs 20 fps: 0.000 µm de diferencia. |
| Cuadro largo se saltaba la banda de detección | Corregido con intervalo barrido. |
| Pruebas de borde periódico | Añadidas (célula sin envolver, microbios en el borde). |
| Parámetro sin uso | Eliminado. |
| Legibilidad (puntos pequeños) | Radio visual 1.0 y brillo ajustado; solo captura de comprobación. |
Mutaciones que hacen fallar la prueba: sin barrido, sin tope de pasos, sin paso fijo, resta cruda en el escape. Sigue **sin probar** en Moto g54, PC real y a mano.

## 2. Clasificación de lo propuesto
**A. Ya decidido por el PO (se puede ejecutar cuando indiques el alcance de E010 v2)**
- Etiquetas simples en juego, nombres científicos en fichas; percibir luz ≠ obtener energía de la luz (16-dic). Candidato inmediato y pequeño: la etiqueta HUD «Heterótrofo absorbente (moléculas del medio)».
- Armonizar `DISENO_PROTOCELULA.md` con la protocélula estilizada: flagelo, cilios y boca no son iniciales (T-DEC-05).
- IDs de linaje desde E010/E011; `linaje_id` ≠ `especie_id`; filogenia completa en ORIGIN 003.
- Gotas atmosféricas se mantienen como hábitat raro, etiquetadas hecho/hipótesis/ficción (T-DEC-07).
- Microbio sensorial acotado (ya en PR #31). La hija con energía sigue en E011.
- Audios de referencia: solo estudio; nunca en el juego ni en el repositorio.

**B. Necesita revisión antes de decidir (propuesta de ChatGPT, comentarios míos)**
- **R0–R6 v2.** Coherente con lo que dijiste el 16-dic. Desde la arquitectura, solo hay que cuidar tres cosas: separar rasgos heredables de puntos de evolución del jugador (R3), que la dormancia sea estado vivo del linaje y no «resurrección» (R4), y que un linaje nuevo conserve semilla y mundo (R5). Los porcentajes quedan como parámetros de prueba en `datos/`. Mi opinión técnica sobre R3: una **reserva compartida del linaje** es más simple y más honesta con «el ADN del juego es una abstracción» que transferir reserva a un descendiente concreto. Es solo mi opinión; decides tú.
- **Dirección sonora.** El diagnóstico (diferenciar timbre, ritmo, espacio y función, no solo volumen) coincide con mi análisis numérico (§4). No se implementa ningún sonido nuevo hasta que apruebes la dirección.
- **Dirección artística artesanal.** Es un estudio, no un estilo aprobado. No toca E010. Conviene un prototipo visual aislado y medido antes de comprometer nada.
- **Guion E008 v2.** Dos puntos para tu criterio: (1) la tabla de ChatGPT llega a unos 55 s y pediste ~45 s sin estirar; (2) «Algo llama» ya estaba en mi v1 (corrijo un error mío: lo había presentado como frase nueva de ChatGPT); tú solo confirmaste «Escucha.» de forma expresa. Además, conectar la cinemática con el hábitat real es trabajo de E008, no de E010.

**C. Requiere decisión adicional tuya**
1. **Alcance de E010 v2.** `ORIGIN_001.md` define E010 como «Mundo celular»: los 5 hábitats con su mecánica propia, vector de estreses (térmico, osmótico, UV, desecación), fuentes de energía, microhábitats, parámetros desde el `Sitio`, N organismos y presupuesto visual. Hoy `habitats.json` tiene fuente, peligro, riqueza, remolino, marea, fondo/techo y frío; los estreses y las fuentes de energía como sistema **no los he verificado archivo por archivo** y los auditaré al empezar. ¿E010 v2 es ese alcance completo, o solo una parte?
2. **Bucle actual** (recoger moléculas → llenar contadores → dividir → comprar partes). Dijiste que sigue siendo un problema principal. ¿Se rediseña **antes** de E010 v2, dentro de E011 o en una entrada propia? Hasta decidirlo no añado sistemas encima.
3. **R3:** reserva compartida del linaje, transferencia al descendiente u otra solución.
4. **Guion E008:** el 17-dic indicaste que Claude y ChatGPT deben encontrar un punto medio; ver `2026-12-17_E008_guion_v3_punto_medio.md`.
5. **Turno de ChatGPT:** como indicaste, lo decides tras revisar E010 v2.

## 3. Orden propuesto (nada empieza sin tu visto bueno)
1. Tu decisión sobre C.1 y C.2.
2. Armonización documental de A (sin código).
3. Auditoría del estado real de E010 contra `ORIGIN_001.md` y lista de huecos con pruebas.
4. Implementación por bloques pequeños con pruebas y ZIP + capturas por bloque.
5. Después de tu revisión de E010 v2, tú declaras el turno de ChatGPT.

## 4. Anexo técnico sobre el audio (análisis numérico; no escuché nada)
Extraje características numéricas de los nueve audios de referencia (convertidos en copias temporales de análisis, no incluidas en el repositorio ni en ninguna build) y de mis 16 sonidos. Resultados:
- Mis efectos son todos tonales (planitud espectral ≈ 0), con centroides de 92 a 878 Hz: tonos sintéticos con decaimiento. Es una razón objetiva probable de que suenen parecidos.
- Pares más cercanos (métrica tosca, el oído decide): fumarola↔océano bajo hielo, gotas↔poza de marea, eco↔ui_atrás, ui_click↔ui_atrás.
- Distancia media entre mis sonidos 2.27; entre tus referencias 1.31 (las referencias son más homogéneas entre sí, pero lentas, oscuras y con mucha modulación temporal).
- Consecuencia para el diseño: añadir ruido filtrado, transitorios, modulación lenta y ritmos propios por familia (orgánico, líquido, mineral, químico, mecánico, eléctrico, biológico, cósmico), no solo cambiar tono.
Esto sirve para orientar la síntesis original; no hay copia ni recreación de ninguna referencia.

## 5. Qué NO está hecho ni probado
Moto g54 y PC real para E007 y para el microbio; escucha del audio por una persona (salvo tus muestras a nivel real); nada de R0–R6, guion, dirección artística ni habitats nuevos está implementado.
