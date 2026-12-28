# Auditoría de responsabilidades y candidatos de consolidación de módulos

**Fecha:** 27-dic-2026  
**Base:** `main` en `a6f9a1c6d3d1dc106a688749ced9dae90252e67d`.  
**Tipo:** inspección estática de archivos y contratos; no implica migración ni prueba de runtime.

## 1. Objetivo

Esta pasada profundiza la auditoría estructural: no basta con ordenar por extensión. Cada archivo debe tener un lugar según su responsabilidad, procedencia y ciclo de vida. Cuando varios archivos aporten partes de una misma capacidad, se evaluará una consolidación funcional que conserve las diferencias necesarias y mantenga compatibilidad con sus consumidores.

**Estado de esta pasada:** se inspeccionaron módulos representativos de núcleo, vista, planetas, simulación, datos, eventos y audio. No se movió, fusionó ni eliminó código. Los candidatos siguientes requieren todavía un grafo completo de consumidores y pruebas de paridad.

## 2. Hallazgo: `juego/scripts/` no es una carpeta homogénea

El directorio contiene dos familias distintas:

- Subcarpetas de GDScript del juego, por ejemplo `nucleo/`, `vista/`, `planeta/`, `simulacion/`, `ciencia/`, `materiales/`, `ui/` y `etapas/`.
- En la raíz hay una colección C# con `Scripts.csproj`, `Program.cs`, `PackageTool.cs`, `NativeLibs.cs`, `GodotProjectCompiler.cs`, `GodotTemplateInstaller.cs`, herramientas de localización, empaquetado, Steam y generación de archivos; también hay una carpeta CMake y archivos TypeScript.

La segunda familia tiene forma de herramientas de construcción/gestión del proyecto, no de scripts de gameplay. No debe moverse a `juego/scripts/nucleo/` ni mezclarse con los GDScript propios. Antes de reubicarla se debe confirmar qué workflow, proyecto .NET, build o herramienta la ejecuta y si forma parte de una dependencia vendorizada.

Los GDScript propios ya tienen una organización funcional inicial. La tarea real es completar el mapa, encontrar excepciones dispersas y normalizar sin deshacer esta separación útil.

## 3. Contratos que conviene mantener separados

### 3.1 Selector de eventos cósmicos

Archivo: `juego/scripts/vista/catalogo_eventos_cosmicos.gd`  
Clase: `CatalogoEventosCosmicos`.

Es un módulo puro (`RefCounted`) que selecciona un suceso determinista según formación y semilla. En el código inspeccionado ofrece tres IDs: `impacto_protoplanetario`, `encuentro_cercano` y `sin_gran_colision`. Sus pesos están etiquetados como parámetros de prototipo no calibrados, no como frecuencias astronómicas.

**Decisión:** conservarlo como catálogo/selector y ampliarlo por etapas con contratos de evento, precondiciones, consecuencias y etiquetas científicas. No convertirlo en el bus genérico de eventos del juego.

### 3.2 Bus de eventos del juego

Archivo: `juego/scripts/nucleo/eventos.gd`  
Clase: `Eventos`.

Es un bus de notificaciones internas: suscripciones, desuscripciones, emisión y eventos de etapa, guardado, pausa, cambios de escena, calidad y microcinemáticas.

**Decisión:** mantenerlo separado del catálogo cósmico. El catálogo decide qué suceso corresponde; el bus comunica que un hecho del juego ocurrió. Fusionarlos mezclaría selección determinista con mensajería y ciclo de vida de sistemas.

### 3.3 Modelo de reparto de masa

Archivo: `juego/scripts/vista/modelo_colision_cosmica.gd`  
Clase: `ModeloColisionCosmica`.

Calcula un reparto determinista simplificado entre remanente, material ligado, escape y gas, con balance de masa y estimaciones de fragmentos/satélites. El propio código lo define como modelo de juego, no como simulación hidrodinámica ni predicción astrofísica.

**Decisión:** conservarlo como modelo matemático independiente de la presentación. Su API podrá ampliarse cuando se modele el destino de cada impactor y varios cuerpos; no trasladar esos cálculos dentro de la cinemática.

### 3.4 Orquestador cinematográfico

Archivo: `juego/scripts/vista/cinematica_inicio.gd`.

Es un controlador de escena grande que prepara fases, crea el ambiente y la UI, coordina cámara, órbitas, impacto, fractura visual, acreción, audio, entrada, captura y transición. Tiene funciones de selección/modelado delegadas a módulos, pero también mantiene gran cantidad de estado de presentación.

**Candidato de refactor futuro:** separar responsabilidades internas por contratos claros (orquestación de fases, trayectorias/órbitas, presentación de impacto, fragmentos/acreción y captura/diagnóstico), sin dividir por dividir ni convertir cada función en un nodo. Antes de hacerlo hay que medir dependencias de escena, referencias compartidas, orden temporal y pruebas de captura. La cinemática debe seguir siendo el coordinador, no duplicar la física de juego.

## 4. Candidatos de consolidación planetaria

