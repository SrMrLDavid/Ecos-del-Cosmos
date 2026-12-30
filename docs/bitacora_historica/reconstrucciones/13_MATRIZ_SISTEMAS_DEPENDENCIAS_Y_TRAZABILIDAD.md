# Matriz de sistemas, dependencias y trazabilidad histórica

**Estado:** reconstrucción documental; no certifica implementación vigente.

| Sistema | Antecedentes | Dependencias | Evidencia / límite |
|---|---|---|---|
| Universo procedural | Visión original; PROGRESO raíz Entrada 001 (07-12) | Semilla, ciencia astronómica, galaxias, estrellas, sistemas, planetas, persistencia | Pruebas automatizadas y cinemática reportadas; no certifican rendimiento en hardware objetivo ni todas las morfologías |
| Cinemática de origen | Anexo 08 “El primer despertar”; progreso diciembre | Universo/semilla, cámara, escalas, impactos, fragmentos | Capturas y pruebas reportadas; contacto en una semilla no demuestra destrucción/reacreción general |
| Planetas y geología | Entradas 006–010 y 016–018; semillas Oryos 731, Iriion 2048, Velos 1883/3107 en conflicto, Zarion 4201, Oryeth 5932 | Generador, materiales, voxel/malla, gravedad, erosión, recursos, chunks | Excavación/persistencia histórica; prototipo de terreno no cúbico separado; no fusionar arquitecturas sin mapa funcional |
| Microbiología y protocélula | Concepto, Registro 1.6, diseños de origen de vida y necesidades celulares | Física micro, gradientes, membrana, metabolismo, división, guardado | Pruebas históricas y progreso actual; hijas pegadas al jugador en una prueba posterior |
| Evolución y genética | Ideas I-001–I-032 y concepto | Reproducción, mutación, selección, linaje, anatomía, ecología, editor | Diseño y decisiones PO; no presentar editor/genética completa como funcional |
| IA y autonomía | Entradas 013/019; auditorías de comportamiento | Necesidades, locomoción, percepción, memoria, ecología, LOD | Ocho especies/Ecos básicos reportados en Entrada 016; seguir al jugador no equivale a autonomía |
| Ecos y sonido | Entrada 012 audio; Entrada 013 Ecos; Estática | Audio procedural, espectro, materiales, distancia, accesibilidad | Módulos reportados; algunas pruebas auditivas inconclusas |
| Industria y ciencia | Entrada 014; anexos de ciencia y recursos | Recursos, recetas, tecnologías, RP, taxonomía | 9 recetas/11 tecnologías reportadas en Entrada 016; no prueba balance final |
| Supervivencia y refugios | Entradas 015/016; núcleo ambiental actual | Atmósfera, oxígeno, temperatura, energía, salud, refugio | Prototipo anterior y módulos actuales son etapas distintas |
| Construcción y destrucción | Entrada 010/011, fantasma, estabilidad, auditorías | Geometría, materiales, física, recursos | Entrada 010 original estaba pendiente de prueba; no confundir con capacidades actuales |
| Narrativa y misiones | Anexo 08, Entradas 019/022/023 | Cinemáticas, eventos, cuaderno, estado del mundo | Propuesta temprana y misiones guionizadas; no equivale a guion aprobado |
| UI, accesibilidad y portabilidad | Anexos 05/07, Entrada 020 y progreso actual | Entrada, escalado, calidad, accesibilidad, dispositivos | Escritorio y emulación no sustituyen pruebas móviles/consola |
| Persistencia y arquitectura | Entrada 005, Partida v2 y arquitectura actual | Serialización, checksum, migración, semilla, entidades | Suites reportadas; no certifican todas las partidas reales |
| Multijugador y universo compartido | Concepto original | Autoridad, sincronización, persistencia global, seguridad | Visión histórica; sin evidencia aquí de multijugador implementado |

## Relaciones transversales

1. Semilla común: universo, cinemática y mundo inicial deben compartir una semilla coherente; documentar si es global, de sesión o de mundo.
2. Ciencia → mecánica: CC-01–CC-55 informa diseño; cada afirmación debe mapearse a fuente primaria y mecánica.
3. Biología → comportamiento: división crea entidades independientes; autonomía requiere steering, necesidades, persistencia y ecología.
4. Ecos → mundo físico: ondas deben interactuar con medio/materiales/obstáculos y ser legibles sin saturación.
5. Terreno → supervivencia/construcción: geología condiciona recursos, derrumbes, refugios y fabricación.
6. Narrativa → sistema: la historia revela sistemas existentes, no debe fingir mecánicas no implementadas.
7. Arte → rendimiento: materialidad artesanal debe respetar el presupuesto de hardware bajo.
8. Accesibilidad → audio: información crítica del sonido requiere alternativa visual configurable.
9. Persistencia → evolución: mutaciones, linajes y eventos requieren identidad estable y migración.
10. Aceptación → trazabilidad: función vinculada a entrega, SHA, prueba y aceptación PO.

