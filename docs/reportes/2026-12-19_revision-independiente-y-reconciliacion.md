# Revisión independiente de Claude y reconciliación documental — 2026-12-19

**Proyecto:** Ecos del Cosmos / ORIGIN 001-PROTOTYPE  
**Rama documental:** chatgpt/investigacion-fuentes-aprovechamiento-20261218  
**Estado:** informe de seguimiento. No cambia decisiones que requieren autorización del PO.

## 1. Audio — resultado actualizado

La causa del aborto 134 en la prueba automatizada fue localizada por Claude: se perdían identificadores de tareas de WorkerThreadPool al repetir la precarga de efectos. ChatGPT aplicó precarga idempotente y métodos estáticos con bind en PR #53.

- Corrección: cd51d4603816aabdf598c1bbf93edfd219563dac.
- Regresión: 1fcc65544f35a08b0209e3ff370d49ff0d2c936a.
- CI #50480866412: success, importación, apertura/microcinemáticas, detección de entrada, funcional/UI y audio correctos; el paso GDB se omitió porque no hubo fallo.
- El workflow exige Fallos: 0 y código de salida 0.
- Pendiente: escucha real, Windows, PC antiguo, Moto G54 y recorrido de las tres balizas.

No se considera certificado el audio perceptivo ni la compatibilidad física por el resultado headless.

## 2. E008 y narrativa

La propuesta E008 v3 «Escucha» (misterio del Eco, aproximadamente 45 segundos, punto medio de trabajo Claude/ChatGPT) es candidata y base de comparación, no guion aprobado ni canon. La dirección artística exige presentar varias propuestas narrativas sustancialmente distintas antes de cerrar el relato. Se conserva «Escucha» para compararla, pero no se da por aprobada. No se escribirá el guion final ni se fijarán cinemáticas sin aprobación expresa del PO.

## 3. 010B y entradas oficiales

010A/010B son etiquetas internas del plan de dirección artística y experiencia. No renumeran entradas oficiales. No existe equivalencia aprobada entre 010B y E011/E012.

El registro histórico GENESIS del 14-10-2026 que está en archivo/GENESIS/documentos/REGISTRO_MAESTRO_ECOS_DEL_COSMOS_Entradas_001-023_Actualizado_14-10-2026.txt describe E011 como vista previa fantasma de colocación/encaje a cuadrícula y E012 como conexiones estructurales/resistencia de materiales. Es un documento histórico y no basta para establecer la numeración oficial ORIGIN vigente. La equivalencia queda pendiente de contrastar con el registro maestro ORIGIN actual. No reasignar ni renumerar.

## 4. Licencia del repositorio público

La raíz de main consultada el 2026-12-19 no contiene archivo LICENSE. El repositorio es público, pero la visibilidad de GitHub no concede permiso general para reutilizar o redistribuir el código. No se añadirá una licencia sin decisión expresa del PO. Hasta entonces, tratar el código propio como sin licencia concedida y revisar cada recurso externo por separado.

## 5. Biblioteca privada de Spore P1/P2

El inventario privado observado contiene 49.994 archivos. El repositorio privado no equivale a licencia para redistribuir contenido de Spore. Mantenerlo separado del repositorio público, del juego, de builds y de ZIP. No copiar modelos, texturas, iconos, animaciones, audio, vídeos, scripts ni recursos propietarios. Los informes pueden describir estructura, patrones y oportunidades funcionales sin adjuntar originales. Los cambios de color, recortes o conversiones no otorgan permiso.

## 6. Nueve audios externos de referencia

El PO indicó que existen nueve audios externos que no son de su propiedad. No se copiarán, editarán, samplearán, extraerán, convertirán, subirán al repositorio ni incluirán en juego, build, demo o ZIP. Pueden estudiarse solo como referencia conceptual sin reproducir elementos protegidos.

La revisión de documentos e historial disponible no permitió recuperar los nombres, autores, URLs/ubicaciones ni propósito individual. No inventar fichas ni asumir que proceden de una misma biblioteca. La existencia y las restricciones quedan documentadas; la identificación individual sigue pendiente.

## 7. Protocolo de aprovechamiento

El protocolo está en uso operativo para estructurar investigaciones y PR, pero sigue pendiente de aprobación formal del PO. Se añadió la categoría «hipótesis» y la clasificación de hecho, idea, hipótesis, propuesta, decisión aprobada, implementado, prueba y pendiente/descartado. La taxonomía no convierte una hipótesis en hecho ni una propuesta en decisión.

## 8. Autorización antes de descargar herramientas

Se añadió a HERRAMIENTAS_DE_PRODUCCION una puerta obligatoria: no descargar, clonar, instalar, ejecutar instaladores, conectar cuentas/servicios, aceptar términos, pagar ni subir archivos a herramientas externas sin autorización previa y expresa del PO para la herramienta, versión, fuente y propósito. Autorizar una descarga no autoriza integrar ni redistribuir sus resultados.

## 9. Licencias de fuentes externas

