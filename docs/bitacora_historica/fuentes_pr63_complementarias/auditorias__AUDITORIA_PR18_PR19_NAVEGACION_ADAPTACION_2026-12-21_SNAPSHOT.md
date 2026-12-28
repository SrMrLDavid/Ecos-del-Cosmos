<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_PR18_PR19_NAVEGACION_ADAPTACION_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 643e73ef64f7b552cf0c4c06cd65520e5a3a5ca4. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de PR #18 y #19 — navegación, menús y adaptación a pantalla

**Fecha:** 2026-12-21  
**Alcance:** metadatos, archivos cambiados y parches de navegación/persistencia/UI, con lectura de los scripts centrales y pruebas.  
**Método:** inspección estática de GitHub; no se ejecutó Godot ni se probó hardware físico en esta revisión.

## 1. Linaje confirmado

- **PR #18 — ORIGIN001-E006: Navegación y menús:** abierto, borrador, no fusionado; base `claude/origin001-e005` (head de PR #5), SHA base `7e622753fee6758f4ea29c63863e953b696908c0`; head `claude/origin001-e006`, SHA `d8b2d7fcd75ec19b4496875cb6e676b4f7f72242`; 2 commits, 21 archivos.
- **PR #19 — ORIGIN001-006A: Adaptación a la pantalla:** abierto, borrador, no fusionado; base `claude/origin001-e006`, exactamente el head de #18, SHA `d8b2d7fcd75ec19b4496875cb6e676b4f7f72242`; head `claude/origin001-e006a`, SHA `3dedd146094df40c3a5a08839ae4447b296f7c62`; 1 commit, 10 archivos.
- **PR #20** usa como base el head de #19; **PR #31** usa como base el head de #20. La secuencia #18 → #19 → #20 → #31 es un linaje de trabajo apilado, no una cadena integrada en main.

No se encontraron comentarios adicionales en #18 ni #19 durante la consulta actual. Las descripciones de ambos PR registran pruebas de Claude en PC sin pantalla/software y sus límites.

## 2. PR #18 — navegación y persistencia expuesta en la interfaz

### Alcance implementado
- Nueva clase pura `Pantallas`: pila de navegación, profundidad máxima, volver a pantalla existente, textos/estados de ranuras y doble pulsación atrás.
- Capa `Entrada.al_atras` para que menú/pausa/laboratorio atiendan Esc, B del mando y botón atrás Android mediante una única ruta.
- Menú con Continuar, Nueva partida, Partidas, exportar/importar, Laboratorios, Opciones, Créditos y Salir.
- Selector de tres ranuras con estado, etapa, tiempo, semilla, fecha y acciones condicionadas.
- Modal con velo que bloquea la interfaz inferior y confirma acciones destructivas.
- Importación/exportación de códigos ECOS1 y comprobación de longitud Base64 para rechazar códigos cortados antes de que el motor procese datos inválidos.
- Aplicación de tamaño táctil mínimo a menú y pausa; el HUD de juego y laboratorios quedan fuera del ajuste.

### Persistencia
La lectura de `Partida` y `Partidas` confirma que el sistema usa tres ranuras, archivos principal/copia/temporal, checksum SHA-256 para detectar corrupción accidental, escritura temporal verificada antes de rotar, conservación de archivos ilegibles como `.danada`, respaldo `.bak`, migración de guardado legado, y bloqueo de ranuras de formato futuro. Importar una ranura ocupada requiere que quien llama confirme y pase `reemplazar = true`.

### Riesgo histórico relevante: Continuar ante fallo
En el head de #18, `_continuar()` llama a `_nueva()` cuando `Partida.cargar()` devuelve false. Eso transforma un fallo de lectura en una nueva partida, y puede llevar a una operación de reemplazo de ranura. La revisión posterior en la línea reconciliada de 010A.3 (#55) cambió este comportamiento para no iniciar una partida nueva automáticamente y orientar al jugador a revisar las ranuras. Por tanto:
- no copiar el comportamiento antiguo de #18 como referencia vigente;
- conservar la corrección de Continuar seguro documentada en #55;
- revisar el caso de carga fallida y ranuras dañadas/futuras como contrato de persistencia.

### Pruebas y límites declarados
La descripción de #18 declara aproximadamente 85 comprobaciones nuevas de navegación, suites previas sin fallos y capturas de menú en Xvfb. También declara que no se probaron teléfono real, botón atrás físico de Android, portapapeles real, tacto, mando, audio ni importación entre dispositivos. No se recuperó en esta revisión una ejecución CI vinculada al head de #18. Las pruebas declaradas no deben confundirse con validación física.

## 3. PR #19 — adaptación de UI a densidad y vista

### Problema de origen
La descripción documenta el defecto observado por el PO en teléfono: botones táctiles de 48 dp aumentaban a aproximadamente 80 unidades de vista en Moto G54 simulado, y el menú principal superaba la altura lógica de 720; también se salían otras pantallas y la pausa.

### Cambios de código
- `TemaHud.minimo_toque()` convierte 48 dp a unidades del viewport usando DPI y tamaño físico; incorpora variables de prueba para simular DPI y tamaño de pantalla.
- `TemaHud.centrar()` centra paneles que crecen desde el centro.
- `TemaHud.encajar()` calcula una escala uniforme entre 0.5 y 1.0 para que el panel quepa dentro del viewport.
- `TemaHud.encajar_siempre()` recalcula al cambiar contenido mínimo, visibilidad o tamaño de ventana.
- Se aplica al menú, confirmación, pausa, panel de evolución, panel final y paneles de cinemática.
- La prueba `prueba_pantalla.gd` ensaya cinco vistas: PC 1280×720, móvil simulado, 1280×540, 854×480 y 800×360; comprueba rectángulos de pantallas, confirmación y pausa.

### Límites técnicos
- El límite inferior de escala es 0.5. Si un panel necesitara reducirse más, el método no puede garantizar que quepa; la prueba cubre las cinco vistas definidas, no todas las relaciones de aspecto/tamaños posibles.
- El test simula DPI y tamaño de pantalla en un SubViewport. No demuestra interacción táctil real, zona segura de muescas/esquinas, mando, HUD de juego ni laboratorios.
- El PR declara expresamente esos elementos como no probados o fuera de alcance.
- No se registran comentarios del PO ni aceptación; el PR sigue en borrador.

## 4. Lectura conjunta y decisiones de conservación

1. **Conservar como base histórica** la pila de navegación, la semántica de ranuras, confirmaciones, entrada atrás y persistencia segura de #18, pero usar las correcciones posteriores de la línea actual cuando difieran.
2. **Conservar como base técnica** la adaptación de #19 para paneles y tamaños táctiles, con pruebas adicionales en proporciones no cubiertas y en dispositivos físicos.
3. **No dar por validado** el portapapeles, atrás Android, mando, tacto, importación entre dispositivos, muescas ni HUD/laboratorios a partir de pruebas headless.
4. **No restaurar** el fallback peligroso de Continuar de #18; la línea posterior #55 ya documenta la protección.
5. La cadena #18→#19→#20→#31 debe entenderse como código apilado. Los PR siguen abiertos/borrador y no se integran automáticamente.

**Estado:** revisión estática de #18/#19 completada en el alcance descrito. Sin ejecución propia, prueba física ni aceptación PO.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.75. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
