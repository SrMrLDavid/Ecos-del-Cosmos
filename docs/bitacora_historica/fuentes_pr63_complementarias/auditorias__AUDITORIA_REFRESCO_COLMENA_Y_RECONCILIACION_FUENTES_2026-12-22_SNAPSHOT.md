<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_REFRESCO_COLMENA_Y_RECONCILIACION_FUENTES_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 2bcd9564245ac10128b8e9268be49db08b8d1532. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de refresco de Colmena y reconciliación de fuentes — 22-dic-2026

**Proyecto:** Ecos del Cosmos  
**Rama de trabajo:** `docs/documento-colmena-auditoria-20261220`  
**PR documental:** [#63](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/63)  
**Base de main:** `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`  
**HEAD de Colmena al iniciar esta revisión:** `b75f56f3f6b9882c200459adf3df8f6335dff6f6`  
**Alcance:** refresco de metadatos vivos, contraste de documentación entre main y ramas históricas, y detección de estados internos desactualizados.  
**Método:** lectura de árboles y archivos concretos mediante GitHub; inspección de PR/CI y consulta del tablero Trello. No se ejecutó Godot ni se modificó código del juego.

## 1. Veredicto

La Colmena es una base de navegación útil y amplia, pero todavía no es una memoria documental cerrada. La revisión detecta discrepancias de frescura dentro del propio documento, fuentes importantes ausentes del mapa central y una divergencia documental real sobre la numeración de ORIGIN 001 y el editor de criatura.

Esta actualización corrige la fotografía documental y deja identificadas las fuentes que aún deben reconciliarse. No certifica la lectura semántica de todos los archivos, la auditoría completa de las 62 PR ni la validación física/auditiva.

## 2. Fotografía verificable de los repositorios y PR

### 2.1 Repositorios accesibles

La cuenta conectada devuelve tres repositorios:
- `SrMrLDavid/Ecos-del-Cosmos`: público, principal destino del videojuego.
- `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`: privado, biblioteca de referencia; no autoriza copiar o redistribuir activos de Spore.
- `SrMrLDavid/CISPPH`: público, proyecto académico independiente; mantener separado.

### 2.2 Main y Colmena

- `main` permanece en SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241` (commit del 20-dic-2026). La PR #63 usa ese SHA como base.
- La rama documental `docs/documento-colmena-auditoria-20261220` tiene HEAD `b75f56f3f6b9882c200459adf3df8f6335dff6f6`.
- PR #63: abierta, en borrador, base `main`, 235 commits, 66 archivos modificados, +9.526/-0; GitHub la marca mergeable, pero el HEAD consultado no tiene check-runs publicados. Mergeable no equivale a CI, revisión o aceptación del PO.
- Los 66 archivos se distribuyen en `docs/COLMENA.md`, 64 informes en `docs/auditorias/` y la ficha I-029 en `docs/ideas/`.
- `docs/COLMENA.md`: 1.722 líneas, 172.827 caracteres, 14 secciones principales y 107 subsecciones de auditoría (14.1–14.107).
- Se contaron 72 enlaces Markdown locales (65 destinos únicos). La comprobación estática contra los árboles de documentación conocidos no encontró destinos locales ausentes. Esto no comprueba que las URLs externas sigan disponibles ni que cada enlace conduzca a la versión semánticamente correcta.

### 2.3 Ramas y PR

El inventario estructural sigue siendo 97 ramas y 62 PR: 61 abiertas y una fusionada/cerrada (#47). #47 se fusionó a una rama de trabajo no-main, no a `main`. La numeración máxima es #63; existe un hueco en #2, por lo que no debe confundirse número máximo con cantidad de PR.

La revisión semántica de las PR sigue siendo selectiva. El inventario de 97 ramas/62 PR no significa que cada diff, comentario, revisión, artefacto y check haya sido examinado con igual profundidad.

## 3. Discrepancias de frescura dentro de la Colmena

### 3.1 Sección 9: Trello

La cifra de 51 tarjetas abiertas (corte 20-dic) es una fotografía histórica. La actualización posterior §14.53 y la consulta actual del tablero confirman 66 tarjetas en total: 56 activas y 10 archivadas. Distribución activa: Bandeja 1, Por investigar 42, Por decidir 8, En progreso 2 y En revisión 3; Planificado 0 y Terminado 0. Las 10 archivadas son plantillas genéricas, no entregas del proyecto.

### 3.2 Sección 11: inventario de PR/ramas

Las referencias a 61 PR/96 ramas están superadas. La cifra vigente del inventario es 62 PR/97 ramas. La tarea AUD-017 permanece abierta para revisión semántica de diffs, comentarios, revisiones, CI, artefactos y dependencias; no debe cerrarse por actualizar los conteos.

### 3.3 Sección 14.56: fotografía anterior de PR #63

El registro de 117 commits/21 archivos y HEAD `46abdfd...` es un corte histórico. Está superado por el estado vivo de PR #63 descrito en §2.2: 235 commits, 66 archivos y HEAD `b75f56f3f6b9882c200459adf3df8f6335dff6f6`. No borrar el corte histórico; marcarlo como supersedido para evitar que se use como estado actual.

### 3.4 Descripción de PR #63

El cuerpo actual de la PR todavía declara que contiene ideas I-001–I-028, aunque el árbol incluye la ficha I-029 y la Colmena ya documenta la procedencia I-001–I-029. La descripción debe actualizarse para no omitir I-029 y para aclarar que no existe un libro canónico consolidado que sustituya las fuentes históricas.

### 3.5 Estados científicos de §§14.95, 14.96 y 14.98

Los estados al final de esos apartados conservan pendientes que fueron cubiertos por apartados posteriores:
- §14.95 dice que CC-04–CC-18, CC-20–CC-29, CC-32–CC-35 y CC-45–CC-55 siguen pendientes; después §§14.96–14.100 documentan revisiones dirigidas y la matriz.
- §14.96 dice que CC-20–CC-29, CC-33–CC-35 y CC-45–CC-55 faltan; después §§14.98–14.100 documentan esos bloques.
- §14.98 dice que CC-45–CC-55 faltan; §14.99 registra esa revisión.
- §14.100/14.101 conservan límites reales: fuentes especializadas/cifras por fila, S46 para GOE, precisión de subclaims y aprobación del PO. La revisión temática dirigida no equivale a validación científica final.

Los estados anteriores deben leerse como fotografías al crear cada informe, no como pendientes vivos. La matriz §14.100 y el refuerzo §14.101 son las referencias posteriores.

## 4. Fuentes documentales importantes fuera de main

### 4.1 Diferencias de árbol

El árbol `main/docs` tiene 20 archivos y la carpeta `capturas`. La rama histórica de PR #1 (`docs/memoria-y-coordinacion`) tiene 33 archivos documentales más `capturas`; 13 archivos documentales de esa rama no aparecen en main:

- `00_INICIO.md`
- `CONTENIDO_CIENTIFICO.md`
- `CONTEXTO_MAESTRO.md`
- `COORDINACION.md`
- `DECISIONES.md`
- `DISENO_EDITOR_CRIATURA.md`
- `ESTADO.md`
- `GUIA_CHATGPT.md`
- `HISTORIA.md`
- `IDEAS.md`
- `INVENTARIO_ARCHIVOS_ANTIGUOS.md`
- `RECURSOS_EXTERNOS.md`
- `TAREAS.md`

No son todos archivos “faltantes” que deban copiarse a main: algunos son snapshots históricos, otros decisiones, especificaciones o procedimientos. La brecha es que la Colmena debe ofrecer una ruta directa a cada fuente, indicar su autoridad y marcar su frescura.

### 4.2 Fuentes y variantes de ideas

- PR #1 contiene `docs/IDEAS.md` con I-001–I-020.
- PR #14 contiene `docs/IDEAS.md` con I-001–I-024, además de `docs/propuestas/005F-sistema-procedural-y-presupuesto-de-rendimiento.md` y `docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md`.
- PR #33 contiene I-001–I-020 + I-025–I-028 (no incluye las filas I-021–I-024), `docs/DECISIONES_DEL_PO.md`, nueve propuestas y cuatro informes.
- PR #63 añade I-029 en un archivo independiente.

Las diferencias de cobertura no permiten concluir que una idea haya sido retirada. La comparación semántica completa de I-001–I-029 continúa pendiente en AUD-050; no crear un libro que reemplace las fuentes originales.

### 4.3 Documentos de PR #33 que deben quedar enlazados

**Decisiones del PO:** `docs/DECISIONES_DEL_PO.md` (15–17 dic): editor guiado por historia/herencia, reglas de muerte aún parcialmente pendientes, hábitats, nutrición, licencias, audio y secuencia documental antes de E010 v2. Es una fuente primaria de decisiones, no una propuesta genérica.

**Propuestas (no aprobadas automáticamente):**
- `2026-12-16_E008_guion_v1_para_revision_del_PO.md`
- `2026-12-16_microbio_sensorial_y_hija_con_energia_propuesta.md`
- `2026-12-16_reglas_muerte_linaje_y_herencia_propuesta.md`
- `2026-12-17_E008_guion_v2_propuesta.md`
- `2026-12-17_R0-R6_v2_muerte-descendencia-linaje.md`
- `2026-12-17_arquitectura-clean-room_editor-anatomia-animacion-efectos.md`
- `2026-12-17_direccion-artistica-cosmic-handcrafted.md`
- `2026-12-17_direccion-sonora-original.md`
- `2026-12-17_protocolo-uso-referencias-Spore-y-reconstruccion-original.md`

**Informes:**
- `2026-12-16_auditoria-herencia-eon-y-revision-de-propuestas.md`
- `2026-12-16_comparacion-profunda-eon-origen-experiencia.md`
- `2026-12-17_inventario-y-riesgos_archivos-Spore-P1-P2.md`
- `2026-12-17_revision_chatgpt_microbio-protocelula-habitats-y-herencia.md`

PR #33 no reemplaza PR #1 ni #14. Los estados de estas propuestas deben reconciliarse con decisiones posteriores y no elevarse a implementación.

## 5. Discrepancia ORIGIN 001: editor de criatura y numeración

La comparación directa de `docs/ORIGIN_001.md` y `docs/REGISTRO_DE_VERSIONES.md` muestra:
- En `main`, ORIGIN 001 tiene 13 entradas: 012 Integración y pruebas; 013 Validación y cierre. No incluye la entrada de editor.
- En `docs/memoria-y-coordinacion` y la rama heredada por PR #33, los documentos incluyen 14 entradas: 012 Editor de criatura; 013 Integración y pruebas; 014 Validación y cierre.
- `DECISIONES.md` D-23 registra que el PO aprobó el concepto del editor y la opción A (entrada 012 y renumeración) el 13-dic.
- `DECISIONES_DEL_PO.md` del 16-dic refina el editor como libertad guiada por historia/herencia: variaciones automáticas y elección orientada por el jugador; desbloqueo tras la primera división; partes condicionadas por linaje/hábitat. No significa que cada detalle de la interfaz esté implementado o aprobado.

Por tanto, C-016 no debe describir la ubicación como una decisión de diseño todavía no resuelta. La decisión histórica del PO está registrada; lo que sigue pendiente es sincronizar los documentos vigentes y decidir cuándo se actualiza el contrato de main mediante una PR aprobada. No cambiar main ni fusionar PR #1 por inferencia.

## 6. Estado de Trello y sincronización

El tablero contiene 66 tarjetas, con 56 activas y 10 archivadas. AUD-001 sigue En progreso; AUD-002, AUD-003, AUD-017 y AUD-050 siguen en investigación; DOC-COLMENA-001 y AUD-055/AUD-058 están en revisión; OPS-001 está en progreso con checklist 5/8.

Las descripciones de AUD-001 y DOC-COLMENA-001 aún resumen la Colmena hasta §§14.80/14.87, respectivamente, y no reflejan las secciones 14.88–14.107. Esta es una brecha de sincronización Trello↔GitHub; no se movieron tarjetas ni se alteraron sus descripciones en esta auditoría.

## 7. Estado de 010A: paquete anterior y HEAD actual de PR #62

PR #62 continúa abierta/en borrador, base #61, HEAD `3833f25f2619e2467560fdba80bf8ec293d66744`. El check publicado para ese SHA (run #50663620548) falla en `TorusMesh.radial_segments` y en la aserción de registro de cuerpos orbitales.

El cuerpo de PR #62 también describe un paquete anterior exitoso sobre SHA `b42f17f1a99c7ad09fe4d69debfd1bc54e649a43`. La comparación GitHub confirma que el HEAD actual está 13 commits por delante de ese SHA e incluye cambios posteriores de código (cinemática, escena celular, microbios y pruebas). Por ello, el ZIP y la CI exitosa del SHA anterior no certifican el HEAD actual. La matriz `MATRIZ_PREPARACION_ACEPTACION_010A_2026-12-21.md` ya registra correctamente el fallo actual y las puertas restantes.

**Veredicto:** 010A no está aceptada; 010B sigue bloqueada hasta que el PO pruebe y acepte un SHA exacto tras superar las puertas acordadas.

## 8. Riesgos del main que no deben perderse

Las auditorías §§14.102–14.107 registran, entre otros:
- M-01–M-04 aún no implementan energía/metabolismo, endosimbiosis, locomoción biomecánica ni evolución heredable completa.
- `prueba_celula.gd` puede sobrescribir y borrar `user://partida.json` y `.bak`; no ejecutar con un perfil real antes de aislarla.
- El guardado desde pausa puede usar un snapshot desactualizado; Continuar tiene un fallback peligroso en main.
- El selector de mundos exige N₂/O₂, busca solo en galaxia 0 y no gestiona virginidad/reserva global.
- Solo Protocélula figura jugable; las cinco etapas siguientes son planificadas. El prototipo 3D de superficie es aislado y no está conectado al flujo.
- Las pruebas headless/CI no sustituyen PC Radeon, Moto G54, mando/táctil ni escucha humana de los siete OGG.

Estos hallazgos son auditorías estáticas, no correcciones aplicadas. No ejecutar la prueba destructiva ni dar por corregidos los defectos por existir un informe.

## 9. Límites y siguientes tareas

1. Añadir al mapa central enlaces directos a los 13 documentos exclusivos de PR #1, a `DECISIONES_DEL_PO.md`, y a las propuestas/informes de PR #14/#33.
2. Completar la comparación línea por línea de I-001–I-029 y registrar variantes, autoría, decisión PO y estado.
3. Reconciliar los documentos de ORIGIN 001 (13 vs 14 entradas) con la decisión D-23 y la decisión refinada del 16-dic, sin modificar main ni fusionar PR automáticamente.
4. Refrescar las descripciones de Trello AUD-001 y DOC-COLMENA-001 cuando se autorice la sincronización del tablero.
5. Completar la revisión semántica restante de PR/ramas y adjuntos/comentarios; no basta con el inventario de nombres.
6. Continuar el estudio Spore por familias con límites de derechos; el inventario estructural no es inspección funcional ni autorización de reutilización.
7. Completar fuentes por fila de CC-01–CC-55, revisar cifras/subclaims y obtener aprobación científica del PO.
8. Coordinar validación física/auditiva y resolver los bloqueadores de 010A en la rama autorizada.

**Estado al 22-dic-2026:** auditoría de refresco realizada y discrepancias identificadas; Colmena 1.0 NO COMPLETA. Este informe no autoriza cambios en `main`, integración de PR, implementación de código ni inicio de 010B. Las modificaciones documentales posteriores se limitan a la rama PR #63.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.108. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.


## 10. Erratum de procedencia PR #29–#33 (22-dic-2026)

La frase anterior «PR #33 conserva DECISIONES_DEL_PO.md, nueve propuestas y cuatro informes» describía el árbol acumulado de la rama head de PR #33, no el diff exclusivo de esa PR. La cadena correcta es PR #29 → #30 → #32 → #33:
- #29 añade un informe de auditoría de herencia EON.
- #30 añade DECISIONES_DEL_PO.md, tres propuestas y un informe.
- #32 actualiza DECISIONES_DEL_PO.md y añade cuatro propuestas y un informe.
- #33 añade dos propuestas, un informe y modifica COORDINACION.md, IDEAS.md, RECURSOS_EXTERNOS.md y TAREAS.md.

El árbol de la rama de PR #33 acumula nueve propuestas y cuatro informes, pero el diff exclusivo de #33 son siete archivos. PR #32 cambia ocho archivos; PR #30 cambia siete; PR #29 cambia dos. Del mismo modo, PR #14 tiene un árbol que hereda PR #1, pero su diff exclusivo son tres archivos (IDEAS.md, propuesta 005F y bitácora). Consultar [AUDITORIA_LINAJE_DOCUMENTAL_PR29_PR30_PR32_PR33_2026-12-22.md](AUDITORIA_LINAJE_DOCUMENTAL_PR29_PR30_PR32_PR33_2026-12-22.md) para el inventario exacto. No atribuir a PR #33 archivos que hereda de su base.
