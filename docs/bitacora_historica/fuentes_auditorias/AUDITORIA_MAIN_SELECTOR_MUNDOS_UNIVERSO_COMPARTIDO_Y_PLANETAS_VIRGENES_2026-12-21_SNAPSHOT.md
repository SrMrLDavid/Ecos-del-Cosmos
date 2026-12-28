<!-- Snapshot histórico de auditoría. Fuente exacta: docs/auditorias/AUDITORIA_MAIN_SELECTOR_MUNDOS_UNIVERSO_COMPARTIDO_Y_PLANETAS_VIRGENES_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: e46bf73390cf69692fd7eb33f970c151f9e903d7. Se conserva como referencia; no modifica el estado operativo ni sustituye la fuente original. -->

# Auditoría de main: selector de mundos, universo compartido y planetas vírgenes

**Fecha:** 2026-12-21  
**Base inspeccionada:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Archivos principales:** `juego/scripts/ciencia/universo.gd`, `juego/scripts/nucleo/partida.gd`, `juego/scripts/vista/menu.gd`, `juego/pruebas/prueba_universo.gd`, `juego/pruebas/prueba_planeta.gd`.  
**Contexto de autoridad:** PR #21 (R-02), #42 (universo canónico), #43 (planetas vírgenes), #44 (evolución ramificada), decisiones PO #30/#32.  
**Método:** inspección estática de main y pruebas; no se ejecutó Godot en esta revisión.

## 1. Hallazgo principal

