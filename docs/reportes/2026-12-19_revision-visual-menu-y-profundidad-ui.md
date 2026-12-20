# Revisión visual del menú, profundidad UI y material de la criatura decorativa

**Fecha de actualización:** 2026-12-19  
**PR:** [#39 — sistema visual artesanal](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/39)  
**Commit de código/pruebas inspeccionado:** `6e4ad8a209422c0d176460d30af16c3a8b2ff2d8`  
**CI:** [#50558339444](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50558339444)  
**Estado:** importación, pruebas estructurales y captura renderizada completadas con éxito; revisión visual realizada. Continúa siendo una iteración de 010A.1, no la aceptación de 010A.

## 1. Capturas renderizadas examinadas

Se descargó el artefacto `menu-visual-1280x720` de CI #50558339444 y se abrieron ambas imágenes:

- `menu_1280x720.png`
- `opciones_1280x720.png`

Las capturas se generaron con Godot 4.7.2 en un runner Linux con pantalla virtual. Se inspeccionaron los píxeles renderizados, no solo las medidas de controles o las salidas de pruebas headless.

### 1.1 Menú

- La paleta cálida y el logotipo de arcilla/terracota ya se distinguen de la estética neón anterior.
- Los botones de papel tienen borde irregular y una segunda capa desplazada. La capa ahora rebasa la superficie principal y se aprecia como un borde inferior/lateral, aunque la profundidad todavía es sutil; se puede reforzar después con sombra de contacto y una reacción de presión más física.
- El menú conserva una jerarquía legible: logotipo, acciones y tarjeta informativa.
- La columna termina en Y=681 y el pie empieza en Y=692: separación medida de 11 px a 1280×720.
- La criatura decorativa ahora tiene una membrana opaca y mate, y ya no parece una esfera de vidrio. Sin embargo, en la captura sigue leyéndose como una masa casi esférica muy lisa, de silueta poco distintiva; el flagelo asciende y sale del encuadre superior, por lo que parece un tubo recortado. Esto es ahora la limitación visual más evidente del menú.
- Las pequeñas moléculas y puntos de luz todavía se sienten más como marcadores de prototipo que como elementos físicos de una maqueta.
- La tarjeta informativa oscura se lee correctamente, pero puede desarrollar mejor capas, borde, sombra y jerarquía material.

### 1.2 Opciones

- El panel central ahora es opaco: el fondo cósmico ya no se transparenta a través de él.
- Su textura oscura comunica cartón o placa de soporte y mantiene legibilidad del texto y los controles.
- Los botones de calidad, deslizadores y controles conservan tamaños y jerarquía; el pomo del deslizador funciona como elemento de madera/material cálido.
- La composición aún puede mejorar en profundidad física, capas internas y tratamiento del estado seleccionado, pero no hace falta rehacer el panel desde cero.

## 2. Cambios implementados en esta iteración

### 2.1 Botones: espesor visible

En `juego/scripts/ui/tema_hud.gd`, el botón principal incorpora una segunda placa oscura desplazada. La dimensión se amplió de `(ancho - 6, alto - 5)` a `(ancho, alto)`, manteniendo posición `(3, 5)`, para que el borde inferior y derecho sobresalga de la superficie frontal.

La prueba verifica que:
- existe la capa inferior;
- queda detrás del botón;
- no intercepta el ratón;
- sobresale por los bordes derecho e inferior.

### 2.2 Paneles: opacidad predeterminada y Opciones

- `TemaHud.panel()` tiene opacidad predeterminada 1.0; las llamadas que requieran translucidez pueden pedirla explícitamente.
- La pantalla de Opciones del menú se cambió de `TemaHud.panel(0.9)` a `TemaHud.panel(1.0)`.
- `prueba_menu_1280.gd` verifica explícitamente la opacidad completa del panel de Opciones.

### 2.3 Célula decorativa del menú: tratamiento localizado

La inspección de `juego/scripts/etapas/celula/criatura.gd` confirmó que el material base general de Criatura usa transparencia, rugosidad baja y especularidad alta, algo que puede ser válido para otras representaciones biológicas. No se modificó ese material global.

Solo el organismo decorativo del menú recibe estas modificaciones después de crearse:
- cuerpo opaco, con roughness 0.78, especularidad 0.06 y rim reducido a 0.12;
- apéndices casi opacos y con roughness 0.82;
- emisión reducida.

La prueba verifica opacidad, rugosidad alta, especularidad/rim bajos y paleta cálida. La captura confirma que ya no se percibe como gel de vidrio, pero también revela que la silueta aún necesita personalidad y detalles orgánicos.

## 3. Evidencia de CI #50558339444

Ambos trabajos concluyeron correctamente:

1. **Import and test handcrafted menu/UI** — success.
2. **Render menu and options for visual inspection** — success.

Las pruebas de consola registraron `Fallos: 0` para las dos suites. Se confirmaron:
- carga de escena de menú;
- panel de Opciones con alfa 1.0;
- columna no invasiva del pie (681 / 692);
- botón Salir en escritorio;
- paleta arcilla/terracota y ausencia del degradado turquesa antiguo;
- criatura decorativa mate, opaca y poco especular;
- capa inferior del botón visible por su geometría de desbordamiento.

La captura se abrió manualmente después de la ejecución. La revisión visual confirma la opacidad del panel y el cambio general del material, pero también identifica la criatura recortada/sin rasgos de superficie como pendiente.

## 4. Próxima iteración recomendada

Prioridad inmediata: mejorar el organismo decorativo sin alterar la clase global `Criatura` ni el material común de las criaturas del juego.

Propuesta de trabajo:
1. Revisar el encuadre y la trayectoria para que el flagelo no entre/salga del borde superior de forma accidental.
2. Hacer que la silueta tenga una lectura biológica intencional, no una esfera con un tubo recto.
3. Evaluar deformación superficial sutil, órganos visibles o membrana con irregularidad de escala apropiada; evitar añadir una textura genérica uniforme.
4. Conservar una opción de calidad baja para sistemas antiguos: pocos vértices/órganos, sin mapas pesados ni procesos caros por cuadro.
5. Crear una nueva captura y comparar antes/después.

Después se revisará la tarjeta informativa y el fondo. No se aplicará un acabado global de arcilla a tejidos, agua, minerales u otros materiales que deben conservar identidad propia.

## 5. Dirección sonora: eliminación temporal de pitidos del menú

La inspección de `juego/datos/sonidos.json` confirmó que el menú disparaba dos efectos tonales sintéticos:
- `pulso`: tres capas de onda seno alrededor de 196 Hz, separadas por retardos y repetidas automáticamente cada 14–22 segundos;
- `ui_click`: onda triangular de 900 a 640 Hz, utilizada en interacción de botones.

Para respetar el criterio sonoro indicado por el PO, en el commit `3c2e2f8ec644620af904d3f53de963f962e39043`:
- se quitó el pulso automático del menú;
- la función local de sonido de interfaz quedó temporalmente silenciosa, así que los botones no emiten ese click genérico;
- se conservaron las recetas del catálogo y la música `ambiente_origen.ogg` sin cambios.

El commit `b1f274ed149b63554eb6836f45a49b83aafcc03a` añade pruebas para evitar que `menu.gd` vuelva a invocar directamente esos dos efectos. CI #50558636304 terminó correctamente con ambos trabajos en `success`: importación, pruebas estructurales y nueva captura renderizada. El log confirma ambas comprobaciones de silencio y `Fallos: 0`. El artefacto más reciente también fue descargado y la captura de menú se abrió; no cambia visualmente respecto a la versión anterior. No se considera una solución sonora final: el reemplazo deberá basarse en sonidos táctiles/orgánicos originales o con licencia verificada. El resto de efectos y la música aún necesitan una auditoría por separado.

## 6. Iteración de encuadre y crecimiento del flagelo

La primera corrección de escala/posición redujo la célula, pero la captura #50558827882 mostró que el flagelo aún salía del borde superior. No se dio por resuelto hasta revisar los parámetros anatómicos.

Se encontró que `Genoma.con_parte()` asignaba `crec=1.0` de forma fija, y `Criatura._crear_partes()` ignoraba cualquier valor inicial distinto. Se implementó una extensión compatible:
- `Genoma.con_parte(g, tipo, crecimiento = 1.0)` admite un valor inicial opcional y lo limita a 0..1;
- `Criatura._crear_partes()` lee `crec` cuando existe y utiliza 1.0 como valor predeterminado;
- las partes existentes sin campo `crec` mantienen su crecimiento anterior;
- el menú crea su flagelo con crecimiento 0.35, escala decorativa 1.15 y desplazamiento vertical -0.35; todo el ajuste visual sigue limitado a la criatura decorativa.

La prueba de menú comprueba el valor del genoma, el crecimiento realmente aplicado, la escala y la posición vertical esperada.

**CI #50559023525:** ambos trabajos terminaron en `success`:
- importación y pruebas de interfaz;
- captura renderizada de menú y Opciones.

Las suites registraron `Fallos: 0`, incluyendo las comprobaciones de crecimiento del flagelo. La captura de 1280×720 se descargó y abrió: el flagelo queda ahora completamente dentro del encuadre; el cuerpo es más pequeño y la composición se siente menos saturada. La silueta aún necesita más carácter orgánico y detalles de membrana/estructura celular; el flagelo sigue teniendo una lectura algo rígida y puede recibir una animación más natural en una iteración posterior.

## 7. Limitaciones y aceptación

- CI se ejecutó en Ubuntu con pantalla virtual; no equivale a pruebas en Windows con la Radeon HD 4300/4500 ni en el Moto G54.
- La captura a 1280×720 verifica una resolución de escritorio, no todas las proporciones ni densidades de pantalla.
- No se ha demostrado rendimiento en el hardware mínimo.
- El aspecto de la criatura decorativa necesita otra iteración visual.
- PR #39 sigue abierto y en borrador; no se fusionó.
- No se modificó `main`.
- 010A no está completa ni aceptada. No se genera ZIP final de aceptación y 010B permanece bloqueada.

## 8. Capturas de referencia de esta iteración

Artefacto de CI: [menu-visual-1280x720, ejecución #50559023525](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50558339444).

---
Este informe registra pruebas y observaciones de una iteración experimental. No declara la dirección artística terminada ni la aceptación del producto por el PO.
