<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/ESTADO_PUERTA_ACEPTACION_010A_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 4ba07f66e5837f93d96f4b91a1218ac714e5d72e. Copia preservada sin cambiar su estado de autoridad. -->

# Estado de la puerta de aceptación ORIGIN 001 / 010A — 20-dic-2026

## 1. Dos puertas distintas

El protocolo de PR #61 establece:
- **Puerta A — Preparación interna:** importación, pruebas headless, pruebas dirigidas, diagnósticos, revisión renderizada, recursos, audio técnico, código de salida, fuente exacta y artefactos.
- **Puerta B — Aceptación del PO:** el PO recibe el proyecto fuente, la build que se declare exportada, guía de prueba, manifiesto SHA y evidencia; prueba en su equipo/dispositivo y confirma o devuelve incidencias.

Terminar PRs o tener CI verde no equivale a Puerta B. No se debe iniciar 010B hasta que 010A tenga aceptación explícita del PO.

## 2. Evidencia interna de PR #61

Head de código validado: `8ca05be029abcc0e2c9a221c8e311f17ad1a24e7`. HEAD actual de PR #61: `59a3800b480e20aabc944e340af8fc42be10bf60`; está dos commits por delante y el diff confirma que solo añadió documentación, sin cambios de código. No hay check-runs publicados para el HEAD documental actual, pero el código coincide con el HEAD validado.

- CI Godot 4.7.2 #50570018140: éxito global; importación/clases, pruebas de apertura/traspaso/microcinemática, detector de entrada (34 comprobaciones), batería funcional/UI, diagnósticos y audio estricto con 0 fallos y código 0.
- Revisión renderizada #50570018124: seis capturas 1280×720 (menú, dos vistas de opciones, protocélula teclado, protocélula táctil simulada y pausa).
- El informe indica que se corrigieron defectos de composición en aviso y tarjeta de ayuda; flechas de altura solo aparecen en modo táctil.

**Límites:** entorno Linux/Xvfb/Mesa llvmpipe, no Windows ni PC antiguo ni Moto g54; tacto simulado, no tacto físico; no se ha escuchado/calibrado el audio por el PO. Avisos ObjectDB/RID en pruebas antiguas quedan como deuda independiente.

## 3. PR #62 y la revisión 010A.6.2

PR #62 se basa en #61 y está abierto/en borrador. El informe de #62 contiene:
- corrección provisional de solapamiento de fases (ocultar raíces futuras tras preparación);
- pruebas de apertura y microcinemática;
- guía de prueba del PO;
- nuevas observaciones del PO sobre evolución, colisión y órbitas.

Pero el check de paquete de #62 falla en `prueba_cinematica_fases.gd` por asignación inválida de `radial_segments` a `TorusMesh` en `cinematica_inicio.gd:251`, y falla la aserción de cuerpos orbitales. El workflow se detiene antes de los dos tests posteriores. No hay paquete de aceptación validado.

## 4. Guía de prueba del PO

`docs/GUIA_PRUEBA_PO_010A.md` en la rama #62 detalla:
- importación del proyecto en Godot 4.7.2;
- menú/opciones, ranuras, exportar/importar partida;
- omitir/completar apertura;
- controles PC/mando/táctil;
- recorrido de protocélula, movimiento, división, pulsos;
- pausa, guardado, continuidad;
- registro de incidencias con paso, expectativa, resultado, dispositivo, captura/log.

La guía dice expresamente que no se consideran terminados: historia/diálogos/canon de apertura, etapas posteriores, certificación de hardware, audio final ni exportación Windows/Android si no se indica una build exportada y probada.

La guía fue creada en main mediante d64ed28 y retirada por adb730f seis minutos después; el historial conserva ambos commits. El archivo de main no está presente. La copia correcta vive en la rama #62.

## 5. Observaciones del PO sobre contenido 010A

El documento de observaciones del PO de PR #62 indica:
- Evolución debe conectar genoma con forma, movimiento, percepción, dieta/obtención de energía, costes y supervivencia; no solo sumar ADN y añadir partes.
- Sistema planetario: órbitas separadas/estables, parámetros por planeta, identidad/semilla/historia persistente incluso fuera de cámara.
- Colisión/formación: transferencia de masa, eyección/reacreción de escombros, cambio progresivo de radio/silueta, corteza fundida y enfriamiento; no solo teñir el planeta de rojo.
- No forzar todos los planetas a repetir la misma historia de impactos; cada escenario debe depender de masas, órbitas y composición.
- Definir qué pertenece a la cinemática 010A y qué es historia/simulación persistente de Entrada 010, evitando que Entrada 011 lo vuelva a implementar.

## 6. Secuencia y bloqueo de 010B

La secuencia documental de #62:
1. Cerrar corrección 010A.6.2 con inspección visual secuencial de apertura.
2. Corregir/validar cinemática orbital e impacto/acreción como parte de 010A.
3. Renovar identidad sonora y completar paquete/guía.
4. Entregar 010A y esperar prueba/aceptación explícita del PO.
5. Solo entonces iniciar 010B (linaje autónomo + evolución real + editor de organismos).
6. Integrar contratos de universo/planetas/linaje que necesita Entrada 011.
7. Preparar relevo a Claude 011–014 solo con autorización expresa del PO.

La coordinación más reciente en memoria del proyecto establece que ChatGPT completa las entregas previas a ORIGIN 001 / Entrada 011; esta auditoría no cambia ese alcance ni abre un turno de código. La implementación permanece fuera de esta tarea documental.

## 7. Estado de aceptación al corte

| Puerta/evidencia | Estado |
|---|---|
| CI headless PR #61 | Éxito en su HEAD histórico indicado |
| Capturas renderizadas PR #61 | Éxito en Xvfb/Mesa; no hardware objetivo |
| CI paquete PR #62 | **Falla** |
| Revisión secuencial final de #62 | No aceptada; check actual falla |
| Build Windows exportada | No acreditada |
| Build Android exportada | No acreditada |
| PC antiguo real | Pendiente |
| Moto g54 real | Pendiente |
| Tacto/mando físicos | Pendiente |
| Escucha del PO | Pendiente |
| ZIP fuente + manifiesto final + aceptación PO | No entregado/aceptado |

**Veredicto:** 010A no está aceptada. 010B permanece bloqueada hasta aceptación explícita del PO. El proyecto puede continuar evolucionando en la fase actual una vez que la auditoría y las puertas de revisión estén claras; no se debe confundir el cierre documental con una build aceptada.


## 8. Estado de main y protección de rama

El historial registra dos pares de escrituras documentales directas a main: 77345ba/1f4bba7 (informe Claude A añadido y revertido) y d64ed28/adb730f (guía PO añadida y retirada). No hubo cambios de código. La autoría GitHub aparece como la cuenta del PO, pero no determina si la acción fue manual o automatizada. Evaluar branch protection en DEC-002; no cambiar ajustes sin aprobación.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.36. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
