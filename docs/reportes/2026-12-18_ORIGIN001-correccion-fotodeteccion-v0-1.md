# ORIGIN 001 — corrección de fotodetección frente a fototrofia

**Fecha:** 2026-12-18  
**Subentrega:** corrección pequeña y aislada de coherencia científica en la etapa celular.  
**Base:** rama claude/origin001-e010p-microbio-sensorial, commit 568b9a265df0f1b3872f95f217d1db024fa69956.  
**Estado:** cambio de código y prueba escrita; pendiente de ejecutar Godot 4.7.2 y revisar en escena.

## 1. Problema encontrado

En Genoma.dieta(), la presencia de una parte llamada fotorreceptor hacía que la interfaz mostrara:
- «Mixótrofo (moléculas + luz)» cuando no había boca;
- «Heterótrofo fagótrofo ... aprovecha luz» cuando había boca.

Sin embargo, el código actual no implementa una ruta metabólica que convierta energía lumínica en energía utilizable. El fotorreceptor interviene en la sensibilidad a la luz/daño UV; detectar luz no equivale a obtener energía de ella.

El PO ya había confirmado que «percibir luz ≠ obtener energía de la luz».

## 2. Cambio aplicado en esta rama

Archivo modificado: juego/scripts/etapas/celula/genoma.gd

Genoma.dieta() ahora describe por separado:
- absorción de moléculas del medio;
- ingestión de partículas cuando existe boca;
- percepción de luz cuando existe fotorreceptor.

El texto deja de llamar mixótrofo al organismo por tener un receptor de luz y deja de afirmar que aprovecha luz como fuente energética.

No se implementó fototrofia. Hacerlo requerirá un sistema metabólico real: captación de energía, conversión, costes, disponibilidad de luz y efectos ambientales.

## 3. Prueba añadida

Archivo nuevo: juego/pruebas/prueba_genoma_dieta.gd

La prueba comprueba cinco casos:
1. organismo base sin boca ni fotorreceptor;
2. fotorreceptor sin boca;
3. boca sin fotorreceptor;
4. boca y fotorreceptor;
5. ausencia de etiquetas «Mixótrofo» o «aprovecha luz» en los casos donde solo existe percepción.

Comando previsto en PowerShell:
~~~powershell
godot --headless --path juego --script res://pruebas/prueba_genoma_dieta.gd
~~~

**No se ejecutó la prueba en esta sesión** porque el entorno de trabajo no dispone de Godot 4.7.2. El cambio es una corrección de texto y no se declara compilado ni validado en ejecución.

## 4. Fuera de alcance deliberado

- No se añadió fototrofia ni metabolismo energético.
- No se cambió el movimiento de la protocélula.
- No se cambió el sistema de ADN/adaptaciones.
- No se alteraron los hábitats, el generador planetario ni la cinemática.
- No se cambió el comportamiento del microbio sensorial.
- No se modificó main ni se integró ningún PR.

Estas cuestiones requieren bloques funcionales separados para no mezclar una corrección semántica con un rediseño de mecánicas.

## 5. Revisión pendiente

- Importar el proyecto en Godot 4.7.2.
- Ejecutar prueba_genoma_dieta.gd.
- Ejecutar la suite celular y arquitectónica.
- Verificar la etiqueta en la HUD y en el panel de evolución.
- Revisar que el término «fotorreceptor» sigue siendo el nombre correcto de la parte actual, dado que también se usa para reducir daño UV. A futuro convendrá separar sensor lumínico y pigmento fotoprotector.

**Estado final de esta subentrega:** corrección preparada en una rama aparte, pendiente de revisión de Claude y aceptación del PO.
