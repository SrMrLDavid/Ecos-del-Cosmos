<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/MAPA_TRAZABILIDAD_DOCUMENTOS_DISENO_REQUISITOS_ORIGIN001_2026-12-23.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 93129399e0ed30c449f5e03d36ecc717b6f60a49. Copia preservada sin cambiar su estado de autoridad. -->

# Mapa de trazabilidad entre documentos de diseño, requisitos ORIGIN 001 y evidencia

**Fecha de corte:** 23-dic-2026.
**Base de código comparada:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241` (corte de las auditorías estáticas de 20–21 dic).
**Objetivo:** que cada documento de diseño se pueda seguir hasta su versión/entrada, requisito, evidencia técnica y estado real, sin convertir una propuesta en función implementada.

[Documento Colmena](../COLMENA.md) — §14.122.

## 1. Regla de lectura

Se usan estados separados:
- **Contrato/visión:** define qué debería hacer el juego.
- **Diseño detallado:** especifica reglas, contenido o experiencia.
- **Propuesta pendiente:** alternativa estudiada, no aprobada.
- **Implementado en main:** existe código en el SHA revisado.
- **Prueba:** existe evidencia de ejecución en el SHA y entorno concretos.
- **Validación del PO:** revisión de jugador, hardware o aceptación expresamente comunicada.

Un enlace entre documentos prueba navegación, no cumplimiento. Una PR abierta con una propuesta tampoco prueba que la función exista en `main`.

## 2. Matriz de trazabilidad de documentos

| Documento de referencia | Función documental | Entrada/versión relacionada | Evidencia / auditoría conectada | Estado y brecha |
|---|---|---|---|---|
| [`ORIGIN_001.md`](../ORIGIN_001.md) + [`REGISTRO_DE_VERSIONES.md`](../REGISTRO_DE_VERSIONES.md) | Contrato de alcance y ciclo de vida de ORIGIN 001 | ORIGIN 001, entradas 001–014 según D-23; `main` aún conserva 13 | [Reconciliación de autoridad](RECONCILIACION_AUTORIDAD_ORIGIN_ENTRADAS_DOCUMENTOS_MAIN_PR1_PR33_2026-12-23.md); [matriz de cumplimiento](MATRIZ_CUMPLIMIENTO_ORIGIN001_MAIN_2026-12-20.md) | Divergencia de autoridad: D-23 aprobó Entrada 012 editor y renumeración; no sincronizada en `main`. Pendiente decisión de integración del PO. |
| [`DISENO_PROTOCELULA.md`](../DISENO_PROTOCELULA.md) | Contrato funcional de la etapa Protocélula: energía, alimentación, locomoción, división, linaje, partes, Eco y cinco hábitats | Principalmente ORIGIN 001: datos 002, mundo 010, célula/etapa 011 | [Auditoría M-01–M-04](AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21.md); [brechas CC-01–CC-55](MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md) | Diseño detallado; main contiene simulación y compra de partes parcial, pero no modelo completo de energía, endosimbiosis, locomoción biológica diferenciada, herencia/selección ni ciclo poblacional. |
| [`NECESIDADES_CELULARES.md`](../NECESIDADES_CELULARES.md) | Necesidades de carbono, nitrógeno, fósforo, azufre, agua, energía y nutrición como base de datos de diseño | ORIGIN 001 entradas 010–011; catálogos/datos 002 | [Auditoría M-01–M-04](AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21.md) | Fuente de requisitos; no confundir la lista de necesidades con mecánicas ya presentes. En main hay recursos/ADN y rasgos abstractos, no un modelo de metabolismo energético completo. |
| [`DISENO_CONTINUIDAD_ESCALAS.md`](../DISENO_CONTINUIDAD_ESCALAS.md) | Cadena semilla→galaxia→sistema→estrella→planeta→sitio→hábitat→parche y descenso de siete escalas | ORIGIN 001 entradas 008–010; formación planetaria avanzada en ORIGIN 002 | [Auditoría del selector y mundos](AUDITORIA_MAIN_SELECTOR_MUNDOS_UNIVERSO_COMPARTIDO_Y_PLANETAS_VIRGENES_2026-12-21.md); [matriz de cumplimiento](MATRIZ_CUMPLIMIENTO_ORIGIN001_MAIN_2026-12-20.md); [puerta 010A](MATRIZ_PREPARACION_ACEPTACION_010A_2026-12-21.md) | Contrato de diseño. Main sigue usando filtro N₂/O₂ y limita hábitats alcanzables; los siete niveles no están conectados al flujo principal en la versión `main`. PR #62 falla el contrato de apertura/cinemática y no genera paquete. |
| [`DISENO_Origen_Vida.md`](../DISENO_Origen_Vida.md) | Relación entre semilla, atmósfera, planeta y cinco posibles escenarios de abiogénesis | Documento antiguo rotulado Entrada 004; requisitos repartidos ahora entre 009–011 | [Auditoría del selector](AUDITORIA_MAIN_SELECTOR_MUNDOS_UNIVERSO_COMPARTIDO_Y_PLANETAS_VIRGENES_2026-12-21.md); [consejos de carga](AUDITORIA_CONSEJOS_CARGA_VERACIDAD_Y_IMPLEMENTACION_2026-12-21.md) | Diseño conceptual; la etiqueta «Entrada 004» es histórica y no debe leerse como número de ORIGIN 001 sin generación. Selector y atmósfera prebiótica no están implementados plenamente. |
| [`DISENO_Movimiento_Origen_y_Escala.md`](../DISENO_Movimiento_Origen_y_Escala.md) | Diseño de locomoción celular, origen acuático y escala microscópica | Rotulado «Entrada 007»; falta declarar generación en el propio título | [Auditoría M-01–M-04](AUDITORIA_M01_M04_MECANICAS_BIOLOGICAS_Y_CONTINUIDAD_MAIN_2026-12-21.md) | Fuente conceptual histórica. La etiqueta 007 no se debe mapear automáticamente a ORIGIN 001; la tabla de M-03 identifica diferencias entre nombres de estructura y mecánica real. |
| [`DISENO_Origen_Eco.md`](../DISENO_Origen_Eco.md) | Pilar narrativo y sensorial del Eco; origen como señal/vibración | Conecta historia, audio y etapa inicial; su puesta en juego depende de 007/008 y diseño de etapa | [Decisiones del PO 15–17 dic](RECONCILIACION_PR33_PR38_SPORE_E010V2_Y_PLAN_010A_010B_2026-12-21.md); [reconciliación de PR #20/#31](REVISION_PR20_AUDIO_Y_PR31_MICROBIOS_2026-12-21.md) | Principio de identidad/diseño; no equivale a explicación narrativa final aprobada ni a implementación de sintonía del linaje. |
| [`CALIDAD_VISUAL_Y_RENDIMIENTO.md`](../CALIDAD_VISUAL_Y_RENDIMIENTO.md) | Presupuestos permanentes y puerta visual/performance para cada entrada | Entrada 004 y todo cambio gráfico; pruebas PC/teléfono y niveles de calidad | [Auditoría de etapas/prototipos](AUDITORIA_ETAPAS_JUGABLES_PROTOTIPOS_Y_CONTINUAR_MAIN_2026-12-21.md); [preparación 010A](MATRIZ_PREPARACION_ACEPTACION_010A_2026-12-21.md); [Compatibility 4.7 vs 4.5](AUDITORIA_COMPATIBILITY_GODOT_45_VS_47_Y_VERSION_OBJETIVO_2026-12-23.md) | SSAO figura como no disponible en la tabla antigua 4.5, pero sí está soportado según docs oficiales 4.7; coste/calidad en las GPUs objetivo sigue sin medir. Godot 4.8 estable existe, pero el proyecto sigue fijado en 4.7.2 y no se migra sin decisión del PO. |
| [`ESTILO_Y_PORTABILIDAD.md`](../ESTILO_Y_PORTABILIDAD.md) | Snapshot de estilo «realismo + caricatura», portabilidad y estrategia Roblox | Documento transversal, de corte EON/ORIGIN inicial | [Propuestas de dirección artística](RECONCILIACION_PR33_PR38_SPORE_E010V2_Y_PLAN_010A_010B_2026-12-21.md); Colmena §14.113 | La propuesta Cosmic Handcrafted/stop-motion de diciembre introduce otra dirección; sigue siendo propuesta, no reemplazo aprobado. El archivo actual necesita estado/fecha y relación explícita, no reescritura silenciosa. |
| [`INVENTARIO_RECURSOS.md`](../INVENTARIO_RECURSOS.md) | Clasifica GENESIS/EON: conservar, adaptar, reescribir o archivar | Entrada 001 de ORIGIN, snapshot de recuperación | [Inventario de GENESIS/Spore y manifests](AUDITORIA_MANIFIESTOS_P1_P2_Y_LFS_2026-12-21.md); [variantes GENESIS](INVENTARIO_VARIANTES_DOCUMENTOS_MAESTROS_GENESIS_HASHES_Y_COPIAS_2026-12-23.md) | Fuente histórica de recuperación; la clasificación no autoriza reutilización. Audio, código y datos requieren compatibilidad/licencia/pruebas actuales; material C.I.S.P.P.H. queda aislado. |
| [`ESTUDIO_REPOSITORIOS.md`](../ESTUDIO_REPOSITORIOS.md) | Estudio de 18 repositorios y candidatos para arquitectura/LOD/terreno | EON Entrada 011; plan de referencias para ORIGIN 002 | [Auditoría de manifiestos y rama Spore](AUDITORIA_MANIFIESTOS_P1_P2_Y_LFS_2026-12-21.md); [límites de Spore Audio](AUDITORIA_RAMA_AUDIO_SPORE_INVENTARIO_Y_LIMITES_2026-12-21.md) | Snapshot antiguo: versiones Godot 4.1/4.6 y 18 repos no constituyen inventario vivo. Revalidar candidatos, licencias, tamaño, dependencia nativa y Compatibility antes de adopción. |
| [`CREDITOS.md`](../CREDITOS.md) + `juego/fuentes/LICENCIA.txt` | Atribución de recursos y licencias ya incorporados | Transversal / empaquetado | [Inventario de recursos y licencias](AUDITORIA_MANIFIESTOS_P1_P2_Y_LFS_2026-12-21.md) | Solo reconoce DejaVu Sans Bold y declara no haber copiado código tercero; cada nuevo recurso deberá añadirse con licencia y archivo consumidor. No demuestra permiso para usar repositorios estudiados o referencias Spore. |
| [`ARQUITECTURA.md`](../ARQUITECTURA.md) | Reglas de separación simulación/vista/datos y organización modular de la reconstrucción | Rotulada «reconstrucción, entrada 012»; base arquitectónica para entradas posteriores | [Auditoría de main selector](AUDITORIA_MAIN_SELECTOR_MUNDOS_UNIVERSO_COMPARTIDO_Y_PLANETAS_VIRGENES_2026-12-21.md); [auditoría de pruebas](AUDITORIA_SEGURIDAD_Y_PORTABILIDAD_DE_PRUEBAS_MAIN_2026-12-21.md) | Documento de arquitectura del núcleo EON/ORIGIN inicial; útil, pero no es mapa completo de la cadena 010A ni de todas las PR posteriores. |
| [`AUDITORIA.md`](../AUDITORIA.md) | Auditoría previa a la reconstrucción, fechada 12-dic-2026 | Línea base de entrada a ORIGIN | [Matriz de cumplimiento ORIGIN 001](MATRIZ_CUMPLIMIENTO_ORIGIN001_MAIN_2026-12-20.md) y auditorías posteriores de main | Snapshot de auditoría; mantener como evidencia histórica, no como dictamen vivo tras los cambios de main/PR. |
| [`PLAN_MAESTRO.md`](../PLAN_MAESTRO.md) y [`HOJA_DE_RUTA.md`](../HOJA_DE_RUTA.md) | Plan maestro EON histórico y hoja de ruta ORIGIN por versiones | Plan Maestro está supersedido; Hoja de Ruta activa como visión multiversión | [Reconciliación de autoridad ORIGIN](RECONCILIACION_AUTORIDAD_ORIGIN_ENTRADAS_DOCUMENTOS_MAIN_PR1_PR33_2026-12-23.md) | No usar `PLAN_MAESTRO.md` EON H1–H10 como plan activo. `HOJA_DE_RUTA.md` también requiere reconciliar su formulación con el detalle de ORIGIN y con las decisiones posteriores. |

## 3. Brechas transversales detectadas

### 3.1 Etiquetas de entrada ambiguas

Los documentos `DISENO_Movimiento_Origen_y_Escala.md` («Entrada 007») y `DISENO_Origen_Vida.md` («Entrada 004») no especifican generación en el título. Las numeraciones 004/007 existen en varias generaciones; por tanto, deben leerse como etiquetas históricas de su contexto de creación, no como equivalencias automáticas con ORIGIN 001.

### 3.2 Fuente técnica de Compatibility

`CALIDAD_VISUAL_Y_RENDIMIENTO.md` cita documentación Godot 4.5 y declara explícitamente que la lista debe validarse en Godot 4.7.2 y en el teléfono. La investigación de Compatibility debe actualizarse antes de usar esa tabla como garantía técnica. Ninguna capacidad gráfica listada demuestra por sí sola compatibilidad con la GPU objetivo.

### 3.3 Dirección artística

`ESTILO_Y_PORTABILIDAD.md` contiene el snapshot anterior «realismo + caricatura». La propuesta Cosmic Handcrafted/stop-motion se registra en la familia PR #32/#33/#38; no está aprobada ni integrada como reemplazo. Se requiere decisión explícita y después una versión controlada del documento.

### 3.4 Recursos y licencias

`INVENTARIO_RECURSOS.md` e `ESTUDIO_REPOSITORIOS.md` son snapshots de recuperación/estudio. «Adaptar» o «Conservar» no equivale a licencia verificada para cada archivo, a compatibilidad Godot 4.7.2 ni a prueba en el dispositivo. Spore Audio sigue sin decodificación/escucha completa y no se copian sus recursos.

## 4. Grafo de dependencias resumido

```mermaid
flowchart TD
    OR[ORIGIN_001 + Registro] --> P[DISENO_PROTOCELULA]
    OR --> C[DISENO_CONTINUIDAD_ESCALAS]
    OR --> Q[CALIDAD_VISUAL_Y_RENDIMIENTO]
    P --> N[NECESIDADES_CELULARES]
    P --> M[DISENO_Movimiento_Origen_y_Escala]
    C --> V[DISENO_Origen_Vida]
    C --> E[DISENO_Origen_Eco]
    Q --> S[ESTILO_Y_PORTABILIDAD]
    OR --> R[INVENTARIO_RECURSOS]
    R --> X[ESTUDIO_REPOSITORIOS]
    X --> L[CREDITOS]
    OR --> A[ARQUITECTURA]
    A --> MAIN[Main: scripts, escenas, datos, pruebas]
    P --> AUD[M-01–M-04 y otras auditorías de brechas]
    C --> AUD
```

## 5. Uso y límites

Este mapa es una capa de navegación/estado sobre documentos existentes. No los reemplaza, no promueve una propuesta a decisión ni declara cumplida una entrada. Los estados de implementación y prueba están vinculados a SHA de `main` y a los informes de auditoría correspondientes. Las fuentes de diseño se preservan; los cambios de visión, fases y licencias requieren autoridad del PO.

---
**Índice central:** [Documento Colmena](../COLMENA.md) — §14.122.