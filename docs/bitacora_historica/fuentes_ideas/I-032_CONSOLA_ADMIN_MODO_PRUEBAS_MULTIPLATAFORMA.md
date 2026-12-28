<!-- Snapshot histórico. Fuente exacta: docs/ideas/I-032_CONSOLA_ADMIN_MODO_PRUEBAS_MULTIPLATAFORMA.md @ docs/documento-colmena-auditoria-20261220. Blob SHA: b1ff19fcb72376a93f9577d59f4f002759e9ca7b. Se conserva como copia referencial dentro del expediente; su presencia aquí no cambia el estado de ideas ni integra automáticamente la propuesta al canon. -->

# I-032 — Consola Admin y modo de pruebas local, reversible y multiplataforma

- **ID:** I-032
- **Origen:** petición del PO para disponer de una clave de administrador que permita saltar cinemáticas, avanzar por fases disponibles, preparar recursos y probar división/evolución sin repetir manualmente el juego.
- **Estado:** diseño aprobado en concepto por el PO; primera integración de desarrollo presente en PR #65; validación manual del PO pendiente.
- **Fase:** soporte de QA para ORIGIN 001 / Entrada 010 y futuras etapas.
- **Responsable:** desarrollo del proyecto; aceptación final del PO.

## 1. Propósito

Proporcionar una herramienta local de diagnóstico y pruebas para que el PO y el equipo puedan inspeccionar estados, reproducir fallos, saltar partes repetitivas y preparar condiciones de prueba. Debe reducir el coste de QA sin convertirse en una función normal de progresión, una trampa para partidas públicas o un sustituto de sistemas que aún no existen.

## 2. Requisitos del PO

- Acceso mediante clave introducida por el usuario.
- Botón visible en escenas compatibles y acceso por teclado (F10); la interfaz debe poder usarse en táctil y mando según la plataforma.
- Saltar cinemáticas y acceder a fases de la cinemática de apertura.
- Preparar recursos/química/ADN/membrana.
- Probar división, evolución y pulsos de la etapa celular.
- Consultar ayuda, estado y disponibilidad de etapas.
- Ampliarse en el futuro para probar locomoción, anatomía, reproducción, linajes, biomas, criaturas y etapas cuando existan realmente.

## 3. Alcance implementado en PR #65

- Autoload `ConsolaAdmin`, panel de acceso y panel de comandos.
- Acceso mediante F10 y botón de HUD en escenas compatibles.
- Comandos generales: `ayuda`, `estado`, `etapas`.
- Apertura: `fase [0-5]`, `omitir_cinematica`.
- Protocélula: `llenar_quimica`, `adn [cantidad]`, `membrana [0-100]`, `dividir`, `desbloquear_evolucion`, `evolucionar [parte]`, `pulsos`.
- Las operaciones de la célula se mantienen en memoria; no deben escribir un guardado normal.

## 4. Seguridad y protección de partidas

- La clave es una barrera local de comodidad, no autenticación segura. No protege cuentas, multijugador, economía ni datos del servidor.
- El hash de la clave en el cliente no impide que alguien que inspeccione el código pueda recuperar o eludir la comprobación. No usar esta consola como seguridad de producción.
- Al desbloquear la consola se activa `Partida.modo_pruebas`, que bloquea guardados normales/autoguardados durante el resto de esa ejecución.
- Cerrar el panel o volver a bloquear la consola no debe reactivar el guardado. Reiniciar el juego devuelve la sesión al modo normal.
- No incluir credenciales privadas ni tokens en repositorios. La clave de QA es un dato de prueba, no un secreto real.
- En compilaciones públicas/de distribución, la consola debe quedar desactivada por configuración de build o feature flag; no confiar solo en ocultar el botón.
- Separar cualquier futuro guardado de QA de los slots de partidas reales.

## 5. Límites actuales

- `etapas` informa del estado disponible; no crea ni desbloquea etapas que no están implementadas.
- La consola no proporciona todavía editor anatómico, edición libre de criatura, locomoción procedural, reproducción, poblaciones autónomas ni etapas de pez/anfibio/reptil/ave/mamífero/insecto. Esas funciones requieren sus propios sistemas y pruebas.
- `fase [0-5]` navega las fases de la apertura, no las etapas evolutivas del juego.
- El sistema debe ser explícito cuando un comando no está soportado por la escena activa; no fingir éxito.

## 6. Plan de validación

1. Acceso: botón, F10, clave incorrecta, clave correcta, bloqueo/cierre del panel.
2. Protección: confirmar que `Partida.guardar()` devuelve false durante modo pruebas; probar autoguardado; comprobar que cerrar panel no restaura escritura; reiniciar y confirmar recuperación normal.
3. Comandos: ejecutar `ayuda`, `estado`, `etapas`, cada comando celular y comandos de cinemática; verificar salida, errores y límites.
4. Integridad: comparar los datos de partida antes/después; confirmar que no se crea ni sobrescribe ningún archivo de guardado normal.
5. Interfaz: teclado/ratón, mando si está disponible, táctil en Moto G54; tamaños 1280×720 y resolución móvil; comprobar que el botón/panel no tapa acciones críticas.
6. Seguridad de distribución: compilar una configuración pública y verificar que el autoload/entrada de consola no esté disponible o que los comandos estén desactivados.
7. Futuras extensiones: cada nuevo comando debe tener contrato, escena compatible, precondiciones, respuesta de error, pruebas y documentación antes de añadirse.

## 7. Relación con el proyecto

- Implementación inicial: [PR #65 — Consola Admin](https://github.com/SrMrLDavid/Ecos-del-Cosmos/pull/65).
- Guía PO de pruebas: [GUIA_PRUEBA_PO_010A.md](../GUIA_PRUEBA_PO_010A.md).
- Protocolo de agentes: [PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md](../PROTOCOLO_OPERATIVO_IA_Y_TRAZABILIDAD.md).
- La consola es infraestructura de QA para todo el proyecto; no sustituye los requisitos funcionales de 010B ni habilita Entrada 011.
