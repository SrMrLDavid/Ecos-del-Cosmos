# Guía de pruebas — Ecos del Cosmos / ORIGIN 001 · 010A

**Tipo de entrega:** proyecto fuente Godot para revisión del PO. No es un instalador ni contiene un ejecutable Windows/APK.

## Requisitos

- Godot **4.7.2 estable estándar** (no hace falta la edición .NET).
- Windows de 64 bits para esta primera prueba de escritorio.
- Extraer el ZIP completo antes de abrir el proyecto; no ejecutar desde dentro del ZIP.

## Abrir el proyecto

1. Extrae la carpeta `Ecos-del-Cosmos` en una ruta corta, por ejemplo `Documentos/Ecos-del-Cosmos-010A`.
2. Abre Godot 4.7.2 estable.
3. En el gestor de proyectos elige **Importar** y selecciona `Ecos-del-Cosmos/project.godot`.
4. Espera a que termine la importación inicial. No cambies el renderizador: el proyecto está configurado para **Compatibility**.
5. Selecciona el proyecto y pulsa **Ejecutar proyecto**.
6. Deja avanzar el aviso inicial o toca la pantalla o haz clic para continuar. Después sigue el flujo del menú y entra a la cinemática/prueba disponible.

## Comprobaciones solicitadas

- El proyecto abre sin errores y llega al menú.
- Los botones principales responden y se puede volver atrás.
- El menú, las opciones y la pausa no se solapan a 1280×720 ni al cambiar el tamaño de ventana.
- La selección de idioma funciona y conserva los textos.
- La cinemática se reproduce y el botón **Omitir** funciona.
- En el impacto, observa si el cuerpo llega a contactar realmente con el planeta, si la fragmentación se entiende y si los restos se comportan de forma coherente.
- Escucha música, ambientes y efectos a volumen moderado. Las pruebas automáticas miden señal y buses, pero **no sustituyen tu evaluación auditiva**.
- Anota tirones, cierres, tiempos de carga, uso de RAM aproximado y cualquier textura/sonido que falte.

## Límites conocidos de esta entrega

- La cinemática actual representa un impacto individual con fragmentación breve. No es todavía la destrucción y reacreción de varios cuerpos que se proyecta para ORIGIN 002.
- El nuevo núcleo matemático de supervivencia ambiental ya tiene pruebas automáticas, pero aún no está conectado al jugador/mundo/guardados como mecánica jugable.
- No se incluye ejecutable ni APK; es el proyecto fuente para abrir en Godot.
- CI no demuestra rendimiento en tu Radeon ni en un teléfono, ni decide si el audio resulta agradable.

## Cómo reportar un problema

Envía el nombre de la pantalla/fase, qué hiciste justo antes, el texto exacto del error, una captura o vídeo y la resolución. Incluye el SHA del código que aparece en `MANIFIESTO_PAQUETE_010A.txt`. No borres la carpeta ni los registros antes de reportar.

**Criterio:** esta es una candidata de prueba, no la aceptación final de 010A. No habilita 010B ni Entrada 011.


## Nota de herramientas de desarrollo

La consola Admin es una herramienta de desarrollo: aparece en builds debug o si se habilita explícitamente `ECOS_ADMIN_TOOLS=1`. En builds normales de distribución no crea su interfaz ni procesa entradas. No es necesaria para probar el recorrido normal.
