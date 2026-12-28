<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_BLOQUE_005A_005F_Y_AUTORIZACION_PR15_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 0540071e8c10b1430da37a5bdca030c9b9923e04. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría del bloque 005A–005F y reconciliación de autorización PR #15

**Fecha:** 2026-12-21  
**Alcance:** plan #9, entregas #10–#14, coordinación #15, autoridad posterior #32, nombres de archivos, dependencias y estado real de integración.  
**Método:** lectura de metadatos, diffs, comentarios del PO y documentos completos/parciales de las ramas identificadas. No se ejecutó Godot ni se repitieron las investigaciones científicas originales.

## 1. Resultado ejecutivo

El bloque complementario 005A–005F se completó como **seis entregas documentales planificadas**, no como seis entradas oficiales de ORIGIN 001 ni como una Development Build. El plan #9 lo dice expresamente: no amplía la numeración oficial, no autoriza automáticamente contenido ni código y fija el orden B→C→D→E→F después de 005A.

Los PR #10–#14 permanecen abiertos/en borrador/no fusionados. Sus dependencias están descritas conceptualmente dentro de los documentos, pero las cinco PR se crearon desde la misma base documental `docs/memoria-y-coordinacion` SHA `dcfceab6525f7131563a5fb1791e87cfd81c927e`. No forman una cadena Git B→C→D→E→F. La Colmena debe tratarlas como entregas hermanas y consultar cada PR/archivo por su SHA, no asumir que una rama contiene a las anteriores.

El PO comentó en PR #9 las decisiones que habilitaron 005B. PR #15 amplió la autorización general de modificación con respaldo, pero el mismo PO aclaró en su comentario que esa autorización no activa automáticamente el turno de código. La instrucción posterior del 17-dic en PR #32 es la autoridad operativa vigente: documentación → el PO indica a Claude preparar E010 v2 → después de esa entrega el PO declara expresamente el turno de código de ChatGPT.

## 2. Metadatos y linaje Git

| PR | Entrega | Estado | Base | Head |
|---|---|---|---|---|
| #9 | Plan cerrado 005A–005F | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/plan-cerrado-005` |
| #10 | 005B ciencia | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/005b-ciencia-y-evolucion` |
| #11 | 005C cinco hábitats | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/005c-atlas-cinco-habitats` |
| #12 | 005D biota/ecosistemas | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/005d-biota-alimentos-ecosistemas` |
| #13 | 005E arte/UI/animación | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/005e-direccion-visual-ui` |
| #14 | 005F procedural/rendimiento | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/005f-procedural-trazabilidad` |
| #15 | Autorización de modificaciones con respaldo | Abierto/borrador | `docs/memoria-y-coordinacion` | `chatgpt/politica-respaldo-modificaciones-20261214` |

Detalles de los heads de #9–#15 están en metadatos GitHub del día de esta auditoría; el informe no cambia sus ramas. #14 es la única entrega del bloque que también modifica `docs/IDEAS.md`, además de crear 005F y la bitácora 005A–005F.

## 3. PR #9 — plan y autoridad del bloque

El plan establece:
- exactamente seis actualizaciones 005A, 005B, 005C, 005D, 005E y 005F;
- orden por dependencias de contenido: fundamentos científicos → hábitats → biota/ecología → presentación visual → sistema procedural integrado;
- las nuevas ideas que excedan el plan se registran para otra versión, no se agregan letras indefinidamente;
- 005A ya estaba iniciada en #8;
- no repetir los riesgos de persistencia que Build #5 ya había corregido sin evidencia nueva de regresión;
- clasificación [R]/[H]/[X]/[F] para distinguir ciencia, hipótesis, extrapolación y ficción;
- no copiar diseños/recursos de referencias;
- ninguna propuesta documental es autorización automática de código.

El plan declara como ruta exacta de archivo 005B `docs/propuestas/005B-ciencia-protocelula-y-atmosfera-primordial.md`, pero el PR #10 crea `docs/propuestas/005B-ciencia-protocelula-atmosfera-evolucion.md`. Es una discrepancia de nombre documental que debe resolverse en un índice/enlace futuro; no renombrar ni mover archivos en esta auditoría.

## 4. PR #9 — comentario explícito del PO que habilita 005B

El PO respondió en el comentario de PR #9:
- separar cilios eucariotas de locomoción procariota;
- no excluir fagocitosis y seudópodos del juego, sino situarlos según la historia evolutiva o ramas alienígenas;
- aceptar atmósfera anóxica como referencia prebiótica terrestre, no regla universal;
- permitir cambios atmosféricos/ecológicos y catástrofes potencialmente letales;
- explorar estrategias carnívoras, herbívoras, omnívoras y combinaciones, con costes;
- mantener coherencia interna y etiquetas [R]/[H]/[X]/[F] en mundos con física/química extraordinarias.

