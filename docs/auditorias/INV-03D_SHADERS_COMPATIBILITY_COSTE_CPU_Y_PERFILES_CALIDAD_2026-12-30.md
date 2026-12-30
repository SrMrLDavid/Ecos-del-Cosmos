# INV-03D — Shaders de arranque, Compatibility y coste de CPU / perfiles de calidad

> Fecha: 2026-12-30  
> Rama documental: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR: #70 (abierta, draft; sin fusionar)  
> Commit base de esta revisión: `cb1eca978fd7a41b14494753c6d61a72a5482e20`  
> Método: inspección estática de scripts, JSON y escenas del flujo activo; contraste con documentación oficial de Godot 4.7. No se ejecutó Godot ni se midieron FPS, memoria, temperatura o tiempos de CPU.

## 1. Resultado ejecutivo

La ruta actual de arranque evita depender de una biblioteca grande de shaders externos. Se encontraron **tres shaders escritos dentro de scripts activos**: un shader 2D para el logotipo del menú y dos shaders 3D para ondas. Son cortos, no hacen búsquedas de textura ni recorren grandes cantidades de datos por píxel. Su sintaxis y los modos declarados corresponden a elementos documentados para Godot 4.7; esto no equivale a demostrar que compilan en el proyecto o en el controlador del equipo objetivo.

Los riesgos de rendimiento más relevantes de esta ruta no son esos tres shaders, sino:
- partículas `CPUParticles3D`, cuya simulación ocurre en CPU;
- deformación de la malla corporal y apéndices mediante GDScript;
- actualización por fotograma de 210 moléculas y de 3–8 microbios mediante MultiMesh;
- ausencia de un criterio de memoria RAM en la selección automática de calidad.

Se identificó además una **discrepancia entre dos decisiones del propio código**: el menú evita MultiMesh por una preocupación de compatibilidad móvil, pero la etapa celular sí utiliza cuatro recursos MultiMesh. No se afirma que el uso celular esté roto; la contradicción exige una prueba explícita en los dispositivos objetivo.

## 2. Shaders que llegan al flujo activo

| Uso | Archivo | Tipo / modo | Operación principal | Resultado estático |
|---|---|---|---|---|
| Logotipo del menú | `scripts/vista/menu.gd` | `canvas_item` | Mezcla colores papel/arcilla, grano matemático y una franja de relieve. | Localizado, pequeño y sin lectura de texturas. |
| Ondas de la cinemática | `scripts/vista/cinematica_inicio.gd` | `spatial`; `unshaded`, `blend_add`, `cull_disabled`, `depth_draw_never` | Calcula un borde tipo Fresnel con `NORMAL` y `VIEW`; controla transparencia con `alfa`. | No usa texturas ni bucles; esfera de onda de 40 segmentos radiales y 20 anillos. |
| Pulso de la etapa celular | `scripts/etapas/celula/escena_celula.gd` | `spatial`; añade `fog_disabled` | Mismo principio de borde angular, con color azul verdoso y transparencia variable. | Un único shader breve; esfera de 48 segmentos radiales y 24 anillos. |

### 2.1 Detalle del menú

El shader `SOMBRA_LOGO` se aplica a dos etiquetas superpuestas del logotipo. Calcula una transición de papel claro a arcilla, una variación pseudoaleatoria por posición y un relieve tenue. No utiliza `SCREEN_TEXTURE`, mapas externos, ruido cargado ni efectos de pantalla completa.

El fondo vivo del menú crea:
- nieve de partículas CPU: `int(160 × factor_particulas)`;
- partículas de luz CPU: `int(26 × factor_particulas) + 4`;
- moléculas como nodos individuales: `int(24 × factor_particulas) + 6`;
- una criatura cuya malla se deforma por código.

El script declara que las moléculas del menú se crean como `MeshInstance3D` individuales y no con MultiMesh, por temor a que este último use una textura flotante no soportada por algunos móviles en Compatibility.

### 2.2 Cinemática y etapa celular

La onda de la cinemática es una concha esférica transparente con borde brillante. La onda de la etapa celular utiliza el mismo tipo de cálculo, añade `fog_disabled` y se escala para representar el pulso que se expande. En la revisión no aparece un shader de pantalla completa ni una dependencia de shader externo para estos efectos.

La cinemática construye sus fases con geometría procedural y puntos:
- expansión temprana: 90 grupos de 60 puntos = 5.400 puntos;
- galaxia: muestra de 9.000 puntos y hasta 45 luces de nebulosa;
- sistema joven: 1.800 puntos del disco de polvo/gas, más cuerpos y pistas orbitales;
- origen celular: 260 puntos.

