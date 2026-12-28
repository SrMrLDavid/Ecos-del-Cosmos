<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_GLOBAL_COMENTARIOS_REVIEWS_CHECKRUNS_PR1_63_2026-12-23.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 425f3a2664b2f38cf7bd29929c35181b23ecbbc8. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría global de comentarios, revisiones y check-runs de PR #1–#63

**Fecha de corte:** 23-dic-2026.
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`.
**Cobertura:** las 62 PR existentes (números #1 y #3–#63), comentarios generales, reviews, hilos inline, check-runs en los heads actuales y artefactos visuales de los runs relevantes.
**Regla:** un comentario de contexto, una prueba reportada por una persona, un check-run verde, un artefacto visual y la aceptación del PO son evidencias distintas.

[Documento Colmena](../COLMENA.md)

## 1. Censo de PR y revisiones formales

Consulta de las 62 PR existentes:
- **61 abiertas** y **1 cerrada/fusionada** (#47). Las 61 abiertas están marcadas como borrador.
- #47 figura como `merged`, pero su base era la rama `chatgpt/ORIGIN001-010A2-componentes-ui-artesanal-20261218`, no `main`; no significa que su contenido esté integrado en `main`.
- Se consultaron las listas específicas de reviews y de hilos inline para **62/62 PR**.
- Resultado: **0 reviews formales y 0 hilos de comentarios inline** en las 62 PR.

Esto significa que no hay aprobaciones formales de GitHub ni discusiones de revisión ancladas a líneas de diff. No equivale a decir que nadie haya revisado el contenido fuera de GitHub o en los comentarios generales.

## 2. Comentarios generales de PR

Las 62 conversaciones generales se comprobaron mediante el lector de PR. Solo cinco PR contienen comentarios:

| PR | Comentarios | Autor GitHub | Lectura y significado |
|---|---:|---|---|
| #9 | 1 | `SrMrLDavid` | Registro de decisiones del PO sobre R-01/R-02: distinguir locomoción procariota/eucariota; mantener anoxia como referencia prebiótica terrestre y no regla universal; química planetaria extraordinaria con coherencia interna. 005B se prepara como propuesta en #10, no como implementación. |
| #15 | 1 | `SrMrLDavid` | Aclaración explícita del PO: la autorización general de escritura no inicia programación de ChatGPT. Solo el aviso expreso «ya es tu turno» abre un turno; el hito 005/010/015 no basta por sí solo. |
| #25 | 1 | `SrMrLDavid` | Registro de que Claude respondió la nota del PO en #27 y que quedaban cinco decisiones pendientes del PO. |
| #31 | 2 | `SrMrLDavid` | Una revisión de ChatGPT enumera seis discrepancias de código/pruebas; la respuesta de Claude documenta correcciones de paso fijo, barrido de frente, límites periódicos y legibilidad. La propia respuesta mantiene pendientes el PC real, Moto G54 y revisión visual en movimiento. |
| #63 | 43 | `SrMrLDavid` | Bitácora de avances de la Colmena; los 12 SHA completos mencionados fueron resueltos. No se encontraron adjuntos multimedia en estos comentarios. |
| **Total** | **48** | | |

Todos los comentarios recuperados fueron publicados por la cuenta propietaria. Los textos que recogen una respuesta de Claude o una decisión del PO son registros escritos por el propietario, no comentarios firmados directamente por esos terceros. No hay comentarios generales en las otras 57 PR.

### 2.1 Dos reglas de autoridad que se deben preservar

**PR #9 / R-01–R-02.** La anoxia se acepta como contexto prebiótico de la Tierra, pero no como regla universal de todos los mundos. Las formas de locomoción y alimentación deben diferenciarse por historia evolutiva; propuestas futuras de química planetaria pueden ser extraordinarias, con coherencia interna y etiquetado epistemológico.

**PR #15 / turnos de código.** La autorización amplia para modificar no autoriza a ChatGPT a empezar a programar. El PO debe indicar explícitamente «ya es tu turno» y concretar alcance/archivos. Este comentario confirma la regla operativa vigente; las entradas ORIGIN por sí solas no cambian el turno.

### 2.2 PR #31 — límites de lo que se comunicó como prueba

El primer comentario identifica: deriva que no aplicaba `flujo_actual` en el parche local; reproducibilidad dependiente de delta variable; prueba que podía saltarse el frente con delta grande; vector de escape incorrecto en límites periódicos; parámetro sin uso; y legibilidad de microbios en móvil.

La respuesta de Claude documenta un paso fijo de 1/30 s con límite de ocho pasos, detección por intervalo barrido, prueba de frente con salto de 8 s, prueba de límites, eliminación del parámetro sin uso y cambio de legibilidad. Reporta suites headless y mutaciones. **Límite explícito del autor:** no probado en Moto G54 ni PC real y la legibilidad en movimiento/teléfono quedó sin verificar. El head de PR #31 no tiene check-runs de GitHub en el corte actual.

## 3. Inventario de check-runs en los 62 heads

Se consultó el endpoint de check-runs de cada SHA head de las 62 PR. Los resultados no se extrapolan desde una rama padre ni desde un SHA diferente.

| PR | HEAD (abreviado) | Check-runs | Resultado exacto |
|---|---|---:|---|
| #39 | `1bf2c3658a` | 2 | 2 éxito: render de menú/opciones e importación/pruebas de UI artesanal. |
| #46 | `b7025bd722` | 3 | 1 éxito y 2 cancelados. No es 3/3 éxito. |
| #47 | `4e5c1dc4c8` | 2 | 2 éxito. El PR se fusionó a una rama de trabajo, no a `main`. |
| #50 | `87f14fb804` | 1 | éxito. |
| #55 | `05a7b42b07` | 2 | 2 éxito. |
| #56 | `1978cb5da5` | 1 | éxito; alternativa de carga, no la línea elegida para continuar hacia #58. |
| #59 | `d255592204` | 1 | éxito. |
| #60 | `9cbc9f81f6` | 1 | éxito. |
| #62 | `3833f25f26` | 1 | **failure**. |
| Otras 53 PR | — | 0 | Sin check-runs publicados en el SHA head consultado. |
| **Total** | | **14** | **11 éxito, 2 cancelados, 1 fallo**. |

Los 11 éxitos cubren sus jobs declarados en Linux/headless/Godot 4.7.2 o la inspección de render específica. No prueban ejecución física en Windows, GPU Radeon antigua, Moto G54, mandos reales, escucha humana del audio o aceptación del PO.

### 3.1 PR #61 — éxito histórico del código, sin check en el head actual

El head actual de #61 (`59a3800b480e20aabc944e340af8fc42be10bf60`) tiene **0 check-runs**. Se verificó que el SHA de código anterior `8ca05be029abcc0e2c9a221c8e311f17ad1a24e7` sí tiene dos check-runs completados con éxito: `50570018140` (importación/pruebas headless) y `50570018124` (capturas de menú, opciones, protocélula y pausa).

La comparación entre `8ca05be…` y el head de #61 muestra dos commits y cuatro archivos cambiados, todos bajo `docs/`; no hay cambios en código. Por ello la evidencia de CI es aplicable al mismo árbol de código, pero el head documental actual no tiene un check-run propio. No etiquetar el head actual como CI verde.

### 3.2 PR #62 — fallo reproducido y paquete no generado

Run: [GitHub Actions #50663620548](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50663620548), job `156331733427` — `Verify exact revision and package complete Godot source`.

- Descargar y verificar Godot 4.7.2: éxito.
- Importar el proyecto exacto: éxito.
- Paso 6, `Run opening and microcinematic contract tests`: **fallo**.
- Error registrado: asignación inválida de `radial_segments` en `TorusMesh` en `res://scripts/vista/cinematica_inicio.gd:251`, función `_crear_sistema_joven`.
- También falla la aserción de que los cuerpos orbitales de la fase activa siguen registrados.
- El proceso devuelve código 1; al cerrar aparecen advertencias/errores de instancias ObjectDB y RID de renderizado retenidos.
- Los pasos 7–12 quedan `skipped`: detección de entrada/prompts, batería completa, diagnósticos estrictos, validación de cierre de audio, ensamblado del paquete y subida de hashes.
- El run no tiene artefactos: no se creó ZIP fuente ni manifiesto de entrega.

