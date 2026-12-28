# Diseño de colisión planetaria multicuerpo y reacreción — ORIGIN 002

**Estado:** diseño preservado para implementación futura; no se declara implementado.  
**Referencia visual:** vídeo aportado por el PO en esta conversación. Se usa como referencia de ritmo y fenómeno, no se copian sus bloques, texturas, modelos ni composición visual.

## 1. Intención del PO

La cinemática debe poder mostrar que un mundo habitado o un sistema joven sufre un evento cósmico de gran escala. Dos o más cuerpos —planetas, protoplanetas, lunas o asteroides gigantes— pueden colisionar; parte de sus materiales se mezcla, otra parte se expulsa y una fracción vuelve a reunirse por gravedad para formar un remanente planetario. El remanente puede tener lunas, anillos, asteroides o cometas derivados de los restos.

La referencia de vídeo muestra visualmente fragmentación planetaria, dispersión de material y un nuevo cuerpo. La versión de Ecos del Cosmos debe ser original y coherente con su identidad artesanal: materiales de plastilina, cerámica, papel, cartón, madera y superficies orgánicas de aspecto hecho a mano, con iluminación cinematográfica y movimiento de stop-motion sutil; no estética voxel.

## 2. Diagnóstico del código actual (main, corte 28-dic-2026)

- `cinematica_inicio.gd` genera un sistema joven con varios cuerpos y órbitas, selecciona el cuerpo de mayor masa como impactor principal y añade **un solo proyectil** a la secuencia.
- El animador trabaja con una colección `proyectiles`, pero la escena actual solo agrega ese impactor principal.
- `ModeloColisionCosmica.calcular_reparto` puede recibir una lista de varias masas; la escena le pasa `[masa_impactador]`, por lo que el cálculo visual/físico actual es de objetivo + impactor.
- La captura de CI en torno al evento (24–28 s) confirma contacto y eyección de fragmentos. El planeta principal conserva casi toda su forma: todavía no es la destrucción/reacreción planetaria que describe el PO.
- PR #62 conserva una puesta en escena con varios proyectiles secuenciales, pero no equivale a un modelo agregado validado de masas por cuerpo. PR #67 y main conservan una trayectoria principal más controlada y el modelo de reparto.
- La comparativa completa está en `docs/auditorias/COMPARATIVA_PR62_PR65_PR67_MAIN_2026-12-27.md`.

## 3. Datos de cada cuerpo

Cada cuerpo participante debe aportar, como mínimo:

- Identificador y tipo: planeta, protoplaneta, luna o asteroide gigante.
- Masa, radio, densidad y gravedad superficial.
- Posición, velocidad, orientación, rotación y parámetros orbitales.
- Composición por capas: núcleo metálico, silicatos, corteza, hielo, agua y volátiles.
- Atmósfera y fracción de volátiles.
- Estado biológico: sin vida, vida microbiana, ecosistema complejo, refugios potenciales.
- Semilla determinista del evento.

No basta con usar el radio para representar el material: la composición y la masa de cada cuerpo deben participar en el resultado.

## 4. Algoritmo de evento

1. **Seleccionar el tipo de evento.** Distinguir `sobrevuelo`, `roce`, `impacto`, `impacto gigante` y `disrupción`.
2. **Resolver la geometría.** Para un evento `impacto`, la trayectoria prevista debe intersectar el radio combinado de los cuerpos en el instante de llegada. Un casi-acierto solo es válido si el algoritmo eligió `sobrevuelo`; nunca debe ocurrir por error en una cinemática etiquetada como impacto.
3. **Calcular la colisión.** Usar masas, velocidades relativas, momento lineal, energía aproximada, rotación y composición. La simulación puede ser simplificada, pero debe conservar de forma aproximada masa y momento y declarar qué material se pierde.
4. **Clasificar el resultado.** Determinar masa del remanente mayor, material reacretado, disco ligado, eyección que escapa, fragmentos y fracción de volátiles retenida.
5. **Reacreción.** Los fragmentos ligados pueden agruparse en un disco, anillos, lunas o volver al remanente. Los fragmentos que escapan pueden convertirse en asteroides o cometas según composición y órbita.
6. **Actualizar el mundo.** Mezclar las proporciones de materiales que sobreviven, generar capas internas, superficie, atmósfera, agua, temperatura y actividad geológica del nuevo planeta.

