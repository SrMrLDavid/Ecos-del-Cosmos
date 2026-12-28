# Reconstrucción histórica 19 — Guía de dirección visual

**Estado:** reconstrucción temática derivada del texto íntegro del Anexo 07; no es el archivo Markdown original recuperado como artefacto independiente.  
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.  
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.  
**Localización:** líneas 2933–2977.  
**Nombre original citado:** `Ecos_del_Cosmos_Guia_Direccion_Visual.md`.  
**SHA-256 atribuido por el anexo al archivo independiente:** `7c4a97ed2a319542b336ab696e05ce03e3e90ba98535d2edea615ee6f057da51`. Se conserva como metadato histórico; no se ha verificado contra una copia independiente.

## 1. Transcripción íntegra del Anexo 07

# Dirección visual propuesta — Ecos del Cosmos

## Intención

Combinar la nostalgia visual de los juegos antiguos con una tecnología de presentación moderna y eficiente: escenas que pueden sentirse tiernas, tranquilas y familiares, pero también extrañas, vacías o inquietantes. Referencias de lenguaje visual: pixel art expresivo, renderizado de baja resolución, geometría simple, espacios liminales, dreamcore, weirdcore, surrealismo y realismo mágico.

Esto es una dirección propuesta, no un paquete de arte terminado.

## Gramática visual

- **Base retro:** formas legibles, paletas limitadas, pixel art y texturas de baja resolución en interfaces, mapas, terminales e interiores seleccionados.
- **Profundidad moderna:** luces, niebla, sombras suaves selectivas, partículas y materiales simples en escenas 2.5D/3D; no todos los elementos necesitan alta resolución.
- **Contraste emocional:** colores pastel y siluetas amables pueden coexistir con cielos inmensos, arquitectura imposible, vacíos, ecos de audio y detalles ligeramente incorrectos.
- **Surrealismo controlado:** una regla visual extraña por región o encuentro resulta más legible y más inquietante que saturar cada escena de efectos.
- **Firma propia:** la Estática debe tener formas, distorsiones y comportamientos reconocibles propios de Ecos del Cosmos, no depender únicamente de filtros VHS o ruido visual genérico.

## Presupuesto gráfico para equipos modestos

- Resolución interna baja o escalable con escalado entero opcional.
- Paletas de materiales compartidas; evitar docenas de materiales únicos cuando no aporten una diferencia visible.
- Partículas, reflejos, niebla y sombras con calidad ajustable.
- Carga y descarga de chunks alrededor del jugador.
- Efectos de distorsión opcionales y de corta duración; evitar shaders de pantalla completa permanentes como requisito.
- Modos de accesibilidad para reducir parpadeo, ruido de imagen, movimientos de cámara y efectos de horror.
- La compatibilidad real se decide midiendo FPS, memoria y tiempos de carga en los equipos objetivo; no se garantiza por estética solamente.

## Cómo integrar 2D, 2.5D y 3D

El mapa estelar, el cuaderno científico y los menús pueden usar 2D. Interiores específicos pueden usar 2.5D. La exploración del planeta puede usar 3D estilizado. Deben compartir identificadores de planeta, inventario, descubrimientos y estado persistente en lugar de crear tres juegos desconectados.

## Evolución gradual

1. Bloquear paleta, forma y legibilidad en una escena pequeña de Oryos.
2. Probar pixelado/escalado sin sacrificar lectura de texto ni precisión al excavar.
3. Añadir niebla, partículas o iluminación de forma aislada y medir rendimiento.
4. Crear una prueba de región liminal con un solo efecto distintivo.
5. Añadir controles gráficos y accesibilidad antes de extender los efectos al resto del universo.

---

## 2. Principios visuales recuperados

La guía establece una dirección emocional y técnica, no un catálogo de assets:

- **Doble lectura emocional:** un lugar puede resultar acogedor y familiar, pero también vacío, extraño o inquietante.
- **Legibilidad primero:** siluetas claras, paletas limitadas y una jerarquía visual que no dependa de alta resolución.
- **Profundidad selectiva:** 2D, 2.5D y 3D cumplen funciones distintas, pero comparten estado y datos.
- **Surrealismo dosificado:** cada región o encuentro puede tener una anomalía visual distintiva, en lugar de saturar todo el juego.
- **Identidad propia de la Estática:** debe tener lenguaje visual y comportamiento reconocibles; un filtro VHS genérico no basta.
- **Rendimiento y accesibilidad integrados:** efectos ajustables y medidos, no añadidos después de crear todos los efectos visuales.

## 3. Relación con los anexos 05 y 06

- El [Anexo 05 — Dirección artística y reglas de materiales](17_RECONSTRUCCION_DIRECCION_ARTISTICA_Y_REGLAS_MATERIALES.md) propone un mundo 3D estilizado de baja complejidad, cámaras alternativas y reglas de materiales.
- El [Anexo 06 — Ciencia, elementos y recursos planetarios](18_RECONSTRUCCION_CIENCIA_ELEMENTOS_Y_RECURSOS_PLANETARIOS.md) especifica la separación entre elemento, material, depósito y nombre local.
- El Anexo 07 amplía el lenguaje emocional, la convivencia de 2D/2.5D/3D, la firma visual de la Estática, los controles de accesibilidad y la evolución gradual.
- Los tres anexos comparten la preocupación por rendimiento y coherencia, pero no son duplicados. Se conservan separados para que cada uno mantenga su propósito.

