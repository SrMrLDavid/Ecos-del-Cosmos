<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/MATRIZ_PREPARACION_ACEPTACION_010A_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 7d31e04f1852498f4d70f1ddae40c84e2d890f65. Copia preservada sin cambiar su estado de autoridad. -->

# Matriz de preparación y aceptación de 010A — corte 21-dic-2026

**Fuente normativa:** `docs/PROCESO_ACEPTACION_Y_PAQUETE_010A.md`, PR #38/#53.  
**Propósito:** distinguir CI parcial, revisión interna, paquete de prueba y aceptación del PO.  
**Estado:** 010A NO está lista para entrega al PO.

## 1. Cadena candidata y estado de CI

Cadena que debe evaluarse como línea reconciliada:
`#55 → #57 → #58 → #59 → #60 → #61 → #62`.
#56 es una rama alternativa de carga; #46–#54 son antecedentes. No se fusiona ninguna PR automáticamente.

| PR | SHA probado / run | Resultado | Alcance y límite |
|---|---|---|---|
| #55 | `05a7b42b...` — Actions #50560906373 y #50560745627 | Success | 010A.3; pruebas funcional/UI en Linux headless |
| #56 | `1978cb5d...` — #50560683198 | Success | Alternativa de carga; no es la línea canónica |
| #57 | `481944fa...` | Sin run hallado en ese SHA | Carga reconciliada sobre #55; su código queda incluido en #59 |
| #58 | `00df0ef2...` | Sin run hallado en ese SHA | Continuidad de apertura/cámara; su código queda incluido en #59 |
| #59 | `d2555922...` — #50564169349 | Success | Acumula #57/#58/#59 y pruebas headless |
| #60 | `9cbc9f81...` — #50566665611 | Success | Integración A6 acumulada; Linux/headless |
| #61 | `8ca05be0...` — #50570018140/#50570018124 | Success | Audio corregido; compare hasta head #61 `59a3800b...` solo muestra cambios documentales |
| #62 | `3833f25f...` — #50663620548 | **Failure** | Falla el contrato de apertura/microcinemática; las etapas siguientes se omiten |

La CI exitosa valida la lógica automatizada en Linux/headless/Godot 4.7.2 para esos SHA. No valida visualmente en Windows, GPU Radeon antigua, mando físico, tacto real ni Moto G54.

## 2. Bloqueador actual de PR #62

