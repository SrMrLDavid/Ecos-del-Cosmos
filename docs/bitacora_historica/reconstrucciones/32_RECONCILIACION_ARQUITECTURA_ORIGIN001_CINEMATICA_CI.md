# Reconciliación 32 — arquitectura actual, ORIGIN 001 y cinemática cósmica

**Corte de código:** `main` SHA `a09e6102446679c040c282407b2ab6171a47163c`.  
**CI comprobada:** run #94, ID `52200553840`, commit `be8f6650700fdf9eaab455421fe5844cdcf45681`.  
**Rama documental:** `archivo/bitacora-maestra-2026-12-28`.  
**Alcance:** comparación del Anexo 14 y ORIGIN 001/002 con la arquitectura, escenas, pruebas y evidencia visual actuales. No modifica código, escenas, runtime ni guardados.

## 1. Resumen ejecutivo

La arquitectura actual **sí tiene una base modular real**: núcleo, datos, escalas, etapas, persistencia, eventos, audio, entrada, vistas y simulación celular. No es ya el prototipo antiguo de una sola escena. Sin embargo:
- El estado de partida se concentra en clases estáticas (`Partida`, `Datos`, `Etapas`, `Eventos`) y no en un objeto `Sesion` aislado.
- Hay tres autoloads (`Cargador`, `DetectorEntrada`, `ConsolaAdmin`); el resto se inicializa o consume como clases estáticas.
- El flujo ejecutable actual es aviso → menú → introducción cósmica → escena de protocélula. La tabla tiene seis etapas, pero solo Protocélula está marcada jugable.
- El menú actual muestra una célula y partículas en un entorno 3D; no es todavía el menú-universo dinámico que el PO desea.
- La cinemática inicial ya tiene selección determinista de sucesos y un modelo simplificado de impacto/fractura/reacreción. No equivale a la simulación multicuerpo completa de ORIGIN 002.
- La prueba de contacto y la captura visual de CI sí demuestran una colisión real en la rama de impacto para una semilla concreta. La presentación sigue siendo modesta y no demuestra aceptación artística ni que todos los tipos de evento deban colisionar.

## 2. Anexo 14 frente a la arquitectura actual

El Anexo 14 (Reconstrucción 26, líneas 3649–3795) pedía arquitectura modular, un primer bucle jugable, migración gradual de referencias HTML y separación de C.I.S.P.P.H. Sus afirmaciones son históricas y no se deben copiar como estado actual.

| Tema | Anexo 14 / diseño histórico | Main actual | Reconciliación |
|---|---|---|---|
| Núcleo | Sesión, sistemas desacoplados y bucle jugable en Oryos | `Partida`, `Partidas`, `Datos`, `Etapas`, `Eventos`, `Registro`, `Escala`; inicialización por `Cargador` | La modularidad sí existe, pero el estado global es estático y el mundo inicial ya no debe asumirse Oryos fijo |
| Entrada | Migración gradual de prototipo HTML hacia Godot | Proyecto Godot 4.7.2 con escenas y scripts separados; HTML solo como referencia histórica | Mantener Godot como runtime; usar HTML para recuperar ideas y comportamiento, no como dependencia |
| Primera partida | Bucle jugable de etapa inicial en Oryos | `Partida.nueva()` crea semilla y `Partida.mundo()` deriva planeta/hábitat desde el universo base | Diseño actualizado: partida determinista por semilla; no volver a forzar Oryos sin decisión del PO |
| Etapas | Evolución modular por etapa | `Etapas.LISTA` registra seis etapas; solo Protocélula está jugable | El armazón existe; no presentar las etapas futuras como contenido funcional |
| Persistencia | Ranuras, continuidad y progreso | Tres ranuras, hash de integridad, escritura temporal, copia de respaldo, migración e importación/exportación | Base sólida para progreso actual; no demuestra persistencia de población mundial compartida |
| Audio | Audio orgánico integrado | `Sonido` usa catálogos JSON y buses de audio; CI ejecuta pruebas de audio | Conservar; la calidad orgánica final requiere escucha del PO en dispositivos |
| C.I.S.P.P.H. | Separación explícita | Sin dependencia funcional de C.I.S.P.P.H. en el proyecto Godot | Mantener repositorio y tableros separados; la única coincidencia Trello `index.html` de C.I.S.P.P.H. fue excluida |

## 3. Flujo real de arranque y arquitectura

### 3.1 Proyecto y autoloads

`juego/project.godot` establece `res://escenas/aviso.tscn` como escena principal. Declara tres autoloads:
- `Cargador` — inicializa servicios, controla transiciones y carga escenas.
- `DetectorEntrada` — detecta entrada/dispositivo y capacidades.
- `ConsolaAdmin` — diagnóstico y herramientas administrativas.

