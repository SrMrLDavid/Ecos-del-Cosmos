<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_GENESIS_E023_MODULOS_Y_DATOS_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 4c587439b284e0e5604cbfccb482e4cec5ca926d. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría estructural y funcional de GENESIS Entrada 023 — 20-dic-2026

**Base:** main, carpeta archivo/GENESIS/proyecto_entrada_023.  
**Método:** lectura de rutas, estructura, funciones/variables de los scripts y contenido de los 11 JSON.  
**Límite:** no se ejecutó el proyecto archivado; no se validaron las mecánicas en runtime. Los sistemas son históricos y no deben reactivarse automáticamente.

## 1. Módulos históricos

| Módulo | Función identificada | Reutilización posible / límite |
|---|---|---|
| audio_notas.gd + audio_notas.json | Seis escalas, cinco perfiles planetarios, seis voces y cuatro capas; 22.050 Hz, semilla y patrón de notas | Arquitectura de datos/capas puede inspirar audio procedural; no copiar timbres ni convertir música tonal repetitiva en identidad sonora final |
| ciclo_supervivencia.gd | Energía del jugador, oxígeno, salud, temperatura, refugio, día de 300 s | Es supervivencia del avatar en superficie, no metabolismo celular ni evolución |
| cuaderno.gd | Registro de descubrimientos/entradas y persistencia | Patrón de diario de exploración útil; revisar el modelo de datos y el guardado |
| derrumbes.gd + suelos.json | Flujo granular, cohesión, ángulo de reposo, peso, luz/soporte; 5 movimientos por ciclo y límite de colapsos | Idea útil para terreno no cúbico, pero parámetros son relativos y la simulación se declara aproximada |
| ecos_3d.gd + ecos.json | Ocho especies de prueba, hábitat, timidez, efectos, patrones de canto, grupos y reproducción/domesticación | Referencia de catálogo ecológico; no demuestra evolución autónoma, linaje ni selección darwiniana |
| fantasma_construccion.gd | Colocación de estructuras con previsualización/ghost y validación | Patrón de UX potencialmente reutilizable; requiere rediseño original y control táctil |
| industria.gd + recetas.json + tecnologia.json | 9 recetas, 11 tecnologías, puntos de investigación, costes y efectos | Prototipo de progresión; recetas se declaran abstracciones de videojuego, no procesos industriales reales |
| interfaz_hud.gd | HUD contextual de planeta, supervivencia, inventario y construcción | Referencia histórica de jerarquía de información; no canon visual actual |
| recoleccion.gd + vegetacion.json | 6 tipos de nodos naturales, 42 nodos por planeta, cantidades, herramientas y rebrote | Idea de recolección procedural persistente; no trasladar valores sin balance y pruebas |
| refugios.gd + refugios.json | Cuatro niveles de refugio, costes, requisitos, regeneración y protección | Progresión de refugio; valores son abstracciones de juego |
| eco_naciente.gd | Escena de entrada/origen del mundo 3D | Conservar como referencia histórica; contrastar con ORIGIN 001 y no asumir que es el flujo vigente |
| fondo_espacial.gd | Fondo de exploración con estrellas/espacio | Referencia visual; no identidad final |
| nave_jugador.gd | Nave, movimiento, cámara y exploración | Prototipo espacial histórico; no debe reemplazar el movimiento/continuidad actual sin decisión |
| planeta_procedural.gd | Generación procedural de planeta y características por semilla | Referencia para generación, biomas, superficie y datos; contrastar con PlanetaProc actual |
| superficie_planeta.gd | Superficie jugable, terreno, recursos y entorno | Referencia histórica de gameplay de superficie; validar rendimiento y escala antes de rescatar |
| panel_planeta.gd | Información de planeta y parámetros | Patrón de panel de inspección; el panel actual de ORIGIN tiene otra ruta |
| principal.gd | Orquestación de escena/proyecto | No mezclar con principal.gd de main actual; comparar dependencias antes de rescatar |
| prueba_mineria_3d.gd | Gran prueba integrada de minería/superficie/sistemas (2.338 líneas) | No es prueba automatizada fiable por tamaño; necesita descomposición y revisión por casos |
| prueba_mundo_3d.gd | Escena de laboratorio para mundo/planetas | Vitrina histórica; no valida estadística ni ciencia exhaustiva |
| terminal_expediciones.gd | Misión de expedición/inspección ficticia conectada al panel planetario | Sistema narrativo del videojuego Ecos del Cosmos; no es el producto académico C.I.S.P.P.H. |

## 2. Datos JSON

