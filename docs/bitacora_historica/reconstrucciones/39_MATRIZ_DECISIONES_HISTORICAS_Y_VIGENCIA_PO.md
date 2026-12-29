# Reconstrucción 39 — matriz de decisiones históricas y vigencia frente al Product Owner

**Corte:** 29-dic-2026.  
**Fuentes:** Registro Maestro 1.6 (14-oct-2026), especialmente §§ 52–54 y anexos 13–14; instrucciones posteriores del PO recuperadas de conversaciones de 14–20-oct y 22–29-dic-2026; contexto vigente de ORIGIN/010A.  
**Propósito:** separar reglas de trabajo válidas en su etapa, decisiones que siguen vigentes, cambios de alcance y propuestas que nunca fueron aprobadas como producto.  
**Límite:** esta matriz no cambia arquitectura ni aprueba mecánicas; no sustituye una decisión nueva y explícita del PO.

## 1. Claves de estado

- **VIGENTE:** respaldado por una instrucción posterior explícita o reiterada.
- **VIGENTE CON ALCANCE:** sigue aplicando solo a una versión, laboratorio, módulo o condición concreta.
- **HISTÓRICO / SUPERADO:** describe correctamente una etapa pasada, pero no gobierna por sí solo la línea actual.
- **PROPUESTA NO APROBADA:** el Registro 1.6 lo presenta como plan/idea; no hay aceptación que permita declararlo requisito implementado.
- **PENDIENTE DE DECISIÓN:** las fuentes muestran más de una dirección o no hay decisión final inequívoca.
- **NO CONFUNDIR:** existen líneas de proyecto/entradas distintas que comparten nombres o números.

## 2. Matriz de decisiones y vigencia

