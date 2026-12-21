# Estudio de Spore: audio, animación, criaturas, efectos y arquitectura de sistemas

**Proyecto receptor:** Ecos del Cosmos — ORIGIN 001-PROTOTYPE  
**Fecha de inspección:** 2026-12-19  
**Estado:** inspección documental y de metadatos completada parcialmente; propuestas para Ecos del Cosmos, aún no aprobadas como integración.  
**Fuente de referencia:** [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/tree/carga/referencias-spore-p1-p2), rama `carga/referencias-spore-p1-p2`.  
**Límite de uso:** repositorio privado de consulta. Los archivos, muestras, sonidos, voces, música, texturas, modelos, animaciones, shaders y código de Spore siguen siendo material propietario; este estudio conserva principios de diseño y metadatos de referencia, no recursos para copiar al juego.

## 1. Resumen ejecutivo

La nueva carga permite estudiar mucho más que ejemplos aislados. La estructura revela sistemas de audio basados en eventos, bibliotecas de variantes, perfiles de vocalización, metadatos para sincronización boca-sonido, capas ambientales, ritmos probabilísticos, animaciones por canales, eventos sincronizados, perfiles de marcha, plantillas de piezas modulares y efectos con niveles de detalle.

La lección más valiosa para Ecos del Cosmos no es reproducir el sonido o la apariencia de Spore, sino adoptar una arquitectura en la que **los sonidos, animaciones y efectos respondan al ser, al material, al movimiento, al contexto y al estado del mundo**.

El PO ha expresado que no quiere una identidad sonora dominada por pitidos electrónicos, blips ni tonos repetitivos reconocibles como efectos genéricos de IA. La dirección propuesta es orgánica, natural, variada, material y contextual. Los efectos electrónicos pueden existir cuando tengan sentido diegético, pero no deben ser el recurso predeterminado.

## 2. Inventario observado

Los inventarios se obtuvieron consultando árboles Git recursivos completos, no solo la vista de contenidos del navegador que puede limitar una carpeta a 1.000 elementos.

### 2.1 Audio

Árbol de `Spore Audio/audio~`: SHA de árbol `2c64476c81e58b1f3ae20fadbaa6cabccaa94054`, respuesta recursiva marcada como no truncada.

| Extensión | Archivos | Tamaño agregado declarado por el árbol |
|---|---:|---:|
| `.snr` | 20.411 | 1.974.674.844 bytes |
| `.sns` | 41 | 141.144.384 bytes |
| `.prop_t` | 8.572 | 1.264.487 bytes |
| `.pd` | 289 | 2.504.473 bytes |
| `.instrument` | 65 | 76.535 bytes |
| `.pdr` | 79 | 3.262.321 bytes |
| `.eapdPixie` | 10 | Incluidos en el inventario; no se requiere extraer sus samples |
| `.voice` | 7 | 2.040 bytes |
| `.snd` | 6 | 272.430 bytes |
| `.mrk` | 3 | — |
| `.log` | 1 | — |

El árbol recursivo de `Spore Audio/audio~` reportó 29.485 archivos. La carpeta `Spore Audio/0x061AD433` tiene 275 archivos `.prop_t` adicionales, y `audio_mouthmap~` contiene una definición `.prop_t`. La carpeta `Spore Audio/extra~` contiene 8 MP3 y 1 WAV.

**Corrección de inventario:** una primera consulta de contenidos mostró únicamente una página limitada de resultados y produjo recuentos parciales. Los números de la tabla anterior proceden del árbol Git completo y reemplazan esos recuentos iniciales.

### 2.2 Gráficos, animación y efectos

Árbol de `Spore (Game & Graphics)`: SHA `eadca021a78940b852ce83cca74d03bcb2a82c76`; 50.562 entradas, respuesta recursiva marcada como no truncada.

| Extensión | Cantidad observada |
|---|---:|
| `.prop_t` | 11.989 |
| `.pfx` | 9.016 |
| `.png` | 8.851 |
| `.dds` | 5.130 |
| `.rw4` | 4.295 |
| `.gmsh` | 2.422 |
| `.anim_t` | 2.223 |
| `.locale` | 1.955 |
| `.blockdata` | 1.549 |
| `.smt_t` | 429 |
| `.spui` | 397 |
| `.shader` | 230 |
| `.vertex_fragment` | 171 |
| `.pixel_fragment` | 153 |
| `.shader_builder` | 138 |
| `.cell_t` | 223 |
| `.structure_t` | 169 |
| `.gait_t` | 16 |
| `.world_t` | 13 |

