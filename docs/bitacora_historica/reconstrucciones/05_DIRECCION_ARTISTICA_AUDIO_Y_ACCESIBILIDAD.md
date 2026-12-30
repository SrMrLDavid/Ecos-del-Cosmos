# Reconstrucción histórica — dirección artística, audio, interfaz y accesibilidad

**Naturaleza:** reconstrucción conceptual; no es manual de estilo final ni especificación de producción aprobada.  
**Fuente:** concepto temprano, Documento Maestro 1.0 y consolidaciones 3–6; complementa documentos actuales de dirección artística y UI.

## 1. Evolución visual

La primera concepción técnica era principalmente 2D, perspectiva aérea/top-down, movimiento libre, mapas amplios, sprites expresivos, iluminación 2D, partículas y contrastes neón/pastel/oscuridad. Se justificaba por rendimiento en equipos modestos y por obtener identidad con arte y comportamiento, no con modelos pesados.

Posteriormente se exploraron 2.5D y 3D. Documento Maestro 1.0 mantiene prototipos 3D aislados y el principio de no sustituir una base 2D con un experimento 3D sin decisión explícita. En registros más recientes, el PO definió una estética artesanal táctil: plastilina, papel, cartón, madera, stop-motion, superficies hechas a mano y tono semirrealista-cartoon con posibilidades acogedoras, surrealistas y perturbadoras.

Esta evolución debe conservarse como historia. La dirección posterior tiene prioridad como guía de diseño nuevo, pero los prototipos 2D/3D y sus pruebas de rendimiento siguen siendo conocimiento útil.

## 2. Materialidad y composición

La identidad artesanal busca que los elementos parezcan objetos físicos construidos: uniones, bordes, capas, marcas, irregularidades y respuesta de luz coherente. No basta con aplicar textura de madera o cartón a paneles planos; la materialidad debe influir en volumen, borde, silueta, profundidad, ensamblaje y animación.

La fuente recoge combinar belleza tranquila con extrañeza, misterio, oscuridad y horror ajustable. Los cambios de atmósfera deben venir de la región, ecología, historia o Estática, no de efectos desconectados.

## 3. Audio orgánico y música sistémica

La música es ecología, comunicación, ciencia, recurso y narrativa. Las especies pueden generar motivos o capas asociadas a comportamientos y hábitats. La mezcla cambia con actividad local, estado de los Ecos, ambiente y Estática.

Se propuso audio sintetizado o modular para reducir espacio y permitir variedad, pero la calidad debe evitar sonidos artificiales repetitivos, beeps genéricos o combinaciones que se conviertan en ruido. La síntesis es técnica posible, no obligación estética. La decisión posterior del PO prioriza sonidos orgánicos, naturales, variados y coherentes con el mundo.

El registro menciona 22050 Hz para un corte histórico de audio de Entrada 016; no debe convertirse en frecuencia universal de todos los recursos sonoros.

## 4. Interfaz y observatorio

La interfaz debe comunicar información compleja sin saturar el mundo. Los árboles de conocimiento se pueden consultar desde terminal, dispositivo o interfaz de base en vez de llenar permanentemente la pantalla. La UI debe ofrecer claridad, jerarquía, iconos y alternativas para señales auditivas. En documentos científicos puede conservarse nomenclatura técnica; la interfaz cotidiana debe ser accesible.

En el diseño posterior se explora un menú-observatorio dinámico que recorra escalas del universo, desde cosmos/galaxias hasta sistemas, planetas y vida, evitando reproducir simplemente una galaxia estática. Es propuesta de dirección que requiere prototipos y validación visual.

## 5. Accesibilidad como diseño base

La fuente enumera:
- controles reasignables y soporte de distintos dispositivos;
- subtítulos e indicadores visuales para señales de audio;
- radar de audio que convierta amenazas en señales visuales;
- contraste, filtros de daltonismo, brillo, tamaño de texto e iconos;
- automatización opcional de tareas repetitivas;
- opciones de sacudida, parpadeo, cámara y sonidos repentinos;
- filtro de intimidad para representación no explícita de reproducción;
- filtro de violencia que reduzca imágenes fuertes sin borrar consecuencias mecánicas;
- filtro de fobias que transforme apariencias sin cambiar hitboxes, comportamiento ni dificultad;
- filtro de talasofobia con mejor visibilidad submarina.

