# Lote 001 — primera preparación de capacidades

**Base:** `main` en `ec770e6af779ceae0cc2dd306ad970f01351c902`.  
**Rama:** `preparacion/integracion-capacidades-v1`.  
**Fecha:** 27-dic-2026.  
**Estado:** prototipos aislados, sin ejecución en Godot y sin integración al runtime.

## Por qué se construyó este lote

La comparación de las muestras Spore mostró que varias capacidades se expresan mediante datos relacionados: piezas con capacidades/uniones/rig/LOD; animaciones con canales y eventos; gait con curvas; VFX con parámetros y niveles de detalle. Ecos ya tiene módulos propios para parte de esas responsabilidades. Por eso el primer lote no clona formatos de Spore: crea contratos neutrales para conectar las capacidades a los sistemas existentes.

## Qué se construyó

- Contrato de rasgo anatómico que separa familia biológica, función, etapa mínima, tipo de unión, capacidades, parámetros y representación.
- Evento de presentación que puede dirigirse a animación, audio, VFX, cámara e interfaz sin que la simulación dependa de esos sistemas.
- Perfil de presupuesto para limitar partículas y concurrencia en hardware modesto.
- Tres ejemplos de rasgos originales y un mapa explícito de correspondencias con módulos de Ecos.

## Qué se reutiliza y qué no se duplica

- `Genoma` continúa generando y describiendo el organismo. El nuevo contrato está pensado como ampliación/migración de datos, no un Genoma paralelo.
- `Criatura` conserva el cuerpo blando actual. Un futuro rig articulado debe coexistir con formas ameboides y gelatinosas.
- `SimCelula` y `Microbios` siguen siendo la autoridad de simulación.
- `Eventos` conserva el bus. El nuevo evento define un payload semántico que un adaptador podrá convertir a las constantes/payloads existentes.
- `Sintesis` y `Sonido` conservan sus responsabilidades. No se importan instrumentos, muestras, voces ni composiciones de Spore.
- `TemaArtesanal` y `BibliotecaMaterialesArquitectura` se mantienen como proveedores existentes; no se añade un segundo catálogo de texturas.

## Riesgos y tareas antes de runtime

1. Revisar el uso de `class_name` y nombres globales en Godot 4.7.2.
2. Ejecutar parseo headless y pruebas de validación con datos válidos e inválidos.
3. Diseñar migración compatible para `partes.json` y partidas guardadas, conservando IDs antiguos.
4. Definir cómo `Eventos` transportará eventos semánticos sin registrar cada evento por frame.
5. Medir coste de VFX en el perfil bajo y en la GPU antigua de referencia.
6. Diseñar una prueba de regresión de criatura celular y sus etapas.
7. Inspeccionar más consumidores antes de decidir si los contratos se mantienen tal cual o se ajustan.

## Criterio de aceptación del lote

- Los datos JSON cargan y validan.
- Los scripts parsean en Godot 4.7.2.
- No se importan recursos privados/propietarios.
- No hay dependencias del runtime hasta aprobación.
- Se documenta una ruta de migración y rollback antes de tocar datos de partidas.

## Ampliación del lote antes de revisión

Se añadieron dos contratos y dos catálogos declarativos:

- `EcosClipAnatomico` valida pistas, canales y eventos con tiempo normalizado 0..1. No asume que la longitud numérica de los clips de Spore sea segundos o frames, ni impone animación articulada a todas las formas de vida.
- `EcosPerfilMaterialOrganico` describe propiedades semánticas de membrana, tejido, mineral, pigmento y secreción. No carga ni duplica texturas; el futuro adaptador resolverá materiales con proveedores de Ecos.
- `eventos_biologicos.json` enlaza hechos de simulación con intenciones de presentación y límites de frecuencia para evitar sonidos/efectos repetitivos.
- `perfiles_materiales.json` define perfiles propios que luego podrán traducirse a materiales/shaders Godot.

Estos archivos siguen siendo prototipos sin parseo ni prueba de runtime.