Las etiquetas de licencia en la matriz son revisiones iniciales, no permisos automáticos. Antes de adoptar un componente, registrar verificador/fecha, URL directa de LICENSE/términos, versión y commit, alcance exacto (código/assets/modelos/audio/datasets/submódulos), obligaciones y evidencia del archivo concreto. Si no se puede vincular una licencia al componente específico, queda «no verificado / solo ideas».

## 10. Dirección sonora artesanal

Se añadió una propuesta no aprobada: sonido táctil y orgánico según material/hábitat (membranas, gel, agua, burbujas, fricción, aire, resonancia mineral), capas ambientales adaptativas, transitorios suaves, sincronía con eventos y mezcla legible. Los sonidos finales deben ser síntesis propia, grabaciones propias o recursos licenciados. La prueba headless no valida calidad auditiva.

## 11. Iteración visual del menú

PR #39 recibió una corrección inicial:
- logotipo con paleta cálida ocre/arcilla y grano discreto, sin barrido turquesa neón;
- célula decorativa más cálida y mate, sin alterar el material global de criaturas;
- moléculas menos emisivas;
- encabezado/columna/botones compactados según viewport para reservar espacio al pie a 1280×720.

Commits de rama: 010904648c6df30c0a819079f0d9f667bdb983e2, 1829c9f7833a6741c01d981400d4012ec5d7fd5f (intento de sombra posteriormente revertido por compatibilidad), 79f9cab6eab48f21c6e3961237c6764854e33d98 y 242719d9e487cf8255bce2b3330bab7b9c83becd. La revisión visual todavía no se ha ejecutado en Godot 4.7.2 ni se ha producido una captura nueva; no declarar resuelto el solapamiento hasta comprobarlo.

La cadena PR #46–#51 se apila sobre versiones anteriores de #39. Los cambios correctivos nuevos deben propagarse/reconciliarse con las ramas dependientes antes de integrar la cadena. No fusionar PR ni tocar main.

## 12. Actividad observada en main

GitHub registra dos commits del 2026-12-18:
- 77345bafef8347685ba0df5ac71ddc961ae7b21f, 03:33:18 UTC, añadió un reporte documental.
- 1f4bba70aa49ca4734e99071df4ee1b4797fa24b, 03:34:24 UTC, revirtió ese archivo.

Ambos aparecen atribuidos a la cuenta del PO. La evidencia confirma publicación accidental y reversión documental; no identifica qué cliente o IA originó la acción. No se cambió la protección de ramas. La revisión de protección queda pendiente del PO/administración del repositorio.

## 13. Estado de decisiones

| Tema | Estado |
|---|---|
| Audio automatizado | Corregido en CI Linux/headless; pruebas físicas/auditivas pendientes |
| E008 «Escucha» | Candidata; no aprobada; presentar alternativas |
| 010B ↔ E011/E012 | Sin equivalencia aprobada; reconciliar registro ORIGIN vigente |
| Licencia del juego | Sin licencia declarada; decisión del PO pendiente |
| Biblioteca Spore | Separación estricta; no redistribuir ni integrar |
| Nueve audios | Restricciones documentadas; identificación individual pendiente |
| Protocolo de aprovechamiento | En uso, pendiente de aprobación |
| Descargas de herramientas | Autorización previa obligatoria |
| Menú 1280×720 | Código ajustado; validación visual pendiente |
| Protección de main | No modificada; revisión administrativa pendiente |

## 14. Límites de esta revisión

Claude declaró que no leyó línea por línea los cuatro documentos de investigación ni el código de #38, #39 y #51. Su revisión visual fue una captura del menú a 1280×720 por render de software. No se ha probado Moto G54, PC real ni audio al oído. Sus informes son una segunda auditoría valiosa, pero sus observaciones deben contrastarse con los archivos y las pruebas correspondientes.


## 15. Resultado posterior de la iteración visual 010A.1

Después de redactar este informe, PR #39 añadió perímetros transparentes irregulares a las texturas RGBA8 de papel/cartón/madera y una prueba de regresión del menú a 1280×720. CI [#50485568226](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50485568226), SHA 331749a1166ce7ec8ba35e62ffc44a9478d63165, terminó **success**: importación Godot 4.7.2, test del tema y test de menú, ambos con 0 fallos. La medición da 11 px entre el final de la columna y el pie de versión. El test detiene la música que inicia el menú y la ejecución final ya no informa recursos/instancias filtradas.

Este resultado es estructural y headless. No es una captura ni una evaluación visual de la calidad de material; siguen pendientes volumen/espesor/capas, inspección visual en ventana, resoluciones adicionales y pruebas en PC antiguo/Moto G54.


## 16. Relectura de la biblioteca Spore y estado de la cadena de implementación (2026-12-19)

