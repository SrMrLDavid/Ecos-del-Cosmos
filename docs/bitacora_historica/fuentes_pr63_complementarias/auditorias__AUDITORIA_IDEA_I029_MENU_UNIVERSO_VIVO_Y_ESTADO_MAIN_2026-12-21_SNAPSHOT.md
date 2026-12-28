<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_IDEA_I029_MENU_UNIVERSO_VIVO_Y_ESTADO_MAIN_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: d38851eb393e3ab9fa3db1caa7c1a25eada1dad3. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría I-029 — menú como ventana viva al universo y estado real de main

**Fecha:** 2026-12-21  
**Fuente:** `docs/ideas/I-029_VENTANA_VIVA_UNIVERSO_MENU_CARGA.md` en rama documental.  
**Contraste:** `menu.gd`, `carga.gd`, `carga_lamina.gd`, `cinematica_inicio.gd`, PR #39 y PR #62.  
**Método:** inspección estática; no se ejecutó el menú ni se hizo benchmark.

## 1. Estado y alcance de I-029

I-029 es una idea del PO del 20-dic, registrada como propuesta pendiente de investigación/diseño/decisión. No está aprobada para implementación.

La idea propone que el menú sea una ventana viva al universo, no una cámara fija que solo presenta una galaxia: un director de escenas/cámara recorre escalas desde filamentos/cúmulos/galaxias hasta sistemas, planetas, ecosistemas y microorganismos. Puede descubrir fenómenos astronómicos, colisiones, destrucción, paisajes y vida; mezcla sucesos raros con pausas contemplativas y evita secuencias repetidas.

La propuesta separa explícitamente:
- eventos decorativos/viñetas no persistentes;
- sucesos que realmente pertenecen al canon procedural del universo.

Esta diferencia queda por decidir. El menú no debe fingir que una catástrofe decorativa cambió el universo guardado.

La inspiración en la experiencia de contemplar el universo en Spore es conceptual; I-029 prohíbe copiar composición, cámara, interfaz, escenas, identidad visual, audio o recursos. La dirección debe tener gramática de cámara, ritmo, sistemas y recursos originales.

## 2. Estado real del menú en main

El menú actual no es un menú de galaxia panorámica:
- escena 3D con célula procedural y flagelo como figura decorativa;
- partículas CPU, moléculas como nodos individuales, destellos;
- cámara con pequeño paralaje de ratón y movimiento suave;
- navegación a Continuar/Nueva/Laboratorio/Opciones/Salir;
- creación de elementos por etapas y salvaguarda de efectos tras cierre.

No viaja por el universo, no elige destinos, no muestra varias escalas ni eventos temporales. El menú actual sí proporciona una escena 3D viva y un sistema por etapas que puede servir como base técnica, pero no implementa I-029.

## 3. Pantalla de carga real

`carga.gd`/`carga_lamina.gd` presentan cuatro láminas procedurales: célula, planeta, galaxia y microorganismos. Las láminas cambian mediante fundidos y se acompañan de progreso de carga, consejos y animaciones simples.

I-029 propone evolucionarlas a microescenas ligeras vinculadas al destino, etapa, hábitat o evento de transición. No requiere sustituirlas de golpe; el criterio es que la escena acompañe la carga real, no bloquee ni finja trabajo completado.

La carga tiene dependencias de calidad/memoria y debe contar con fallback estático/simple. El uso de geometría y partículas debe medirse en Compatibility y hardware objetivo.

## 4. Cinemática actual

`cinematica_inicio.gd` contiene una secuencia fija de aproximadamente 40,5 s con cinco escalas: universo, galaxia, sistema joven, colisión y origen celular. Usa una semilla fija para el universo visual y frases incrustadas.

I-029 no convierte automáticamente esta secuencia en el director procedural del menú. El guion de apertura debe replantearse por separado y presentar alternativas sustancialmente distintas al PO antes de fijar canon. PR #62 registra un error en `TorusMesh.radial_segments` y una aserción orbital fallida; la cinemática no es una base final lista para producción.

## 5. Relación con PR #39 / dirección artesanal 010A.1

PR #39 explora identidad artesanal: paneles de papel/cartón, borde irregular, botones con espesor, paleta arcilla/terracota y célula decorativa mate. La cámara/escena de esa rama todavía no realiza el viaje multiescala de I-029 y PR #39 sigue abierta/no integrada.

La combinación potencial es:
- interfaz táctil artesanal como identidad propia;
- escena 3D procedural viva como observatorio cósmico;
- cámara/director que cambia de escala con pausas, eventos y destinos seleccionados;
- no volver a una galaxia estática ni copiar la composición de Spore.

## 6. Requisitos para convertir I-029 en diseño aceptable

1. Definir si cada escena es canon persistente o viñeta decorativa; marcarlo en datos.
2. Vincular destinos persistentes a `universe_id`, semilla maestra e IDs estables de PR #42, sin inventar un universo por visita.
3. Evitar que el menú reserve/alterne planetas vírgenes ni altere historia del mundo; solo la partida debe reservar un origen real según PR #43.
4. Definir director de escenas por datos: tipos de evento, pesos, condiciones, cooldown/historial y semilla.
5. Diseñar una gramática de cámara propia: escalas, velocidades, pausas, cortes, transiciones, límites de movimiento y opciones de accesibilidad.
6. Mantener escenas tranquilas y descubrimientos pequeños; no saturar de catástrofes.
7. Evitar spoilers del estado/linaje de una partida; el menú puede mostrar el universo sin revelar detalles privados de la partida.
8. Definir fallback simple y presupuesto de CPU/GPU/memoria/arranque; no renderizar todo el universo simultáneamente.
9. Prototipar varias secuencias originales y compararlas con la interfaz artesanal, sin usar assets Spore.
10. Probar repetición, legibilidad, mareo, carga, memoria y Compatibility en PC antiguo/Moto G54.
11. Presentar opciones al PO y esperar aprobación explícita antes de implementar.

## 7. Conclusión

I-029 ya expresa la dirección creativa que busca el PO: un universo vivo y multiescala, más dinámico que un menú de galaxia, pero sin copiar Spore. El menú 3D de célula y las cuatro láminas de carga son bases parciales; no son la implementación de I-029. La cinemática fija tampoco es el director procedural propuesto.

**Estado:** propuesta conservada y auditada; pendiente de investigación, diseño, prototipo y decisión del PO. No modificar código.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.91. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
