# Grafo micelial documental — Ecos del Cosmos

**Propósito:** representar la memoria del proyecto como una red con múltiples raíces, conexiones laterales y destinos compartidos. No es un árbol jerárquico ni una lista plana de documentos.

**Corte de esta representación:** 29-dic-2026.  
**Naturaleza:** modelo de navegación, procedencia y autoridad documental. No cambia el canon, no certifica implementación y no sustituye la revisión de fuentes.

## 1. Por qué un grafo micelial

La analogía del micelio describe mejor la estructura documental que un árbol convencional:

- Hay varias raíces: concepto temprano, Documento Maestro 1.0, Registro Maestro v1.6, seis consolidaciones de conversación, repositorios de referencia, PR, ZIP, pruebas y decisiones del PO.
- Una misma raíz puede alimentar varios temas; un tema puede depender de varias fuentes.
- Los documentos especializados se conectan entre sí: cronología con prototipos, biología con evolución, cinemática con física, Spore con licencias y capacidades, y aceptación con pruebas.
- La red tiene conexiones laterales y retornos. Una matriz puede señalar un conflicto que obliga a volver a una fuente; una prueba puede corregir el estado de un documento; una decisión posterior puede cambiar la vigencia sin borrar la historia.
- Colmena es el punto de orientación, no el lugar donde se copia todo el contenido.

La comparación con el micelio es un modelo de organización, no una afirmación biológica ni una jerarquía de autoridad.

## 2. Vista general de la red

El siguiente mapa muestra las capas y sus conexiones principales. Las flechas no indican que un documento sea automáticamente más verdadero que otro: expresan procedencia, clasificación, referencia, evidencia o seguimiento.

```mermaid
flowchart LR
  subgraph ROOTS["Raíces — fuentes y repositorios"]
    SRC["Fuente adjunta compuesta<br/>SHA 3ce53c…"]
    P1["Parte 1"]
    P2["Parte 2"]
    P3["Parte 3"]
    P4["Parte 4"]
    P5["Parte 5"]
    P6["Parte 6"]
    M10["Concepto / Documento Maestro 1.0"]
    M16["Registro Maestro v1.6"]
    SP["Repositorio privado de referencias Spore"]
    CIS["Contexto C.I.S.P.P.H. del archivo"]
  end

  subgraph PRES["Preservación y procedencia"]
    ANN["Anexos 01–14<br/>texto en Registro v1.6"]
    SNAP["Snapshots PR #1 / #14 / #33 / #63"]
    ZIP["ZIP, binarios, LFS y paquetes<br/>integridad por verificar según archivo"]
    CISSEP["CISPPH_SEPARADO.md<br/>frontera, no transferencia"]
    SPIDX["Índices y estudios Spore<br/>en docs/referencias/spore"]
  end

  subgraph SYN["Síntesis y navegación"]
    R46["Reconstrucción 46<br/>Partes 1–2: temas y prototipos"]
    R47["Reconstrucción 47<br/>cronología y linajes"]
    R48["Reconstrucción 48<br/>biología y ecología"]
    R49["Reconstrucción 49<br/>Spore, microhábitats y controles"]
    R50["Reconstrucción 50<br/>010A, pruebas y cinemática"]
    R51["Reconstrucción 51<br/>cosmología, arquitectura y lotes"]
    R52["Reconstrucción 52<br/>matriz transversal y autoridad"]
    R53["Reconstrucción 53<br/>índice granular de temas"]
    MAP["MAPA_SEIS_CONSOLIDACIONES"]
    README["README del expediente histórico"]
    HIVE["COLMENA.md"]
    MIC["Este grafo micelial"]
  end

  subgraph AUTH["Autoridad y estados"]
    PO["Decisiones explícitas del PO"]
    DEC["Matrices de vigencia y conflictos<br/>Recon 39 / 42 / 52"]
    BOUND["Separación entre proyectos"]
  end

  subgraph LIVE["Repositorios, runtime y evidencia"]
    MAIN["Repositorio Ecos — main"]
    GAME["main/juego — estado real del runtime"]
    PR69["PR #69 — rama documental<br/>abierta / draft / divergente"]
    PR68["PR #68 — lotes de capacidades<br/>fuera del runtime"]
    CI["CI y pruebas automatizadas<br/>asociadas a SHA concretos"]
    MAN["Prueba manual / visual / auditiva"]
    ACCEPT["Aceptación expresa 010A<br/>puerta previa a 010B"]
  end

  subgraph WORK["Seguimiento"]
    BIT["Trello BIT-001"]
    TASK["Auditorías y tareas relacionadas"]
  end

  SRC --> P1
  SRC --> P2
  SRC --> P3
  SRC --> P4
  SRC --> P5
  SRC --> P6
  SRC --> CIS
  CIS --> CISSEP
  CISSEP -. "mantener separado" .-> BOUND

  M16 --> ANN
  M10 --> R46
  M10 --> R53
  M16 --> R47
  ANN --> R46
  ANN --> R48
  SNAP --> R47
  SNAP --> R48
  SNAP --> R50
  SP --> SPIDX
  SPIDX --> R49
  SPIDX --> R51
  ZIP --> R47
  ZIP --> R50

  P1 --> R46
  P2 --> R46
  P1 --> R47
  P2 --> R47
  P3 --> R48
  P4 --> R49
  P5 --> R50
  P6 --> R51

  R46 --> R52
  R47 --> R52
  R48 --> R52
  R49 --> R52
  R50 --> R52
  R51 --> R52
  R46 --> R53
  R47 --> R53
  R48 --> R53
  R49 --> R53
  R50 --> R53
  R51 --> R53
  R52 --> R53

  R52 --> MAP
  R53 --> MAP
  R52 --> README
  R53 --> README
  R53 --> HIVE
  R52 --> HIVE
  MAP --> HIVE
  README --> HIVE
  HIVE --> MIC

  PO --> DEC
  DEC --> R52
  DEC --> R53
  PO --> ACCEPT
  MAIN --> GAME
  GAME --> CI
  GAME --> MAN
  CI -. "no sustituye" .-> ACCEPT
  MAN --> ACCEPT
  PR68 -. "sin integración validada" .-> GAME
  PR69 --> R46
  PR69 --> R53
  PR69 --> HIVE
  PR69 --> MIC
  BIT --> PR69
  BIT --> TASK
  HIVE --> BIT
```

