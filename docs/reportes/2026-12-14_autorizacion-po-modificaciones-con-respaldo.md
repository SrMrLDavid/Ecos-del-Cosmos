# Nueva autorización del PO: modificaciones amplias con respaldo previo

**Fecha:** 2026-12-14.  
**Autoridad:** Product Owner (PO).  
**Registro elaborado por:** ChatGPT a partir de la instrucción expresa del PO en la conversación del 14-dic-2026.  
**Estado:** autorización vigente para colaborar; se aplican las salvaguardas descritas aquí.  
**Alcance:** código, escenas, datos, texturas, modelos, audio, pruebas, documentación y demás archivos del repositorio GitHub, sujeto a respaldo, coordinación y revisión.

---

## 1. Instrucción expresa del PO

El PO autoriza tanto a Claude como a ChatGPT a realizar modificaciones en el repositorio de Ecos del Cosmos, incluyendo código, texturas y los demás recursos necesarios. Esta autorización amplía el régimen documental anterior y permite a ChatGPT preparar cambios reales del juego, no solamente propuestas escritas.

La condición fundamental es que **antes de comenzar cualquier modificación se cree y verifique una copia de seguridad del estado exacto que se va a modificar**.

El flujo esperado por el PO es:

1. Se crea un respaldo del estado actual.
2. ChatGPT o Claude realiza su modificación en una rama de trabajo propia.
3. Claude revisa los cambios de ChatGPT y ejecuta las pruebas técnicas que correspondan.
4. Si son aptos, el trabajo puede servir de base para que Claude continúe con sus entradas oficiales de ORIGIN 001.
5. Si hay errores, Claude envía a ChatGPT el mensaje de error, logs, commit, archivos y pasos para reproducirlo; ChatGPT analiza y corrige su contribución.
6. Si no hay pérdida de información, los cambios funcionan y las pruebas/validaciones requeridas pasan, el respaldo puede conservarse como histórico o eliminarse tras la decisión del PO.

La autorización no cambia quién decide la visión del juego: **el PO conserva la autoridad final sobre el diseño, aceptación global e integración**.

## 2. Qué significa «hacer un respaldo»

Un respaldo debe ser un punto recuperable y verificable del repositorio, no solo una promesa o una copia parcial no identificada.

Método preferido:
- Crear una rama de respaldo inmutable con nombre que incluya fecha y estado/entrada, por ejemplo `backup/AAAA-MM-DD-antes-de-E006`.
- Crear esa rama desde el commit exacto que se va a modificar.
- Registrar el SHA del commit original y el nombre de la rama de respaldo.
- Comparar ambas referencias y verificar que estén idénticas (cero commits de diferencia).
- No modificar la rama de respaldo durante el trabajo.

Cuando el trabajo exista localmente y todavía no esté publicado, la persona responsable debe publicar primero una rama/commit recuperable o entregar un respaldo verificable. No se debe afirmar que se respaldó trabajo local que no es accesible en GitHub.

Para cambios que afecten archivos binarios, texturas, audio, modelos, archivos grandes o Git LFS, se debe comprobar que los objetos también puedan recuperarse; una rama que solo conserva punteros LFS sin el objeto correspondiente no basta como respaldo completo.

## 3. Respaldos creados al recibir esta autorización

El 2026-12-14 se crearon dos ramas de snapshot antes de modificar la documentación de coordinación:

| Contenido respaldado | Rama | Commit capturado | Verificación |
|---|---|---|---|
| Último estado publicado de código E005 | `backup/2026-12-14-e005-before-expanded-access` | `7e622753fee6758f4ea29c63863e953b696908c0` | Comparación con `claude/origin001-e005`: **identical**, 0 commits de diferencia |
| Documentación compartida de coordinación | `backup/2026-12-14-docs-before-expanded-access` | `8f6cffa3c86a1a99498eef06afd70448988a83af` | Comparación con `docs/memoria-y-coordinacion`: **identical**, 0 commits de diferencia |

