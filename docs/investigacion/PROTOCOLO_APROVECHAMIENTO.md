# Protocolo de aprovechamiento, adaptación y trazabilidad

## Objetivo

Evitar dos extremos: construir todo desde cero cuando ya existe una solución legal y útil, o incorporar un paquete solo porque parece resolver el problema. La meta es **reducir tiempo de desarrollo sin degradar calidad, portabilidad, rendimiento ni identidad artística**.

## 1. Qué se investiga

La revisión incluye más que repositorios de código:
- scripts, librerías, algoritmos, sistemas de datos y arquitecturas;
- imágenes, texturas, atlas, iconos, modelos, rigging y animaciones;
- GIF, vídeos, cinemáticas, audio, música y efectos;
- shaders, partículas, materiales, herramientas de edición y pipelines;
- proyectos de Unity, Unreal, Godot, Roblox y software independiente;
- herramientas web y locales de modelado, pintura, animación, audio, edición y pruebas.

Se revisa primero lo que ya entregó el PO, pero la búsqueda no queda limitada a su lista.

## 2. Las cinco preguntas antes de adoptar

1. **¿Qué problema concreto resuelve?** No incorporar tecnología sin caso de uso del juego.
2. **¿Qué licencia cubre exactamente el elemento?** Código, assets, submódulos, datasets, fuentes, modelos IA, música y resultados pueden tener licencias distintas.
3. **¿Es compatible con Godot 4.7.2 Compatibility y los dispositivos objetivo?** Revisar C#, C++, GDExtension, compute shaders, APIs gráficas, extensiones y memoria.
4. **¿Cuánto cuesta mantenerlo?** Revisar tamaño, dependencias, autoría, mantenimiento, versión, documentación y facilidad de depuración.
5. **¿Ahorra tiempo sin encerrar el proyecto?** Comparar integración directa, adaptación parcial, port del algoritmo, reimplementación y solo aprendizaje conceptual.

## 3. Árbol de decisión de licencias

- **MIT / BSD / Apache-2.0:** normalmente reutilizables con los avisos y condiciones correspondientes; revisar dependencias, marcas, patentes y assets por separado.
- **CC0:** el recurso cubierto se puede reutilizar ampliamente; verificar que el archivo realmente está bajo CC0 y registrar su origen.
- **CC BY:** exige atribución y conservar avisos; se puede valorar para assets, siempre que se pueda atribuir correctamente y no haya condiciones adicionales.
- **CC BY-SA:** obliga a compartir adaptaciones bajo condiciones compatibles; no introducir recursos derivados sin evaluar cómo afecta la distribución del juego.
- **CC BY-NC / CC BY-ND:** no tratar como recursos finales del juego comercial ni modificar si la licencia prohíbe derivados.
- **GPL / AGPL:** requiere decisión de licencia y análisis de cómo se integra/distribuye. En el proyecto actual no se incorpora código GPL al juego; se estudian ideas y se implementan soluciones independientes.
- **Sin licencia, licencia ausente o ambigua:** no copiar código, malla, imagen, audio ni otros materiales. Solo se aprenden conceptos generales; buscar permiso explícito o licencia válida.
- **Licencia del repo sin cobertura del asset:** no usar el asset hasta resolver su procedencia y licencia.

Que algo sea público, descargable, open source, gratuito, un mod, una captura, una textura o una herramienta de extracción no equivale a permiso de redistribución.

## 4. Portabilidad y compatibilidad

Cada candidato se clasifica por:
- GDScript puro;
- C#/.NET;
- C++/GDExtension o módulo nativo;
- shaders normales o compute;
- APIs gráficas (Compatibility/GLES, Mobile, Forward+);
- dependencias del sistema, Python, frameworks o servicios;
- uso de CPU, GPU, RAM, VRAM, almacenamiento y número de entidades.

**Regla para el juego:** Godot 4.7.2 Compatibility es la línea base. No adoptar compute shaders, Vulkan obligatorio o plugins nativos hasta contar con una prueba específica en PC antiguo y Android/Moto G54. Si se porta desde Unity/Unreal/Roblox, separar el algoritmo de las APIs del motor y reconstruir la interfaz/adaptadores en Godot; no pegar código C#, C++, Blueprint o Luau como si fuera GDScript.

## 5. Prueba aislada antes de integrar

Cada candidato de código se prueba en una escena/proyecto de laboratorio o rama aislada. La prueba debe responder:
- ¿Importa en Godot 4.7.2 sin errores?
- ¿Funciona en Compatibility?
- ¿Funciona en una exportación Android real si la función es parte del camino móvil?
- ¿Qué memoria, FPS, CPU/GPU, draw calls, coste por agente/chunk y tamaño añade?
- ¿Puede apagarse, degradarse o sustituirse?
- ¿Hay pruebas automáticas y licencia conservada?

El candidato no se integra al flujo principal hasta que el resultado sea claro y el PO lo acepte.

## 6. Reutilización versus reimplementación

