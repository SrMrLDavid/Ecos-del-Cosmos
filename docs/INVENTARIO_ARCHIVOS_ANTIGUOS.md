# Inventario del ZIP «Ecos del Cosmos — Archivos antiguos» (entregado por el PO el 2026-12-13)

**Qué es esto:** un inventario de lo que contiene el ZIP, para saber qué hay de reutilizable. **No se copió nada al repositorio** (es público y el ZIP pesa ~107 MB, 3 771 archivos). **No se ejecutó ni se probó el código antiguo.** Lo dicho abajo sale de nombres de archivo, tamaños, comparaciones de archivos entre carpetas y de los LEEME/registros incluidos; no de leer cada script.

## 1. Contenido
| Carpeta | Qué parece ser | Archivos |
|---|---|---|
| `Ecos_del_Cosmos_Entrada_000` … `021` (22 carpetas) | Instantáneas completas del proyecto Godot de la serie antigua (GENESIS) tras cada entrada. De 3 MB a 6 MB cada una; la 021 es «sonido común 2D=3D + Crónica en el juego» | 21 a 269 |
| `ecos-del-cosmos` | Estado posterior a la 021: su LEEME dice **«Entrada 022 v1 (paridad 2D↔3D)»** y su registro es `Registros_000-022.txt` (~619 KB). Es el más completo: 75 scripts `.gd`, 282 archivos | 282 |
| `cispph-simulador`, `cispph-simulador V1…V4`, `cispph_simulador N` | **Proyecto universitario CISPPH, independiente del juego.** No se inspeccionó su contenido. **No debe mezclarse con Ecos ni subirse a este repositorio** (puede contener nombres de compañeros del curso) | 78 a 114 c/u |

Ningún proyecto antiguo trae audio, imágenes ni modelos de terceros: todo es código y datos (solo `icon.svg`). Los LEEME de la serie dicen que el sonido, las partículas, los planetas y los personajes son procedurales.

## 2. Cómo creció la serie (archivos nuevos por carpeta, sin contar `.godot`)
Entradas 000-018: crecimiento lento (0 a 24 archivos nuevos por entrada), con una limpieza en la 014 (37 archivos retirados). **Saltos grandes:** 019 (+83 archivos, 31 scripts nuevos), 020 (+61, 22 scripts) y 021/022 (cierre y paridad). Eso coincide con el relato del registro: la 019 «recupera lo que funcionaba» y la 020 es «el proyecto unificado». Datos por carpeta en `/tmp` de la sesión de Claude, no archivados.

Títulos de entrada que trae el registro (000-022): primer boceto · primera célula · primer descubrimiento · primera forma de vida · cuaderno científico · memoria del mundo · primer planeta 3D · bajo la superficie (voxel) · persistencia de excavación · soportes de mina · construcción modular · el gran salto · refugios y derrumbes · la excavación que se rellenaba · túneles y ruta jugable · legibilidad y auditoría de parqueaderos · escena demostrativa C.I.S.P.P.H. · el HUD se vuelve módulo · la primera expedición · recuperar lo que funcionaba · el proyecto unificado · sonido común y Crónica · paridad 2D↔3D. Dentro de la 020 hay una lista de «entradas 024-038» (núcleo común, objetivos, menú F2, progreso compartido, mundo 3D unificado, estética retro, célula y creador, energía y megalitos, bestiario, espacio 3D, puesto de control, opciones y amenazas, arquitectura anfibia, cierre).

## 3. Candidatos a reutilizar en ORIGIN (a evaluar caso por caso; ninguno está adoptado)
Regla de `RECURSOS_EXTERNOS.md §7`: reutilizar solo tras comprobar función, compatibilidad, calidad y licencia. Aquí no hay terceros; el código es propio (escrito en sesiones con Claude), pero está en **GDScript de Godot 4.7.2 de otra arquitectura** (autoload `Sesion`, módulos en `scenes/`), no en la de ORIGIN (`Datos`, `Partidas`, `Entrada`…).

