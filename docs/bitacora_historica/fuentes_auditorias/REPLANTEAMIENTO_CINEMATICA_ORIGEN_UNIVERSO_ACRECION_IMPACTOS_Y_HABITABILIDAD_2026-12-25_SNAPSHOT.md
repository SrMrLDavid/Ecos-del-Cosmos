<!-- Snapshot histórico de auditoría/diseño. Fuente exacta: docs/auditorias/REPLANTEAMIENTO_CINEMATICA_ORIGEN_UNIVERSO_ACRECION_IMPACTOS_Y_HABITABILIDAD_2026-12-25.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 92a5a44529428e0fc07b51071ab544d160161f77. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Replanteamiento de la cinemática: origen del universo, acreción, impactos y habitabilidad

**Fecha:** 25-dic-2026  
**Estado:** propuesta de diseño e investigación; no es canon narrativo ni implementación aprobada.  
**Ámbito:** ORIGIN 001 / Entrada 010A (diagnóstico de la cinemática actual) y requisitos de continuidad para etapas posteriores.  
**Regla:** no fusionar PR, no modificar `main`, no importar código/activos externos sin auditoría y aprobación.

## 1. Problema observado por el PO

La secuencia actual no permite distinguir con claridad:
- si chocan asteroides entre sí, un asteroide contra un protoplaneta, dos embriones planetarios o varios cuerpos;
- cuál es el cuerpo objetivo y cuál el impactor;
- si el choque produce cráter, eyección, erosión, fusión, fragmentación o acreción;
- de dónde procede la masa del planeta final;
- cómo el cuerpo adquiere su forma final, se diferencia y se enfría;
- por qué el resultado sería apto para vida terrestre, alienígena o para ninguna.

La implementación actual de `cinematica_inicio.gd` usa cuerpos esféricos simples, los oculta al llegar al impacto, crea ondas y partículas, escala el cuerpo central y anima una capa fundida roja que luego desaparece. La primera mejora de acreción añade ocho fragmentos pequeños que se eyectan y regresan. Esto no constituye una simulación física de fragmentación planetaria ni demuestra conservación de masa. La revisión visual previa encontró problemas de escala/legibilidad; la versión posterior amplió fragmentos y acercó cámara, pero requiere CI y revisión visual del nuevo head SHA antes de afirmar resultado.

## 2. Qué dice la ciencia (y qué no)

### 2.1 Acreción y choques

La formación de planetas terrestres comienza con polvo y condensados que forman guijarros, planetesimales y embriones planetarios. La gravedad favorece acumulación y colisiones. Durante la acreción tardía, los impactos entre embriones de gran tamaño pueden ser energéticos y alterar profundamente los cuerpos.

La hipótesis de impacto gigante es el modelo principal para el origen de la Luna: un gran impacto entre la proto-Tierra y otro cuerpo planetario expulsó material caliente que terminó formando un disco de escombros y, posteriormente, la Luna. El modelo general está bien establecido como hipótesis principal, pero los detalles, geometría y evolución del impacto siguen siendo materia de investigación.

No debe afirmarse que todos los planetas nacen por una única colisión entre dos planetas completos. Tampoco que toda colisión planetaria explota y destruye ambos cuerpos. Según masa, velocidad, ángulo, densidad, estructura interna y estado térmico pueden ocurrir:
- acreción/merger: ambos cuerpos se unen en gran parte;
- impacto rasante / hit-and-run: el impactor roza, pierde o transfiere parte de su material y puede continuar;
- erosión: se desprende una fracción del manto/corteza;
- eyección y disco de escombros: parte del material queda en órbita;
- disrupción: un cuerpo se fragmenta de forma extensa; la gravedad puede volver a reunir parte de los fragmentos;
- impactos menores: cráter, fusión local, eyección y depósitos, sin destruir el planeta.

La destrucción total no es el resultado visual predeterminado. En colisiones de masas comparables suele requerirse energía muy alta y geometría suficientemente frontal; impactos oblicuos pueden ser rasantes.

### 2.2 Evolución posterior

La energía de acreción e impactos puede fundir grandes regiones o producir océanos de magma. La diferenciación separa materiales densos hacia el interior y deja materiales menos densos en capas externas. La superficie se enfría, se forma corteza y los gases liberados/volátiles contribuyen a la atmósfera e hidrosfera. Este proceso no es instantáneo: la cinemática puede comprimir escalas temporales, pero debe representarlo como una sucesión de etapas, no como un cambio de color.

