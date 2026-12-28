<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/RECONCILIACION_PR33_PR38_SPORE_E010V2_Y_PLAN_010A_010B_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 15f81cdea6913066a28ca5c1f54311c7eeaec9fd. Copia preservada sin cambiar su estado de autoridad. -->

# Reconciliación PR #33–#38 — referencias Spore, E010 v2 y plan 010A/010B

**Fecha:** 2026-12-21  
**Alcance:** PR #33–#38, inventario P1/P2, archivo maestro, preparación E010 v2, guion E008 v3, plan 010A/010B y reglas de dirección artística/fuentes.  
**Método:** inspección estática de metadatos, diffs, documentos y comentarios. No se extrajeron ni redistribuyeron activos Spore; no se ejecutó Godot en esta revisión.

## 1. Estado y relaciones

| PR | Alcance | Base → head | Estado |
|---|---|---|---|
| #33 | Inventario y riesgos Spore P1/P2, clean-room, protocolo, ideas y tareas | PR #32 → `chatgpt/spore-archive-analysis-20261217` | Abierto/borrador |
| #34 | Preparación/clasificación E010 v2 y guion E008 v3 | PR #32 → `claude/e010v2-preparacion-20261217` | Abierto/borrador |
| #35 | 010A dirección visual artesanal | rama E010p microbio → `chatgpt/ORIGIN001-010A-direccion-visual-y-experiencia` | Abierto/borrador |
| #36 | 010B materialidad de plastilina para célula | PR #35 → `chatgpt/ORIGIN001-010B-organismo-plastilina` | Abierto/borrador |
| #37 | Archivo maestro verificable Spore P1/P2 | rama `010AB-rebuild-art-direction` → `chatgpt/archivo-maestro-spore-p1-p2` | Abierto/borrador |
| #38 | Investigación de fuentes, dirección artística y plan 010A→010B | `main` SHA `1f4bba70aa49ca4734e99071df4ee1b4797fa24b` → `chatgpt/investigacion-fuentes-aprovechamiento-20261218` | Abierto/borrador |

Todos los PR anteriores siguen sin fusión según los metadatos consultados. No asumir que los cambios documentales o de código están integrados en main.

## 2. PR #33 — inventario P1/P2 y uso clean-room

### 2.1 Conteo reconciliado
El informe #33 registra **49.994 archivos regulares** de P1/P2. El README del archivo maestro #37 registra **50.562 entradas ZIP**, compuestas por 49.994 archivos y 568 directorios. No es contradicción: son unidades de conteo distintas.

Tamaños y hashes de ZIP registrados:
- P1: 515.883.662 bytes comprimidos; 15.413 archivos; SHA-256 `be069f45322bcf296c7b7631cc813dd0a9bda5eca3d15404d9cee90cc61651eb`.
- P2: 359.109.915 bytes comprimidos; 34.581 archivos; SHA-256 `4c53ca9a6a59f9be928b1ede86659a269888838b3ecd4592ea17a9308e987afa`.
- Total descomprimido: 1.837.181.758 bytes.

El inventario identifica rutas/extensiones y riesgos de procedencia. #33 declara que se leyeron tres scripts Python y se inspeccionaron 60 miniaturas, no que se inspeccionaran manualmente los 49.994 archivos. El resto es inventario/clasificación, no revisión visual exhaustiva.

### 2.2 Regla de uso
La aclaración del PO es que los ZIP se entregaron para estudiarlos activamente y aprender cómo resuelven funciones de editor, anatomía, animación, UI, efectos, materiales, menús y cinemáticas. El límite es reconstruir funciones mediante especificaciones y recursos originales, no copiar o redistribuir recursos de Spore/EA.

El protocolo clean-room propone tres niveles:
1. análisis de referencia privado;
2. especificación funcional redactada de forma independiente;
3. reimplementación con arquitectura, nombres, datos, código, geometría, animación y materiales originales.