| Pieza antigua (en `ecos-del-cosmos/scenes/…`) | Para qué serviría | Entrada ORIGIN | Nota |
|---|---|---|---|
| `nucleo/organismo.gd` (reglas puras del organismo y mutaciones, «portable») | Referencia para el modelo de cuerpo y mutaciones del editor | 012 Editor | Leer antes de diseñar; ORIGIN ya tiene `Genoma` |
| `personaje/tableta_dibujo.gd`, `cuerpo_3d.gd`, `creador_organismo.gd` | Idea de dibujar el contorno y convertirlo en cuerpo 3D (visión del PO de partes dibujadas en tableta) | 012 Editor / futuras | Distinto del editor aprobado (D-23); comparar antes de decidir |
| `nucleo/sintetizador.gd`, `perfil_sonoro.gd`, `modulos/audio_notas.gd`, `data/perfil_sonoro.json` | Síntesis procedural y perfil sonoro común | 007 Audio | ORIGIN ya tiene sintetizador propio (E007 lo desacopla); comparar |
| `espacio3d/` (`nave_6dof`, `campo_estelar`, `planeta_esfera`, `estacion_orbital`) | Vuelo espacial 6DOF y campo de estrellas | ORIGIN 002+ (espacio) | El planeta de ORIGIN es `PlanetaProc`; no duplicar |
| `nucleo/estado_vital.gd` («el oxígeno baja primero»), `modulos/ciclo_supervivencia.gd`, `refugios.gd`, `derrumbes.gd`, `recoleccion.gd`, `industria.gd` | Supervivencia, refugios, derrumbes, industria en superficie | ORIGIN 003+ (superficie) | Reglas que el PO pidió (derrumbes sin soportes, suelos sueltos) |
| `modulos/bestiario.gd`, `energia_puntos.gd`, `megalitos.gd`, `data/lore.json` | Fauna por planeta, energía, Resonador y lore | ORIGIN 002+ | Lore a cruzar con `CONTENIDO_CIENTIFICO.md` y el Eco |
| `modulos/retro_pantalla.gd` (paleta, tramado Bayer, niebla) | Estilo visual retro | Calidad visual | Costo en teléfono desconocido |
| `modulos/controles_tactiles.gd` | Táctil | — | Ya reemplazado por `EntradaTactil` (E004) |
| `nucleo/sesion.gd`, `diagnostico.gd`, `tools/pruebas/` | Contexto global y pruebas | — | Ya sustituidos por `Datos`/`Partidas`/pruebas de ORIGIN |
| `puesto/` (puesto de control, reglas R1-R6) | **Parte de CISPPH**: no se reutiliza en el juego | — | Independencia de CISPPH (HISTORIA C-04) |
| `docs/INVENTARIO_HTML_VS_GODOT.md`, `INVENTARIO_PARIDAD_2D_3D.md`, `ARQUITECTURA_ANFIBIA.md`, `DISENO_TECNICO_25D_OPTIMIZACION.md`, `INFORME_PARA_CHATGPT_Entradas_024-038v2.md` | Ideas ya expresadas por el PO (juego HTML, paridad 2D/3D, portabilidad, 2.5D) | Documentación e ideas | Material para ChatGPT (R-17 y diseño) |

## 4. Qué NO se sabe (honestidad)
- No se sabe si esos proyectos corren hoy: los LEEME dicen que una sesión anterior los ejecutó en la nube (diagnóstico 127/127, pruebas en 0), pero **esta sesión no lo reprodujo** y el propio LEEME aclara que el PO no los jugó en su PC en esa fecha.
- La correspondencia entre la numeración 000-022 de este ZIP y GENESIS 001-023 está **sin confirmar** (HISTORIA C-10).
- No se comparó byte a byte con `archivo/GENESIS/` del repositorio (que conserva un proyecto «Entrada_023 Parqueadero Integrado», 4 ZIP de entregas y los registros).

## 5. Propuesta (sin hacerla; necesita autorización del PO)
1. **No subir el ZIP al repositorio público.** Si se quiere un respaldo, que sea fuera del repo (el PO ya lo conserva) o en una rama privada si algún día cambia la visibilidad.
2. Si el PO lo pide, Claude puede **extraer** del ZIP, pieza por pieza y con prueba, lo que decida reutilizar (por ejemplo, `organismo.gd` como referencia para la entrada 012) y registrar la procedencia en `RECURSOS_EXTERNOS.md §8`.
3. Que ChatGPT lea `Registros_000-022.txt` y los informes de `docs/` del ZIP (el PO se los pasa) para extraer **ideas del PO** a `IDEAS.md` sin perder nada.
