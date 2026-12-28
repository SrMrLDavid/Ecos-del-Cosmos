<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_LINAJE_Y_DELTAS_PR55_60_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 948fe3eac80d763aa70fd19e781d4e0bfc03385f. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de linaje y deltas PR #55–#60 (010A.3–010A.6)

**Fecha:** 2026-12-21  
**Estado:** metadatos, compare de refs y parches seleccionados; no ejecución propia ni aceptación PO.

## 1. Metadatos de PR verificados

| PR | Base | Head | Commits / archivos | Estado |
|---|---|---|---|---|
| #55 | `chatgpt/ORIGIN001-010A2-componentes-ui-artesanal-20261218` (`b7025bd`) | `chatgpt/ORIGIN001-010A3-reconciliada-20261220` (`05a7b42`) | 15 / 5 | abierto, borrador |
| #56 | `chatgpt/ORIGIN001-010A3-reconciliada-20261220` (`3938184`) | `chatgpt/ORIGIN001-010A4-carga-reconciliada-20261220` (`1978cb5`) | 40 / 6 | abierto, borrador |
| #57 | `chatgpt/ORIGIN001-010A3-reconciliada-20261220` (`05a7b42`, head de #55) | `chatgpt/ORIGIN001-010A4-reconciliada-20261220` (`481944f`) | 10 / 9 | abierto, borrador |
| #58 | `chatgpt/ORIGIN001-010A4-reconciliada-20261220` (`481944f`) | `chatgpt/ORIGIN001-010A5.1-reconciliada-20261220` (`00df0ef`) | 2 / 7 | abierto, borrador |
| #59 | `chatgpt/ORIGIN001-010A5.1-reconciliada-20261220` (`00df0ef`) | `chatgpt/ORIGIN001-010A5.2-reconciliada-20261220` (`d255592`) | 1 / 10 | abierto, borrador |
| #60 | `chatgpt/ORIGIN001-010A5.2-reconciliada-20261220` (`d255592`) | `chatgpt/ORIGIN001-010A6-reconciliada-20261220` (`9cbc9f8`) | 3 / 17 | abierto, borrador |

Los SHA se abrevian solo para lectura; los SHA completos quedan en metadatos de GitHub y en el historial de la rama.

## 2. Linaje confirmado y divergencia

- #55 → #57 → #58 → #59 → #60 es la cadena lineal verificada por compare: cada head es ancestro directo de la siguiente base, sin commits detrás en el compare.
- **#56 es una rama alternativa de carga**: su base SHA `3938184` no coincide con el head de #55 (`05a7b42`). Compare entre la rama de #56 y la de #57 devuelve divergencia: #56 tiene 40 commits propios y 2 commits detrás del ancestro común; #57 tiene 12 commits propios y 40 detrás respecto de esa rama. Por tanto #56 no es un eslabón de la cadena #55→#57→#58→#59→#60.
- #56 y #57 tocan la misma zona de pantalla de carga (`carga.gd`, `carga_lamina.gd`, prueba de carga y documentación), pero tienen distinto número de archivos y enfoque. No fusionar mentalmente ambos: comparar sus deltas por archivo antes de reutilizar cualquier mejora.
- #57 agrega workflow de captura de carga y revisión renderizada; #56 contiene la reestructuración de dioramas y temporización. No se asume que todo el trabajo de #56 esté incorporado en #57.
- #58 cambia la apertura/cinemática para preparar fases bajo demanda y liberar fases anteriores; #59 añade el sistema de microcinemática de primera división. #60 añade integración global y constituye la base de #61.

## 3. Deltas funcionales representativos leídos

### PR #55 — flujos de menú y pausa
- Amplía la página de opciones con scroll y agrupa calidad/sonido en tarjetas.
- Lleva los cuatro controles de volumen (general, música, ambiente, efectos) a la pausa, para igualar la pantalla Opciones.
- Cambia texto de novedades para explicar universo compartido y planeta virgen por partida.
- Esto mejora organización y consistencia, pero no constituye el observatorio cósmico I-029, la biblioteca universal ni un lanzador general de creadores.