Un planeta recién formado no equivale a un mundo habitable. Habitabilidad depende de múltiples variables: masa/gravedad, composición, órbita y energía recibida, retención atmosférica, inventario y estado del agua/volátiles, actividad geológica, química, protección frente a radiación y evolución estelar, entre otras. La vida no está garantizada por estar en una zona habitable ni por tener océanos.

### 2.3 Referencias científicas principales

- NASA, formación de la Luna y disco de escombros: https://science.nasa.gov/moon/formation/
- Nature Reviews Earth & Environment, revisión de acreción terrestre: https://www.nature.com/articles/s43017-022-00370-0
- National Academies, hipótesis de impacto gigante y límites del modelo: https://www.nationalacademies.org/read/26522/chapter/8
- National Academies, impactos y disrupción de cuerpos planetarios: https://www.nationalacademies.org/read/26522/chapter/9
- National Academies, océanos de magma y evolución atmosférica: https://www.nationalacademies.org/read/26522/chapter/11
- NASA, Tierra inmediatamente posterior a su formación: https://science.nasa.gov/astrobiology/learning-resources/alp/earth-right-after-it-formed/

## 3. Nueva estructura propuesta de la cinemática

La cinemática debe seleccionar un escenario coherente según la semilla, el sistema, la masa/composición de los cuerpos y el tipo de planeta final. No mostrar todos los tipos de colisión en una sola secuencia confusa.

### Secuencia visual por etapas

1. **Sistema protoplanetario:** estrella joven, disco de gas/polvo, regiones de material y cuerpos en formación. Mostrar escalas y órbitas legibles.
2. **Crecimiento:** polvo/guijarros se agrupan en planetesimales; algunos cuerpos crecen y limpian parcialmente sus órbitas. No convertir miles de partículas en objetos físicos individuales.
3. **Identificación del evento:** establecer visualmente dos cuerpos concretos (objetivo e impactor), con tamaño, color/material, trayectoria y plano orbital distinguibles. Cámara debe enseñar el acercamiento y el punto de contacto.
4. **Contacto y deformación:** comprimir/estirar siluetas, crear zona de choque y onda de choque; evitar que el impactor simplemente desaparezca.
5. **Resultado específico:** elegir uno: fusión/acreción; impacto rasante; cráter/eyección; disco de escombros; disrupción/reacreción. El resultado debe depender de parámetros y ser visualmente distinto.
6. **Reacreción y remodelación:** material eyectado sigue trayectorias orbitales/gravitacionales, parte cae, parte escapa y parte puede formar satélites/anillos. Mostrar el contorno del cuerpo creciendo y cambiando, no solo cambiar un shader.
7. **Diferenciación y enfriamiento:** capas internas esquemáticas, núcleo denso, manto, corteza que se solidifica, volcanismo/desgasificación y posible condensación de agua si las condiciones lo permiten.
8. **Evaluación ambiental:** mostrar variables del mundo resultante (gravedad, temperatura, atmósfera, agua/volátiles, actividad, radiación/órbita) y dejar claro que habitabilidad es potencial, no garantía de vida.
9. **Transición al mundo jugable:** acercamiento a una región superficial coherente con el planeta y el hábitat elegido.

## 4. Cómo distinguir los eventos en pantalla

| Evento | Lectura visual imprescindible | Consecuencia |
|---|---|---|
| Asteroide–asteroide | Dos cuerpos pequeños identificables; contacto y fragmentación local | Escombros, agregación parcial o dispersión |
| Asteroide–planeta | Planeta permanece como objetivo dominante; proyectil pequeño y cráter visible | Eyección local, cráter, material depositado |
| Protoplaneta–protoplaneta | Dos cuerpos de escala comparable, aproximación lenta legible y contacto deformante | Fusión, impacto rasante, disco o disrupción según parámetros |
| Múltiples planetesimales–embrión | Flujo de cuerpos pequeños con impactos separados | Crecimiento gradual y superficie bombardeada |
| Disrupción y reacreción | El cuerpo se fragmenta en masa coherente, parte escapa y parte permanece ligada | Remanente y/o nuevo cuerpo por reacreción |