`Cargador` inicializa Ajustes, Localización, Sonido, Registro, Partidas, Entrada y Calidad. Las clases estáticas (`Partida`, `Partidas`, `Datos`, `Eventos`, `Etapas`, `Escala`, `Registro`) no son autoloads independientes; son módulos consumidos por las vistas/sistemas.

### 3.2 Flujo de escena

1. `aviso.tscn` presenta el aviso inicial.
2. `menu.tscn` ofrece nueva partida, continuar/ranuras y opciones.
3. Nueva partida llama a `Partida.nueva()` y abre `inicio.tscn`.
4. `inicio.tscn` usa `CinematicaInicio` para el recorrido cósmico.
5. Al terminar, `Partida.registrar_traspaso_inicio()` transfiere posición/cámara/semilla a `origen.tscn`.
6. `origen.tscn` aloja la etapa Protocélula.

El flujo es modular por escena, pero la puesta en escena cósmica concentra más de mil líneas en `scripts/vista/cinematica_inicio.gd`; `menu.gd` y `escena_celula.gd` también son scripts extensos. No son prueba de mala arquitectura por sí solos, pero sí candidatos para dividir responsabilidades con pruebas de regresión antes de añadir nuevas fases.

### 3.3 Estado y persistencia

`Partida` mantiene semilla, etapa, etapas completadas, pulsos, mejoras, ADN, coordenada macro y tiempo. `Partida.UNIVERSO` usa una semilla base fija (`20261206`); `Partida.nueva()` elige una semilla de partida y `Partida.mundo()` consulta el universo para determinar el mundo/hábitat inicial.

`Partidas` mantiene tres ranuras y protección frente a escrituras incompletas, integridad/hash, copia de respaldo, migraciones y recuperación. Esto es persistencia local. No existe evidencia de sincronización de un universo compartido entre jugadores, servidor autoritativo, identidad global de planeta o persistencia de población multiusuario.

**Requisito del PO aún no resuelto por el código:** el diseño de universo común con planetas de inicio distintos y sin habitantes necesita separar semilla base del universo, semilla/ubicación del jugador, estado ecológico inicial y persistencia compartida. La generación determinista local es un fundamento, no una red EVE-like.

## 4. Etapas y menú

- `Etapas.LISTA` contiene seis etapas; solo la entrada Protocélula tiene `jugable=true`. Las demás son estructura futura.
- El menú actual es 3D y dinámico: célula viva, partículas, interfaz y opciones. No es todavía un panorama de universo que se desplace y permita acercamientos a galaxias, agujeros negros, sistemas y planetas.
- El deseo de un menú-universo no debe implementarse copiando el menú de Spore. La arquitectura actual puede recibir un nuevo director de cámara y un entorno procedural, pero antes se debe acordar cómo se conecta a la generación de partida y a la cinemática de inicio.
- La escena antigua `principal.tscn` no se encuentra en las rutas actuales consultadas del proyecto `juego/`; el punto de entrada vigente es `aviso.tscn`. No reactivar la antigua escena por su nombre sin revisar su procedencia y dependencias.

## 5. Cinemática de inicio y tipos de evento

`CinematicaInicio` presenta seis fases de escala: expansión cósmica, galaxia, sistema joven, evento de impacto/encuentro, planeta en evolución/enfriamiento y transición al hábitat/célula. Usa una semilla reproducible y mantiene continuidad de cuerpos/cámara entre sistema e impacto.

`CatalogoEventosCosmicos` define tres sucesos:
1. `impacto_protoplanetario` — contacto físico visual y fractura.
2. `encuentro_cercano` — cuerpos pasan sin contacto.
3. `sin_gran_colision` — no ocurre gran impacto durante esa ventana.

La selección es determinista por semilla. El catálogo indica explícitamente que los pesos son parámetros de diseño del prototipo y no frecuencias astrofísicas calibradas. Por tanto, una secuencia rotulada «encuentro cercano» no debe forzarse a explotar; una secuencia rotulada «impacto protoplanetario» sí debe mostrar contacto.

## 6. Modelo de colisión: lo que hace y lo que no hace

`ModeloColisionCosmica` (blob SHA `e412f7ccd293e69c7e7f709c0ceb8a9f8408779e`) es una clase pura `RefCounted` sin nodos ni dibujo. Devuelve un reparto determinista de masa:
- remanente/reacreción;
- restos ligados;
- material sólido que escapa;
- gas que escapa;
- número de fragmentos/satélites y destino simplificado del impactor.

El modelo limita el remanente a un mínimo del 52% y conserva el balance de masa dentro de tolerancia. No es hidrodinámica, gravedad N-body, ecuación de estado ni predicción astrofísica. La vista usa el resultado para construir la coreografía. La matriz funcional actual añade tres límites concretos: la escena crea un solo proyectil principal aunque muestre varios cuerpos orbitales; `T_ENTRE_CHOQUES` no se consume y `cantidad_satelites` no se lee. El modelo puede calcular destinos de masa que la coreografía todavía no representa como satélites o impactos múltiples.