Los puntos se reúnen en una `ArrayMesh` de primitivas de puntos por fase; no son miles de nodos individuales. El orquestador prepara una fase siguiente antes de la transición y libera las anteriores tras el cambio. Por ello conviene medir también el pico transitorio durante los fundidos, no solo una captura estable de cada fase.

## 3. Primera etapa: cantidades y actualización

### 3.1 Parámetros de simulación

`SimCelula` define:
- 210 moléculas en total, distribuidas entre tres tipos;
- 3–8 microbios sensoriales, determinados de forma reproducible por semilla;
- la IA de microbios utiliza un paso fijo de 0,033333 s (aprox. 30 actualizaciones/s).

El catálogo `microbios.json` marca explícitamente como simplificación jugable —no como comportamiento biológico demostrado— que los microbios identifiquen el origen del pulso y se alejen deliberadamente. Esta pasada no altera esa decisión científica ni el comportamiento.

### 3.2 MultiMesh en la etapa celular

`escena_celula.gd` crea:
- **tres MultiMesh** para las moléculas, uno por tipo, con 70 instancias cada uno (210 en total);
- **un MultiMesh adicional** para los microbios, con entre 3 y 8 instancias.

En cada fotograma se actualizan las transformaciones de las 210 moléculas y, para los microbios, transformación y color individual. Es un número acotado, no miles o millones de instancias. El beneficio de MultiMesh es agrupar el dibujo de muchas copias de una misma malla; la lógica de actualización por instancia sigue ejecutándose en GDScript.

La documentación de Godot 4.7 describe MultiMesh como instanciación GPU de una sola primitiva y señala diferencias de precisión de color en Compatibility (componentes empaquetados a 16 bits). No dice que MultiMesh esté globalmente prohibido en Compatibility. Tampoco garantiza la compatibilidad de todos los controladores móviles concretos.

### 3.3 La contradicción de MultiMesh que debe probarse

| Menú | Etapa celular |
|---|---|
| Evita MultiMesh y crea moléculas como `MeshInstance3D` individuales. El comentario explica que algunos móviles podrían no soportar una textura flotante usada por MultiMesh. | Usa tres MultiMesh de 70 moléculas y un MultiMesh de 3–8 microbios. |
| Justificación: precaución de compatibilidad móvil. | Dependencia real del flujo jugable inicial. |

En la etapa celular revisada, el código asigna formato de transformación, malla, cantidad de instancias y, para los microbios, colores por instancia. No se observó que el script crease una textura flotante propia ni que utilizara `custom_data` de MultiMesh. La documentación general de Godot no resuelve la duda sobre el controlador móvil al que se refiere el comentario del menú.

**Clasificación:** posible inconsistencia de criterio / riesgo de compatibilidad por verificar, no fallo confirmado. Antes de tocar el runtime conviene ejecutar una escena mínima de prueba con esos mismos cuatro MultiMesh en Compatibility sobre el PC antiguo y al menos un Android representativo. Si funciona, revisar el comentario del menú como deuda documental; si falla, diseñar una alternativa común.

## 4. Partículas y CPU

Godot documenta que `CPUParticles3D` simula el movimiento de las partículas en CPU aunque el dibujo se procese en GPU. Es una elección razonable para ampliar compatibilidad con dispositivos antiguos, pero no es gratuita: el número de partículas sí importa para el procesador.

La tabla traduce las fórmulas actuales del proyecto a cantidades aproximadas por perfil (los valores se convierten a entero mediante `int`, que descarta la fracción):

| Emisor / elementos | Fórmula | Baja (0,35) | Media (0,70) | Alta (1,00) |
|---|---:|---:|---:|---:|
| Nieve del menú (CPU) | 160 × factor | 56 | 112 | 160 |
| Luces del menú (CPU) | int(26 × factor) + 4 | 13 | 22 | 30 |
| Moléculas de menú (nodos, no partículas) | int(24 × factor) + 6 | 14 | 22 | 30 |
| Nieve marina celular (CPU) | 220 × factor | 77 | 154 | 220 |
| Piedras de suelo (nodos, depende del hábitat) | int(70 × factor) | 24 | 49 | 70 |
| Pluma de chimenea (CPU, hábitats con chimenea) | int(140 × factor) | 49 | 98 | 140 |
| Gotas atmosféricas (nodos, hábitat atmosférico) | int(55 × factor + 10) | 29 | 48 | 65 |

Estos valores **no se suman como una sola escena**: menú y Protocélula son escenas distintas, y piedras, pluma de chimenea y gotas dependen del tipo de hábitat. Los números de piedras, moléculas y criaturas son nodos/instancias de malla, no partículas CPU.

La selección de `CPUParticles3D` evita depender de la simulación GPU de partículas, que puede no estar disponible en hardware antiguo; sin embargo, la documentación de Godot indica que la simulación CPU no tiene el mismo rendimiento que la GPU y no puede escalar a las mismas cantidades. No hace falta migrar a GPU por principio: hay que medir el coste en el hardware previsto.