La propuesta no es asesoría jurídica ni concede derechos sobre los archivos fuente. No se deben subir binarios, modelos, texturas, iconos, scripts, voces, música o efectos de Spore al repositorio público, builds o ZIP sin permiso/licencia independiente verificada.

## 3. PR #37 — qué contiene y qué no contiene el «archivo maestro»

El PR añade solo:
- `docs/archivo-maestro-spore/README.md`;
- `docs/archivo-maestro-spore/resumen-verificacion.json`.

El README declara que los ZIP se enumeraron, que `ZipFile.testzip()` no detectó corrupción y que se generaron dos CSV completos con rutas, extensión, tamaño, CRC32, SHA-256 por archivo y método de compresión. Sin embargo, también declara expresamente que los CSV se generaron en el entorno de trabajo y **no se incorporaron a GitHub**.

El JSON conserva SHA-256 de los ZIP y hashes de los manifiestos CSV:
- P1 manifiesto: `19568650f85e9c56a5f154bf851e6b5e39448a049cb1609bdd07628697eed9e0`.
- P2 manifiesto: `4d348cb339c5052ba3025d53d3365d4154f9e3a13796af31945f5ccbc146db73`.

**Conclusión:** #37 es un índice/resumen verificable, no la transferencia de los CSV ni una copia binaria persistente de P1/P2. Para considerar completo el archivo maestro aún se debe decidir, con autorización del PO, dónde conservar los manifiestos y si se conserva alguna copia binaria privada. No inventar enlaces de descarga ni declarar que los CSV están disponibles en GitHub.

## 4. PR #34 — E010 v2 y E008 v3

### 4.1 E010 v2: alcance acotado, no «Mundo celular» completo
El documento registra una aclaración explícita del PO del 17-dic 16:18: E010 v2 corrige la ampliación acotada del microbio sensorial ya realizada en PR #31; no equivale al alcance completo de «Mundo celular» definido en `ORIGIN_001.md`. Los cinco hábitats, estreses, fuentes de energía, microhábitats, parámetros de sitio y N organismos siguen siendo alcance separado.

Claude clasifica seis observaciones de ChatGPT sobre PR #31:
- corregir texto de deriva por corriente;
- paso fijo para independencia de tasa de fotogramas;
- detección de banda mediante intervalo barrido;
- pruebas de bordes periódicos;
- retirar parámetro sin uso;
- mejorar legibilidad de puntos.

El comentario de Claude en PR #31 informa las correcciones y pruebas headless, incluidas mutaciones detectadas. El mismo comentario declara que la legibilidad en movimiento/teléfono, Moto G54, PC real y validación visual del PO siguen pendientes.

**Límite:** PR #34 es un documento de preparación/clasificación; no contiene código. PR #31 es la rama de implementación acotada y permanece abierta/borrador/no fusionada. Ninguno demuestra aceptación final del PO ni prueba física.

### 4.2 E008 v3
El guion v3 «punto medio» compara v1 de Claude y v2 de ChatGPT: duración aproximada 45 s, dos frases fijas y una opcional, salto siempre disponible, mundo/hábitat real de la partida y «Escucha.» como cierre. El documento declara que «Escucha.» fue aprobado expresamente por el PO; el guion completo no está aprobado ni implementado. El propio v3 solicita que ChatGPT aporte su mitad y que el PO apruebe la versión conjunta.

La revisión independiente #38 mantiene que la narrativa/guion no es definitiva y que deben presentarse opciones antes de cerrar el relato. Por tanto, no tocar `cinematica_inicio.gd` por inferencia.

## 5. PR #35/#36 y #38 — plan secuencial 010A/010B

### 5.1 010A primero
El plan #38 define 010A como sistema global de identidad visual y experiencia: auditoría visual/interacción, biblia visual, biblioteca UI, flujo de menú/partida, carga/transiciones, HUD, cinemática/narrativa y fondos. Sus fases internas 010A.1–010A.6 tienen criterios de salida y no son entradas oficiales nuevas.