Estos números son un inventario de formatos y no significan que el juego de Ecos del Cosmos necesite importar esas cantidades de recursos.

## 3. Arquitectura sonora: qué podemos aprender

### 3.1 Variantes semánticas y selección sin repetición inmediata

El parche Pure Data `Spore Audio/audio~/0x2862CB68.pd` organiza grupos asociados a estados como astonish, wonder, introspect, interest, fascinate y convince. Cada grupo referencia varias muestras y el parche contiene un selector `rand-norepeat`.

**Principio transferible:** cada evento semántico de Ecos del Cosmos debe disponer de un conjunto pequeño pero expresivo de variaciones. El selector debe evitar repeticiones inmediatas y respetar límites de frecuencia, prioridad y concurrencia.

No debe confundirse variedad con aleatoriedad sin control. Un mismo evento debe conservar identidad, volumen y significado, aunque cambie la toma.

### 3.2 Voces y vocalizaciones ligadas a anatomía y emoción

En `Spore Audio/0x061AD433` hay definiciones de vocalización con estados etiquetados como afraid, angry, gasp, happy, laugh y sad, además de variantes numeradas. Por ejemplo, `BARD_angry_v2.prop.prop_t` contiene una curva `lipSyncAmplitudes`.

La definición `Spore Audio/audio_mouthmap~/base.audioProp.prop_t` relaciona estructuras de boca y grupos anatómicos con códigos de articulación/voz.

**Principio transferible:** las vocalizaciones de una especie en Ecos del Cosmos pueden generarse a partir de un perfil biológico: forma de boca, cavidad resonante, tamaño, medio en el que vive y estado conductual. La sincronización facial debe responder a la envolvente y a segmentos del sonido, no a una animación de boca genérica.

No se propone imitar los sonidos ni las voces de Spore, ni reutilizar sus curvas, bancos o mapas. La implementación deberá ser propia y usar muestras originales o recursos con licencia verificada.

### 3.3 Ambientes por capas, no un único bucle repetido

Los proyectos `.eapdPixie` inspeccionados muestran arreglos con pistas separadas para texturas, coros, drones, sonidos de criaturas, elementos rítmicos y acontecimientos puntuales. Sus definiciones de pistas incluyen rangos de volumen, paneo y demoras.

En `0xCF05BF48.eapdPixie` aparecen composiciones/escenas denominadas, entre otras, Frog World, Calm World, Undiscovered Planet, Occasional Ice y Ripples in Space. Son nombres de metadatos de referencia y no títulos ni recursos para copiar.

**Principio transferible:** cada hábitat o situación puede mezclar capas independientes:
- base ambiental casi continua, de baja intensidad;
- fuentes biológicas que aparecen y desaparecen según población, hora y actividad;
- sonidos físicos localizados, vinculados a viento, agua, hielo, roca, vegetación o maquinaria;
- elementos musicales discretos, activados por exploración, misterio o narrativa;
- eventos raros, con enfriamiento para impedir que saturen al jugador.

El silencio también forma parte de la mezcla. No debe haber una capa audible constante en cada zona solo para evitar que el juego quede callado.

### 3.4 Variación rítmica acotada

`SporeExport10_01_07.eapdPixie` contiene patrones rítmicos con probabilidad de disparo, probabilidad de mutación y repetición limitada de compases.

**Principio transferible:** la variación ambiental y musical puede ser semialeatoria, reproducible mediante semilla y limitada por reglas musicales. No se deben sortear notas o eventos de forma independiente sin atender a ritmo, armonía, densidad y contexto.

Para Ecos del Cosmos, la semilla del mundo podría controlar ciertas decisiones reproducibles de ambiente, mientras que un estado de sesión controla microvariaciones temporales. La semilla no debería hacer que cada visita reproduzca exactamente la misma secuencia de sonidos si eso perjudica la naturalidad.

### 3.5 Instrumentos y envolventes

Los archivos `.instrument` contienen tablas de pitch, rangos, identificadores de sample, duración, puntos de loop y parámetros de envolvente (ataque, hold, decaimiento, sustain y release).

**Principio transferible:** una identidad sonora puede construirse con capas y parámetros controlables, no solo cambiando el pitch de un pitido. En Ecos del Cosmos se podría combinar una base grabada o sintetizada original con modulaciones lentas, filtros, resonancia y variaciones tímbricas coherentes con el material.

## 4. Animación, movimiento y comportamiento

### 4.1 Animación con eventos sincronizados

