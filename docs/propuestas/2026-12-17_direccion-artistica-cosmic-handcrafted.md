# Dirección artística propuesta: Cosmic Handcrafted Stop-Motion

**Fecha:** 2026-12-17  
**Autor:** ChatGPT, a partir de la propuesta del PO.  
**Estado:** dirección artística en exploración; no es un estilo final aprobado ni implementado.  
**Propósito:** construir una identidad propia para Ecos del Cosmos mediante materiales y escenarios de apariencia artesanal, combinados con atmósfera cósmica y misterio.

## 1. Idea central

**Un universo vivo que parece construido y animado artesanalmente**, donde organismos, planetas, objetos y civilizaciones tienen una materialidad reconocible.

La dirección puede combinar:
- Plastilina y superficies moldeadas.
- Cartón, papel, capas recortadas y pliegues.
- Tela, fieltro, fibras, madera y materiales naturales.
- Miniaturas y escenarios de diorama.
- Atmósfera extraña, melancólica, curiosa y a veces inquietante.

Referencias de estudio indicadas por el PO: *King Kong* (1933), *Jason y los Argonautas* (1963), *Alicia* (1988, Jan Švankmajer), *El extraño mundo de Jack*, *El cadáver de la novia*, *Coraline*, *Pinocho de Guillermo del Toro*, *Wallace y Gromit*, *El fantástico Sr. Zorro*, *Mary y Max*, *Kubo y la búsqueda samurái*, *Isla de perros* y la saga *Little Nightmares*.

Se estudian sus principios visuales y sensaciones; no se copian diseños de personajes, escenarios, encuadres distintivos ni identidades protegidas.

## 2. Pilares visuales

### A. Materialidad táctil
Las superficies deben sugerir que fueron modeladas, recortadas, cosidas, lijadas o moldeadas:
- Irregularidad sutil en el contorno.
- Rugosidad y reflectancia diferenciadas.
- Variación suave del color.
- Bordes de papel/cartón donde corresponda.
- Pequeñas uniones, capas, costuras o huellas de moldeado solo cuando aporten lectura.

Evitar convertir cada superficie en un ruido de textura muy marcado. El detalle artesanal debe leerse a la distancia normal de cámara sin competir con la silueta.

### B. Diorama y escala
Los escenarios pueden sentirse como maquetas habitables:
- Composición por planos y capas.
- Profundidad clara entre primer plano, zona jugable y fondo.
- Elementos ambientales con escala exagerada cuando ayude a transmitir lo microscópico o lo cósmico.
- Encuadres que destaquen detalles sin impedir el control del jugador.

No es necesario construir cada planeta como una maqueta física literal. El diorama es un lenguaje de composición, no una regla geológica.

### C. Fantasía extraña y atmósfera
Tomar de *Little Nightmares* la capacidad de crear misterio, escala, tensión ambiental y narración visual, sin copiar sus personajes, monstruos, edificios, siluetas ni composición reconocible.

El contraste entre lo adorable, lo frágil, lo monumental y lo inquietante puede convertirse en un rasgo propio de Ecos del Cosmos.

### D. Movimiento artesanal
Utilizar principios del stop motion de manera selectiva:
- Poses con intención y anticipación.
- Pausas pequeñas entre acciones.
- Cambios de pose perceptibles.
- Deformación orgánica moderada en cuerpos blandos.
- Contacto y peso legibles.
- Cadencia escalonada en animaciones elegidas.

No aplicar stop motion rígido a toda la simulación.

## 3. La estética debe variar con el material y el mundo

No todos los planetas ni organismos deben parecer plastilina. La identidad se consigue con un sistema coherente de materiales, no con una única textura repetida.

| Elemento | Lenguaje material posible |
|---|---|
| Protocélulas | Gel, membrana translúcida, plastilina húmeda, pequeñas irregularidades orgánicas |
| Microorganismos | Formas blandas, cápsulas, membranas, superficies semitranslúcidas |
| Minerales y chimeneas | Arcilla cocida, roca rugosa, capas sedimentarias y cristales |
| Hielo y océanos subsuperficiales | Capas translúcidas, superficies opacas, bordes quebrados |
| Vegetación | Fibras, fieltro, papel plegado y formas moldeadas, según biología del mundo |
| Civilizaciones | Arquitectura de cartón, madera, cerámica, fibras o materiales propios de cada especie |
| Espacio y cosmos | Maqueta oscura, capas, polvo, niebla ligera y objetos luminosos; no convertir las estrellas en papel por obligación |

La apariencia artesanal debe representar el mundo y sus materiales; no implica que la naturaleza ficticia esté literalmente hecha de papel o plastilina.

## 4. Menús, interfaz y cinemáticas

La dirección debe extenderse a todo el producto, no solo a las criaturas.

