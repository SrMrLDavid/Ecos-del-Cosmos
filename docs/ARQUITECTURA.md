# Arquitectura (reconstrucción, entrada 012)

```
juego/scripts/
  nucleo/    Ajustes, Cargador (autoload), Consejos, Partida (estado), Partidas (persistencia/guardado v2), Escala, Etapas
  ciencia/   Universo, Ciencia  (determinista, sin dibujo)
  planeta/   PlanetaProc, FormasPlaneta
  etapas/
    celula/      MundoMicro, SimCelula (simulación), DecoradoMicro, escena_celula (vista+HUD), Criatura, Genoma
    superficie/  prototipo de la etapa 6 (fuera del flujo)
  vista/     aviso, carga, menú, cinemática, laboratorio de planetas
  ui/        TemaHud, Pausa
```
Reglas: la simulación (`Sim*`, `Mundo*`) nunca dibuja ni toca nodos; se prueba en headless. Una etapa nueva = una fila en `Etapas.LISTA` + una carpeta en `etapas/`. El núcleo no cambia.

## Escala (nucleo/escala.gd)
- 1 unidad = 1 µm en la etapa celular. Una célula de 2 µm a 30 µm/s tardaría 9,3 h en cruzar 1 m: por eso nunca se nada de un extremo a otro del hábitat.
- Cada etapa tiene `u_m` (metros por unidad); crece con el cuerpo.
- Velocidades de juego vs. reales (Escala.LOCOMOCION) declaradas, con sus concesiones.

## Mundo celular (etapas/celula/mundo_micro.gd)
- **Parche periódico de 160 µm**: sin paredes; se ve la imagen más cercana de cada molécula.
- **Mapa macro en mm**: la posición en el hábitat cambia por corrientes (entrada hacia la pluma, pluma ascendente, remolinos, marea) más tu nado. Compresión ×10 declarada en el reloj del mapa.
- Solo hay límites reales: suelo y superficie/hielo.
- **Gradientes**: calor, peligro y riqueza química dependen de la posición macro. Más cerca de la fuente: más nutrientes y más peligro.
- **Decorado**: se coloca según la posición macro (chimenea, sedimento, piedras, superficie, gotas, rayos); sus distancias están comprimidas y no a escala.
- 5 hábitats con perfil propio (fumarola, poza termal, océano bajo hielo, poza de marea, gotas atmosféricas).

## Convenciones (las hace cumplir `pruebas/prueba_arquitectura.gd`)
1. **La simulación no dibuja ni lee entrada.** `ciencia/*`, `sim_*.gd`, `mundo_micro`, `genoma`, `escala`, `etapas`, `sdf_malla` y `version` no usan nodos, `Input`, `get_tree()`, `preload` ni archivos.
2. **Persistencia y archivos:** `Partidas` gestiona las ranuras/archivos de guardado (temporales, respaldo, hash y migración); `Partida` coordina el estado de la sesión; `Ajustes` guarda preferencias; `Datos` lee y valida catálogos. No afirmar que `Partida` sea el único módulo de guardado.
3. **Los números de diseño viven en `juego/datos/*.json`** (hábitats, partes, escalas, locomoción, microbios, sonidos y perfiles) y se leen con `Datos.catalogo()/obtener()/seccion()`. No se copian al código. Un id inexistente devuelve `{}` y deja el motivo en `Datos.errores`.
4. **Catálogos con esquema:** ocho catálogos están registrados en `Datos.ESQUEMAS`; `microbios.json` y `sonidos.json` son JSON auxiliares consumidos por el runtime pero no tienen esquema en esa lista en el corte auditado. Se deben registrar o documentar explícitamente como excepciones y validarlos antes de considerarlos cubiertos por `Datos.validar_todo()`.
5. `null` en un JSON significa «sin límite físico»; `MundoMicro.perfil()` lo convierte a ±INF.

## Guardado v2
`version, semilla, etapa, completadas, pulsos, mejoras, adn, macro, segundos`. Escritura tmp → .bak → .json. Carga con copia de respaldo y migración v1→v2. Autoguardado cada 20 s en la etapa celular.

## Cómo se integran los repositorios
Ver PLAN_MAESTRO.md y ESTUDIO_REPOSITORIOS.md. En esta entrada se adoptó la jerarquía de escalas de GODS (galaxia → sistema → planeta → superficie) como diseño de `Escala`/`Etapas`; no se copió código. El código de Hoimar/Planet-Generator (LOD por cuadtree) y de GODS (generación de galaxia) se adapta en H5/H6, donde se necesita.


## Modelo de eventos y colisiones — 27-dic-2026

`CatalogoEventosCosmicos` selecciona un suceso reproducible por semilla. `ModeloColisionCosmica` es un modelo puro (`RefCounted`, funciones estáticas, sin nodos ni dibujo) que reparte masa y devuelve un contrato de resultado para la cinemática: remanente, restos ligados, material sólido que escapa y gas que escapa. La vista consume el resultado y decide cómo mostrarlo. En la siguiente estabilización se evaluará mover el modelo desde `scripts/vista/` a `scripts/ciencia/` para reflejar su naturaleza de simulación; no duplicar la clase durante esa migración.