## 3. Capas y tipos de nodo

| Código | Tipo de nodo | Qué representa | Ejemplos |
|---|---|---|---|
| SRC | Fuente primaria | Material de origen, sin editar | Fuente adjunta, concepto temprano |
| HIST | Fuente histórica versionada | Registro o documento con fecha/corte propio | Documento Maestro 1.0, Registro v1.6 |
| SNAP | Snapshot | Copia preservada de una rama, PR o documento | Snapshots PR #1/#14/#33/#63 |
| ANN | Anexo | Contenido histórico anexo a un registro | Anexos 01–14 |
| TOP | Tema | Área semántica que atraviesa más de una fuente | Ecología, audio, cosmología, Spore |
| DOC | Documento derivado | Reconstrucción, matriz, informe o índice | Reconstrucciones 46–53 |
| AUTH | Autoridad/decisión | Instrucción vigente, decisión histórica o asunto pendiente | Decisión del PO, matriz de vigencia |
| REPO | Repositorio | Límite de propiedad y estado del contenido | Ecos, Spore privado, C.I.S.P.P.H. |
| BR / PR | Rama o pull request | Línea de cambios con base y HEAD concretos | main, PR #68, PR #69 |
| RUN | Evidencia de ejecución | Prueba asociada a una versión concreta | CI, logs, artefactos |
| TEST | Validación humana | Revisión física, visual o auditiva | Prueba del PO |
| TASK | Trabajo | Seguimiento y criterios de cierre | BIT-001, A-001–A-009 |

## 4. Tipos de conexión

Una arista siempre debe expresar una relación concreta. No se debe usar una flecha genérica cuando la relación pueda confundirse con autoridad, aprobación o integración.

