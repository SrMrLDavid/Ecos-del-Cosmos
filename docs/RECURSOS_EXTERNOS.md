# Recursos y herramientas externas

Estado: **evaluación, nada instalado, pagado, conectado ni integrado** (orden del PO, 12-dic). Fecha: 2026-12-12.
Cada afirmación dice de dónde sale. «General» = conocimiento general de Claude sin verificar hoy; **pendiente de comprobar** antes de decidir.

## 1. ForgeGUI
**Fuentes:** análisis de terceros en nilo.io («ForgeGUI AI Features», escrito por un competidor, así que puede ser sesgado) y fichas de directorios. **No se pudo leer la web oficial ni sus términos**: todo lo de licencias y privacidad es **pendiente de comprobar en la fuente oficial**.
| Pregunta | Lo que se encontró |
|---|---|
| Qué genera | Imágenes de interfaces (no UI funcional), miniaturas e iconos de juego en imagen estática, y un borrador 3D en **GLB** con textura a partir de texto/imagen de referencia, que «normalmente necesita limpieza, rigging y optimización». Orientado a Roblox/UEFN. |
| Formatos | Solo GLB está documentado para 3D. Sin FBX/OBJ/STL. Imágenes se descargan directo. |
| Límites | 3D exige suscripción de pago y reserva 60 créditos; una imagen estándar cuesta 10. Límites de triángulos de Roblox: decenas de miles. |
| Precios (según la fuente, a verificar) | Gratis con créditos iniciales; Starter 9,90 USD/mes (1.000 créditos); Pro 19,90 (4.000); Studio 49,90 (10.000). Los planes de pago añaden generación privada, sin marca de agua y alta resolución. |
| Licencia | La fuente **no indica** términos de propiedad ni de uso comercial en el plan gratuito. |
| Privacidad | Las generaciones gratuitas **pueden aparecer en un catálogo público** salvo que se desactive; retención y entrenamiento: no indicado. |
**Encaje:** como productor de recursos visuales sueltos (iconos, HUD, borradores 3D) podría servir; **no** reemplaza a Godot ni a un modelador. Un GLB de IA exigiría revisar escala, geometría y texturas antes de entrar a Godot (Godot importa glTF/GLB). Para nuestro estilo (simulación procedural por código, célula blanda en CPU) el aporte inicial sería sobre todo iconos/HUD. **Recomendación:** no usarlo hasta leer sus términos oficiales y probar una muestra gratuita con el PO, **sin subir material sensible** (catálogo público).

## 2. Otras herramientas (general; verificar antes de decidir)
| Herramienta | Problema que resolvería | Ventajas | Limitaciones / coste | Integración con Godot |
|---|---|---|---|---|
| Blender | Modelos 3D, rigging, bake de texturas | Gratis, abierto (GPL) | Curva de aprendizaje; el PO o una IA tendría que operarlo | Exporta glTF 2.0, que Godot importa |
| Material Maker / Krita / GIMP | Texturas e iconos | Gratuitos | Trabajo manual | PNG/ORM a Godot |
| Audacity, LMMS, o síntesis propia (`audio_notas` de GENESIS) | Efectos y música | Gratuitas / ya existe | Escucha solo la puede hacer el PO | OGG/WAV; o `AudioStreamGenerator` |
| GitHub Actions (automatización) | Ejecutar las suites en cada PR | Gratis para repos públicos (general) | Requiere binario de Godot en CI; **pendiente de comprobar**; el escritor de workflows necesita permiso de escritura a `.github/workflows` | Las suites ya corren headless |
| Otras IA especializadas (imagen, audio) | Arte y sonido | Rapidez | Licencias y procedencia inciertas; privacidad | Siempre pasan por la política de abajo |

## 3. Política de revisión de recursos externos (obligatoria antes de entrar al repo)
Un recurso externo entra solo si cumple **todo**: (1) licencia compatible con uso comercial, anotada; (2) escala y orientación correctas (1 unidad = definida en `Escala`); (3) geometría limpia y dentro del presupuesto de triángulos de `CALIDAD_VISUAL_Y_RENDIMIENTO.md`; (4) materiales/texturas sin formatos prohibidos en PowerVR (float, `GradientTexture2D`) y tamaño razonable; (5) animaciones revisadas; (6) importa sin errores en Godot 4.7.2; (7) **medido en el Moto g54** cuando afecte al rendimiento; (8) aprobado por el PO.

## 4. Registro de procedencia (una fila por recurso externo)
| Recurso | Herramienta/fuente | Fecha | Formato | Licencia | Modificaciones | Ubicación | Aprobado por |
|---|---|---|---|---|---|---|---|
| (ninguno todavía) | | | | | | | |
Los 7 `.ogg` y demás recursos existentes están inventariados en `INVENTARIO_RECURSOS.md`; su procedencia exacta es **pendiente de comprobar** (el inventario no registra herramienta ni licencia de cada uno).
