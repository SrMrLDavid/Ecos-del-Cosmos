# INV-02B — Reconciliación del módulo de superficie con la progresión jugable

> Fecha: 31-dic-2026  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> Alcance: lectura estática de la escena `juego/escenas/juego.tscn`, su controlador y dependencias directas.  
> Estado: análisis documental; sin cambios de runtime, importación ni pruebas en Godot.

## 1. Pregunta de auditoría

INV-02A identificó que `juego.tscn` y `mundo_jugable.gd` existen, pero no están en la tabla actual de etapas jugables. Esta pasada determina qué contiene ese módulo, qué sistemas propios reutiliza, qué dependencias externas necesita y qué falta para conectarlo a la progresión sin asumir que debe ser la etapa inmediatamente posterior a Protocélula.

## 2. Resultado principal

El módulo de superficie no es una escena vacía ni un conjunto de recursos sueltos. Es un prototipo de exploración planetaria con sistemas implementados:

- mundo esférico con relieve procedural y gravedad hacia el centro;
- movimiento, orientación, salto y controles táctiles;
- ciclo día/noche y movimiento orbital de lunas;
- atmósfera procedural con posibilidad de cargar siete perfiles HDRI;
- tres balizas de Eco con señal visual, distancia, paneo y atenuación de audio;
- HUD con planeta, gravedad, temperatura, duración del día, lunas y progreso de ecos.

Sin embargo, su escena `juego/escenas/juego.tscn` no está referenciada por `Etapas.LISTA`, no es el destino de `Etapas.escena_de()` y no aparece como transición desde el flujo actual de menú → cinemática → Protocélula. La última baliza muestra el texto «Continuará en la Entrada 004», pero en el controlador inspeccionado no se encontró una llamada que cambie de escena o complete una etapa al recogerla.

**Clasificación:** módulo funcional implementado/prototipo histórico recuperable, no etapa jugable conectada al flujo actual. No se clasifica como basura, huérfano definitivo ni sistema aprobado para integración.

## 3. Evidencia de estructura y progresión

| Elemento | Evidencia estática | Resultado |
|---|---|---|
| Escena | `juego/escenas/juego.tscn` | Solo contiene un nodo `Node3D` con `mundo_jugable.gd`. |
| Controlador | `juego/scripts/etapas/superficie/mundo_jugable.gd` | Construye el mundo y los sistemas en código. |
| Tabla de etapas | `juego/scripts/nucleo/etapas.gd` | Declara seis etapas; solo `protocelula` está marcada como `jugable`. |
| Etapa inicial | `Etapas.inicial()` | Devuelve `protocelula`. |
| Resolución de escena | `Etapas.escena_de(id)` | Devuelve cadena vacía para cualquier etapa no marcada jugable. |
| Ruta de partida nueva | `menu.gd` → `inicio.tscn` | La partida nueva entra en la cinemática, no en `juego.tscn`. |
| Ruta de continuación | `menu.gd` → `Etapas.escena_de(Partida.etapa)` | Las etapas no jugables se redirigen a la primera etapa jugable. |

Esto confirma una separación real entre el flujo de origen celular actualmente registrado y el prototipo de superficie. La existencia del módulo no demuestra que la progresión histórica completa se haya integrado.

## 4. Sistemas recuperables y dependencias

### 4.1 Terreno y locomoción

- `Terreno` (`scripts/etapas/superficie/terreno.gd`) genera altura determinista a partir de semilla y dirección, aplica un nivel de mar opcional y construye una malla esférica con color por vértice.
- `Jugador` (`scripts/etapas/superficie/jugador.gd`) implementa gravedad radial, salto, movimiento tangencial y limitación de pendientes sin depender de un cuerpo de física del motor.
- El controlador usa `Terreno` y `Jugador` directamente y genera una malla con `terreno.malla(110)`.

**Valor para Ecos:** la gravedad radial, el movimiento sobre superficies curvas y el terreno determinista son componentes recuperables para futuras etapas planetarias. No hay motivo para reemplazarlos solo por ser anteriores; deben contrastarse con el diseño de locomoción y con el generador planetario más reciente.

### 4.2 Cielo, día/noche y HDRI

El controlador crea estrellas, disco solar, luz y un `Environment` procedural. Si el planeta tiene atmósfera nitrógeno/oxígeno y temperatura entre 250 y 330 K, selecciona un perfil de `PerfilEntornoPlanetario`; si falla la carga, restaura el cielo procedural.

`PerfilEntornoPlanetario` carga panoramas desde `res://recursos_planetarios/hdri/`, mantiene solo un panorama activo mediante `CACHE_MODE_IGNORE` y configura radiancia 64 incremental. La biblioteca de siete HDRI y sus límites de memoria/importación ya están documentados en INV-04E.

**Clasificación:** dependencia del módulo de superficie, no de la ruta de Protocélula. La carga bajo demanda y el fallback son decisiones que conviene preservar y probar, no una autorización para cargar los siete panoramas a la vez.

### 4.3 Balizas y audio del Eco

El controlador carga explícitamente:

- `res://audio/eco_recogido.ogg` al recoger una baliza;
- `res://audio/baliza_eco.ogg` para la señal activa.

También consulta el bus `BalizaEspacial` y su primer efecto como `AudioEffectPanner`. La baliza activa se atenúa con la distancia y se desplaza en estéreo según su posición respecto a la cámara.

Al recoger las tres balizas, el texto indica que la señal reconoce al jugador y anuncia continuación en Entrada 004. No se encontró en este script una transición real a otra escena, una llamada a `Cargador.ir_a()` ni un registro de finalización de etapa.

