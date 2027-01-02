# INV-04D — Validación de esquemas para los catálogos de microbios y sonido

> Fecha: 2026-12-30  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> PR #70: abierta, draft, sin fusionar.  
> Método: lectura de `Datos`, consumidores de Microbios y Sonido, sintetizador, JSON y pruebas automatizadas existentes; comprobación estructural de los valores actuales con un análisis estático independiente. No se ejecutó Godot ni se alteró ningún dato.

## 1. Resultado ejecutivo

El proyecto tiene diez catálogos JSON, pero `Datos.ESQUEMAS` define validación genérica para ocho. Los dos catálogos restantes, `microbios.json` y `sonidos.json`, se cargan por la misma puerta de datos, pero no disponen de una definición de esquema equivalente.

La situación actual de los datos es buena en la comprobación estática realizada:
- los 13 parámetros numéricos de `microbios.json` están presentes y son finitos;
- las relaciones básicas entre límites (mínimos y máximos) son coherentes;
- `sonidos.json` contiene 11 efectos, 6 ambientes y 2 pistas musicales;
- los tipos de capa de audio encontrados corresponden a los cuatro tipos que el sintetizador implementa;
- no se detectaron campos con tipo incorrecto en la muestra numérica revisada.

Esto significa que **los valores actuales superan las verificaciones estructurales aplicadas en esta pasada**, no que el proyecto tenga un validador permanente que vaya a detectar errores futuros. Esa es la carencia real: si alguien modifica un JSON y omite una clave, cambia un tipo o introduce una capa desconocida, las pruebas actuales no ejecutan una comprobación completa de esquema antes de que los consumidores accedan a los datos.

## 2. Cobertura real de `Datos.ESQUEMAS`

`juego/scripts/nucleo/datos.gd` declara ocho esquemas:

| Catálogo | Clave raíz | Cobertura actual |
|---|---|---|
| `habitats.json` | `habitats` | Campos obligatorios y tipos básicos. |
| `partes.json` | `partes` | Campos obligatorios y tipos básicos. |
| `escalas.json` | `niveles` | Campos obligatorios y tipos básicos. |
| `locomocion.json` | `locomocion` | Campos obligatorios y tipos básicos. |
| `controles.json` | `acciones` | Comprueba que `teclas` sea lista; no valida el contenido interno de esa lista. |
| `calidad.json` | `perfiles` | Campos obligatorios y tipos básicos. |
| `perfiles_hdri.json` | `perfiles` | Campos obligatorios y tipos básicos. |
| `perfiles_planetarios_genesis.json` | `planetas` | Campos básicos más reglas específicas para semillas, recursos, gases y abundancias. |

Los diez archivos JSON están presentes en `juego/datos/`, pero `microbios` y `sonidos` no aparecen en `ESQUEMAS`.

### 2.1 Límites de la validación genérica existente

El helper `_tipo_ok()` comprueba:
- `num`: entero o flotante;
- `num?`: null o numérico;
- `str`: texto;
- `v3`: que sea una lista de exactamente tres elementos;
- `list`: que sea una lista;
- `bool`: booleano;
- `dict`: diccionario.

Hay una pequeña brecha entre el comentario del código y la comprobación real: el comentario define `v3` como lista de tres números, pero la implementación solo comprueba que tenga tres posiciones. No comprueba que cada elemento sea numérico. De forma parecida, un campo `list` puede contener elementos de tipos inesperados si no se añade una validación específica para ese catálogo.

La validación de los perfiles planetarios Genesis sí es más profunda: verifica que haya cinco perfiles, semillas positivas y no repetidas, humedad y temperatura normalizadas, cuatro recursos, composición gaseosa completa que sume 100 y abundancias elementales entre 0 y 1.

## 3. Catálogo de microbios

### 3.1 Campos consumidos

`microbios.json` tiene la clave raíz `microbios` y trece parámetros numéricos:

| Campo | Consumidor / función |
|---|---|
| `paso_fijo` | Intervalo fijo del autómata de microbios. |
| `n_min`, `n_max` | Cantidad determinista de organismos por parche. |
| `ancho_min`, `ancho_max` | Variación individual de la banda sensorial. |
| `t_sobresalto` | Duración del estado de sobresalto. |
| `t_alejamiento` | Duración del alejamiento después del pulso. |
| `vel_deriva_min`, `vel_deriva_max` | Intervalo de velocidad de deriva. |
| `vel_alejamiento` | Velocidad máxima/propuesta del estado de alejamiento. |
| `t_cambio_rumbo_min`, `t_cambio_rumbo_max` | Intervalo para cambiar la dirección de deriva. |
| `radio_visual` | Radio de la esfera visual instanciada por `escena_celula.gd`. |

