# Arquitectura evolutiva y reutilización entre etapas

## Propósito

Ecos del Cosmos se diseña como un juego completo desde su arquitectura, aunque la implementación jugable se entregue progresivamente. El orden de desarrollo actual no debe convertirse en una limitación estructural: los contratos compartidos, los datos y los sistemas comunes deben poder servir a distintas escalas de vida y exploración.

Esto **no** implica que todas las etapas estén terminadas ni que deban activarse ahora. Implica que se diseñan para coexistir y conectarse sin rehacer los sistemas fundamentales.

## Reglas

1. **Conservar antes de sustituir.** Cada sistema actual se inventaría, se mide y se prueba antes de decidir si se amplía, se adapta o se retira.
2. **Una autoridad por responsabilidad.** No crear dos genomas, dos buses de eventos, dos gestores de audio, dos catálogos de locomoción o dos bibliotecas de materiales con funciones equivalentes.
3. **Contratos comunes, simulaciones especializadas.** Un contrato puede describir anatomía, locomoción, percepción, reproducción o presentación; la física y reglas de cada etapa pueden ser distintas.
4. **Etapas no bloqueantes.** La preparación de datos y contratos de una etapa futura puede avanzar en paralelo a la fase microbiana actual, sin afirmar que esa etapa ya es jugable.
5. **Progresión biológica coherente.** Las capacidades deben tener requisitos, costes, límites y transiciones; no aparecen por el simple cambio de nombre de una etapa.
6. **Rendimiento escalable.** Cada presentación y simulación debe tener niveles de detalle y presupuesto para hardware modesto; la complejidad debe activarse por proximidad, relevancia y calidad.
7. **Interoperabilidad verificable.** Cada contrato tendrá identificadores estables, versión, unidades explícitas y validadores; las migraciones de guardado se diseñarán antes de cambiar datos persistentes.
8. **Originalidad.** Las referencias inspiran el análisis de capacidades y problemas resueltos, no la copia de código, arte, audio, personajes o estructuras distintivas.

## Capas compartidas previstas

- **Identidad biológica:** genoma, rasgos, herencia, mutación, compatibilidad y procedencia.
- **Anatomía:** partes, conectores, simetría opcional, tejidos, articulaciones y límites físicos.
- **Movimiento:** capacidades locomotoras, control, fuerzas, interacción con el medio y coste energético.
- **Percepción y comunicación:** sensores, señales químicas, vibración, luz, eco/resonancia y respuesta del entorno.
- **Comportamiento:** estados, necesidades, objetivos, aprendizaje acotado y reglas de seguridad.
- **Reproducción y desarrollo:** estrategias reproductivas, compatibilidad, gestación/desarrollo, herencia y transición de etapa.
- **Presentación:** canales semánticos de animación, sonido, VFX, cámara e interfaz.
- **Mundo y ecología:** hábitat, clima, recursos, ciclos, redes tróficas y presiones ambientales.
- **Persistencia:** identidad, estado, historial evolutivo, semillas y migraciones de datos.
- **Presupuesto técnico:** calidad, LOD, límites de partículas, frecuencia de actualización y fallback.

## Mapa de escalas de diseño

| Dominio | Qué debe poder describir la arquitectura | Qué no se debe fingir |
|---|---|---|
| Microorganismos | membrana, metabolismo, organelos, sensores, locomoción, división e interacción molecular | que una criatura compleja ya sea una célula |
| Criaturas multicelulares | tejidos, órganos, esqueleto o soporte, articulaciones, sentidos, conducta, reproducción y desarrollo | que baste con añadir más piezas al modelo celular |
| Ecosistemas | poblaciones, nichos, cadenas/redes tróficas, cooperación, competencia y cambios ambientales | que cada organismo deba simularse al mismo nivel de detalle |
| Sociedades/civilizaciones | cooperación, cultura, herramientas, asentamientos, tecnología, conflictos y organización | que la IA de cada individuo requiera simulación completa permanente |
| Exploración planetaria y espacial | planetas, geología, atmósferas, sistemas estelares, navegación, recursos y fenómenos cósmicos | que la escala espacial use las mismas unidades o física que la célula |

Esta matriz es una **dirección arquitectónica de preparación**, no una promesa de que todas las funciones estén implementadas. La lista final de etapas, sus nombres y sus condiciones de transición se consolidará con el diseño maestro del juego.

## Flujo de trabajo

Para cada capacidad: localizar lo existente → identificar fuente de verdad → estudiar referencias → distinguir técnica general de propiedad intelectual → diseñar contrato compartido → preparar implementación y datos → probar aislado → revisar dependencias/rendimiento → decidir integración por lote.

No se moverán ni eliminarán recursos del runtime sin inventario, copia de seguridad, grafo de dependencias, pruebas de equivalencia y aprobación correspondiente.
