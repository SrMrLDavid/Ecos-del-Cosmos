# Reconstrucción histórica 17 — Dirección artística y reglas de materiales

**Estado:** reconstrucción temática derivada del texto íntegro del Anexo 05; no es el archivo Markdown original recuperado como artefacto independiente.  
**Proyecto:** Ecos del Cosmos.  
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.  
**Versión de la fuente contenedora en esta rama:** blob SHA `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.  
**Localización exacta:** líneas 2839–2874 del contenedor.  
**Nombre original citado:** `Ecos_del_Cosmos_Direccion_Artistica_y_Reglas_Materiales.md`.  
**SHA-256 atribuido al archivo fuente local al consolidar:** `e089846a97d089fb9f3ff8d33fcab48b0a9625d22dceaccf2d135d841afe3a24`. Este hash se conserva como dato histórico del contenedor; no demuestra que el archivo independiente esté hoy disponible ni se ha recalculado contra una copia independiente.

## 1. Transcripción íntegra del Anexo 05

La siguiente transcripción conserva el contenido del anexo sin reescribir sus reglas ni convertir sus propuestas en decisiones actuales.

# Dirección visual propuesta — Ecos del Cosmos

## Intención

Un mundo tridimensional estilizado de baja complejidad, con una identidad retro-futurista limpia. No se busca imitar literalmente los gráficos pixelados de los primeros juegos 3D ni perseguir realismo fotográfico. La idea es combinar volumen 3D, texturas y recursos 2D cuidadosamente elegidos, y una cámara que se adapte a la actividad.

## Reglas de arte

- **Geometría 3D sencilla:** siluetas claras, terreno con volumen, montañas, cuevas y objetos que puedan rodearse.
- **Paletas controladas:** pocos colores por bioma, con variaciones materiales justificadas por el planeta.
- **Texturas 2D estilizadas:** texturas pintadas o pixel-art con filtrado coherente; resolución modesta y repetición inteligente.
- **Elementos 2D donde resulten útiles:** iconos, interfaz, entradas del cuaderno, partículas, plantas pequeñas o criaturas tipo billboard cuando la perspectiva lo permita.
- **Cámaras opcionales sobre el mismo mundo:** primera persona por defecto; tercera persona, diagonal y superior como alternativas. Cambiar la cámara no crea mundos distintos.
- **Cinemáticas dirigidas:** la cámara podrá colocarse fuera de las vistas habituales para mostrar la llegada de la célula al planeta.
- **Rendimiento como regla artística:** evitar depender de sombras caras, transparencias excesivas, demasiadas luces dinámicas, modelos de alto detalle o simulación de todo el planeta a la vez.

## Ciencia y materiales

- Los elementos reales y sus propiedades comprobadas conforman una base científica común cuando el sistema físico de ese lugar coincide con el nuestro.
- La presencia, abundancia, isótopos, impurezas, mezclas minerales, presión, temperatura y atmósfera de cada planeta pueden variar; por eso el mismo elemento o mineral puede presentarse de otro modo, sin cambiar arbitrariamente la química conocida.
- Sistemas solares que compartan condiciones y química podrán compartir tablas de materiales. Otros lugares podrán incorporar compuestos, minerales y fases desconocidos.
- Los elementos ficticios deben identificarse como ficticios y tener propiedades internas coherentes: estabilidad, densidad, dureza, conductividad, reactividad, límites de temperatura y usos posibles.
- Para mundos con leyes físicas diferentes, el juego deberá definir qué regla cambia y cómo afecta las propiedades observables; no basta con cambiar nombres o colores.
- Los nombres locales pueden variar sin que cambie la identidad científica del material. Un recurso ficticio puede cumplir una función parecida al hierro, pero su composición y límites deben estar definidos de forma original.

## Regla de desarrollo

Primero demostrar movimiento, cámara, terreno y colisiones en una zona pequeña. Después añadir segmentos de terreno, vegetación, agua y estratos. Solo entonces evaluar la excavación, los biomas extensos y la simulación ecológica.

---

## 2. Lectura estructural del anexo

El anexo contiene tres capas que deben mantenerse relacionadas, pero no confundirse:

1. **Identidad visual:** mundo 3D estilizado de baja complejidad; no fotorealista y no limitado a imitar el pixel art de los primeros juegos 3D.
2. **Reglas materiales y científicas:** variación planetaria de abundancias, depósitos, mezclas, isótopos y condiciones; identidad química estable para elementos reales; propiedades explícitas y límites para materiales ficticios.
3. **Secuencia de validación:** primero una zona pequeña con movimiento, cámara, terreno y colisiones; después terreno segmentado, vegetación, agua y estratos; al final, excavación, biomas extensos y simulación ecológica.

La tercera capa es una regla de orden de trabajo, no una prueba de que esas fases se hayan ejecutado o aprobado.

## 3. Relación con el Anexo 06 y el Anexo 07

- El [Anexo 06 — Diseño de ciencia, elementos y recursos](../08_INVENTARIO_14_ANEXOS_DEL_REGISTRO_MAESTRO.md) desarrolla el modelo de datos: elemento, material, depósito local y nombre local; añade identificadores estables, composición, propiedades, procedencia geológica, usos, riesgos e indicador real/ficticio. Su fuente íntegra está en el mismo Registro Maestro, líneas 2875–2932.
- El [Anexo 07 — Guía de dirección visual](../08_INVENTARIO_14_ANEXOS_DEL_REGISTRO_MAESTRO.md) amplía el lenguaje retro, liminal, dreamcore, weirdcore y surrealista; trata escalado, chunks, presupuesto gráfico, accesibilidad y convivencia de 2D, 2.5D y 3D. Su fuente íntegra está en líneas 2933–2977.
- El Anexo 05 y el Anexo 07 no deben colapsarse en una sola versión: comparten temas, pero el 05 fija reglas materiales y una propuesta de mundo 3D de baja complejidad, mientras el 07 agrega una gramática visual y un plan de evolución gráfica más amplio.

## 4. Reconciliación con la dirección posterior del proyecto

Esta sección es una comparación editorial para evitar que una propuesta histórica se convierta por accidente en una orden vigente. No modifica la transcripción anterior.

| Tema | Anexo 05 (corte histórico) | Contexto posterior que debe cotejarse | Tratamiento |
|---|---|---|---|
| Estilo | 3D estilizado, retro-futurista limpio, geometría simple | El PO ha expresado después una preferencia artesanal: plastilina, papel, cartón, madera, stop-motion y superficies con volumen/materialidad; también una mezcla semirrealista y caricaturesca | Conservar ambos como etapas. La dirección artesanal posterior debe incorporarse como evolución a confirmar en el documento artístico vigente, no borrar el anexo |
| 2D/2.5D/3D | Mundo 3D; recursos 2D elegidos y cámara adaptable | El proyecto posterior contempla experiencias y vistas 2D, 2.5D y 3D que compartan estado e identificadores, evitando tres juegos desconectados | No asumir que el 3D del anexo fija por sí solo toda la arquitectura visual actual |
| Cámara | Primera persona por defecto; tercera, diagonal y superior opcionales | Las necesidades de cinemática, exploración, menú y etapas microscópicas pueden requerir encuadres diferentes | Conservar como propuesta histórica; evaluar por etapa y función |
| Materiales reales | Propiedades científicas comunes si se mantiene la física conocida | El diseño científico posterior distingue elemento, material, depósito local y nombre local | Compatible y complementario; usar el modelo más detallado del Anexo 06 sin eliminar esta formulación histórica |
| Materiales ficticios | Deben declararse ficticios y tener propiedades/límites coherentes | La visión posterior mantiene ciencia consistente y ficción con reglas internas explícitas | Compatible; requiere catálogo, unidades, límites y trazabilidad |
| Rendimiento | Reducir sombras, transparencias, luces, detalle y simulación global | Restricción posterior de hardware muy modesto y pruebas reales en dispositivos objetivo | Compatible; convertir en presupuestos medibles, no promesas de rendimiento |
| Orden de desarrollo | Zona pequeña antes de mundo extenso y simulación ecológica | La práctica actual exige validar sistemas por lotes y no activar integraciones no probadas | Compatible como principio de secuenciación; los hitos concretos deben actualizarse con evidencia |

### 4.1 Dirección posterior aún por formalizar

La preferencia artesanal posterior no debe aplicarse como una capa superficial de textura sobre paneles planos. Debe traducirse, cuando el PO apruebe el documento artístico vigente, en decisiones verificables sobre silueta, volumen, bordes, imperfecciones, respuesta de luz, textura, animación y composición. La identidad artesanal puede coexistir con una base 3D eficiente y con elementos 2D, pero no se debe declarar resuelta esa integración sin prototipos visuales.

Las referencias cinematográficas y de videojuegos mencionadas en conversaciones posteriores sirven como lenguaje de inspiración; los diseños finales deben ser originales y las licencias de recursos externos se deben comprobar antes de incorporarlos.

## 5. Decisiones que no se deben inferir automáticamente

- El anexo no prueba que la primera persona sea la cámara definitiva del juego.
- No establece que todo el juego deba ser 3D en todas sus etapas.
- No convierte los materiales ficticios en elementos químicos reales.
- No afirma que cada planeta tenga una tabla periódica distinta: la variación se refiere a presencia, abundancia, depósitos, mezclas y condiciones.
- No demuestra que el terreno segmentado, excavación, agua, estratos o simulación ecológica estén implementados.
- No autoriza a reemplazar materiales, escenas o sistemas existentes sin inventario de dependencias y pruebas.
- No constituye una aprobación del PO a la dirección visual vigente.

## 6. Acciones documentales derivadas

1. Mantener este documento como reconstrucción derivada y enlazar el contenedor original.
2. Integrar las reglas científicas del Anexo 05 con el modelo de datos del Anexo 06 y con las fuentes científicas recuperadas, manteniendo separadas las capas de elemento, material, depósito y alias.
3. Crear una matriz de materiales con campos, unidades, rangos, procedencia y estado real/ficticio antes de poblarla masivamente.
4. Cotejar la dirección artesanal posterior con el Anexo 07 y con los recursos/estudios de materiales ya existentes en el repositorio; no sustituir recursos por una nueva familia paralela.
5. Mantener la secuencia de prototipado pequeña como criterio, pero actualizar los hitos según el estado real de main y las pruebas de hardware.
6. No marcar este trabajo como aceptación visual ni como cierre de la auditoría global.

## 7. Procedencia y límites

- El contenido transcrito procede de las líneas 2839–2874 del Registro Maestro v1.6, blob SHA `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
- El nombre y SHA-256 del archivo fuente independiente se copian tal como aparecen en el anexo; no se ha podido verificar una copia independiente byte a byte.
- La reconciliación de la sección 4 usa contexto posterior del proyecto y se identifica como análisis editorial, no como texto original del anexo.
- No se ha modificado el runtime de Godot ni se ha integrado ningún material/asset.
- C.I.S.P.P.H. no forma parte de esta reconstrucción ni de sus decisiones.

**Estado de recuperación:** texto íntegro conservado dentro del contenedor y reproducido aquí; archivo independiente original aún no verificado. **Estado de diseño:** histórico/propositivo; la vigencia de cada decisión requiere cotejo con instrucciones posteriores del PO.