La clase está en `scripts/vista/` aunque es un modelo puro; `docs/ARQUITECTURA.md` propone evaluar moverla a `scripts/ciencia/` en una estabilización posterior. No crear una segunda clase ni duplicar su lógica durante esa migración.

## 7. Evidencia de CI y prueba de colisión

### 7.1 Ejecución verificada

- Workflow: **Ecos del Cosmos — Godot 4.7.2 validation**.
- Run #94, ID `52200553840`, commit `be8f6650700fdf9eaab455421fe5844cdcf45681`.
- Estado GitHub: `completed / success`; job `validate` y sus pasos completados.
- Los logs contienen 32 grupos de pruebas: 28 `prueba_*.gd` de SceneTree y cuatro `node-prueba_*.gd`. No hay líneas `FALLO` en el log. Entre las pruebas se ejecutaron `prueba_cinematica_fases`, `prueba_modelo_colision_cosmica`, `prueba_traspaso_cinematica`, `prueba_universo`, `prueba_celula`, `prueba_microbios`, `prueba_genoma_dieta` y pruebas de audio.
- `prueba_cinematica_fases`: `RESULTADO fallos=0`.
- `prueba_modelo_colision_cosmica`: `RESULTADO fallos=0`.
- Captura de apertura: `RESULTADO apertura fallos=0`.
- Captura de microcinemática de división: `RESULTADO microcinematica_visual fallos=0`.
- El artefacto visual contiene 50 PNG: 16 capturas de apertura, 16 copias de diagnóstico, 8 pantallas/UI, 4 microcinemáticas, 2 cargas y 4 dioramas.
- El artefacto de fuente de prueba (26,6 MB) y el artefacto visual (7,77 MB) son salidas de CI; no son un ZIP de aceptación del PO ni una prueba en el teléfono del PO.

La comparación entre el commit de CI `be8f665...` y el HEAD actual `a09e610...` tiene 68 commits de diferencia y ningún archivo cambiado bajo `juego/`. Por ello, la evidencia de CI corresponde al mismo árbol de código de juego que se inspeccionó en este corte, aunque no sustituye una nueva ejecución ni prueba de hardware del usuario.

### 7.2 Qué verifica exactamente el test de impacto

`prueba_cinematica_fases.gd` comprueba:
- existen semillas reproducibles para impacto, encuentro cercano y ausencia de gran colisión;
- sin cuerpos secundarios no se inventa un impacto;
- objetivo e impactor conservan identidad al pasar de órbita a la fase de impacto;
- la trayectoria se calcula con la pose de cámara prevista al contacto;
- la distancia final produce solapamiento adicional, no simple tangencia;
- el centro del impactor cruza la superficie del planeta y el impacto queda alineado con el hemisferio visible;
- el contacto activa fractura visual con 10–24 fragmentos y oculta temporalmente la superficie intacta;
- la reacreción y los restos ligados aparecen después, sin un anillo toroidal artificial.

La semilla de captura `741` selecciona `impacto_protoplanetario`. Las capturas `apertura_cap_24_0.png`, `24_45.png`, `24_5.png`, `25_0.png`, `26_0.png` y `28_0.png` muestran aproximación, penetración, fragmentación y reacreción.

### 7.3 Evaluación visual separada de la prueba geométrica

En la secuencia revisada, el impactor sí se superpone al planeta y luego la superficie se fragmenta. No es un sobrevuelo. Sin embargo:
- el destello del contacto es débil o casi inexistente en la captura;
- la fractura se lee como un grupo de fragmentos relativamente pequeños y partículas anaranjadas, no como una explosión potente;
- el encuadre es legible, pero el planeta no muestra aún una deformación/pluma de material convincente a la escala visual deseada;
- la reacreción queda como partículas y marcas, no como una secuencia física rica.

**Dictamen:** el criterio geométrico de contacto está cubierto por código y CI; la calidad artística de la explosión sigue pendiente de revisión/aceptación del PO. El test no puede declarar resuelta la crítica visual original.

## 8. Señales de mantenimiento en los logs

El workflow termina en éxito y no registra fallos de aserción, pero el log contiene mensajes que deben conservarse:
- errores de apertura de los tres archivos `.translation` al inicio de importación, antes de que termine el proceso de importación; las pruebas posteriores de localización pasan;
- mensajes `Decompression failed` y errores de escritura a `/proc/no_se_puede_escribir` dentro de pruebas negativas de persistencia/importación;
- avisos de una asignación RID filtrada y de recursos aún en uso al terminar algunas pruebas/capturas.

