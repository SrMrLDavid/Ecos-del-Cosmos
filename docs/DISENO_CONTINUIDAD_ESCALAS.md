# Continuidad del cosmos a la célula en ORIGIN 001

Principio: **la introducción no es un vídeo; es una cámara que desciende por datos reales de la partida.** Todo lo que se ve en cada escala sale de la misma cadena de datos, y esa cadena es la que luego define el hábitat jugable.

## 1. La cadena de datos
```
Semilla de la partida
  └─► Galaxia fija (Universo, UNIVERSO=20261206) → sistema elegido por la semilla
        └─► Estrella  (clase, color, temperatura, luminosidad)
              └─► Planeta (familia, radio, masa, gravedad, temperatura, rotación, albedo, lunas, atmósfera)
                    └─► Historia de formación (nº de impactos, masa de escombros, lunas con sus órbitas)   ← ya existe (formacion_mundo)
                          └─► SITIO: un punto concreto del planeta (lat/lon) donde aparece la vida
                                └─► HÁBITAT (tipo + parámetros físicos) → MundoMicro → la protocélula
```
Contrato único: un registro **`Sitio`** que contiene todo lo anterior. En ORIGIN 002 el planeta y su historia de formación saldrán de la simulación de acreción y colisiones; el registro `Sitio` y todo lo que lo consume **no cambian**.

## 2. Qué genera la semilla y qué es fijo
| Elemento | ¿De dónde sale? | ¿Cambia por partida? |
|---|---|---|
| Galaxia y estructura del universo | Universo fijo | No |
| Sistema, estrella y color de su luz | Semilla | Sí |
| Planeta (tamaño, gravedad, temperatura, rotación, lunas, atmósfera) | Semilla + `Universo.planeta` | Sí |
| Historia de impactos y lunas | `Universo.formacion_mundo` | Sí |
| Sitio (dónde en el planeta) | Se busca en el mapa del planeta según el tipo de hábitat | Sí |
| Hábitat y microhábitats | Reglas de §3 + semilla | Sí |
| Nombres, paleta, ruido del terreno | Semilla | Sí |
| El Eco y su patrón de pulsos | Fijo (es el misterio de la historia) | No |

## 3. Cómo las características del planeta determinan el hábitat
| Dato del planeta | Efecto en el hábitat |
|---|---|
| Familia (océanico, rocoso, helado, …) y fracción de agua | Qué tipos de sitio existen: océano → fumarola; helado → océano bajo el hielo; rocoso con luna → poza de marea; rocoso sin luna → poza termal; atmósfera densa y tormentosa → gotas |
| Temperatura de equilibrio | Temperatura base del agua y cuánta energía térmica hay |
| Lunas (cantidad y órbitas) | Presencia y periodo de las mareas; calentamiento interno (grieta del océano helado) |
| Rotación | Duración del día (luz, UV, ciclo de la poza de marea) |
| Estrella (clase, luminosidad) | Color de la luz en toda la cadena e intensidad de UV |
| Atmósfera **primordial** | Color del cielo, cantidad de UV que llega (sin ozono el UV es alto), frecuencia de rayos |
| Gravedad | Altura de olas y velocidad del flujo, aspecto del planeta |
Estas reglas viven en datos (002) para poder ajustarlas sin tocar código.

## 4. Dos correcciones que esta continuidad exige (hallazgos de la auditoría)
1. **Solo 3 de los 5 hábitats son alcanzables hoy.** `buscar_mundo_inicial` exige planeta rocoso u oceánico en zona habitable con atmósfera de nitrógeno y oxígeno; por eso nunca salen el océano bajo hielo ni las gotas (comprobado: en 79 semillas aparecieron solo fumarola, poza termal y poza de marea). Se cambia por un selector de **mundos con potencial de origen de vida** que incluya mundos helados con océano interior y mundos de atmósfera densa y tormentosa. Entradas 009 y 010.
2. **Error científico:** la atmósfera de nitrógeno y oxígeno es la de un planeta con vida desde hace mucho; el oxígeno libre lo produjeron los propios organismos. Un mundo al *origen* de la vida tiene atmósfera primordial (CO₂, N₂, vapor de agua, a veces metano, sin O₂ ni ozono). Se guardará la atmósfera primordial como dato del sitio. Consecuencia narrativa y jugable: **el planeta cambiará a medida que la vida avance** (un gancho para etapas futuras). Entradas 009 y 010.