Escoger de forma explícita una opción:
- **Usar tal cual:** solo cuando se cumplen licencia, versión, compatibilidad y calidad.
- **Adaptar:** registrar archivos originales, cambios, dependencias y límites.
- **Portar el algoritmo:** conservar el principio matemático/funcional; reescribir la integración y las APIs para Godot.
- **Reimplementar de forma independiente:** cuando el código no tiene licencia, el motor no coincide, hay incompatibilidad o el diseño debe ser muy distinto.
- **Solo referencia:** documentar qué se aprendió, sin incorporar material expresivo protegido.

No se debe traducir un script propietario o sin licencia línea por línea. Se pueden explicar y reconstruir ideas generales a partir de especificaciones funcionales y conocimiento público, con diseño y código propios.

## 7. Procedencia en GitHub

Cada incorporación debe registrar:
- fuente y URL exacta;
- autor o titulares;
- licencia y URL/archivo que la contiene;
- tag/versión y commit SHA;
- archivos concretos utilizados y su hash cuando sea viable;
- dependencias y submódulos, con licencia propia;
- cambios y partes nuevas creadas por nosotros;
- ubicación final en `juego/`;
- prueba de importación, test funcional y mediciones;
- crédito requerido y copia de avisos de licencia.

Actualizar `docs/CREDITOS.md` en el mismo PR que introduce el recurso. Los informes de investigación registran también qué fue rechazado y por qué, para no repetir análisis.

## 8. Política especial de referencias Spore P1/P2

El repositorio [ArchivosUtilesDeSporeParaEcosDelCosmos](https://github.com/SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos) es una biblioteca privada para estudiar estructura, funciones, técnicas, composición y categorías.

- Su contenido no se copia a `juego/` ni al repositorio público por el mero hecho de estar almacenado allí.
- Las ideas funcionales se convierten en especificaciones independientes y los recursos finales (arte, sonido, animaciones, scripts) se crean desde cero o se obtienen de fuentes con licencia apropiada.
- No se consideran libres las imágenes, modelos, GIF, vídeos, audios o scripts de Spore extraídos de los ZIP.
- No basta con recolorear, recortar, retocar, traducir o alterar un asset protegido para declarar que el resultado es original.
- El inventario y los informes técnicos pueden citar rutas para trazabilidad dentro de la biblioteca privada, pero los documentos definitivos del diseño del juego se guardan aquí.

## 9. Herramientas web y servicios

Antes de depender de una web o IA generativa, revisar:
- qué funciones son realmente gratuitas y qué límites tienen;
- si se exige cuenta, créditos, conexión o pago de exportación;
- derechos comerciales y posibilidad de redistribución de resultados;
- privacidad de entradas, retención y uso para entrenamiento;
- formatos de exportación, resolución, marca de agua y calidad;
- estabilidad del proveedor y alternativa local/libre.

Una herramienta de IA es auxiliar y reemplazable; no debe ser requisito para abrir, compilar o jugar Ecos del Cosmos.

## 10. Clasificación obligatoria del conocimiento

Cada registro, comentario de revisión y decisión de implementación debe usar una categoría explícita. No mezclar categorías ni presentar una hipótesis como hecho:

- **Hecho:** dato respaldado por fuente, archivo, ejecución o evidencia identificable.
- **Idea:** posibilidad creativa todavía sin evaluar suficientemente.
- **Hipótesis:** explicación o relación provisional, con evidencia parcial y una forma prevista de comprobarla o refutarla.
- **Propuesta:** solución concreta presentada para evaluación; no se implementa ni se considera aprobada por estar escrita.
- **Decisión aprobada:** instrucción o criterio aceptado expresamente por el PO, con fecha y alcance.
- **Implementado:** cambio presente en una rama/commit identificable; no implica que esté probado.
- **Prueba:** ejecución concreta con entorno, SHA, procedimiento y resultado. Distinguir CI, inspección estática, ejecución real en PC y prueba física en Android.
- **Pendiente / descartado:** tarea abierta o alternativa rechazada, con motivo cuando se conozca.

Una relación entre categorías puede documentarse como: hecho → hipótesis → prueba → decisión → implementación. Una prueba fallida no se borra al corregir; se conserva el historial y se enlaza la nueva evidencia.

## 11. Entrega documental mínima

Una investigación termina solo cuando existe:
1. matriz comparativa y fuentes;
2. oportunidad de uso concreta y parte del juego;
3. decisión de licencia/compatibilidad;
4. plan de prueba o razón de rechazo;
5. responsable/entrada de trabajo y criterio de aceptación;
6. registro en GitHub y referencia desde el índice de investigación.

**Estado de este protocolo:** en uso operativo para orientar investigaciones y PR, pero **pendiente de aprobación formal del PO**. Su uso provisional no convierte sus criterios en una licencia o autorización para descargar, instalar, conectar o integrar herramientas/recursos; esas acciones siguen requiriendo autorización previa.
