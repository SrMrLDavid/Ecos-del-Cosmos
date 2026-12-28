<!-- Snapshot histórico de archivo PR #63. Fuente exacta: docs/auditorias/AUDITORIA_SEGURIDAD_Y_PORTABILIDAD_DE_PRUEBAS_MAIN_2026-12-21.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: fcff0eca9d50dd319da0c8e479e99815b93990e2. Copia preservada sin cambiar su estado de autoridad. -->

# Auditoría de seguridad y portabilidad de las pruebas de main

**Fecha:** 21-dic-2026  
**Base:** `main` SHA `adb730f0e43a707a2f03fbbbdd351fd02f2f6241`.  
**Alcance:** los 11 scripts bajo `juego/pruebas/`.  
**Método:** inspección estática de operaciones de archivo y destinos de capturas; no se ejecutó ninguna prueba.

## 1. Inventario de la suite

| Script | Naturaleza | Acceso a archivos | Resultado de seguridad |
|---|---|---|---|
| `prueba_arquitectura.gd` | Contratos de arquitectura, catálogos y convenciones | Lee scripts con `FileAccess.get_file_as_string` y enumera carpetas con `DirAccess` | Lectura, no modifica guardados |
| `prueba_celula.gd` | Simulación, guardado/carga y protocélula | Llama `Partida.guardar()`, `Partida.cargar()`, elimina `partida.json` y `partida.bak` | **Destructiva sobre user://**; ver §14.103 |
| `prueba_criatura.gd` | Malla procedural/genoma | Sin E/S de archivos | No se detecta escritura |
| `prueba_fisica.gd` | Movimiento y evento de comida | Sin E/S de archivos | No se detecta escritura |
| `prueba_jugable.gd` | Terreno, gravedad, salto | Sin E/S de archivos | No se detecta escritura |
| `prueba_pausa.gd` | Pausa/reanudación de escena | Sin E/S de archivos | No se detecta escritura |
| `prueba_planeta.gd` | Mallas planetarias y semillas | Sin E/S de archivos | No se detecta escritura |
| `prueba_universo.gd` | Determinismo, valores físicos, formación | Sin E/S de archivos | No se detecta escritura |
| `captura_pausa.gd` | Escena de captura de pausa | Escribe PNG | Fuera de guardados, pero ruta fija Linux |
| `vitrina_comer.gd` | Vitrina visual de ingestión | Escribe seis PNG | Fuera de guardados, pero ruta fija Linux |
| `vitrina_criatura.gd` | Vitrina de modelos | Escribe dos PNG | Fuera de guardados, pero ruta fija Linux |

La suite tiene una única prueba que escribe en las rutas normales de guardado de la partida: `prueba_celula.gd`. Las capturas de vitrina/pausa escriben PNG en `/tmp/claude-0/`, no en `user://`.

## 2. Hallazgo: único test que altera guardados del usuario

§14.103 documenta el flujo completo de `prueba_celula.gd`: sustituye el guardado normal con datos fijos y después elimina tanto la partida como la copia. La revisión de los otros diez scripts no encontró otro acceso de escritura a `user://`.

Este hallazgo debe tratarse como prioridad de seguridad antes de invitar al PO a ejecutar pruebas manuales. No basta con advertir «haz una copia»: la suite debe ser no destructiva por diseño.

### Criterio de aceptación para corregirlo
- Ninguna prueba automatizada escribe o borra `Partida.RUTA` ni `Partida.RUTA_COPIA` en el perfil de usuario.
- Los casos de persistencia ejecutan sobre un perfil/directorio temporal controlado.
- Una prueba centinela crea un guardado previo y verifica que queda byte por byte intacto después de la suite.
- Las rutas temporales se limpian solo después de verificar que pertenecen al test.
- El resultado de cualquier operación fallida de E/S falla el test y no dispara una limpieza destructiva.

## 3. Portabilidad de las capturas visuales

Tres scripts de captura guardan imágenes en rutas absolutas Linux:
- `captura_pausa.gd` → `/tmp/claude-0/pausa.png`;
- `vitrina_comer.gd` → `/tmp/claude-0/comer_a.png` … `comer_f.png`;
- `vitrina_criatura.gd` → `/tmp/claude-0/vit_1.png`, `vit_2.png`.

No se observa creación previa del directorio en esos scripts. En Windows, `/tmp/claude-0` no es una ruta estándar; fuera del entorno de CI/container donde la carpeta exista, el guardado de la imagen puede fallar. No cambia archivos de partida, pero hace que la reproducción de capturas no sea portable.

### Criterio de aceptación
- Recibir un argumento configurable para el directorio de salida o usar `user://capturas_prueba/` con nombre de ejecución único.
- Crear el directorio de destino y comprobar el resultado de `save_png()`.
- Imprimir la ruta efectiva y fallar de forma clara si la imagen no se puede guardar.
- No escribir rutas específicas de un usuario, contenedor o sistema operativo.

## 4. Cobertura del contrato de pruebas

La lectura de los scripts muestra qué sí prueban y qué no:
- `prueba_universo`: determinismo, rangos, formación y existencia de un mundo inicial. No prueba anoxia, cinco hábitats alcanzables, galaxias múltiples en la selección de partida, virginidad/reserva ni colisiones de origen.
- `prueba_celula`: reúne tres bloques, completa química, división, pulsos, ADN/partes y algunos parámetros de movimiento/UV. No prueba que los pulsos sean posteriores a la división, ni los requisitos completos del cierre descritos en diseño, y actualmente modifica/borra el guardado real.
- `prueba_fisica`: movimiento y evento de ingestión; no prueba economía energética/metabolismo.
- `prueba_criatura`: geometría SDF cerrada, determinismo y variación de malla; no prueba herencia ni comportamiento autónomo.
- `prueba_arquitectura`: inspecciona estructura, acceso a archivos y catálogos, pero es un análisis estático mediante cadenas prohibidas; no reemplaza revisión de runtime.
- `prueba_planeta`: malla determinista y cobertura de agua; no prueba elegibilidad, historia biológica o universo compartido.
- `prueba_jugable`: terreno/gravedad/salto; no es benchmark del juego completo ni prueba del selector de mundos.
- `prueba_pausa`: comprueba pausa/reanudación de la escena origen; no recorre todo el menú/guardado.
- Las vitrinas y captura de pausa son composiciones visuales, no pruebas de sistemas biológicos o de persistencia.

## 5. Recomendaciones

1. Bloquear la ejecución manual de `prueba_celula.gd` sobre el perfil del usuario hasta aislarla en un directorio temporal.
2. Crear una categoría común de utilidades de test con rutas de sandbox, limpieza segura y comprobación de resultados.
3. Sustituir `/tmp/claude-0` por destino configurable y portable para las capturas.
4. Añadir casos de regresión para pulsos pre/post división, cierre de etapa, energía, linaje y guardado centinela.
5. Distinguir prueba de simulación, contrato de integración, captura de diseño y benchmark. No tratarlos como una misma categoría.
6. Documentar para cada ejecución: SHA, versión Godot, plataforma, renderer, comando, salida, pruebas omitidas, logs y ubicación de artefactos.

**Estado:** revisión estática de los 11 scripts de pruebas de main completada. Un test puede borrar partidas reales; tres scripts de captura dependen de una ruta Linux fija. Ninguna suite se ejecutó durante esta auditoría.

---

**Índice central:** [Documento Colmena](../COLMENA.md) — referencia 14.104. La Colmena conserva el mapa de autoridad, estado y relaciones; este informe mantiene su contenido especializado.
