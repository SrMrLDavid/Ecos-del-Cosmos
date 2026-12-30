# Estado de recuperación de los 14 anexos del Registro Maestro v1.6

**Fuente de cotejo:** Registro Maestro v1.6 en main, blob SHA 2e1795b8e31ede11f1a984f4ac99f7fe4ea4bc2b.  
**Árbol consultado:** árbol Git recursivo completo de main, 14.417 entradas, respuesta no truncada.  
**Resultado:** ninguno de los 14 nombres de archivo individual declarados en el inventario aparece como archivo independiente en el árbol actual de main. Esto no significa que el contenido esté perdido: los 14 anexos están preservados dentro del Registro Maestro, líneas 1786–3795.

## 1. Estado por anexo

| Anexo | Archivo individual declarado | Estado en main | Contenido conservado | Acción segura |
|---|---|---|---|---|
| 01 | Texto pegado.txt | No localizado como archivo independiente | Sí, Anexo 01 del Registro; hash histórico distinto del adjunto 28-12 | Preservar ambas identidades; no reemplazar |
| 02 | Ecos_del_Cosmos_Analisis_Codigos_Iniciales.md | No localizado | Sí, Anexo 02 | Transcripción íntegra en Reconstrucción 09 §7; SHA del original independiente no verificado |
| 03 | Ecos_del_Cosmos_Bloque_Concepto_011_016.md | No localizado | Sí, Anexo 03 | Transcripción íntegra en Reconstrucción 07 §11; SHA del original independiente no verificado |
| 04 | Ecos_del_Cosmos_Bloque_Concepto_016_017.md | No localizado | Sí, Anexo 04 | Transcripción íntegra en Reconstrucción 07 §11; SHA del original independiente no verificado |
| 05 | Ecos_del_Cosmos_Direccion_Artistica_y_Reglas_Materiales.md | No localizado | Sí, Anexo 05 | Transcripción cotejada en Reconstrucción 17; normalizada idéntica al cuerpo del anexo |
| 06 | Ecos_del_Cosmos_Diseno_Ciencia_Recursos.md | No localizado | Sí, Anexo 06 | Transcripción cotejada en Reconstrucción 18; normalizada idéntica al cuerpo del anexo; conectar con CC y catálogos sin asumir validación científica |
| 07 | Ecos_del_Cosmos_Guia_Direccion_Visual.md | No localizado | Sí, Anexo 07 | Transcripción cotejada en Reconstrucción 19; normalizada idéntica al cuerpo del anexo; comparar con dirección stop-motion posterior |
| 08 | Ecos_del_Cosmos_Propuesta_Historia_Cinematica.md | No localizado | Sí, Anexo 08 | Transcripción cotejada en Reconstrucción 20; normalizada idéntica al cuerpo del anexo; conservar como propuesta histórica no canónica |
| 09 | Ecos_del_Cosmos_Referencia_Construccion_HTML.md | No localizado | Sí, Anexo 09 | Transcripción cotejada en Reconstrucción 21; normalizada idéntica al cuerpo del anexo; no demuestra recuperación del HTML ejecutable |
| 10 | INFORME_PARA_CHATGPT_Y_PENDIENTES.txt | No localizado | Sí, Anexo 10 | Transcripción cotejada en Reconstrucción 22; normalizada idéntica al cuerpo del anexo; cotejar sus pendientes contra autoridad actual |
| 11 | INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_016_completa.txt | No localizado | Sí, Anexo 11 | Transcripción cotejada en Reconstrucción 23; normalizada idéntica al cuerpo del anexo; prueba histórica no equivale a estado runtime actual |
| 12 | INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_017.txt | No localizado | Sí, Anexo 12 | Transcripción cotejada en Reconstrucción 24; normalizada idéntica al cuerpo del anexo; mantener revisión estática separada de prueba Godot |
| 13 | INFORME_PARA_CHATGPT_Y_PENDIENTES_Entrada_018_14-10-2026.txt | No localizado | Sí, Anexo 13 | Transcripción cotejada en Reconstrucción 25; normalizada idéntica al cuerpo del anexo; resultados son reportes históricos con límites |
| 14 | Ecos_del_Cosmos_Arquitectura_Modular_Ruta_Jugable_y_CISPPH_14-10-2026.txt | No localizado | Sí, Anexo 14 | Transcripción cotejada en Reconstrucción 26; normalizada idéntica al cuerpo del anexo; mantener frontera explícita C.I.S.P.P.H./Ecos |

