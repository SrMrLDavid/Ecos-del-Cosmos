# ORIGIN 001 · Actualización complementaria 005A — revisión visual y procedural de E005

- Fecha: 2026-12-13.
- Responsable: ChatGPT.
- Artefacto inspeccionado: ZIP adjunto por el PO, ecos_e005.zip.
- Identificación: LEEME_E005.md lo identifica como ORIGIN 001 PROTOTYPE, Development Build #4, Entrada 005 interna, rama claude/origin001-e005, PR #5 en borrador.
- Tipo de revisión: inspección de archivos, código y capturas incluidas; no ejecución de Godot.
- No se modificó juego/, la rama de Claude, main ni eon-respaldo.

## 1. Alcance real del ZIP

El ZIP contiene 149 archivos de proyecto, incluidos:
- 53 scripts GDScript y 53 archivos .uid.
- 12 escenas .tscn.
- 6 catálogos JSON.
- 7 archivos de audio .ogg.
- 1 fuente TTF con su archivo de licencia.
- Un icono SVG y 4 capturas PNG (o3_5, o3_20, o3_45, o3_70).

Las cuatro capturas corresponden a la etapa celular a 1280×720, no a un recorrido visual completo de ORIGIN 001. No se incluyeron capturas del menú principal, del laboratorio planetario ni del descenso cosmológico. Por eso esta revisión no pretende juzgar todas las escenas visuales de la versión.

La mayor parte de lo que se ve en la etapa celular se genera mediante código y primitivas 3D. Eso encaja con la necesidad de controlar geometría, cantidad de objetos y calidad en equipos modestos; también significa que hay oportunidades para mejorar la dirección artística sin depender de paquetes externos grandes.

## 2. Qué ya funciona visualmente como base

En las capturas de la etapa celular se aprecian varios aciertos que conviene conservar:

1. La célula tiene volumen blando, transparencia y una silueta reconocible. Se distingue de un personaje humano o animal terrestre.
2. El HUD tiene jerarquía estable: hábitat y objetivo a la izquierda, ADN/pulsos/dieta a la derecha, pausa arriba y recursos en la parte inferior.
3. Los materiales de los recursos usan colores diferenciados y las barras de membrana/materia se leen con rapidez.
4. La fumarola hidrotermal aparece como una fuente local de energía y peligro, no solo como un fondo genérico.
5. La pantalla de evolución ya separa el cuerpo del jugador de la interfaz de edición, aunque su forma actual corresponde al sistema antiguo de selección de partes.
6. La escena principal del menú (juego/scripts/vista/menu.gd) no es una pantalla estática: crea un fondo 3D con niebla, luz, una criatura animada, partículas, moléculas, destellos, logo con shader y audio.

Estas bases no deberían borrarse ni reemplazarse por una escena nueva sin preservar el comportamiento existente.

## 3. Observaciones concretas de las capturas y el código

### V-01 — La HUD informa bien, pero el contador de pulsos supera su meta

**Evidencia:** en o3_70.png aparece Pulsos 4/3. En juego/scripts/etapas/celula/sim_celula.gd, la línea 138 incrementa pulsos_sentidos cada vez que detecta un pulso, sin limitar el contador al objetivo.

**Prioridad:** P2 (coherencia visual y de estado).

**Propuesta:** mantener el contador interno si se necesita para telemetría, pero mostrar en HUD el progreso limitado a 3/3, o separar «sintonía de etapa» de «pulsos detectados en total». El jugador no debería ver una fracción que supera su denominador sin explicación.

### V-02 — La identidad de los hábitats necesita más señales ambientales propias

**Evidencia:** las capturas incluidas muestran una fumarola hidrotermal, una célula, partículas/moléculas y un espacio de fondo muy oscuro. La escena se entiende por la etiqueta y el cono luminoso, pero la vista disponible no muestra suficientes elementos para evaluar completamente el relieve, el agua, el sedimento ni la transición de iluminación.

**Prioridad:** P2.