`Spore (Game & Graphics)/animations~/BP1_cycle_walk.animation.anim_t` contiene canales de animación y eventos de pisada. `cell_eat_filter.animation.anim_t` asocia eventos de sonido, contacto y efectos de burbujas/expulsión con momentos de la animación.

**Principio transferible:** un movimiento debe emitir eventos semánticos como contacto, despegue, golpe, mordida, exhalación o salpicadura. Audio, partículas, cámara y respuesta física pueden escuchar el mismo evento. Así se evita que los sonidos se disparen por temporizadores independientes y se desincronicen de la acción.

Para la marcha, los pasos deben depender de contactos reales o fases del ciclo, no de un temporizador global.

### 4.2 Ciclos de reposo con microvida

`cell_idle.animation.anim_t` muestra un ciclo breve con movimiento sutil del cuerpo, canal de respiración y parámetros de parpadeo. También incluye un evento de audio asociado al estado de reposo.

**Principio transferible:** los seres vivos no deben quedar completamente congelados cuando el jugador no los controla. Un reposo discreto puede combinar respiración, cambios de apoyo, mirada, parpadeo y pequeños reajustes. Cada especie puede tener amplitud, frecuencia y partes móviles diferentes.

La microanimación debe ser barata y escalable. Los individuos lejanos pueden simplificarse o actualizarse con menor frecuencia sin cambiar el comportamiento principal.

### 4.3 Marcha adaptada a velocidad y anatomía

`animations~/gait2.gait.gait_t` incluye claves de longitud de paso según velocidad, altura del paso, balanceo, inclinación del pie, fases, curvatura de dedos y puntos de trayectoria/contacto. Hay perfiles separados de marcha y sigilo, así como gait groups.

**Principio transferible:** no conviene utilizar una única animación de caminar para todas las criaturas. Ecos del Cosmos necesita un sistema propio de locomoción con parámetros según anatomía: número de extremidades, longitud, distribución, masa, centro de gravedad, superficie, velocidad y modo de movimiento.

La primera implementación puede ser mucho más pequeña que la de Spore: dos o tres perfiles funcionales, contactos sincronizados y mezcla por velocidad. Después se amplía a criaturas bípedas, cuadrúpedas, múltiples patas, deslizantes, flotantes y acuáticas.

### 4.4 Partes modulares con restricciones explícitas

`CreatureEditorTemplates/CreatureWingTemplate.prop.prop_t` y `LimbRigblockTemplate.prop.prop_t` muestran plantillas que heredan de una plantilla común e indican capacidad, sockets, orientación, ejes de deformación, simetría, pose y restricciones.

**Principio transferible:** las partes de una criatura procedural deben describirse mediante datos: punto de conexión, orientación preferida, rango de escala, deformabilidad, masa aproximada, función y compatibilidad. Esto ayuda a que la generación no coloque órganos o extremidades sin sentido anatómico.

La meta no es replicar el editor de criaturas de Spore, sino construir reglas morfológicas propias basadas en biomecánica, evolución y necesidades del organismo.

## 5. Efectos visuales y niveles de detalle

### 5.1 Efectos compuestos por varias capas

`gameEffects_3~/csa.effdir.unpacked/CR_footfall_creature.pfx` define varias capas de partículas con color, alfa, tamaño, giro, emisión, fuerzas, vida, colisión y materiales. `CRG_waterSpray.pfx` combina partículas para representar una salpicadura.

**Principio transferible:** una pisada puede combinar desplazamiento del cuerpo, polvo/sustrato, sonido de contacto y una breve respuesta del terreno. Una salpicadura puede combinar gotas principales, partículas finas y ondas, cada una con distinta duración y escala.

### 5.2 Calidad según distancia y contexto

El efecto de pisadas define distancias LOD y conjuntos de partículas distintos según el modo (por ejemplo, editor o juego).

**Principio transferible:** diseñar calidad por niveles desde el principio. Ecos del Cosmos tiene como restricción prioritaria funcionar en hardware modesto; los efectos complejos deben simplificarse según distancia, visibilidad, cantidad simultánea y capacidad del dispositivo.

Propuesta inicial:
- cerca: partículas principales, contacto y detalle;
- media distancia: menos partículas y menor frecuencia;
- lejos: solo señal visual mínima o ninguna;
- dispositivos limitados: menos partículas simultáneas, materiales simples y menos emisores.

El LOD no debe alterar reglas de juego ni eliminar señales necesarias para comprender una acción.

## 6. Interfaz y organización de sistemas