Los filtros deben preservar la mecánica: si una araña se visualiza como esfera por preferencia, su tamaño, hitbox, función y peligro no cambian. Un filtro visual no debe alterar dificultad ni hacer invisibles amenazas relevantes.

## 6. Anomalías visuales controladas

Se propuso que distorsión de interfaz, desfases, parpadeo o mapa fragmentado aparezcan solo cuando el contexto ficticio lo justifique: campos electromagnéticos, agujero negro, radiación o dimensión anómala. Deben distinguirse de errores técnicos reales y nunca usarse para esconder bugs o problemas de rendimiento.

## 7. Descanso y espacios seguros

Los santuarios de frecuencia se plantean como zonas virtuales tranquilas, con iluminación suave y paisajes sonoros relajantes, para descansar, organizar recursos o escuchar el ecosistema tras una expedición. No deben presentarse como sustituto de atención psicológica o médica.

## 8. Referencias e identidad original

Las obras y juegos nombrados en la fuente se tratan como referencias de sensaciones, mecánicas o categorías; no autorizan copiar personajes, diseños protegidos, música, código o assets. Cada referencia requiere una nota de qué se estudió, qué se transformó y qué alternativa original se diseñó. La licencia final de Ecos del Cosmos permanece sin decisión definitiva en la bitácora.


## 9. Detección del dispositivo activo y ayudas adaptativas

La cuarta consolidación conserva un requisito de experiencia concreto: no basta con ofrecer acciones comunes para teclado/ratón, mando y pantalla táctil; la interfaz debe detectar qué dispositivo está utilizando realmente la persona y adaptar los iconos, controles y ayudas durante la sesión.

- Distinguir teclado/ratón, mando y táctil según eventos reales de entrada, no por la mera conexión de un mando.
- Evitar que eventos emulados de ratón/tacto produzcan falsos cambios de dispositivo.
- No mostrar touchpad o controles táctiles en PC cuando no se está usando una pantalla táctil.
- Permitir cambios de dispositivo sin reiniciar y conservar el progreso de tutoriales para no repetir ayudas ya completadas.
- Ofrecer niveles de ayuda discretos: indicación breve, resaltado contextual, pestaña de controles del dispositivo activo y registro de explicaciones/descubrimientos.
- Aplicar el lenguaje artesanal también a botones, ayudas, controles, pantallas de carga y transiciones.

La consolidación describe una preparación histórica asociada a PR #41 y pruebas automáticas preparadas. No equivale a una certificación actual de detección física en todos los dispositivos. Deben verificarse los eventos emulados, mando real, táctil real y cambios de dispositivo en hardware.



## 10. Archivo histórico de sonidos y uso de referencias

La tercera consolidación advierte que los nueve sonidos examinados en aquel archivo eran referencias de terceros, no recursos propios. No se autoriza su redistribución, incorporación literal ni recreación casi idéntica. Deben inspirar únicamente características generales; los sonidos de Ecos deben tener composición, grabación o diseño original y procedencia documentada.

Se mencionan como herramientas candidatas Surge XT, LMMS y Audacity, además de síntesis y grabaciones propias. La disponibilidad de una herramienta no demuestra que sea gratuita en todas sus modalidades ni que cada recurso exportado tenga una licencia compatible; hay que comprobarlo por versión y activo.

La fuente también registra que una firma sonora por especie era deseada, pero su calidad debía depender de variedad, escucha humana y contexto ecológico. Una prueba numérica o salida Dummy no demuestra que el resultado suene bien ni que haya sido escuchado por el PO.


## Reconciliación con la tercera consolidación — Reconstrucción 48