Los errores de descompresión y de ruta no escribible parecen formar parte de los casos negativos que comprueban manejo seguro de datos inválidos; no se cuentan como fallos de aserción. Las fugas RID/recursos y el orden de importación de traducciones sí deben seguirse como limpieza técnica.

## 9. Discrepancia de documentación de pruebas

`docs/MATRIZ_COBERTURA_PRUEBAS_MAIN.md` declara 23 pruebas SceneTree y cuatro Node. El workflow #94 ejecutó 28 pruebas SceneTree y cuatro Node (32 grupos en total). La matriz de cobertura no estaba sincronizada con el workflow real. Se preparó la corrección en esta rama documental (`docs/MATRIZ_COBERTURA_PRUEBAS_MAIN.md`), incorporando las cuatro pruebas SceneTree adicionales, los cuatro wrappers Node y el estado de `prueba_jugable`. Main sigue intacto hasta que el PO revise la PR.

También `docs/ARQUITECTURA.md` dice que solo `Partida`, `Ajustes` y `Datos` tocan archivos, pero `Partidas` implementa las ranuras/archivos de guardado. Esa regla debe corregirse para incluir `Partidas` o precisar que `Partida` coordina y `Partidas` realiza la persistencia; la corrección no se ha aplicado a main.

## 10. Brechas y ruta segura

1. Mantener la división entre evento impacto, encuentro cercano y ausencia de gran colisión, pero mostrar con claridad el nombre/tipo de suceso.
2. Mejorar el impacto artístico: destello breve controlado, deformación, eyección de fragmentos con tamaños/rotaciones variados, polvo/gas, vibración de cámara moderada y reacreción legible. No convertir cada encuentro cercano en impacto.
3. Mantener modelo determinista y presupuesto de Compatibility; medir overdraw, partículas y memoria antes de añadir efectos.
4. Reprobar la secuencia en varias semillas de impacto y de no impacto, capturar fotogramas y comparar continuidad.
5. Separar, cuando sea seguro, dirección de cámara, selector de evento, modelo físico de juego y coreografía de fragmentos, preservando pruebas y evitando duplicación.
6. Considerar una abstracción de sesión por encima de `Partida` estática solo cuando se diseñen población persistente, linajes y universo compartido; no reescribir el núcleo ahora.
7. Completar la política de estado ecológico inicial: cada partida debe empezar en un mundo sin población preexistente si ese requisito se mantiene; la generación local actual no es aún universo online compartido.
8. Diseñar el menú-universo como sistema nuevo, no como reemplazo improvisado del menú actual: mantener el menú existente funcional hasta que el nuevo pase pruebas de entrada, cámara, rendimiento y accesibilidad.
9. Sincronizar matriz de pruebas y arquitectura documental con la ejecución real del workflow.

**No se recomienda refactorizar ni cambiar código ahora.** La prioridad es cerrar documentación, recuperar archivos faltantes y acordar criterios visuales; la implementación posterior debe conservar la colisión ya verificada y mejorar su lectura artística.


## 11. Coherencia de semilla entre historia cósmica, cinemática y partida

La cuarta consolidación formula un requisito de continuidad procedural que complementa las pruebas de cinemática actuales:

- La introducción universal puede mostrar una secuencia común del origen del universo y su expansión inicial.
- Desde la formación de galaxias en adelante, cada partida utiliza una semilla propia para producir su historia cósmica y mundo inicial.
- La semilla determina la galaxia/ubicación, sistema estelar, estrellas, planetas, lunas y órbitas; también la historia geológica, océanos/continentes, atmósfera, volcanismo, impactos, temperatura, química, región inicial y microhábitat.
- La cinemática y el gameplay deben consultar los mismos datos generados. No se debe mostrar un planeta en la película y generar otro al tomar el control.
- Los sucesos narrados —impactos, formación de océanos o actividad volcánica— deben pertenecer a la historia del planeta de esa partida, no ser decorado independiente.
- La semilla se guarda con la partida y debe reconstruir el mismo universo al cargar. Una partida nueva genera otra semilla/universo.
- La transición del último plano al primer instante jugable debe conservar célula, posición, orientación y cámara. Se propuso un match cut con destello/disolución breve, evitando mantener dos mundos 3D completos en paralelo por coste.

La fuente presenta como ejemplos un mundo oceánico con islas volcánicas y aguas templadas, y un mundo frío con océano bajo hielo y región geotérmica. Son escenarios ilustrativos, no mundos canónicos.

**Estado:** requisito/dirección histórica. En aquel corte se informó que la partida conservaba semilla y el genoma inicial era reproducible, pero la continuidad espacial/visual exacta entre cinemática y gameplay seguía pendiente. No asumir que el requisito completo está implementado sin probar varias semillas, carga/guardado y correspondencia de sucesos.

