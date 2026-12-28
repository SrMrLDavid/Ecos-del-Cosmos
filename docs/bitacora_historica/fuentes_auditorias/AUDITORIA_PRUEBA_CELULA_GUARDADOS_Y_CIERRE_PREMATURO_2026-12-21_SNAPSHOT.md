<!-- Snapshot histórico de auditoría/propuesta. Fuente exacta: docs/auditorias/AUDITORIA_PRUEBA_CELULA_GUARDADOS_Y_CIERRE_PREMATURO_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 7bd801db31a9ff305b00631acd6eb17850dc6140. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de riesgo de guardados y cierre de protocélula

**Fecha:** 21-dic-2026  
**Base:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Archivos:** `juego/pruebas/prueba_celula.gd`, `juego/scripts/nucleo/partida.gd`, `juego/scripts/etapas/celula/sim_celula.gd`, `juego/scripts/etapas/celula/escena_celula.gd`, `docs/DISENO_PROTOCELULA.md`, `docs/ORIGIN_001.md`.  
**Método:** trazado estático del código y del orden de llamadas. No se ejecutó la prueba, no se abrieron ni alteraron guardados reales.

## 1. Resultado ejecutivo

Se encontraron dos riesgos funcionales que no deben perderse entre las brechas generales M-01–M-04:

1. **La prueba `prueba_celula.gd` puede borrar la partida real del usuario.** Guarda una partida de prueba a las rutas normales de usuario y después elimina `partida.json` y `partida.bak`, sin respaldar ni restaurar los archivos preexistentes. No usa una carpeta de pruebas aislada.
2. **La protocélula puede completar su etapa con pulsos percibidos antes de dividirse.** El contador se acumula desde el inicio, `dividir()` no lo reinicia ni marca la sintonía posterior a división, y el siguiente paso puede cambiar de `dividida` a `completo` si ya había tres pulsos. El criterio de cierre documentado incluye además linaje vivo, adaptaciones/sensor e integridad de membrana, pero el código de cierre no los verifica.

Ambos hallazgos son inspección estática; deben transformarse en pruebas de regresión reproducibles antes de cualquier integración.

## 2. Riesgo crítico: la prueba de célula elimina los guardados del usuario

### 2.1 Secuencia del test

En `juego/pruebas/prueba_celula.gd` la suite ejecuta, en este orden:
1. Asigna valores a `Partida.semilla`, etapa, pulsos, mejoras y posición.
2. Llama a `Partida.guardar()`.
3. Cambia los valores en memoria y llama a `Partida.cargar()` para validar persistencia.
4. Más adelante obtiene `DirAccess.open("user://")` y ejecuta `da.remove("partida.json")` y `da.remove("partida.bak")`.
5. No existe restauración de los archivos que había antes de empezar la prueba ni una limpieza limitada a un directorio de pruebas.

### 2.2 Por qué destruye el guardado anterior

`Partida.RUTA` es `user://partida.json` y `Partida.RUTA_COPIA` es `user://partida.bak`. `Partida.guardar()` escribe `user://partida.tmp`; si hay una partida principal, la renombra a `.bak`, y después renombra el temporal a `partida.json`.

Por eso, si el usuario ya tenía una partida:
- la prueba hace rotar su partida principal hacia `partida.bak`;
- sustituye `partida.json` por los datos fijos de prueba;
- carga/verifica los datos de prueba;
- finalmente borra el `partida.json` de prueba y también el `partida.bak`, que era la copia anterior del usuario.

Si la apertura/escritura falla antes de completar, la limpieza igualmente intenta eliminar los nombres de archivo reales. El test no comprueba `DirAccess.open()` antes de invocar `remove()`, ni comprueba/restaura los resultados de esas operaciones.

### 2.3 Impacto y clasificación

**Severidad propuesta: crítica para ejecución manual/local.** La suite headless puede borrar tanto la partida principal como la copia recuperable si utiliza el mismo directorio `user://` del proyecto instalado/editor. No se ha comprobado si el workflow CI ejecuta la prueba con un perfil de usuario efímero; aunque en CI fuese aislado, eso no protege al usuario que la ejecute desde su PC.

No ejecutar esta prueba desde el entorno habitual del jugador hasta corregir el aislamiento. La auditoría no la ejecutó y no tocó archivos del usuario.

### 2.4 Corrección recomendada (no implementada)

- Inyectar una ruta/directorio de persistencia específico para pruebas, distinto de `Partida.RUTA` de producción; ejecutar los casos en una carpeta temporal aislada.
- No usar `Partida.guardar()` contra las rutas normales en una prueba automatizada.
- Si se conserva una prueba de integración sobre el gestor real, crear un perfil temporal y destruir únicamente ese perfil al finalizar; no copiar/restaurar a ciegas la partida real.
- Comprobar cada apertura, escritura, renombrado y eliminación; una falla de limpieza debe fallar la prueba, no continuar como si fuese correcta.
- Añadir una prueba de seguridad que cree un guardado centinela antes de la suite y demuestre que sus bytes permanecen intactos al terminar, incluso cuando un subtest falla.

## 3. Riesgo funcional: pulsos anteriores a la división satisfacen el cierre