Los inventarios incluyen categorías como `SharedDialogs`, `SporeAppDialogs`, `ColorPicker`, `CreatureEditorTemplates`, `CellEditorTemplates`, `BuildingEditorTemplates`, `Planet_editor_palette~` y numerosos layouts `.spui` con nombres de paletas, bandejas de herramientas, paneles compartidos, vistas de planeta y controles de editor.

**Principio transferible:** separar estructura de contenido. Los menús, fichas, selectores, paneles de información, inventarios, editores y vistas de detalle de Ecos del Cosmos deberían compartir componentes visuales y patrones de interacción, pero aceptar contenido y comportamiento específicos.

Esto encaja con la dirección artesanal ya definida: papel, cartón, madera y materiales biológicos según el objeto, con controles accesibles para teclado, mando y pantalla táctil.

No se inspeccionó el contenido interno de los layouts binarios `.spui` ni el código interno de shaders binarios/no decodificables como texto. El estudio se limita al inventario, nombres y formatos de esos archivos.

## 7. Traducción a propuestas concretas para Ecos del Cosmos

Estas propuestas son ideas de diseño, no decisiones aprobadas por el PO ni integraciones terminadas.

| Prioridad | Propuesta original para Ecos del Cosmos | Prueba futura |
|---|---|---|
| Alta | Banco de eventos de audio con variantes, cooldown y selección sin repetición inmediata | Probar una acción con 5–8 sonidos originales/CC0 verificados y escuchar si deja de sentirse repetitiva |
| Alta | Eventos de animación para contacto, pasos, golpes, mordida, respiración y salpicadura | Probar una criatura y comprobar sincronía entre pose, sonido y partículas |
| Alta | Mezclador ambiental por capas según bioma, hora, clima, población y proximidad | Comparar dos hábitats con capas y densidades distintas |
| Alta | Perfiles de reposo y locomoción parametrizados por anatomía | Probar un bípedo y un cuadrúpedo a velocidades lenta, media y rápida |
| Media | Perfiles de vocalización que relacionen anatomía, emoción y envolvente | Crear vocalizaciones originales para dos morfologías muy diferentes |
| Media | Componentes de criaturas con sockets, compatibilidad y límites anatómicos | Probar generación de un conjunto de partes y detectar conexiones inválidas |
| Media | LOD para partículas, sonidos de ambiente y animación lejana | Medir cantidad de emisores y coste en perfiles de calidad |
| Media | Interfaz reutilizable de tarjetas, paletas, fichas y paneles | Construir un panel de información y una pantalla de inventario con el mismo sistema visual |

### Arquitectura sonora propia sugerida

Una posible organización futura (nombres conceptuales, no rutas aprobadas) sería:

- **Catálogo de eventos:** clave semántica, contexto, prioridad, cooldown, distancia, variantes disponibles.
- **Perfiles de fuente:** material, especie, anatomía, tamaño, medio, estado emocional y distancia.
- **Variantes:** muestras originales o con licencia compatible, nivel, pitch permitido, filtros y envolvente.
- **Ambientes:** capas de bioma, hora, clima y densidad de vida; cada capa con rango de volumen, paneo, demora y condiciones de activación.
- **Control de mezcla:** límite de voces, prioridad, atenuación por distancia, ducking opcional y silencio contextual.
- **Reproducibilidad:** semilla para decisiones de composición que deban ser reproducibles; variación de sesión para evitar sensación mecánica.
- **Accesibilidad:** volumen independiente por grupo, reducción de sonidos intensos y opciones para bajar elementos repetitivos.

No se propone generar audio por ruido aleatorio en cada frame. Los sonidos deben tener intención, temporalidad, variación y relación física con lo que ocurre.

## 8. Procedencia, almacenamiento y límites

### 8.1 Material propietario

Todo el material de Spore permanece en la biblioteca privada. No se copiarán al repositorio público de Ecos del Cosmos ni a un paquete de distribución:
- archivos `.snr`, `.sns`, `.mp3`, `.wav`, `.snd` y bancos de audio;
- voces, muestras, instrumentos, presets, música o grabaciones;
- modelos, texturas, iconos, animaciones, efectos, shaders, fuentes o código.

La documentación pública de Ecos del Cosmos conserva solo observaciones abstractas, nombres de formatos, rutas de referencia y principios técnicos suficientes para reconstruir una solución independiente.

### 8.2 Archivos de procedencia pendiente

