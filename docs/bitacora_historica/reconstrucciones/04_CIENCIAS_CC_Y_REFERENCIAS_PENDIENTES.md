# Reconstrucción y trazabilidad de investigación científica — CC-01 a CC-55

**Naturaleza:** mapa de recuperación y estado; no es una nueva revisión científica.  
**Fuentes primarias recuperadas:** documento original de contenido científico en PR #1, matriz de trazabilidad y puntos de control en PR #63, además de la bitácora entregada el 28-dic-2026.  
**Estado:** las 55 filas y el mapa de trazabilidad están preservados como snapshots; la verificación individual de todos los subclaims y la aceptación de diseño siguen abiertas.

## 1. Corrección del diagnóstico anterior

Una versión inicial de este documento indicaba que no se habían reconstruido las 55 fichas y que solo se conservaban explícitamente CC-45–CC-55. Tras revisar PR #63 y la rama histórica de PR #1, esa formulación requiere precisión:

- El **documento científico original** con las 55 filas CC-01–CC-55 está preservado como snapshot.
- La **matriz de trazabilidad** también contiene las 55 filas, los estados de revisión, los informes relacionados, claves de bibliografía sugerida y el pendiente principal de cada tema.
- Se recuperaron cuatro puntos de control científicos de subconjuntos del catálogo y una actualización específica de S46/CC-48.
- Lo que no está cerrado no es la existencia del inventario, sino la trazabilidad exhaustiva de cada subafirmación, cifra y ejemplo hacia su fuente; tampoco está aprobada automáticamente la traducción al juego.

El índice completo y los snapshots exactos están en [fuentes_cientificas/README.md](../fuentes_cientificas/README.md).

## 2. Inventario de fuentes y procedencia

| Fuente | Procedencia | Qué aporta |
|---|---|---|
| `CONTENIDO_CIENTIFICO.md` | PR #1, blob `f6ebc45c0378c48730f808e02d17b04f898f10cd` | Documento base original de diseño científico, CC-01–CC-55 y mecánicas M-01–M-04 |
| `MATRIZ_TRAZABILIDAD_CIENTIFICA_CC01_CC55_2026-12-21.md` | PR #63, blob `a1afd8b3f305239531f2c177042eeda2a8514176` | Matriz con ID, tema exacto, R1/R2/R3/P, informes/anchors, referencias S01–S56 y pendientes |
| Punto de control CC-01–03/19/30–31/36–48 | PR #63 | Revisión dirigida de temas seleccionados; no valida las 55 filas |
| Punto de control CC-04–CC-18 | PR #63 | Estrellas, remanentes, medios cósmicos y transitorios |
| Punto de control CC-20–CC-29/33–35 | PR #63 | Partículas, objetos menores, Theia, nucleosíntesis y agua |
| Punto de control CC-45–CC-55 | PR #63 | Arqueas, oxígeno, eucariogénesis, multicelularidad y animales |
| Actualización S46/CC-48 | PR #63 | Actualización bibliográfica específica del Gran Evento de Oxidación |

Las fuentes se copian como snapshots identificados en `docs/bitacora_historica/fuentes_cientificas/`. No se sobrescriben los documentos de PR #1 o #63 ni se fusionan esas PR.

## 3. Temas recuperados en la matriz CC-01–CC-55

| Rango | Temas de las filas originales |
|---|---|
| CC-01–CC-03 | Materia bariónica, materia oscura y energía oscura |
| CC-04–CC-10 | Protoestrellas, enanas marrones/blancas, estrellas de neutrones, púlsares, magnetares y objetos Thorne–Żytkow |
| CC-11–CC-18 | Estructuras a gran escala, filamentos/vacíos, medio interestelar/intergaláctico, cuásares, blázares, GRB y FRB |
| CC-19–CC-23 | Fondo cósmico de microondas, rayos cósmicos, neutrinos, ondas gravitacionales y antimateria |
| CC-24–CC-29 | Planetas errantes/enanos, lunas, posibles sublunas, centauros/TNO, polvo cósmico y micrometeoritos |
| CC-30–CC-35 | Impacto gigante de Theia, Big Bang/primeros elementos, primeras estrellas, supernovas/enriquecimiento, formación de sistemas planetarios y origen del agua terrestre |
| CC-36–CC-44 | Tierra habitable, fuentes hidrotermales, charcas/ciclos/gotas/hielo, moléculas orgánicas, lípidos/vesículas, nucleótidos, mundo de ARN, protocélulas y LUCA |
| CC-45–CC-55 | Arqueas/bacterias, estromatolitos, cianobacterias/fotosíntesis oxigénica, Gran Oxidación, endosimbiosis, huésped/eucariogénesis, multicelularidad, coanoflagelados, especialización celular, Ediacara y diversificación cámbrica |

La tabla anterior es una guía temática de rangos; para los títulos exactos, las categorías y las fuentes se debe consultar la matriz snapshot.

## 4. Estados de revisión y su significado

La matriz original define:
- **R1:** revisión dirigida con al menos una fuente identificable de primer nivel.
- **R2:** revisión con controversia, dependencia de modelo, proxies indirectos o límites relevantes.
- **R3:** actualización con fuente reciente.
- **P:** queda pendiente cerrar trazabilidad de subclaims/cifras/ejemplos o revisar la formulación original.
- **N/A:** la columna de propuesta/mecánica es diseño, no hecho científico.

