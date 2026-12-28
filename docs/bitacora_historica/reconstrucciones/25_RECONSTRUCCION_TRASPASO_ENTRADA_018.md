# Reconstrucción histórica 25 — Anexo 13 — Traspaso Entrada 018

**Tipo:** reconstrucción derivada con transcripción literal del bloque fuente. La sección analítica está separada de la fuente y no modifica su contenido.
**Fuente contenedora:** `archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt`.
**Blob SHA del contenedor:** `2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b`.
**Rango:** líneas 3579–3648 (rango de extracción del Registro Maestro v1.6).
**Archivo independiente declarado en el Registro:** se conserva dentro de la transcripción; su existencia independiente no se presume.

## Alcance

Corte del 14-10-2026: estado de Entradas 006–018, prueba reportada, prioridades visuales, arquitectura, portado HTML y bucle jugable.

## Transcripción literal del bloque fuente

> La transcripción se mantiene tal como aparece en el contenedor. Se preservan nombres, fechas, controles, cifras, estados y advertencias históricas.

```text
ANEXO 13. INFORME DE TRASPASO — ENTRADA 018, 14-10-2026
Archivo fuente: INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_018_14-10-2026.txt
SHA-256 de la fuente local al consolidar: a51073b5830f7149388b56d6ec2dee371440d1e94bf55691ad5caa448412b46a
---------------------------------------------------------------------

ECOS DEL COSMOS — INFORME DE TRASPASO Y PENDIENTES
Corte: 14/10/2026 · Motor Godot 4.7.2 · Windows · Compatibility
Equipo objetivo aproximado: AMD Radeon HD 4300/4500; optimizar y medir, no asumir rendimiento.

1. ESTADO REAL

- Base 2D persistente (Entradas 001–005): el creador informó que funciona correctamente. No sobrescribirla.
- Entrada 006: prototipo planetario 3D; movimiento e interacción básicos confirmados.
- Entrada 007: excavación voxel; parser corregido y extracción probada.
- Entrada 008: persistencia de excavación, inventario y depósitos probada.
- Entrada 009: estimación de estabilidad y soportes probada en alcance experimental.
- Entrada 010: construcción modular preparada. El ZIP independiente no tiene un registro de prueba exhaustiva de su propia versión; parte de la funcionalidad se ha llevado a versiones posteriores.
- Entradas 011–015/016: vista fantasma de construcción, audio procedural, Ecos 3D, investigación/recetas/cuaderno, supervivencia, recolección, refugios y derrumbes. El creador informó que las funciones nuevas que probó en Entrada 016 funcionaban bien; esto no cubre todos los casos límite.
- Entrada 017: restringe el movimiento granular a materiales `suelto: true`, limita el flujo, reduce mensajes de estabilidad repetidos y aclara el examen de cavidades.
- Entrada 018: comprobaciones básicas satisfactorias según el creador: túnel corto cohesivo, tramo largo con riesgo/derrumbe, flujo de arena/grava, balizas geológicas etiquetadas y retirada de baliza al agotar la veta. El crujido previo al derrumbe no quedó confirmado auditivamente.

2. ENTRADA 018: SONIDO DEL DERRUMBE

El creador cree que el pico de lag/carga pudo impedir escuchar el crujido, pero aún no se midió. No declarar que esa sea la causa. Repetir en zona de baja actividad con `F12`, registrar FPS antes/durante y comprobar si el aviso visual/log ocurre antes del colapso. Considerar un SFX corto pre-cargado separado del sintetizador procedural y aviso visual paralelo.

3. PRIORIDAD VISUAL

Problemas comunicados: capas profundas demasiado oscuras y brillantes a la vez, bloques difíciles de distinguir y ausencia de bordes claros. Próximo hito recomendado, solo en una región de prueba:
- tierra/roca: roughness alta, metallic 0, clearcoat desactivado y especular bajo;
- ajustar luz ambiente/principal antes de subir todos los colores;
- diferenciar cada estrato por color + patrón/ruido, no solo color;
- bordes de bajo coste, preferiblemente color por cara/normal o contorno ligero de bordes expuestos;
- atlas pequeño pixel-art coherente, después un Eco y unas piezas low-poly;
- medir FPS y validar en la tarjeta AMD de referencia.

No se han creado todavía esas nuevas texturas/modelos; son el próximo trabajo artístico planeado.

4. ARQUITECTURA

No poner todo en un script. La escena anfitriona puede coordinar; los sistemas deben dividirse por responsabilidad: mundo/datos, jugador, minería/derrumbes, construcción, Ecos/resonancia, audio, supervivencia, progresión, guardado e interfaz. La Entrada 016 ya tiene nueve módulos registrados, pero el script anfitrión de minería sigue grande y conviene reducirlo gradualmente. La lista de clases de nodos compartida por el creador es un árbol de tipos del motor, no un árbol de escena para crear a mano. No se necesita añadir manualmente cientos de nodos; las futuras entregas deberían contener escenas y nodos listos para probar.

Mantener escenas separadas para espacio 2D, superficie 2D y prueba 3D/minería hasta que se demuestre un bucle integrado. La geometría de terreno debe separarse de los datos geológicos. Mantener guardados separados hasta tener migración probada.

5. INTEGRACIÓN DEL PROTOTIPO HTML

El HTML/Canvas es referencia funcional, no importación directa. Crear una tabla de auditoría función HTML → equivalente Godot → dependencia → prioridad → test. Portar por etapas: (A) datos comunes/planeta/inventario/recursos/guardado; (B) explorar → recoger → escanear → descubrir → registrar → guardar; (C) resonancia/vínculo Eco; (D) fabricar herramienta y refugio; (E) supervivencia/Estática; (F) más especies/biomas cuando haya estabilidad. Evolución compleja, civilizaciones, cataclismos y multijugador se mantienen para etapas futuras. No integrar todo de golpe ni arriesgar la base 2D.

6. C.I.S.P.P.H. Y LA UNIVERSIDAD

El contexto académico describe C.I.S.P.P.H. como un proyecto centrado en el control de entrada y salida de vehículos en parqueaderos de propiedad horizontal. Fecha objetivo registrada: 21/11/2026. No suponer que el videojuego puede sustituir el alcance académico sin la aprobación expresa del profesor. Mantener requisitos, BPMN, UML, backlog, UI/UX, pruebas y documentación de C.I.S.P.P.H. dentro de su alcance realista. Una estación de acceso vehicular podría ser una mecánica/demo integrada en Ecos solo si el docente acepta explícitamente esa relación; distinguir claramente el sistema académico de la parte ficticia del juego.

7. SIGUIENTE BUCLE JUGABLE

Meta inmediata: una región de Oryos y un objetivo que se pueda completar. El jugador aparece, aprende controles mínimos, recoge materiales, localiza veta con F, excava sin confundir materiales, examina y vincula un Eco con el canto, fabrica una herramienta/objeto, construye un refugio y guarda/carga el progreso. Añadir tutorial breve, HUD claro y condición de objetivo terminado. No avanzar a prealfa hasta integrar y probar este recorrido.

8. ARCHIVOS QUE EL CREADOR TIENE DISPONIBLES

- `Ecos_del_Cosmos_Entrada_016.zip`
- `Ecos_del_Cosmos_Entrada_017_Estabilizacion_Excavacion.zip`
- `Ecos_del_Cosmos_Entrada_018_Estabilidad_Roca_Balizas.zip` (la versión más reciente reportada como positiva en las cuatro comprobaciones)
- `Ecos_del_Cosmos_concepto_completo29(1).txt` (concepto original cargado por el creador)
- `Ecos_del_Cosmos_Documento_Maestro_Entrada018_Actualizado_14-10-2026.txt` (bitácora consolidada con historial conservado)
- `Ecos_del_Cosmos_Arquitectura_Modular_Ruta_Jugable_y_CISPPH_14-10-2026.txt` (plan de arquitectura e integración)

9. NOTAS DE VERACIDAD

La prueba reportada corresponde a la descripción del creador. No se ejecutó Godot desde este entorno para verificar el resultado. Los objetivos futuros —texturas nuevas, modelo suave, IA social avanzada, portado total del HTML y bucle jugable completo— no están implementados todavía.


---------------------------------------------------------------------
```

