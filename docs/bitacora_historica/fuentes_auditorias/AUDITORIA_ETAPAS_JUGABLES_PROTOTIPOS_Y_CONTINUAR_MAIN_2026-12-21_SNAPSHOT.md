<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_ETAPAS_JUGABLES_PROTOTIPOS_Y_CONTINUAR_MAIN_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 3503864e671b187b991d176e9245035603cb90d6. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de etapas jugables, prototipos aislados y reanudación en main

**Fecha:** 21-dic-2026  
**Base:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Archivos:** `juego/scripts/nucleo/etapas.gd`, `partida.gd`, `menu.gd`, `etapas/celula/escena_celula.gd`, `vista/planeta_lab.gd`, `etapas/superficie/mundo_jugable.gd`, escenas `origen.tscn`, `planeta_lab.tscn`, `juego.tscn`, `inicio.tscn`; `docs/ORIGIN_001.md`.  
**Método:** inspección estática de rutas y estados; no se ejecutó Godot.

## 1. Resultado ejecutivo

El prototipo integrado en el flujo normal de main tiene **una sola etapa jugable: Protocélula**. `Etapas.LISTA` enumera seis etapas, pero marca Procariota, Eucariota, Colonia multicelular, Animal pequeño y Criatura como `planeada`, sin escena asignada.

Hay una escena 3D de superficie planetaria (`juego.tscn` + `mundo_jugable.gd`) que contiene movimiento sobre un planeta, gravedad radial, ciclo día/noche, lunas y tres balizas del Eco. El propio encabezado la identifica como Entrada 003. Sin embargo:
- no aparece como fila/escena de ninguna etapa en `Etapas.LISTA`;
- no es el destino de «Nueva partida» ni de «Continuar»;
- no es lo que abre el botón «Laboratorio de planetas» (este abre `planeta_lab.tscn`, un visor 3D de planetas).

Es un prototipo aislado valioso, no una etapa integrada demostrada en el flujo actual.

## 2. Etapas que main declara

`Etapas.LISTA` contiene:
| ID | Estado | Escena |
|---|---|---|
| `protocelula` | jugable | `res://escenas/origen.tscn` |
| `procariota` | planeada | vacía |
| `eucariota` | planeada | vacía |
| `colonia` | planeada | vacía |
| `animal` | planeada | vacía |
| `criatura` | planeada | vacía |

Las funciones `indice()`, `datos()`, `siguiente()` y `jugable()` son utilidades del catálogo. No existe en el flujo actual una llamada que use `Etapas.siguiente()` para cambiar de etapa al completar Protocélula.

En `escena_celula.gd`, cuando la fase queda `completo`, el juego añade `"protocelula"` a `Partida.completadas`, guarda y muestra el panel final. El panel permite «Seguir nadando» o «Volver al menú»; no abre la etapa Procariota. El propio texto del panel indica que las etapas posteriores se construirán en entradas futuras.

## 3. La experiencia 3D de superficie es un prototipo separado

`juego/escenas/juego.tscn` apunta a `scripts/etapas/superficie/mundo_jugable.gd`. El script crea:
- planeta con terreno procedural y gravedad hacia el centro;
- jugador en la superficie, cámara de tercera persona y movimiento 3D;
- cielo/estrellas, disco de la estrella, ciclo día/noche;
- lunas orbitales;
- tres balizas del Eco y recogida secuencial.

El encabezado del script lo identifica como «Entrada 003: primer mundo jugable» y dice que el jugador camina por la superficie del mundo nacido de una colisión. Es un prototipo 3D real, no una imagen estática.

No obstante, la escena no está declarada como etapa en `Etapas.LISTA` y la ruta del menú no la llama:
- «Laboratorio de planetas» → `res://escenas/planeta_lab.tscn`;
- «Nueva partida» → `Partida.nueva()` → `inicio.tscn` → `origen.tscn`;
- «Continuar» → `Partida.cargar()` → `origen.tscn`.

Por ello no debe contarse como una etapa jugable integrada ni como cumplimiento de la etapa de superficie/planeta dentro de la versión ORIGIN 001. Su código puede rescatarse tras revisar compatibilidad con la arquitectura actual y decisiones del PO, pero no integrarlo por inferencia.

## 4. El Laboratorio de planetas es un visor, no un modo de juego de superficie

`planeta_lab.gd` reúne muestras de planetas del generador en dos galaxias y permite «Otro planeta», girar el modelo, acercar/alejar y consultar radio, gravedad, temperatura, atmósfera, rotación y lunas.

