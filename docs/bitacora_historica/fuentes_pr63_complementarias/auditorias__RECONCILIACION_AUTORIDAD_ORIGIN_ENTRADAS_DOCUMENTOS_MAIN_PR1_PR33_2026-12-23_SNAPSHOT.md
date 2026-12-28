<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_AUTORIDAD_ORIGIN_ENTRADAS_DOCUMENTOS_MAIN_PR1_PR33_2026-12-23.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f6cc2cec6ed728cec95da11748d4e500bdcb1a56. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación de autoridad documental ORIGIN, entradas y visión del proyecto

**Fecha de corte:** 23-dic-2026.
**Repositorio:** `SrMrLDavid/Ecos-del-Cosmos`.
**Alcance:** contrastar las fuentes de autoridad de ORIGIN 001 y su numeración de entradas, la decisión D-23 del PO, el registro de versiones, la hoja de ruta, las bitácoras EON y la formulación de la visión 3D. No modifica `main`, no fusiona PR y no altera código.

[Documento Colmena](../COLMENA.md) — §14.119.

## 1. Resultado ejecutivo

Se confirma una divergencia documental real entre `main` y la línea histórica `docs/memoria-y-coordinacion` que continúa por PR #14 y las ramas derivadas utilizadas después:

- **`main`:** `ORIGIN_001.md` (SHA `538a848e30617d98c629f307d192ad1240c6ae7b`) y `REGISTRO_DE_VERSIONES.md` (SHA `e2ef7a3cd3857a814851609576f83ac64c015d9c`) describen **13 entradas**. La 012 es Integración y pruebas; la 013, Validación y cierre.
- **Rama histórica PR #1:** `ORIGIN_001.md` (SHA `a4872c857953eea4d18c63a18aa48ee55cae00eb`) y `REGISTRO_DE_VERSIONES.md` (SHA `0b567f879d35903e3d9f36f7a2cfb3dd17d5c584`) describen **14 entradas**. La 012 es Editor de criatura; la 013, Integración y pruebas; la 014, Validación y cierre.
- **Autoridad de la diferencia:** `DECISIONES.md` de la rama histórica contiene D-23: el PO aprobó el 13-dic-2026 el concepto/editor y la opción A, incluida la inserción de la Entrada 012 y la renumeración de las dos entradas de cierre. La nota de actualización de `ORIGIN_001.md` de esa misma rama también deja constancia explícita de ese cambio.

Por tanto, la versión de 14 entradas no es simplemente una variante sin autoridad: refleja una decisión explícita documentada del PO. La versión de 13 entradas en `main` no está sincronizada con esa modificación histórica. No se cambia `main` ni se fusiona PR #1 por inferencia; la divergencia queda registrada para que el PO pueda decidir cómo sincronizar las fuentes activas.

## 2. Matriz de fuentes, autoridad y alcance

| Fuente | Ref / SHA consultado | Qué afirma | Autoridad y estado |
|---|---|---|---|
| `docs/ORIGIN_001.md` | `main` · `538a848e30617d98c629f307d192ad1240c6ae7b` | 13 entradas; 012 Integración; 013 Validación | Contrato de alcance que está actualmente en `main`, pero no refleja D-23. No debe confundirse con la decisión histórica posterior. |
| `docs/REGISTRO_DE_VERSIONES.md` | `main` · `e2ef7a3cd3857a814851609576f83ac64c015d9c` | Repite 13 entradas; 012 Integración; 013 Validación | Registro vigente en `main`, pero arrastra la misma omisión de la Entrada 012 aprobada. |
| `docs/ORIGIN_001.md` | `docs/memoria-y-coordinacion` · `a4872c857953eea4d18c63a18aa48ee55cae00eb` | 14 entradas; 012 Editor; 013 Integración; 014 Validación | Fuente de la modificación aprobada; PR #1 sigue abierta/en borrador y no está integrada. |
| `docs/REGISTRO_DE_VERSIONES.md` | `docs/memoria-y-coordinacion` · `0b567f879d35903e3d9f36f7a2cfb3dd17d5c584` | Refleja 14 entradas y DB #7 para el editor / DB #8 para candidata de cierre | Registro ampliado coherente con D-23; no integrado en `main`. |
| `docs/DECISIONES.md` | `docs/memoria-y-coordinacion` · `1973da6b706cd4b1d59d6f7559df5ab28ff64f75` | D-23: concepto y opción A del editor aprobados el 13-dic; renumeración 012→013 y 013→014 | Evidencia documental directa de la decisión del PO; es una fuente decisional histórica no integrada. |
| `docs/DECISIONES_DEL_PO.md` | `chatgpt/revision-integral-pre-E010v2-20261217` · `df068e0294ca92faaa8c84afa8b4ba9b07eb2fd5` | El 16-dic refina el editor como libertad guiada por variación heredable y linaje, desbloqueado tras primera división exitosa | Decisión posterior que refina el diseño; no revoca la existencia de la Entrada 012. Distinguir aprobación conceptual de contrato técnico cerrado o implementación. |
| `docs/HOJA_DE_RUTA.md` | `main` · `312f9839af2004380352291b71acfa2e169d1d48` | Visión general ORIGIN 001+ y principio de un solo juego 3D | Fuente de ruta de alto nivel en `main`; no es el registro de numeración de entradas. |
| `docs/HOJA_DE_RUTA.md` | `docs/memoria-y-coordinacion` · `2e77ba0de92e91c3a365459a1a8c28904b3e47fc` | Misma secuencia de versiones y tabla ampliada de contenido científico por versión | Variante histórica ampliada; preservarla como fuente, no reemplazar la de `main` silenciosamente. |

