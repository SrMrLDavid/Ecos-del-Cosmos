# Estudio 001 — Primera lectura de referencias P1/P2

**Fecha:** 2026-12-18  
**Repositorio:** `SrMrLDavid/ArchivosUtilesDeSporeParaEcosDelCosmos`  
**Rama revisada:** `main`  
**Commit:** `654c775177044faa5a523bb6a4bef4caeb1b66f2`  
**Alcance:** muestra inicial de archivos de texto consultados directamente desde GitHub; no es una auditoría exhaustiva de los 49.994 recursos.

## 1. Hallazgo general

Los recursos consultados muestran un sistema compuesto por metadatos de piezas, plantillas, geometría, animación, locomoción, eventos, efectos y presentación. No son solamente modelos aislados. Un flujo que merece investigarse es:

**definición de pieza → plantilla/conectores → geometría/rig → capacidades → animación y gait → eventos de sonido/VFX → presentación en editor/UI.**

Esta es una síntesis de la muestra leída, no una afirmación de que toda la arquitectura de Spore funcione exactamente igual.

## 2. Archivos de animación y locomoción inspeccionados

### `animations~/BP1_cycle_run.animation.anim_t`
- Declara `length 61` y seis eventos de pisada (`footstep`).
- Organiza canales de raíz, cabeza/boca, morphs faciales, ojos, orejas y manos.
- Usa claves temporales para posición y rotación; aparecen cuaterniones.
- Algunos canales utilizan parámetros `rigblock` como apertura de boca, expresión y estados de ojos.
- La raíz usa transformaciones relativas y escala vinculada al tamaño de criatura.

### `animations~/BP1_cycle_walk.animation.anim_t`
- Declara `length 209` y doce eventos `footstep`.
- Combina canales corporales y de expresión dentro de la misma secuencia.
- La raíz y la cabeza tienen claves repetidas durante el ciclo; los canales faciales tienen claves propias.

**Precaución:** se registran literalmente los valores `length`; no se interpretan como segundos o FPS porque la unidad temporal del formato no está confirmada.

### `animations~/Cell_eat_prob_retract_npc.animation.anim_t`
- Declara `length 35`.
- Contiene eventos de sonido y un evento de efecto al retraer una probóscide.
- El evento de efecto pide actualizar posición, rotación y escala de partículas.
- Incluye canales de raíz, boca, movimiento, arma y ojo; ciertos cambios se sincronizan con marcas temporales.

### `animations~/Cell_mov_cil_180_v2.animation.anim_t`
- Declara `length 17`.
- Contiene un evento de sonido y un evento de efecto identificado como `cell_core_WavesDistort_sm`.
- Incluye canales para raíz, cabeza, morphs de boca, ojos, ojo celular y movimiento celular.

### `animations~/gait1.gait.gait_t` y `gait2.gait.gait_t`
- Ambos declaran `version 11`.
- `gait1` contiene claves de longitud de paso asociadas a velocidades entre 0 y 10.
- `gait2` contiene claves entre 0 y 12; la relación longitud/velocidad no es lineal.
- Los bloques incluyen nombres de parámetros como `stepHeight`, `stepGallop`, `stepPhaseBiasH/V`, `stepSkew`, `footTilt`, `toeCurl`, `swayAmplitude`, offsets verticales/sagitales/laterales, y ángulos máximos yaw/pitch/roll.
- `gait1` tiene 1.123 líneas y `gait2` 3.169 líneas, con datos extensos de trayectoria.

**Conclusión provisional:** la marcha se configura en recursos separados de los clips y parece adaptarse a la velocidad y al tipo de patrón. El significado exacto de cada campo y sus unidades requiere más contraste.

## 3. Partes anatómicas y metadatos

### `creature_rigblock~/SA_grob_foot.prop.prop_t`
El archivo declara herencia de `CreatureFootTemplate`, tipo de pie `Bird`, valores de capacidades (velocidad, baile, pie, sprint), complejidad 6, recursos izquierdo/derecho con variante simétrica, malla LOD0, escala mínima 0,5 y máxima 2, dos huesos runtime y referencias a mapas diffuse, spec/bump y tint mask.

### `creature_rigblock~/SA_grob_grasper.prop.prop_t`
Declara herencia de `CreatureGrasperTemplate`, capacidades de agarre/salud/postura/social/ataque, complejidad 16, offset de efecto en criatura, rotación inicial en editor, recursos izquierdo/derecho, malla LOD0, escala 0,5–2, siete huesos runtime y offset para el manipulador de rotación.

### `creature_rigblock~/SA_grob_helmet.prop.prop_t`
Es un accesorio de cabeza asociado a una plantilla de sombrero/accesorio tribal; referencia malla/hull y transformaciones propias.

**Conclusión provisional:** las piezas tienen metadatos que conectan función, complejidad, simetría, malla, escala, rig y pintura. Para Ecos del Cosmos conviene separar definición de rasgo biológico, geometría, rig, material y representación en editor. No debemos convertir la evolución en una tienda de órganos: el desarrollo, herencia, variación y selección deben gobernar los rasgos.

## 4. Plantillas y editor

