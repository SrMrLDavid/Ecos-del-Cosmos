# INV-04C — Cobertura de pruebas de cinemática, impactos y límites visuales

> Fecha: 01-ene-2027  
> Rama: `auditoria/inventario-integracion-recursos-2026-12-29`  
> Alcance: lectura estática de pruebas de cinemática, modelo de colisión y traspaso.  
> Estado: análisis de cobertura; no se ejecutó Godot ni se certificó renderizado/sonido en hardware real.

## 1. Conclusión

El repositorio ya contiene una cantidad útil de pruebas para la cinemática y no sería correcto afirmar que el sistema carece de pruebas. Hay pruebas para fases, trayectorias de impacto, fractura, distribución de masa, ondas y traspaso de cámara a Protocélula.

Sin embargo, la cobertura inspeccionada es principalmente **determinista y estructural**. Comprueba valores, geometría, visibilidad de nodos, estados y condiciones internas del montaje. No demuestra por sí sola que el impacto se lea bien en una captura/render real, que todos los eventos aleatorios se vean convincentes en muchas semillas, ni que la experiencia se haya aceptado visualmente en el equipo del responsable.

Esto explica por qué una prueba automatizada puede pasar mientras el usuario todavía observa roces, trayectorias que parecen esquivar el planeta o destrucción poco legible. No invalida la prueba: define su límite.

## 2. Pruebas existentes identificadas

| Prueba | Qué cubre según el código | Qué no demuestra por sí sola |
|---|---|---|
| `prueba_cinematica_fases.gd` | Preparación/liberación de fases, expansión gradual, órbitas, orientación de cámara, selección de impactor, penetración/solapamiento, activación de fractura, fragmentos, reacreción y ondas. | Calidad visual real, legibilidad del contacto desde distintos encuadres y variedad suficiente de semillas. |
| `prueba_modelo_colision_cosmica.gd` | Determinismo del reparto de masa, conservación de masa, límites de fragmentos y un caso oblicuo. | Animación 3D, trayectoria en pantalla, materiales, iluminación y percepción de explosión/destrucción. |
| `prueba_traspaso_cinematica.gd` | Traspaso de cámara, FOV, distancia, escala y semilla; opción de omitir y consumo del estado por Protocélula. | Aceptación del montaje narrativo y continuidad visual final en una sesión completa. |
| `prueba_microcinematica.gd` | Eventos breves de división, omisión, restauración de cámara y controles. | Cinemática inicial de universo/manzana o impactos astronómicos. |

## 3. Hallazgo sobre la prueba de impacto

`prueba_cinematica_fases.gd` busca una semilla reproducible que el catálogo clasifique como impacto protoplanetario y usa esa semilla para probar el camino real de la colisión. En el instante de aproximación comprueba, entre otras condiciones:
- que el punto final del impactor coincide con el eje de visión previsto;
- que el impactor inicia desde una posición orbital razonable;
- que la distancia de contacto supera la tangencia con solapamiento adicional;
- que el centro del impactor cruza la superficie;
- que la fractura sustituye temporalmente la superficie intacta por fragmentos;
- que la limpieza restaura el remanente sin dejar fragmentos huérfanos.

La prueba también verifica que el catálogo puede producir tres tipos de evento a lo largo de un conjunto de semillas: impacto, encuentro cercano y ausencia de gran colisión. No se observó en el fragmento revisado un barrido completo de la cinemática visual para muchas semillas de impacto ni una ejecución visual de cada categoría.

**Interpretación correcta:** el código tiene una regresión automatizada fuerte para un caso de impacto elegido y varias invariantes internas. No equivale a validación visual de todos los casos.

## 4. Por qué pueden persistir los problemas reportados

El usuario ya observó tomas donde los cuerpos parecían rozarse o pasar de lado y la destrucción no se entendía claramente. Las pruebas actuales reducen el riesgo de errores geométricos en el caso cubierto, pero aún pueden quedar:
1. otras semillas/eventos con trayectorias distintas;
2. discrepancias entre posición calculada, escala visual, material y cámara;
3. contacto real que ocurre fuera del encuadre o queda tapado por el propio cuerpo;
4. fragmentación que sucede técnicamente, pero con duración, contraste, tamaño o velocidad poco legibles;
5. diferencias entre captura headless, renderer Compatibility y el equipo del usuario;
6. variación de calidad por el ajuste de partículas.

No se afirma que todos esos fallos estén presentes: son dimensiones que la prueba estática no cierra.

## 5. Cobertura que falta proponer

### 5.1 Prueba automatizada de trayectorias

- Barrer un conjunto documentado de semillas que produzca impacto.
- Incluir encuentros cercanos y ausencia de gran colisión como rutas visuales separadas.
- Registrar por caso: ID de evento, semilla, radios, distancia mínima, penetración, alineación con cámara, tiempo de contacto y número de fragmentos.
- Fallar si el impactor no cruza el umbral geométrico requerido o si el contacto ocurre fuera de un rango de encuadre.
- Mantener determinismo: los fallos deben poder reproducirse con la semilla registrada.

### 5.2 Validación visual reproducible

- Capturar fotogramas antes del contacto, contacto, fractura, eyección y reacreción.
- Comparar una selección fija de semillas, no una sola captura.
- Verificar que se distingue qué cuerpo impacta a cuál, que el contacto ocurre en pantalla y que la superficie se destruye/reconstruye de forma legible.
- Probar perfiles de calidad baja/media/alta y Compatibility.
- Revisar el resultado en el PC del usuario; las capturas automatizadas no sustituyen su aceptación.

### 5.3 Validación de transición y narrativa

- Probar terminar y saltar la cinemática.
- Comprobar que cámara, escala de protocélula, semilla y estado se conservan.
- Separar los tests de transición técnica de la aprobación del nuevo prólogo de la manzana (INV-04B).

## 6. Estado de CI y ejecución

En el momento de la revisión, el último commit de la rama documental PR #70 no tenía ejecuciones de workflow asociadas devueltas por la consulta de runs y no presentaba checks combinados. Por ello:
- no se declara que estas pruebas se hayan ejecutado en esta sesión;
- no se extrapola el resultado histórico de otras ejecuciones a este commit;
- la lectura de un script de prueba no es evidencia de que haya pasado.

La ejecución debe confirmarse con un run asociado al SHA exacto y conservar logs/resultados.

## 7. Evidencias

| Archivo | SHA Git |
|---|---|
| `juego/pruebas/prueba_cinematica_fases.gd` | `5cb65da31b7a4a27fa02c6c4f258bea75363dd5e` |
| `juego/pruebas/prueba_modelo_colision_cosmica.gd` | `5dac2d1b13beb41906a66d98852fdfba6226d4c6` |
| `juego/pruebas/prueba_traspaso_cinematica.gd` | `6ed6a8808b5ac48f0fcc08ab594eea606fe1a8a4` |
| `juego/pruebas/prueba_microcinematica.gd` | `ff7089527ab0683d5f1e3406ffa23bec877436b6` |
| `juego/scripts/vista/cinematica_inicio.gd` | `aac09ca7b6c3445fa5cafb8b0a700d3d87146337` |

## 8. Decisión

- Conservar las pruebas existentes; no reescribirlas por duplicado.
- No relajar los umbrales actuales de contacto.
- Añadir cobertura multi-semilla y capturas de estados críticos en una tarea de implementación separada.
- Registrar fallos con semilla y fotograma para que puedan reproducirse.
- Mantener la distinción: prueba automatizada ≠ render/sonido real ≠ confirmación del usuario ≠ aceptación.

No se modificó runtime ni se integró nada en `main`.
