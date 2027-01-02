# INV-IVY-05 — Planetarium y Project Template como referencia de escenas, navegación y UI

> Fecha: 2026-12-30
> Fuentes: `ivoyager/planetarium` y `ivoyager/project_template`, rama `master`.
> Comparación con Ecos: escenas de `juego/escenas/` y scripts de vista/UI ya inventariados.
> Alcance: lectura estática de escenas y scripts representativos; no se importaron escenas.

## 1. Qué aportan las aplicaciones oficiales

### Planetarium

La aplicación añade sobre el Core:
- escena raíz `planetarium/universe.tscn` y script `universe.gd`;
- `preinitializer.gd` para configurar CoreSettings, program objects, hilos y opciones;
- paneles separados de control, navegación, HUD, información y detalles de selección;
- `PopupGroup` para coordinar ventanas emergentes;
- `BootScreen` para ocultar la construcción del árbol y mostrar el progreso de inicialización/compilación de shaders;
- `ViewCacher` para recuperar una vista (cámara/HUD/tiempo) al iniciar.

La navegación no es un único menú: es una colección de vistas guardadas, botones, paneles de selección y herramientas de inspección conectadas a los managers del Core.

### Project Template

La plantilla ofrece:
- pantalla inicial/splash;
- panel de navegación y panel de selección;
- menú y opciones;
- hotkeys;
- guardado/carga;
- escena raíz que instancia la plantilla de universo.

El README advierte que es un viewer de sistema solar con estructura parecida a un juego, no un juego terminado. La GUI es un starter montado con widgets del Core.

## 2. Dependencias y límites de reutilización

Las escenas de Planetarium no son autónomas. Por ejemplo, `nav_panel.tscn` y `control_panel.tscn` referencian directamente escenas en:
- `res://addons/ivoyager_core/ui_widgets/`
- `res://addons/ivoyager_core/ui_components/`

Sin reconstruir el Core en su ruta oficial y sus recursos, copiar esas escenas produce referencias rotas. El `preinitializer.gd` también depende de clases globales/autoloads de Core, Tables, Units y Assistant.

La plantilla incluye ajustes para el plugin Save y sus modos de persistencia; no puede ejecutarse sin los plugins y assets requeridos.

## 3. Patrones útiles para Ecos

| Patrón | Qué hace en I, Voyager | Aplicación posible en Ecos |
|---|---|---|
| Vistas con nombre | Guarda cámara, objetivo y visibilidad de HUD por preset. | Transiciones guardadas entre galaxia, sistema, planeta, superficie y microbios. |
| ViewCacher | Recupera la última vista, descarta referencias obsoletas y usa una vista inicial alternativa. | Recordar la última zona/encuadre de navegación sin confundirlo con guardado de partida. |
| BootScreen | Oculta construcción del universo y comunica progreso real de inicialización/shaders. | Pantalla de transición/carga que indique generación de universo/planeta/bioma sin congelar al jugador. |
| Paneles independientes | Control, navegación, HUD, información y selección son piezas separadas. | UI modular que se adapta a cada escala y etapa del juego. |
| PopupGroup | Mantiene un popup abierto y sincroniza el botón, resolviendo confirmación de descarte. | Menús de opciones/creación/editor con control coherente de ventanas. |
| Preinitializer | Configura servicios y ajustes antes de construir la escena. | Inicialización de sistemas de Ecos ordenada y verificable, evitando dependencias circulares. |
| Widgets instanciables | Botones de velocidad, selección, zoom, fecha, HUD y vistas se reutilizan. | Componentes propios reutilizables para mapa cósmico, inventario, investigación y editor de criaturas. |

## 4. Diferencias que Ecos debe conservar

- Ecos no es un planetario del Sistema Solar real: debe generar un universo propio, persistente y compartido.
- Su menú debe contar el origen del universo y luego convertirse en un espacio navegable y jugable, no un panel científico estático.
- La estética de Ecos es artesanal (plastilina, papel, madera, stop-motion); no adoptar la apariencia visual de los paneles del planetario.
- La navegación debe integrar cinemáticas, eventos cósmicos y cambios de escala, no solo presets de cámara.
- Las pantallas y paneles deben funcionar con teclado, ratón, gamepad y táctil, y respetar resolución baja.
- La persistencia de una vista no equivale a persistir una partida, semilla, mundo, inventario o progreso.

## 5. Encaje con escenas actuales

El proyecto Ecos ya tiene escenas separadas de aviso, carga, inicio, juego, menú, origen, laboratorios y vitrinas. Por tanto, no conviene reemplazar el flujo actual por `universe.tscn` de Planetarium.

La referencia más útil es conceptual:
1. separar inicialización, estado del universo, vista/cámara, HUD y paneles;
2. mantener las escenas actuales y mejorar sus transiciones con un estado de navegación;
3. crear presets de vista propios para cada escala del universo;
4. recordar solo la vista válida, comprobando que el objeto/escena destino siga existiendo;
5. presentar progreso real al generar/recuperar un mundo.

## 6. Decisión

- No copiar escenas completas de Planetarium/Template en el runtime.
- No importar su UI como dependencia obligatoria.
- Reutilizar patrones de organización, estados, vistas, paneles y feedback de carga.
- Si se adapta código Apache-2.0, conservar avisos y registrar modificaciones.
- Antes de cualquier implementación, comparar con los scripts de vista/transición y menú de Ecos para no duplicar el sistema actual.