| Relación | Significado | Ejemplo |
|---|---|---|
| `deriva_de` | Un documento fue elaborado a partir de una fuente | Reconstrucción 48 deriva de la parte 3 |
| `preserva` | Conserva texto, estructura o metadatos de una fuente | Registro v1.6 preserva el cuerpo textual de anexos |
| `indexa` | Permite localizar otros nodos, sin sustituirlos | Reconstrucción 53 indexa temas y destinos |
| `reconcilia` | Contrasta varias fuentes y registra diferencias | Reconstrucción 52 reconcilia 46–51 y otras fuentes |
| `cita` | Señala una fuente de apoyo | Un informe cita CC o un ZIP |
| `corrobora` | Una evidencia apoya una afirmación delimitada | Un test geométrico corrobora una condición de colisión |
| `contradice` | Dos fuentes o estados no coinciden | Una instrucción posterior contradice una propuesta histórica |
| `supersede` | Un estado posterior reemplaza la vigencia de otro, sin borrar su historia | Una decisión posterior del PO |
| `implementa` | Un archivo/cambio materializa un requisito o diseño | Un script de main implementa una función |
| `prueba` | Una prueba examina un SHA, sistema o comportamiento | CI prueba un commit concreto |
| `acepta` | El PO acepta explícitamente un entregable | Aceptación de 010A |
| `pertenece_a` | Un nodo reside en un repo, rama o expediente | PR #69 pertenece al repo Ecos |
| `sigue` | Una tarjeta da seguimiento a un elemento | BIT-001 sigue PR #69 |
| `separa_de` | Impide transferencia o mezcla entre proyectos | CISPPH_SEPARADO separa C.I.S.P.P.H. de Ecos |

Las relaciones deben ser direccionales y, cuando sea posible, incluir fecha/corte, ruta, SHA de archivo, commit, URL o evidencia que permita repetir la comprobación.

## 5. Autoridad: cómo evitar que el grafo mezcle historia con canon

La red tiene conexiones múltiples, pero no todas las conexiones tienen la misma autoridad. La lectura debe aplicar estas reglas:

1. **Visión, prioridades, canon y aceptación:** prevalece la instrucción explícita más reciente del PO. Una propuesta de un agente o una reconstrucción histórica no la sustituye.
2. **Hechos históricos:** la fuente original y los registros versionados determinan qué se dijo o existía en ese momento. Una decisión posterior puede cambiar la vigencia, no borrar el hecho histórico.
3. **Estado actual del juego:** se comprueba en el commit y árbol de la rama correspondiente, principalmente main. Una rama de PR no equivale a integración.
4. **Pruebas:** cada resultado pertenece al SHA, configuración y entorno que realmente se probó. Un CI verde no demuestra por sí mismo calidad visual, escucha humana, prueba física ni aceptación.
5. **Archivos y hashes:** “texto conservado”, “archivo independiente recuperado” y “hash binario verificado” son estados distintos.
6. **Referencias externas:** Spore es un repositorio de estudio separado; sus assets/código no se copian al juego por aparecer en un índice. C.I.S.P.P.H. se mantiene como proyecto académico independiente.
7. **Números:** Entrada, subentrega, build, DB, PR y versión documental son identificadores de capas distintas. No se deduce una relación por coincidencia numérica.

## 6. Estados independientes, no una única etiqueta

Para evitar estados ambiguos, cada nodo puede llevar varios ejes simultáneos:

| Eje | Estados recomendados |
|---|---|
| Cobertura del tema | sin localizar / localizado / mapeado / revisado / con huecos |
| Integridad de fuente | citado / texto preservado / archivo recuperado / hash verificado |
| Autoridad | propuesta / decisión histórica / decisión vigente PO / conflicto abierto |
| Implementación | conceptual / prototipo / rama PR / integrado en main / runtime comprobado |
| Evidencia | no probado / revisión estática / CI / prueba manual / aceptación PO |
| Licencia | desconocida / pendiente / compatible verificada / no reutilizable |

Un documento puede estar **mapeado** y tener **texto preservado**, pero carecer del **archivo binario**; una función puede estar en una **rama PR** sin estar **integrada**; una prueba CI puede pasar sin tener **aceptación del PO**. Esos estados no se deben reducir a “hecho”.

## 7. Cómo recorrer la red sin perderse

- **Para localizar un tema:** empezar por [Reconstrucción 53 — índice granular](reconstrucciones/53_INDICE_GRANULAR_COBERTURA_TEMAS_FUENTE_Y_DESTINOS.md), que conduce desde la familia temática hasta sus documentos.
- **Para saber qué versión/decisión manda:** consultar [Reconstrucción 52 — matriz transversal](reconstrucciones/52_MATRIZ_TRANSVERSAL_COBERTURA_AUTORIDAD_CONTRADICCIONES_Y_PENDIENTES.md) y, para vigencia de ideas, [Reconstrucción 42](reconstrucciones/42_RECONCILIACION_VIGENCIA_IDEAS_I001_I032_2026-12-29.md).
- **Para volver a la procedencia:** abrir la reconstrucción correspondiente y seguir sus referencias a la parte original, Registro Maestro, PR, ZIP o snapshot.
- **Para saber si existe en el juego:** verificar la ruta y el SHA de main; no usar la presencia en un documento como evidencia de runtime.
- **Para saber si funciona:** revisar la prueba asociada al mismo SHA y distinguir CI de validación visual, auditiva, física y aceptación del PO.
- **Para saber qué sigue:** consultar BIT-001 y las tarjetas de auditoría; Trello sigue trabajo, pero la documentación y las pruebas viven en GitHub.

