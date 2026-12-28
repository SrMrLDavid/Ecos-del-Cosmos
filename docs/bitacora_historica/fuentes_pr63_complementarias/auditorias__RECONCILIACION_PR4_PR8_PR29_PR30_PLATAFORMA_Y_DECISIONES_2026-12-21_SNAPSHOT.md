<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_PR4_PR8_PR29_PR30_PLATAFORMA_Y_DECISIONES_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 15cb4010309b5147bed3539249926894ca0cebeb. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación PR #4, #8, #29 y #30 — plataforma, revisión y decisiones

**Fecha:** 2026-12-21  
**Alcance:** lectura de metadatos, código principal de plataforma, pruebas y documentos de revisión/decisiones.  
**Método:** inspección estática de GitHub; no se ejecutó Godot ni se probó hardware físico.

## 1. Estado y relaciones

| PR | Estado | Base → head | Tipo |
|---|---|---|---|
| #4 E004 Plataforma | Abierto/borrador/no fusionado | `claude/origin001-e003` → `claude/origin001-e004` | Código y pruebas |
| #8 Revisión 005A | Abierto/borrador/no fusionado | `docs/memoria-y-coordinacion` → `chatgpt/ciclos-revision-005a` | Documentación |
| #29 Auditoría de herencia | Abierto/borrador/no fusionado | `docs/memoria-y-coordinacion` → `claude/auditoria-herencia-eon-20261216` | Documentación |
| #30 Decisiones PO 16-dic/E008 v1 | Abierto/borrador/no fusionado | head #29 → `claude/e008-evaluacion-y-guion-v1` | Documentación |

PR #4 es base directa de #5; #5→#18→#19→#20→#31 forma una línea apilada de código. #8, #29 y #30 son ramas documentales; #32 se basa en el head de #30. No confundir la investigación documental con autorización de implementación.

## 2. PR #4 — plataforma, entrada y calidad

### Implementación observada
- `Entrada` registra acciones desde `controles.json` y combina teclado/mando/táctil.
- `EntradaTactil` implementa joystick flotante izquierdo y arrastre de cámara derecho, con soporte de varios dedos y zonas excluidas.
- `Calidad` lee perfiles baja/media/alta desde JSON y delega parámetros visuales.
- `VigilanteCalidad` mide duración de fotogramas por ventanas y aplica degradación automática solo en modo auto: primero escala de render 3D, después nivel de efectos; al recuperar, invierte el orden y usa histéresis.
- `lab_rendimiento.gd` ejecuta 16 pruebas de efectos de Compatibility (glow, niebla, MSAA, escala, partículas CPU/GPU, transparencias, lecturas de pantalla/profundidad, luces y sombra) y guarda informe JSON.

### Hallazgos y límites
1. `Ajustes.nivel_auto()` clasifica por nombre de adaptador, móvil y número de núcleos. No mide RAM, VRAM, ancho de banda, temperatura ni capacidades reales de GPU. El Radeon HD 4300/4500 debería coincidir con la heurística textual `hd 4`, pero eso no sustituye una prueba en el equipo.
2. Moto G54 con más de cuatro núcleos cae en nivel medio por heurística; no es una medición ni garantía de 30 FPS.
3. El vigilante solo apunta a 30 FPS, promedia ventanas de 3 s y excluye fotogramas >1 s. Esto reduce oscilaciones, pero no mide tiempos de GPU/CPU por separado ni picos de memoria.
4. El laboratorio calcula media, p95 y llamadas de dibujo sobre una escena de referencia. Es una comparación de efectos en esa escena, no un benchmark completo del juego, memoria, almacenamiento, carga procedural o batería.
5. La detección de render por software se basa en cadenas del nombre del adaptador (`llvmpipe`, `swiftshader`, `software`). Es una heurística.
6. La prueba de 64 comprobaciones que declara el PR es headless; el propio PR dice que no se probó Moto G54, tacto real, mando real ni audio. Los resultados de render por software no valen como GPU.
7. El laboratorio mide Compatibility, pero no prueba automáticamente cada combinación de driver/Android ni todos los recursos de las etapas.

### Conclusión
Conservar la separación de acciones, perfiles como datos, vigilancia por FPS y laboratorio como herramientas de diagnóstico. No vender la clasificación automática como detector universal de hardware ni afirmar que el objetivo de hardware mínimo está validado. Hace falta matriz física en el PC Radeon y Moto G54, con memoria/picos y escenarios reales.

## 3. PR #8 — revisión complementaria 005A

El PR contiene:
- `PLAN_REVISION_CHATGPT_CICLICA.md`: protocolo de revisión periódica por hitos y entregables.
- `revision-visual-procedural-E005A.md`: lectura estática de ZIP E005, capturas de etapa celular y riesgos de persistencia.

El informe identifica dos P1 de persistencia:
1. La confirmación de nueva partida podía omitirse si todas las ranuras tenían archivos pero ninguna era usable.
2. La migración del archivo legado podía renombrar el original aunque la copia no hubiera quedado verificada, o ignorar una ranura 1 dañada.