## 3. Qué decidió D-23 y qué no decidió

D-23, en `DECISIONES.md`, aprobó el concepto de un editor de criatura inmersivo/libre con presupuesto de ADN, botón de evolución y opción A, incluida su ubicación como Entrada 012 y la renumeración de las dos entradas finales. En el documento se señala que no estaba implementado.

La respuesta del PO del 16-dic en `DECISIONES_DEL_PO.md` precisa que la dirección correcta es **libertad guiada por historia y herencia**: aparecen variaciones automáticamente en reproducción y el jugador orienta la selección entre variantes disponibles según linaje y condiciones. El editor se desbloquea tras la primera división exitosa; no basta con acumular ADN. Por eso:

- No debe reescribirse D-23 como si nunca hubiera aprobado el concepto/editor.
- No debe interpretarse «editor libre» como permiso para ignorar herencia, costes, requisitos, linaje o progresión.
- La ubicación histórica de la Entrada 012 está respaldada, pero el detalle de entrega y el contrato de interacción siguen sujetos a la especificación refinada y a las puertas actuales.
- El editor no se considera implementado, probado ni aceptado por el mero hecho de estar aprobado como concepto.

## 4. README frente a contexto maestro: formulación de la representación

Se vuelve a confirmar la contradicción C-05 de `HISTORIA.md`:

- `README.md` en `main` (SHA `5dd16dbdeb96bf06bbba817c29382f9d9a2948d4`) describe «un único juego que combina 2D, 2.5D y 3D».
- `CONTEXTO_MAESTRO.md` en `docs/memoria-y-coordinacion` (SHA `908bc081e0ff6027cf947dbf1c74d7a8ca006662`) describe la visión final como un solo juego 3D real, no 2D/2.5D.
- `docs/HOJA_DE_RUTA.md` en ambas líneas también declara como principio un solo juego en 3D.
- `HISTORIA.md` C-05, en la rama histórica, registra que debía actualizarse README para expresar la visión vigente; sin embargo, el README actual de `main` aún conserva la formulación 2D/2.5D/3D.

**Conclusión:** el texto del README no está reconciliado con la formulación posterior del contexto maestro y la hoja de ruta. Se registra como discrepancia documental pendiente de sincronización autorizada. No se modifica README ni se elige una nueva formulación en este informe.

## 5. Bitácoras EON y ORIGIN: evitar una falsa línea de progreso

Las dos rutas de progreso en `main` no son dos bitácoras ORIGIN distintas:

- `PROGRESO.md` en la raíz (SHA `ecda1d556cfc5a85dac7831f9a3887c805eb8756`) conserva la secuencia histórica EON 001–011.
- `docs/PROGRESO.md` (SHA `c6c2d574c5001577127a9fc1e63a9dc94b7363c5`) continúa EON Entrada 012.
- La historia y la política del registro indican que ORIGIN es una generación posterior, con su propio contrato en `ORIGIN_001.md`, su estado de versión en `REGISTRO_DE_VERSIONES.md` y sus entregas en PR/reportes.

Por eso no se debe sumar la Entrada 012 de EON a las entradas ORIGIN ni leer el `PROGRESO.md` raíz como estado actual de ORIGIN. Las PR #3–#62 y sus ramas de trabajo representan entregas propuestas o probadas por SHA; no alteran retroactivamente la numeración oficial de entradas.

## 6. Estado de los documentos antiguos