## 8. Corte verificable de la red documental

En la consulta del 29-dic-2026:

- El Documento Maestro 1.0 tiene 25 secciones y cada una quedó cruzada con destinos en Reconstrucción 53. Las seis consolidaciones independientes están representadas por las Reconstrucciones 46–51; la Reconstrucción 52 ofrece la matriz transversal y la 53 también indexa sus temas por fuente y destino.
- La Colmena enlaza 46–52. **Se detectó que no enlazaba explícitamente la Reconstrucción 53**, aunque 52 ya la cita y el archivo existe. Esta omisión de navegación se corrige junto con este documento.
- El README histórico y el Mapa de las seis consolidaciones también tenían la matriz 52, pero no una entrada directa a la 53.
- La fuente adjunta está registrada con SHA-256 `3ce53c2e8679eae7832e79f12d838931a7e4bffb1dcd611af89f192c1a002f9c`; el archivo bruto exacto todavía no está replicado dentro del repositorio.
- La sección inicial C.I.S.P.P.H. queda documentada únicamente para mantener la frontera de proyectos; no se incorpora como requisito, sistema ni contenido del videojuego.
- [PR #69](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/69) permanecía abierta, en borrador, sin fusionar y divergente respecto de `main` en la consulta del 29-dic-2026. El HEAD, número de commits, archivos cambiados y diferencia con `main` son datos volátiles; la PR enlazada es la fuente viva para esos metadatos.
- Después de detectar la omisión de navegación, se añadieron enlaces explícitos al índice 53 y a este grafo desde Colmena, el README histórico, el mapa de seis consolidaciones y el inventario de recuperación.
- BIT-001 continúa en progreso. Esta representación mejora la navegación y hace explícitas las relaciones, pero no cierra las verificaciones de archivos, hashes, fuentes científicas, licencias, PR/artefactos ni aceptación manual.

## 9. Reglas para mantener vivo el grafo

1. Crear nodos nuevos solo para fuentes, temas, decisiones, artefactos, evidencias o tareas que tengan identidad propia.
2. No crear documentos duplicados cuando un enlace o una fila de matriz resuelve la navegación.
3. Añadir procedencia y destino al crear una reconstrucción; añadir también la relación inversa desde el índice correspondiente.
4. Cuando una fuente cambie, crear una nueva versión/corte o registrar el cambio; no reescribir la historia anterior.
5. Cuando se detecte contradicción, registrar ambas fuentes, la autoridad aplicable y el motivo de resolución; no borrar la versión discrepante.
6. Mantener C.I.S.P.P.H. y Spore dentro de sus fronteras documentales y de licencia.
7. Revisar Colmena, README, Mapa 52/53 y Trello BIT-001 en el mismo ciclo de actualización.
8. No marcar BIT-001 como terminado por el número de documentos creados. Exigir verificación y evidencia para cada puerta que aplique.

## 10. Documentos de entrada

- [Colmena](../COLMENA.md) — índice principal del proyecto.
- [README histórico](README.md) — puerta de entrada al expediente.
- [Mapa de las seis consolidaciones](MAPA_SEIS_CONSOLIDACIONES.md) — procedencia de las partes 1–6.
- [Recuperación y grafo documental](RECUPERACION_Y_GRAFO_DOCUMENTAL.md) — inventario de fuentes, repositorios y huecos.
- [Reconstrucción 52](reconstrucciones/52_MATRIZ_TRANSVERSAL_COBERTURA_AUTORIDAD_CONTRADICCIONES_Y_PENDIENTES.md) — autoridad, conflictos y cobertura.
- [Reconstrucción 53](reconstrucciones/53_INDICE_GRANULAR_COBERTURA_TEMAS_FUENTE_Y_DESTINOS.md) — localización de temas y destinos especializados.
- [Matriz de fronteras entre repositorios](../auditorias/MATRIZ_FRONTERAS_REPOSITORIOS_ECOS_SPORE_CISPPH_2026-12-29.md) — custodia y relaciones permitidas entre Ecos, Spore privado y C.I.S.P.P.H.
