<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/DISENO_Movimiento_Origen_y_Escala.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 6057419cf3707bb246d55ea66215c5e184411e13. Copia preservada sin cambiar su estado de autoridad. -->

# Movimiento celular, origen de la vida y escala (Entrada 007)

## ¿Agua o superficie? (lo que dice la ciencia)
No está resuelto. Hay dos familias de hipótesis, y ambas necesitan agua:
- **Fumarolas hidrotermales / océano**: reacciones químicas en poros de chimeneas submarinas; es la favorita para el primer metabolismo.
- **Pozas termales y charcos con ciclos de mojado/secado** (el "pequeño charco cálido" de Darwin): los ciclos concentran moléculas y ayudan a formar polímeros.
Lo que sí es consistente: las primeras células eran acuáticas; la vida sobre superficies húmedas (tapetes microbianos, biopelículas) llegó después, pero no se sabe si se originó al mismo tiempo en distintos lugares. El juego lo trata como **escenarios distintos por partida** (océano, fumarola, poza, hielo), no como una línea única.

## Cómo se mueve cada etapa (aproximación para el juego)
| Etapa | Mecanismo | En el juego |
|---|---|---|
| Protocélula | Pasiva: deriva, corrientes, movimiento browniano | Empuje muy débil + agitación aleatoria |
| Bacteria con flagelo | Hélice rotatoria (motor molecular) | Empuje en ondas, el más rápido |
| Bacteria sobre superficie | Pili: se engancha y se tira (motilidad por tirones) | Pendiente (escenarios de superficie) |
| Célula con cilios | Remos coordinados | Empuje suave y estable |
| Ameboide | Pseudópodos y citoesqueleto (eucariotas) | Pendiente (etapa posterior) |
Nota honesta: ahora la célula sin órganos "se arrastra" a pulsos por jugabilidad; científicamente sería casi solo deriva. Se puede hacer más duro después.
Escala: en el mundo microscópico el agua es muy viscosa, no hay inercia (por eso la velocidad responde rápido y se frena al instante).

## Cuerpo blando
La célula se estira al acelerar, se aplasta ligeramente y se dobla al girar con un pequeño rebote. Se hace por código en cualquier dispositivo; si el celular soporta el shader con vértices, la cola también ondula.

## Escala: que no parezca un portaobjetos (pendiente)
Hoy el volumen es una caja (240×140×240) con paredes. Plan: mundo por "fragmentos" que se generan alrededor de la célula con la semilla, sin paredes (el límite lo da solo la niebla), y las moléculas/peligros se repiten por celda. Es la Entrada 007b.

## Historia (propuesta para decidir contigo)
No borrar el motor (universo, partidas, cargas, calidad, protección). Reescribir historia y escenas: el Eco como misterio que la célula no entiende, escenarios variados por partida y cinemáticas nuevas.

---

**Índice central:** [Documento Colmena](COLMENA.md) — mapa de autoridad, estado, versiones y relaciones documentales.