### PR #56 — pantalla de carga/dioramas (rama alternativa)
- Reduce permanencia mínima de carga de 2.0/2.4 s a 0.65/0.35 s, dejando el resto del progreso al ResourceLoader y precalentamiento.
- Reescribe `carga_lamina.gd` para preparar datos deterministas una vez y dibujar dioramas de papel/plastilina con continentes, cráteres, galaxia y microbios; el dibujo por frame usa datos cacheados.
- Añade semilla visual, indicador de semilla y manejo de error/reintento.
- Requiere comparar contra #57 antes de decidir qué partes conservar: ambas ramas son divergentes.

### PR #57 — carga reconciliada y captura
- Añade workflow y arnés de captura de carga para inspección renderizada.
- Reutiliza la base de #55, con ajustes de UI/semilla y prueba de carga.
- No se ha comprobado que integre todo el código de dioramas de la rama #56; el compare de refs confirma que no es descendiente de #56.

### PR #58 — apertura/cinemática
- Cambia la apertura a construcción diferida de fases: crea la primera fase al inicio y prepara las siguientes antes de transición; libera las raíces anteriores para reducir memoria.
- Amplía fases a seis, incluyendo origen celular, y retira el guion/frases fijas del código para dejar narrativa abierta al PO.
- La reducción de nodos vivos es una dirección favorable para hardware limitado, pero debe probarse continuidad, referencias y picos de memoria al cambiar de fase.
- El problema de `TorusMesh.radial_segments` se reporta en el trabajo posterior #62, por lo que la optimización de fase no convierte el paquete en válido por sí sola.

### PR #59 — microcinemática de primera división
- Introduce `Microcinematica` con lista explícita de eventos permitidos, límite de una vez por sesión, acercamiento de cámara, panel y acción de omitir.
- `MicrocinematicaDivision` integra controles/pausa/aviso/joystick y restaura estados al terminar.
- El evento se limita a la primera división y no pretende usarse como feedback de acciones cotidianas.
- El código mostrado integra la puesta en escena y la interfaz; no acredita descendencia autónoma, herencia, necesidades ni contribución al linaje.

## 4. Riesgos y preguntas que siguen abiertas

1. Reconciliar #56 contra #57 archivo por archivo, especialmente `carga.gd`, `carga_lamina.gd`, prueba de carga y reportes; decidir si #56 es alternativa histórica o contiene una mejora única que debe portarse.
2. Revisar todos los cambios de #55 en menú/pausa y compararlos con el tema de #39; evitar que la UI artesanal sobrescriba funciones de navegación o ajustes.
3. Probar carga real en disco lento y equipo de baja memoria: una permanencia mínima más corta no debe causar flashes, escenas incompletas o transiciones abruptas.
4. Verificar preparación/liberación diferida de fases de #58 con cambio rápido, omitir, pausa y cierre; medir memoria/picos de creación.
5. Verificar microcinemática #59 en primera división real, omisión con teclado/mando/táctil y restauración correcta al salir/cerrar; mantener la brecha de autonomía de descendientes.
6. Confirmar checks por SHA exacto y pruebas PO. Todas las PR de la tabla siguen en borrador; ninguna está aceptada.

## 5. Conexiones

Relacionar con:
- PR #55–#60 y la cadena 010A.3–010A.6.
- PR #56 y #57 como ramas divergentes de carga.
- PR #61/#62 como continuación posterior de integración/validación.
- Informes de UI artesanal, menú/biblioteca, audio y microcinemática.
- AUD-001, AUD-020, AUD-025, AUD-055, AUD-057 y tarjetas de carga/apertura/aceptación.

No se modificaron ramas de implementación, `main` ni código del juego. No se fusionó ninguna PR.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.72. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