`Spore Audio/extra~` contiene cinco MP3 numerados y archivos llamados `Hielo quebrado.mp3`, `Hielo rompiendose.mp3`, `Sonido bajo el Agua.mp3` y `Sonido de Agua bajo Hielo.wav`. No hay evidencia suficiente en los metadatos inspeccionados para asignarles una licencia o confirmar quién los produjo.

**Estado:** procedencia y permiso desconocidos. No usarlos en el juego, repositorios públicos, vídeos promocionales ni ZIP de distribución hasta aclarar su origen y derechos. Tampoco se presume que sean los nueve audios de identidad pendiente mencionados en el registro anterior; esa relación sigue sin verificarse.

### 8.3 Observación de almacenamiento Git/LFS

El `.gitattributes` raíz inspeccionado incluye reglas LFS para paquetes y varios formatos gráficos, pero no enumera explícitamente `.snr`, `.sns`, `.mp3`, `.wav`, `.snd`, `.instrument`, `.voice`, `.pd` o `.pdr`.

El árbol declara tamaños agregados de aproximadamente 1,97 GB para `.snr` y 141 MB para `.sns`. Una lectura de muestra `.snr` devolvió bytes binarios de audio, no un texto de puntero LFS. La API del repositorio, por su parte, informó un tamaño total de 31.049 KB. Esta diferencia entre tamaños declarados y tamaño agregado del repositorio no queda explicada por la inspección actual.

**Estado:** discrepancia de almacenamiento pendiente de aclaración. No se cambia `.gitattributes`, no se convierte nada a LFS y no se reescribe historial. Antes de futuras cargas grandes conviene revisar qué objetos están en Git normal, cuáles en LFS, el estado de los objetos LFS y el tamaño real de descarga/clonado.

### 8.4 Inspección incompleta

- No se reprodujeron ni escucharon los sonidos propietarios.
- No se decodificaron/reconstruyeron los bancos de muestras.
- No se inspeccionaron los pixels internos de los archivos de imagen privados.
- Los formatos binarios o no decodificables como texto (incluidos ciertos `.spui` y `.shader`) no se trataron como si su implementación interna estuviera verificada.
- Las cantidades del inventario son evidencia de presencia/estructura, no una certificación de calidad, licencia o utilidad de cada recurso.

## 9. Referencias de evidencia dentro del archivo privado

- `Spore Audio/audio~/0x2862CB68.pd` — grupos de variantes de vocalización/estado, selector sin repetición y temporización.
- `Spore Audio/0x061AD433/BARD_angry_v2.prop.prop_t` — curva de amplitud para sincronización labial.
- `Spore Audio/audio_mouthmap~/base.audioProp.prop_t` — asignación entre estructuras de boca y perfiles/códigos de voz.
- `Spore Audio/audio~/0xCF05BF48.eapdPixie` — proyecto de ambiente multipista.
- `Spore Audio/audio~/SporeExport10_01_07.eapdPixie` — patrones con probabilidades y mutación acotada.
- `Spore Audio/audio~/MajChoirMm.instrument` y `aah_voice.instrument` — mapas de pitch/envolvente/loop.
- `Spore (Game & Graphics)/animations~/BP1_cycle_walk.animation.anim_t` — canales y eventos de pisada.
- `Spore (Game & Graphics)/animations~/cell_idle.animation.anim_t` — microvida de reposo.
- `Spore (Game & Graphics)/animations~/cell_eat_filter.animation.anim_t` — sincronía entre contacto, sonido y efectos.
- `Spore (Game & Graphics)/animations~/gait2.gait.gait_t` — parámetros de locomoción por velocidad y contacto.
- `Spore (Game & Graphics)/CreatureEditorTemplates/CreatureWingTemplate.prop.prop_t` — partes modulares y ejes de deformación.
- `Spore (Game & Graphics)/CreatureEditorTemplates/LimbRigblockTemplate.prop.prop_t` — sockets, orientación, simetría y restricciones.
- `Spore (Game & Graphics)/gameEffects_3~/csa.effdir.unpacked/CR_footfall_creature.pfx` — partículas compuestas y LOD por modo/distancia.
- `Spore (Game & Graphics)/gameEffects_3~/games.effdir.unpacked/CRG_waterSpray.pfx` — partículas de salpicadura por capas.

## 10. Próximos pasos