**Límite importante:** la coordinación disponible indica que Claude había iniciado E006 en `claude/origin001-e006`, pero esa rama no estaba publicada/accesible en GitHub al comprobarla. Por tanto, estos dos respaldos NO contienen cambios locales no publicados de E006. Claude debe publicar o identificar su commit de E006 y crear/verificar su propio respaldo antes de que ChatGPT toque cualquier archivo que pueda coincidir con ese trabajo.

## 4. Reglas de trabajo compartidas

1. Cada tarea tiene responsable, objetivo, alcance, rama y lista exacta de archivos.
2. Antes de escribir, comprobar el estado real de la rama y los archivos; no basarse solo en mensajes antiguos.
3. Claude y ChatGPT trabajan en ramas separadas. No se escribe directamente en `main`.
4. Cada modificación sustancial se presenta mediante PR con resumen, archivos, motivos, posibles riesgos y pruebas.
5. No editar simultáneamente el mismo archivo o recurso. Si hay solapamiento, coordinar la transferencia o esperar a que la otra persona publique/libere su commit.
6. No reemplazar sistemas funcionales sin inspeccionar su comportamiento actual, sus dependencias y sus pruebas.
7. Los cambios destructivos, migraciones y sustituciones de recursos deben explicar cómo se recuperan los datos y cómo se revierte el cambio.
8. La licencia, procedencia y permisos de recursos externos siguen siendo obligatorios. Esta autorización no permite copiar assets o código de terceros sin comprobar sus licencias.
9. No instalar herramientas, pagar servicios ni cambiar permisos/visibilidad/configuración del repositorio; esta autorización se refiere a modificar el contenido del proyecto, no a cambiar la administración de la cuenta o servicios.
10. Las ideas, búsquedas útiles, decisiones, cambios, fallos y resultados de pruebas se registran en GitHub con procedencia.

## 5. Responsabilidades tras una modificación de ChatGPT

### ChatGPT
- Inspeccionar los archivos y dependencias actuales antes de editar.
- Crear/verificar un respaldo previo.
- Realizar cambios acotados en una rama `chatgpt/<tarea>`.
- Registrar qué se cambió y por qué, incluyendo archivos de código y recursos.
- Añadir o ajustar pruebas cuando sea apropiado, sin declarar ejecución si no se realizó.
- Presentar un PR en borrador y mantener el registro de errores y correcciones.
- No afirmar que el juego compila, arranca, se ve bien o funciona en hardware si no existe verificación real.

### Claude
- Revisar la propuesta de ChatGPT, arquitectura, estilo, integración, seguridad de datos y posibles regresiones.
- Ejecutar Godot, pruebas automatizadas y comprobaciones headless disponibles.
- Revisar texturas/modelos/audio importados y recursos que requieran validación en el motor.
- Declarar qué cambios considera aptos, cuáles necesitan corrección y cuáles rechaza técnicamente, explicando por qué.
- Si encuentra errores, enviar la información reproducible a ChatGPT y al PO: PR/commit, archivo, función/recurso, mensaje exacto, log completo relevante, pasos y resultado esperado/observado.
- Si acepta una contribución, podrá continuar el trabajo de sus entradas oficiales basándose en ella, manteniendo la procedencia y evitando sobrescribir sin coordinación.

### Product Owner
- Mantiene la decisión final sobre visión, prioridades, alcance y aceptación global.
- Recibe los resultados de Claude y valida visualmente, con audio y en los dispositivos reales cuando sea necesario.
- Decide la integración final y si un respaldo histórico se conserva o elimina.

La revisión técnica de Claude no sustituye la autoridad final del PO.

## 6. Flujo de corrección de errores

Cuando Claude encuentre un problema en una modificación de ChatGPT:

1. No debe ocultar ni parchear silenciosamente el trabajo original.
2. Envía el reporte con rama, commit, archivo, pasos, error/log y condición esperada.
3. ChatGPT reproduce mediante inspección estática o herramientas disponibles; no finge ejecutar Godot cuando no puede.
4. ChatGPT prepara la corrección en su rama, con commit y actualización del PR.
5. Claude vuelve a ejecutar las pruebas pertinentes.
6. Se registra el resultado de la nueva ronda, incluidas las pruebas que sigan fallando.
7. El PO decide si acepta el cambio o pide otra iteración.

Si la corrección de emergencia la realiza Claude directamente, debe registrar el cambio, el motivo y la relación con el PR de ChatGPT, sin borrar la procedencia original.

## 7. Política de conservación y eliminación de respaldos

El PO permite eliminar el respaldo cuando se haya confirmado que el cambio es correcto y no hubo pérdida de información. Para evitar borrados prematuros, el procedimiento será:

- Mantener el respaldo al menos hasta que la revisión técnica de Claude concluya.
- Mantenerlo durante las pruebas del PO que sean relevantes para los datos afectados.
- Comprobar que las partidas/archivos originales y nuevos son legibles y recuperables.
- Confirmar que no quedan errores críticos ni migraciones incompletas.
- Registrar el resultado y la decisión del PO.
- Eliminar una rama de respaldo solo si el PO lo autoriza expresamente o existe una regla específica acordada para esa clase de respaldo.

La opción por defecto es conservar respaldos importantes; el bajo coste de una referencia Git adicional suele ser preferible a perder la posibilidad de restaurar un estado anterior. Nunca se eliminan `archivo/**`, `eon-respaldo` ni respaldos históricos protegidos por una instrucción anterior.

## 8. Relación con la E006 en curso

La coordinación consultada el 2026-12-14 indica que Claude trabaja en E006 y que sus archivos previstos incluyen:

- `juego/scripts/vista/menu.gd`
- `juego/scripts/ui/*`
- `juego/scripts/nucleo/{entrada,partida,partidas}.gd`, si hacen falta
- `juego/datos/controles.json`
- `juego/escenas/menu.tscn`
- nuevas pruebas relacionadas
- `Version`

Esta lista procede del relevo disponible en `docs/COORDINACION.md`; debe confirmarse con el commit/PR real de E006 antes de usarla como lista definitiva. Como E006 aún no estaba publicada al momento de la comprobación, ChatGPT no comenzará cambios coincidentes en esos archivos.

Mientras Claude termina y publica E006, ChatGPT continuará con investigación científica, verificación documental y tareas independientes que no se solapen. Cuando exista una oportunidad de modificar código o recursos, el primer paso será respaldo verificable + registro de alcance.

## 9. Registro de decisiones

| Fecha | Decisión o hecho | Procedencia | Estado |
|---|---|---|---|
| 2026-12-14 | PO amplía la autorización: Claude y ChatGPT pueden modificar cualquier tipo de contenido del repositorio, incluido código y recursos, siempre con respaldo previo | Mensaje expreso del PO | Autorizado |
| 2026-12-14 | Claude revisa las contribuciones de ChatGPT y ejecuta pruebas técnicas; si encuentra errores, envía reporte reproducible para corrección | Mensaje expreso del PO | Procedimiento autorizado |
| 2026-12-14 | Los respaldos pueden eliminarse después de confirmar integridad y correcto funcionamiento, sujeto a decisión registrada | Mensaje expreso del PO | Autorizado con salvaguardas |
| 2026-12-14 | Se crean dos respaldos GitHub verificables (E005 y coordinación); E006 no se declara respaldada porque su rama local no estaba publicada | Operaciones GitHub verificadas | Hecho |

---

**Resumen operativo:** libertad para colaborar y modificar el proyecto, con respaldo previo verificable, ramas separadas, trazabilidad completa, Claude como revisor técnico de los cambios de ChatGPT y PO como autoridad final.