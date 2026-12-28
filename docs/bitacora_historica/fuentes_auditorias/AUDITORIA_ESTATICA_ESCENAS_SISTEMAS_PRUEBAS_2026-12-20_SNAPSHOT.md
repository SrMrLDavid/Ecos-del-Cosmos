<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_ESTATICA_ESCENAS_SISTEMAS_PRUEBAS_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: c39a411b89ff605202f1180f4d3aa519103bfa4c. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría estática de escenas, sistemas auxiliares y pruebas — Ecos del Cosmos

**Corte:** 2026-12-20. **Base:** `main`.  
**Método:** lectura estática de escenas, scripts y configuración. No se ejecutó Godot ni se cambió código.

## 1. Configuración y escenas

`juego/project.godot` declara Godot 4.7, renderer Compatibility (también móvil), resolución base 1280×720, stretch `canvas_items`, escena de arranque `aviso.tscn` y autoload único `Cargador`.

Escenas revisadas:
- `aviso.tscn` → `vista/aviso.gd`.
- `carga.tscn` → `vista/carga.gd`.
- `menu.tscn` → `vista/menu.gd`.
- `inicio.tscn` → `vista/cinematica_inicio.gd`.
- `origen.tscn` → `etapas/celula/escena_celula.gd`.
- `juego.tscn` → `etapas/superficie/mundo_jugable.gd`.
- `planeta_lab.tscn` → `vista/planeta_lab.gd`.
- `vitrina.tscn` y `vitrina_comer.tscn` → escenas de inspección visual en `pruebas/`.

Las escenas principales son deliberadamente delgadas: cada una tiene un nodo raíz y un script que construye el contenido por código. Esto reduce duplicación de escenas, pero aumenta la importancia de revisar scripts de construcción y las rutas de transición.

## 2. Sistemas auxiliares

### X-001 — Consejos de carga mezclan mecánicas actuales con afirmaciones científicas

`Consejos.LISTA` tiene 20 consejos agrupados en Cuerpo/Mundo/Eco/Controles/Ciencia y elige uno al azar. Es útil para explicar mecánicas, pero:
- afirma que cada molécula recogida da ADN; revisar si todos los tipos de molécula tienen ese comportamiento y si se explica correctamente;
- dice que los planetas con lunas tienen mareas y que estas mueven pozas, lo que no puede generalizarse a todos los casos;
- dice que el fotorreceptor ayuda contra daño UV, aunque la auditoría S-005 confirma que percepción de luz y captación energética están confundidas en la lógica de dieta; distinguir protección, detección y metabolismo;
- presenta como hechos de juego las fuentes de origen de vida y membranas, pero las hipótesis científicas deben expresarse con el grado de incertidumbre apropiado.

**Acción:** revisión de cada consejo contra código y ciencia, y marcar si es tutorial, hipótesis o hecho. No se deben mostrar afirmaciones de sistemas aún no implementados como mecánicas existentes.

### X-002 — Aviso inicial contiene textos temporales y seguridad de estímulos

`aviso.gd` muestra el nombre provisional «ESTUDIO SIN NOMBRE», un aviso de destellos/sonidos intensos y una afirmación de guardado automático. El sistema de guardado observado en main existe, pero no se ha validado si cada fase guarda automáticamente ni si el jugador puede configurar destellos. El nombre del estudio debe mantenerse como provisional hasta decisión del PO.

### X-003 — Transición de salto es un efecto de pantalla, no transición semántica

`Transicion` implementa zoom radial, separación cromática, destello y cambio de FOV con callback al pico. Es reutilizable para transiciones entre escenas, pero el efecto actual puede sentirse como salto/warp y no necesariamente encaja con cada cambio de escala. No debe ser el único lenguaje de transición del futuro menú vivo I-029.

### X-004 — SDF procedural es un componente geométrico reutilizable

`SdfMalla` construye una superficie suave a partir de campo de distancia con método surface nets y separa arrays de malla de creación de ArrayMesh. La prueba de criatura valida malla cerrada, determinismo y cambio de tamaño por partes. Es una base técnica valiosa para formas orgánicas, pero no equivale a un editor de escultura libre completo.

### X-005 — Decorado micro es principalmente visual

`DecoradoMicro` dibuja suelo/techo, chimenea, pluma, piedras, gotas y rayos según el perfil del hábitat. La simulación decide peligros/posiciones; el decorado los representa. Mantener clara la separación entre señal visual y mecánica efectiva.

### X-006 — Identidad de versión y fase de desarrollo

`Version` fija ORIGIN 001 PROTOTYPE / Development Build / compilación 1. La nota del script indica que el contador solo cambia al cerrar versión oficial o cortar build interna. No debe incrementarse por cambios menores o por el mero hecho de generar PR.

## 3. Pruebas: cobertura y calidad de los veredictos

Se revisaron `prueba_arquitectura.gd`, `prueba_celula.gd`, `prueba_criatura.gd`, `prueba_fisica.gd`, `prueba_jugable.gd`, `prueba_pausa.gd`, `prueba_planeta.gd`, `prueba_universo.gd`, `vitrina_criatura.gd`, `vitrina_comer.gd` y escenas auxiliares de captura/pausa.

