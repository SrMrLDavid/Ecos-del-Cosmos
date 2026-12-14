# Propuesta: editor de criatura inmersivo (I-019)

**Estado: concepto APROBADO por el PO el 2026-12-13 (precisiones en §8). Ubicación: opción A elegida (entrada 012, entre la 011 y la integración). ADN: parte se pierde al morir (§9). Sin implementar ni probar.** Reemplaza el «elegir 1 de 3 adaptaciones» de `DISENO_PROTOCELULA.md §7/§8`. El PO dijo que le parece bien la idea y que Claude decida lo mejor; como cambia el alcance de ORIGIN 001, la ubicación en la estructura sigue pendiente de su autorización (§6).

## 1. Qué se verificó y qué no
- **Verificado (SporeWiki, página «Creature Creator»):** el cuerpo de Spore es maleable y tiene una columna que se esculpe; hasta 228 partes funcionales en siete categorías (boca, sentidos, extremidades, manos, pies, armas, detalles); cada parte cuesta puntos de ADN y las más potentes cuestan más; hay deshacer/rehacer, atajos para duplicar, simetría y voltear piezas; toda criatura necesita boca para guardarse.
- **Verificado (wiki de Thrive):** su editor da 100 puntos de mutación por sesión, no acumulables; poner, mejorar o quitar un organelo cuesta puntos; cada entrada al editor es una generación.
- **No verificado:** qué cambia exactamente Dark Injection en el editor. La página del autor solo dice que recrea elementos de Darkspore y amplía las posibilidades creativas de Spore (última versión pública Beta 2.3.2, enero de 2019); la página de SporeWiki no se pudo abrir. Lo que sigue se apoya en Spore y Thrive, **no en Dark Injection**. Si el PO me dice qué función de ese mod le gusta, la incorporo.
- Thrive tiene archivos de licencia GPL: se usa solo como referencia de diseño, sin copiar código.

## 2. La propuesta en una frase
Un editor **dentro del mundo** (no un menú): tras dividirte, la célula se acerca a la cámara en su propio hábitat; la moldeas y le pones partes donde quieras sobre su superficie, pagando con **ADN**, y **cada decisión cambia cómo nada, come y sufre** (ya previsto en `DISENO_PROTOCELULA.md §7b`).

## 3. Lo que combina lo mejor de las referencias
| Idea | De dónde | Cómo queda aquí |
|---|---|---|
| Forma libre del cuerpo | Spore | 3-5 nodos de «columna» arrastrables (unión suave de esferas, ya soportado por el modelado de campo de distancia) + radios en X/Y/Z. Rangos de forma limitados por la etapa y ampliados en etapas posteriores |
| Colocar partes a gusto | Spore | Se arrastra una parte sobre la superficie: posición, orientación (sigue la normal), tamaño y **simetría activable** (por defecto, espejo) |
| Presupuesto de ADN | Spore y Thrive | El ADN **se acumula** (a diferencia de Thrive) con divisiones y presiones superadas; cada parte tiene coste de ADN y además **coste de mantenimiento de energía** en el juego, para que más partes no sea siempre mejor |
| Evolución con ritmo | Thrive | El editor se abre en cada división (una «generación»); no hay editor libre en cualquier momento |
| Qué partes hay | Diseño propio | Las **presiones** del hábitat (calor, UV, corriente, escasez…) **desbloquean** partes; el editor no ofrece todo desde el inicio. La evolución sigue siendo evolución, no un juguete |
| Consecuencias reales | Diseño propio | La **geometría decide la función**: flagelo atrás = empuje hacia adelante, de lado = giro; boca más grande o más adelante = más alcance pero más arrastre; sensores a un lado = percepción direccional; vacuola grande = más reserva y más arrastre |
| Ver el efecto antes de pagar | Diseño propio | Panel en vivo: empuje, arrastre, gasto de energía, alcance de absorción, tolerancias, coste de ADN y mantenimiento; la célula **nada en su sitio** con la animación real de locomoción |
| Comodidad | Spore | Deshacer/rehacer, rotar/acercar con gestos, reiniciar a lo guardado, **una boca (citostoma) obligatoria solo si se elige fagocitosis**; guardar variantes |
| Herencia | Diseño propio | La hija nace con tu genoma más una variación pequeña; puedes pasar a controlarla (ya diseñado) y editar **a quien controlas** |