| Archivo | Contenido | Alcance declarado |
|---|---|---|
| audio_notas.json | 6 escalas, 5 perfiles de planeta, raíz 110 Hz, BPM 60 | Perfiles musicales de prueba |
| catalogo_materiales.json | 17 materiales/minerales/gases | Catálogo jugable, no química completa |
| ecos.json | 8 especies con forma, tamaño, hábitat, rareza, patrón y efecto | Especies de prueba, datos portables |
| elementos_base.json | 21 elementos | El propio archivo dice que no contiene los 118 elementos |
| puerta_umbral.json | 4 reglas y 3 expedientes ficticios de hábitat | Datos de la misión del videojuego Ecos del Cosmos; no contiene reglas académicas reales de C.I.S.P.P.H. |
| perfiles_planetarios.json | 5 planetas (Oryos, Iriion, Velos, Zarion, Oryeth), gravedad, gases, recursos, semilla | Valores ilustrativos; humedad/temperatura son parámetros de generación, no mediciones científicas |
| recetas.json | 9 recetas | Abstracciones de fabricación |
| refugios.json | 4 niveles | Efectos de juego por equilibrar |
| suelos.json | 16 perfiles de suelo y 13 bloques | Modelo simplificado; parámetros relativos, derrumbes aproximados |
| tecnologia.json | 11 tecnologías | Árbol de prueba con efectos aditivos |
| vegetacion.json | 6 nodos y 42 nodos por planeta | Recolección procedural, cantidades de juego |

## 3. Hallazgo de separación de proyectos

El ZIP Entrada 023 se titula «Parqueadero Integrado Protocolo Umbral». Sus 55 archivos coinciden 55/55 por ruta y CRC32 con `archivo/GENESIS/proyecto_entrada_023/`. La coincidencia confirma el contenido de la carpeta archivada, no que todos los archivos pertenezcan al mismo proyecto funcional.

La clasificación correcta dentro del snapshot es:
- `scenes/demostraciones/cispph_control_parqueaderos.gd` y `.tscn`: demostración explícita C.I.S.P.P.H., aislada y autónoma.
- `scenes/misiones/terminal_expediciones.gd`: módulo de misión de Ecos del Cosmos, cargado desde `panel_planeta.gd` y coordinado por `principal.gd`.
- `data/misiones/puerta_umbral.json`: datos ficticios de esa misión del videojuego (expedientes/roles/hábitats), no reglas de negocio del proyecto académico.
- La asignación temporal U-01…U-06 de la misión es una adaptación ficticia de una mecánica de control de acceso; no es la lógica académica C.I.S.P.P.H. ni una importación de su sistema.

El registro maestro raíz v1.6 afirma que «Protocolo de Umbral» traduce ideas generales de inspección y registro a un contexto espacial y que no sustituye ni afirma satisfacer el proyecto académico ni copia sus reglas de negocio. También mantiene la escena C.I.S.P.P.H. separada en `scenes/demostraciones/`.

**Separación:** C.I.S.P.P.H. permanece como proyecto académico independiente; solo su demo autónoma se conserva dentro del snapshot como escena demostrativa aislada. La misión y sus JSON son contenido del videojuego. No trasladar al videojuego requisitos, modelos, reglas, datos ni código del producto académico. No borrar los archivos ni el ZIP durante esta auditoría; cualquier segregación física requiere aprobación del PO y preservación de hashes/enlaces.

## 4. Reglas para recuperación futura

1. Clasificar cada módulo como histórico, recuperable, rediseñar, duplicado o ajeno al juego.
2. Antes de recuperar una función, identificar su propósito jugable y su etapa oficial.
3. Separar datos de simulación, UI, geometría, audio, animación y persistencia.
4. Validar afirmaciones científicas: los perfiles planetarios y recetas del archivo se declaran ilustrativos/abstractos.
5. No confundir energía del jugador con metabolismo celular.
6. No confundir catálogo de especies, grupos o huevos con evolución ramificada autónoma.
7. No reactivar la industria, refugios, derrumbes, ecos 3D o construcción solo por existir; evaluar coste, rendimiento y coherencia con el alcance.
8. Mantener C.I.S.P.P.H. separado.

## 5. Estado

La revisión cubre la estructura de los 21 scripts y los 11 JSON del snapshot Entrada 023. No es una revisión línea por línea de cada función ni una ejecución. Los otros ZIP (009, 010 y octubre) solo se inventariaron por su directorio central. El archivo GENESIS queda parcialmente auditado; no se borra ni se modifica.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.46. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.


## Addendum de autoridad del PO — 22-dic-2026

La instrucción vigente del PO establece que GENESIS E020–E023 se conservan como material histórico relacionado con C.I.S.P.P.H. y no como código activo de Ecos del Cosmos. La clasificación anterior de la misión «Expedición: Protocolo de Umbral» como ficción de Ecos y de la demo como C.I.S.P.P.H. se conserva como interpretación del registro maestro v1.6 y del snapshot histórico, pero no autoriza reutilizar ni integrar ninguno de esos módulos en ORIGIN. La demo C.I.S.P.P.H. permanece aislada; cualquier idea narrativa que se quiera rescatar debe reespecificarse desde cero y aprobarse. Ver [AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md](AUDITORIA_ALCANCE_GENESIS_E020_E023_Y_SEPARACION_CISPPH_2026-12-22.md) y Colmena §14.114.
