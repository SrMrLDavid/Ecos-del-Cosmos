# Estudio inicial de referencias Spore P1/P2 para Ecos del Cosmos

**Fecha de consolidación:** 2026-12-18  
**Biblioteca privada:** [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos)  
**Commit de la biblioteca consultado:** `654c775177044faa5a523bb6a4bef4caeb1b66f2`  
**Inventario remoto observado:** 49.994 archivos dentro de `Spore (Game & Graphics)/`; árbol completo, no truncado.  
**Estado:** primera muestra técnica y visual; no representa una inspección exhaustiva de cada uno de los 49.994 recursos.

## 1. Qué contiene la biblioteca

Las extensiones más frecuentes observadas en el árbol remoto fueron:
- `.prop_t`: 11.989
- `.pfx`: 9.016
- `.png`: 8.851
- `.dds`: 5.130
- `.rw4`: 4.295
- `.gmsh`: 2.422
- `.anim_t`: 2.223
- `.locale`: 1.955
- `.blockdata`: 1.549
- `.smt_t`: 429
- `.spui`: 397
- `.shader`: 230

Las carpetas con mayor densidad incluyen animaciones, efectos de juego, geometría del editor, texturas de piel, modelos de piezas, rigblocks de criaturas, scripts de pintura, interfaz global, iconos de piezas y shaders. Esto confirma que el material debe estudiarse como un conjunto de sistemas conectados, no como un simple paquete de imágenes.

## 2. Animación y locomoción

Se leyeron muestras de archivos de animación y locomoción en la biblioteca privada:

### Clips por canales
Los ejemplos de caminar y correr separan canales de raíz, cuerpo, cabeza, boca, ojos, orejas y extremidades. Las secuencias usan claves temporales para posición y rotación; algunos canales controlan morphs/valores de rigblocks. Se identificaron eventos temporizados de pisadas.

### Acciones celulares
Los clips de movimiento ciliar y retracción de probóscide combinan canales corporales con eventos de sonido y efectos. En la retracción, el evento de efecto actualiza posición, rotación y escala; el movimiento, la boca y los ojos se sincronizan mediante claves.

### Recursos de gait
Los archivos `gait1` y `gait2` separan parámetros de marcha de los clips. Se leyeron claves de longitud de paso relacionadas con velocidad, fases, altura, gallop, inclinación del pie, curvatura de dedos, balanceo, offsets y límites angulares. El significado exacto de todas las unidades aún no está confirmado.

**Aplicación a Ecos del Cosmos:**
- combinar locomoción principal con expresión, mirada, respiración, exploración y estados internos;
- sincronizar sonido y efectos con hitos de una acción;
- tener perfiles de marcha según cuerpo, número/disposición de extremidades, velocidad, masa y terreno;
- no depender de una sola animación rígida para todas las criaturas.

## 3. Partes anatómicas y metadatos

Los metadatos de piezas consultados conectan plantillas parentales, nombre, capacidades, complejidad, recursos izquierdo/derecho, simetría, malla de editor/LOD, escalas, huesos y mapas de piel.

Ejemplos:
- una pieza de pie declara una plantilla específica, variante izquierda/derecha simétrica, capacidades relacionadas con velocidad/sprint, escala mínima/máxima, recuento de huesos y referencias a mapas diffuse/spec-bump/tint-mask;
- un elemento de agarre declara capacidades de agarre, salud, postura, socialización y ataque, offset de efecto, rotación inicial, malla, simetría, escala y más huesos;
- un accesorio de cabeza utiliza una plantilla distinta y transformaciones propias.

**Aplicación a Ecos del Cosmos:**
- separar el rasgo biológico de su malla, rig, material, miniatura y representación en el editor;
- usar conectores tipados y restricciones anatómicas;
- modelar capacidades como efectos funcionales con límites y contrapartidas, no como números aislados;
- representar simetría como opción, no como regla universal;
- vincular las estructuras al desarrollo, herencia y selección, sin convertir la evolución en una tienda de órganos.

## 4. Editor y herramientas de creación

Las plantillas genéricas de rigblocks contienen referencias para:
- iconos y layouts de estados desbloqueados/no desbloqueados;
- conectores de tipo bola/socket;
- mallas LOD y low-resolution;
- orientación sobre superficies;
- mallas de colisión;
- rotación de paleta, miniaturas y controles;
- sonidos asociados a mover, rotar o escalar.

Un catálogo de geometría del editor lista recursos para fondos, bases, anillos de rotación, geometría de huesos/vértebras, pintura y herramientas.

Los nombres de archivos de layout incluyen vistas de biblioteca, cuadrículas, filtros, búsqueda, listas, edición, perfiles, detalle de assets y tooltips. Los binarios `.spui` todavía no han sido decodificados.

**Aplicación a Ecos del Cosmos:**
- separar el modelo de datos anatómico de la escena que dibuja el editor;
- crear miniaturas y vistas de detalle coherentes;
- permitir comparar funciones, compatibilidad y límites antes de aplicar un rasgo;
- mantener la biblioteca útil tanto en PC como en móvil y no cargar un único panel gigantesco.

## 5. Efectos, partículas y calidad

Dos definiciones `.pfx` inspeccionadas muestran campos para color, rampa alfa, tamaño, textura, vida, mantenimiento, velocidad/dirección, gravedad, drag, rotación, tasa, modo y distancias LOD. Una de ellas tiene variantes condicionadas por los modos del juego y una asociación de sonido.

**Aplicación a Ecos del Cosmos:**
- describir cada efecto como datos: emisor, parámetros, duración, evento que lo activa, presupuesto y calidad;
- limitar cantidad/frecuencia/vida de partículas y aplicar LOD por distancia y hardware;
- generar efectos desde eventos funcionales (contacto, alimentación, división, defensa, clima, comunicación), no solo como decoración.

