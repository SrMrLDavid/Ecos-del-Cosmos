<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/MATRIZ_CUMPLIMIENTO_ORIGIN001_MAIN_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 586c9edfd341935a310d5925cf1a43b4a9cad37c. Copia preservada sin cambiar su estado de autoridad. -->

# Matriz de cumplimiento del contrato ORIGIN 001 frente a main — 20-dic-2026

**Base inspeccionada:** `main` del repositorio Ecos-del-Cosmos.  
**Fuentes normativas:** `docs/ORIGIN_001.md`, `docs/DISENO_PROTOCELULA.md`, `docs/DISENO_CONTINUIDAD_ESCALAS.md`, `docs/CALIDAD_VISUAL_Y_RENDIMIENTO.md`, `docs/HOJA_DE_RUTA.md`.  
**Evidencia técnica:** auditorías estáticas enlazadas desde Colmena.  
**Alcance:** comparación documental/estática; no se ejecutó Godot.

## 1. Veredicto general

La documentación de ORIGIN 001 define una meta más amplia que lo que contiene actualmente `main`. El código de main es una base EON/ORIGIN reconstruida y jugable de prototipo, no una implementación completa del contrato ORIGIN 001. La cadena de PR #39–#62 intenta cubrir partes importantes, pero permanece en ramas/PR abiertos y #62 tiene un check fallido. No se debe inferir que sus cambios están en main.

## 2. Matriz requisito → evidencia → estado

| Requisito del contrato ORIGIN 001 | Evidencia en main | Estado estático | Referencia |
|---|---|---|---|
| Arranque → aviso → menú | Escenas `aviso`, `carga`, `menu` existen y se construyen por script | Parcial; flujo completo no probado de extremo a extremo | X-002, T-005 |
| Nueva partida con semilla que fija planeta/hábitat | `Partida` guarda semilla; `Universo` busca mundo en galaxia 0 | Parcial; no existe StartContext canónico ni elegibilidad de cinco hábitats | S-001–S-003 |
| Cinemática con zoom continuo de 7 escalas y mismo mundo | `cinematica_inicio.gd` usa secuencia fija y semilla visual constante, con texto en script | No cumple el contrato completo; no se observa vínculo de la secuencia a la misma semilla/contexto de partida. PR #62 tiene fallo en fase orbital | U-006; ver informe CI/PR #55–#63 |
| 5 hábitats alcanzables | JSON contiene cinco perfiles; selector actual alcanza 3/5 en la auditoría documentada (fumarola, poza termal, poza de marea) | No cumple | S-001/S-002; D-002 |
| Atmósfera primordial | Selector exige atmósfera `nitrogeno_oxigeno` | No cumple; contradice el origen prebiótico anóxico | S-002 |
| 5 hábitats con mecánica propia | Los perfiles existen; varias mecánicas son visuales o parciales; estrés es escalar | Parcial/no cumple el contrato de mecánicas independientes | S-009 |
| Energía, mantenimiento, locomoción, reparación y síntesis | `SimCelula` no tiene reserva metabólica general; movimiento no gasta energía | No cumple | S-006 |
| 5 mecanismos de locomoción con coste | JSON tiene deriva, ameboide, cilios y flagelo; no hay pili; simulación aplica empuje parcial para cilios/flagelo | No cumple | S-010 |
| 10 partes con contrapartidas | `partes.json` contiene 6 partes | No cumple | S-010 |
| Dieta por partes: osmotrofia, fagocitosis, fototrofia, quimiolitotrofia | Hay absorción/ingestión simplificadas; fotodetección se confunde con fototrofia en main; no hay metabolismo energético lumínico/mineral | No cumple | S-005/S-006 |
| División con hija autónoma y variación heredable | La simulación crea posiciones de hijas; no instancias con metabolismo/genoma/comportamiento propio | No cumple | S-007 |
| Elegir descendiente y adaptación (3 opciones) | No existe ciclo de descendencia/herencia real en main | No cumple | S-007; decisiones PO PR #32 |
| Lisis con consecuencias de linaje | Lisis restaura al mismo individuo y posición | No cumple | S-008 |
| Sintonía del Eco y cierre de etapa | Pulsos y UI existen; no se ha verificado el contrato completo de tres pulsos/puente | Parcial; requiere prueba funcional y decisión narrativa | S-011; PR #38 |
| N organismos soportados | La escena principal instancia una criatura y representaciones visuales de hijas | No cumple autonomía de N organismos | S-007 |
| Entrada unificada táctil/teclado/mando | Main maneja input directamente en scripts; no hay `Entrada`/detector unificado en main | No cumple el contrato completo | T-005; PR #60 |
| UI adaptable y botón atrás Android | `Pausa` escucha `go_back_requested`; menú y otras pantallas no demuestran navegación universal | Parcial | U-004; T-003 |
| Tres ranuras, exportar/importar, autoguardado y recuperación | `Partida` usa `user://partida.json`, .bak y migración v1→v2; no hay tres ranuras ni export/import | Parcial/no cumple | S-013; PR #60 |
| Audio por hábitat y efectos | Menú y célula usan los mismos OGG globales; no se observa un perfil ambiental por hábitat ni arquitectura Sonido desacoplada | Parcial/no cumple | A-001–A-007; PR #61 |
| Cinemáticas definidas como datos | La secuencia y textos principales están en `cinematica_inicio.gd` | No cumple; la narrativa sigue provisional | U-006 |
| Perfiles de calidad con degradación por FPS | `Ajustes` usa adaptador/móvil/núcleos, no FPS sostenido ni VRAM/RAM | Parcial; no cumple la degradación dinámica por presupuesto | U-001 |
| Bot end-to-end y soak de memoria | Hay pruebas por sistema; no se observó un bot completo de flujo ni sesión larga | No cumple | T-005 |
| Validación PC y Moto g54 | Auditorías de main dicen que no se ha probado esta reconstrucción en Moto g54; CI posterior es Linux/Xvfb | Pendiente | T-006; estado puerta 010A |
| Build Windows/Android y paquete de aceptación | No hay evidencia de builds exportadas y probadas ni ZIP final aceptado | Pendiente | ESTADO_PUERTA_ACEPTACION_010A |

