# Análisis histórico de tres fragmentos GDScript iniciales

**Naturaleza:** reconstrucción del análisis técnico preservado en el Anexo 02 del Registro Maestro v1.6. No contiene ni reconstruye el código fuente literal.  
**Fuente contenedora:** archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt, líneas 2697–2723.  
**Archivo original mencionado:** Ecos_del_Cosmos_Analisis_Codigos_Iniciales.md.  
**SHA-256 declarado en el Registro Maestro para aquella copia local:** ab494012f7a4d3f42bceb9c5e2f5ebd5a30a5daf44795fc1effeba816bcc36f5.  
**Estado:** análisis conceptual/técnico preservado; los tres archivos fuente individuales no se han localizado ni verificado como contenido ejecutable.

## 1. PlanetaProcedural

### Aporte recuperado
- Semilla reproducible.
- Selección de bioma.
- Intención de generar el mundo en segmentos.

### Límites documentados
- No generaba realmente terreno.
- Calculaba un valor latente, pero ese resultado no se utilizaba para crear celdas, nodos, mallas ni chunks.
- Los bucles solamente consultaban el ruido.

### Dirección de integración propuesta en el análisis
Separar:
1. generador de bioma;
2. datos del terreno;
3. cargador de chunks.

El análisis recomienda utilizar un RandomNumberGenerator propio para no alterar el estado aleatorio global del juego.

**Estado:** prototipo de idea / código temprano analizado. No es prueba de generación procedural completa.

## 2. CriaturaJugador

### Aporte recuperado
- Movimiento direccional.
- Prototipo simple de desgaste de energía al entrar en una zona de Estática.

### Límites documentados
- Cuando la energía llegaba a cero, el fragmento imprimía un mensaje y recargaba la energía.
- No implementaba muerte permanente, reaparición ni una transición de estado real.
- Velocidad, agotamiento y reacción a Estática todavía debían conectarse al sistema real de estados del jugador.

**Estado:** prototipo preliminar de movimiento y energía. No equivale a ciclo de supervivencia, daño definitivo o muerte individual.

## 3. GestorFrecuenciasEcos

### Aporte recuperado
- Registro de tipos de emisión.
- Señal para que otras entidades reaccionaran ante una emisión.

### Límites documentados
- sintetizar_onda_sonora() solo imprimía una línea; no reproducía sonido.
- buscar_ecos_cercanos() emitía una señal fija; no buscaba criaturas dentro de un área.
- Las frecuencias podían servir como dirección artística inicial, pero no debían presentarse como valores científicos que obligatoriamente atraen organismos vivos.

### Dirección de integración propuesta
Conectar posteriormente un generador de audio real y una consulta espacial de Ecos cercanos, respetando el estado del mundo y la biología de cada especie.

**Estado:** prototipo de señalización / diseño acústico preliminar. No es motor de audio ni lenguaje ecológico funcional.

## 4. Regla común de integración

El Anexo 02 dice expresamente que los tres fragmentos sirven como recordatorios de diseño y primeros ejercicios; no están listos para combinarse sin integración.

La secuencia aconsejada es:
- identificar nodos, escenas y datos requeridos;
- establecer entradas y salidas de cada responsabilidad;
- conectar cada sistema por separado a la arquitectura real;
- no introducir código que no pueda probarse en Godot;
- mantener la ciencia y la ficción separadas: las frecuencias artísticas no se presentan como biología real.

El propio Anexo 02 advierte que algunas marcas [cite: 3] del documento pegado parecían residuos de una plantilla y no constituían código ni citas válidas de Godot.

## 5. Relación con sistemas actuales

Estos análisis pueden cotejarse con:
- generación planetaria y perfiles de mundo;
- datos de semillas, biomas y chunks;
- Genoma, Criatura y estados fisiológicos;
- SimCelula, Microbios y MundoMicro;
- audio_notas, ecos_3d y sistema de resonancia;
- percepción, conducta y simulación LOD.

La correspondencia es conceptual. No afirma que los fragmentos originales se hayan conservado, que hayan sido integrados al runtime, ni que los sistemas actuales deriven literalmente de ellos. Para establecer continuidad de código hacen falta los archivos fuente o commits.

## 6. Recuperación pendiente