## 5. El descenso: siete niveles de una sola cámara
| # | Nivel | Qué se ve (datos que usa) | Cómo se dibuja | Escala mostrada |
|---|---|---|---|---|
| 1 | Galaxia y vecindad | Estrellas de la galaxia fija; se resalta tu estrella (`muestra_galaxia`) | Puntos y nebulosas baratos | ~10²¹ m |
| 2 | Sistema | Estrella con su color real, órbitas a escala logarítmica, el planeta y sus lunas | Esferas, anillos, luz del color estelar | ~10¹² m |
| 3 | Órbita del planeta | Planeta con su aspecto (continentes, océanos, hielo, nubes, atmósfera primordial), lunas, terminador día/noche | `PlanetaProc` de resolución según calidad | ~10⁷ m |
| 4 | Descenso por la atmósfera | Capas de nubes y color del cielo; rayos si la atmósfera es tormentosa | Capas translúcidas + niebla | ~10⁴ m |
| 5 | El sitio | Costa, océano, ladera volcánica, campo de hielo o nube, y la inmersión (agua/gota) | Escena paramétrica del sitio | ~10¹ m |
| 6 | El hábitat | La chimenea, la poza, la grieta, la gota, desde cerca (a una escala de 10⁻² m) | `DecoradoMicro` en vista amplia | ~10⁻² m |
| 7 | El parche | Aparece la protocélula: comienza el control del jugador | `MundoMicro`/`SimCelula` | ~10⁻⁶ m |
La regla de la escala en pantalla es `Escala.texto_longitud`, de modo que la regla que ve el jugador baja de años luz a micrómetros con valores reales.

**Continuidad visual:** el color de la estrella tiñe la luz en los niveles 2 a 6; el aspecto del planeta del nivel 3 usa los mismos datos que el hábitat; el sitio se marca en el planeta antes de descender (pulso en el punto exacto) y se ve ese mismo punto al llegar; la hora del día de la llegada es la fase inicial del ciclo del hábitat.

**Cómo se elige el sitio en el planeta:** `PlanetaProc` ya genera el relieve con ruido; se añade una consulta de terreno (sin construir la malla) para encontrar, según el tipo de hábitat: costa (poza de marea), océano profundo (fumarola), zona volcánica elevada (poza termal), hielo (océano bajo el hielo) o banda de nubes (gotas). El punto devuelto es el que se resalta al descender.

## 6. Presupuesto y memoria
No hay pantallas de carga dentro del descenso. Solo dos niveles están residentes a la vez: mientras se ve el nivel N se prepara el N+1 en segundo plano (ya existe el patrón de hilo + creación en el hilo principal en `PlanetaProc`), y al pasar se libera el N-1. Cada nivel declara su presupuesto (triángulos, luces, partículas) en datos y se mide en la compilación interna #5.

## 7. Narración y texto
La introducción lleva una voz/texto breve por nivel, definida como datos del secuenciador de cinemáticas (entrada 008), saltable en cualquier momento. La formación del planeta aparece solo como una línea de historia con los datos que ya existen (impactos y lunas); su simulación visual completa es ORIGIN 002.

## 8. Qué es ORIGIN 001 y qué queda para 002
Distinción: **representación funcional** (se recorre y se ve, ligada a la semilla) frente a **generación y simulación avanzadas**.
- **En ORIGIN 001, los siete niveles se recorren de verdad:** la galaxia de la partida con tu estrella resaltada (de `Universo`), el sistema con su estrella, órbitas y lunas reales de los datos, el planeta, la atmósfera, el sitio, el hábitat y el parche. Todo sale de la misma semilla y del registro `Sitio`.
- **Completo en 001:** cadena de datos y `Sitio`; selector de mundos con los 5 hábitats y atmósfera primordial; consulta de terreno; transición continua; aterrizaje en el hábitat exacto.
- **Para ORIGIN 002 (generación y simulación avanzadas):** formación del planeta por acreción y colisiones; planeta con detalle según la distancia (LOD); movimiento orbital simulado y galaxia/sistema con generación más rica. El registro `Sitio` no cambia.


## Historia de formación y colisiones — actualización 27-dic-2026

La historia de formación del planeta es un contrato de datos, no solo una cinemática: el resultado de ORIGIN 002 (masas, composición, volátiles, lunas/anillos, restos ligados/escape, atmósfera y estado térmico) alimenta el mismo `Sitio` y no cambia la cadena semilla → estrella → planeta → sitio → hábitat → célula. La atmósfera del mundo al origen debe ser primordial; no se asigna oxígeno libre como si ya hubiera una biosfera madura.

El nuevo diseño de eventos está en `DISEÑO_CATASTROFES_COLISIONES_PLANETARIAS_Y_RENACIMIENTO.md`. La versión actual de 010A solo necesita una secuencia introductoria legible y reproducible; la simulación multicuerpo completa se construye en ORIGIN 002.