## 5. Secuencia cinematográfica objetivo

- Preparación orbital legible: el espectador identifica los cuerpos y entiende que la trayectoria conduce a una colisión.
- Contacto inequívoco y deformación inicial, no un simple roce.
- Onda de choque, fractura de corteza y expulsión de material.
- Separación visible de fragmentos de distintos tamaños; el núcleo y el manto deben tener un comportamiento visual distinto.
- Disco de escombros y mezcla de materiales de los cuerpos participantes.
- Reacreción por etapas, con fragmentos que se reúnen y otros que quedan en órbita o escapan.
- Presentación del remanente planetario, sus lunas/anillos y los restos que pasan a ser cometas o asteroides.

La cámara debe comunicar escala y causalidad. El efecto no debe ser una explosión genérica de partículas que desaparecen sin dejar consecuencias.

## 6. Consecuencias biológicas

La vida anterior no sobrevive automáticamente ni desaparece siempre. El resultado depende de la energía del impacto y de las condiciones posteriores:

- Esterilización global si el calentamiento, la pérdida de atmósfera u océanos supera los umbrales definidos.
- Supervivencia parcial si existen refugios profundos, subterráneos o acuáticos que mantengan condiciones viables.
- Extinción de ecosistemas complejos con supervivencia microbiana, si corresponde.
- En un mundo estéril, la vida nueva no aparece instantáneamente: el sistema debe evaluar agua líquida, química, fuentes de energía, estabilidad y tiempo geológico antes de permitir abiogénesis.

Esto permite que dos eventos similares produzcan historias distintas según la semilla, la composición y la biosfera inicial.

## 7. Rendimiento y escalabilidad

- Simular con detalle solo los cuerpos masivos participantes; no ejecutar una simulación N-body completa para miles de fragmentos.
- Representar restos con grupos de fragmentos, instancias, partículas y niveles de detalle; limitar la cantidad de objetos individuales.
- Mantener el cálculo físico en un modelo puro y comprobable, separado de la presentación visual.
- Usar semillas reproducibles para depurar y repetir una colisión.
- Medir CPU, RAM, GPU y tamaño de recursos en hardware objetivo. No asumir que un módulo Rust/C++ reduce automáticamente todos los costes.
- El render Compatibility debe conservar una variante de baja complejidad: menos fragmentos visibles, materiales sencillos y efectos escalables.

## 8. Pruebas de aceptación futuras

- Un evento `impacto` siempre produce contacto; un `sobrevuelo` puede pasar de largo.
- Dos, tres y más cuerpos contribuyen con sus masas y composición al resultado.
- La masa final se explica por remanente, disco ligado y material expulsado.
- Los fragmentos tienen destinos persistentes: reacreción, luna/anillo, asteroide o cometa.
- El nuevo planeta hereda material de los cuerpos participantes y su estado atmosférico/geológico deriva del resultado.
- La biosfera puede extinguirse, sobrevivir parcialmente o reiniciar su evolución; no aparece vida de forma arbitraria.
- El resultado es reproducible con la misma semilla y cumple presupuestos de rendimiento para hardware modesto.

## 9. Orden de implementación propuesto

A. Ampliar el modelo puro y sus pruebas con varias masas y composición.  
B. Validar geometría de impacto y evitar falsos casi-aciertos.  
C. Crear la secuencia visual de destrucción para dos cuerpos.  
D. Añadir tres o más participantes y reacreción.  
E. Conectar destinos de fragmentos y formación de lunas/cometas.  
F. Conectar supervivencia/extinción y evolución posterior.  
G. Perfilar y escalar efectos para PC de gama baja y móvil.

**Límite de alcance:** este diseño pertenece a ORIGIN 002. No cambia el criterio de aceptación de 010A ni autoriza iniciar 010B antes de que el PO pruebe y acepte el paquete 010A.