1. Buscar el archivo Ecos_del_Cosmos_Analisis_Codigos_Iniciales.md por nombre, SHA y contenido en ramas, ZIP, adjuntos y commits antiguos.
2. Si el archivo fuente no aparece, conservar el análisis aquí como reconstrucción documental.
3. No escribir nuevos scripts con los mismos nombres PlanetaProcedural, CriaturaJugador o GestorFrecuenciasEcos fingiendo que son los originales.
4. Si se implementa una versión moderna de esas ideas, darle nombres y commits propios y documentar la relación con este antecedente.


## 7. Transcripción literal del Anexo 02

El siguiente bloque reproduce el rango 2697–2723 del Registro Maestro v1.6 sin sustituirlo por el análisis de las secciones anteriores:

```text
ANEXO 02. ANÁLISIS DE LOS CÓDIGOS INICIALES
Archivo fuente: Ecos_del_Cosmos_Analisis_Codigos_Iniciales.md
SHA-256 de la fuente local al consolidar: ab494012f7a4d3f42bceb9c5e2f5ebd5a30a5daf44795fc1effeba816bcc36f5
---------------------------------------------------------------------

# Qué sirven y qué no sirven los tres fragmentos de código compartidos

Estos fragmentos funcionan como recordatorios de diseño y primeros ejercicios; no están listos para pegar juntos en el proyecto sin integración.

## `PlanetaProcedural`

**Aporta:** semilla reproducible, selección de bioma y la intención de generar en segmentos. **Todavía no genera el terreno:** `valor_latente` se calcula pero no se usa para crear celdas, nodos, mallas ni chunks. Los dos bucles solo consultan el ruido. Para la versión final conviene separar el generador de bioma, los datos de terreno y el cargador de chunks, y usar un `RandomNumberGenerator` propio para no alterar el estado aleatorio global.

## `CriaturaJugador`

**Aporta:** movimiento direccional y un prototipo simple de desgaste de energía al entrar en una zona de Estática. **Todavía no implementa supervivencia completa:** al llegar a cero imprime un mensaje y recarga la energía; no existe todavía muerte permanente, reaparición ni transición real. La velocidad, el agotamiento y el comportamiento de la Estática deberán conectarse al sistema de estados real del jugador.

## `GestorFrecuenciasEcos`

**Aporta:** un registro de tipos de emisión y una señal para que otras entidades respondan. **Todavía no reproduce sonido ni busca criaturas cercanas:** `sintetizar_onda_sonora()` solo imprime una línea y `buscar_ecos_cercanos()` emite una señal fija. Más adelante habrá que conectar un generador de audio y consultar Ecos dentro de un área. Las frecuencias indicadas pueden servir como decisión artística, pero no deben presentarse como frecuencias científicas que obligatoriamente atraigan seres vivos.

## Nota común

Las marcas de texto `[cite: 3]` del pegado parecen residuos de una plantilla; no son una implementación ni una cita funcional de Godot. Los tres sistemas conviene incorporarlos uno a uno, con archivos y nodos definidos, cuando la base de terreno, guardado y datos esté estable.


---------------------------------------------------------------------
```


## Addendum de revisión de PR #31 — microbios sensoriales E010p

La revisión de ChatGPT del 17-dic-2026 señaló que la versión inicial de `Microbios.paso()` describía deriva con corriente, pero no recibía `flujo_actual`; la trayectoria dependía de `delta`; el test de banda podía saltarse el frente en frames grandes; el vector de escape podía ser incorrecto en límites periódicos; y `velocidad_pulso` no se utilizaba. La PR #31 recibió la respuesta de Claude el mismo día: DERIVA quedó descrita como agitación local aleatoria [X] en el marco móvil del parche; paso fijo 1/30 s y máximo ocho subpasos; test 60/20 fps con 0,000 µm en diez segundos; detección de frente barrido; prueba en límites periódicos; eliminación de parámetro sin uso; radio 0,7→1,0. La legibilidad en movimiento/móvil quedó pendiente.

La PR #31 reportó siete suites sin fallos en PC sin pantalla, render por software y audio Dummy, pero no prueba en PC real/Moto G54 ni inspección manual del PO. El diseño de huida consciente de una onda es extrapolación [X], no evidencia de conducta microbiana real. No confundir este microbio mínimo con población, alimentación, reproducción o IA ecológica autónoma.