El documento dice expresamente que PR #35 y #36 son borradores iniciales, no aceptación final. 010B no se declara iniciada como implementación hasta cerrar 010A con aceptación del PO.

Criterio de cierre 010A:
1. reconciliar la cadena visual/funcional sobre bases actuales;
2. integrar y probar menús, partidas, opciones, pausa, carga, cinemática, microcinemáticas y entrada;
3. resolver cierre de audio y revisar recursos;
4. revisar capturas renderizadas del flujo integrado;
5. entrega reproducible con SHA y pruebas;
6. ejecución del PO en Godot/Windows;
7. aceptación expresa del PO.

CI Linux/headless no demuestra Windows, PC Radeon antiguo ni Moto G54.

### 5.2 010B y numeración oficial
El plan aclara que 010B es una línea interna para anatomía, desarrollo/herencia, editor, materiales, rig/animación y comportamiento. No equivale automáticamente a E011/E012; las relaciones deben contrastarse con el registro maestro ORIGIN vigente, no con el historial GENESIS de octubre. No renumerar ni asignar equivalencias sin decisión del PO.

### 5.3 Dirección artística y sonido
`DIRECCION_ARTISTICA_Y_EXPERIENCIA.md` registra como norte creativo aprobado por el PO una estética artesanal de mundo construido/filmado como stop-motion, con volumen semirrealista y estilización cartoon. No significa «todo de plastilina» ni reducir indiscriminadamente la tasa de fotogramas: la cámara, controles y UI deben seguir respondiendo con precisión; la cadencia escalonada se aplica selectivamente a acciones artísticas.

El PO aprobó el criterio negativo de evitar que pitidos/blips/tonos sintéticos repetitivos dominen la identidad sonora. Se priorizan sonidos orgánicos, naturales, variados y contextuales. Esto no equivale a aprobación de la paleta, mezcla o muestras finales; hace falta escucha real.

### 5.4 Fuentes y licencias
La matriz #38 diferencia licencia del repositorio de licencias de assets, modelos, datos, música y pesos de IA. Candidatos MIT/CC0 (por ejemplo Artificial Evolution, Genesis, Beehave, Hoimar, GODS, herramientas voxel/animación) requieren prueba de versión, dependencias, Compatibility, Android y hardware. Thrive se registra GPL-3.0-or-later y no se incorpora código bajo la licencia actual sin decisión del PO. Varias referencias sin licencia localizada quedan como ideas/estudio, no reutilización de código.

## 6. Riesgos y tareas de reconciliación

1. Mantener P1/P2 como archivo de referencia separado; el archivo maestro de GitHub aún no contiene los manifiestos CSV ni binarios.
2. No confundir «inventariados» con «analizados manualmente»: solo hay muestra de tres scripts/60 miniaturas en #33.
3. Mantener PR #31 como microbio acotado y pendiente de pruebas físicas/aceptación; PR #34 no es una entrega de código.
4. Mantener E008 v3 como propuesta para contraste; solo «Escucha.» está identificado como frase aprobada.
5. Seguir el plan 010A secuencial; #36 es rama borrador/prototipo y no permite declarar 010B iniciada/aceptada.
6. No declarar cierre 010A por CI; requiere flujo integrado, prueba PO y aceptación expresa.
7. No equiparar 010B con E011/E012 sin registro ORIGIN actual.
8. Aplicar la dirección artesanal y el criterio sonoro como norte de diseño, pero no declarar aprobadas todas las decisiones de implementación.
9. Mantener licencias y procedencia por recurso, sin suponer que MIT/CC0 de un repositorio cubre todos sus contenidos.

**Estado:** revisión documental #33–#38 completada en el alcance descrito. No se modificaron ramas originales, no se extrajeron assets protegidos, no se ejecutó Godot y no se declara aceptada 010A/010B/E010 v2.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.83. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
