<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_ESTATICA_MODULOS_CELULA_2026-12-20.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: 9de99580c8bfa67e3b01aa23f59a0d16d3708709. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría estática inicial de módulos principales — Ecos del Cosmos

**Corte:** 2026-12-20  
**Base inspeccionada:** `main` del repositorio Ecos-del-Cosmos.  
**Tipo de revisión:** lectura estática de archivos; no se ejecutó Godot ni se modificó código.  
**Alcance:** núcleo, generación del universo, simulación celular, datos JSON y pruebas principales.  
**Importante:** esta revisión de `main` no sustituye la inspección de la cadena ORIGIN 010A en PR #55–#62; esos cambios están en ramas/PR y no integrados en `main`.

## 1. Archivos revisados y SHA

| Archivo | SHA consultado | Líneas |
|---|---|---:|
| `juego/scripts/nucleo/datos.gd` | `b0dc68b4297a7d71b48c93553d73365b7c1129ce` | 81 |
| `juego/scripts/nucleo/partida.gd` | `0002e6089fe001647fcd9bfc0ecaa3c2ab6a4c04` | 100 |
| `juego/scripts/nucleo/escala.gd` | `754c47e78c46045365212c2b2f66f9a819d297f6` | 48 |
| `juego/scripts/nucleo/etapas.gd` | `3f3a1b385b482cfb24733c30d90df518e4a9eb54` | 37 |
| `juego/scripts/ciencia/universo.gd` | `11c6125c72ff4faf384cdec3e01b93def1607c80` | 279 |
| `juego/scripts/ciencia/ciencia.gd` | `10bf18376272f8d85ba378407d2c2cf201db1324` | 83 |
| `juego/scripts/etapas/celula/genoma.gd` | `99c9b1e488fbfbc521a49c2b230592e92bc791cf` | 84 |
| `juego/scripts/etapas/celula/sim_celula.gd` | `93484440fe26680aaf595693b76ca9b8fb34a7d6` | 169 |
| `juego/scripts/etapas/celula/mundo_micro.gd` | `5b8de4513667cc3df5a86d6edfd897a6779378d3` | 105 |
| `juego/scripts/etapas/celula/escena_celula.gd` | `5f57a90a89b32d0f1212f1cdccfbd5b077e0e013` | 396 |
| `juego/scripts/etapas/celula/criatura.gd` | `53582d6d0925c268cdc4a1f99f3fbaea04670a52` | 321 |
| `juego/pruebas/prueba_celula.gd` | `7109bd3765cb46249a0aa9c7cb08095503958aa6` | 98 |
| `juego/pruebas/prueba_jugable.gd` | `16fe0a52dc0c40d0f3ef1e137f6a005056fc59c4` | 49 |
| `juego/scripts/nucleo/cargador.gd` | `31ab0c8a09b594ec5dbef12517515faa3d5c5330` | 48 |
| `juego/datos/habitats.json` | `a9c32fedc207be08015fc43e63fece99d3ce2f3e` | JSON |
| `juego/datos/partes.json` | `beaa9b7c999462dda8f962977053c1d224f6f81e` | JSON |
| `juego/datos/escalas.json` | `6cbec4e8b79bf8ee5eb4b3142eeb648548db60ae` | JSON |
| `juego/datos/locomocion.json` | `db49fab81a5ee9128b7e193308d99cbf696abbbd` | JSON |

## 2. Arquitectura observada

- `Datos` centraliza cuatro catálogos JSON: habitats, partes, escalas y locomoción. Valida presencia y tipos básicos de campos.
- `Partida` conserva semilla, etapa, completadas, pulsos, mejoras, ADN, posición macro y tiempo jugado; formato v2 con `partida.json` y respaldo `partida.bak`.
- `Universo` genera galaxia/sistema/planeta de forma determinista por índices y semilla.
- `SimCelula` y `MundoMicro` están separados de la vista; `escena_celula` integra UI, cámara, partículas, moléculas, audio y controles; `Criatura` genera cuerpo blando por CPU.
- `Etapas.LISTA` declara seis etapas, pero solo Protocélula tiene escena y estado jugable; las otras cinco están planeadas.
- El código activo de `main` corresponde a la reconstrucción EON/ORIGIN base anterior a la cadena de PR 010A; no asumir que las mejoras de #55–#62 están integradas aquí.

## 3. Hallazgos estáticos confirmados

### S-001 — Selector de mundo no satisface el diseño de cinco hábitats

`Universo.buscar_mundo_inicial()` requiere estrella de secuencia principal con masa 0.6–1.3 M☉, planeta en zona habitable, familia rocoso/oceánico, gravedad 0.4–2.0 g, atmósfera `nitrogeno_oxigeno` y temperatura 230–320 K. Por tanto, los planetas helados no pueden iniciar la partida y los escenarios de gotas no se seleccionan por esa ruta. `entorno_origen()` sí sabe describir cinco tipos, pero el selector restringe el acceso.