Para cualquier propuesta nueva, localizar sistema primario, dependencias, ideas relacionadas, evidencia, código actual y criterio de aceptación. La presencia en un registro antiguo no demuestra que siga activa.

**No autoriza** integrar código externo, mover carpetas, retirar capacidades ni cambiar arquitectura.


## 4. Semillas jerárquicas y trazabilidad de la línea 005A–005F

La tercera consolidación describe el sistema procedural 005F y su relación con el trabajo previo:

- Semilla raíz con subsemillas independientes para sistemas, estrellas, planetas, hábitats, especies y ecosistemas.
- Coherencia entre estrella, órbita, gravedad, atmósfera, geología y agua; y entre organismo, recursos, metabolismo, tolerancias y ambiente.
- Simulación detallada cerca del jugador y agregada a distancia, con presupuestos provisionales que deben medirse en Moto G54 y PC modesto.
- Mantener el diseño histórico de galaxia base fija y semilla que selecciona/genera elementos posteriores; no cambiarlo por inferencia documental.
- Versionar el generador para evitar que cambios futuros del algoritmo rompan la reproducibilidad histórica de semillas.
- Elegir técnicas de instanciación/LOD según perfil; MultiMesh no se asume automáticamente mejor porque puede limitar el culling individual.

El sistema de trazabilidad 005A–005F debía registrar idea, autoría, fecha, estado, motivo, recomendación, consulta exacta recuperable, fuente, limitaciones, código, responsable, rama, commit, archivos, pruebas, entorno, resultados, fallos, build y aprobación. Las consultas 005A–005E no estaban todas disponibles literalmente; no se deben reconstruir por imaginación. Desde 005F se pidió conservar las consultas exactas cuando existan.

| PR histórica | Línea | Tema documentado |
|---|---|---|
| #8 | 005A | Auditoría visual y protocolo |
| #10 | 005B | Ciencia de protocélulas y evolución |
| #11 | 005C | Atlas de cinco hábitats |
| #12 | 005D | Biota y ecosistemas |
| #13 | 005E | Menús, HUD, dirección visual y experiencia |
| #14 | 005F | Semillas, rendimiento y trazabilidad |
| #9 | Plan | Plan de trabajo relacionado |

Los registros históricos describen esas PR como borradores independientes. Este antecedente no reemplaza la consulta de su estado vivo ni permite importar sus contenidos sin reconciliar.

## 5. Relación con la preparación de capacidades 001–009

La preparación posterior de PR #68 retoma varios problemas identificados en 005A–005F, pero no es una continuación automática ni una integración al runtime. La relación de alto nivel es:

- 005B/005D → anatomía, metabolismo, percepción, reproducción y poblaciones.
- 005C/005F → hábitats, coherencia planetaria, semillas y presupuesto de simulación.
- 005E → presentación semántica, animación, audio, VFX, UI y accesibilidad.
- Auditorías de arquitectura → contratos compartidos con simulaciones especializadas por etapa.

La preparación debe mantener una autoridad por responsabilidad y conservar los módulos existentes. Un contrato compartido no implica que una protocélula y un organismo multicelular utilicen la misma física, anatomía o locomoción. Los detalles de PR #68, su validación y sus límites se registran en Reconstrucción 43.


## Addendum Parte 6 — niveles de integración, núcleo de supervivencia y PR #68

La Reconstrucción 51 establece tres niveles distintos: archivo de referencia, preparación de integración (código/datos originales fuera de runtime) e integración al juego (consumidores, tests, rendimiento y aceptación). PR #68 pertenece al segundo nivel.

La misma parte registra el núcleo matemático de supervivencia ambiental GENESIS añadido a main en la rama histórica mediante abbc9f3 (sim_supervivencia.gd y prueba_supervivencia_ambiental.gd). Incluye presiones parciales de gases, hipoxia/hiperoxia/toxicidad, estrés térmico, oxígeno/energía/salud/agotamiento, día/noche, descanso y persistencia tras colapso. La validación de workflow 52197059831 (código 472165e0d24274664839fb8a59b593c2126ffc21) reportó SUCCESS y 16 capturas, pero el informe indicaba que todavía no había consumidor conectado a mundo_jugable.gd, jugador.gd o Partida. Por tanto era núcleo probado, no sistema de supervivencia experimentable desde el juego.

No perder las funciones complementarias del modelo anterior: geometría/protección de refugios, paredes/techos, HUD/barras, iluminación/ciclo solar, entrada/eventos, colapso/reaparición y persistencia de partida. Separar el núcleo no autoriza a borrar esos comportamientos; hay que conectarlos o preservarlos en módulos responsables.
