# Lote 005 — conectores anatómicos y compatibilidad de rasgos

**Estado:** contratos y datos preparados; fuera del runtime.  
**Fecha:** 28-dic-2026.

## Fuentes actuales verificadas

- juego/datos/partes.json: seis rasgos catalogados: flagelo, cilios, espinas, boca, fotorreceptor y mecanorreceptor.
- Genoma: tiene, con_parte, preparar, sdf, malla, arrays y dieta. La geometría SDF contempla explícitamente flagelo, espinas, fotorreceptor, mecanorreceptor y cilios.
- Criatura: representa flagelo/cilios, espinas, boca, fotorreceptor y mecanorreceptor en nodos/procedimientos separados; mantiene cuerpo gelatinoso y deformación procedural.
- EcosRasgoAnatomico: valida familia, función, etapa mínima, unión, capacidades y parámetros, pero no define cómo se conectan dos rasgos ni resuelve requisitos de un organismo concreto.

## Hallazgo que merece revisión, no corrección automática

La boca aparece en el catálogo y en la representación de Criatura, pero no tiene rama explícita en Genoma.preparar. Esto puede ser una decisión intencional porque la boca se expresa mediante una abertura/deformación en Criatura; no debe añadirse una geometría duplicada sin rastrear el consumidor de Genoma.malla y las escenas que usan Criatura.

## Artefactos nuevos

1. contratos/conector_anatomico.gd: interfaz abstracta con tipos de unión, etiquetas compatibles, carga y multiplicidad. La compatibilidad requiere una pareja de tipos permitida y una etiqueta de interfaz común.
2. contratos/resolvedor_compatibilidad_anatomica.gd: evalúa etapa mínima, capacidades requeridas y conector disponible. Devuelve motivos legibles y no muta el genoma.
3. datos/conectores_anatomicos.json: ejemplos de membrana, filamentos, sensores, ingesta, tejidos, articulaciones y adhesión/colonia.
4. datos/matriz_partes_actuales.json: correspondencia entre las seis partes actuales y su estado real según archivos inspeccionados.

## Principios de diseño

- Las células no necesitan huesos, extremidades ni articulaciones para tener anatomía modular.
- Un conector es una relación funcional, no necesariamente un objeto visible.
- Simetría, orientación y número de conexiones serán restricciones opcionales por rasgo; no se impondrá simetría bilateral a organismos que no la necesitan.
- Los requisitos deben ser biológicos y verificables (etapa, capacidad, energía, ambiente, tejido), no solamente un bloqueo arbitrario de interfaz.
- Los rasgos nuevos no se incorporan al catálogo runtime hasta probar su geometría, coste y efectos sobre partidas guardadas.

## Validación pendiente

- Parsear scripts con Godot 4.7.2.
- Probar compatibilidad positiva/negativa, conectores inválidos, etapa insuficiente, requisitos ausentes y rasgos sin conector.
- Revisar si los conectores deben tener orientación/posición local o si esa responsabilidad debe residir en la instancia anatómica.
- Seguir el rastro de boca y Genoma.malla antes de proponer cambios en la ruta actual.