No contiene:
- personaje/jugador en superficie;
- movimiento gravitacional;
- colisión o terreno para recorrer;
- exploración de superficie, recolección o balizas;
- progreso de etapa o guardado de un planeta explorado.

Es útil para inspección visual de generación procedural, pero no debe describirse como la fase planetaria jugable.

## 5. Brecha de reanudación futura: escena de Continue está codificada a mano

`Partida.etapa` se guarda como ID, y `Etapas.LISTA` asigna una escena por etapa. Sin embargo:
- `Partida.cargar()` comprueba que `Etapas.indice(etapa) >= 0`; no exige que la etapa esté marcada jugable;
- `menu._continuar()` carga siempre `res://escenas/origen.tscn`, sin consultar `Partida.etapa` ni `Etapas.datos(etapa)["escena"]`;
- `escena_celula.gd` restaura macro/ADN/mejoras solo cuando `Partida.etapa == "protocelula"`.

Hoy solo Protocélula es jugable y por eso la ruta funciona en el caso normal. Pero cuando se añada Procariota u otra etapa, el contrato «Continuar reanuda la etapa guardada» no se cumplirá automáticamente. Si un archivo contiene una etapa futura con ID válido, `cargar()` lo acepta y el menú igualmente manda a Protocélula; además, la escena celular no restaura datos propios si el ID no es `protocelula`.

### Corrección arquitectónica necesaria antes de nuevas etapas
- Centralizar la resolución de escena de reanudación a partir del ID de etapa.
- Rechazar/gestionar un guardado cuya etapa esté en estado planeado o no tenga escena válida.
- Cada etapa debe implementar su propio contrato de snapshot/restore.
- Añadir pruebas de Continue para cada etapa jugable y para etapa planeada/escena ausente.
- Mantener una migración de guardados que convierta o explique IDs antiguos/ausentes sin mandar silenciosamente al jugador a otra etapa.

## 6. Relación con el alcance ORIGIN 001

`docs/ORIGIN_001.md` define como objetivo de versión un tramo integrado que termina en la etapa Protocélula completa; dice expresamente que Procariota y etapas posteriores pertenecen a entregas futuras, y separa los contratos de mundo celular y célula/etapa.

Por tanto:
- que solo Protocélula sea jugable no es por sí mismo incumplimiento del alcance declarado de ORIGIN 001;
- sí es necesario cumplir íntegramente los criterios de la etapa Protocélula (que otras auditorías muestran pendientes);
- no declarar la escena Entrada 003 de superficie como etapa ORIGIN integrada;
- no prometer Procariota/Eucariota/Colonia/Animal/Criatura como contenido actual;
- el Laboratorio planetario debe presentarse como visor/prototipo auxiliar, no modo exploratorio.

La aspiración del PO de que el juego final tenga continuidad 3D en todas sus etapas sigue siendo una dirección de producto; no significa que todas las etapas ya existan en esta versión.

## 7. Matriz de clasificación

| Elemento | Clasificación | Integrado al flujo normal |
|---|---|---|
| Aviso, menú y cinemática | Pantallas de arranque/narrativa | Sí |
| Protocélula `origen.tscn` | Etapa jugable actual | Sí |
| Procariota, Eucariota, Colonia, Animal, Criatura | Etapas planeadas | No |
| `planeta_lab.tscn` | Visor 3D de planetas | Sí, como laboratorio auxiliar |
| `juego.tscn` + `mundo_jugable.gd` | Prototipo 3D de superficie Entrada 003 | No demostrado en el flujo |
| `prueba_mundo_3d.tscn` / `prueba_mineria_3d.tscn` de GENESIS/E023 | Pruebas históricas aisladas | No |

## 8. Pruebas pendientes

1. Abrir desde menú todas las rutas que se presentan como jugables; comprobar que cada destino está en `Etapas.LISTA` y estado jugable.
2. Completar Protocélula y verificar qué escena/acción representa el siguiente paso; actualmente solo existe volver al menú o seguir nadando.
3. Guardar una partida con cada ID de etapa, reiniciar y verificar que Continue reabre la escena/estado correcto.
4. Guardado con etapa futura/planeada: mostrar mensaje de versión incompatible o migración, no forzar origen.
5. Verificar si el prototipo `juego.tscn` sigue importando/ejecutando con Godot 4.7.2 y si puede recuperarse sin contradecir el plan/arquitectura vigente.
6. Mantener el Laboratorio etiquetado como visor y evitar que una captura del planeta se presente como gameplay en superficie.

**Estado:** inventario y clasificación de etapas/prototipos completados estáticamente en main. No se ejecutaron escenas ni se integró la Entrada 003 de superficie.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.107. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