### Cobertura útil ya presente

- Arquitectura: separación entre simulación y nodos/UI/E/S, presencia de catálogos y lectura de datos.
- Célula: determinismo, guardado/migración, escalas, química, flujos, peligros, división y gasto de ADN.
- Criatura: malla no vacía/cerrada, determinismo, partes, normales y variación visual por semilla.
- Física: aceleración, deslizamiento, frenado y evento de ingestión.
- Planeta: familias, mallas/normales, determinismo y variación por semilla.
- Universo: determinismo, algunas relaciones científicas y variedad de sistemas/planetas.
- Pausa: congelación y reanudación del árbol.
- Vitrinas: capturas visuales de criatura y acción de comer.

### T-001 — Algunas pruebas terminan con código de salida 0 aunque acumulen fallos

`prueba_criatura.gd`, `prueba_fisica.gd`, `prueba_planeta.gd` y `prueba_pausa.gd` imprimen contador de fallos, pero llaman `quit()` sin código condicionado al resultado. En contraste, `prueba_arquitectura.gd`, `prueba_celula.gd` y `prueba_universo.gd` usan `quit(1 if fallos > 0 else 0)` (o equivalente). Según cómo el pipeline recoja el resultado, las primeras podrían terminar con código 0 pese a mostrar fallos.

**Acción:** normalizar todos los runners para devolver código distinto de cero ante cualquier fallo y verificar que CI consume ese código. No se modificó código.

### T-002 — Vitrinas no son pruebas automatizadas de aceptación

Las vitrinas guardan capturas en una ruta temporal del entorno CI `/tmp/claude-0/`. Son útiles para inspección de artefactos, pero no comprueban automáticamente composición, anatomía correcta, legibilidad, animación fluida ni experiencia del jugador. Además, las rutas de captura dependen del entorno y deben documentarse como artefactos de CI, no como archivos persistentes del proyecto.

### T-003 — Prueba de pausa carga la escena de origen, no todos los menús

La prueba comprueba presencia de pausa, pausa/reanudación y proceso activo durante pausa. No cubre volumen, calidad gráfica, retorno al menú, persistencia de ajustes, Android back ni navegación táctil.

### T-004 — Pruebas científicas verifican fórmulas puntuales, no validez global del generador

`prueba_universo.gd` verifica relaciones básicas (luminosidad, equilibrio, órbita, gravedad, Schwarzschild, clase espectral, zona habitable) y muestrea una cantidad de sistemas. Esto es valioso, pero no demuestra coherencia global de historias estelares, edades, atmósferas, estabilidad orbital, migración, formación planetaria o distribución estadística. Deben añadirse invariantes por tipo de objeto y pruebas de distribución con muestras y criterios declarados.

### T-005 — No hay prueba automática del flujo completo de arranque/guardado/reinicio

Las escenas se prueban por partes. No se observó una prueba de integración que ejecute desde `aviso` → `carga` → `menú` → nueva partida → etapa celular → guardar → cerrar → cargar → reanudar. Tampoco hay prueba en Android de suspensión/reanudación, rotación, back y persistencia real.

### T-006 — Cobertura física, auditiva y táctil sigue pendiente

Los tests headless no sustituyen:
- ejecución gráfica real con Compatibility;
- interacción táctil en dispositivo;
- revisión de audio por el PO;
- rendimiento sostenido, memoria, temperatura y consumo en PC y Moto g54;
- pruebas de accesibilidad/legibilidad.

## 4. Hallazgos transversales

1. El proyecto tiene una base procedural y una separación de sistemas valiosa, con pruebas significativas para el prototipo.
2. Los tests no cubren todavía todos los contratos de ORIGIN 001 ni la totalidad de las brechas de la etapa celular.
3. Los códigos de salida de varias pruebas deben normalizarse para evitar falsos positivos de CI.
4. La pantalla de carga actual usa consejos estáticos; I-029 propone una posible capa de microescenas, que debe diseñarse aparte y no reemplazar los consejos sin decisión.
5. La transición radial actual es un efecto disponible, no una gramática cinematográfica final.
6. La cinemática inicial sigue siendo provisional y no canónica según PR #38.

## 5. Límites

Esta revisión fue estática. No se ejecutó ningún test, no se abrió el proyecto en Godot y no se inspeccionaron capturas de CI en esta pasada. La presencia de un script de prueba no demuestra que haya pasado en la compilación actual. Los hallazgos deben cruzarse con los PR y los artefactos de CI correspondientes.


### Addendum — arnés de captura y escenas de prueba

Se completó la lectura de `juego/pruebas/captura_pausa.gd`, `escenas_captura_pausa.tscn` y `escenas_prueba_pausa.tscn`. Son arneses headless/visuales que instancian `origen.tscn`, esperan tiempos fijos, alternan pausa y guardan capturas en `/tmp/claude-0/`. No representan una ruta de juego ni un test de aceptación por sí mismos. La ruta temporal es específica del entorno CI.

Con esto se completa la lectura estática de los 42 scripts GDScript y 11 escenas TSCN bajo `juego/`; los archivos `.uid` se inventariaron como identificadores de recursos de Godot y no como lógica ejecutable.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.25. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