La Reconstrucción 48 preserva la especificación histórica de identidad artesanal global, la inspiración stop-motion, la comunicación por firmas sonoras y la restricción de no redistribuir ni recrear casi idénticos los nueve sonidos de referencia citados en esa conversación. Este archivo continúa siendo el destino de dirección visual/audio; la evaluación auditiva humana y las pruebas de dispositivo siguen pendientes según la evidencia disponible.


## Addendum — audio E007/Build #8 y herramientas candidatas (15–17 dic-2026)

### Audio: problemas observados y alcance de las mediciones

La bitácora registra que el PO encontró los sonidos en general aceptables, pero muchos eran demasiado similares entre sí; algunos estaban altos o se activaban sin enemigos. La música de vínculos le agradó, pero la dirección exige variedad funcional/ambiental, timbres reconocibles y sonido propio por hábitat/especie/acción, no solo pequeños cambios de tono/velocidad.

El corte de mediciones reportó efectos/ambientes en torno a −18…−25 dBFS antes de normalizar y aproximadamente −25…−31 dBFS después; mezclas globales rondaban −30 LUFS. La cinemática utilizaba reproductores propios a 0 dB fuera del mezclador v2; PR #20 ajustó música/sting a niveles de catálogo que la bitácora describe aproximadamente como −11 y −14 dB. El paquete `ecos_audio_nivel_real` preparó efectos sueltos y mezclas por hábitat, cinemática y menú, pero una semilla de ruido diferente impedía igualdad exacta de secuencia.

`MEDICIONES.txt` distinguió dBFS pico, RMS dBFS, LUFS integrada y dBTP. Un error histórico de comparar dBFS con LUFS se corrigió. Las muestras atenuadas de `audio_muestras` no representaban volumen de juego, y `prueba_audio` medía criterios técnicos, no percepción. El PO aún debía escuchar muestras reales; Moto G54 no estaba probado en aquel corte. El archivo `Sonidos.zip` con nueve audios se mantuvo como referencia, no se subió ni incorporó y no puede reproducirse casi idénticamente como recurso del juego.

### Herramientas y disponibilidad histórica (snapshot 15-dic-2026)

La fuente comparó Summer Engine, LM Studio, Rosebud AI, GDevelop, Kimi Build, Shiny Gen y Godot Forge. Estas notas son una fotografía de disponibilidad/precio/versiones consultadas en esa fecha, no garantías actuales:
- Summer Engine: se consideró la opción más interesante para editar escenas/scripts Godot por prompts; versión de escritorio propietaria, exportación manual y conexión MCP descritas como gratuitas en ese corte; créditos de bienvenida y funciones avanzadas de pago. La compatibilidad consultada era Godot 4.6.1, con 4.7.1 prevista, sin confirmar 4.7.2.
- LM Studio: modelos locales/offline; requisitos Windows sugeridos de 16 GB RAM, 4 GB VRAM dedicada y AVX2. La Radeon HD 4300/4500 del PC del PO lo hacía poco recomendable sin comprobar CPU y memoria gráfica; abrirlo a la vez que Godot podía ser excesivo.
- Rosebud AI: prototipado 2D/3D desde prompts; el plan gratuito consultado daba créditos limitados, mientras descargar/exportar código y editarlo dependía de Pro o superior.
- GDevelop: motor MIT/open source con eventos visuales; opción de prototipos aislados, no exportación automática a Godot.
- Kimi Build y Shiny Gen: opciones experimentales de prototipado/remezcla, sujetas a cambios y créditos.
- Godot Forge: explorado como conexión entre agentes de IA y editor.

La evaluación R-22 se documentó en PR #28 con respaldo `backup/2026-12-15-before-R22-tooling`, SHA `cce7b07e60b0ab397f04d849dda87ff69e55a15a`; fue documental y no implicó instalaciones, cuentas ni pruebas. La lista de herramientas gratuitas propuesta incluía Godot, Krita, GIMP, Inkscape y herramientas de audio/3D en sus respectivas funciones; cada versión/licencia/uso requiere revalidarse antes de depender de ellas.