## 4. Reconciliación con la dirección posterior del proyecto

Esta comparación es editorial y no modifica la transcripción histórica.

| Tema | Anexo 07 (corte histórico) | Dirección posterior expresada por el PO | Tratamiento |
|---|---|---|---|
| Lenguaje visual | Retro, pixel art expresivo, baja resolución, liminal, dreamcore, weirdcore y surrealismo | Materialidad artesanal: plastilina, papel, cartón, madera, stop-motion; mezcla semirrealista y caricaturesca | Conservar la guía como etapa; evolucionar la gramática hacia materiales físicos y animación artesanal, sin borrar la base retro |
| Contraste emocional | Tierno/familiar frente a extraño/vacío/inquietante | Calma y belleza frente a misterio, horror y ecosistemas peligrosos | Compatible; conservar contraste, ajustar su ejecución |
| Estática | Firma visual propia, no solo VHS/ruido genérico | Ecos y anomalías deben ser sutiles, coherentes con el entorno y físicamente legibles | Compatible y ampliable; evitar que la distorsión tape la interacción o parezca un fallo técnico |
| Técnica | Escenas 2D, 2.5D y 3D comparten identificadores y persistencia | Universo y menú dinámicos con cambios de escala y transición entre cosmos, galaxias, sistemas, planetas y vida | Compatible como principio de continuidad; los flujos concretos deben definirse en diseño de experiencia |
| Rendimiento | Resolución escalable, chunks, efectos ajustables, materiales compartidos | Hardware de gama muy baja como objetivo y herramientas gratuitas | Compatible; debe validarse con mediciones reales, no solo con estilo de baja resolución |
| Accesibilidad | Reducir parpadeo, ruido, cámara y horror | Preferencia por opciones de accesibilidad y controles de intensidad | Compatible; convertir en criterios y pruebas específicas |

### 4.1 Precaución al evolucionar el estilo

La dirección artesanal posterior no debe reducirse a aplicar una textura de papel o plastilina sobre superficies planas. Debe definirse mediante volumen, silueta, irregularidades, uniones, huellas de fabricación, deformación, respuesta de la luz y animación. El pixel art puede seguir siendo útil para mapas, menús, iconos o ciertos interiores, pero no debe imponerse a todos los elementos ni reemplazar la materialidad buscada.

El contraste liminal y surrealista puede sobrevivir a la transición artesanal: una escena hecha de cartón, madera y plastilina puede ser cálida y tangible, y al mismo tiempo producir inquietud mediante escala, composición, silencio, repetición y comportamiento del entorno.

## 5. Reglas de rendimiento y accesibilidad que requieren aceptación técnica

La guía propone, pero no demuestra:

- resolución interna escalable y escalado entero opcional;
- paletas y materiales compartidos;
- calidad ajustable de partículas, reflejos, niebla y sombras;
- carga/descarga de chunks;
- distorsión breve y opcional;
- controles para reducir parpadeo, ruido visual, movimiento de cámara y horror;
- mediciones de FPS, memoria y tiempos de carga en equipos objetivo.

Cada punto debe traducirse en un presupuesto o criterio verificable y probarse en el hardware de destino. La guía advierte explícitamente que la compatibilidad no se garantiza por la estética.

## 6. Secuencia de validación recuperada

1. Escena pequeña de Oryos para paleta, forma y legibilidad.
2. Pixelado/escalado sin perjudicar texto ni precisión de excavación.
3. Incorporar niebla, partículas o iluminación por separado y medir.
4. Probar una sola región liminal con un efecto distintivo.
5. Añadir controles gráficos y accesibilidad antes de ampliar el sistema.

La secuencia debe cotejarse con el estado actual de main antes de reabrir fases ya ejecutadas. No se debe repetir trabajo terminado solo porque el anexo sea histórico.

## 7. Límites de interpretación

- La guía dice expresamente que es una propuesta y no un paquete de arte terminado.
- No prueba que exista una escena final de Oryos conforme a estos criterios.
- No fija por sí sola la dirección visual actual ni invalida decisiones posteriores del PO.
- No ordena usar shaders permanentes, efectos VHS o filtros de pantalla completa.
- No garantiza compatibilidad con hardware modesto sin pruebas.
- No autoriza a sustituir assets o sistemas visuales existentes sin inventario de dependencias.

## 8. Procedencia

La transcripción procede de las líneas 2933–2977 del Registro Maestro v1.6, blob SHA `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`. El nombre y hash del archivo independiente se copian del propio anexo y no prueban que el original separado esté disponible. Las secciones 2–7 organizan y comparan el contenido sin sustituir la fuente.

**Estado de recuperación:** texto íntegro preservado en el contenedor y reproducido aquí; archivo independiente original no verificado. **Estado de diseño:** propuesta histórica; no implica implementación ni aceptación visual del PO.