Archivos:
- `juego/scripts/planeta/formas_planeta.gd` — `FormasPlaneta`.
- `juego/scripts/planeta/planeta_proc.gd` — `PlanetaProc`.

La primera clase crea materiales por familia, relieve esférico/irregular, formas especiales y una capa atmosférica opcional. La segunda contiene generación procedural más amplia, paletas, biomas, halo, nubes y anillos.

Existe solapamiento conceptual en la generación/presentación de cuerpos planetarios, pero la inspección de declaraciones no demuestra que sean duplicados ni que tengan los mismos consumidores.

**Criterio de consolidación:** diseñar un contrato común de datos y capacidades (familia, forma, semilla, resolución/LOD, superficie, relieve, océano, nubes, atmósfera, anillos y materiales). Después comparar los algoritmos y consumidores. Si ambos aportan capacidades diferentes, conservarlos como estrategias/adaptadores sobre una biblioteca compartida; no reducir uno al otro ni eliminar características especiales. La generación procedural actual debe seguir disponible como fallback.

## 5. Núcleo de datos, guardado y sonido: no fusionar por proximidad

- `nucleo/datos.gd` valida y entrega catálogos/esquemas.
- `nucleo/partida.gd` gestiona estado de partida, migración versionada, guardado/carga y traspaso efímero de apertura.
- `nucleo/registro.gd` registra diagnósticos y genera informes.
- `nucleo/sintesis.gd` genera muestras de audio procedural y utilidades de señal.
- `nucleo/sonido.gd` administra buses, recetas, reproductores, cachés y mezcla.

Aunque algunas funciones puedan parecer utilidades generales, sus contratos y ciclos de vida son distintos. No unir síntesis y reproducción en un único script: la separación permite probar el generador sin abrir dispositivos de audio y mantener la mezcla persistente entre escenas. Tampoco fusionar registro con el bus de eventos; el bus ya puede registrar emisiones, pero el registro tiene límites, exportación y ciclo de sesión propios.

## 6. Simulación de supervivencia

Archivo: `juego/scripts/simulacion/sim_supervivencia.gd`  
Clase: `SimSupervivencia`.

El módulo se declara como núcleo matemático sin nodos, lectura de archivos ni entrada. Recibe perfiles planetarios/fisiológicos y calcula presión parcial, compatibilidad atmosférica, estrés térmico, reloj y efectos de supervivencia.

**Decisión:** mantenerlo desacoplado de HUD, movimiento, refugios, guardados y escenas. Esas conexiones deben implementarse mediante adaptadores/consumidores de etapa; no introducir dependencias de UI en el núcleo puro.

## 7. Matriz de decisiones inicial

| Familia | Estado observado | Acción siguiente |
|---|---|---|
| Selector cósmico + bus interno | Responsabilidades distintas | Mantener separados; ampliar catálogo y contratos |
| Modelo de colisión + cinemática | Cálculo y presentación separados parcialmente | Mantener modelo puro; reducir responsabilidades del orquestador con pruebas |
| FormasPlaneta + PlanetaProc | Solapamiento conceptual, consumidores aún por mapear | Comparar API, consumidores, calidad y capacidades antes de consolidar |
| Síntesis + Sonido | Generación y reproducción separadas | Mantener separación; reforzar pruebas independientes |
| Datos + Partida + Registro | Validación, persistencia y diagnóstico | Mantener módulos separados; revisar puntos de integración |
| C# raíz de scripts + GDScript del juego | Herramientas de build/localización/empaquetado frente a runtime | Inventariar ejecutores y procedencia; no centralizar en carpeta GDScript |

## 8. Siguiente bloque de auditoría

1. Obtener el árbol completo de `juego/scripts/` y clasificar cada archivo por lenguaje, procedencia, rol y consumidor.
2. Repetir el análisis en `ui_widgets/`, `program/`, `tree/`, `ui_components/`, `static_utils/` y scripts sueltos de raíz.
3. Construir referencias estáticas: `class_name`, autoloads, `preload/load`, escenas, señales, rutas, UID y recursos.
4. Mapear los consumidores reales de `FormasPlaneta` y `PlanetaProc`, y de cada script candidato a reutilización.
5. Comparar funciones por comportamiento y datos, no por nombre; registrar diferencias y capacidades que se deben preservar.
6. Diseñar manifiestos de consolidación con API anterior/nueva, adaptadores, migración de datos, pruebas de paridad y rollback.
7. Solo entonces migrar una familia pequeña y ejecutar importación limpia, pruebas y revisión visual.

## 9. Límites y bloqueos

- No se dispone todavía del log del cierre inesperado de Godot del equipo del PO; la causa raíz de ese cierre no está determinada.
- No se ha demostrado que los nombres de scripts parecidos causen los errores reportados.
- No se han movido, fusionado ni eliminado scripts en esta pasada.
- El análisis estático no sustituye la importación limpia, ejecución del proyecto ni pruebas físicas en el hardware objetivo.
- La auditoría estructural y este documento no cierran 010A ni habilitan 010B/Entrada 011.
