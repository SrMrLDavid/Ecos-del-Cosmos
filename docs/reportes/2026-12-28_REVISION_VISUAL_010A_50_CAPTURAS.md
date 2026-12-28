# Revisión visual de 010A — 50 capturas Compatibility

**Fecha:** 28-dic-2026  
**Main:** `e99e2a8366820a7e199c9eaab3caed321202b899`  
**CI:** [run 52201246527](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/52201246527) — SUCCESS  
**Artefacto visual:** `18012293020` (50 PNG)  
**Renderer:** Godot 4.7.2 Compatibility, Linux/Xvfb/Mesa, 1280×720.

## Inventario

| Familia | Cantidad | Resultado |
|---|---:|---|
| Apertura/cinemática | 16 | Capturas temporales del recorrido y el impacto |
| Diagnóstico de apertura | 16 | Copias pixel a pixel de las 16 capturas principales; se conservan como evidencia auxiliar |
| Menú, opciones, protocélula, Admin y pausa | 8 | Todas renderizadas |
| Carga y dioramas | 6 | Pantalla de carga y cuatro fondos/dioramas |
| Microcinemática de primera división | 4 | Secuencia de división y estado tras omitir |
| **Total** | **50** | **Todas 1280×720** |

El paquete visual ocupa aproximadamente 7,7 MB. La prueba confirma renderizado en CI, no rendimiento en el PC antiguo ni en un móvil real.

## Hallazgos por pantalla

### Apertura y colisión

- La secuencia capturada muestra el cuerpo impactor acercándose y haciendo contacto con el planeta objetivo en esta semilla.
- Alrededor de 24–26 s aparece eyección/fragmentación breve.
- El cuerpo principal permanece casi intacto y la escena no muestra todavía una destrucción planetaria de gran escala, disco de escombros ni reacreción convincente.
- Esto permite decir que la captura actual sí muestra contacto; **no** permite declarar que todos los seeds estén libres de casi-aciertos ni que la colisión multicuerpo esté implementada.
- Deben añadirse pruebas deterministas para `impacto` (contacto obligatorio) y `sobrevuelo` (casi-acierto intencional), y luego implementar la destrucción/reacreción definida en `DISEÑO_COLISION_MULTICUERPO_REACRECION_ORIGIN002.md`.

### Menú, opciones y pausa

- Las pantallas se muestran completas a 1280×720; en esta revisión no se observa el solapamiento del botón Salir con el pie de pantalla.
- El menú utiliza un planeta y un fondo espacial sencillo. Aún no implementa la navegación dinámica de universo → galaxia → sistema → planeta que desea el PO.
- Los paneles y botones siguen teniendo aspecto plano/prototipo. La dirección artesanal de plastilina, cartón, papel, madera y stop-motion no está terminada.
- Opciones y pausa se renderizan y conservan sus controles.

### Protocélula y primera división

- La escena y la secuencia de división se renderizan.
- Las células se perciben demasiado lisas y azules; la membrana, el contenido interno y la separación de las hijas necesitan una animación más orgánica y legible.
- Esta captura es evidencia de la secuencia prototipo, no de autonomía persistente de las hijas ni de un editor de organismos terminado.

### Carga y dioramas

- Los fondos/dioramas cambian entre las capturas.
- El overlay de carga y el mensaje para continuar siguen visibles, coherentes con la escena de carga capturada.
- Hace falta revisar posteriormente el ritmo de transición y la legibilidad en móvil.

### Consola de administración

- La captura la habilita explícitamente con `ECOS_ADMIN_TOOLS=1`.
- En builds de distribución la consola no crea su UI ni procesa entradas; la prueba de autoload y el modo de pruebas siguen en CI.

## Qué demuestra y qué no demuestra esta revisión

**Demuestra:** importación, pruebas automatizadas, arranque, captura de las pantallas indicadas en Compatibility, tamaño de imagen consistente y empaquetado/verificación del proyecto fuente.

**No demuestra:** rendimiento/RAM en el equipo del PO, compatibilidad real con Radeon HD 4300/4500, ejecución en Android, calidad auditiva percibida, ni aceptación de 010A. Tampoco declara completado el estilo stop-motion, el menú dinámico de universo o la destrucción planetaria multicuerpo.

## Próximas mejoras

1. Asegurar contacto determinista en eventos `impacto` para varios seeds.
2. Implementar la destrucción/reacreción multicuerpo según el documento ORIGIN 002.
3. Sustituir paneles planos y células lisas por materiales y animación artesanal/or gánica sin aumentar innecesariamente el coste de render.
4. Dar mayor lectura a la división: deformación de membrana, transferencia interna y separación física de hijas.
5. Probar el paquete en el PC del PO y medir RAM/fluidez; no inferir compatibilidad de gama baja desde CI.

**Estado:** revisión interna aprobada por CI; revisión humana y aceptación del PO pendientes.
