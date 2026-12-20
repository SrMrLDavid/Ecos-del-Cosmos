# Auditoría de continuidad de 010A y ampliación del estudio privado Spore

**Fecha:** 2026-12-19  
**Proyecto:** Ecos del Cosmos / ORIGIN 001-PROTOTYPE  
**Estado:** investigación y planificación; no supone aceptación de 010A ni permiso de reutilización de recursos propietarios.

## 1. Estado de la cadena de entregas observada

Las ramas actuales consultadas muestran esta cadena:
- PR #39: 010A.1, sistema visual artesanal.
- PR #46: 010A.2, componentes UI.
- PR #55: 010A.3, navegación y partidas, reconciliado sobre #46.
- PR #57: 010A.4, carga artesanal y progreso real, reconciliado sobre #55.
- PR #58: 010A.5.1, apertura y continuidad de cámara, reconciliado sobre #57.
- PR #50: 010A.5.2, microcinemáticas; todavía basado en la rama histórica #49, no en #58.
- PR #51: integración global 010A.6; todavía basado en #50.
- PR #53: corrección de cierre de audio 010A.6.1; todavía basado en #51.
- PR #54: revisión independiente documental de audio/dirección, sobre una base de #53.

Todos los PR listados permanecen abiertos y en borrador. No se ha modificado main ni fusionado ninguna de estas entregas en esta revisión.

## 2. Riesgo de integración pendiente

Aunque #39 → #46 → #55 → #57 → #58 ya presentan una cadena de bases reconciliadas, #50/#51/#53 siguen anclados en el historial anterior. El siguiente trabajo técnico debe portar en orden:
1. los cambios exclusivos de #50 sobre #58;
2. la integración de #51 sobre la rama nueva de #50;
3. la corrección de audio de #53 sobre la nueva integración de #51;
4. revisar #54 solo como auditoría documental y conservar su diagnóstico sin importar código sin decisión.

No fusionar PR por el hecho de que su CI pase. Crear ramas hijas/PR de seguimiento y conservar los PR antiguos como trazabilidad histórica.

## 3. Lista de aceptación para el PO

La 010A solo estará lista para prueba final cuando exista una rama/commit consolidado con:
- menú principal, opciones, selección/gestión de partidas y pausa navegables;
- componentes UI artesanales consistentes, legibles y con estados de interacción;
- pantalla de carga con progreso real, cuatro dioramas y entrada por ratón/teclado/mando/táctil;
- apertura procedural y traspaso de cámara/control a protocélula;
- microcinemática de primera división con omisión y restauración de controles;
- detección de dispositivo y ayudas de control coherentes;
- audio preparado sin pitidos repetitivos genéricos y con cierre de proceso comprobado;
- importación limpia, pruebas automatizadas, captura renderizada y registro de limitaciones.

## 4. Entrega de prueba a preparar

No generar ZIP todavía. Antes:
- fijar SHA único de la rama consolidada;
- confirmar que no hay dependencias ausentes ni archivos privados de Spore;
- ejecutar importación limpia y batería completa en Godot 4.7.2;
- generar capturas de menú, opciones, partidas, pausa, carga, apertura, división y protocélula;
- incluir README con pasos numerados y controles, requisitos, qué observar, resultado esperado y cómo reportar errores;
- calcular SHA-256 del ZIP y registrar el mismo SHA en GitHub.

El usuario probará la entrega en Godot/Windows. Solo después de sus resultados y aceptación explícita se podrá abrir 010B.

## 5. Límites de reutilización del repositorio privado

La biblioteca privada es fuente de investigación de arquitectura, organización, parámetros y principios de diseño. No se copian al juego público ni a sus ZIP los modelos, texturas, sonidos, voces, animaciones, shaders, iconos, layouts, scripts o binarios originales. Las reconstrucciones de Ecos del Cosmos deben ser originales o contar con licencia compatible verificada.