**Propuesta:** diseñar una gramática visual de hábitat que cambie estructura y movimiento, no solo color:
- Fumarola: pluma mineral ascendente, partículas finas que siguen el flujo, depósitos y gradiente cálido alrededor de la chimenea.
- Poza termal: sedimento, vapor/gradiente térmico y variaciones de concentración según ciclo húmedo-seco.
- Océano bajo hielo: techo de hielo reconocible, luz filtrada azul, grietas y corrientes lentas.
- Poza de marea: transición de nivel, reflejos y cambios cíclicos de salinidad/luz.
- Gotas atmosféricas: tensión superficial, gotas suspendidas, condensación y ráfagas después de descargas.

Los cinco escenarios deben reconocerse incluso si se ocultan temporalmente sus títulos.

### V-03 — La célula necesita una presentación de edición más inmersiva

**Evidencia:** o3_70.png muestra el panel antiguo «Evolución» con una lista de seis partes y un botón de cierre. El concepto aprobado de I-019 describe un editor inmersivo de forma corporal y colocación libre, previsto en la Entrada 012.

**Prioridad:** P1 de diseño para E012; no es un defecto de E005.

**Propuesta:** conservar el panel actual como referencia histórica hasta que E012 lo sustituya; no construir dos sistemas de evolución paralelos. El editor futuro debe:
- Mantener visible la célula y su hábitat.
- Atenuar el mundo mientras se edita sin ocultarlo por completo.
- Permitir rotar la cámara alrededor del cuerpo.
- Permitir ajuste libre y precisión por ejes para colocar partes sobre la membrana.
- Enseñar el efecto físico de la modificación en una muestra limitada y reproducible del hábitat.
- Usar controles táctiles con objetivos grandes y alternativas de precisión.
- Tener deshacer/rehacer y una salida que cancele sin cambiar el genoma.
- Limitar el coste de reconstrucción de la malla durante el arrastre.

La idea no es copiar Spore o Dark Injection, sino crear una interfaz propia para organismos microscópicos.

### V-04 — El menú puede tener una identidad visual más narrativa y ecológica

**Evidencia de código:** juego/scripts/vista/menu.gd construye un fondo vivo con una criatura, niebla, partículas, moléculas, destellos, logo animado y sonidos ambientales. Usa una semilla fija de menú (2026). En calidad alta, las cantidades definidas por el script suman aproximadamente 220 partículas entre los dos emisores y unos 30 nodos de moléculas individuales; las cifras cambian con Ajustes.factor_particulas().

**Prioridad:** P2, sujeto a evitar conflicto con la Entrada 006 de Claude.

**Propuesta de dirección:** el menú debería sentirse como entrar en un atlas de historia natural cósmica: una pequeña escena viva, con una criatura o fenómeno que respira, variaciones lentas de luz, profundidad y sonido, sin sobrecargar el equipo. El menú puede cambiar con el contenido del juego (por ejemplo, una semilla o ecosistema representativo), pero conservar un resultado reproducible y una opción ligera.

No debe incorporarse una gran escena de partículas por defecto para todos los dispositivos. Antes de aumentar los efectos hay que medir el coste en los perfiles y equipos de destino.

### V-05 — Faltan capturas para evaluar el lenguaje visual completo

**Evidencia:** el ZIP contiene solo cuatro capturas de la etapa celular.

**Prioridad:** P2.

**Propuesta:** en entregas futuras archivar capturas de menú principal y opciones; arranque y transición; galaxia/sistema/estrella; planeta y atmósfera; sitio y hábitat; célula en cada uno de los cinco hábitats; panel de evolución y pausa.

Esto permitirá revisar continuidad, paletas y escala en lugar de juzgar cada imagen por separado.

## 4. Hallazgos adicionales de persistencia observados al abrir el ZIP

Estos dos hallazgos complementan el informe técnico PR #7.

### P1 — Se puede omitir la confirmación de sobrescritura si todas las ranuras existen, pero ninguna es legible

**Evidencia:**
- Partida.nueva_pisa(), juego/scripts/nucleo/partida.gd:26, devuelve verdadero solo si no hay ranuras libres y Partidas.mas_reciente() encuentra una ranura usable.
- Partidas.primera_libre() considera ocupada una ranura por la existencia de archivos, incluso si sus datos están dañados o pertenecen a una versión futura.
- Si las tres ranuras contienen archivos pero ninguna es usable, nueva_pisa() devuelve falso. La interfaz puede permitir iniciar una nueva partida sin abrir confirmación.
- Partida.nueva() entonces elige la ranura activa cuando no encuentra una libre; Partidas.escribir() puede reemplazar el archivo existente que no pudo interpretar.

