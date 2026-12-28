# Lote 002 — puente de eventos y contrato de locomoción

**Estado:** preparado; no conectado al juego.  
**Base de comparación:** fuentes actuales de `main` consultadas el 28-dic-2026.  
**Rama:** `preparacion/integracion-capacidades-v1`.

## Evidencia examinada

- `juego/scripts/nucleo/eventos.gd`: `Eventos.emitir(evento, datos, registrar)` entrega diccionarios a suscriptores y permite evitar el registro masivo con `registrar = false`.
- `juego/scripts/nucleo/sonido.gd`: `Sonido.recetas("efectos")` consulta el catálogo y `Sonido.efecto(id)` es la puerta existente para reproducir un efecto.
- `juego/scripts/nucleo/sintesis.gd`: sintetizador puro que genera muestras; se conserva como responsable de síntesis y no se duplica.
- `juego/scripts/nucleo/escala.gd`: `Escala.locomocion()` devuelve el catálogo actual `Datos.catalogo("locomocion")`.
- `juego/datos/locomocion.json`: contiene cuatro perfiles y distingue velocidad real (µm/s) de velocidad de juego (unidad/s).
- `juego/scripts/etapas/celula/genoma.gd`: `Genoma.PARTES`, `Genoma.tiene`, `Genoma.con_parte` y `Genoma.preparar` siguen siendo autoridad sobre partes y geometría.
- `juego/scripts/etapas/celula/sim_celula.gd`: el movimiento actual calcula empuje/agarre según cilios y flagelo y aplica corrientes del mundo.
- `juego/scripts/etapas/celula/criatura.gd`: `Criatura.avanzar(vel, dt)` deforma el cuerpo según velocidad/aceleración; es presentación corporal, no simulación de locomoción.

## Cambios originales preparados

1. `contratos/adaptador_eventos_presentacion.gd`: traduce el evento semántico a los canales `presentacion_animacion`, `presentacion_audio`, `presentacion_vfx`, `presentacion_camara` y `presentacion_interfaz`. El audio solo se solicita si existe la receta; pasa por `Sonido`, sin reproducir muestras privadas ni duplicar el sintetizador.
2. `contratos/perfil_locomocion.gd`: valida y normaliza un perfil de movimiento sin reemplazar `Escala` ni la simulación.
3. `datos/perfiles_locomocion.json`: refleja los cuatro valores existentes exactamente y añade metadatos semánticos, manteniendo diferenciadas unidades físicas y de jugabilidad.

## Decisiones de integración

- No crear un segundo bus de eventos ni un segundo gestor de audio.
- No trasladar la locomoción de `SimCelula` a un nuevo sistema paralelo. El contrato se plantea como capa de descripción/datos para que futuras etapas puedan compartir vocabulario, mientras cada simulación conserva su física.
- No cambiar `Genoma`, `Criatura` ni `SimCelula` en este lote.
- Los nombres de canal son una propuesta de contrato; antes de integrarlos se deben inventariar suscriptores, nombres existentes y convenciones de eventos.
- Los modelos de movimiento añadidos en los datos son etiquetas descriptivas, no una afirmación de que ya exista una simulación completa para ellos.

## Validación pendiente

- **Verificado en esta sesión:** los JSON de eventos y perfiles se parsearon correctamente; los cuatro perfiles del espejo coinciden exactamente con `juego/datos/locomocion.json` en identificador, velocidad real y velocidad de juego (sin discrepancias).
- Los GDScript requieren parseo con Godot 4.7.2; todavía no se declara compilación.
- Probar el adaptador con receptores simulados y con recetas existentes/no existentes.
- Verificar límites de frecuencia y evitar que canales de alta frecuencia saturen Registro o audio.
- Revisión de nombres de clases globales antes de copiar los scripts a `juego/`.

## Próximo trabajo

Inspeccionar el catálogo completo de partes, sus consumidores y los sistemas de animación/materiales; construir una matriz de compatibilidad por etapa (microorganismo, criatura multicelular y etapas posteriores) sin asumir que las etapas futuras deban esperar a que la primera esté terminada.
