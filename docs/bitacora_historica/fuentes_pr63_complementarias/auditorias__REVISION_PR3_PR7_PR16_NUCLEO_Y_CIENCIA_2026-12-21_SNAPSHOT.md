<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/REVISION_PR3_PR7_PR16_NUCLEO_Y_CIENCIA_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: f11978f7d448799c09838f6297d1e6f27318ab35. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión PR #3, #7 y #16 — núcleo ORIGIN y validación científica

**Fecha:** 2026-12-21  
**Alcance:** metadatos, cambios de núcleo E003 y alcance de los informes científicos R-01/R-02/R-03/R-05/R-08.  
**Método:** inspección estática de GitHub y documentos; no se ejecutó Godot ni se repitió investigación científica externa en esta revisión.

## 1. Estado y relaciones

- **PR #3 — E003 Núcleo:** abierto/borrador/no fusionado. Base `main` SHA `13623c480ff8481072703cba899b3a44bd446417`; head `claude/origin001-e003` SHA `ad509edc750793ada320c7b533c9a543ccf0956e`. 2 commits, 18 archivos.
- **PR #7 — revisión científica/técnica ChatGPT:** abierto/borrador/no fusionado. Base `docs/memoria-y-coordinacion` SHA `f6f05fd7f42a03e065b4fab6525f343624ad28e8`; head `chatgpt/revision-ciencia-tecnica` SHA `1b65aa7ce8360ebab65bbce8b12d3897789a0b25`. Un informe, 339 adiciones; solo documentación.
- **PR #16 — R-08 componentes fundamentales del universo:** abierto/borrador/no fusionado. Base `docs/memoria-y-coordinacion` SHA `8f6cffa3c86a1a99498eef06afd70448988a83af`; head `chatgpt/R-08-componentes-universo` SHA `f4cc3414a8326cdf7e144f338d64c0973a80c1e0`. 6 commits, 3 archivos; documentación científica.
- PR #4 parte del head de #3. #5 continúa sobre #4. La cadena de código #3→#4→#5→#18→#19→#20→#31 permanece apilada y sin integración automática.

## 2. PR #3 — núcleo de ORIGIN 001

### Componentes incorporados
- `Eventos`: bus de suscripción/emisión, deduplicación, límite de receptores, cancelación durante emisión, limpieza de receptores liberados y registro selectivo.
- `Registro`: anillo de memoria de capacidad limitada, limpieza/truncado de mensajes, volcado a disco, detección de cierre anormal y archivo de sesión anterior.
- `Escala`: conversiones entre unidades de juego y metros, textos de longitud/duración y valores de emergencia para etapa desconocida.
- `Etapas`: tabla de progresión, escena para etapas jugables y validación de coherencia.
- Integración en `Cargador`: inicio de sesión, volcado periódico, eventos de cambio de escena y registro al pasar la aplicación a segundo plano/cerrar.
- `Version`: lectura de versión/build.
- Integración con pausa, menú, cinemática y partida.

### Pruebas y límites
La descripción del PR declara suites headless con cero fallos, captura renderizada por llvmpipe y no prueba de Moto G54, PC real, audio ni cierre limpio con ventana real. La prueba de núcleo comprueba anillo, eventos, conversiones, etapas, recuperación de copia y eventos de guardado/carga.

**Precaución de prueba:** `prueba_nucleo.gd` guarda los archivos reales de `Partida.RUTA`/`RUTA_COPIA` en memoria, los modifica para sus escenarios y los restaura al final. El comentario dice que los respalda/restaura; si el proceso se interrumpe antes de completar la limpieza, esa restauración final no ocurre. Conviene que las futuras pruebas de persistencia/núcleo usen una carpeta aislada, como ya hace `prueba_persistencia.gd` de E005, en vez de depender de restauración al final.

### Conclusión
La separación Eventos/Registro/Escala/Etapas es una base estructural de ORIGIN, pero la prueba headless no valida el ciclo de vida de Android ni cierre real. Priorizar aislamiento de datos de prueba y pruebas físicas de segundo plano/cierre antes de afirmar robustez móvil.

## 3. PR #7 — informe de revisión científica/técnica

El PR contiene un informe documental de 339 líneas que agrupa revisión de:
- R-01: protocélula y origen de la vida.
- R-02: atmósfera primitiva y selección de hábitat.
- R-03: lectura del código de núcleo/célula.
- R-05: documentos de diseño y contradicciones.

El informe propone distinguir evidencia, hipótesis, extrapolación y ficción, revisar la atmósfera inicial y los cinco hábitats, y alinear las mecánicas con una biología plausible. No cambia `juego/`, no ejecuta Godot y declara que no verifica todas las fuentes citadas. Las conclusiones son insumo de revisión, no decisiones aprobadas por el PR.

El análisis posterior de Claude en PR #29 declara que leyó propuestas de varios PR, pero también reconoce límites: no verificó bibliografía, el análisis de herencia se basó en historial Git y no en comparación línea a línea, y no jugó una sesión nueva. Esos límites deben acompañar cualquier conclusión heredada de esta primera revisión.

## 4. PR #16 — R-08, tres componentes cosmológicos

El alcance está limitado a CC-01 materia ordinaria/bariónica, CC-02 materia oscura y CC-03 energía oscura. El informe declara que:
- el ~4.9/26.5/68.5 % corresponde a densidades aproximadas del modelo plano base ΛCDM de Planck 2018, no a porcentajes de volumen;
- la materia bariónica incluye gas y plasma difuso, no solo estrellas/planetas;
- la materia oscura se infiere por efectos gravitatorios y lentes; no se presenta como imagen directa ni como partícula identificada;
- la sonificación de datos no es sonido propagándose por el vacío;
- la energía oscura se vincula a la expansión acelerada y su naturaleza sigue sin identificarse;
- los resultados DESI DR2 y búsquedas de 2026 se describen como dependientes del conjunto de datos y no como descubrimiento confirmado.

El PR indica expresamente que el resto de `CONTENIDO_CIENTIFICO.md` no queda validado por R-08. No se debe generalizar la revisión de CC-01–CC-03 a todo el documento científico.

### Límite de esta auditoría
Se leyó el informe y el alcance de los cambios, pero no se reabrieron las fuentes originales ni se reprodujeron las consultas científicas en esta pasada. Por tanto, esta sección registra lo que afirma el PR, no una nueva verificación independiente de los hallazgos cosmológicos.

## 5. Estado y tareas que no deben confundirse

1. PR #3 es código de núcleo; PR #7 y #16 son documentos de investigación.
2. Ninguno está fusionado; los resultados de CI/headless descritos no equivalen a pruebas en hardware real ni aceptación PO.
3. R-08 valida exclusivamente CC-01 a CC-03; otras secciones científicas mantienen sus estados previos.
4. Las clasificaciones [E]/[H]/[X]/[F] y las decisiones de diseño deben conservar su autoridad y no convertirse en hechos científicos por aparecer en una propuesta.
5. Revisar la seguridad de los tests que tocan `user://partida.*`; preferir carpetas temporales aisladas.

**Estado:** revisión estática completada en el alcance descrito. No es validación científica independiente, ejecución Godot ni aceptación PO.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.79. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
