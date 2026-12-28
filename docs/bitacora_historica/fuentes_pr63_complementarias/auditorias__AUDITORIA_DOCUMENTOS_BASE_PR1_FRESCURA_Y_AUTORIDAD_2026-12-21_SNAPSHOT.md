<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_DOCUMENTOS_BASE_PR1_FRESCURA_Y_AUTORIDAD_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 8a007afc0e4046a673d6c363dc13bcbf2be061e2. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de documentos base PR #1 — frescura, autoridad y relevos

**Fecha:** 2026-12-21  
**Alcance:** punto de entrada, estado, historia, contexto maestro, guía ChatGPT, plan ORIGIN y coordinación; contraste con PR #6, #30, #32 y PR #63.  
**Método:** lectura estática de documentos y metadatos GitHub; no se modificaron los documentos originales.

## 1. Estado de PR #1 y función

PR #1 `Docs: memoria del proyecto y coordinación Claude/ChatGPT` sigue abierto, borrador y no fusionado. Base `main` SHA `13623c480ff8481072703cba899b3a44bd446417`; head `docs/memoria-y-coordinacion` SHA `cce7b07e60b0ab397f04d849dda87ff69e55a15`; 17 commits, 23 archivos.

Es la primera arquitectura documental A–G:
- A Contexto maestro;
- B Estado actual;
- C Historia/bitácora;
- D Ideas;
- E Decisiones;
- F Tareas;
- G Coordinación;
- más contenido científico, recursos y guía breve.

El principio sigue siendo correcto: los documentos tienen funciones distintas; no deben duplicarse ni convertir propuestas en funciones.

## 2. Hallazgos de frescura documental

### `docs/00_INICIO.md`
El punto de entrada establece reglas de veracidad, autoridad del PO, preservación de archivos, revisión de bloqueos y rutinas de inicio/fin. Sigue siendo una buena norma. Sin embargo, remite a `ESTADO.md` como fotografía actual, que quedó congelada el 12-dic-2026; hay que leerlo como registro histórico, no como estado actual.

### `docs/ESTADO.md`
- Encabezado: actualizado 12-dic-2026 tras `13623c4`.
- Describe solo E003–E005 como PR borrador y E006–E014 pendientes.
- Declara como siguiente la E006, y la build #1 como compilación vigente.
- No incorpora la evolución posterior de E006–E010, los PR #18–#62 ni la dirección documental de E010 v2.

**Conclusión:** está materialmente obsoleto como estado vivo. No usar sus tablas para decidir qué está implementado hoy. Su valor es conservar el corte histórico del 12-dic y sus observaciones de ese momento. El estado actual se reconstruye desde PR/commits, Colmena §14 y Trello AUD-001, con distinción entre main y ramas no fusionadas.

### `docs/HISTORIA.md`
Registra GENESIS 023 entradas, EON 012 y ORIGIN 001, la separación de C.I.S.P.P.H. y los criterios de evidencia. La reconstrucción base está fechada 12-dic y describe solo los primeros commits ORIGIN; es una línea histórica inicial, no un historial actualizado hasta 21-dic. Las auditorías posteriores deben añadirse como evidencia complementaria sin sobrescribir ni mezclar la cronología anterior.

### `docs/CONTEXTO_MAESTRO.md`
Conserva pilares estructurales aún vigentes: juego 3D real, continuidad de escalas, ciencia con concesiones declaradas, jugabilidad interrelacionada, rendimiento y sonido como pilar; fija Godot 4.7.2/Compatibility, Moto G54 y Radeon HD 4300/4500; separa C.I.S.P.P.H. El documento es de baja frecuencia de cambio y no debe tratarse como registro de progreso.

### `docs/ORIGIN_001.md`
El plan define 14 entradas, dependencias, criterios de aceptación y builds. Su valor es el contrato de alcance; no acredita que las entradas estén completadas. El propio documento contiene restos de diagramas/cronogramas antiguos (por ejemplo, el paralelismo de E010 contradice sus dependencias tabuladas; el documento dice que vale la tabla). Mantener ese conflicto visible hasta que el PO apruebe una corrección documental.

### `docs/GUIA_CHATGPT.md`
La guía dice que la lectura del repo está comprobada, pero que la escritura de ChatGPT aún no está validada. Esa frase quedó obsoleta por PR #6.

## 3. Evidencia de escritura y coordinación posterior

PR #6 `Prueba controlada de escritura de ChatGPT` sigue abierto/borrador/no fusionado y confirma en el informe de la sesión del 13-dic:
- crear rama `chatgpt/prueba-escritura`;
- subir el archivo de prueba;
- abrir PR en borrador;
- comentar en Issue #2.

El informe delimita correctamente que esa prueba demuestra capacidades de aquella sesión, no de toda la app GitHub ni de todas las sesiones/planes/superficies. El head #1 conserva una frase anterior a esa prueba. PR #32, por su parte, contiene un relevo más reciente del 17-dic y una secuencia obligatoria de documentación → Claude prepara E010 v2 por indicación del PO → el PO declara expresamente el turno de código de ChatGPT.

La actividad actual está alineada con esa secuencia: trabajo documental en rama, sin cambios en `juego/`. PR #63 es la rama documental posterior de Colmena y permanece abierta/borrador/no fusionada.

## 4. Autoridad recomendada al resolver discrepancias

1. **Visión, decisiones y aceptación:** mensajes/decisiones explícitas del PO.
2. **Estado funcional:** código y pruebas del SHA concreto; identificar si es main o rama/PR no fusionado.
3. **Pruebas:** evidencia con actor, equipo, renderer, versión, comando, salida y SHA. CI/headless no sustituye dispositivo real.
4. **Historia:** commits, ZIP y documentos históricos con procedencia.
5. **Propuestas:** PR documentales y archivos de diseño; nunca se elevan a aprobación por el mero hecho de estar escritos.
6. **Resumen operativo actual:** Colmena + Trello AUD-001, sin borrar las fuentes históricas ni sustituirlas por un único documento gigante.

## 5. Recomendaciones sin modificar documentos originales

- Mantener `ESTADO.md` como corte histórico fechado o actualizarlo solo mediante una tarea documental explícita del PO; no corregirlo silenciosamente.
- En el relevo futuro, advertir que `ESTADO.md` es un snapshot del 12-dic y dirigir al lector a Colmena §§14 y a AUD-001 para el estado reconciliado.
- Actualizar la guía ChatGPT solo con aprobación/entrega documental acordada, retirando la afirmación de que la escritura nunca se validó y citando PR #6 como prueba de una sesión concreta.
- Conservar PR #1 y #6 para revisión; no fusionar ni cerrar por inferencia.
- No tratar la finalización de Colmena como permiso para comenzar código; respetar la secuencia PR #32.

**Estado:** auditoría de frescura/autoridad completada en el alcance descrito. Los documentos originales permanecen intactos.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.80. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