## Lectura y reconciliación

Este anexo es un corte posterior del 14-10-2026. Distingue lo que el creador había reportado probado en 006–009 y en el lote 016–018 de aquello que seguía incompleto. En particular, Entrada 010 no tenía una prueba exhaustiva independiente registrada; 017 limitó el flujo a materiales sueltos; 018 reportó cuatro comprobaciones satisfactorias, pero el crujido previo al derrumbe no quedó confirmado auditivamente.

Las prioridades visuales son concretas: reducir brillo especular impropio, mejorar contraste entre estratos, distinguir por patrón además de color, usar bordes de bajo coste y medir en el hardware AMD objetivo. No afirma que esas texturas/modelos ya existan.

La arquitectura recomienda módulos por responsabilidad, escenas separadas hasta probar integración, separación de geometría y datos geológicos, guardados aislados y portado gradual de funciones HTML. La meta inmediata es un bucle jugable en Oryos que reúna exploración, recolección, escaneo, excavación, vínculo con Eco, fabricación/refugio y persistencia.

### Cautelas
- Los resultados de prueba proceden del reporte del creador, no de ejecución independiente desde este entorno.
- El crujido no debe atribuirse a lag sin medirlo.
- El HTML es referencia funcional, no una importación directa.
- C.I.S.P.P.H. sigue siendo un proyecto académico separado; no se debe integrar al videojuego sin aprobación expresa del docente.
- No declarar prealfa hasta completar y probar el recorrido integrado.

## Procedencia y límites

El texto anterior se extrajo del rango indicado del Registro Maestro v1.6. Los hashes que aparecen en el propio anexo son metadatos declarados por aquel documento; no certifican por sí solos que los archivos independientes originales hayan sido recuperados ni se han recalculado aquí. Las afirmaciones de prueba reflejan el reporte histórico del creador y no una ejecución independiente del motor. Las propuestas se conservan como propuestas y no se elevan automáticamente a decisiones vigentes.
