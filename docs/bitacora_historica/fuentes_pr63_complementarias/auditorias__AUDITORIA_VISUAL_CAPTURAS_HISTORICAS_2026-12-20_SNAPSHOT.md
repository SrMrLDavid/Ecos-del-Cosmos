<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_VISUAL_CAPTURAS_HISTORICAS_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: c999edcda4b4e3fa4e2a4f887ff33dcd2cdac68d. Copia preservada sin cambiar su estado de autoridad. -->

# Revisión visual de las 22 capturas históricas — 20-dic-2026

**Base:** main, carpeta docs/capturas.  
**Método:** inspección visual de los 22 PNG recuperados de GitHub.  
**Importante:** son capturas históricas de distintas entradas, no una prueba del HEAD actual ni del hardware actual.

## 1. Inventario visual

| Archivo | Git blob SHA | Bytes |
|---|---|---:|
| `docs/capturas/006_carga.png` | `b5bbe2ee2c4cc9f0dcb706d9c4e6ac29a2dd8021` | 91340 |
| `docs/capturas/006_menu.png` | `5df2d3fe05aff0bc29b4c0542f5130eee6cbab08` | 145392 |
| `docs/capturas/006_opciones.png` | `a393ba77ae85976d26ed03597c86a7fde71d4e75` | 176219 |
| `docs/capturas/008_helado.png` | `e2e195d9aab2a1815b22f8c5ec25bda92f05afa5` | 241964 |
| `docs/capturas/008_oceanico.png` | `bb2a73ca81ae344614c140b36a1b9a263250ed3d` | 271524 |
| `docs/capturas/009_celula_en_juego.png` | `f4ca0c06ed884e8ae685b55f5acb03f3d314d096` | 75050 |
| `docs/capturas/009_menu.png` | `b285037ade3ffd0492340e3b469a9b025a55f129` | 138528 |
| `docs/capturas/010_comer.png` | `fe061215c196a4a5213810b1cbee9a871436c7af` | 67955 |
| `docs/capturas/012_celula_fumarola.png` | `b73a50a3b25f22e4e217b172b32ac723bb44d3e3` | 82894 |
| `docs/capturas/012_celula_poza.png` | `656cce58c4cd25476fd344896b0d9d21e156acad` | 124958 |
| `docs/capturas/012_pausa.png` | `b4f0230d810f617bd1f3342539f74b2d40940d5b` | 134093 |
| `docs/capturas/entrada_001_cinematica.png` | `ae512cf0dce4a1aa01a191fc0cdda0d6f9870cca` | 222978 |
| `docs/capturas/entrada_002_colision.png` | `aca23957523a437bca1dc25ffabde6de6cd87332` | 94089 |
| `docs/capturas/entrada_002_mundo.png` | `ce0c8b69f6f3f0ee15febb89c654f45d932ed00c` | 65425 |
| `docs/capturas/entrada_002_ondas.png` | `ec75d1887d2194e503a0103cfc3c4fca3332a64a` | 228956 |
| `docs/capturas/entrada_003_baliza.png` | `d0e6451c09d2f6bf9aa85c960373d2919535479c` | 124202 |
| `docs/capturas/entrada_003_mundo.png` | `8b407e0f619c10fa30ae1caeb50f6753baafb9b1` | 68156 |
| `docs/capturas/entrada_004_cinematica_final.png` | `63b94cbb9321745e1cd86ffa5d6acb81009216c2` | 107509 |
| `docs/capturas/entrada_004_origen.png` | `da93eb32ead025f24dd233327429adfbd6033725` | 33609 |
| `docs/capturas/entrada_005_celula_3d.png` | `4a710d5d70d5994e14172b262274eec0d3a55cfb` | 106425 |
| `docs/capturas/entrada_005_evolucion.png` | `c2ecf8943877c3f91d039b60f4a4c00e86cbbb9f` | 234289 |
| `docs/capturas/entrada_005_modelado.png` | `355e31bd821d11c3241cf8a3b767c9c5e9105de2` | 78956 |

## 2. Lectura por grupos

### Entrada 006
- Carga y menú: composición espacial oscura con célula como elemento focal; no hay viaje por múltiples escalas. El menú histórico tiene una composición más cercana a una escena fija de organismo en espacio que a un observatorio cósmico.
- Opciones: pantalla de configuración simple y legible en escritorio; no demuestra navegación táctil ni escalado en móvil.

### Entrada 008
- Dos planetas de muestra (helado y oceánico) muestran variedad cromática y parámetros ambientales.
- La captura oceánica enseña un valor de gravedad de 2,25 g, superior al rango 0,4–2,0 g exigido por el selector de mundo inicial que se inspeccionó en código. Esto es compatible con una muestra de laboratorio, no necesariamente con planeta elegible para partida.
- La captura no demuestra que océanos subsuperficiales, atmósferas o biomas estén simulados funcionalmente.

### Entradas 009–012
- La protocélula aparece como esfera/compartimento translúcido con moléculas alrededor; HUD muestra ADN, pulsos y barras de lípidos/aminoácidos/nucleótidos.
- La pantalla de alimentación y las escenas de fumarola/poza muestran diferencias visuales entre entornos, pero la imagen no prueba que haya cinco mecánicas ecológicas independientes.
- La pausa tiene paneles simples; el control táctil se representa con flechas/botones, pero no es evidencia de prueba física en Android.

### Entradas 001–005 (historia visual anterior)
- Las capturas de colisión muestran fragmentos y un planeta, pero una imagen fija no prueba transferencia de masa, reacreción ni física orbital.
- Las escenas de mundo muestran versiones de superficie/atmósfera más simples, con cielo azul y suelo plano; no deben confundirse con el generador planetario procedural actual.
- La cinemática final usa título y frase narrativa sobre una célula; la escena de origen 2D presenta moléculas y objetivos; las capturas 3D de Entrada 005 muestran célula, HUD y una pantalla de evolución por lista de partes.
- La pantalla de evolución muestra partes como flagelo, cilios, espinas, fotorreceptor y mecanorreceptor con estado «ya evolucionado». Visualmente respalda la observación de que el prototipo histórico se orientaba a desbloqueos/lista de partes, no al editor libre y la selección heredable que el PO aprobó después.
- La captura de modelado compara dos formas de criatura; no acredita que exista un editor de esculpido libre.

## 3. Hallazgos y límites

1. Las imágenes documentan evolución visual de distintas entradas y sirven para comparar dirección artística, UI, escala y progreso.
2. No son evidencia de que todas las funciones representadas estén implementadas hoy ni de que la versión de main reproduzca esas escenas.
3. Las capturas no acreditan rendimiento, resolución adaptativa, tacto real, compatibilidad Android, física ni audio.
4. Las escenas antiguas de colisión y origen deben tratarse como referencias históricas; las especificaciones posteriores de universo compartido y formación planetaria requieren validación en la rama actual.
5. I-029 propone una composición futura diferente: un director de cámara multiescala con eventos temporales y microescenas, no una copia de una captura histórica ni de Spore.

**Estado:** 22/22 capturas inspeccionadas visualmente. La validación visual de la build actual y de PR #62 es una tarea separada.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.44. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