## 2. Qué demuestra esta comprobación

- La búsqueda fue por nombre exacto de archivo en el árbol recursivo de main; no se encontraron rutas para los 14 nombres.
- El Registro Maestro contenedor sí existe y conserva el texto de cada anexo en sus rangos de línea.
- Los hashes en el inventario histórico son declaraciones del registro; no se recalcularon contra los archivos individuales porque esos archivos no fueron localizados en main.
- Esta comprobación no prueba ausencia en cada rama, PR, ZIP, repositorio externo, OneDrive o equipo local. Esos espacios requieren búsquedas independientes.
- La ausencia como archivo independiente no autoriza a recrearlo bajo el mismo nombre fingiendo que es el original.

## 3. Política de reconstrucción derivada

Para cada anexo que se convierta en documento independiente:
1. Nombre nuevo: prefijo RECONSTRUCCION_HISTORICA_ o etiqueta equivalente.
2. Encabezado obligatorio: «Reconstruido desde Anexo NN del Registro Maestro v1.6».
3. Referencia al blob SHA del contenedor y rango exacto de líneas.
4. Conservar contenido íntegro del rango cuando sea viable; si se reorganiza, añadir mapa de correspondencia.
5. Separar texto fuente, notas editoriales, comparaciones posteriores y estado actual.
6. No reutilizar el SHA histórico declarado como si se hubiera verificado.
7. Añadir enlaces a los sistemas, ideas, decisiones, pruebas y fuentes que complementa.
8. Marcar el original independiente como no localizado en main, no como destruido ni perdido en todos los repositorios.

## 4. Próxima secuencia recomendada

Priorizar la reconstrucción derivada de los anexos 02, 05, 06, 07, 08 y 09, porque aportan respectivamente análisis técnico, dirección material, ciencia/recursos, gramática visual, narrativa y referencia de construcción. Después procesar los informes de traspaso 10–13. El Anexo 14 debe mantenerse con frontera explícita entre Ecos y C.I.S.P.P.H.

**Estado del expediente derivado:** el texto de los 14 anexos está preservado en el Registro Maestro v1.6 y todos cuentan con destino documental; los anexos 02–04 tienen transcripciones en Reconstrucciones 07/09, y los anexos 05–14 tienen transcripciones cotejadas en Reconstrucciones 17–26. Ninguno de los 14 archivos individuales se localizó por nombre exacto en el árbol recursivo de `main` verificado el 30-dic-2026. Tampoco hubo coincidencias exactas por nombre en los archivos cambiados de PR #1, #14, #33, #63 o #69. Esto no prueba ausencia en todas las ramas, ZIP, repositorios externos, respaldos o equipos locales, ni verifica los SHA declarados de los originales.


## Addendum 29-dic-2026 — ZIP localizados en main

El árbol recursivo completo de main sí contiene cuatro ZIP históricos (Entrada 009, Entrada 010, Entrada 023 y prototipo temprano octubre). Sus rutas, tamaños y Git blob SHA están en la Reconstrucción 40. Esto corrige el alcance del inventario anterior: los ZIP no están ausentes de main. Aún no se han descargado ni inspeccionado sus manifests internos, CRC, hashes SHA-256 ni importación Godot. La búsqueda de los 14 nombres de anexos como archivos individuales es una comprobación distinta: los textos siguen preservados dentro del Registro Maestro v1.6. No confundir existencia del ZIP con disponibilidad de cada anexo individual.


## Addendum 29-dic-2026 — cobertura de anexos 02–04

Se cotejaron directamente los rangos del Registro Maestro v1.6:

- **Anexo 02 (líneas 2697–2723):** su análisis de PlanetaProcedural, CriaturaJugador y GestorFrecuenciasEcos coincide con la reconstrucción 09; esta conserva aportes, límites y la advertencia de que los fragmentos no son código listo para combinar.
- **Anexo 03 (líneas 2724–2803):** su bloque de Entradas 011–016 queda ampliado en la Reconstrucción 07 con detalles de fantasma de construcción, audio procedural, Ecos 3D, industria/RP, supervivencia, refugios, recolección, geología y alcance de prueba.
- **Anexo 04 (líneas 2804–2838):** su estado probado de Entrada 016, corrección preparada de Entrada 017, inteligencia social, lenguaje sonoro, geometría planetaria variable y orden histórico de trabajo quedan añadidos como addendum a la Reconstrucción 07.