Se volvió a consultar directamente el repositorio privado `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`:
- Repositorio confirmado como privado; README indica que conserva P1/P2 sin modificar y separa originales, manifiestos, estudios y reconstrucciones independientes.
- PR privado #5 (`study/01-inventario-y-analisis-inicial`, head `c91aa604ddc97ad4c1378fac1a20650d7c8a7e38`) sigue en borrador. Contiene `INDICE_MAESTRO.md`, Estudio 001, Estudio 002 y manifiestos de inventario.
- Se releyeron los dos estudios. Hallazgos útiles para el trabajo actual: componentes de UI separados por tareas/estados; escalas de iconos; botones, marcos, barras, cápsulas y paneles como familias; canales de animación coordinados con eventos; materiales descritos por mapas con funciones distintas; efectos parametrizados por duración, contexto y LOD.
- Los binarios SPUI/RW4/GMSH no se consideran decodificados; la inspección visual de PNG y DDS es por muestras, no de todos los recursos. No se copiarán assets, código, animaciones, sonidos ni diseños expresivos.

La aplicación inmediata a 010A sigue siendo estructural: mejorar componentes propios de papel/cartón/madera, jerarquía y estados de botones, paneles con capas y espesor, navegación, cargas y transiciones. Las referencias Spore orientan preguntas y organización funcional; la estética final, geometría, texturas, código y puesta en escena deben ser independientes y artesanales.

### Estado de ramas dependientes verificado por comparación Git

Se compararon refs remotas actuales, sin modificar ninguna rama:
- #39 → #46: divergencia respecto a la base común `cf394ccc1eeac94d65e0ab73dfbc4fd864d1a4b4`; #46 está 40 commits por delante y la rama base visual #39 15 por delante. No es una cadena lineal actual.
- #46 → #47: lineal, 12 commits de #47.
- #47 → #48: lineal, 39 commits de #48.
- #48 → #49: lineal, 20 commits de #49.
- #49 → #50: divergencia; #50 tiene 1 commit propio y #49 tiene 19 commits posteriores respecto al ancestro común.
- #50 → #51: lineal, 51 commits de #51.
- #51 → #53: divergencia; #53 tiene 58 commits propios y #51 tiene 7 commits posteriores respecto al ancestro común.

Esto confirma que no basta con propagar visualmente los últimos commits de #39: antes de integrar o preparar el paquete 010A se debe reconciliar la secuencia completa, conservando cambios funcionales de cada rama y revisando conflictos por etapas. No se han creado commits de fusión, no se han actualizado refs, no se han cambiado bases de PR y no se ha modificado `main`.

**Siguiente trabajo técnico:** revisar la materialidad de paneles/botones y producir una captura renderizada real del menú/cargas/transiciones; la prueba actual de #39 es estructural/headless y no sustituye esa inspección. Después, reconciliar ramas en una secuencia controlada y volver a ejecutar las suites sobre el árbol combinado.


## 17. Primera inspección renderizada del menú y opciones (2026-12-19)

Se añadió `juego/pruebas/captura_menu_visual.gd` y un segundo job en `.github/workflows/010a1-menu.yml` que usa Godot 4.7.2, Xvfb y renderizador OpenGL Compatibility para guardar capturas PNG de menú y opciones a 1280×720. Los PNG se publican como artefacto temporal de Actions, no como recursos del juego.

- Commit de captura: `cca7bd45823d8013de7aae9ae753845c4cd62787`.
- Commit de workflow: `d7ea7e9e5571a0eb613c1b653d645bf94febc988`.
- CI: [#50539766268](https://github.com/SrMrLDavid/Ecos-del-Cosmos/actions/runs/50539766268), **success**. Job de pruebas estructurales: success; job de render/captura: success.
- Artefacto `menu-visual-1280x720`: dos imágenes PNG, menú y opciones, 1280×720; SHA-256 del ZIP: `8d08d974fae682d4174f5ce8502c3113496a1c2a0cf0406521230b128a1c765e`.

### Observaciones visuales directas

1. El logotipo ya tiene la paleta cálida ocre/terracota y los botones presentan una silueta irregular de papel.
2. Los botones siguen leyéndose como placas planas: falta espesor visible, sombra de contacto, borde lateral y una respuesta de presión con desplazamiento/asentamiento.
3. El panel de Opciones es legible, pero su superficie se ve demasiado uniforme/oscura y translúcida; la célula del fondo compite visualmente con el texto y los controles.
4. El fondo y la criatura decorativa siguen teniendo un aspecto más tecnológico/genérico y geométrico que el lenguaje de maqueta artesanal buscado. Esta observación afecta solo la escena de menú y no autoriza cambiar el material biológico global.
5. La tarjeta de novedades aún muestra «Cada semilla abre un mundo», texto antiguo que contradice la regla del universo compartido/planetas vírgenes. El cambio de texto está en la rama dependiente #47, no en el head aislado de #39 usado para esta captura; se debe conservar al reconciliar.
6. La captura verifica renderizado de software en CI, no Windows, el PC antiguo ni Moto G54; tampoco sustituye una prueba de interacción real con ratón/táctil.

**Conclusión:** la primera captura confirma que el nuevo flujo de render funciona y permite inspección real de composición. No se declara terminado el sistema visual. La próxima iteración debe priorizar materialidad física de paneles/botones (capas, borde, espesor, sombra y estados) y después reconciliar el texto y los cambios funcionales de las ramas dependientes antes de capturar la experiencia integrada.