| ID | Tema | Registro 1.6 (14-oct) | Instrucción/estado posterior del PO | Estado al 29-dic | Tratamiento |
|---|---|---|---|---|---|
| D-01 | Preservar historia e ideas | §52.14: bitácora exhaustiva; no borrar ideas antiguas al cambiar roadmap | 15-oct: conservar todas las ideas históricas y nuevas, distinguiendo confirmadas/ideas/pendientes. 28–29-dic: integrar sin perder procedencia | **VIGENTE** | Mantener originales, versiones, procedencia y estados. Las ideas antiguas no se convierten automáticamente en requisitos activos. |
| D-02 | Separación C.I.S.P.P.H. | §§52.9, 54 y anexo 14: proyecto académico separado; integración solo con aprobación expresa del profesor | Instrucciones posteriores reiteran que C.I.S.P.P.H. es independiente y no debe mezclarse con Ecos | **VIGENTE** | No copiar datos, requisitos, archivos académicos ni lógica de negocio a Ecos. Reutilizar aprendizajes generales solo sin mezclar proyectos y con justificación. |
| D-03 | Proteger la base 2D de octubre | §52.1 y anexos 13–14: conservar escena principal/F5; 3D como laboratorio separado hasta probar bucle integrado | Diciembre: nueva línea ORIGIN/PROTOTYPE con universo/cinemática y desarrollo de escala 3D; el PO quiere conservar la visión completa | **VIGENTE CON ALCANCE / PENDIENTE DE ARQUITECTURA GLOBAL** | La regla protege el artefacto 2D histórico y sus capacidades; no prohíbe universalmente desarrollar 3D. No borrar ni sustituir la base anterior por inferencia. |
| D-04 | No sobrescribir entregas ni guardados | §52.2, §52.5 y anexos: copias/ZIP independientes; migración por copia; no borrar partidas | Diciembre: PR/ramas/respaldos antes de cambios, no integrar main sin revisión y preservar contenido útil | **VIGENTE** | Mantener ramas, commits, paquetes y guardados identificables; migraciones explícitas; no destruir datos durante pruebas. |
| D-05 | Modularidad incremental | §52.4, §52.6 y anexo 14: inventariar dependencias; extraer módulos pequeños; no reescribir anfitriones completos | Reiterado por el PO: evitar cambios destructivos, conservar funciones y mejorar/reutilizar lo existente | **VIGENTE** | Antes de mover/reescribir: mapa de escenas, señales, scripts, datos, guardados y dependencias. Cambios acotados con regresión. |
| D-06 | Estados de evidencia | §52.7 y §52.15: distinguir preparado, revisión estática, ejecución del creador, prueba parcial y evidencia concreta | PO exige no declarar completa una tarea por inferencia; la aceptación 010A corresponde al usuario | **VIGENTE** | Cada afirmación debe citar SHA/artefacto, tipo de prueba y alcance. CI no sustituye ejecución manual ni aceptación del PO. |
| D-07 | Originalidad y referencias | §52.11 y §53: usar juegos como referencias de sensación/mecánica, no copiar nombres, personajes, interfaces, música o contenido | PO mantiene Spore y No Man’s Sky como inspiraciones primarias, junto a otras obras; pide identidad original y legalidad | **VIGENTE** | Registrar la fuente de inspiración y la transformación original. No importar recursos protegidos ni asumir que un repositorio público es libre. |
| D-08 | Hardware bajo y rendimiento | §§1, 18 y 52.12–13: referencia Radeon HD 4300/4500; 2 GB/menos de 500 MB como metas no garantizadas | PO reitera dispositivos de gama baja, PC/consolas/móviles y herramientas gratuitas | **VIGENTE COMO RESTRICCIÓN / METAS POR MEDIR** | No prometer mínimos ni tamaño final sin pruebas. Medir RAM/FPS/importación en hardware y perfiles concretos. |
| D-09 | Perspectiva/arquitectura 2D–2.5D–3D | En octubre, 2D principal y prototipos 3D aislados; anexos proponen low-poly separado | La visión y el trabajo de diciembre incorporan universo procedural, cinemática y evolución a escala cósmica; el PO busca arte 3D artesanal/stop-motion | **PENDIENTE DE DECISIÓN ARQUITECTÓNICA INTEGRAL** | No resolver solo por el Registro 1.6. Mantener distinción entre capas/etapas; comparar runtime y experiencia actual antes de decidir integración. |
| D-10 | Pixel art / retro / dreamcore | §55 y anexos: referencias de pixel art, retro, dreamcore, liminal y low-poly | PO posterior define dirección artesanal: plastilina, papel, cartón, madera, stop-motion, semi-realista/cartoon; critica paneles planos y estética neón lisa | **HISTÓRICO / SUPERADO COMO DIRECCIÓN PRINCIPAL** | Conservar pixel/retro como antecedente o recurso contextual si encaja; dirección principal vigente debe reflejar materialidad artesanal. No borrar assets viejos sin auditar reutilización. |
| D-11 | Audio procedural y Ecos | Entradas 012–016: perfiles, frecuencias, Estática, señales; necesidad de escucha real y alternativa visual | PO posterior pide sonido orgánico/natural, variado, coherente con el mundo; evitar beeps sintéticos repetitivos o audio genérico | **VIGENTE CON REDISEÑO** | Conservar ideas reutilizables, rediseñar timbres, variación, contexto y mezcla. La prueba visual no valida el sonido; mantener accesibilidad visual. |
| D-12 | Ecos como comunicación ecológica | §2823: timbre/ritmo/intervalo/intensidad/contexto, firma individual y respuesta de especies | PO mantiene comunicación orgánica por ecos/resonancia y quiere ondas sutiles que interactúen con el entorno | **VIGENTE COMO OBJETIVO** | Convertirlo en requisitos medibles: alcance, propagación/materiales/obstáculos, respuesta conductual y accesibilidad. No declarar IA ecológica completa sin pruebas. |
| D-13 | Protocolo de Umbral / parqueadero | §§51–54 y Entrada 023: misión opcional; escena inmersiva 2D propuesta, expedientes UM-01–03 y puestos U-01–06 | PO confirma que C.I.S.P.P.H. es separado; no hay orden posterior para convertir Umbral en prioridad central del juego | **VIGENTE CON ALCANCE HISTÓRICO / PRIORIDAD NO CONFIRMADA** | Mantener misión e historial como contenido propio del juego, sin importar el proyecto académico. No desplazar prioridades actuales sin nueva instrucción. |
| D-14 | HTML/Canvas y portado gradual | §3624 y anexo 14: referencia funcional; portar por fases a Godot, no importar de golpe | PO reconoce que prototipo y scripts originales se perdieron y son obsoletos; acepta conservar el registro escrito | **HISTÓRICO / NO ES PRIORIDAD DE RECUPERACIÓN** | No reconstruir HTML ni scripts desde descripciones. Extraer solo ideas aún útiles y revalidarlas frente al diseño actual. |
| D-15 | Bucle jugable temprano Oryos | Anexos 13–14: explorar, recoger, escanear, vincular Eco, fabricar, refugio y guardar | Línea posterior reiniciada en diciembre tiene otro punto de partida y secuencia (ORIGIN 001); PO no quiere repetir bloques ya completados | **HISTÓRICO / NO REINICIAR AUTOMÁTICAMENTE** | Verificar si los sistemas están presentes o superados en runtime antes de planificarlos otra vez. |
| D-16 | Numeración de entradas | Registro 1.6 contiene Entradas 001–023 de octubre | PO rechazó aceptar automáticamente Entradas 024–038; línea de diciembre se denomina ORIGIN 001, con 010A antes de 010B | **NO CONFUNDIR — VIGENTE** | Toda entrada debe incluir línea, fecha, rama y artefacto. No mezclar GENESIS/EON, entradas octubre y ORIGIN diciembre. |
| D-17 | 010A antes de 010B | No existe en Registro 1.6; pertenece a línea posterior | PO estableció que ChatGPT cierre 010A, entregue ZIP y criterios claros, y espere aceptación expresa antes de 010B | **VIGENTE Y BLOQUEANTE** | BIT-001 documental no equivale a aceptación de 010A. No iniciar 010B ni afirmar que 010A está aceptada. |
| D-18 | Colisiones/cinemática cósmica | Anexos y matrices registran sobrevuelo/rozamiento y pruebas de contacto limitadas | PO reportó que cuerpos se rozan/pasan de lado y no se ve una explosión/impacto convincente; exige corregirlo | **VIGENTE — DEFECTO REPORTADO / PENDIENTE DE VALIDACIÓN** | Reproducir con semillas y geometría; diferenciar roce, sobrevuelo, impacto, fragmentación y reacreción. Una semilla exitosa no es prueba universal. |
| D-19 | Visión de evolución a gran escala | Registro 1.6 incluye célula, reproducción, evolución, sociedades y exploración, muchas como objetivos futuros | PO reafirma evolución desde microbios, criaturas inteligentes, ecologías, civilizaciones y exploración; universo compartido y comienzo individual en planeta no habitado | **VIGENTE COMO VISIÓN; IMPLEMENTACIÓN POR ETAPAS** | Mantener mapa de capacidades por etapa. No presentar visión completa como función actual ni reducirla al prototipo existente. |
| D-20 | Estilo artesanal stop-motion | No era decisión central del Registro 1.6; había referencias visuales distintas | PO lo definió después como dirección visual deseada: plastilina, papel, cartón, madera, sensación hecha a mano | **VIGENTE — DECISIÓN POSTERIOR** | Incorporar al documento de dirección artística y orientar materiales, iluminación y animación sin sacrificar rendimiento. |
| D-21 | GitHub como memoria durable / Colmena | §52.14 preserva bitácora; Registro 1.6 no definía la Colmena actual | PO pide registrar ideas, decisiones, fuentes, pruebas, errores y cambios en GitHub; Colmena como índice central y Trello alineado | **VIGENTE** | Actualizar documentos fuente y Colmena con enlaces; no copiar todo en un único archivo; sincronizar Trello con el estado real. |
| D-22 | Repositorio de referencias Spore | Registro 1.6 no contiene auditoría integral del repositorio privado posterior | PO quiere usarlo como referencia de estudio, con notas definitivas en Ecos y respeto por licencias | **VIGENTE CON ALCANCE** | Inventariar, clasificar y estudiar recursos; no copiar assets al juego ni asumir permiso de reutilización. Mantener repositorio separado. |