Reglas de puesta en escena:
- Mantener una silueta de referencia y etiquetas discretas/leyenda durante el evento: objetivo, impactor, material eyectado, material ligado/escape.
- Una pausa breve antes del contacto puede permitir comprender la trayectoria; después, cámara no debe perder el punto de impacto.
- Mostrar el contacto antes del destello; el destello no debe ocultar la física.
- Evitar partículas diminutas como única representación de fragmentos planetarios.
- Mostrar fragmentos de varios tamaños y una masa de escombros reconocible; usar LOD por distancia.
- Diferenciar eyección balística, órbita, escape y reacreción mediante trayectorias y velocidades.
- No hacer desaparecer un cuerpo al instante del contacto sin explicar adónde fue su masa.

## 5. Física de juego y arquitectura técnica

No simular la hidrodinámica de planetas completos en tiempo real en el dispositivo objetivo. Separar:
1. **Modelo determinista de evento:** entradas (masas relativas, radios, densidades, velocidades, ángulo, composición/estado térmico); salida (tipo de resultado, fracción retenida/eyectada/escapada, energía/calor, disco/remanente).
2. **Presentación cinematográfica:** animaciones artísticas y fragmentos controlados que representan el resultado calculado.
3. **Contabilidad de masa simplificada:** la masa del impactor se reparte entre cuerpo final, fragmentos ligados, material escapado y satélites/disco; registrar tolerancia y no crear/destruir masa sin causa declarada.
4. **Gravedad radial:** fuerza hacia el centro del cuerpo para escombros y objetos cercanos, con integración estable y límites de velocidad/tiempo; la gravedad no debe aplicarse a todas las partículas de la escena indiscriminadamente.
5. **Física orbital:** fragmentos ligados pueden orbitar; fragmentos con energía suficiente escapan; los que intersectan superficie pueden reacrecer. No forzar todos a caer en línea recta al núcleo.
6. **Estados materiales:** roca, metal, hielo/volátiles y material fundido con parámetros simplificados de densidad, resistencia, temperatura y respuesta visual.

La fórmula de energía cinética E = 1/2 mv² es útil para ordenar la energía de impacto, pero por sí sola no decide la fractura. Se necesitan masa relativa, velocidad relativa, ángulo, estructura/densidad, gravedad y umbrales calibrados. No usar «dureza» y «durabilidad» como si fueran suficientes para predecir un choque planetario.

## 6. Repositorios y herramientas aportados por el PO: auditoría preliminar

### Godot Destruction Plugin — Jummit
https://github.com/Jummit/godot-destruction-plugin  
MIT para código; assets indicados CC0. Convierte una malla prefracturada en cuerpos rígidos. README recomienda preparar fragmentos con Cell Fracture en Blender y habla de 5–20 piezas; declara pruebas en escenas pequeñas. Útil para props/rocas/fragmentos cercanos, no es un simulador de planetas ni fractura geofísica. No integrar sin prueba en 4.7.2 y presupuesto de cuerpos.

### Godot Voxel Destruction — Terabase Studios
https://github.com/Terabase-Studios/Godot-Voxel-Destruction  
MIT. Destrucción voxel con daño, debris, MultiMesh y operaciones multihilo; documentación menciona configuración Rust/GDExtension para ciertas funciones. Candidato para terreno/roca destructible en etapas jugables, pero no necesario para la cinemática de acreción planetaria. La dependencia nativa y el coste de build multiplataforma deben probarse; no asumir que corre en el PC antiguo ni en Android.

### Destructibles-CSharp — ZachAR3
https://github.com/ZachAR3/Destructibles-CSharp  
El README actual indica Godot 4.6+ .NET, Godot 4.7.2 y .NET 8; permite fractura prehecha y en tiempo de ejecución. Aunque la versión actual del motor coincide, cambia el proyecto a .NET/C# y añade toolchain/runtime, por lo que no se adopta sin prototipo separado, prueba de exportación y medición. La ficha del Asset Library muestra CC0, pero verificar LICENSE y derechos de cada archivo/versión antes de reutilizar.

### Gravity Fields — Venorrak
https://github.com/Venorrak/gd-gravity-fields  
El proyecto declara Godot 4.5+, gravedad esférica y otras formas. La tienda indica MIT, versión marcada inestable y dependencia de debug_draw_3d para ciertas visualizaciones. Candidato para estudiar conceptos de gravedad radial en una rama de prueba; no copiar ni integrar automáticamente. Inspeccionar versión, licencia de dependencias, API y compatibilidad exacta con Godot 4.7.2.

