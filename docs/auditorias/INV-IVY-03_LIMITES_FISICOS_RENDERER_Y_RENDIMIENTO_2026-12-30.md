# INV-IVY-03 — Límites físicos, renderer y rendimiento de I, Voyager para Ecos

> Fecha: 2026-12-30
> Fuentes oficiales: `ivoyager/ivoyager_core` — `PHYSICAL_MODEL.md`, `VISUAL_MODEL.md`, `PHOTOMETRIC_MODEL.md`, `GRAPHICS_PROFILING.md`.
> Alcance: lectura de documentación técnica upstream. No se han ejecutado los benchmarks en hardware de Ecos.

## 1. La arquitectura física y visual son dos capas diferentes

I, Voyager documenta explícitamente:
- **Estado físico:** elementos orbitales y datos de doble precisión (f64) que representan el sistema solar.
- **Estado visual:** transformaciones de Godot en float32, origen desplazado, farwarp y shaders para representar distancias enormes desde una cámara.
- Los nodos `IVBody` no son un motor de física de colisiones astronómicas.

Esto es útil para Ecos porque separa tres responsabilidades:
1. Simulación/datos (posición, órbita, masa, rotación).
2. Representación visual (malla, shader, LOD, escala, cámara).
3. Física de interacción local (colisión, daño, fragmentación, destrucción).

No conviene mezclarlas en un único script.

## 2. Límite explícito: Core no implementa colisiones astronómicas

El documento físico de upstream indica que las colisiones a escala astronómica no son una función del Core. Un proyecto puede construir su propio modelo de colisión y generar nuevos cuerpos/órbitas a partir del estado; para escenas locales puede usar sus propias formas de colisión y la física normal de Godot.

Implicaciones:
- `IVOrbit`, `IVRealPlanetOrbit` y `IVTrajectory` sirven para movimiento/posición y trayectoria; no solucionan el problema de los planetas que se rozan en vez de chocar.
- `IVBodyVisual` construye modelos visuales, no un collider planetario universal.
- Para las cinemáticas de impactos de Ecos se necesita un subsistema propio: detección de contacto/impacto, tiempo de colisión, transferencia de masa/energía/momento según fidelidad elegida, fragmentación, eyección, cráteres y efectos audiovisuales.
- Para minería, construcción, criaturas y combate local se pueden usar sistemas de física de Godot, sin arrastrar toda la arquitectura astronómica a escala local.

## 3. Rendimiento medido por el propio proyecto upstream

El documento `GRAPHICS_PROFILING.md` registra medidas en máquinas Intel/ANGLE, Intel/GL y NVIDIA/GL. No son medidas de la Radeon HD 4300/4500 del usuario ni deben extrapolarse como FPS exactos.

Hallazgos del informe:
- En el banco Intel por ANGLE, las vistas con atmósfera midieron aproximadamente **6–16 FPS** y las vistas sin atmósfera **16–54 FPS** en la configuración descrita.
- En la máquina GTX del informe, las vistas se mantuvieron a 60 FPS o más.
- La primera ejecución por ANGLE empleó alrededor de **90 segundos** compilando shaders a calidad Min/Normal en la configuración descrita; Compatibility compila al primer dibujo de forma síncrona en el hilo principal.
- El documento informa que el catálogo de estrellas ocupa alrededor de **51 MB** y que la cantidad de asteroides también tiene un coste significativo.
- Compatibility sacrifica funciones como identificación al pasar el ratón sobre órbitas/asteroides en la implementación descrita; algunas funciones de picking dependen de `IVFragmentIdentifier`.
- La reducción de calidad atmosférica y el uso de variantes airless reducen coste, pero no convierten el pipeline en automáticamente apto para hardware muy antiguo.

## 4. Consecuencia para la Radeon HD 4300/4500

El hardware de Ecos citado en la auditoría es una AMD Radeon HD 4300/4500, con Compatibility/ANGLE y OpenGL ES 3.0. No hay benchmark directo de esa GPU en la documentación upstream.

Por antigüedad y capacidad, se debe tratar como un objetivo más restrictivo que el equipo Intel de referencia hasta que una prueba real demuestre lo contrario. No afirmar un FPS estimado sin medir.

### No adoptar como configuración base

- Atmosferas de alta calidad con múltiples pasos de integración.
- Sombras complejas y mapas de sombras de alta resolución.
- Catálogo estelar completo de millones de puntos.
- PSF/glow y múltiples variantes de shaders sin control.
- Farwarp y mallas de alta complejidad si el universo jugable no lo requiere.
- 70.000 asteroides como cantidad mínima por sistema.
- Carga completa de los ~396 MiB de assets de I, Voyager.

### Sí estudiar como ideas

- Jerarquía de cuerpos y elementos orbitales.
- Representación por puntos/instancias para grupos muy grandes.
- Carga perezosa de modelos.
- LOD por distancia/tamaño en pantalla.
- Separación de estado físico y estado visual.
- Variantes de shader más ligeras y niveles de calidad escalables.
- Física local independiente para gameplay.

## 5. Propuesta técnica para Ecos

### Universo y mapa galáctico
- Usar una representación jerárquica de datos para galaxias/sistemas/cuerpos.
- Evaluar cálculo orbital con doble precisión en datos cuando sea necesario, pero dibujar con coordenadas relativas locales.
- Para mapas lejanos, priorizar puntos/instancias y niveles de detalle, no miles de nodos individuales.
- El sistema procedural de Ecos debe seguir generando universos/planetas originales; las tablas reales de I, Voyager pueden ser referencia de unidades, órbitas y parámetros, no catálogo obligatorio de jugadores.

### Sistema solar y cuerpos cercanos
- Reutilizar conceptos de órbitas y unidades solo después de instalar/probar los módulos mínimos.
- La vista y el HUD deben integrarse con la estética artesanal de Ecos.
- La selección debe tener una alternativa compatible sin FragmentIdentifier.

### Colisiones y cinemáticas
- Construir el sistema de colisiones cósmicas por separado del render y del cálculo orbital.
- Definir primero un nivel de fidelidad de impacto apropiado al dispositivo.
- Sincronizar evento físico y representación: contacto visible, deformación/fragmentación, eyección y resultado orbital.
- Mantener la física de superficie/objetos/criaturas local y acotada.

## 6. Plan mínimo de pruebas

1. Proyecto laboratorio Godot 4.7.2 Compatibility.
2. Una estrella, un planeta y una luna; sin atmósfera, sombras ni PSF.
3. Órbita básica y cámara de seguimiento.
4. Añadir un grupo pequeño de puntos orbitales y medir picking.
5. Probar LOD y carga perezosa.
6. Añadir una sola atmósfera simple y medir coste de compilación y FPS.
7. Medir memoria/tiempo de carga en PC objetivo y un dispositivo móvil modesto.
8. Solo ampliar calidad cuando la configuración base mantenga margen estable.

## 7. Decisión

I, Voyager aporta una base conceptual fuerte para astronomía, escalas, visualización y datos; no aporta el motor de colisiones planetarias que Ecos necesita. Para Ecos se recomienda **integración selectiva por capas**, no instalar todo el planetario ni adoptar sus niveles visuales por defecto.
