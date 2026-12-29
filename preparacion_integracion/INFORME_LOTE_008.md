# Lote 008 — ciclo vital, reproducción y linaje

**Estado:** contratos y datos preparados; fuera del runtime.  
**Fecha:** 28-dic-2026.  
**Rama:** `preparacion/integracion-capacidades-v1`.

## Fuentes de Ecos examinadas

- `juego/scripts/etapas/celula/sim_celula.gd`: `dividir()` solo se permite desde fase `lista`; aumenta el contador, crea dos posiciones hijas, cambia a `dividida` y reinicia las tres cargas químicas.
- `juego/scripts/etapas/celula/escena_celula.gd`: `_hijas()` crea dos nodos `Criatura` y aplica a ambos el mismo diccionario `genoma`. La primera división tiene una microcinemática propia.
- `juego/scripts/etapas/celula/genoma.gd`: `inicial`, `tiene`, `con_parte` y `preparar` describen y representan partes; no se encontró recombinación, dominancia/recesividad, mutación heredable ni linaje en este archivo.
- `juego/scripts/etapas/celula/microbios.gd`: el encabezado declara que esos microbios no comen, no se reproducen, no atacan ni persiguen; su estado se recalcula desde la semilla y no se guarda.
- `juego/scripts/nucleo/partida.gd`: la versión 2 persiste semilla, etapa, etapas completadas, pulsos, mejoras, ADN, posición macroscópica y segundos jugados; no contiene identidades de organismos ni parentesco.
- `juego/scripts/nucleo/etapas.gd`: protocélula es la única etapa marcada jugable; procariota, eucariota, colonia, animal pequeño y criatura están planeadas.
- Fuente histórica de diseño: `archivo/GENESIS/documentos/Ecos_del_Cosmos_concepto_completo29.txt`, sección 4; el Registro Maestro 001–023 repite esa propuesta. No se consideran código runtime.

## Requisitos de diseño recuperados de la fuente histórica

El concepto describe evolución por selección, mutación y herencia; adaptaciones con ventajas, límites y costes; IA autónoma con alimentación, huida, caza, descanso, migración, territorio, búsqueda de pareja, nidos y crianza; poblaciones lejanas con simulación resumida; compatibilidad reproductiva mediante señales, genética y frecuencias; descendientes con combinación de rasgos y variaciones; reproducción abstracta sin contenido sexual explícito; huevos, sacos vitales o gestación; cuidado de crías; árboles familiares y filogenéticos; privacidad y consentimiento en vínculos entre jugadores. Son requisitos de diseño, no funciones ya implementadas.

## Decisiones de arquitectura

1. La fisión celular actual se conserva como primer mecanismo reproductivo jugable; no se sustituye por un sistema sexual ni se le añade mutación automática sin decisión biológica.
2. El catálogo separa **mecanismo reproductivo** (fisión, gemación, fragmentación, esporas, partenogénesis, hermafroditismo cruzado, sexual) de **modo de nacimiento/desarrollo** (división directa, yema, fragmento, espora, huevo, saco vital o gestación).
3. Cada especie/linaje podrá declarar un ciclo vital propio. No todas las especies tienen que pasar por huevo, gestación, juventud o adultez del mismo modo.
4. El registro de linaje conserva procedencia y resultados heredados, pero no decide recombinación, dominancia, mutación ni compatibilidad. Esos algoritmos deberán ser específicos, comprobables y científicamente coherentes con la biología ficticia.
5. Los árboles familiares y filogenéticos serán vistas distintas: parentesco directo frente a historia evolutiva acumulada.
6. La persistencia de organismos y linajes requiere una migración versionada de guardados; no se modifica `Partida.VERSION` ni se añade estado persistente al runtime en este lote.
7. La reproducción entre jugadores requerirá reglas explícitas de consentimiento, privacidad, control de descendientes y propiedad; se preparan como requisitos, no como funciones activas.
8. Los costes y la población se gestionarán con simulación selectiva/LOD; no se debe simular a todos los organismos lejanos con el mismo detalle que al jugador.

## Artefactos creados

- `contratos/estrategia_reproductiva.gd`: valida mecanismo, participantes, modo de nacimiento y modelo de variación.
- `contratos/perfil_ciclo_vital.gd`: valida secuencia ordenada de etapas y cuidados.
- `contratos/registro_linaje.gd`: valida IDs, progenitores, generación, rasgos heredados y variaciones sin calcular genética.
- `datos/estrategias_reproductivas.json`: catálogo que distingue la fisión actual de estrategias propuestas.
- `datos/perfiles_ciclo_vital.json`: flujo actual de protocélula, autómata microbiano no reproductivo y perfiles ovíparo, vivíparo y hermafrodita propuestos.
- `datos/mapa_reproduccion_actual.json`: evidencia y límites de los sistemas existentes.
- `datos/pruebas_ciclo_reproductivo.json`: casos declarativos positivos/negativos para estrategia, ciclo y linaje.

## Validación realizada y pendiente

- Los cuatro JSON se parsearon correctamente: 8 estrategias con IDs únicos, 4 perfiles con estrategias existentes, 6 casos de estrategia, 4 casos de perfil y 3 casos de linaje. Los casos negativos incluyen definiciones completas; se comprobaron las referencias de los casos positivos.
- GDScript no se ha parseado ni ejecutado con Godot 4.7.2; no se afirma compilación.
- Pendiente: validadores headless, pruebas de migración de guardados, herencia de rasgos y comportamiento de poblaciones con LOD.
- Pendiente de diseño: distinguir compatibilidad biológica, señales de cortejo, consentimiento multijugador y control de descendientes sin asumir un modelo universal.
- No se modificó `juego/`, escenas, autoloads ni partidas guardadas.