### Política de adopción

- No incorporar Unity/Unreal plugins al proyecto Godot.
- No introducir C#/.NET ni GDExtension como dependencia del núcleo sin demostrar beneficio y portabilidad.
- Preferir una implementación GDScript ligera propia para el modelo de evento y gravedad radial básica.
- Para fragmentos visuales, valorar mallas prefracturadas de baja cantidad o geometría procedural propia.
- Mantener el sistema visual independiente del cálculo; el mismo resultado puede representarse con distintos niveles de detalle.
- Registrar licencia por archivo/activo, versión, commit, procedencia y modificaciones en CREDITOS/manifest.
- Hacer prototipos aislados; no añadir addons externos a PR #62 como reacción inmediata.

## 7. Restricciones de rendimiento

El proyecto prioriza Godot 4.7.2 Compatibility, GPU antigua y móviles modestos. Por tanto:
- No usar cientos de RigidBody3D simultáneos para representar un planeta.
- Limitar fragmentos físicos activos; los lejanos pueden ser animación determinista o MultiMesh.
- Godot documenta MultiMesh como forma eficiente de dibujar muchas instancias, pero no permite culling individual de cada instancia del conjunto; dividir por grupos espaciales.
- Compatibility no tiene HDR y tiene límites de iluminación/postprocesado; la lectura debe depender de silueta, movimiento, contraste y encuadre, no de bloom volumétrico.
- Crear escalas de calidad: alta (más fragmentos), media (menos fragmentos), baja (mallas simplificadas y trayectorias precomputadas).
- Medir FPS, memoria, draw calls y tiempos de carga en Windows/Radeon y Android real; CI llvmpipe no sustituye esas pruebas.

## 8. Relación con el misterio de la manzana encerrada y el nuevo universo

La cinemática debe poder abrir un universo generado por semilla sin cerrar la explicación del misterio. Propuesta:
- Separar el origen cosmológico observable (expansión, galaxias, estrellas, discos, mundos) de la anomalía narrativa de la manzana.
- No presentar como hecho científico que un universo entero se crea literalmente por el recipiente ni que la materia recuerda su forma.
- Introducir indicios visuales/sonoros ambiguos, si el PO lo aprueba, sin explicar todavía si el Eco es memoria, huella física, observación incompleta o algo distinto.
- Cada semilla puede generar universo/sistema/planeta/hábitat distintos; las reglas cosmológicas comunes permanecen estables, mientras el misterio se revela gradualmente.
- La historia antigua del PO debe conservarse como fuente independiente y compararse antes de fusionar conceptos.
- El misterio y su causalidad siguen no canónicos hasta aprobación explícita.

## 9. Criterios de aceptación visual y técnica

La nueva cinemática no se considera lista hasta que:
- una persona pueda identificar qué cuerpos chocan sin explicación oral;
- se vea contacto, deformación y consecuencia física, no solo destello;
- el destino del material sea legible (cuerpo final, órbita, satélite, escape o reacreción);
- la forma final se reconstruya ante la cámara con transición reconocible;
- el estado térmico/geológico evolucione de forma coherente;
- el planeta no se declare habitable sin mostrar variables/condiciones que lo justifican;
- las órbitas no converjan por error ni los fragmentos atraviesen el planeta de forma inexplicable;
- se pruebe con Compatibility y modo de baja calidad;
- pruebas automáticas, capturas del mismo SHA y paquete estén vinculados;
- PO pruebe el ZIP exacto y apruebe expresamente.

## 10. Decisiones y límites

**Recomendación:** rediseñar la secuencia de formación como un evento de acreción seleccionable y legible. No exigir una explosión total de planeta a planeta. El evento principal podría ser un impacto entre un embrión y un cuerpo menor o un impacto gigante oblicuo que produzca disco de escombros, si el escenario generado lo justifica.

**No aprobado todavía:** canon de la manzana, elección del evento definitivo, addon externo, simulación voxel, C#/.NET, integración de gravedad radial en runtime, nueva secuencia de cámara y cambio de la apertura.

**No es una nueva entrada oficial:** este informe es investigación/requisito de continuidad. La aceptación de 010A sigue pendiente; 010B no se inicia sin autorización expresa.
