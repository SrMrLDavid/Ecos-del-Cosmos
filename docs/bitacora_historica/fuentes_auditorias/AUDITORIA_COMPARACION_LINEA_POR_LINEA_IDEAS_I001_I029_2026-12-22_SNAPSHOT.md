<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_COMPARACION_LINEA_POR_LINEA_IDEAS_I001_I029_2026-12-22.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: ae23a56f8712c167da078544e0037c862b47cabd. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Comparación línea por línea del libro de ideas I-001–I-029 — 22-dic-2026

**Proyecto:** Ecos del Cosmos  
**Fuentes comparadas:** PR #1 (`docs/memoria-y-coordinacion`), PR #14 (`chatgpt/005f-procedural-trazabilidad`), PR #33 (`chatgpt/spore-archive-analysis-20261217`) y PR #63 (ficha I-029).  
**Método:** comparación exacta de filas Markdown con ID I-### en las tres versiones de `docs/IDEAS.md`, más lectura de documentos de decisiones y propuestas relacionados. No se modificaron los originales.

## 1. Resultado exacto de cobertura

| Fuente | Filas encontradas | Cobertura |
|---|---:|---|
| PR #1 | 20 | I-001–I-020 |
| PR #14 | 24 | I-001–I-024 |
| PR #33 | 24 | I-001–I-020 + I-025–I-028 |
| PR #63 | 1 ficha separada | I-029 |

**Hallazgo:** las filas I-001–I-020 son idénticas, carácter por carácter, en las tres versiones comparadas. Las diferencias no están en esas veinte filas, sino en la cobertura añadida:
- I-021–I-024 aparecen en PR #14 y no en PR #1 ni PR #33.
- I-025–I-028 aparecen en PR #33 y no en PR #1 ni PR #14.
- I-029 tiene un documento independiente en PR #63.

La ausencia de I-021–I-024 en PR #33 no significa que el PO las retirara: PR #33 parte de una base distinta. No fusionar las listas por simple concatenación sin preservar su fuente y estado.

## 2. Clasificación de procedencia y estado

### I-001–I-020 — núcleo común

Las veinte filas coinciden exactamente entre PR #1, #14 y #33. Debe conservarse esa equivalencia textual y la procedencia original.

Hallazgos que requieren notas de vigencia:
- **I-010:** la fila dice que la escritura de ChatGPT sigue sin validar. PR #6 documenta una prueba controlada exitosa de escritura documental (crear rama, archivo, PR y comentario) en una sesión concreta. Corrección precisa: la escritura documental sí fue demostrada en ese alcance; eso no valida escritura de código ni garantiza toda sesión/instalación/superficie.
- **I-014:** enlaza `CONTENIDO_CIENTIFICO.md`, que no está en main; se conserva en las ramas PR #1/#14/#33. Las auditorías posteriores organizan CC-01–CC-55, pero no equivalen a validación científica final.
- **I-019:** el concepto de editor está aprobado por D-23 (13-dic), pero la formulación inicial de libertad completa fue refinada por la decisión del PO del 16-dic: libertad guiada por historia/herencia, variaciones automáticas y elección orientada por el jugador, desbloqueo tras la primera división, compatibilidad y costes. No presentar el editor como implementación ni como diseño de interacción cerrado.
- **I-020:** Thrive y Artificial Evolution aparecen como referencias de estudio; no autorizan copiar código ni fijan la licencia del juego.

### I-021–I-024 — solo PR #14

- **I-021:** catástrofes naturales de distinta escala, percibidas de acuerdo con la etapa; dirección futura aceptada, no implementada ni asignada a entrada oficial.
- **I-022:** extensión futura a fenómenos estelares/galácticos/cosmológicos; visión aceptada, sin etapa ni mecánica definida.
- **I-023:** especies inteligentes/sapientes, grupos, herramientas, refugios, tecnología y exploración espacial; visión de largo plazo, vocabulario y progresión pendientes.
- **I-024:** registrar en GitHub ideas, investigaciones, búsquedas, cambios, pruebas y decisiones con procedencia y enlaces; directriz aprobada, procedimiento iniciado.

Estas cuatro filas deben recuperarse como contenido único de PR #14 y enlazarse desde Colmena; no deben darse por descartadas por no aparecer en PR #33.

### I-025–I-028 — solo PR #33

- **I-025:** editor anatómico por rasgos/conectores; propuesta clean-room derivada del análisis de referencias.
- **I-026:** generador paramétrico de apéndices por curvas, perfiles y LOD; propuesta, sin copiar ConvertMuscle.py ni datos .mcl.
- **I-027:** recetas reutilizables de efectos originales con límites de calidad; propuesta.
- **I-028:** catálogo visual de descubrimientos/recursos; propuesta.