### `editor_rigblock~/RigblockTemplate.prop.prop_t`
Incluye iconos/layouts para estados de desbloqueo, flags de conectores bola/socket, malla LOD0 y malla low-resolution, orientación a superficies y referencias de audio para morph X/Y/Z, rotación y escala.

### `editor_rigblock~/GlobalRigblockTemplate.prop.prop_t`
Añade malla de colisión, rotación de paleta, valor/coste, zoom de miniatura, cálculo de colisión base y tipo de elemento de paleta.

### `editor_rigblock~/GeomInfo.prop.prop_t`
Es un catálogo extenso de referencias de geometría para fondos, bases de editor, controles de rotación, geometría de prueba, vértebras/huesos y herramientas de pintura.

**Conclusión provisional:** el editor parece depender de una capa de datos que vincula la pieza con conectores, mallas, colisión, miniatura, paleta, controles y feedback. La base de datos de rasgos de Ecos del Cosmos debe vivir separada de la escena visual.

## 5. Células y estructuras

### `animations~/0x0640BB9E.cell.cell_t`
El ejemplar consultado declara HP 2, tipo `liquid`, tamaño 0,25–0,3 y una regla de ingestión con valores de alimento/salud. El esquema contiene campos para percepción, velocidades, bandada, huida, persecución, miedos, alimentación, crecimiento, digestión, vigilia y sueño. En este ejemplar concreto los perfiles `ai_hard` y `ai_easy` aparecen como `none` y muchos valores están en cero: no debe generalizarse a todas las células.

### `animations~/0x0D3FCFC4.structure.structure_t`
Declara referencias de animación para muerte normal/pequeña/grande y eclosión/inicio de eclosión, además de un attachment a un modelo celular.

## 6. Efectos

### `gameEffects_3~/base.effdir.unpacked/0x002A7375.pfx`
Define dos capas de partículas con color cálido claro, rampa de alfa, tamaño, textura, vida corta, mantenimiento y alineación con la fuente. El efecto tiene distancias LOD y variantes condicionadas por modos (célula, criatura, tribu, civilización, planeta, sistema solar y galaxia), además de un sonido asociado.

### `gameEffects_3~/base.effdir.unpacked/0x03F90E16.pfx`
Define color, rampa de alfa, tamaño y rotación variables, dirección/velocidad de emisión, gravedad mundial, drag, vida, preroll, tasa y una textura identificada como `ve_glow`.

**Conclusión provisional:** los efectos son configurables por parámetros, contexto y distancia. Para el objetivo de bajo hardware de Ecos del Cosmos habrá que presupuestar cantidad, duración, LOD y frecuencia de partículas, y activarlas por eventos.

## 7. Interfaz y catálogo

### `animations~/en-us.package.unpacked/locale~/AssetBrowser.locale`
La localización contiene textos para ordenar por fecha, título, creador y tipo; búsqueda, contenido compartido/online, creación de contenido, categorías de criaturas, estadísticas, etiquetas, nombre/autor y navegación anterior/siguiente.

**Límite:** esta muestra es texto de localización, no el layout visual completo. Los archivos `.spui` están almacenados en LFS, pero la conexión de lectura actual devuelve punteros, no el binario decodificado.

## 8. Oportunidades para Ecos del Cosmos

1. **Rasgos desacoplados:** biología/herencia separadas de geometría, rig, materiales y UI.
2. **Conectores anatómicos tipados:** puntos de unión, simetría y restricciones de compatibilidad.
3. **Capacidades emergentes:** relacionar apéndices con locomoción, agarre, percepción, alimentación o defensa, calculando el resultado en sistemas biológicos propios.
4. **Locomoción contextual:** adaptar gait a velocidad, masa, número/disposición de extremidades y terreno, en lugar de un ciclo único.
5. **Animación por eventos:** coordinar sonido, secreciones, contracciones, partículas y reacción del entorno.
6. **Expresión superpuesta:** permitir que mirar, explorar, respirar y mostrar estados internos convivan con la locomoción.
7. **VFX escalables:** límites por efecto, LOD, distancia, duración y perfil del dispositivo.
8. **Biblioteca útil:** ordenar, filtrar, comparar y previsualizar rasgos con compatibilidades y costes biológicos/energéticos claros.

## 9. Límites de esta primera lectura

- No se han interpretado los binarios `.rw4`, `.gmsh`, `.dds` ni `.spui` por dentro.
- No se han renderizado modelos ni texturas desde GitHub.
- No se ha reconstruido un parser de formatos propietarios.
- No se ha ejecutado Godot 4.7.2 ni probado hardware.
- No se conoce todavía la unidad de tiempo de `length` ni el significado preciso de todos los campos gait.
- No se ha auditado la licencia de cada recurso.

## 10. Siguiente lote

1. Analizar familias de `creature_rigblock~/` y sus plantillas parentales.
2. Seguir referencias de cada parte a malla, LOD, mapas de piel, huesos y recursos del editor.
3. Clasificar animaciones por locomoción, alimentación, defensa, socialización, reposo y comunicación.
4. Consultar más perfiles de IA celular/organismos, sin generalizar desde una plantilla de jugador.
5. Estudiar `skinPaint_script~/`, texturas y metadatos.
6. Profundizar en UI y VFX con archivos de configuración legibles.

---
**Estado:** primera muestra documental completada; el estudio integral de los paquetes sigue pendiente.