| Documento | Corte visible | Tratamiento correcto |
|---|---|---|
| `ESTADO.md` (rama histórica, SHA `4f02492001e06d6c66146403b63b61073f67f7fb`) | Actualizado 12-dic-2026; fotografía de entradas 001–014 y DB #1–#8 previstas | Snapshot histórico; no usar como estado vivo después de PR y entregas posteriores. |
| `TAREAS.md` (rama histórica, SHA `9fec9d25e5416e143bc12dcec5a8dfc9207118e2`) | Plan y asignación del 12-dic; estados previos a PR #3–#63 | Snapshot histórico; tareas y responsables deben reconciliarse con instrucciones posteriores y estado vivo antes de utilizarlos. |
| `HISTORIA.md` (rama histórica, SHA `53164217dcce7ae9f425c978f189832200b9cd11`) | Reconstrucción histórica y contradicciones C-01–C-10, fechada en el primer tramo de ORIGIN | Fuente de historia; conservar para procedencia, pero actualizar el estado de contradicciones en un registro nuevo cuando la evidencia lo permita. |
| `PLAN_MAESTRO.md` en `main` (SHA `9fda2fe8717c57c724a351b43129e0bc6881b9e8`) | EON Entrada 011, hitos H1–H10 | Documento sustituido por `HOJA_DE_RUTA.md` y `ORIGIN_001.md`; conservar como antecedente EON, no como plan activo. |

## 7. Referencia a «Entrada 021» comunicada posteriormente por el PO

El seguimiento posterior del proyecto sitúa el trabajo en **Entrada 021**. En las fuentes versionadas consultadas para este informe no se localizó todavía un registro oficial actualizado que explique el identificador, su generación/versión, el alcance, sus dependencias, el SHA o el criterio de cierre.

Esto no invalida el seguimiento comunicado por el PO; significa que todavía falta su ancla documental versionada. No debe deducirse que Entrada 021 pertenece a ORIGIN 001 ni renumerar las 13/14 entradas del contrato de ORIGIN 001 para hacerlas coincidir. La reconciliación debe enlazar la fuente exacta de Entrada 021 cuando se localice y declarar explícitamente si se trata de una entrada de otra versión/generación, una numeración de desarrollo o un identificador de seguimiento.

**Estado:** referencia Entrada 021 — comunicada por el PO en el seguimiento del proyecto; fuente primaria versionada no localizada en esta pasada. No se inventa un documento ni se le asigna una generación sin evidencia.

## 8. Mapa de autoridad resultante

```mermaid
flowchart TD
    PO[D-23 · aprobación PO 13-dic] --> DEC[DECISIONES.md · PR #1]
    DEC --> O14[ORIGIN_001.md · 14 entradas · rama histórica PR #1]
    DEC --> R14[REGISTRO_DE_VERSIONES.md · 14 entradas · rama histórica PR #1]
    O14 -. no sincronizado en main .-> O13[ORIGIN_001.md · 13 entradas · main]
    R14 -. no sincronizado en main .-> R13[REGISTRO_DE_VERSIONES.md · 13 entradas · main]
    PO16[Refinamiento PO 16-dic] --> EDIT[Editor guiado por linaje y variación heredable]
    EDIT --> O14
    EDIT --> R14
    EON[PROGRESO raíz · EON 001–011] --> EON12[docs/PROGRESO · EON 012]
    O13 --> ORIGIN[ORIGIN 001 · versión PROTOTYPE]
    R13 --> ORIGIN
    O14 -. fuente histórica divergente .-> ORIGIN
    PO21[Entrada 021 comunicada] -. falta fuente versionada .-> GAP[Ancla documental pendiente]
```

## 9. Acciones documentales propuestas (sin ejecutar integración)

1. Mantener enlazadas las dos versiones de ORIGIN_001/REGISTRO mientras PR #1 siga abierta; D-23 debe permanecer visible como decisión aprobada y no como propuesta sin autoridad.
2. Registrar la sincronización de las 14 entradas como una brecha entre fuentes y dejar al PO la elección del destino de integración; no alterar `main` ni fusionar PR #1 automáticamente.
3. Corregir la referencia del README solo cuando el PO confirme que la formulación 3D real es la que debe prevalecer en el README público; preservar la versión histórica.
4. Localizar el documento/commit oficial que sustenta Entrada 021 y añadirlo al grafo con generación, versión, estado, fuente y relaciones. Hasta entonces, mantenerlo como referencia comunicada pero no anclada.
5. Reconciliar los snapshots `ESTADO.md`, `TAREAS.md` e `HISTORIA.md` en un índice derivado, sin editarlos retroactivamente ni presentarlos como estado actual.

## 10. Límites

- Esta revisión cubrió los documentos principales de `main`, la rama histórica PR #1, la rama PR #14 y el árbol acumulado de PR #33, además de los SHA citados arriba. No constituye lectura semántica de todos los archivos de cada rama ni de todas las 62 PR.
- Las PR #1, #14 y #33 permanecen abiertas/en borrador en la consulta usada; no se fusionan ni se cierran en esta tarea.
- Una decisión aprobada de diseño no demuestra implementación; una PR abierta no demuestra integración; un check de CI no demuestra prueba física; ninguna de estas evidencias sustituye aceptación expresa del PO.
- No se modifica `main`, README, ORIGIN_001, REGISTRO, archivos de progreso, `juego/`, escenas, datos ni recursos.

---
**Índice central:** [Documento Colmena](../COLMENA.md) — §14.119.