**Riesgo:** una partida de formato futuro o una ranura dañada podría ser sobrescrita sin una confirmación explícita.

**Propuesta:** separar «ranura ocupada» de «ranura usable». Si no hay ranuras vacías, la operación de nueva partida debe pedir confirmación o bloquear la acción. Una ranura de formato futuro no debería sobrescribirse automáticamente; mostrar aviso y conservarla. Añadir pruebas con 3 archivos futuros, 3 archivos dañados y combinaciones mixtas.

### P1 — La migración puede sacar los archivos antiguos de la ruta automática tras fallar la copia

**Evidencia:** Partidas._migrar_legada(), juego/scripts/nucleo/partidas.gd:62–73, intenta escribir la ranura 1, pero el bloque que renombra partida.json y partida.bak a .migrada se ejecuta aunque ninguna escritura haya resultado exitosa. Además, si existe cualquier archivo en la ranura 1, la función retorna antes de revisar si es legible.

**Riesgo:** los datos originales podrían quedarse en archivos .migrada que el flujo normal ya no consulta, o no migrarse cuando hay una ranura 1 dañada.

**Propuesta:** renombrar cada archivo antiguo solo después de verificar una copia nueva legible. Si la escritura falla, conservar el archivo antiguo en su ubicación original. Si la ranura 1 está dañada, probar recuperación desde el legado antes de omitirlo. Añadir una prueba de fallo de disco/escritura y una prueba de ranura 1 dañada + legado válido.

## 5. Dirección artística que propongo investigar para Ecos del Cosmos

Una combinación propia de:
- **Atlas xenobiológico:** el planeta se presenta como un mundo documentado por una expedición. El jugador observa rastros, anatomía, alimentación, ciclos, fósiles, conductas y relaciones ecológicas.
- **Cosmos onírico y liminal:** escalas inmensas, silencios, luces lejanas, colores ambientales extraños y transiciones que provocan asombro, sin convertir todos los fondos en una nebulosa genérica.
- **Biología funcional:** la forma de cada organismo expresa cómo vive; las partes cambian locomoción, percepción, metabolismo, alimentación y supervivencia.
- **Misterio fantástico:** el Eco y otras anomalías pueden sentirse mágicos, pero tienen señales, límites y consecuencias consistentes dentro del universo.
- **Optimización visual:** profundidad y atmósfera con recursos medidos; cada partícula o luz debe tener una función estética o de lectura.

La bibliografía y los métodos de referencia están en docs/PLAN_REVISION_CHATGPT_CICLICA.md. Se prohíbe copiar diseños, textos, imágenes, audio o interfaces de obras ajenas.

## 6. Límites de esta inspección

- No ejecuté Godot ni las suites automáticas.
- No probé el ZIP en PC físico ni en Motorola Moto G54.
- Las capturas son evidencia de la presentación en ese momento, no un benchmark de rendimiento.
- El análisis del menú es lectura estática de menu.gd; no es una inspección visual del menú corriendo.
- No se inspeccionaron todas las escenas, scripts y catálogos de las 53 fuentes GDScript con la misma profundidad. Esta es una primera revisión de la entrega, no una auditoría exhaustiva de cada función.

## 7. Secuencia propuesta para el ciclo 005A

1. Claude revisa los dos hallazgos P1 de persistencia y añade pruebas antes de que el PO pruebe una partida importante.
2. Claude continúa la Entrada 006 sin que ChatGPT modifique sus archivos bloqueados.
3. ChatGPT mantiene investigación/documentación y desarrolla propuestas visuales/procedurales para menús, universo y biología con referencias reales y especulativas.
4. Cuando Claude libera las áreas correspondientes, se preparan modificaciones complementarias en una rama chatgpt/origin001-005A o subactualizaciones 005B, 005C, según el tamaño del trabajo.
5. Cada modificación se presenta como PR. Claude ejecuta Godot/pruebas y el PO valida experiencia visual y rendimiento real.

El resultado de esta revisión no significa que E005 esté validada en el Moto G54. La entrega sigue descrita como probada por Claude en PC headless, con el teléfono y el PC físico pendientes.