1. Mantener la biblioteca privada como fuente de consulta y preservar la separación de propiedad.
2. Completar el estudio de dependencias de 010A y continuar el rediseño visual con pruebas renderizadas, no solo comprobaciones estructurales.
3. Cuando el flujo de audio de 010A vuelva a tocarse, diseñar una pequeña prueba propia con sonidos autorizados y variantes no repetitivas; no tomar samples de Spore.
4. Diseñar un prototipo de locomoción con eventos de contacto y un perfil de reposo de bajo coste, sin reescribir el sistema completo de criaturas todavía.
5. Revisar la discrepancia Git/LFS de la biblioteca privada antes de futuras cargas grandes; no alterar los archivos ya subidos.
6. Mantener 010B bloqueada hasta completar, empaquetar, probar y recibir aceptación explícita del PO sobre 010A.

---
**Nota de trazabilidad:** esta inspección genera propuestas y conocimiento de referencia. No constituye autorización de uso de recursos propietarios ni aprobación de compra/instalación de herramientas, ni da por integradas o probadas las propuestas en el juego.


## 11. Auditoría de los sonidos sintéticos actuales del menú de Ecos del Cosmos

**Fecha:** 2026-12-19  
**Fuente:** `juego/datos/sonidos.json` y `juego/scripts/vista/menu.gd` en la rama `chatgpt/ORIGIN001-010A-artesanal-v2`.  
**Estado:** audición no realizada; parámetros de receta inspeccionados. Dos efectos retirados temporalmente del menú mientras se diseña una alternativa táctil/original.

### 11.1 Efectos que se encontraron

El menú reproducía `ui_click` al navegar/pulsar controles y conectaba la respuesta al pasar el ratón por encima. Su receta es sintética:
- onda triangular;
- frecuencia inicial de 900 Hz que desciende a 640 Hz;
- duración de 0,1 s;
- pico de -9 dB, RMS declarado de -31 dB.

Además, cada 14–22 segundos el menú llamaba a `Sonido.efecto("pulso", -9.0)`. Esta receta se compone de tres capas seno alrededor de 196 Hz, con frecuencia final de 180 Hz y retardos de 0,28 y 0,56 s; dura 1,5 s y tiene RMS declarado de -26 dB.

No se afirma que se haya escuchado o analizado psicoacústicamente el audio exportado; esta descripción procede de los parámetros de receta. Los datos sí confirman que el menú tenía dos sonidos tonales sintéticos programados, incluido un evento ambiental periódico aunque el jugador no interactuara.

### 11.2 Cambio temporal aplicado

En la rama de PR #39:
- se eliminó el disparo automático periódico de `pulso`;
- `_sonido()` se dejó silencioso temporalmente, de modo que el menú ya no dispara `ui_click` al interactuar;
- las recetas `pulso` y `ui_click` permanecen intactas en `sonidos.json`, ya que otros sistemas podrían usarlas y todavía deben auditarse;
- `ambiente_origen.ogg` y la música de menú permanecen sin cambios y no se declaran aprobadas ni rechazadas por esta revisión.

La prueba de menú ahora comprueba que `menu.gd` no vuelva a llamar directamente a `Sonido.efecto("pulso")` ni a `Sonido.efecto("ui_click")`.

### 11.3 Dirección sonora futura

No introducir otro tono sintético como sustituto. Para la interfaz artesanal, investigar sonidos discretos de papel, madera, cartón y contacto físico —con origen y licencia verificados— y evaluar si realmente mejoran la respuesta. El silencio es preferible a un sonido genérico molesto.

Este cambio no significa que el resto de los efectos del juego estén auditados. La revisión debe continuar por categoría: interfaz, biología, locomoción/contacto, herramientas, ambiente, música y cinemáticas.


## 12. Aplicación independiente: crecimiento parametrizado de partes biológicas

La inspección de las plantillas modulares de Spore reforzó una idea para Ecos del Cosmos: que la presencia de una parte no tenga que significar siempre que se muestra al 100 %. Una parte puede estar presente en el genoma y conservar un nivel de desarrollo, escala o maduración.

Se hizo un primer cambio de código independiente:
- `Genoma.con_parte(g, tipo, crecimiento = 1.0)` permite declarar el crecimiento inicial entre 0 y 1;
- `Criatura._crear_partes()` utiliza el campo `crec` cuando está presente; los genomas antiguos o partes que no tengan ese campo siguen usando 1.0;
- el menú usa crecimiento 0.35 en el flagelo de su organismo decorativo, para ajustar longitud y lectura de silueta sin introducir excepciones de geometría ni modificar el material global.

**Validación:** CI #50559023525 terminó con éxito en importación, pruebas estructurales y captura renderizada. Las pruebas comprobaron que el valor 0.35 aparece en el genoma y es respetado por la criatura. La captura mostró que el flagelo ya no se corta por el borde superior.