**R1/R2/R3 no significan ciencia cerrada, aprobación del PO ni mecánica implementada.** El encabezado del documento original indica que su clasificación inicial era preliminar y que no se habían consultado fuentes primarias durante aquella sesión. Las auditorías posteriores mejoraron la trazabilidad de temas concretos, pero no convierten todo el catálogo en una revisión exhaustiva.

## 5. Correcciones y temas sensibles conservados

- **CC-26/27/28:** CC-26 son lunas; CC-27 son posibles sublunas; CC-28 centauros/TNO. La matriz indica que una versión anterior tenía numeración desplazada.
- **CC-32:** la actualización sobre las primeras estrellas incorpora observaciones espectroscópicas recientes de JWST/Hebe; la atribución a Population III y sus características poblacionales continúan dependiendo de modelos.
- **CC-39/41:** Bennu presenta moléculas y componentes relevantes para química prebiótica, pero eso no demuestra vida ni detección de ATP completo.
- **CC-46/47/48:** estromatolitos, fotosíntesis oxigénica y Gran Oxidación son temas distintos y consecutivos. La producción local de O₂ no equivale a su acumulación atmosférica global.
- **CC-48 / S46:** S46 corresponde a la Gran Oxidación (CC-48), no a estromatolitos (CC-46). La revisión Crockford et al. (2026) añade evidencia y contexto, pero no elimina incertidumbres de proxies, magnitud, trayectoria o final del GOE.
- **CC-50:** las fuentes de 2026 dejan diferencias en el orden y la contribución de los socios bacterianos en la eucariogénesis.
- **CC-52:** la posición de la raíz del árbol animal sigue discutida; no fijar una única hipótesis como canon científico.
- **CC-38:** gotas atmosféricas se conservan como escenario/hábitat hipotético de interés para el juego, no como afirmación de que la vida terrestre surgió allí.
- **Poincaré:** la recurrencia no garantiza reconstrucción exacta de una manzana ni un Big Bang cíclico demostrado.

## 6. Referencias sin URL específica en la bitácora

La bitácora principal también conserva títulos o dominios sin dirección completa, entre ellos:
- «Ślad proto-Ziemi odkryty w najstarszych skałach | Urania - Postępy Astronomii».
- «Egy másik bolygó maradványait rejti a földköpeny mélye».
- «How many times has Earth orbited the sun?».
- «Astrobiology: The Search for Life Beyond Earth | Futurism».
- Menciones a nature.com, annualreviews.org y cambridge.org sin una URL individual inequívoca.

No se inventan direcciones para esos casos. Las URLs completas presentes en la fuente de 28-dic están en `FUENTES_URL_ORIGINALES.md`; las claves S01–S56 y URLs asociadas están preservadas en la matriz de trazabilidad.

## 7. Relación con sistemas de Ecos del Cosmos

La investigación puede informar, una vez revisada y aprobada por etapa, sistemas como:
- `Genoma`, `Criatura`, `SimCelula`, `Microbios`, `MundoMicro` y `MicrocinematicaDivision`;
- metabolismo, sensores, locomoción y adaptación;
- taxonomía, parentesco, filogenia y transferencia horizontal;
- enfermedades, parasitismo, simbiosis y redes ecológicas;
- materiales, geología planetaria, eventos cósmicos y cuaderno científico.

La conexión temática no demuestra que el sistema exista en runtime ni que todas las afirmaciones sean aplicables a una mecánica. Las propuestas M-01–M-04 permanecen en el documento científico original como material de diseño, no como aprobación de implementación.

## 8. Trabajo pendiente real

1. Auditar cada fila y subclaim contra la fuente citada; la matriz es un mapa, no sustituto de la bibliografía primaria.
2. Verificar fechas de publicación, alcance, incertidumbre, método y si cada fuente respalda la afirmación concreta.
3. Identificar lagunas de las claves S01–S56 y referencias que solo están expresadas como título/dominio.
4. Añadir addenda fechados para corregir cifras, interpretaciones o etiquetas; no reescribir la procedencia original.
5. Mantener separados hecho observado, modelo, hipótesis, interpretación, ficción y concesión jugable.
6. Revisar las mecánicas M-01–M-04 por separado de la ciencia: una fuente científica correcta no implica que una mecánica sea viable o aprobada.
7. Obtener aprobación expresa del PO antes de tratar cualquier propuesta científica como canon del juego.

**Estado:** contenido base CC-01–CC-55 y matriz con fuentes/revisión preservados en snapshots dentro de esta rama de archivo. La verificación exhaustiva de cada subclaim y la aceptación de las mecánicas siguen pendientes.


## Addendum de cobertura — 29-dic-2026

La matriz snapshot contiene 55 filas. Conteo de marcas: R1 en 45, R2 en 32, R3 en 3 y P en 1 (CC-53); las marcas se solapan y no son categorías excluyentes. El índice FUENTES_URL_ORIGINALES.md contiene 86 URLs únicas, que no equivalen a 86 páginas abiertas o verificadas. Ver Reconstrucción 41 para alcance y pendientes por prioridad.