El script `Microbios` indexa directamente varias de estas claves al inicializar la población y avanzar la simulación. Si faltara alguna o cambiara a un tipo incompatible, la carga del catálogo podría no fallar inmediatamente: el problema aparecería cuando el consumidor intente convertir o utilizar ese valor.

### 3.2 Comprobación de los valores actuales

Los trece campos existen y sus valores son numéricos finitos. También se comprobaron estas relaciones:
- `paso_fijo > 0`;
- `n_min <= n_max`;
- `ancho_min <= ancho_max`;
- `vel_deriva_min <= vel_deriva_max`;
- `t_cambio_rumbo_min <= t_cambio_rumbo_max).

Todas se cumplen en el JSON actual.

### 3.3 Prueba existente

`pruebas/prueba_microbios.gd` sí existe y tiene pruebas relevantes:
- cantidad de microbios en múltiples semillas;
- determinismo de posiciones, forma y pigmento;
- ausencia de reacción sin pulso;
- respuesta al frente del pulso una vez por pulso;
- secuencia de sobresalto y alejamiento;
- independencia respecto a la tasa de cuadros;
- detección de un frente que cruza en un cuadro muy largo;
- contención en el parche periódico;
- tope de pasos tras una pausa prolongada;
- coste de actualización medido en la máquina de prueba.

La prueba carga `Datos.catalogo("microbios")` directamente. No comprueba el esquema, tipos y rangos de los trece campos antes de construir `Microbios`. Es una buena prueba del comportamiento del autómata, pero no sustituye una prueba de contrato de datos.

## 4. Catálogo de sonido

### 4.1 Estructura y cantidad de entradas

`sonidos.json` tiene cinco claves de nivel superior: nota, efectos, ambientes, música y nota de mezcla.

| Sección | Entradas | Uso |
|---|---:|---|
| `efectos` | 11 | Recetas de efectos o un archivo de efecto. |
| `ambientes` | 6 | Ambientes en bucle por tipo de hábitat, incluido el genérico. |
| `musica` | 2 | Música de origen y música de cinemática, en archivo. |

La puerta `Sonido` solicita las tres secciones mediante `Datos.seccion("sonidos", ...)`. Esa función comprueba que cada sección exista y sea un diccionario, pero no valida las entradas que hay dentro.

### 4.2 Tipos que el sintetizador admite

`Sintesis.efecto()` admite las siguientes formas de onda:
- `seno`;
- `triangulo`;
- `cuadrada`;
- `sierra`;
- `ruido`.

El código usa seno como forma por defecto si no reconoce un valor de `onda`; eso podría ocultar un error tipográfico en un JSON. Por ello la futura validación debe rechazar valores explícitos desconocidos, aunque se permita omitir el campo cuando el comportamiento por defecto sea intencional.

`Sintesis.ambiente()` admite cuatro tipos de capa:
- `drone`;
- `ruido`;
- `burbujas`;
- `latido`.

Un tipo no reconocido no activa ninguna rama del `match`; la capa se omite silenciosamente. Esta es la razón más importante para validar los nombres de tipo antes de comenzar la síntesis: una receta mal escrita podría producir un ambiente incompleto sin que el JSON deje de parsear.

### 4.3 Campos esperados por familia

| Familia | Campos leídos por el sintetizador |
|---|---|
| Efecto (receta) | `duracion`, `pico_db`, `rms_db` opcional, `capas`. |
| Capa de efecto | `onda` opcional con defecto seno, `f`, `f_fin`, `vol`, `retraso`, `dur`, `a`, `tau`, `vib_hz`, `vib_prof`, `fc`, `fc_fin`. |
| Ambiente (receta) | `duracion` entera, `pico_db`, `rms_db` opcional, `capas`. |
| Capa `drone` | `f`, `armonicos`, `vol`, `caida`, `det`, `lfo_hz`, `lfo_prof`, `lfo_fase`. |
| Capa `ruido` | `fc`, `fc_alto`, `lfo_hz`, `lfo_prof`, `lfo_fase`, `vol`. |
| Capa `burbujas` | `densidad`, `f_min`, `f_max`, `dur_min`, `dur_max`, `barrido`, `vol`. |
| Capa `latido` | `veces`, `f`, `vol`, `dur`. |
| Música | `archivo`, `db`. |
| Efecto basado en archivo | `archivo`, `db`; la ruta debe existir y poder cargarse. |

No todos los campos de capa son obligatorios en la implementación: muchos tienen valores por defecto en `Sintesis`. La validación debe respetar esos valores por defecto y, a la vez, rechazar valores explícitos de tipo incorrecto o enums no soportados.

### 4.4 Comprobación estructural de los valores actuales

Se comparó el JSON actual con los tipos que el sintetizador reconoce:
- 11 efectos; todos sus tipos de onda explícitos son compatibles;
- 6 ambientes; todas sus capas usan los cuatro tipos reconocidos;
- 2 entradas de música contienen ruta de archivo y nivel en dB;
- no se detectaron campos numéricos con tipo no numérico entre los parámetros revisados;
- no se detectaron tipos de capa desconocidos.

Esta comprobación fue una inspección estática del contenido JSON y de las ramas de código del sintetizador; no se generó ni escuchó audio en esta sesión.

### 4.5 Prueba existente de audio

`pruebas/prueba_audio.gd` comprueba:
- existencia de buses y rutas de mezcla;
- presencia de efectos necesarios;
- generación de muestras finitas;
- límites de pico y RMS;
- ausencia de desplazamiento de continua;
- cierre de bordes para evitar chasquidos;
- duración;
- continuidad de bucles de ambiente;
- firmas espectrales distintas entre hábitats;
- determinismo con igual semilla;
- funcionamiento de la interfaz `Sonido` y ajustes de volumen.

Su propio encabezado indica que usa un controlador de audio Dummy y que nadie ha escuchado las muestras. No valida el esquema de cada receta antes de generarla ni certifica la calidad acústica percibida.

## 5. Cuándo se ejecuta la validación general

`Datos.validar_todo()` existe y recorre solamente los nombres registrados en `Datos.ESQUEMAS`. En los puntos de entrada y pruebas examinados no se encontró una llamada que la ejecute de forma automática antes de cargar la primera etapa. La búsqueda textual de la llamada tampoco produjo una referencia identificable.

No se afirma que no pueda haber una invocación dinámica desde otro módulo no examinado; lo que sí puede confirmarse es que las pruebas dedicadas de microbios y audio no la llaman y no incluyen una validación equivalente.

También se revisó la carpeta `juego/pruebas/`: existen `prueba_microbios.gd` y `prueba_audio.gd`, pero no se encontró una prueba dedicada llamada `prueba_datos.gd` ni una prueba de esquema de catálogos entre los archivos listados en esa carpeta.

## 6. Propuesta técnica para una mejora futura (no aplicada)

Esta es una recomendación documentada, no un cambio de código. El orden de menor riesgo sería:

1. **Añadir esquema para `microbios`:** exigir los trece campos numéricos y revisar rangos/relaciones entre mínimos y máximos.
2. **Añadir esquema para `sonidos`:** comprobar que existan las secciones, validar cada receta por familia y validar el tipo de cada capa contra los enums admitidos.
3. **Comprobar rutas de audio:** para recetas basadas en archivo, verificar que la ruta tenga el formato esperado y que el recurso exista antes de intentar reproducirlo.
4. **Fortalecer `v3`:** comprobar que sus tres elementos sean numéricos, como ya indica el comentario de `Datos`.
5. **Añadir una prueba dedicada de datos:** ejecutar `Datos.validar_todo()` sobre los diez catálogos y verificar también invariantes específicas de microbios y sonido.
6. **Integrarlo en CI/headless:** lanzar la prueba al revisar cambios de JSON; evitar que dependa de la escucha o de un dispositivo de audio real.
7. **Mantener una aprobación auditiva aparte:** que los datos pasen la prueba no significa que la mezcla, timbre o volumen sean aceptables para el jugador.

No conviene introducir validaciones más estrictas sin respetar los valores opcionales y los valores por defecto documentados en `Sintesis`. El objetivo es detectar errores y conservar la flexibilidad de diseño.

## 7. Archivos y SHA revisados

| Archivo | SHA Git abreviado |
|---|---|
| `juego/scripts/nucleo/datos.gd` | `1edcb7f76749` |
| `juego/scripts/etapas/celula/microbios.gd` | `f08b7bed01d3` |
| `juego/scripts/etapas/celula/sim_celula.gd` | `7919ad456eb6` |
| `juego/scripts/etapas/celula/escena_celula.gd` | `8034fd407d62` |
| `juego/scripts/nucleo/sonido.gd` | `87fcf3714849` |
| `juego/scripts/nucleo/sintesis.gd` | `7e86a8a3c828` |
| `juego/datos/microbios.json` | `b04658d09299` |
| `juego/datos/sonidos.json` | `6f560d91c526` |
| `juego/pruebas/prueba_microbios.gd` | `44457aecf5fa` |
| `juego/pruebas/prueba_audio.gd` | `f6a3b0494277` |

## 8. Estado de esta entrega

**Completado:** cobertura de los esquemas existentes; comparación de los diez JSON con el validador; lectura de los consumidores y pruebas de microbios/sonido; revisión estructural de los 13 parámetros microbianos y de las 19 recetas/entradas de sonido.

**Pendiente:** implementar esquemas dedicados, prueba de catálogos y llamada explícita en CI; ejecutar pruebas en Godot 4.7.2; validar de nuevo con fixtures mal formados; audición humana de la biblioteca sonora.

No se modificó `datos.gd`, ningún JSON, ninguna prueba ni el runtime.