## 4. Cómo encaja en el código actual (sin cambiar lo existente)
- `Genoma` ya guarda `rx/ry/rz` + lista de partes y `preparar()` convierte todo en cápsulas del campo de distancia. Se extiende cada parte con `{tipo, pos (dirección en la superficie), escala, espejo}` y el cuerpo con los nodos de columna.
- `datos/partes.json` (ya con coste y texto) añade: ADN, mantenimiento, rangos de tamaño, qué parámetros físicos modifica y qué presión la desbloquea. `Datos.ESQUEMAS` valida.
- Los parámetros físicos (empuje, arrastre, absorción…) se **calculan en una función pura** a partir del genoma, para probarla en headless sin pantalla.
- El editor usa `Entrada`/`EntradaTactil` (E004) para cámara y arrastre, y `Calidad` para limitar la complejidad máxima (**número de primitivas del campo de distancia por nivel**: es la restricción dura en el Moto g54).

## 5. Riesgos honestos
1. **Rendimiento del remodelado en el teléfono:** reconstruir la malla mientras se arrastra puede ser caro. Plan: remodelar a baja resolución durante el arrastre y completo al soltar. **No medido**: depende de los datos del laboratorio de rendimiento en el Moto g54.
2. **Táctil:** colocar partes con el dedo sobre una superficie curva es más difícil que con ratón. Habrá que probarlo en el teléfono y probablemente iterar.
3. **Equilibrio:** la libertad de colocar abre estrategias rotas. Se mitiga con costes de mantenimiento, arrastre por geometría y un banco de pruebas automático que busque combinaciones degeneradas.
4. **Alcance:** es más trabajo que las 3 adaptaciones. No se debe esconder dentro de la 011.

## 6. Qué cambia en la estructura de ORIGIN 001 (**RESUELTO el 13-dic: el PO eligió la opción A; ya aplicada en `ORIGIN_001.md`**)
Antes: 010 Mundo celular · 011 Célula y etapa · 012 Integración · 013 Validación. Ahora: 012 Editor de criatura · 013 Integración · 014 Validación. Opciones que se evaluaron (se conservan como historial):
- **A (recomendada):** crear una entrada propia «Editor de criatura» **entre la 011 y la 012**, con su propia validación y compilación interna. Exige renumerar 012-013 → 013-014 en los docs (lo hago solo con tu autorización) y no altera lo ya aprobado de las otras entradas.
- **B:** meterlo dentro de la 011. Menos documentos que mover, pero esa entrada crece mucho y la entrega #6 se retrasa.
- **C:** dejar las 3 adaptaciones en ORIGIN 001 y mover el editor a ORIGIN 002. Menos riesgo para 001, pero tu idea queda para después.

## 7. Decisiones que se necesitaban del PO (las 4 respondidas el 13-dic; ver §9)
1. ¿Aprobar el concepto de §2-§3 tal como está, o qué cambiarías?
2. ¿Opción A, B o C de §6?
3. ¿Qué te gusta concretamente de Dark Injection que quieras que incluya?
4. ¿El ADN debe poder perderse (p. ej. al morir) o solo ganarse?

## 8. Precisiones del PO (2026-12-13) y cómo superar a Spore
**Cómo se abre (dicho por el PO):** cuando el jugador junta lo necesario para evolucionar, aparece un botón con forma de ADN («Evolucionar») que lleva al editor, como un menú o minijuego. **Interpretación de Claude, por confirmar:** evolucionar (editor, gasta ADN) y dividirse (linaje) son acciones separadas; el botón aparece al reunir el ADN necesario, y los requisitos de división de `DISENO_PROTOCELULA.md §6` no cambian. El umbral exacto saldrá de `datos/` y se afinará probando.