**Menú principal**
- Sensación de objeto físico o pequeño escenario.
- Capas, recortes, sombras y animaciones discretas.
- Elementos con textura sutil, sin sacrificar lectura.

**HUD**
- Paneles limpios y legibles.
- Iconos de apariencia moldeada o recortada cuando ayude.
- Jerarquía tipográfica clara.
- No ocultar variables críticas detrás de adornos.

**Cuaderno y fichas**
- Inspiración en cuaderno de campo, atlas artesanal o archivo de explorador.
- Diagramas, siluetas, anotaciones y etiquetas de certeza [R]/[H]/[X]/[F].
- Separar la información de juego rápida de la explicación científica ampliada.

**Cinemáticas**
- Composición de miniaturas y capas.
- Cámara lenta y precisa, no innecesariamente pesada.
- Luz y sonido como guías de atención.
- Relación visual entre universo, planeta, hábitat y organismo.

## 5. Stop motion sin perjudicar la respuesta del juego

Distinguir:
- **Simulación y control:** movimiento continuo para cámara, desplazamiento del jugador y lectura del entorno.
- **Animaciones de personaje:** cadencia escalonada selectiva, poses y deformaciones.
- **Cinemáticas:** ritmo más pausado y planos cuidadosamente compuestos.
- **UI:** transiciones breves y discretas, no saltos constantes.

Se puede estudiar una cadencia de poses de 10–15 fotogramas por segundo para algunas animaciones cercanas, pero no es una regla global ni una tasa aprobada. El control, la física y la cámara no deben volverse torpes por imitar la captura cuadro a cuadro.

Evitar destellos, saltos de cámara o parpadeo que puedan resultar molestos o afectar accesibilidad.

## 6. Compatibilidad y rendimiento

La dirección debe ser viable en Godot 4.7.2 Compatibility y en dispositivos modestos.

Prioridades:
- Formas y siluetas claras antes que texturas enormes.
- Materiales reutilizables y atlas.
- Texturas contenidas y variantes por paleta cuando sea posible.
- Geometría modular e instanciación.
- Evitar depender de transparencias complejas, muchas luces dinámicas, volumetría costosa o posprocesado pesado.
- Iluminación sencilla y efectos opcionales.
- LOD por distancia y presupuestos por escena.
- Animaciones con bajo número de huesos/controles cuando proceda.
- Pruebas de visibilidad y legibilidad en pantallas pequeñas.

No se fijan todavía resoluciones, límites de polígonos o número de luces. Deben medirse y documentarse en el PC real y Moto G54, no asumirse por anticipado.

## 7. Flujo artesanal de producción

1. Referencia y silueta en Krita o herramienta 2D equivalente.
2. Diseño de materiales y paleta.
3. Modelo o recurso 2D/3D con topología y escala apropiadas.
4. Materiales y texturas propias.
5. Rig/animación según el tipo de organismo.
6. Exportación en formato compatible con Godot (preferentemente glTF/GLB para 3D).
7. Integración en Godot con variantes de calidad.
8. Prueba visual y de rendimiento en hardware objetivo.
9. Registro de autoría y licencia.

El uso de herramientas externas no implica que sus salidas sean automáticamente aptas para el juego. Revisar topología, UV, materiales, animación, escala, licencias y rendimiento.

## 8. Estados y decisiones

| Elemento | Estado |
|---|---|
| Concepto artesanal general | Idea expresada por el PO; dirección en exploración |
| Plastilina, cartón, papel y sensación stop motion | Referencias del PO |
| Atmósfera misteriosa tipo Little Nightmares | Referencia de estudio, no copia |
| Aplicación a menús, HUD, cinemáticas y criaturas | Propuesta de alcance visual |
| Materiales finales y paleta oficial | Pendiente |
| Técnica de animación escalonada | Pendiente de prototipo |
| Presupuestos gráficos en Moto G54 | Pendiente de medir |
| Integración en ORIGIN 001 | No implementada |

## 9. Criterios de aceptación para futuros prototipos visuales

Un prototipo debe:
- Ser reconocible como parte de Ecos del Cosmos sin imitar una obra concreta.
- Mantener lectura clara de la silueta y el estado del organismo.
- Diferenciar visualmente materiales relevantes.
- Ser consistente entre juego, menú y cinemática.
- No exigir texturas gigantes ni efectos incompatibles.
- Mantener controles y cámara cómodos.
- Probarse en PC y Moto G54.
- Registrar las limitaciones si una técnica solo funciona en hardware superior.

**Conclusión:** la propuesta no es «hacer todo de plastilina». Es construir un lenguaje visual artesanal, táctil, misterioso y cósmico que pueda adaptarse a diferentes materiales, formas de vida y escalas, manteniendo rendimiento y legibilidad.
