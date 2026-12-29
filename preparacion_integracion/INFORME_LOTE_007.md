# Lote 007 — percepción sensorial e intenciones conductuales

**Estado:** contratos y datos preparados; fuera del runtime.  
**Fecha:** 28-dic-2026.  
**Rama:** `preparacion/integracion-capacidades-v1`.

## Evidencia runtime examinada

- `juego/scripts/etapas/celula/sim_celula.gd`: `paso(dt, mov)` recibe una dirección deseada desde fuera; el método aplica empuje, agarre, corrientes y movimiento.
- `SimCelula.peligro()` entrega a `MundoMicro.peligro()` la presencia de `fotorreceptor`; no se ha demostrado visión general ni fototrofia.
- `SimCelula.ancho_deteccion()` amplía la ventana de detección de pulsos si existe `mecanorreceptor`; `direccion_pulso()` expone el vector hacia el origen.
- `SimCelula.direccion_fuente()` puede devolver la dirección hacia una fuente ambiental de calor, pero no se encontró un rasgo termorreceptor en el catálogo actual. La disponibilidad de una fuente no prueba que el organismo pueda percibirla.
- `SimCelula._moleculas()` amplía el alcance de recogida cuando hay `boca`; esto es una modificación de alimentación, no evidencia de quimiorrecepción.
- `SimCelula.paso()` reduce daño con `espinas`; no demuestra que la célula decida activamente defenderse.
- `Genoma` cataloga seis partes y genera geometría SDF para cinco. `Criatura` representa la boca como abertura/anillo y deformación local; por eso la diferencia de rutas no se corrige agregando una segunda geometría a ciegas.

## Decisión arquitectónica

Separar tres responsabilidades sin crear simulaciones paralelas:

1. **Mundo/etapa:** calcula fenómenos y observaciones físicas con sus unidades y límites.
2. **Percepción:** traduce solo lo que los sensores presentes pueden detectar a estímulos normalizados; no inventa observaciones ni permite usar sensores ausentes.
3. **Conducta:** puede proponer intenciones explicables; el controlador de cada etapa las arbitra y entrega órdenes compatibles a la simulación existente.

`SimCelula` continúa siendo autoridad de la física celular. Los contratos nuevos no mueven organismos, no consumen recursos, no alteran el genoma y no deciden resultados biológicos.

## Artefactos creados

- `contratos/estimulo_sensorial.gd`: observación normalizada con modalidad, intensidad, distancia, dirección, confianza, tiempo y fuente.
- `contratos/perfil_sensorial.gd`: descripción de umbral, sensibilidad, alcance opcional, coste y capacidades requeridas.
- `contratos/intencion_conductual.gd`: acción propuesta, prioridad, confianza y vínculo opcional al estímulo que la originó.
- `contratos/selector_intencion_conductual.gd`: arbitraje determinista por prioridad y confianza; preserva el primer elemento válido en empate.
- `datos/mapa_sensorial_conductual.json`: separa capacidades existentes, datos ambientales disponibles y propuestas futuras.
- `datos/perfiles_sensoriales.json`: perfiles semánticos de sensores existentes y propuestos, marcados por estado.
- `datos/ejemplos_intenciones_conductuales.json` y `datos/pruebas_sensoriales_conductuales.json`: ejemplos y casos positivos/negativos declarativos.

## Límites y seguridad de diseño

- Los umbrales y sensibilidades de los perfiles son valores de ejemplo, no mediciones científicas ni parámetros ya calibrados. La distancia de cada estímulo declara su unidad y el tiempo usa el reloj de etapa en segundos; no se mezclan µm, mm y unidades de juego.
- Los sensores propuestos de química, temperatura y resonancia no están implementados.
- El selector no es una IA completa, no aprende y no genera objetivos. Solo arbitra candidatos válidos.
- No se añadió un segundo bus de eventos, gestor de locomoción, motor de IA ni gestor de audio.
- No se copiaron código, sonidos ni activos propietarios de Spore.

## Validación realizada y pendiente

- Los cuatro JSON del lote se parsearon correctamente. Se verificaron cinco perfiles sensoriales con estado explícito, cinco ejemplos de intención y cuatro casos de intención declarativos, incluido un desempate determinista; también se comprobó que los candidatos válidos del selector existen en el catálogo y que el resultado esperado pertenece a esos candidatos.
- Los GDScript no se han parseado ni ejecutado con Godot 4.7.2; la herramienta Godot no está disponible en este entorno.
- Pendiente: pruebas headless de entradas válidas/inválidas, desempate de prioridad/confianza (caso declarativo añadido), direcciones nulas, perfiles con alcance omitido y compatibilidad de datos.
- Pendiente: medir coste de percepción y conducta por organismo y definir frecuencias de actualización/LOD para poblaciones grandes.
- No se modificó `juego/`, escenas, autoloads ni partidas guardadas.
