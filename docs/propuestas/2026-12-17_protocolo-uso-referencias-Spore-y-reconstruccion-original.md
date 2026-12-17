# Protocolo de uso de referencias Spore y reconstrucción original

**Fecha:** 2026-12-17  
**Autor:** ChatGPT, a partir de una aclaración expresa del PO.  
**Estado:** protocolo de trabajo propuesto; requiere aceptación del PO. No concede derechos sobre activos de terceros ni autoriza cambios en el juego.  
**Relación:** inventario P1/P2, I-019, I-025 a I-028, editor, evolución, animación, interfaz, cinemáticas y dirección artística.

## 1. Intención del PO

El PO no entregó los ZIP para que queden como un archivo intocable. Su objetivo es que los estudiemos como referencias técnicas y visuales para encontrar soluciones a carencias actuales de Ecos del Cosmos y reconstruir sistemas propios, sobre todo:

- Evolución y modo creador de organismos.
- Editor celular y editor de criaturas.
- Modelos, anatomía modular y generación procedural.
- Animaciones y movimiento biológico.
- Escenas, escenarios, fondos, iluminación y composición.
- Menús, HUD, botones, iconos, navegación y catálogos.
- Cinemáticas y transiciones.
- Efectos, partículas, materiales, shaders y texturas.
- Planificación de civilizaciones, herramientas y vehículos para etapas futuras.
- Organización de recursos, optimización y flujos de producción.

Se entiende que el PO quiere aprender de muchas familias de archivos, no solo de los tres scripts Python. El análisis debe avanzar por lotes, con prioridades, sin afirmar que se inspeccionó manualmente cada uno de los 49.994 archivos.

## 2. Separar «estudiar» de «copiar o distribuir»

No se debe interpretar el informe R-23 como una prohibición de estudiar los ZIP. La intención es aprovechar su información para identificar problemas que resuelven, principios generales, estructuras funcionales y oportunidades de diseño.

Hay, no obstante, niveles diferentes de uso:

### A. Análisis de referencia
Inventariar, visualizar localmente, clasificar y discutir qué función cumple un recurso dentro de su juego de origen. Registrar metadatos, categorías y observaciones propias. No publicar copias del recurso.

### B. Especificación funcional independiente
Describir con palabras propias qué necesidad resuelve: por ejemplo, «permite editar el grosor de un apéndice a lo largo de su eje», «agrupa piezas compatibles», «transiciona entre estados locomotores» o «muestra previsualizaciones filtradas».

La especificación debe evitar reproducir la expresión concreta, nombres internos, estructura detallada o contenido creativo del recurso fuente cuando eso pueda constituir una copia.

### C. Reimplementación propia
Diseñar desde esa especificación un sistema distinto, con:
- Arquitectura y nombres propios.
- Código nuevo, no traducción línea por línea.
- Datos y formatos propios.
- Reglas de biología/evolución propias de Ecos del Cosmos.
- Geometría, siluetas, texturas, animaciones y composición visual originales.
- Pruebas, límites de rendimiento y documentación.

Los algoritmos matemáticos generales y las ideas funcionales se pueden estudiar e implementar de forma independiente, pero no se copia el texto de implementación ni se trasladan los formatos propietarios sin autorización.

### D. Recurso original
Crear una imagen, modelo, GIF, sonido o interfaz nuevos a partir de un brief funcional y visual independiente. No basta con recolorear, deformar, cambiar proporciones o añadir textura a un archivo de Spore para intentar que parezca otro recurso. La nueva creación debe diseñarse con su propia silueta, composición, estructura, materiales y detalles.

### E. Código o recursos de terceros incluidos en el paquete
La procedencia y licencia se revisan archivo por archivo. La licencia de SporeModder FX (herramienta) no equivale a una licencia de los recursos de EA contenidos en un paquete del juego. Tampoco la ausencia de una cabecera de copyright demuestra que un script sea de dominio público. Cuando exista una licencia identificable, se revisan sus condiciones antes de portar o incorporar el archivo.

## 3. Sobre el argumento de los mods de Spore