Ejecución: [Actions #50663620548](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50663620548).  
SHA: `3833f25f2619e2467560fdba80bf8ec293d66744`.

- Descarga/verificación de Godot 4.7.2: success.
- Importación del proyecto exacto: success.
- Paso «Run opening and microcinematic contract tests»: failure.
- Log:
  - `Invalid assignment of property or key 'radial_segments' ... TorusMesh`.
  - `FALLO los cuerpos orbitales de la fase activa siguen registrados`.
  - `RESULTADO fallos=1`.
- Por el fallo, detector de entrada, batería funcional/UI, diagnósticos estrictos, audio, ensamblado del paquete y subida de hashes quedaron skipped.
- El job también informa recursos/RID retenidos al salir; no se atribuyen automáticamente al fallo principal.

**Conclusión:** el workflow no generó un paquete de entrega para el PO. No ocultar ni degradar el test para conseguir CI verde; corregir la API del mesh y la condición de registro orbital, y repetir la prueba.

## 3. Qué demuestra y qué no demuestra la captura microcinemática

`captura_microcinematica_visual.gd` abre `origen.tscn`, simula entrada táctil y prepara la escena de hijas asignando directamente `simulacion.divisiones = 1` y llamando `escena._hijas()`.

Por ello, la captura puede comprobar composición, cámara, panel, escala y presencia de hijas, pero no prueba:
- que el organismo haya ejecutado una división real;
- que el ciclo biológico valide recursos/energía/condiciones;
- herencia o transmisión de rasgos;
- variación, selección o supervivencia;
- autonomía de la descendencia;
- contribución observable al linaje.

La escala/pigmento deterministas por individuo son variación visual, no selección natural ni herencia. Estas limitaciones permanecen separadas del fallo técnico de #62.

## 4. Matriz de puertas de aceptación del PO

| Puerta | Criterio del proceso 010A | Evidencia actual | Estado |
|---|---|---|---|
| A1 — Base exacta | Árbol integrado y SHA único, respaldo recuperable | Hay cadena #55–#62; #62 tiene SHA exacto, pero falla test | Pendiente |
| A2 — Integridad/importación | Proyecto completo importa en Godot 4.7.2 | #62 importó correctamente | Parcial |
| A3 — Compilación/tests | Sin fallos; batería funcional/UI y audio con salida 0 | #62 falla antes de correr el resto; #59/#60/#61 anteriores pasaron | Bloqueada |
| A4 — Flujo funcional completo | Inicio, menú, partidas, opciones, pausa, carga, apertura, microcinemática, entradas y salidas | Pruebas parciales por suite; no recorrido completo integrado documentado | Pendiente |
| A5 — Entrada | Teclado/ratón, mando y táctil reales, cambio de dispositivo | Pruebas sintéticas/headless y capturas; no mandos/tacto físicos | Pendiente |
| A6 — Arte/UX | Revisión conjunta de menú, ranuras, carga, HUD, transiciones y apertura | Capturas CI parciales; no revisión visual física completa del PO | Pendiente |
| A7 — Audio | Escucha real de música, ambiente, efectos, voces y espacialización | Aserciones CI; no escucha humana ni balance aprobado | Pendiente |
| A8 — Rendimiento | GPU/CPU, memoria/picos, carga y estabilidad en Radeon y Moto G54 | Sin medición física de dispositivos objetivo | Pendiente |
| A9 — Accesibilidad | Foco, contraste, tamaños, prompts, lector de pantalla y controles | Parte de lógica UI; auditoría completa no ejecutada | Pendiente |
| A10 — Recursos | Rutas/licencias, recursos sin fugas críticas, cierre | Auditoría estática y avisos RID pendientes de reconciliación | Pendiente |
| A11 — ZIP exacto | Paquete fuente completo con hashes ligados a un SHA candidato | #62 no alcanzó los pasos de ensamblado/subida | No generado |
| A12 — Guía de prueba | Instrucciones concretas de recorrido y observación para el PO | No hay guía final ligada a ZIP candidato | No preparada |
| A13 — Prueba PO | Ejecución del PO en Godot/Windows y devolución de incidencias | No iniciada | Pendiente |
| A14 — Aceptación expresa | PO acepta el SHA concreto tras corregir incidencias | No existe aceptación | Pendiente |

## 5. Qué falta para declarar «lista para revisión»

1. Corregir `TorusMesh.radial_segments` con una propiedad/API compatible con Godot 4.7.2.
2. Corregir o explicar la aserción de cuerpos orbitales y demostrar el ciclo de vida correcto al cambiar de fase.
3. Repetir #62 y exigir que todos los pasos posteriores se ejecuten; no aceptar un verde parcial.
4. Auditar el recorrido completo y las escenas/cambios de la cadena acumulada, incluyendo recursos, rutas, estados de entrada y guardados.
5. Resolver avisos de RID/ObjectDB y confirmar que no ocultan fugas/recursos retenidos.
6. Revisar visualmente el flujo integrado en capturas representativas y en los dispositivos reales.
7. Escuchar las muestras de audio y validar espacialización/mezcla con el PO.
8. Medir GPU, CPU, memoria y picos en el PC Radeon y Moto G54.
9. Preparar un ZIP completo con SHA exacto, manifiesto y guía de pruebas.
10. Entregarlo al PO y corregir lo que reporte; solo el PO puede aceptar 010A.

## 6. Bloqueo de 010B y regla de aviso

010B no comienza como implementación hasta que:
- la puerta interna A esté superada;
- se entregue ZIP y guía;
- el PO complete su prueba;
- se corrijan los problemas esenciales;
- el PO acepte expresamente el SHA de 010A.

**Regla para esta auditoría:** no anunciar «terminé» ni pedir que el usuario vuelva a Godot hasta que la matriz de puertas esté satisfecha. Cuando sí lo esté, entregar el ZIP y la guía en el mismo aviso; la prueba del PO sigue siendo posterior.

**Estado al 21-dic-2026:** 010A sigue en trabajo. El bloqueador #62 impide siquiera preparar el paquete. 010B permanece bloqueada.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.87. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