La prueba `prueba_celula.gd` confirma explícitamente solo que las partidas iniciales son rocosas/oceánicas con N₂/O₂ y que aparecen al menos dos tipos de entorno; no comprueba que los cinco sean alcanzables.

**Relación:** PR #43, C-009 de Colmena, entradas 009/010 de ORIGIN.  
**Estado:** hallazgo estático + prueba de cobertura insuficiente; no es una ejecución nueva.

### S-002 — Atmósfera de inicio no es primordial

`atmosfera_de()` asigna `nitrogeno_oxigeno` a algunos planetas templados y el selector lo exige. El diseño de origen de vida reconoce que la atmósfera rica en oxígeno aparece después de actividad biológica. El filtro actual es incompatible con el origen prebiótico descrito.

**Relación:** PR #21, #43, R-02, C-009.  
**Estado:** defecto de diseño documentado; implementación de selector pendiente.

### S-003 — Universo por partida todavía no equivale a universo canónico compartido

`Partida.mundo()` construye `Universo.new(UNIVERSO)` y busca planeta en galaxia 0 desplazando la búsqueda con `semilla % 100000`. La semilla determina qué sistema/planeta sale en esa búsqueda. No se observa en estos archivos un catálogo persistente de ubicaciones canónicas estables, IDs globales de planetas, reservas de planeta virgen ni selección de ubicación dentro de un universo ya materializado.

**Relación:** PR #42, aclaración del PO de universo único compartido.  
**Estado:** diferencia entre especificación posterior y código actual de main; requiere diseño de IDs, semilla maestra, localización y persistencia.

### S-004 — Evolución estelar sorteada independientemente de masa/edad

En `Universo.estrella()` la etapa evolutiva se asigna con un sorteo independiente de la masa inicial; después se sustituyen algunos valores para enana blanca, estrella de neutrones o agujero negro. No se observa una edad estelar coherente ni una trayectoria desde masa inicial hasta remanente. Esto puede producir combinaciones físicamente incoherentes.

**Relación:** PR #43 detecta que etapa y masa/edad se sortean independientemente; contenido científico CC-04–CC-10.  
**Estado:** hallazgo estático; necesita modelo científico y pruebas antes de cambiar.

### S-005 — Fotodetección se confunde con fototrofia en main

`Genoma.dieta()` en main muestra «Mixótrofo (moléculas + luz)» al añadir `fotorreceptor`, y «aprovecha luz» si hay boca. No existe en `SimCelula` una ruta de captación/conversión de energía lumínica. El PR #45 propone corregir el texto para separar percepción de luz y energía, pero está abierto y la prueba declarada no fue ejecutada.

**Relación:** decisión PO 16-dic «percibir luz ≠ obtener energía», PR #45, PR #44.  
**Estado:** defecto presente en main; corrección propuesta no integrada en main. No se modificó el código.

### S-006 — No hay reserva metabólica general en la simulación

`SimCelula` contiene membrana, carga de tres tipos de molécula, ADN, mejoras, pulsos y movimiento. No tiene una variable general de energía que se consuma en mantenimiento, locomoción, reparación, síntesis o división. La recolección de cada molécula incrementa `adn`; el movimiento no descuenta energía.

**Relación:** `DISENO_PROTOCELULA.md` §§3–4 y PR #44.  
**Estado:** brecha entre especificación y prototipo.

### S-007 — Hijas no son organismos autónomos ni heredan variación

`SimCelula.dividir()` asigna dos posiciones a `hijas` y cambia la fase; no crea instancias de simulación hijas con estado metabólico, comportamiento, reproducción ni genoma propio. No hay variación heredable en el resultado de división. La vista `escena_celula` crea nodos para representar las posiciones, pero la representación visual no prueba autonomía.

**Relación:** `DISENO_PROTOCELULA.md` §6, PR #44, I-023, I-019.  
**Estado:** brecha funcional confirmada por lectura estática.

### S-008 — Lisis reinicia al mismo individuo

`SimCelula._romper()` reduce la carga a la mitad, restaura membrana y vuelve a la posición inicial del hábitat. No implementa muerte definitiva del individuo, continuación como descendiente viable, pérdida de linaje o extinción. Es una concesión de reinicio de prototipo, no el ciclo de muerte/linaje diseñado.

**Relación:** `DECISIONES_DEL_PO.md` 16-dic, propuesta muerte/linaje, PR #44.  
**Estado:** brecha funcional; la regla exacta de recuperación aún requiere aprobación del PO.

### S-009 — Hábitats tienen perfiles, pero no todas las mecánicas propias diseñadas

