# Calidad visual y rendimiento: objetivos permanentes

**Regla:** la optimización no autoriza a empobrecer el juego. Primero se decide qué debe verse, luego cómo conseguirlo barato. Si algo no cabe en el teléfono, se busca otra técnica; solo se baja contenido como último recurso y siempre por la política de degradación, nunca en silencio.

## 1. Meta visual
Acercarse a la presentación de juegos hechos con motores de última generación **en lo que el ojo percibe**: profundidad atmosférica, luz con dirección y color, materiales con translucidez y humedad, movimiento secundario, composición y color. No se pretende igualar lo que no se puede en este hardware (iluminación global en tiempo real, trazado de rayos, geometría masiva).

## 2. Pilares (qué debe cumplir toda escena)
1. **Lectura:** silueta y color claros, siempre se entiende qué importa.
2. **Luz y atmósfera:** una luz principal con dirección y color (el de la estrella), niebla por capas, luz que se atenúa con la profundidad.
3. **Materiales:** translucidez y reborde fresnel en cuerpos blandos y agua, brillos húmedos, partículas suspendidas.
4. **Movimiento:** deformación secundaria (cuerpos que reaccionan), derivas lentas, nada completamente estático.
5. **Acabado:** mapeo tonal, color graduado, brillo suave en lo emisivo.

## 3. Lo que el renderizador Compatibility permite (verificado en la documentación de Godot 4.5; a validar en 4.7.2 y en el teléfono)
**Disponible:** resplandor (glow), niebla de profundidad y altura, mapeo tonal, ajustes de color (brillo, contraste, saturación), MSAA 3D, supermuestreo, lectura de textura de pantalla y de profundidad en shaders, post-procesado con un cuadrado a pantalla completa, sondas de reflexión (2 por malla), 8 luces por malla.
**No disponible:** SSAO, reflejos en pantalla, iluminación global, niebla volumétrica, profundidad de campo, subsuperficie, decals, FXAA, TAA, shaders de cómputo, proyectores de luz.
Fuente: [Overview of renderers — documentación de Godot](https://docs.godotengine.org/en/4.5/tutorials/rendering/renderers.html). Que una función exista en la lista no asegura que la GPU del teléfono la soporte bien: por eso cada una se prueba en una escena de prueba (entrada 004).

## 4. Técnicas candidatas para lo que falta (cada una se valida antes de adoptarla)
| Efecto buscado | Técnica barata | Riesgo | Cómo se valida |
|---|---|---|---|
| Subsuperficie / gelatina | Reborde fresnel + emisión interna + capas translúcidas (ya probado en la célula) | Bajo | Teléfono |
| Volumétrico falso (haces de luz, plumas) | Conos translúcidos aditivos + partículas en CPU con degradado | Bajo | Teléfono |
| Oclusión ambiental falsa | Color de vértice horneado en la malla procedural | Nulo | PC |
| Cáusticas | Textura procedural pequeña (128 px, RGBA8) animada en el suelo | Bajo (evitar texturas de punto flotante) | Teléfono |
| Profundidad de campo falsa | Niebla + desenfoque por capas de partículas | Medio | PC/teléfono |
| Calidad dinámica | Escala de resolución 3D dinámica según FPS y degradación por prioridad (§6) | Medio: hay que comprobar el modo de escalado disponible en Compatibility | Prueba en 004 |
| Tirones al compilar shaders | Pre-calentar shaders durante la carga dibujando fuera de pantalla | Bajo | Medición de tiempos por fotograma |
| Lejanía | Impostores y distancia: mallas con menos detalle, animación a menor frecuencia (la célula ya anima a 30 Hz en baja calidad) | Bajo | PC |
| Repetición | Instancias individuales (el MultiMesh en el menú causó avisos en PowerVR; el de la célula funciona, se vigila) | Medio | Teléfono |
| Planeta | Malla procedural con colores de vértice (sin texturas); resolución por calidad; LOD por distancia en ORIGIN 002 | Medio | Teléfono |

## 5. Presupuestos (provisionales; se calibran con la compilación interna #2 en el Moto g54)
| Concepto | Teléfono (calidad automática) | PC modesto |
|---|---|---|
| Fotogramas | ≥ 30 sostenidos (meta 45 en menús) | ≥ 30 en calidad baja |
| Triángulos visibles | ≤ 150 000 | ≤ 400 000 |
| Llamadas de dibujo | ≤ 150 | ≤ 300 |
| Luces dinámicas | ≤ 3, sin sombras en tiempo real en la etapa celular | ≤ 4 |
| Partículas | ≤ 800 | ≤ 2 500 |
| Memoria del juego | a medir | a medir |
Los valores se escriben en datos y se verifican en cada compilación con el contador de la pausa.

## 6. Política de degradación (orden de lo primero que se recorta)
1. Resolución de render (escala dinámica) → 2. cantidad de partículas → 3. frecuencia de animación y de simulación visual → 4. efectos de posproceso → 5. alcance de la niebla y las luces → 6. detalle de geometría.
Nunca se recorta de forma automática: la silueta, la luz principal, la niebla por capas ni la deformación blanda del cuerpo, porque son la identidad visual.
**Calidad alta aditiva:** los niveles altos *suman* efectos (más partículas, mejor planeta, cáusticas, brillo); el nivel bajo no es una versión fea, es la base bien compuesta.

## 7. Puerta de calidad por entrada
Cada entrada con dibujo nuevo entrega: captura antes y después en PC, medición (FPS, llamadas de dibujo, memoria) y, en su compilación interna, prueba en el Moto g54. Sin eso no se cierra.


## Presupuesto visual de impactos — 27-dic-2026

El primer modelo de colisión devuelve un presupuesto determinista de 12–32 fragmentos. La coreografía lo escala por `Ajustes.factor_particulas()`: fractura principal limitada a 10–24 mallas, reacreción a 8–32 nodos y partículas CPU reducidas por el perfil. La meta es que calidad baja conserve una lectura clara del contacto/fractura sin pagar el coste de calidad alta. Estos topes son iniciales; medir p95, memoria y estabilidad en PC Radeon/Moto g54 antes de fijarlos como presupuesto definitivo.
