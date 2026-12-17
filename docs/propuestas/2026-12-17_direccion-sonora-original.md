# Dirección sonora original de Ecos del Cosmos

**Fecha:** 2026-12-17  
**Autor:** ChatGPT, a partir del principio «sonido como pilar» del PO y de sus comentarios sobre la mezcla de Build #8.  
**Estado:** propuesta de dirección sonora; pendiente de revisión del PO. No contiene ni autoriza incorporar grabaciones externas.

## 1. Objetivo

Crear una identidad sonora original, reconocible y variada. El problema señalado por el PO no es solo el volumen: muchos sonidos de la Build #8 se perciben similares. Por eso la prioridad siguiente es **diferenciación de timbre, movimiento, ritmo, espacio y función**, no producir más variantes que solo cambien de tono.

El sonido debe ayudar al jugador a reconocer:
- El hábitat en el que se encuentra.
- El tipo de acontecimiento que sucede.
- La presencia o reacción de organismos.
- El pulso/eco que conecta escalas y etapas.
- La navegación de la interfaz sin saturar la mezcla.

## 2. Materiales de referencia aportados por el PO

El PO aportó un archivo `Sonidos.zip` con nueve archivos, indicados como referencias que le resultan interesantes. El PO aclaró expresamente que no son de su propiedad y que **no autoriza utilizarlos literalmente**.

Inventario técnico realizado sobre el ZIP (no implica escucha subjetiva ni licencia):
| Archivo | Formato | Duración aproximada |
|---|---|---:|
| `Sonido de Agua bajo Hielo.wav` | WAV, mono, 44.1 kHz | 58.14 s |
| `Sonido bajo el Agua.mp3` | MP3, estéreo, 44.1 kHz | 22.07 s |
| `Hielo quebrado.mp3` | MP3, estéreo, 48 kHz | 3.91 s |
| `Hielo rompiendose.mp3` | MP3, estéreo, 48 kHz | 15.31 s |
| `1.mp3` | MP3, estéreo, 44.1 kHz | 268.96 s |
| `2.mp3` | MP3, estéreo, 44.1 kHz | 170.53 s |
| `3.mp3` | MP3, estéreo, 44.1 kHz | 86.75 s |
| `4.mp3` | MP3, estéreo, 44.1 kHz | 123.56 s |
| `5.mp3` | MP3, estéreo, 44.1 kHz | 84.32 s |

**Restricción de uso:**
- No copiar, recortar, editar, samplear, convertir en bucle ni incorporar esos archivos al proyecto.
- No subirlos al repositorio ni incluirlos en una build.
- No recrear una grabación concreta ni intentar clonar su forma de onda o secuencia distintiva.
- Se pueden utilizar únicamente para que el PO y el equipo describan características generales que les interesan (por ejemplo: sensación de profundidad, densidad, fragilidad o escala).
- La generación final debe partir de síntesis original, grabación propia o recursos externos con licencia verificada.
- No se conoce ni se afirma la procedencia o licencia de esos nueve archivos.

El inventario técnico no sustituye la valoración auditiva del PO. ChatGPT no afirma haber escuchado subjetivamente esos nueve archivos.

## 3. Arquitectura sonora propuesta

Separar la mezcla en capas con funciones claras:

1. **Cama ambiental:** continuidad del lugar; debe ser envolvente, no competir con efectos ni música.
2. **Eventos ambientales:** burbujas, gotas, hielo, corrientes, fricción mineral, descargas u otros eventos cortos.
3. **Señales de organismos:** variación asociada a especie, tamaño, estado, comportamiento o linaje; no asignar un sonido a cada microbio de ORIGIN 001.
4. **Eco/pulso:** motivo narrativo común que cambia su respuesta según escala y medio.
5. **Interfaz:** sonidos cortos y discretos, consistentes entre menús y juego.
6. **Cinemática/música:** composición separada, con automatización y niveles controlados; nunca debe eludir los buses generales.

La identidad no debe depender de subir o bajar el volumen. Cada capa necesita espacio frecuencial y temporal propio.

## 4. Paleta conceptual por hábitat

Estos son objetivos de diseño, no sonidos terminados ni referencias copiables:

| Hábitat | Identidad propuesta | Elementos que podrían combinarse |
|---|---|---|
| Fumarola hidrotermal | Profundidad, presión, actividad geológica | Rumor grave controlado, burbujeo irregular, fricción mineral, pequeños eventos de flujo |
| Poza termal volcánica | Calor, ciclos y superficie húmeda | Burbujas lentas, evaporación, gotas densas, intervalos de calma y actividad |
| Océano bajo el hielo | Aislamiento y resonancia amortiguada | Movimiento acuoso filtrado, resonancias largas discretas, crujidos de tensión del hielo creados originalmente |
| Poza de marea | Alternancia y exposición | Flujos que entran y salen, pequeñas salpicaduras, arrastre de partículas y silencios periódicos |
| Gotas atmosféricas | Transitoriedad y turbulencia | Gotas aisladas, lluvia irregular, viento convectivo y chasquidos eléctricos distantes |

No se debe construir cada ambiente como una única pista repetida con distinto filtro. La diferencia debe provenir de capas y ritmos con personalidad propia.

## 5. Identidad de organismos y linajes

Propuesta para versiones posteriores:
- Cada especie puede tener una firma sonora derivada de parámetros coherentes (por ejemplo, patrón rítmico, envolvente, rango tímbrico o estructura de pulsos).
- Los organismos cercanos pueden compartir una familia de timbres si comparten rasgos o linaje.
- Diferencias individuales deben ser sutiles; no crear cientos de sonidos simultáneos.
- La firma se activa solo en eventos significativos (respuesta, cortejo, alarma, coordinación, descubrimiento), no como vocalización continua.
- Para ORIGIN 001, priorizar la claridad de la respuesta al Eco y del ambiente. No asignar sonido individual al microbio sensorial todavía.

La bioacústica terrestre no debe utilizarse para afirmar que una protocélula temprana producía sonidos audibles. La firma del Eco y sus señales pueden ser ficción [F], y las señales microbianas reales deben documentarse por mecanismo y organismo.

## 6. Mezcla y validación

Mantener separadas las mediciones:
- Pico de muestra en dBFS.
- Pico verdadero en dBTP.
- Sonoridad integrada en LUFS.
- RMS en dBFS, si se necesita para diagnóstico.

No comparar dBFS, dBTP y LUFS como si fueran la misma magnitud. No imponer aún un objetivo único de sonoridad para todos los contenidos; dependerá del tipo de sonido y de la mezcla.

Validación mínima antes de aprobar:
1. Escuchar cada categoría por separado.
2. Escuchar capas juntas dentro del juego.
3. Probar altavoz de teléfono, auriculares y PC.
4. Revisar transiciones, bucles, picos y sonidos simultáneos.
5. Confirmar que la música no oculta señales importantes y que los ambientes no fatigan.
6. Repetir en Moto G54 cuando el PO pueda probarlo.

**Estado actual:** las mediciones de Build #8 están registradas por Claude, pero el PO no ha aprobado el carácter ni el equilibrio final. La versión de mezcla y la experiencia auditiva real siguen pendientes de validación.

## 7. Flujo de producción sin copiar referencias

1. Describir en texto qué sensación se busca.
2. Definir qué función de juego debe cumplir el sonido.
3. Crear una receta original de síntesis o grabación.
4. Generar varias opciones claramente diferentes en textura/estructura, no solo en altura.
5. Compararlas en la escena real y en contexto de mezcla.
6. Registrar origen, autoría y licencia de cada recurso.
7. Solo después del visto bueno del PO incorporar a la rama correspondiente.

## 8. Registro de procedencia

Para cada recurso final:
- Identificador de recurso.
- Método de creación (síntesis, grabación propia, recurso externo).
- Autor/fuente.
- Licencia y condiciones.
- Modificaciones realizadas.
- Uso dentro del juego.
- Fecha y versión.

Los audios del ZIP de referencia no deben aparecer como activos del proyecto ni en `CREDITOS.md`; no son recursos incorporados.

## 9. Pendiente del PO

- Describir qué sensaciones concretas le interesan de cada referencia.
- Escuchar y aprobar las muestras originales nuevas.
- Aprobar el grado de diferencia entre ambientes.
- Definir posteriormente si el Eco debe usar una firma constante o adaptarse al medio.

**Conclusión:** la prioridad es construir una paleta sonora propia, reconocible y no fatigante. Las referencias sirven para conversar sobre dirección, nunca como archivos para reutilizar.