Los cinco perfiles JSON existen. En el código:
- fumarola/poza termal/océano bajo hielo comparten gradiente de fuente, peligro y riqueza;
- el océano bajo hielo usa principalmente `frio` para reducir velocidad lejos de la fuente;
- poza de marea usa nivel Y para luz/riqueza y una oscilación de corriente; no hay ciclo explícito de nivel de agua/salinidad húmedo-seco;
- gotas generan rayos aleatorios que contribuyen a peligro; no se observa un ciclo metabólico de energía por ráfagas/lluvia de moléculas;
- no se observa una mecánica general de energía alimentada por estos fenómenos.

`peligro()` devuelve un valor escalar, no un vector separado de estrés térmico, osmótico, UV, congelación y desecación.

**Relación:** `DISENO_PROTOCELULA.md` §§3, 7c y 10; PR #44.  
**Estado:** perfiles presentes, mecánicas parciales; brecha frente a especificación.

### S-010 — Partes del prototipo y especificación no coinciden

`partes.json` contiene seis partes: flagelo, cilios, espinas, boca, fotorreceptor y mecanorreceptor. El diseño enumera diez estructuras/funciones y propone retirar espinas de la etapa sin depredadores. `locomocion.json` incluye deriva, ameboide, cilios y flagelo, pero `SimCelula` solo aplica cambios de empuje para cilios/flagelo; no implementa pseudópodos ni pili.

**Relación:** `DISENO_PROTOCELULA.md` §7, PR #44.  
**Estado:** brecha de diseño/implementación; requiere revisar la definición del PO del editor y las fases.

### S-011 — Prueba de célula cubre base, no todos los requisitos de etapa

`prueba_celula.gd` comprueba determinismo, guardado v2/migración, escalas, parche periódico, estabilidad numérica de cinco simulaciones de hábitat, flujo, gradiente de peligro/riqueza, química, división, pulsos y gasto de ADN. No prueba:
- selección de los cinco hábitats por partida;
- energía metabólica;
- variación heredable o autonomía de hijas;
- muerte/continuación de linaje;
- cinco mecánicas ecológicas completas;
- controles táctiles reales, escucha del audio o rendimiento en Moto g54.

La prueba ejecuta simulaciones en código; no sustituye una sesión jugable en el dispositivo.

### S-012 — Validación de esquema JSON es parcial

`Datos.validar_todo()` comprueba campos obligatorios y tipos básicos; para `v3` solo comprueba que el valor sea un array de tamaño 3, no que cada componente sea numérico. No valida rangos físicos, claves desconocidas, relaciones entre campos ni referencias cruzadas. Es un esquema mínimo, no una validación semántica completa.

### S-013 — Guardado v2 no equivale a persistencia de linaje ni multi-slot

`Partida` guarda una partida única con respaldo .bak y migración v1→v2. No se observa un sistema de ranuras, exportar/importar, IDs de linaje/especie, descendientes o estado persistente de población en estos archivos. ORIGIN_001 tiene una entrada específica de persistencia; la brecha debe cruzarse con PR #5 y los documentos de ruta antes de asignar un defecto nuevo.

### S-014 — Prueba física y auditiva siguen siendo puertas separadas

Las pruebas principales son scripts headless y capturas virtuales. No se encontró en los archivos leídos evidencia de medición física reciente en el Moto g54 ni escucha del PO de los siete OGG históricos. Las CI posteriores de 010A son evidencia adicional de sus ramas, pero no cambian el estado de main ni reemplazan esas validaciones.

## 4. Fortalezas observadas

- Separación de simulación y vista en la etapa celular.
- Parche periódico de 160 µm y mapa macro para evitar una caja con paredes.
- Determinismo por semilla en generadores y pruebas.
- Catálogos JSON para parámetros ajustables.
- Cuerpo blando procedural por CPU y modo seguro/degradación.
- Pruebas explícitas de guardado/migración, escalas, flujo, química y estabilidad.
- La documentación declara muchas simplificaciones y límites en lugar de presentarlos como ciencia establecida.

## 5. Acciones recomendadas de documentación (no implementación)

1. Mantener la matriz diseño → código → prueba → dispositivo.
2. No marcar 010 como completo solo porque la escena se pueda jugar; el contrato de ORIGIN 001 exige sistemas, pruebas y validación por entrada.
3. Reconciliar primero las decisiones del PO sobre universo canónico, planetas vírgenes y editor.
4. Corregir la etiqueta fotorreceptor/fototrofia en la rama autorizada correspondiente y ejecutar la prueba antes de darla por cerrada.
5. Separar los requisitos de energía, estrés, descendencia, herencia, linaje y hábitats en tareas verificables.
6. No modificar código ni integrar PR como parte de esta auditoría documental.

## 6. Estado

Este informe es una auditoría estática inicial de los módulos enumerados. No afirma que Godot haya sido ejecutado en esta sesión ni que las conclusiones se hayan reproducido con una compilación. Las observaciones deben cotejarse con las ramas activas 010A/010B y con futuras decisiones del PO.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.22. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