### Reconciliación con PR #5
La prueba y el código de PR #5 incluyen los contratos que responden a esos hallazgos:
- `nueva_pisa()` distingue ranuras ocupadas de ranuras usables y `nueva_posible()` bloquea las tres ranuras futuras.
- Pruebas con tres futuras, tres dañadas y mezclas de futuras/dañadas/buenas.
- `_migrar_legada()` renombra el legado solo después de escribir y verificar una ranura; las pruebas cubren disco no escribible, ranura 1 dañada + legado válido, legado ilegible y tres ranuras ocupadas.
- La migración preserva los archivos viejos si no se pudo escribir.

Por tanto, esos dos P1 deben conservarse como hallazgos históricos de la revisión del ZIP, pero no registrarse como defectos abiertos en el head de #5 sin volver a demostrar que persisten. Las pruebas de #5 afirman cubrirlos; no se ejecutaron en esta auditoría.

El informe 005A es inspección de ZIP/capturas, no ejecución Godot. El ZIP tenía solo cuatro capturas celulares a 1280×720, sin recorrido visual completo de menú, laboratorio, planeta o cinemática. Sus propuestas visuales no son implementación ni autorización de cambiar el alcance.

## 4. PR #29 — auditoría de herencia EON/ORIGIN

El informe de Claude declara método y límites explícitos:
- La antigüedad/origen de archivos se estimó con historial Git y primer commit, no con diff línea a línea.
- La lectura de propuestas #7–#17, #21–#24, #26 y #28 tuvo apoyo de lecturas delegadas; el #28 solo se leyó por resumen/conclusiones.
- No se verificaron las fuentes bibliográficas ni se jugó una sesión nueva.
- El comportamiento se afirma por lectura de código.

Hallazgo central: la infraestructura (guardado, núcleo, plataforma, navegación, audio) es nueva de ORIGIN, mientras que la experiencia visible/jugable (cinemática, planeta, célula, bucle recoger/evolucionar, textos y música) seguía muy próxima a EON. El informe recomienda conservar infraestructura, rediseñar bucle/cinemática/narrativa y corregir la atmósfera/hábitats.

También identifica contradicciones entre propuestas: orden de degradación visual, momento de abrir editor, editor libre vs selección heredada, fotosíntesis/oxígeno, escalas de catástrofes, ambigüedad entre Genesis como repositorio y GENESIS como proyecto anterior, objetivos de RAM, Entrada 015 fuera del plan, y diferencias sobre adaptaciones.

Estas observaciones deben conservarse como diagnóstico histórico con el método indicado; no son una comparación exhaustiva del historial ni una validación científica independiente.

## 5. PR #30 — decisiones del PO y guion E008 v1

El PR registra respuestas del PO del 16-dic y propuestas documentales:
- Protocélula estilizada, sin afirmar cómo fue la primera vida.
- Editor de libertad guiada por linaje/herencia/condiciones, con variaciones automáticas y selección del jugador; partes con costes, ventajas y requisitos; se desbloquea tras primera división exitosa.
- Muerte definitiva del individuo; continuación con descendiente viable; extinción posible con conservación de descubrimientos/registros. Detalles cuantitativos pendientes.
- Gotas atmosféricas poco frecuentes, clasificando fenómeno físico, hipótesis y extrapolación/ficción.
- Etiquetas sencillas en HUD y términos científicos en fichas; percibir luz no equivale a fototrofia.
- Sin licencia definitiva; no incorporar código GPL o assets de terceros sin revisión.
- Linaje desde ORIGIN 001, con id de linaje distinto de id de especie y reproducible por semilla; árbol completo en etapa posterior.
- Audio como pilar, pero muestras Build #8 pendientes de aprobación auditiva y mayor variedad.
- E008: evaluar contenido heredado y proponer guion antes de implementarlo.

El guion v1 y las propuestas de muerte/linaje y microbio/hija son documentos para revisión, no funciones implementadas. PR #32 amplía la revisión científica y produce E008 v2/R0–R6 v2/direcciones de arte y sonido; mantiene esas propuestas pendientes de aprobación.

## 6. Decisiones y reglas que deben seguir vigentes

1. La distinción propuesta/aprobado/implementado es obligatoria. Un PR documental no equivale a autorización.
2. El PO es autoridad de visión y aceptación; Claude ejecuta código/Godot y ChatGPT revisa/documenta dentro del turno autorizado.
3. No se marca como probado el Moto G54 ni se aprueba audio sin intervención del PO.
4. Las propuestas futuras (filogenia, virus/parásitos, ecosistemas, especies autónomas, editor completo) no deben adelantarse ni sobrecargar ORIGIN 001.
5. No integrar en main sin aprobación del PO.

**Estado:** revisión estática de PR #4/#8/#29/#30 completada en el alcance descrito. PR siguen abiertos/borrador/no fusionados. No es validación física, científica completa ni aceptación del PO.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.78. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
