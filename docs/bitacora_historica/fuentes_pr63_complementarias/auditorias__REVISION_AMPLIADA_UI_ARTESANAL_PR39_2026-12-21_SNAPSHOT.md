<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/REVISION_AMPLIADA_UI_ARTESANAL_PR39_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f576f5905c1b50a9f64058af6aff67ea6c9ab750. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión ampliada de identidad artesanal y menú PR #39

**Fecha:** 2026-12-21  
**PR:** #39 — 010A.1 visual artesanal  
**Estado:** lectura estática de archivos completos seleccionados; no ejecución ni aceptación PO.

## 1. Tema artesanal

Se leyó `tema_artesanal.gd` completo:
- Genera cuatro texturas RGBA8 deterministas de 96×96 (papel, papel claro, cartón y madera), cacheadas en variables estáticas.
- Usa variación de ruido/fibras, veta horizontal para madera y bordes irregulares; crea StyleBoxTexture reutilizables.
- No carga imágenes externas ni hace generación por frame.
- El coste de creación ocurre al primer uso; las pruebas verifican tamaño, caché y algunas propiedades. No hay benchmark en hardware débil.

Se leyó `tema_hud.gd` completo en la parte disponible:
- Cambia paneles/botones al lenguaje papel/cartón/madera y añade foco de teclado/mando, hover/pressed animados, controles deslizantes, campos y respuestas visuales.
- Mantiene nombres/fábricas públicas, pero `estilo()` ahora ignora los parámetros anteriores de radio y borde y devuelve el panel de cartón. Esto puede alterar llamadas que esperaban personalizar esos valores; falta barrer los call sites para verificar que ningún uso depende de ellos.
- Los tweens de hover/foco se cancelan si se solapan, evitando competir por escala.

## 2. Menú y opciones

Lectura completa de `menu.gd`:
- Conserva escena 3D ambiental con niebla, luces, partículas, moléculas y célula decorativa; añade acabados mate cálidos, logo arcilla/terracota y flagelo decorativo corto.
- La construcción progresiva del fondo se omite por etapas persistidas si el dispositivo falla, preservando la apertura rápida del menú.
- La navegación existente incluye continuar, nueva partida, partidas/ranuras, opciones y salir de escritorio.
- No añade el observatorio multiescala I-029, biblioteca persistente, lanzador general de creadores ni ayuda completa.
- El menú evita reproducir automáticamente los efectos `pulso` y `ui_click`; esto evita tonos sintéticos genéricos, pero no equivale a una solución sonora final con respuesta orgánica.

## 3. Pruebas y workflow

Se leyeron `prueba_menu_1280.gd`, `prueba_tema_artesanal.gd` y `010a1-menu.yml`:
- Las pruebas verifican estructura, tamaños, opacidad, límites de columna/pie, foco, texturas, paleta y propiedades del organismo decorativo.
- El workflow descarga Godot 4.7.2 y valida SHA-256 del binario, importa, corre pruebas headless y genera capturas 1280×720 bajo Xvfb/OpenGL Compatibility.
- La propia prueba de menú dice expresamente que la regresión estructural no sustituye captura ni inspección visual del PO.
- La captura es evidencia Linux/Xvfb; no demuestra legibilidad a 720p en hardware objetivo, rendimiento del PC Radeon, uso real de mando ni comodidad táctil.

## 4. Riesgos y pendientes

1. Barrer todos los usos de `TemaHud.estilo(alfa, radio, borde, margen)` para confirmar que ignorar radio/borde no rompe expectativas.
2. Verificar foco y navegación completa con mando físico y teclado; las pruebas estáticas no sustituyen interacción real.
3. Revisar contraste/legibilidad de los materiales a diferentes escalas y resoluciones, especialmente móvil.
4. Medir primer uso de las texturas en hardware objetivo; la generación está cacheada pero no hay benchmark.
5. Resolver el diseño de observatorio vivo, navegación de biblioteca, creadores y ayuda como sistemas propios, no asumir que #39 los contiene.
6. Diseñar respuesta sonora orgánica y no repetitiva; la ausencia temporal de click/pulso no es una entrega final.

## 5. Veredicto

PR #39 ofrece una dirección material coherente y ligera para UI, con generación procedural pequeña y pruebas estructurales. Es una capa de identidad visual, no un sistema completo de menú/navegación ni aceptación multiplataforma. Mantenerla abierta hasta revisión PO y pruebas necesarias. No se modificó código ni `main`.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.70. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