**Meta del PO: que no sea igual a Spore, sino mejor y más actual** (Spore es de 2008). Ideas de Claude, todas **propuestas sin probar**, ordenadas por lo que más diferencia:
1. **Esculpir como arcilla, pensado para el dedo:** además de nodos de columna, empujar y estirar la superficie blanda directamente; Spore se diseñó para ratón. Riesgo: coste de remodelado en el teléfono.
2. **Prueba en el agua real:** el panel en vivo no es solo números; la célula nada en una corriente de muestra con la física del hábitat, y ves cómo reacciona el cambio.
3. **Pistas del propio mundo, sin texto de tutorial:** si la presión es la corriente, las partes útiles brillan sutilmente; no hay una lista que te diga qué elegir.
4. **Fantasma de la generación anterior:** superpuesto en transparencia para comparar lo que cambiaste.
5. **Árbol de linaje:** ves tus generaciones y puedes volver a la forma de un ancestro.
6. **Mutaciones espontáneas:** al abrir el editor el entorno te propone 2-3 variaciones azarosas coherentes con la presión; las aceptas, las modificas o las ignoras. Mezcla sorpresa y control.
7. **Partes con nombre y función científica real** (flagelo, cilios, vacuola, fotopigmento…), cada una con su explicación breve, sin partes «de fantasía» en esta etapa.
8. **Código de criatura:** copiar tu genoma como un texto corto para compartirlo o guardarlo. Es ligero y no necesita servidor.
9. **Funciona en equipos modestos:** el límite de complejidad lo fija `Calidad` (E004), no el capricho del diseño.

## 9. Respuestas del PO a §7 y lo que se toma de Dark Injection (2026-12-13)
- **Estructura:** la recomendación (A) le pareció bien → entrada 012 «Editor de criatura»; las antiguas 012 y 013 pasan a 013 y 014. DB #7 pasa al editor; la candidata a cierre es DB #8 (**propuesta de Claude derivada de esto, el PO puede ajustarla**).
- **ADN al morir:** el PO aprueba que se pierda. Propuesta de Claude: **se pierde una parte del ADN sin invertir** (el gastado ya está en el genoma); si hay hija, continúas como ella conservando el resto; el porcentaje sale de `datos/` y se afina probando. Los números no están fijados.
- **Dark Injection** (descripción que pegó el PO; **no la verifiqué con la fuente**, el texto parece una descripción generada: tomarla con cautela): mod de Spore Aventuras Galácticas que quita casi todas las restricciones del editor. Lo que cuenta: más de 650 piezas de Darkspore; piezas de otras fases (incluida la célula); piezas invisibles para criaturas flotantes; complejidad sin límite y ADN gratis; altura, anchura y escalado ampliados; **asas cuadradas para mover piezas sobre un eje con precisión**; cámara libre arriba y abajo; texturas, patrones y más de 90 efectos visuales; unas 20 habilidades nuevas; un editor de células 3D con columna modificable; piezas desbloqueables jugando; **«Modificador Genético» para editar la criatura en fases avanzadas**; **guardado forzado**; 5 interfaces y 4 fondos; compartir criaturas dentro de aventuras.
- **Qué aprovechar (propuesta):**
  1. **Asas de precisión por eje** para mover/escalar partes (además del arrastre libre): útil con el dedo.
  2. **Cámara libre** alrededor y arriba/abajo del cuerpo.
  3. **Rangos de forma y escala amplios**, que crecen con las etapas.
  4. **Editor reutilizable en etapas futuras** (equivalente al «Modificador Genético»): se diseña desde ya como módulo, no como pantalla de una sola etapa.
  5. **Modo libre/creativo separado de la campaña**, sin costes ni límite de complejidad más allá del que soporte el equipo: da la libertad de Dark Injection sin romper el presupuesto de ADN de la partida. **Idea nueva de Claude, no aprobada.**
  6. Pinturas/patrones de membrana y efectos visuales: valor estético, **fuera de ORIGIN 001** salvo lo mínimo (color); se registra para versiones posteriores.
- **No se toma:** ADN gratis y sin límites dentro de la campaña (choca con la evolución con presión que el PO aprobó), ni piezas de fantasía ajenas a la etapa.