## 3. Decisiones que NO deben atribuirse al PO

1. Que la visión completa 2D/2.5D/3D tenga una arquitectura final aprobada.
2. Que el multijugador persistente y el universo compartido estén implementados.
3. Que las metas de 2 GB de RAM o 500 MB de instalación estén demostradas.
4. Que el análisis del HTML equivalga a tener el proyecto HTML original o su código fuente.
5. Que una entrada, ZIP, revisión estática o CI equivalga a aceptación del PO.
6. Que todas las propuestas de Protocolo de Umbral hayan sido implementadas.
7. Que todas las ideas históricas de evolución, IA, civilizaciones, terraformación y cataclismos sean requisitos del siguiente bloque inmediato.

## 4. Reglas de uso para Colmena y planificación

- Mantener por separado decisión, visión, propuesta, implementación, prueba y aceptación.
- Las decisiones históricas se conservan aunque hayan sido superadas; su estado actual debe quedar visible.
- Una preferencia estética puede guiar diseño sin equivaler a arquitectura técnica cerrada.
- La línea ORIGIN y el prototipo histórico de octubre no deben colapsarse en una sola secuencia.
- La prioridad 010A/010B es una puerta de entrega independiente de BIT-001.
- Las auditorías de main/juego y del repositorio privado Spore siguen siendo tareas distintas; esta matriz no las declara realizadas.

