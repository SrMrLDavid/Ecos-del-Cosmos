# Contexto maestro (A)

Cambia poco. Si cambia, es decisión del PO y se anota en `DECISIONES.md`. Fuente: mensajes del PO en esta sesión (11-12 dic 2026), `Ecos_del_Cosmos_concepto_completo.txt` (concepto original de GENESIS) y `ORIGIN_001.md`.

## Visión
Un único juego en 3D real (no 2D/2.5D al final) que recorre la historia de la vida: origen del universo → galaxias → sistemas → planeta → origen de la vida (unicelular) → criatura acuática (pez, artrópodo, molusco) → tierra → civilizaciones → espacio. Ciencia real con **concesiones de jugabilidad declaradas**. Mira al nivel visual de UE5/Unity 6 adaptado a hardware modesto. El sonido es muy importante. Portar a Roblox queda para más adelante.

## Pilares
1. **Continuidad**: de la escala del cosmos a la de la célula sin cortes de «menú».
2. **Ciencia con honestidad**: lo establecido se distingue de lo hipotético (`DISENO_PROTOCELULA.md §13`).
3. **Jugabilidad real**: sistemas interrelacionados; las adaptaciones cambian la función del organismo, no son menús de bonos.
4. **Calidad y rendimiento a la vez**: la optimización se decide desde el principio y no es excusa para simplificar de más.
5. **Sonido** como parte central.

## Límites técnicos
- Godot 4.7.2, renderizador Compatibility (OpenGL). Referencia móvil: **Moto g54 5G (PowerVR BXM-8-256)**. PC viejo del PO: AMD Radeon HD 4300/4500.
- No disponible en Compatibility: SSAO, SSR, SDFGI, VoxelGI, niebla volumétrica, DOF, decals, compute. Evitar en PowerVR: texturas float y `GradientTexture2D`. Detalle en `CALIDAD_VISUAL_Y_RENDIMIENTO.md`.
- Toda técnica visual se prueba y se mide, sobre todo en el Moto g54.

## Generaciones y versiones
GENESIS (1.ª, 023 entradas) → EON (2.ª, 012 entradas, cerrada) → ORIGIN (3.ª, actual). **Entradas** = unidades de trabajo; **versiones** = paquetes grandes que cierran solo con todas sus entradas integradas, probadas y con compilación entregable. Fase de desarrollo: **PROTOTYPE** (no avanzar de fase artificialmente). Detalle: `REGISTRO_DE_VERSIONES.md`.

## Equipo
PO: David (visión, prioridades, aprobaciones, pruebas como jugador/tester). Claude y ChatGPT: arquitectura, programación, diseño, investigación, QA, documentación y recursos. Roles: `COORDINACION.md`.

## Fuera de alcance
El proyecto universitario C.I.S.P.P.H. es independiente de Ecos del Cosmos. Su lógica, código y sistemas **no se mezclan** con el videojuego. Su material en `archivo/cispph_referencias/` y las entradas GENESIS-E020 a E023 se conservan como antecedente histórico, sin borrarse ni renumerarse (decisión del PO, `HISTORIA.md` C-04).