El fallo no demuestra que todos los sistemas de 010A estén mal; demuestra que ese head no supera el primer contrato de apertura/microcinemática y que no se alcanzan las puertas posteriores. Tampoco debe ocultarse el fallo debilitando la prueba. Se requiere corrección autorizada y ejecución nueva de la batería completa.

## 4. Artefacto visual de PR #39

Se recuperó el artefacto `menu-visual-1280x720`, ID `17338871195`, de 560.109 bytes, no expirado en el corte, del workflow run `50559909510`. El ZIP contiene dos PNG:

| Archivo | Tamaño | Qué muestra |
|---|---:|---|
| `menu_1280x720.png` | 291.302 bytes | Menú con Nueva partida, Partidas, Laboratorios, Opciones y Salir; escena espacial/planetaria; panel informativo «Universo vivo»; pie `Development Build #9`. |
| `opciones_1280x720.png` | 274.429 bytes | Calidad gráfica (Automática/Baja/Media/Alta), estado activo Baja, información de dispositivo `llvmpipe (LLVM 20.1.2, 256 bits) (4 núcleos)`, controles General/Música/Ambiente/Efectos y botones Créditos/Volver. |

**Interpretación visual:** evidencia de composición a 1280×720 generada por CI. El texto `llvmpipe` identifica render por software; no es una captura de la Radeon HD 4300/4500 ni del Moto G54. Son imágenes estáticas: no prueban navegación, foco/teclado, mando, escalado en otros formatos, rendimiento, memoria, audio ni la calidad percibida en movimiento.

## 5. Conclusiones y trabajo que sigue abierto

1. El hilo general de GitHub no contiene revisiones de pares: 48 comentarios en cinco PR, todos publicados por la cuenta propietaria; **0 reviews formales y 0 hilos inline en 62 PR**.
2. Hay check-runs publicados en nueve heads; el recuento completo es 11 éxitos, 2 cancelados y 1 fallo. Los éxitos se limitan a sus SHA y suites específicas.
3. La única PR de la cadena actual con fallo publicado es #62; ese fallo impide el paquete. La CI exitosa histórica de #61 corresponde a un SHA anterior cuyo código coincide, pero el head documental actual no tiene checks.
4. El artefacto visual disponible de #39 ofrece dos capturas de pantalla, no una validación física ni una prueba funcional completa.
5. La autoridad del PO sobre el turno de ChatGPT queda reiterada en el comentario de #15: no programar hasta que el PO lo active expresamente. No se cambia código ni se fusiona PR como parte de este informe.

**Pendiente:** revisión semántica equivalente de los diffs de todas las PR relevantes, verificación de las evidencias manuales, pruebas físicas/auditivas y aceptación del PO. La auditoría de comentarios/reviews/check-runs está cubierta; A-003, A-004 y A-008 no quedan cerradas por ello.

---
**Índice central:** [Documento Colmena](../COLMENA.md), §14.118.