**Valor para Ecos:** la señal espacial y el sistema de descubrimiento por escucha son reutilizables como concepto y mecánica. Su diseño debe revisarse con la preferencia del proyecto por ecos orgánicos, sutiles y no repetitivos; no se certifica la mezcla auditiva mediante lectura estática.

### 4.4 Dependencias compartidas

El módulo reutiliza `Partida`, `Universo`, `Entrada`, `EntradaTactil`, `Datos` y `PerfilEntornoPlanetario`. Esto reduce el aislamiento: no es una demo completamente independiente, pero tampoco está conectado a la escalera de etapas. No se debe asumir que basta con añadir una fila a `Etapas.LISTA`; hace falta definir el contrato de entrada/salida, el estado persistido y la continuidad narrativa.

## 5. Relación con el laboratorio planetario

El laboratorio `planeta_lab.tscn` está conectado desde el menú de depuración y permite recorrer planetas generados por `PlanetaProc`. También incluye Blue Marble NASA como una referencia terrestre explícita y cinco escenarios históricos GENESIS como presets.

El laboratorio planetario y el módulo de superficie comparten datos de `Partida.mundo()`, pero representan tareas diferentes:

- `PlanetaProc`: vista de un planeta desde el espacio, con malla procedural, biomas, nubes, atmósfera y anillos.
- `mundo_jugable.gd`: experiencia de caminar sobre un planeta, con terreno esférico simplificado, gravedad radial y balizas.

No se ha demostrado que el terreno superficial use la malla de `PlanetaProc`; de hecho, el controlador construye su propia instancia de `Terreno`. La integración futura debe decidir si ambos generadores comparten un contrato de datos y semilla, o si uno queda como prototipo independiente. No se recomienda fusionar sus algoritmos sin pruebas de escala, continuidad de relieve y coste.

## 6. Riesgos y preguntas que quedan abiertas

1. **Progresión:** ¿la superficie debe ser una etapa posterior a Protocélula, una fase posterior a criatura, o un módulo de exploración planetaria desbloqueado en otro momento? El código no resuelve esa decisión de diseño.
2. **Persistencia:** el controlador llama a `Partida.asegurar()`, pero no registra un recolector de estado ni guarda posición, balizas recogidas o avance local. No se debe prometer continuidad de esta experiencia con el sistema de guardado actual.
3. **Cierre de objetivo:** las tres balizas producen un mensaje, pero no una transición ni un evento de etapa completada en el código examinado.
4. **Escala y geometría:** `Terreno` usa radio 90 y relieve máximo 11; `Jugador` implementa su propia física radial. Debe compararse con la escala planetaria, los tamaños del universo y cualquier futura navegación a pie.
5. **Audio:** el bus `BalizaEspacial` y el recurso OGG deben validarse con el layout real y una escucha humana; el análisis estático no confirma que el sonido sea agradable ni que su volumen resulte adecuado.
6. **Compatibilidad:** el cielo, los puntos, las luces y el shader de concha deben probarse en Compatibility y en el hardware objetivo. No se ejecutó Godot en esta pasada.
7. **Ruta histórica:** el rótulo «Entrada 003» y la referencia a «Entrada 004» deben cruzarse con el Registro Maestro/bitácora antes de asignar una numeración o reescribir su función.

## 7. Decisión de esta auditoría

- Conservar `juego.tscn`, `mundo_jugable.gd`, `terreno.gd`, `jugador.gd` y `perfil_entorno_planetario.gd`.
- Mantenerlos fuera de la ruta principal hasta definir su posición en la progresión y su contrato con `Partida`/guardados.
- No añadir la escena a `Etapas.LISTA` todavía.
- No reemplazar el generador planetario ni el módulo de Protocélula.
- Recuperar por separado la mecánica de gravedad radial, exploración, balizas y señal acústica cuando se diseñe la etapa que las necesite.
- No modificar recursos, scripts, escenas, configuración de audio ni runtime en esta entrega.

## 8. Evidencias

Hashes Git de los archivos inspeccionados en esta rama:

| Archivo | SHA Git |
|---|---|
| `juego/escenas/juego.tscn` | `46cb567e9ae0e753a0e196e222eb140337e3bb46` |
| `juego/scripts/etapas/superficie/mundo_jugable.gd` | `e796138ad681994eeeeb5abd943dfd0be0a9c060` |
| `juego/scripts/etapas/superficie/terreno.gd` | `8a782f94ff4260f1f667d740e5900b3b7ccbc00d` |
| `juego/scripts/etapas/superficie/jugador.gd` | `995f6cb179ebbe6bfd9dc71c9a8283fd18ff88d8` |
| `juego/scripts/planeta/perfil_entorno_planetario.gd` | `7633538fa9ff8df9420e5a3e743c6a5815ee4fcc` |
| `juego/scripts/planeta/planeta_proc.gd` | `acbc6747dfdd2eca584984b8710929d889a26def` |
| `juego/scripts/nucleo/etapas.gd` | `d9430d4c429e78b70b1d63a07b3598ab9db203aa` |
| `juego/scripts/vista/menu.gd` | `41efebed6998b85de64af111523a09e6680fe982` |
| `juego/project.godot` | `7c031118830867d2192503148fdb5b93d2113bc0` |

## 9. Estado

**Completado:** lectura estática de escena/controlador y dependencias principales; contraste con la tabla de etapas y el laboratorio planetario; clasificación y salvaguardas.

**Pendiente:** cruce con la cronología de entradas y la bitácora; definición de la etapa/destino narrativo; prueba real de audio, controles, persistencia, importación y rendimiento.

Esta entrega es documental. No prueba que el módulo funcione en el ejecutable actual ni autoriza su integración en `main`.