Este cambio es una primera capacidad de datos propia de Ecos del Cosmos, no una copia de los sistemas o assets de Spore. Más adelante puede utilizarse para crecimiento gradual, regeneración, maduración y variación morfológica; esas posibilidades siguen siendo propuestas, no implementación terminada.


## 13. Auditoría del árbol ampliado subido por el PO (rama carga/referencias-spore-p1-p2)

**Fecha de consulta:** 2026-12-19. **Referencia privada:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`, rama `carga/referencias-spore-p1-p2`. Se consultaron árboles Git recursivos y definiciones de texto seleccionadas. Los binarios de audio, modelos, texturas y animaciones no se reprodujeron ni se extrajeron.

### 13.1 Inventario observado

- `Spore (Game & Graphics)`: 50.562 entradas en el árbol recursivo, 49.994 archivos.
  - 11.989 `.prop.prop_t`
  - 9.016 `.pfx`
  - 8.759 `.png`
  - 5.130 `.rw4.dds`
  - 4.295 `.rw4`
  - 2.422 `.gmsh`
  - 2.223 `.animation.anim_t`
  - 1.955 `.locale`
  - 1.549 `.blockdata`
  - 397 `.spui`
  - 230 `.shader`
  - 223 `.cell.cell_t`
  - 171 `.vertex_fragment` y 153 `.pixel_fragment`
- `Spore Audio`: 29.775 entradas, 29.771 archivos.
  - 20.411 `.snr`
  - 8.461 `.audioProp.prop_t`
  - 289 `.pd`
  - 278 `.prop.prop_t`
  - 79 `.pdr`
  - 65 `.instrument`
  - 48 `.children.prop_t`
  - 43 `.mode.prop_t`
  - 41 `.sns`
  - 18 `.submix.prop_t`
  - 10 `.eapdPixie`
  - También aparecen 8 MP3, 1 WAV y otros archivos auxiliares bajo `extra~`; no se consideran recursos autorizados para el juego.
- `Player Creations` contiene únicamente `config.properties` en este árbol; no se debe asumir que el contenido completo de creaciones de jugadores está almacenado aquí.

Estos recuentos proceden del árbol Git de la rama consultada, no de una descarga ni de un recuento de archivos locales. Son inventario estructural; no equivalen a inspección semántica completa.

### 13.2 Evidencia directa en definiciones de audio

Se leyeron definiciones de texto concretas:
- `_cell_vox_base.audioProp.prop_t`: declara padre `vo_base`, ganancia, agregación y envío a un submix específico de voz celular.
- `_cell_vfx_base.audioProp.prop_t`: declara audio 3D, distancia mínima/máxima, prioridad, grupo y curvas de parámetros. Es evidencia de un perfil espacial/mezcla con parámetros, no de la calidad auditiva de los samples.
- `ambience_base.audioProp.prop_t`: declara grupos separados de ambiente y varios estados de pausa.
- `ambience_dawn_dusk.audioProp.prop_t` y `ambience_dawn_dusk.children.prop_t`: conectan un hijo a la jerarquía de ambiente, con ganancia y nivel wet explícitos.
- Los archivos `.pd`, `.pdr`, `.sns` y `.snr` no se interpretaron como audio reproducible ni se copiaron.

### 13.3 Evidencia directa en animación

Se leyeron `Cell_mov_cil_180_v2.animation.anim_t` y `Cell_eat_prob_retract_npc.animation.anim_t`. Las definiciones contienen canales separados para raíz, cabeza/boca, morfologías de boca, ojos y movimiento, además de eventos temporizados de sonido y efectos. En la animación de retracción de probóscide hay desplazamiento y rotación por claves, evento de sonido al inicio, evento de efecto posterior y un evento que actualiza posición/rotación/escala del efecto.

**Oportunidad independiente para Ecos del Cosmos:** definir animaciones como secuencias de intención y contacto (anticipación → acción → contacto → recuperación), con eventos de audio/VFX ligados a marcadores semánticos. Esto permite que el sonido corresponda a la acción real y no sea un pitido añadido al final. La implementación propia debe usar recursos originales, nombres y datos propios, y simplificar los canales a lo que realmente use el motor.

### 13.4 Arquitectura propuesta para Ecos del Cosmos (no aprobada como implementación)

1. **Voz biológica:** perfiles por especie/individuo/estado; variaciones no repetitivas con límites de repetición, rango tonal y timbre.
2. **Ambiente:** capas independientes de hábitat (aire/agua/plasma/mineral), actividad biológica, clima/eventos y distancia; mezcla contextual con presupuestos de CPU/voz.
3. **Acción:** eventos semánticos emitidos desde locomoción, alimentación, contacto, división, crecimiento, daño y descubrimiento.
4. **Espacialización:** distancia y panoramización solo donde aporten lectura; priorizar buses compartidos y límites de voces para equipos modestos.
5. **Interfaz:** clics y confirmaciones discretos con sensación táctil/material; no asignar el mismo tono electrónico a cada botón.
6. **Variación:** bancos originales con selección ponderada sin repetición inmediata, variación pequeña de tono/velocidad/ganancia solo cuando no distorsione la identidad, y silencios deliberados.
7. **Prueba:** escucha comparativa en PC y Android, control de picos/volumen, prueba de fatiga por repetición y opción de reducir/desactivar capas.

### 13.5 Aplicación visual, UI y cinemática

El inventario de Game & Graphics muestra familias separadas de animaciones, efectos PFX, materiales/shaders, modelos/rigblocks, iconografía y layouts SPUI. Esto confirma que la referencia está compuesta por subsistemas especializados y no por una sola capa artística. Las oportunidades para Ecos del Cosmos son:
- UI: estados, jerarquía, grupos y navegación coherentes, reconstruidos con nuestros paneles de papel/cartón/madera y accesibilidad.
- Animación: reutilizar el principio de canales y eventos sincronizados, no las curvas ni los movimientos concretos.
- VFX: efectos por propósito y material (membrana, fluido, mineral, gas), con límites de partículas y shaders ligeros.
- Entornos: separar datos de escena, materiales, iluminación y efectos; construir nuestros dioramas y escenarios con identidad propia.
- Carga/cinemática: tratar progreso, composición visual y eventos de transición como sistemas distintos pero coordinados.

No se copiaron texturas, modelos, shaders, iconos, layouts, scripts ni datos propietarios. Los nombres de archivo se conservan únicamente como referencias privadas de auditoría.


## 14. Corrigendum de inventario: árboles completos y valores consistentes (21-dic-2026)

Se volvió a consultar la rama privada `carga/referencias-spore-p1-p2` del repositorio de referencias y se detectó que el árbol recursivo desde la raíz devuelve `truncated: true`. Ese listado raíz no es evidencia completa para contar las rutas profundas: solo mostraba 5.946 blobs de audio en el prefijo `Spore Audio/`.

Para evitar truncamiento se consultaron directamente los dos árboles hijo por su SHA:

### 14.1 Game & Graphics

- SHA: `eadca021a78940b852ce83cca74d03bcb2a82c76`
- Respuesta recursiva: `truncated: false`
- 50.562 entradas, 49.994 blobs.
- PNG exactos: **8.851**. El valor **8.759** de la subsección 13.1 es un recuento anterior y queda sustituido por 8.851.

### 14.2 Spore Audio

- SHA: `50cc00dba111d97ffc0f0badb444edbc00d181ea`
- Respuesta recursiva: `truncated: false`
- 29.775 entradas, 29.771 blobs y cuatro directorios: `0x061AD433`, `audio_mouthmap~`, `audio~`, `extra~`.

Distribución exacta por extensión del árbol completo:
- 20.411 `.snr`
- 8.848 `.prop_t`
- 289 `.pd`
- 79 `.pdr`
- 65 `.instrument`
- 41 `.sns`
- 10 `.eapdPixie`
- 8 `.mp3`
- 7 `.voice`
- 6 `.snd`
- 3 `.mrk`
- 1 `.0x05BAD11C`
- 1 `.log`
- 1 `.properties`
- 1 `.wav`

La subsección 2.1 sigue describiendo el subárbol `audio~` (29.485 recursos), no toda la carpeta `Spore Audio`. Al sumar las demás rutas hermanas y la configuración raíz se llega a los 29.771 blobs del árbol completo. Esos recuentos no deben sumarse entre sí como bibliotecas separadas.

### 14.3 Alcance de la verificación

Este corrigendum verifica rutas, tipos y metadatos declarados por los dos árboles Git hijo completos. No escucha ni decodifica los 29.771 recursos, no certifica sus licencias individuales, no descarga los bancos ni los integra en Ecos del Cosmos. El límite de propiedad y uso de las secciones 8 y 13 se mantiene.

**Regla para futuras consultas:** registrar el campo `truncated` de cada respuesta; para subdirectorios voluminosos, consultar el SHA del árbol hijo directamente. Un resultado recursivo raíz truncado no puede usarse para afirmar el total de una carpeta.
