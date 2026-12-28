# Lote 006 — patrones opcionales de simetría anatómica

**Estado:** contrato y catálogo preparados; fuera del runtime.  
**Fecha:** 28-dic-2026.

## Propósito

Describir simetría sin imponer una forma corporal universal. La asimetría, polaridad, irregularidad, simetría radial, bilateral, rotacional, helicoidal y organización colonial pueden coexistir como posibilidades del diseño biológico.

## Artefactos

- patron_simetria_anatomica.gd: valida modo, orden, eje y variación permitida. No genera copias ni mallas.
- patrones_simetria.json: seis ejemplos, desde asimetría orgánica hasta colonia irregular.
- pruebas_patrones_simetria.json: seis casos declarativos positivos y negativos.

## Reglas

- El modo "ninguna" es válido y no requiere copias geométricas.
- Bilateral exige orden 2; radial/rotacional/helicoidal exigen orden mínimo 2.
- El eje debe ser un vector finito no nulo.
- Colonial no implica simetría; describe organización de unidades.
- La simetría no se deduce solo de la etapa evolutiva y no se asigna automáticamente.
- La presencia de un patrón no obliga a que toda la anatomía se replique: cada rasgo puede declarar si participa, si admite variación o si rompe el patrón.

## Límites

No cambia Genoma, Criatura, SDF, rigs ni la geometría actual. No se ha inferido la simetría de los microorganismos actuales a partir de su apariencia. El catálogo es una propuesta de capacidades futuras.

## Validación pendiente

Parseo GDScript con Godot 4.7.2; probar modo ninguno, bilateral válido/inválido, radial/rotacional, eje nulo y patrones coloniales. Evaluar el coste de replicar geometría antes de diseñar su implementación en hardware bajo.