Es cierto que las comunidades de modding utilizan herramientas como SporeModder FX para abrir, inspeccionar y editar formatos del juego. Eso demuestra que existe un ecosistema de modding; no significa por sí mismo que los activos originales de EA puedan trasladarse a un juego independiente, publicarse en otro repositorio o redistribuirse fuera del contexto de Spore.

La EULA de Spore PC contiene una licencia limitada para uso personal/no comercial y cláusulas de restricciones y reserva de derechos sobre componentes y activos. La cláusula permite utilizar los activos suministrados para crear criaturas y elementos relacionados con Spore, pero no concede de forma general una licencia para reutilizarlos en Ecos del Cosmos. SporeModder FX es una herramienta comunitaria separada, con licencia GPL-3.0 para el propio código de la herramienta; esa licencia no cubre automáticamente los recursos de Spore que la herramienta puede abrir.

Por eso el proyecto puede estudiar el contenido y aprender de su organización, pero no debe asumir que «se usa para mods» equivale a «se puede llevar a un videojuego diferente». Si el PO desea distribuir un activo concreto derivado de Spore, se debe revisar el derecho específico o conseguir permiso. Este documento es una política de prudencia, no asesoría legal.

Fuentes:
- EA, Spore PC EULA: https://media.contentapi.ea.com/content/dam/eacom/en-us/eula/spore-end-user-license-agreement-pc.pdf
- SporeModder FX, página oficial de la comunidad: https://smfx.sporecommunity.com/
- Repositorio y licencia de SporeModder FX: https://github.com/Spore-Community/SporeModder-FX
- GitHub Terms of Service: https://docs.github.com/en/site-policy/github-terms/github-terms-of-service

## 4. Política de almacenamiento y GitHub

El repositorio Ecos del Cosmos es público en el estado actual. GitHub indica que quien publica contenido debe tener derecho a hacerlo, y el contenido público puede ser visto y copiado/forkeado por otras personas. Por tanto:

**No se subirán a este repositorio público los ZIP originales de Spore ni sus archivos extraídos sin una licencia o autorización comprobada.**

Sí se registrará en GitHub:
- Inventario de los ZIP, tamaño y hash.
- Índice de rutas y categorías (sin contenido binario).
- Función general de los scripts y metadatos de procedencia.
- Capturas propias del análisis solo cuando no reproduzcan material protegido.
- Especificaciones independientes.
- Código, modelos, texturas, escenas, GIF, audio y recursos que cree el equipo o que tengan licencias compatibles y verificadas.
- Pruebas, changelog, decisiones y enlaces a los PR correspondientes.

Los ZIP originales pueden permanecer en el almacenamiento local del PO. No se debe asumir que el aviso de biblioteca llena significa que GitHub es un sustituto de respaldo legal para archivos de terceros. Cambiar el repositorio a privado o crear otro repositorio requiere decisión expresa del PO; incluso un repositorio privado no convierte automáticamente una copia sin permiso en material autorizado.

## 5. Ciclo de vida de un recurso

Cada elemento analizado debe seguir esta secuencia:

1. **Referencia:** identificador, archivo/ruta local, ZIP de origen, hash, categoría y procedencia conocida.
2. **Función:** problema de diseño que resuelve y dónde aparece en el flujo de Spore.
3. **Aprendizaje:** principio funcional o técnico general redactado independientemente.
4. **Brief original:** requisitos, experiencia buscada, biología, estilo y límites de rendimiento de Ecos del Cosmos.
5. **Prototipo propio:** código/datos/modelo/imagen nuevos.
6. **Revisión:** originalidad, funcionamiento, licencia, compatibilidad y rendimiento.
7. **Integración:** solo con turno de implementación y aprobación correspondientes.
8. **Retención:** conservar el recurso fuente propio integrado, las fuentes/licencias y los registros. Eliminar duplicados temporales o prototipos no seleccionados solo con decisión del PO y después de respaldar lo necesario.

**Importante:** un recurso que ya forma parte del juego no debe borrarse solo porque «ya se usó». Se necesita para reconstruir y mantener el proyecto. Lo que puede limpiarse más tarde son copias de trabajo, derivados descartados, pruebas temporales o duplicados cuya retención ya no aporte valor.

## 6. Ficha obligatoria por recurso o familia

