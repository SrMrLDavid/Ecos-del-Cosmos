# Colmena — índice vivo de Ecos del Cosmos

La Colmena ordena y enlaza la enredadera de documentación; no duplica el contenido de cada documento especializado.

## Reglas y coordinación
- [AGENTS.md](../AGENTS.md) — reglas comunes de ChatGPT, Claude y colaboradores.
- [CLAUDE.md](../CLAUDE.md) — entrada específica de Claude.
- [Protocolo operativo](PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md) — estados, permisos, trazabilidad y aceptación.
- [Plantilla de plan](PLANTILLA_PLAN_TRABAJO.md) — planes vivos y criterios verificables.

## Planes y decisiones vigentes
- [Plan main, impacto, Rust y localización](PLAN_MAIN_REORGANIZACION_RUST_LOCALIZACION_Y_CINEMATICA_2026-12-26.md).
- [Decisión provisional GDScript/Rust/localización](DECISION_TECNICA_LENGUAJES_Y_RUST_GODOT_2026-12-26.md).
- [Inventario externo de juego/](INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md).

## Proyecto y versiones
- Proyecto activo: `juego/project.godot`, escena inicial `res://escenas/aviso.tscn`, Godot 4.7.2 Compatibility.
- Main se está restaurando y ampliando sobre el juego de Ecos; los experimentos externos no se activan por defecto.
- Primera localización propia: español, inglés y chino simplificado; alcance inicial menú, opciones y rótulos de cinemática.
- Contacto de impacto: la trayectoria debe penetrar claramente la superficie; los sobrevuelos se mantienen separados y se etiquetan como encuentros sin contacto.

## Fases y puertas
- Entrada 010 / 010A: continúa en trabajo y revisión; no está aceptada todavía.
- 010B y Entrada 011: bloqueadas hasta que el PO pruebe y acepte 010A.
- CISPPH permanece separado.
- La presencia de documentación, CI o capturas no sustituye la aceptación expresa del PO.


## Estado de main — 27-dic-2026

- Main está autorizada para cambios directos de ChatGPT; Claude debe seguir solicitando permiso propio para escribir en main. No se fusionan PR ni se borran ramas por esta autorización.
- Último SHA de código del juego en este bloque: `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`; consultar el HEAD vivo de `main` para los commits documentales posteriores. Respaldo antes del lote de alineación de cámara: `respaldo/main-antes-alineacion-camara-impacto-20261227`.
- Incidencia del PO: dos impactos parecían roces por ocultación del impactor detrás del planeta. Corrección: trayectoria frontal, penetración del centro y prueba de hemisferio visible. CI run `52160152235` success; 16 capturas Compatibility inspeccionadas (artefacto `17996321299`).
- Proyecto activo: `juego/project.godot`; no integrar de forma masiva Thrive/OpenSpore/I, Voyager/Unity/voxel demos. Revisar [inventario externo](INVENTARIO_COMPONENTES_EXTERNOS_EN_JUEGO.md).
- El canal de entrega del proyecto es GitHub main; no adjuntar ZIPs de más de 200 MB salvo petición expresa.
- Rust sigue como candidato opcional por GDExtension tras perfilado, con fallback GDScript; localización parcial es/en/zh_CN; 010A no aceptada hasta prueba física/auditiva del PO.


### Actualización de contacto cinematográfico — 27-dic-2026

- Nueva auditoría: [alineación de cámara e impacto](auditorias/AUDITORIA_ALINEACION_CAMARA_IMPACTO_MAIN_2026-12-27.md).
- Hallazgo: la trayectoria se preparaba con la posición heredada de cámara de la fase orbital, antes de que la fase de impacto actualizara su encuadre. El desfase calculado respecto al encuadre de contacto era de ~26,9°.
- Corrección en `juego/scripts/vista/cinematica_inicio.gd`: calcular la dirección con la pose prevista de cámara en `T_PRIMER_CHOQUE`; mantener separado el evento de impacto y los sobrevuelos sin contacto.
- Regresión en `juego/pruebas/prueba_cinematica_fases.gd`: reproducir la pose anterior y comprobar la alineación del eje y del punto final de trayectoria.
- Código de juego: `62d0f6ec2c2cb2f578dc8b33cffdebe993a15c53`. Workflow `52165093817` SUCCESS sobre ese SHA; pruebas funcionales sin fallos y 16 capturas Compatibility a 1280×720/1995 fotogramas. Artefacto visual `17998590444`, inspeccionado en 23.0, 24.45, 24.5 y 26.0. Contacto visible para semilla 741; el efecto sigue siendo estilizado y no es destrucción física completa.