El comentario enlaza expresamente el trabajo documental 005B en #10 y aclara que no se solicita implementación todavía.

## 5. Revisión de entregas 005B–005F

### 005B — ciencia de protocélulas, nutrición, evolución y atmósfera
- Distingue flagelo bacteriano, archaellum arqueal, cilios eucariotas, pili, deslizamiento y otros sistemas.
- Propone una progresión de captura superficial/protrusión/englobamiento/fagocitosis eucariota, dejando las variantes no terrestres como [F].
- Separa categorías alimentarias intuitivas de fuentes de energía, electrones y carbono; explica costes de flexibilidad metabólica.
- Recuerda que la adaptación poblacional requiere variación heredable, reproducción, selección, deriva y flujo génico; el menú del jugador es una capa de agencia de diseño, no mutación voluntaria instantánea.
- Relaciona eventos ambientales, tolerancias, señales previas, refugio, latencia y riesgo de muerte.
- Estado declarado: propuesta, sin implementación ni pruebas. Sus fuentes son bibliografía del documento; esta auditoría no las reabrió.
- Consistencia: las seis decisiones del comentario del PO están reflejadas. Las preguntas sobre etiquetas de nutrición, muerte sin descendencia y mundos de física inventada siguen abiertas en 005B y se deben resolver con las decisiones posteriores del PO, no por inferencia.

### 005C — atlas de cinco hábitats
- Desarrolla fumarola hidrotermal, poza termal, océano bajo hielo, poza de marea y gotas atmosféricas.
- Da identidad por geometría, movimiento, gradientes, nichos, riesgos, recursos y generación procedural; advierte que los IDs H-01…H-05 son editoriales, no nodos existentes.
- Distingue [R]/[H]/[X]/[F], y aclara que una posibilidad astrobiológica no prueba vida extraterrestre.
- Incluye simplificación de poblaciones lejanas y degradación para Compatibility/hardware modesto.
- Estado declarado: propuesta; no modifica escenas, código, catálogos ni pruebas; no se ejecutó Godot ni se midió hardware.
- Dependencia conceptual con 005B, no dependencia Git real.

### 005D — catálogo de biota, alimentos, recursos y ecosistemas
- Relaciona organismos con necesidades, energía, materia, tolerancias, reproducción, costes y ecología.
- Diferencia recursos prebióticos, metabolismo, productores, consumidores, descomponedores, tapetes microbianos y evolución de productores fotosintéticos.
- Separa cronología microbiana de algas/plantas terrestres; no coloca plantas modernas en la etapa de protocélula.
- Incorpora catástrofes macroscópicas como visión futura, no como ampliación del alcance microscópico.
- Estado declarado: propuesta documental; no implementa especies, simulación, escenas, JSON ni mecánicas.
- Dependencias conceptuales 005B y 005C, no dependencia Git real.

### 005E — dirección visual, menús, HUD, navegación y animación
- Propone atlas de historia natural, bitácora, cosmos contemplativo e interfaz funcional adaptable.
- Señala explícitamente que el menú 3D vivo existente y el HUD celular deben conservarse y evolucionar por capas; no reemplazarlos desde cero ni duplicar sistemas.
- Separa información crítica, contextual y enciclopédica; considera teclado/ratón, mando y tacto; propone accesibilidad y reducción de movimiento/destellos.
- Presenta dirección futura para editor, sociedades, civilizaciones y escalas de catástrofes sin imponer anatomía humanoide.
- No fija cifras de FPS, partículas o memoria: remite a 005F y pruebas.
- Estado declarado: propuesta; no modifica código, escenas, controles, recursos ni pruebas.
- Dependencias conceptuales 005A/005C/005D, no dependencia Git real.

### 005F — sistema procedural y presupuesto de rendimiento
- Propone cadena causal universo/estrella/planeta/atmósfera/sitio/hábitat/biota/ecología.
- Mantiene la decisión del universo canónico compartido: semilla maestra fija del universo y semilla de partida que selecciona ubicación; no propone generar galaxias independientes por partida.
- Diseña subsemillas por dominio/entidad, versionado del generador, independencia de perfiles gráficos y orden de carga, persistencia de cambios del jugador y simulación por niveles.
- Insiste en validar coherencia y rechazar resultados imposibles con reglas deterministas.
- Separa LOD visual de LOD de simulación y exige medir antes de optimizar.
- Los límites de triángulos/draw calls/luces/partículas se declaran **provisionales**; memoria del juego queda «por medir» para teléfono y PC. No se traduce aún la aspiración general del PO de 1–2 GB mínimo / 4–6 GB máximo a presupuesto medible del proceso, texturas y picos.
- Estado declarado: especificación documental, no implementación ni validación física. Las fuentes de Godot 4.7 advierten límites (por ejemplo, RNG y MultiMesh); la compatibilidad exacta debe probarse en el proyecto y dispositivos.

