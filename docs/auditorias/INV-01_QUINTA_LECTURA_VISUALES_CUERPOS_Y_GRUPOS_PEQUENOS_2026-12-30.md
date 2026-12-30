# INV-01 — Quinta lectura: visuales de cuerpos y grupos de cuerpos pequeños

> Fecha: 2026-12-30
> Commit de referencia: `3778080ca69dd3557eedfb57fc6381337e03e9b8`
> Alcance: lectura estática de los tres scripts restantes de la familia no aislada. No se ejecutaron shaders ni escenas.

## 1. Resultado de la revisión

Con esta tanda quedan revisados documentalmente los **93/93 GDScript** que la auditoría de inventario clasificó fuera de carpetas con `.gdignore`, fuera de los 56 scripts de la ruta canónica `juego/scripts/` y fuera de los 44 scripts de prueba `juego/pruebas/`.

Esto no significa que los 93 estén activos: parte pertenece a módulos de I, Voyager, utilidades, demos o addons. Tampoco significa que los 403 scripts bajo directorios `.gdignore` hayan sido auditados individualmente; permanecen en lotes aislados pendientes.

## 2. Archivos examinados

### 2.1 `tree/body_psf.gd` — `IVBodyPSF`

- **Función:** quad orientado a cámara que representa la función de dispersión de punto (PSF) de un cuerpo celeste; controla transición visual entre disco resuelto y fuente puntual, halo/glare y borde atmosférico/limbo según los modelos ópticos descritos.
- **Dependencias:** `IVBody`, `IVShellsModel`, `IVCoreSettings`, `IVGlobal`, `IVExposureManager`, `IVPSFSettings`, `IVPhotometry`, datos tabulares y shaders específicos.
- **Valor:** referencia técnica para transiciones de escala y representación de estrellas/planetas a distancias enormes sin que desaparezcan abruptamente.
- **Riesgo:** no es un efecto de brillo independiente; es parte de una cadena fotométrica y de render de I, Voyager. Depende de shader globals, exposición, geometría de discos y configuración. No copiar como shader aislado ni asumir que funciona igual en Compatibility.
- **Decisión:** estudiar el principio de transición punto/disco para el mapa del universo; no integrar el sistema completo sin perfilado.

### 2.2 `tree/body_visual.gd` — `IVBodyVisual`

- **Función:** referencia de orientación/rotación del cuerpo y fábrica de su modelo visual; decide entre escena empaquetada, malla personalizada y `IVShellsModel`; gestiona capas, rangos de visibilidad, farwarp y geometría local de sombras.
- **Dependencias:** `IVAssetPreloader`, `IVGlobal`, `IVCoreSettings`, `IVShellsModel`, `IVBodyPSF`, `IVDynamicLight`, recursos y modelos tabulares.
- **Hallazgo crítico:** el propio comentario del código declara que I, Voyager Core no planea implementar colisiones de modelos, porque devolver interacciones de formas a la física orbital sería demasiado complejo.
- **Valor:** patrón de separación entre cuerpo físico y representación visual, modelos intercambiables, carga perezosa y escalas visuales.
- **Decisión:** conservar como referencia de arquitectura. No usarlo como sistema de colisión planetaria ni de terreno destructible. En Ecos, colisión, daño y destrucción deben ser subsistemas propios separados del render.

### 2.3 `tree/sbg_positions_visual.gd` — `IVSBGPositionsVisual`

- **Función:** dibuja posiciones de grandes grupos de cuerpos pequeños (asteroides y grupos orbitales) mediante puntos/point sprites, usando datos orbitales en atributos de malla y shaders que calculan posiciones.
- **Dependencias:** `IVSmallBodiesGroup`, `IVFragmentIdentifier`, `IVSBGHUDsState`, `IVBodyHUDsState`, `IVThemeManager`, `IVSettingsManager`, datos binarios y shaders.
- **Valor:** técnica de visualización masiva: representar miles de cuerpos como puntos en GPU sin crear un Node3D por objeto.
- **Límite importante:** el propio script reconoce que la identificación de fragmentos se desactiva cuando `IVFragmentIdentifier` no existe, como en el renderer Compatibility; los puntos pueden conservar una representación visual sin ese picking.
- **Decisión:** muy interesante para cinturones de asteroides y mapas de densidad de Ecos. Requiere prototipo reducido en Compatibility, selección alternativa (CPU/espacial) y límite de cantidad de puntos.

## 3. Implicaciones para el diseño de Ecos

1. **Separar simulación, visualización y colisión.** `IVBodyVisual` refuerza que un cuerpo astronómico renderizado no es automáticamente una forma física colisionable.
2. **No confundir PSF con explosiones.** La PSF modela respuesta óptica/halo de fuentes puntuales; no representa energía de impacto, fragmentación ni eyección de material.
3. **Aprovechar MultiMesh/point sprites por lotes.** Para cinturones, polvo, enjambres y marcadores astronómicos, la idea de dibujar grandes cantidades en GPU puede ahorrar nodos, pero hay que validar el camino Compatibility.
4. **Resolver picking por separado.** Si no se puede usar el sistema de fragment IDs, crear una estrategia de selección propia (rejilla espacial, rayos, partición por sectores o selección por grupos).
5. **Preservar el estilo propio.** Los cuerpos y el HUD de Ecos pueden usar datos y patrones de cámara sin heredar el tratamiento fotométrico ni la interfaz del planetario.

## 4. Cierre de la tanda INV-01

- 93/93 scripts fuera de `.gdignore` y fuera de `juego/scripts/`/ `juego/pruebas/` han recibido lectura y clasificación estática.
- 56 scripts canónicos y 44 scripts de prueba se mantienen como conjuntos separados; sus auditorías funcionales/test siguen su propio seguimiento.
- 403 scripts bajo carpetas con `.gdignore` continúan aislados; no se clasifican como eliminables.
- No se cambió código, escenas, shaders, datos ni recursos.
- No se probó rendimiento ni compatibilidad de los módulos I, Voyager.
- La identificación del origen upstream y la reconciliación de complementos se documenta aparte en INV-IVY-01 y la reconstrucción del addon Voxel Destruction en INV-VD-01.