## 6. UI, iconos y materiales

Se hicieron inspecciones visuales de muestras, no de todas las imágenes:

| Familia de referencia | Cantidad observada en el inventario | Observación inicial | Aplicación propia |
|---|---:|---|---|
| `AssetBrowserGraphics/` | 530 PNG | Símbolos pequeños, navegación, estados, acciones, elementos de marco y panel. | Biblioteca de iconos con escala y estados coherentes. |
| `editors_creature~/` | 388 PNG | Recursos pequeños para el editor. | Controles con jerarquía clara y soporte táctil. |
| `CreaturePartIcons~/` | 229 PNG | Miniaturas cuadradas; familias como armadura, bultos, cristal, plumas, flora y cabello. | Miniaturas originales de rasgos que permitan comparar silueta y función. |
| `global_ui~/` | 348 PNG | Muestras de color, botones, cápsulas, marcos, paneles, barras e indicadores. | Componentes reutilizables para menú, HUD, pausa y editor. |
| `skinPaint_texture~/` | 1.574 DDS | Mapas separados nombrados diffuse, specBump y tintMask. Se decodificaron nueve muestras de tres piezas. | Separar color base, respuesta de superficie y máscara de variación cromática en materiales propios. |

También se leyó un archivo de localización de biblioteca que contiene etiquetas para búsqueda, filtros, ordenamiento, nombre/autor, detalle, navegación siguiente/anterior y categorías de criatura.

**Aplicación a la dirección artesanal:** la estructura funcional de los componentes puede servir como referencia, pero los iconos, texturas, marcos, miniaturas, fondos y materiales del juego deben ser nuevos y coherentes con arcilla/plastilina, papel, cartón, madera, tela y superficies biológicas.

## 7. Lo que todavía no se ha interpretado

- No se ha decodificado internamente el contenido de `.rw4`, `.gmsh`, `.spui` ni de todos los binarios.
- No se ha reconstruido un parser universal para formatos propietarios.
- No se han renderizado todos los modelos/texturas desde la API de GitHub.
- La muestra visual cubrió subconjuntos de cuatro familias PNG y nueve DDS, no todos los recursos.
- No se han medido FPS, memoria ni carga de CPU/GPU de recursos propios en Godot.
- No se ha probado nada en el PC antiguo o Moto G54 en esta investigación.

## 8. Cómo se convierte el estudio en algo útil

| Hallazgo de referencia | Sistema propio a diseñar | Entrada prioritaria |
|---|---|---|
| Estructura de layouts, iconos, paneles, estados y vistas | Biblioteca UI artesanal y experiencia coherente | **010A** |
| Puesta en escena, efectos de selección y respuesta | Animación de interfaz, transiciones y cargas | **010A** |
| Datos de partes, conectores, escalas y capacidades | Modelo de anatomía y reglas de compatibilidad | **010B** |
| Canales, eventos y recursos de gait | Sistema de animación corporal y locomoción | **010B** |
| Mapas por función y miniaturas de piezas | Materiales propios y editor de organismos | **010B** |
| LOD/contexto de efectos | Presupuesto de VFX por calidad y distancia | 010A/010B según el efecto |

## 9. Derechos y uso de la biblioteca privada

El repositorio de referencia es una biblioteca privada del PO, no una licencia para redistribuir activos de Spore ni una autorización para incluirlos en el juego. Este informe documenta propiedades, patrones y oportunidades funcionales; no contiene copias de las imágenes, modelos, audios ni scripts originales. La implementación final debe usar código/arte propio o recursos cuya licencia permita expresamente el uso previsto.

**Fuente de consulta:** [biblioteca privada P1/P2](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos). El análisis ampliado y los inventarios de trabajo están en el [PR #5 del repositorio privado](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos/pull/5), que sigue como borrador y no se ha integrado en su `main` al momento de esta revisión. Este documento es la síntesis canónica disponible en el repositorio principal del juego.


## 10. Barrera de uso y riesgo de la biblioteca privada (revisión 2026-12-19)

La biblioteca privada contiene material extraído/relacionado con Spore y su inventario observado es de 49.994 archivos. Su condición de repositorio privado y el hecho de que el PO tenga acceso no demuestran que los archivos puedan redistribuirse, publicarse, transformarse o incorporarse a un juego independiente. Mantenerla privada reduce exposición, pero no convierte el contenido en material libre ni elimina por sí solo los riesgos de derechos de autor.

Reglas operativas:
- no copiar ni sincronizar la biblioteca completa o subconjuntos de assets al repositorio público Ecos-del-Cosmos;
- no incluir modelos, texturas, iconos, animaciones, audio, vídeos, scripts o archivos propietarios en builds, demos o ZIP;
- no considerar recoloración, recorte, conversión de formato, traducción o edición como autorización para redistribuir;
- no subir al repositorio público capturas que revelen recursos protegidos de forma sustitutiva;
- conservar los informes como análisis de estructura, patrones y propiedades funcionales, sin adjuntar los originales;
- reconstruir modelos, materiales, animaciones y sonidos finales de forma independiente o usar recursos con licencias compatibles verificadas.

La investigación puede registrar rutas internas para que el PO localice material en su biblioteca privada, pero no debe convertir esas rutas en dependencias del juego. Los nueve audios de referencia externos indicados por el PO tampoco se incorporan ni se adjuntan; la identificación individual está pendiente en la matriz de fuentes.

**Estado:** regla de separación y no redistribución reafirmada. Cualquier duda sobre titularidad o permiso de un archivo concreto lo mantiene fuera del juego y del ZIP hasta resolverla; no se presume permiso por disponibilidad privada.