## 5. Criatura deformable: coste de geometría en CPU

`Criatura` no usa shaders propios ni MultiMesh para su cuerpo. Crea una esfera inicial de 28 segmentos radiales y 14 anillos, conserva sus direcciones e índices, y recompone los vértices y normales mediante GDScript para simular gelatina. Los apéndices se generan como tubos triangulados; la criatura puede añadir 30 cilios con varios tramos cuando obtiene esa mejora.

La actualización de deformación está limitada por `hz_animacion` del perfil:
- Baja: 30 Hz.
- Media: 60 Hz.
- Alta: 60 Hz.

La física visual de gelatina (resorte, estiramiento, giro) se actualiza por fotograma y la reconstrucción de malla se realiza cuando se alcanza el intervalo. Después de la primera división, la escena crea dos criaturas hijas además de la original; por tanto, hay hasta tres instancias de `Criatura` que pueden animarse a la vez. No se trata de un shader pesado: es trabajo de CPU y generación de geometría repetida. Es un objetivo claro para medir en la prueba de división.

El código tiene una salvaguarda de modo estático para la deformación y registra una prueba breve del cuerpo blando. No se debe interpretar esa salvaguarda como una medición de que todas las configuraciones de hardware cumplen el objetivo de FPS.

## 6. Selección de calidad y degradación automática

`datos/calidad.json` declara:

| Parámetro | Baja | Media | Alta |
|---|---:|---:|---:|
| Factor de partículas | 0,35 | 0,70 | 1,00 |
| Paso de modelado normal | 0,22 | 0,17 | 0,14 |
| Paso de modelado intermedio | 0,28 | 0,22 | 0,20 |
| Frecuencia de animación de malla | 30 Hz | 60 Hz | 60 Hz |
| MSAA | 0 | 0 | 2 | 
| Escala 3D mínima declarada | 0,60 | 0,70 | 0,75 |

La configuración automática:
- busca primero nombres de adaptadores gráficos que considera débiles (incluye la cadena `hd 4`), además de adaptadores por software;
- en escritorio considera el número de procesadores lógicos: hasta cuatro núcleos elige Media, con más elige Alta, salvo que el nombre del adaptador active la lista de débiles;
- en móvil elige Baja con cuatro núcleos o menos, y Media por encima de cuatro;
- apunta a 30 FPS;
- mide ventanas de 3 segundos y baja después de dos ventanas por debajo del 93 % del objetivo (aprox. 27,9 FPS);
- para recuperar calidad exige siete ventanas por encima de 30 × 1,35 = 40,5 FPS;
- cuando va a bajar, reduce primero escala de resolución 3D en pasos de 0,1 hasta el mínimo, y después recorta niveles de efectos.

El usuario puede fijar una calidad manual. En ese caso la degradación automática no actúa y la escala 3D se mantiene en 1,0. Es un control válido, pero significa que elegir manualmente Alta en hardware débil puede dejar al equipo sin la protección automática.

### 6.1 Lo que el selector automático no mide

La clasificación leída usa nombre del adaptador, si el sistema es móvil y cantidad de procesadores lógicos. No consulta la RAM disponible, la memoria de vídeo, la temperatura ni el ancho de banda. Por tanto, no puede certificar por sí sola el objetivo de Ecos de funcionar con 1–2 GB de RAM; esa meta necesita una prueba específica de memoria y un posible criterio adicional de calidad, que no se incorpora en esta entrega.

Para la AMD Radeon HD 4300/4500 mencionada en los requisitos del proyecto, el texto `hd 4` debería activar Baja **si** el nombre que devuelve Godot contiene esa secuencia. La cadena real devuelta por el driver no se ha podido comprobar en esta sesión. Debe confirmarse en el equipo.

## 7. Compatibilidad del renderizador

`project.godot` configura Godot 4.7.2 con `gl_compatibility` tanto para escritorio como móvil. Los tres shaders encontrados usan tipos y modos descritos en la documentación de Godot 4.7: CanvasItem, Spatial, `unshaded`, `blend_add`, `cull_disabled`, `depth_draw_never` y `fog_disabled`.

No se encontraron en estos shaders referencias a:
- buffers de pantalla ni lectura de color de pantalla;
- texturas de profundidad o normal de pantalla;
- mapas de sombras o efectos de pantalla completa;
- volumen de niebla;
- funciones exclusivas identificadas durante esta lectura como dependientes de Forward+.

Esto reduce el número de dependencias avanzadas, pero no garantiza que el resultado visual o los tiempos de compilación sean iguales en todos los controladores. La documentación de Godot distingue las capacidades de Compatibility y advierte que técnicas de renderizado disponibles en Forward+ pueden no estar disponibles en Compatibility.