| Campo | Contenido |
|---|---|
| ID de referencia | REF-P1/P2-... |
| Archivo/ruta local | Ruta dentro del ZIP, no copiar el binario a GitHub |
| ZIP y hash | P1/P2 + SHA del ZIP |
| Tipo | Imagen, textura, modelo, animación, script, escena, UI, shader, efecto, audio |
| Sistema relacionado | Editor, evolución, locomoción, menú, cinemática, etc. |
| Función observable | Qué hace/qué problema resuelve |
| Observación de diseño | Qué aprendizaje general ofrece |
| Procedencia/licencia | EA, autor de mod, desconocida, licencia comprobada |
| Riesgo | Bajo/medio/alto/indeterminado y motivo |
| Brief original | Qué queremos crear de manera distinta |
| Estado | No revisado / inventariado / analizado / brief / prototipo / validado / descartado |
| Versión objetivo | ORIGIN 001, 002, 003+ u otra |

## 7. Priorización recomendada

### Prioridad 1 — Lo que ayuda a las carencias actuales
- Editor y partes celulares.
- Rasgos, conectores, restricciones y previsualización.
- Anatomía procedural y morphing.
- Animación locomotora y estados biológicos.
- Catálogo de organismos y fichas.
- Menús, HUD y elementos de navegación.
- Efectos de pulso, alimentación, división, daño y descubrimiento.

### Prioridad 2 — Profundización de la experiencia
- Cinemáticas y transiciones.
- Entornos, decoración y composición.
- Materiales, texturas y shaders.
- Efectos ambientales y partículas.
- Variaciones de organismos emparentados, grupos y comportamientos.

### Prioridad 3 — Versiones posteriores
- Vegetación, construcción, edificios, herramientas y vehículos.
- Interacción con civilizaciones.
- Catálogos de recursos y editores de otras etapas.
- Ecosistemas complejos y población a escala.

La prioridad es un orden de estudio, no una autorización para ampliar el alcance de ORIGIN 001.

## 8. Tareas por lotes y trazabilidad

No intentaremos inspeccionar visualmente y a mano los 49.994 recursos en una única pasada. El proceso será:
- Crear listados por carpeta, extensión y nombre.
- Seleccionar familias relacionadas con un sistema del juego.
- Inspeccionar una muestra representativa.
- Identificar referencias y variantes.
- Documentar la función general y los riesgos.
- Preparar briefs originales para los recursos de mayor valor.
- Registrar qué queda pendiente.

Cada lote tendrá un informe y una lista de archivos/rutas revisadas para evitar que se repita trabajo o se afirme que todo el paquete fue analizado cuando solo se revisó una muestra.

## 9. Secuencia con Claude y el turno de ChatGPT

Mientras Claude desarrolla ORIGIN 001 E010 v2, ChatGPT puede:
- Inventariar y analizar familias de referencia.
- Investigar arquitectura, biología, animación, UI, generación procedural y optimización.
- Documentar propuestas e ideas.
- Crear briefs originales y especificaciones.

ChatGPT no puede modificar código ni recursos del juego hasta que el PO declare expresamente su turno después de que Claude entregue E010 v2. La tarea de estudiar un script o diseño no equivale a permiso para portarlo o implementarlo en la rama de juego.

## 10. Estado inicial

- Se inventariaron 49.994 entradas entre P1 y P2.
- Se inspeccionaron tres scripts Python y una muestra de 60 miniaturas.
- No se inspeccionó manualmente cada imagen, animación, modelo o efecto.
- No se copió ningún recurso binario al repositorio.
- No se tradujo código.
- El PR #33 registra el primer mapa de familias y la arquitectura original propuesta.
- El presente protocolo convierte la intención del PO en un proceso de investigación y producción continua.

**Conclusión:** el material de referencia se utilizará de manera activa y sistemática para mejorar Ecos del Cosmos. El límite no es «no mirar/no aprender/no inspirarse»; el límite es no tratar activos de procedencia protegida o desconocida como si fueran nuestros para redistribuirlos. Nuestro objetivo es reconstruir la función y crear una solución propia, mejor adaptada a la evolución, el editor, la identidad visual y las restricciones del juego.