## 5. Próximos pasos verificables

1. Contrastar cada fila con el contenido exacto del runtime main y ramas activas, sin inferir implementación por documentación.
2. Recuperar manifiestos/ZIPs 009, 010 y 023 y asignar cada capacidad a su línea histórica, artefacto y prueba.
3. Revisar los 14 anexos del Registro 1.6 frente a sus archivos independientes y hashes declarados.
4. Verificar CC-01–CC-55 afirmación por afirmación contra fuentes primarias.
5. Auditar historial Git de PROGRESO.md, docs/PROGRESO.md, PR y artefactos asociados.
6. Auditar el repositorio privado Spore como proyecto de referencias separado.
7. Mantener BIT-001 en progreso hasta completar cotejos y revisión del PO.

## 6. Dictamen

El Registro Maestro 1.6 sigue siendo una fuente histórica valiosa, pero no puede gobernar por sí solo la arquitectura ni las prioridades del juego en diciembre. Sus reglas de conservación, modularidad, trazabilidad, originalidad y rendimiento siguen alineadas con instrucciones posteriores. Sus decisiones de base 2D, pixel art, portado HTML y bucle temprano deben leerse dentro de su etapa y alcance. Las decisiones posteriores de dirección artesanal, visión de evolución/cosmos, problemas de colisión y puertas ORIGIN/010A/010B deben quedar vinculadas como evolución explícita del proyecto, no como si hubieran estado presentes en octubre.

**Resultado:** primera matriz de vigencia elaborada con trazabilidad explícita. No equivale todavía a auditoría del runtime, reconciliación completa de los 14 anexos ni cierre de BIT-001.


## 7. Política histórica de colaboración, backups y turnos

La tercera consolidación conserva una política de trabajo por etapas que cambió con autorizaciones posteriores:

- Durante el periodo E006–E009 existían rutas reservadas para Claude y rutas de propuesta/investigación para ChatGPT. La política histórica aparece asociada a PR #15; no debe aplicarse hoy como una prohibición permanente de rutas, porque el PO amplió después la autorización general para que ambos agentes pudieran modificar código, escenas, datos, recursos, pruebas y documentación.
- La autorización general posterior **no** daba a ChatGPT un turno de programación automático. El PO aclaró que ChatGPT solo implementa cuando el PO indica expresamente que ha llegado su turno y define el alcance; entre turnos puede investigar, revisar y documentar.
- Antes de una intervención de código se exigía objetivo, alcance y archivos concretos; comprobar que Claude no trabajara concurrentemente en los mismos archivos; registrar rama/commit; crear backup independiente y comprobar su identidad; trabajar en rama propia con commits/PR; y conservar el backup hasta autorización expresa del PO para retirarlo.
- La revisión cruzada debía ser complementaria: Claude revisa arquitectura, compatibilidad, regresiones y ejecución Godot; ChatGPT revisa ciencia, diseño, experiencia y requisitos. Los dos deben inspeccionar las fuentes de GitHub para evitar divergencias.
- Los registros de aquel corte citan backups `backup/2026-12-14-e005-before-expanded-access`, `backup/2026-12-14-docs-before-expanded-access` y `backup/2026-12-14-docs-before-reference-study`. La rama local `claude/origin001-e006` no estaba publicada/accesible en aquella revisión; no se debe afirmar que el trabajo local E006 estaba respaldado.
- `archivo/**` y `eon-respaldo` se describieron como zonas protegidas que no debían modificarse ni eliminarse sin autorización expresa.
- Toda idea, investigación, consulta útil, fuente, decisión, cambio, prueba, error, corrección y versión debe registrar procedencia, autor, fecha, estado, motivo, archivos, rama, commit, PR, entorno de prueba, resultado y pendientes.

**Vigencia:** las restricciones de carpetas de E006–E009 son históricas; la regla actual de turno explícito para ChatGPT, protección de archivos/respaldos y trazabilidad sí debe conservarse. Esta sección no sustituye las instrucciones de coordinación vigentes del PO ni concede autorización para programar.