Las decisiones arquitectónicas posteriores del PO (#42/#43) todavía no están implementadas en el selector de mundo de `main`. El generador es determinista y tiene capacidad de calcular varios índices de galaxia, pero la partida nueva siempre busca dentro de la galaxia 0, exige atmósfera `nitrogeno_oxigeno`, no modela estado biológico/virginidad ni reserva el planeta globalmente.

## 2. Código actual de `Partida`

`juego/scripts/nucleo/partida.gd` declara:
- `UNIVERSO := 20261206`: semilla maestra fija.
- `Partida.nueva()` genera una semilla de partida aleatoria entre 1 y 2.000.000.000 y guarda la partida.
- `Partida.mundo()` crea `Universo.new(UNIVERSO)`, llama `buscar_mundo_inicial(0, 4000, semilla % 100000)` y devuelve mundo/planeta/formación/entorno.
- El índice de galaxia se pasa como literal `0`; no hay selección entre las galaxias que el generador puede calcular.
- El offset de búsqueda depende de la semilla de partida, pero no se guarda un `universe_id`, un ID estable de planeta compartido, ni una reserva/registro de orígenes ya asignados.

El comentario del archivo dice que el universo es siempre el mismo y cada partida elige una semilla distinta. Esto logra un universo determinista local, no un registro compartido de cambios/reservas entre jugadores. No hay en este código sincronización online, estado mundial común ni servicio de asignación.

## 3. Filtro de atmósfera incompatible con el origen prebiótico

En `Universo.buscar_mundo_inicial()`, el filtro requiere simultáneamente:
- estrella de secuencia principal y masa 0.6–1.3 masas solares;
- planeta en zona habitable;
- familia rocoso u oceánico;
- forma no irregular;
- gravedad 0.4–2.0 g;
- temperatura 230–320 K;
- atmósfera exactamente `nitrogeno_oxigeno`.

PR #21 ya había identificado el problema de exigir `nitrogeno_oxigeno` para el mundo inicial. Las decisiones PO en #9/#10 establecen que la anoxia es referencia prebiótica terrestre, no regla universal. Sin embargo, main conserva el filtro estricto.

La función `atmosfera_de()` asigna `nitrogeno_oxigeno` mediante una tirada aleatoria cuando la temperatura está entre 230 y 330 K y el valor aleatorio cumple el umbral. No modela acumulación biológica de oxígeno, historia atmosférica ni relación entre evolución de vida y composición del aire. El resultado es que el selector solo admite la variante atmosférica moderna, no las alternativas anóxicas que los documentos de diseño dicen contemplar.

**Riesgo de diseño:** el origen de vida comienza en un planeta cuya atmósfera ya se etiqueta como nitrógeno/oxígeno, sin explicar de dónde procede el oxígeno ni su compatibilidad con el escenario prebiótico. No se debe «arreglar» simplemente eliminando el filtro sin añadir criterios de habitabilidad/química adecuados; la solución debe basarse en hábitat, disponibilidad de agua, energía y química local, con estado de atmósfera/vida distinguible.

## 4. Cinco hábitats documentados frente a los realmente alcanzables

`Universo.entorno_origen()` contiene cinco tipos:
- fumarola hidrotermal;
- poza de marea;
- poza termal;
- océano bajo hielo;
- gotas atmosféricas (explícitamente [F]).

Pero el selector `buscar_mundo_inicial()` admite solo familias `rocoso` y `oceanico`. Por eso, desde ese selector:
- los mundos `helado` que permitirían `oceano_bajo_hielo` no son elegibles;
- las `gotas_atmosfericas` quedan fuera porque las familias que caerían en el caso por defecto tampoco pasan el filtro;
- los orígenes alcanzables se reducen a fumarola (oceánico) o poza de marea/termal (rocoso, según lunas).

Así, los cinco hábitats están en el código como descripciones, pero no los cinco son alcanzables por la ruta de creación de partida. PR #11/005C es propuesta visual/ecológica; no demuestra que los cinco perfiles se generen desde el selector.

## 5. Planeta virgen y reserva global: ausencia de estado

El diccionario que devuelve `Universo.planeta()` contiene familia, forma, masa/radio, gravedad, órbita, temperatura, albedo, rotación, lunas, anillos y atmósfera. No incluye:
- estado biológico del planeta;
- presencia o historia de vida por región;
- indicador de extinción previa;
- identidad canónica persistente del planeta;
- reserva de origen independiente;
- versión del esquema/estado mutable compartido.

`Partida.nueva()` solo genera una semilla local y guarda el archivo de partida. No comprueba si el planeta seleccionado ya fue asignado a otro origen ni si tuvo vida previa en alguna región. Tampoco diferencia un mundo virgen de uno cuya biosfera se extinguió.

Esto contradice la regla PO de PR #43: una partida nueva independiente solo puede comenzar en un planeta biológicamente virgen en su totalidad; un sitio vacío no basta si existe vida en otra zona. La extinción tampoco convierte automáticamente un planeta en virgen. La excepción futura de descendencia de amigo requiere incorporarse al linaje/cronología existente, no crear otro origen.

## 6. Riesgo de fallo sin manejo de resultado vacío

`Universo.buscar_mundo_inicial()` puede devolver `{}` si no encuentra candidato en los intentos. `Partida.mundo()` no comprueba `m.is_empty()` antes de acceder a `m["datos_sistema"]` y `m["planeta"]`. No se demuestra que ocurra con la semilla actual, pero el contrato de la función permite el resultado vacío y el consumidor no lo maneja. Debe tratarse como ruta de error que necesita fallback/aviso seguro y prueba, no como posibilidad imposible.

## 7. Pruebas existentes y huecos

`prueba_universo.gd`:
- comprueba determinismo para semillas iguales y diferencias para semilla distinta;
- comprueba valores físicos positivos/órbitas ordenadas en una muestra de seis galaxias × 300 sistemas;
- comprueba que hay al menos algunos mundos rocosos/oceánicos en zona habitable;
- llama a `buscar_mundo_inicial(0)` una vez y comprueba que devuelve algún mundo;
- prueba determinismo de formación y rangos de lunas.

No comprueba:
- que un mundo inicial no dependa de `nitrogeno_oxigeno`;
- que los cinco hábitats sean alcanzables;
- que se use una galaxia distinta de 0 en la partida;
- que dos semillas distintas nunca asignen el mismo planeta;
- estado biológico global/virginidad;
- reserva atómica de planeta;
- persistencia de asignación entre partidas;
- incorporación como descendiente de otro jugador;
- manejo seguro cuando no se encuentra mundo.

`prueba_planeta.gd` valida geometría determinista de mallas y cobertura de agua en planetas oceánicos; no prueba elegibilidad ni estado biológico.

## 8. Reconciliación de decisiones y propuestas

- **PR #21/R-02:** diagnóstico científico del filtro de oxígeno; no cambió código.
- **PR #10/005B:** recoge la decisión PO de anoxia como referencia terrestre, no regla universal; no cambió código.
- **PR #11/005C:** describe cinco hábitats; no conecta los cinco al selector.
- **PR #42:** establece universo canónico compartido, múltiples galaxias y objetos con identidad/cronología estable; no cambió código.
- **PR #43:** establece planeta globalmente virgen para origen independiente, extinción no equivale a virginidad y excepción de descendencia; no cambió código.
- **PR #44:** evolución ramificada sin destino humanoide predeterminado; no implementa evolución/selección.

Estas PR son documentos de autoridad/diseño; main sigue siendo la evidencia del comportamiento actual. No elevar sus propuestas a funciones implementadas.

## 9. Recomendación de arquitectura para una futura implementación (sin código ahora)

1. Separar `universe_id`/semilla maestra y versión del generador de la semilla de partida/origen.
2. Asignar IDs estables para galaxia, sistema, estrella, planeta y regiones; no depender solo de índices que cambien al modificar el generador.
3. Modelar el estado biológico del planeta a escala global y por región: virgen, origen reservado, biosfera activa/compleja, extinto tras vida, etc.
4. Crear un servicio de selección/reserva que excluya cualquier planeta con vida previa o reserva incompatible; la reserva debe ser atómica cuando exista modo compartido/online.
5. El selector debe usar criterios de hábitat/química, no exigir oxígeno moderno; distinguir atmósfera prebiótica, química local y evolución atmosférica.
6. Conectar los cinco hábitats con las familias/condiciones correspondientes y probar que cada uno puede ser elegido con semillas reproducibles.
7. Persistir las asignaciones y el historial de vida/extinción; no convertir un planeta extinto en virgen.
8. Manejar explícitamente la ausencia de candidato sin indexar un diccionario vacío.
9. Diseñar la excepción de descendencia de amigo como unión al linaje/cronología ya existente, no como una segunda reserva de origen.
10. Añadir pruebas de concurrencia/reserva, persistencia, repetición de semillas, colisiones de IDs, extinción y cobertura de hábitats antes de declarar la arquitectura lista.

**Estado:** brechas de main confirmadas estáticamente en el SHA indicado. No se modificó código ni se implementó la arquitectura.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.88. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