## 6. Trazabilidad e ideas
PR #14 modifica `docs/IDEAS.md` añadiendo I-021 a I-024:
- catástrofes naturales por escala;
- fenómenos estelares/galácticos/cosmológicos a largo plazo;
- especies sapientes, sociedades, herramientas, tecnología y exploración;
- trazabilidad obligatoria de ideas, búsquedas, cambios, pruebas y decisiones.

Las cuatro ideas tienen procedencia PO 14-dic y se marcan como visión futura/no implementada o directriz documental. El archivo mantiene I-001–I-020 y declara que no las modifica ni elimina. La adición no convierte civilizaciones o catástrofes cosmológicas en requisitos de ORIGIN 001.

La bitácora 005A–005F explica que no todos los registros históricos de consultas exactas estaban disponibles para 005A–005E; por tanto, no se deben inventar consultas retrospectivas. 005F sí lista consultas exactas y fuentes seleccionadas, con límites de documentación latest/WIP y sin atribuirlas como benchmarks.

## 7. PR #15 — autorización amplia y su límite operativo

El informe de PR #15 registra una autorización del PO del 14-dic para que Claude y ChatGPT puedan modificar código, escenas, datos, texturas, modelos, audio, pruebas y documentos, con condiciones:
1. respaldo recuperable y verificado del SHA exacto antes de modificar;
2. ramas separadas y PR;
3. evitar editar archivos coincidentes con el trabajo del otro;
4. Claude revisa y ejecuta pruebas técnicas de las contribuciones de ChatGPT;
5. PO conserva visión, aceptación e integración;
6. no copiar recursos/código externo sin revisar licencia.

El PO añadió un comentario en el mismo PR #15 aclarando que esa autorización **no** significa que ChatGPT deba programar de inmediato. El turno se declara explícitamente; el mero hito 005/010 no lo activa. Mientras tanto, ChatGPT mantiene investigación, documentación, propuestas y revisión.

La instrucción posterior del PO del 17-dic, registrada en PR #32, concreta el orden actual:
1. ChatGPT termina documentación.
2. El PO indica a Claude preparar ORIGIN 001 E010 v2 basándose en esa documentación.
3. Después de la entrega de Claude, el PO declara expresamente el turno de código de ChatGPT.

**Conclusión de autoridad:** PR #15 concede permiso general condicionado para colaborar; PR #15 comentario y, especialmente, PR #32 fijan el momento y secuencia de uso. La secuencia posterior y específica prevalece para el trabajo actual. Esta auditoría no inicia ni autoriza código.

## 8. Recomendaciones de reconciliación (sin modificar las PR originales)

1. Mantener PR #9–#15 abiertas/en borrador hasta decisión del PO; no fusionar ni cerrar por inferencia.
2. Añadir un índice canónico que enlace a cada archivo real de #10–#14 y corrija la discrepancia del nombre previsto de 005B, sin renombrar archivos unilateralmente.
3. Al evaluar la integración documental, comparar el contenido de cada PR con su SHA base y preservar la procedencia; no fusionar #10–#14 suponiendo una cadena Git que no existe.
4. Resolver las preguntas de 005B usando decisiones PO posteriores: por ejemplo, muerte individual definitiva y continuación por descendencia viable están documentadas después en PR #30/#32; no reabrir el asunto como si siguiera sin respuesta.
5. Conservar los presupuestos de 005F como hipótesis de planificación hasta que se midan FPS, frametimes, CPU/GPU, RAM/VRAM/proceso y picos en escenarios representativos de Moto G54 y PC Radeon.
6. Respetar el universo canónico compartido y la separación entre semilla maestra del universo y semilla de inicio de partida; no sustituirlos por un universo aleatorio independiente por partida.
7. No implementar las propuestas 005B–005F antes de que se cumpla la secuencia del PO de PR #32.

**Estado:** auditoría documental del bloque 005A–005F y reconciliación de autorización #15 completadas en el alcance indicado. No es aceptación PO, validación científica independiente, prueba Godot ni autorización de implementación.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.81. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
