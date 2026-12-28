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