**Interpretación:** los contenidos de esos anexos ya tienen reconstrucciones derivadas más completas, pero esto no localiza los archivos individuales originales ni verifica sus SHA-256 históricos. La transcripción original permanece en el Registro Maestro v1.6. No se deben recrear bajo los nombres originales ni declarar que el código de Entradas 011–017 está integrado al runtime actual.



## Addendum 29-dic-2026 — búsqueda de nombres en PR principales

Se listaron los archivos cambiados de las PR #1, #14, #33, #63 y #69 del repositorio principal y se compararon contra los 13 nombres de archivos individuales declarados para los anexos 02–14. No hubo coincidencias exactas por nombre en esas listas.

**Alcance de la comprobación:** es una búsqueda de nombres exactos dentro de los archivos cambiados de esas cinco PR. No demuestra ausencia en todas las ramas, otros PR, repositorios, ZIP, adjuntos, OneDrive o respaldos locales. Tampoco compara contenido por similitud ni verifica los SHA-256 históricos. La búsqueda debe continuar en ramas y paquetes que aún no se hayan inspeccionado.


## Addendum 29-dic-2026 — cotejo textual de anexos 05–14

Se comparó el cuerpo de los anexos 05–14 en sus rangos originales del Registro Maestro v1.6 con el bloque de transcripción de las reconstrucciones 17–26. Tras normalizar saltos de línea y espacios, **los diez cuerpos coinciden exactamente**. En la Reconstrucción 17 hay una frase editorial antes de la transcripción, pero el cuerpo del Anexo 05 coincide; en 18–26 los bloques transcritos también coinciden.

Este cotejo demuestra igualdad textual normalizada del cuerpo, no identidad byte a byte del archivo independiente ni verificación de los SHA-256 históricos declarados para esos archivos. La procedencia sigue siendo el contenedor Registro Maestro v1.6. Los archivos independientes originales no se dan por recuperados.


## Addendum 29-dic-2026 — transcripciones literales de anexos 02–04

Además del análisis y la ampliación temática, se copiaron los rangos originales completos del Registro Maestro v1.6 a sus reconstrucciones derivadas:
- Anexo 02, líneas 2697–2723 → Reconstrucción 09, sección 7.
- Anexo 03, líneas 2724–2803 → Reconstrucción 07, sección 11.
- Anexo 04, líneas 2804–2838 → Reconstrucción 07, sección 11.

Los bloques se tomaron directamente del contenedor en main. Son transcripciones del texto contenido en el Registro, no recuperación de los archivos independientes con sus SHA históricos. Los análisis y addenda editoriales permanecen fuera de los bloques literales.

## Addendum 30-dic-2026 — verificación cruzada de nombres y destinos

Se volvió a comprobar el árbol Git recursivo de `main` en el commit `a09e6102446679c040c282407b2ab6171a47163c`: 14.417 entradas, respuesta no truncada. Ninguno de los 14 nombres de archivo individual aparece como basename exacto. También se compararon esos 14 nombres contra los archivos cambiados de PR #1 (23 rutas), #14 (3), #33 (7), #63 (128) y #69 (208); no se encontraron coincidencias exactas.

Esta búsqueda es deliberadamente estricta por basename y cubre el árbol de `main` y las listas de archivos cambiados de esas cinco PR. No equivale a un rastreo semántico de todos los blobs/commits de todas las ramas ni a una búsqueda en ZIP, LFS, OneDrive, biblioteca o equipos locales. Por tanto, el estado correcto es **no localizados en main ni en los diffs de esas cinco PR**, no «destruidos» ni «ausentes de todos los repositorios».

**Cobertura documental actual:**
- Anexo 01: contenido textual cotejado con el concepto temprano; SHA histórico declarado distinto al de la fuente adjunta, sin identidad binaria demostrada.
- Anexos 02–04: transcripciones completas en Reconstrucciones 09 y 07, respectivamente.
- Anexos 05–14: transcripciones cotejadas con sus rangos y conservadas en Reconstrucciones 17–26; el cotejo normalizado de los diez cuerpos dio coincidencia exacta.
- Para ninguno de los 14 se ha recalculado el SHA-256 histórico contra un archivo independiente original disponible. Los SHA de la tabla son declaraciones del registro fuente, no checksums verificados en esta pasada.

No recrear los archivos bajo sus nombres originales ni afirmar recuperación binaria. La reconstrucción derivada debe permanecer claramente identificada y enlazada al rango fuente.