Estas cuatro filas son propuestas de diseño derivadas del estudio de referencias; no son decisiones aprobadas del PO ni funcionalidades existentes. I-028 menciona I-023 como relación, pero eso no convierte la fila I-023 en parte de PR #33.

### I-029 — PR #63

La ficha independiente propone un menú/carga como ventana viva al universo, con recorrido multiescala y sucesos procedurales. Sigue pendiente de diseño/prototipo y decisión de implementación; distinguir eventos decorativos de cambios persistentes del universo. No copiar la composición, cámara o recursos de Spore.

## 3. Cruce con documentos de decisiones

### 3.1 D-20 e I-010: prueba de escritura

`DECISIONES.md` de PR #1 conserva D-20 como «pendiente de ejecución» y la fila I-010 indica que la escritura de ChatGPT sigue sin validar. Ambas frases quedaron desactualizadas tras PR #6, que documentó la prueba controlada de escritura documental. `COORDINACION.md` también describe la prueba como hecha.

**Corrección semántica necesaria:** escritura documental controlada demostrada en una sesión concreta; escritura de código y permisos generales no inferidos. Conservar D-20/I-010 originales como fotografía histórica y añadir nota de evidencia posterior, no reescribir la procedencia.

### 3.2 D-23 e I-019: editor de criatura

`DECISIONES.md` registra que el PO aprobó el concepto y la opción A el 13-dic: editor como Entrada 012 y renumeración de Integración/Validación a 013/014. `DISENO_EDITOR_CRIATURA.md` documenta la propuesta, pero conserva detalles que fueron refinados el 16-dic.

`DECISIONES_DEL_PO.md` (PR #33) establece la versión refinada: libertad guiada por historia/herencia, variaciones automáticas, selección orientada por el jugador, piezas condicionadas por linaje/condiciones y desbloqueo tras la primera división. Esa decisión posterior matiza la experiencia, no elimina el concepto aprobado.

La divergencia 13 vs 14 entradas entre main y la rama histórica queda registrada en el informe de refresco de Colmena del 22-dic. No fusionar PR #1 ni cambiar main por inferencia.

### 3.3 Decisiones D-01–D-08

`DECISIONES.md` indica que D-01–D-08 se sembraron desde auditoría/arquitectura y que su aprobación explícita individual está pendiente de comprobar. No elevarlas a decisiones explícitas del PO solo porque estén en la tabla. D-09/D-10 y las posteriores con procedencia expresa sí tienen atribución declarada.

### 3.4 D-19 y relevo de responsabilidades

D-19 registra la distribución inicial (Claude implementa; ChatGPT investiga/revisa; PO prioriza/prueba/aprueba). Documentos y decisiones posteriores modifican esa asignación temporal y el turno de código. D-19 debe conservarse como regla histórica del 13-dic, no utilizarse aisladamente como reparto actual.

## 4. Índice de fuentes y archivos

- PR #1: `docs/IDEAS.md`, `docs/DECISIONES.md`, `docs/DISENO_EDITOR_CRIATURA.md`, `docs/CONTENIDO_CIENTIFICO.md`, `docs/COORDINACION.md`.
- PR #14: `docs/IDEAS.md` con I-021–I-024, `docs/propuestas/005F-sistema-procedural-y-presupuesto-de-rendimiento.md`, `docs/reportes/2026-12-14_bitacora-trazabilidad-investigacion-005A-005F.md`.
- PR #33: `docs/IDEAS.md` con I-025–I-028, `docs/DECISIONES_DEL_PO.md`, nueve propuestas y cuatro informes bajo `docs/propuestas/` y `docs/reportes/`.
- PR #63: `docs/ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md`.

Los documentos se conservan en sus ramas originales. El mapa central debe enlazar las fuentes y describir estado/autoridad; no necesita duplicar todo su contenido.

## 5. Acciones pendientes

1. Añadir enlaces directos desde Colmena a cada fuente primaria y a los directorios de propuestas/informes.
2. Actualizar las notas de frescura de D-20/I-010 con PR #6 como evidencia acotada.
3. Mantener I-021–I-024 visibles desde PR #14 e I-025–I-028 desde PR #33.
4. Reconciliar las propuestas R0–R6, editor, audio, arte y narrativa con las decisiones posteriores del PO.
5. Mantener I-029 como propuesta hasta que el PO apruebe diseño/implementación.
6. No crear `IDEAS.md` canónico que reemplace las fuentes; si el PO lo desea, construir un índice derivado con enlaces, variantes y procedencia.

**Estado al 22-dic-2026:** comparación exacta de filas completada para I-001–I-020 y cobertura I-021–I-029 reconstruida. La reconciliación semántica/decisional de todas las fichas y sus dependencias continúa abierta en AUD-050. No se modificaron las fuentes originales ni main.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.109. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