### 3.1 Flujo actual

En `SimCelula`:
- `pulsos_sentidos` inicia en 0.
- `_pulso(dt)` se llama en cada `paso()`, sin condicionarse a la fase. El primer pulso se emite tras 6 s y el intervalo posterior es 14 s.
- Cada vez que la onda alcanza a la célula, `pulsos_sentidos` aumenta.
- `dividir()` cambia la fase a `dividida`, crea dos posiciones para hijas y reinicia los tres contadores químicos, pero **no reinicia `pulsos_sentidos`**, ni registra una nueva ventana de sintonía.
- Al final de cada `paso()`, si `fase == "dividida"` y `pulsos_sentidos >= PULSOS_META`, el estado se convierte en `completo`.

En `escena_celula.gd`, cuando el estado cambia a `completo`, `_eventos()` añade `"protocelula"` a `Partida.completadas`, guarda y muestra el panel final. No hay una segunda comprobación de criterios biológicos en esa capa.

### 3.2 Consecuencia

Una partida que tarde bastante en reunir los tres tipos de moléculas puede percibir tres o más pulsos antes de dividirse. Al dividirse, el contador conserva esos pulsos; en el siguiente paso puede completar inmediatamente sin haber sentido ningún pulso después de la división.

Esto contradice `DISENO_PROTOCELULA.md`:
- la sintonía se obtiene «tras dividirte»;
- el cierre exige una división con linaje vivo ≥2;
- exige al menos tres adaptaciones, incluyendo un sensor;
- exige sintonía 3/3 después de la división;
- exige integridad >60 % al cerrar.

También contradice `ORIGIN_001.md` E011, que requiere hija con comportamiento y variación heredable, selección de descendiente, lisis con linaje y sintonía del Eco.

### 3.3 Criterios que tampoco valida el código de cierre

La condición actual `fase == "dividida" && pulsos_sentidos >= 3` no verifica:
- que se haya elegido una descendiente viable;
- que el linaje continúe vivo;
- que existan tres adaptaciones instaladas;
- que al menos una sea sensorial;
- que la integridad de la célula controlada sea mayor de 60 %;
- que los tres pulsos hayan sido detectados después de la primera división.

El prototipo no tiene todavía estado autónomo de hijas ni registro de linaje, por lo que algunos de estos requisitos no se pueden evaluar correctamente hasta implementar dichos sistemas.

### 3.4 Pruebas de regresión recomendadas

1. Construir una simulación que registre tres pulsos antes de dividirse; verificar que la fase siga siendo `dividida` después de la división y no pase a `completo` hasta detectar los tres pulsos posteriores que exige el diseño.
2. Dividir con cero pulsos previos y verificar que el contador/sintonía posterior empiece en el estado definido por el diseño.
3. Dividir con uno o dos pulsos previos y verificar la regla que apruebe el PO: el diseño actual dice sintonía tras dividirse, así que esos pulsos no deben contarse para el cierre.
4. Probar con menos de tres adaptaciones, sin sensor, integridad ≤60 %, sin descendencia viable y con una descendiente viable; cada caso debe impedir o permitir el cierre según el contrato aprobado.
5. Probar lisis antes/después de la división y confirmar continuidad o extinción del linaje, sin limitarse a resetear la posición.

**Corrección recomendada:** separar un contador o estado de sintonía posterior a división del contador de pulsos globales; reiniciar/armar la ventana apropiada en la primera división y centralizar los criterios de cierre en una función verificable. No se implementó.

## 4. Observaciones adicionales de consistencia

- El diseño habla de una célula que crece hasta la madurez, pero `SimCelula.dividir()` solo exige que `fase == "lista"`, que depende de 8 unidades de cada bloque. No se modelan `madurez`, energía ≥50 o integridad ≥60 como requisitos de división.
- `_romper()` restaura membrana, mitad de carga y posición inicial. Solo devuelve de `lista` a `quimica`; si se ejecuta después de dividir, no selecciona una hija ni conserva un linaje controlable.
- Las hijas tienen posiciones en `sim.hijas`, pero `_actualizar_visual()` ignora deliberadamente esos vectores con una rama `if false` y las ubica mediante offsets orbitales visuales.
- La prueba actual valida que la etapa completa al acumular pulsos; no incluye el caso de pulsos pre-división ni los requisitos integrales de cierre.

## 5. Prioridad y relación con la auditoría existente

| Hallazgo | Prioridad | Relación |
|---|---|---|
| Prueba elimina `partida.json` y `.bak` | Bloqueador de seguridad de pruebas | AUD-003; AUD-038; persistencia §14.90 |
| Cierre usa pulsos pre-división | Bloqueador de contrato funcional | M-04 §14.102; E011; pruebas de protocélula |
| División sin madurez/energía/integridad | Brecha de contrato de diseño | E011 / DISENO_PROTOCELULA §6 |
| Lisis no continúa por descendencia | Sistema de linaje pendiente | M-04 / PR #30/#32 |

**Estado:** dos riesgos concretos añadidos a la auditoría. Inspección estática; no se ejecutaron pruebas ni se manipularon guardados. Ningún cambio de código.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.103. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