## 8. Recomendaciones de verificación, sin cambios de runtime

1. **MultiMesh:** prueba aislada de exactamente 3 × 70 moléculas + 1 × 3–8 microbios en Compatibility; comprobar dibujo y colores en AMD HD 4300/4500 y Android.
2. **Criatura:** medir FPS y tiempo de CPU antes de la división y con tres criaturas activas, primero en Baja y después en Media.
3. **Partículas CPU:** registrar FPS/tiempo de CPU para cada tipo de hábitat en Baja; comprobar la pluma de chimenea y gotas atmosféricas por separado.
4. **Auto-calidad:** registrar el nombre del adaptador real devuelto por Godot; comprobar cuándo se activa Baja y si la degradación se comporta como está declarada.
5. **Memoria:** medir RAM de proceso y VRAM / memoria compartida en arranque, menú, cinemática y Protocélula. No inferir el cumplimiento del objetivo de memoria a partir del perfil de calidad.
6. **Resoluciones:** repetir en 1280×720 y en un tamaño móvil pequeño, revisando legibilidad, encuadre y controles.

No se aconseja migrar ahora `CPUParticles3D` a GPU, retirar MultiMesh, alterar frecuencias o cambiar perfiles: esas decisiones requieren medidas reales y pruebas en el hardware al que se destina el juego.

## 9. Evidencias de código

Hashes Git del contenido textual inspeccionado:

| Archivo | SHA Git abreviado |
|---|---|
| `juego/project.godot` | `7c0311188308` |
| `juego/datos/calidad.json` | `fdacbe1fb816` |
| `juego/datos/microbios.json` | `b04658d09299` |
| `juego/scripts/nucleo/ajustes.gd` | `2ac6a39f1417` |
| `juego/scripts/nucleo/calidad.gd` | `a5cde66334f5` |
| `juego/scripts/nucleo/vigilante_calidad.gd` | `74da2e1f34a1` |
| `juego/scripts/nucleo/cargador.gd` | `5ab23fb52c2f` |
| `juego/scripts/vista/menu.gd` | `41efebed6998` |
| `juego/scripts/vista/cinematica_inicio.gd` | `aac09ca7b6c3` |
| `juego/scripts/etapas/celula/escena_celula.gd` | `8034fd407d62` |
| `juego/scripts/etapas/celula/criatura.gd` | `dada62086d6e` |
| `juego/scripts/etapas/celula/decorado_micro.gd` | `7cb7a9c0f74c` |
| `juego/scripts/etapas/celula/sim_celula.gd` | `7919ad456eb6` |
| `juego/scripts/etapas/celula/microbios.gd` | `f08b7bed01d3` |

## 10. Fuentes técnicas consultadas

- [Godot 4.7 — MultiMeshes](https://docs.godotengine.org/en/4.7/tutorials/performance/using_multimesh.html): MultiMesh agrupa instancias de malla en una primitiva de dibujo; limita el culling por instancia.
- [Godot 4.7 — clase MultiMesh](https://docs.godotengine.org/en/4.7/classes/class_multimesh.html): define instanciación GPU y precisión de color en Compatibility.
- [Godot 4.7 — CPUParticles3D](https://docs.godotengine.org/en/4.7/classes/class_cpuparticles3d.html): nodo de partículas con simulación en CPU.
- [Godot 4.7 — Particle shaders](https://docs.godotengine.org/en/4.7/tutorials/shaders/shader_reference/particle_shader.html): las partículas CPU se simulan en CPU aunque puedan dibujarse con shaders de material.
- [Godot 4.7 — CanvasItem shaders](https://docs.godotengine.org/en/4.7/tutorials/shaders/shader_reference/canvas_item_shader.html).
- [Godot 4.7 — Spatial shaders](https://docs.godotengine.org/en/4.7/tutorials/shaders/shader_reference/spatial_shader.html).
- [Godot 4.7 — arquitectura interna del renderizador](https://docs.godotengine.org/en/4.7/engine_details/architecture/internal_rendering_architecture.html).

## 11. Estado de esta entrega

**Completado:** inventario de los tres shaders del flujo activo; análisis de sus operaciones; cantidades de puntos, MultiMesh y partículas derivadas del código; perfiles de calidad; lógica de degradación automática; detección de contradicción MultiMesh menú/Protocélula; límites de evaluación estática.

**Pendiente:** compilación real de shaders, pruebas de MultiMesh y CPUParticles en Compatibility, benchmarks en hardware antiguo y móvil, medición de RAM/VRAM y evaluación después de la división celular.

Este informe amplía el inventario y define pruebas concretas. No cambia el runtime ni declara certificado el rendimiento del juego.