## 3. Diferencia entre documentos y código

- `ORIGIN_001.md` es el contrato de versión: define lo que debe existir al cerrar 001, no una afirmación de que todo ya exista.
- `DISENO_PROTOCELULA.md` define sistemas futuros y marca explícitamente lo que está y lo que falta.
- `DISENO_CONTINUIDAD_ESCALAS.md` incluye correcciones de auditoría: 3/5 hábitats alcanzables y atmósfera de origen incorrecta. Sus secciones de "completo en 001" son objetivo/contrato, no validación de main.
- `CALIDAD_VISUAL_Y_RENDIMIENTO.md` presenta presupuestos provisionales que deben medirse en el dispositivo; no son benchmarks conseguidos.
- `HOJA_DE_RUTA.md` asigna evolución posterior a 003+, pero ORIGIN 001 sí exige un núcleo funcional de protocélula.

## 4. Reconciliación con la cadena de PR 010A

Los PR #39–#62 añaden trabajo que no está en main: UI artesanal, menú/carga, continuidad y cinemática, microcinemáticas, entrada multiplataforma, audio y paquetes de revisión. Deben revisarse en su linaje, no asumir que main representa su estado. PR #61 tuvo CI/capturas renderizadas exitosas en Linux/Xvfb; PR #62 falla en el check de paquete. No existe aceptación del PO.

La distinción 010A/010B es interna al plan de trabajo, no renumeración de entradas oficiales. 010B permanece bloqueada hasta aceptación expresa de 010A.

## 5. Conclusión y uso

Esta matriz no significa que el prototipo no tenga valor: confirma que existe una base procedural, UI, simulación celular, generadores y pruebas útiles. Sirve para no confundir «existe un script», «hay una prueba», «la rama pasa CI» y «la entrada está aceptada».

La próxima fase de auditoría debe cruzar cada requisito con el PR/commit que lo intenta satisfacer, su CI, artefactos y prueba física. No iniciar cambios de código durante esta auditoría; al terminar, entregar al PO una lista priorizada y la puerta exacta desde la que retomar Godot.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.42. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
